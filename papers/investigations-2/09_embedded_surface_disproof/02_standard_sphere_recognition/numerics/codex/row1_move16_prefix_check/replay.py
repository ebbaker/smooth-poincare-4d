#!/usr/bin/env python3
"""Independently replay the frozen selected move-16 prefix in both directions."""

import argparse
from collections import Counter
from fractions import Fraction
from importlib.metadata import version
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REQUEST = BASE.parents[2] / "research-progress/handoffs/REQUEST_SSR_E03_MOVE16_PREFIX_REPLAY_20261130.md"
SELECTION = BASE / "row1_move16_preparation/search.json"
SELECTION_HASH = "e7bdeee9e820d883a8701c8481946c0eae97796c84f5e3d1136bc752d156810b"
WORD = BASE / "row1_move16_preparation/word.json"
WORD_HASH = "9a9e7f56f285243fa221401510a77209c2fabb1ca3344a0b9338062e93443a60"

FIRST = runpy.run_path(str(BASE / "row1_move16_interior_check/replay.py"))
AFFINE = runpy.run_path(str(BASE / "row1_move13_check/replay.py"))
MOVE15 = FIRST["PRIOR"]
MOVES, REGION, reader, simplify = (FIRST[k] for k in ("MOVES", "REGION", "reader", "simplify"))
read, digest, label, cycle, canonical = (FIRST[k] for k in ("read", "digest", "label", "cycle", "canonical"))
rename, edge_map, arrow_map, crossing_signs, invariants, compare_chart = (
    FIRST[k] for k in ("rename", "edge_map", "arrow_map", "crossing_signs", "invariants", "compare_chart")
)
EIGHT = MOVE15["EIGHT"]
HELPERS = MOVE15["HELPERS"]
KEYS = ("raw", "normalized")


def move_triangle(link, offsets, face):
    edges, arrows, signs = edge_map(link), arrow_map(link), crossing_signs(link)
    face_objects, = [f for f in simplify.possible_type_III_moves(link) if cycle(map(label, f)) == face]
    before = MOVE15["branches"](face, edges, arrows)
    local = HELPERS["triangle_map"](face_objects)
    _, rotations = HELPERS["triangle"](link, face_objects, [])
    new_offsets = MOVES["update_offsets"](offsets, rotations)
    correspondence = {d: rename(local.get(d, d), rotations) for d in edges}
    new_edges, new_arrows = edge_map(link), arrow_map(link)
    assert len(set(correspondence.values())) == len(edges) == len(new_edges)
    assert new_edges == {correspondence[d]: correspondence[e] for d, e in edges.items()}
    assert new_arrows == {correspondence[d]: a for d, a in arrows.items()}
    assert crossing_signs(link) == signs
    assert len({frozenset(edge) for path in before for edge in path}) == 9

    paths = []
    for path in before:
        after = []
        start = path[0][0]
        for _ in path:
            mate = new_edges[start]
            after.append((start, mate))
            start = MOVE15["straight"](mate)
        assert path[0][0] == after[0][0] and path[-1][1] == after[-1][1]
        assert [a[1][0] for a in path[:2]][::-1] == [a[1][0] for a in after[:2]]
        assert [tuple(correspondence[d] for d in edge) for edge in path] == after
        paths.append(dict(
            before=[EIGHT["edge_row"](d, edges, offsets, arrows) for d, _ in path],
            after=[EIGHT["edge_row"](d, new_edges, new_offsets, new_arrows) for d, _ in after],
            paired_affine_parameter="t",
        ))
    inverse, = [cycle(map(label, f)) for f in simplify.possible_type_III_moves(link)
                if {d.crossing.label for d in f} == {c for c, _ in face}]
    return new_offsets, correspondence, canonical(paths), inverse


class Replay:
    def __init__(self):
        for path, expected in FIRST["INPUTS"].items():
            assert digest(BASE / path) == expected, path
        assert digest(SELECTION) == SELECTION_HASH
        self.selected = read(SELECTION)["selected"]
        assert len(self.selected) == 12 and Counter(k for k, _ in self.selected) == {"III": 9, "birth": 3}
        assert self.selected[0] == ["III", [[6, 2], [15, 2], [18, 3]]]
        old = read(BASE / "row1_move15_check/receipt.json")
        start = old["levels"][-1]
        self.link = reader.diagram(start["normalized_chart"])
        self.offsets = dict(start["raw_to_normalized_slot_rotations"])
        self.sources = start["marks"]
        self.marks = {row["mark"]: (tuple(row["dart_normalized"]), Fraction(*row["fraction_from_dart_to_mate"]))
                      for row in self.sources}
        self.intervals = old["closed_lower_attaching_intervals"][-1]
        self.expected = invariants(self.link)
        self.pure_to_raw = {p: (j, r) for p, j, r in start["stage_to_raw_chart"]}
        self.pure_labels = {j for j, _ in self.pure_to_raw.values()}
        stage_1 = read(BASE / "row1_movie/stage_1.json")["search"]["moves"]
        self.target = reader.diagram(stage_1[14]["diagram"])
        self.stage = stage_1[15]
        self.pure = MOVE15["projected_twins"](self.link, self.offsets, self.mapping())
        assert self.pure == old["projected_directed_twins"][-1]
        self.foot_paths = read(BASE / "row1_move15_faces/word.json")["certificate"]["levels"][-1]["lower_foot_paths"]
        raw = read(BASE / "row1_move15_faces/word.json")["certificate"]["levels"][-1]
        material = read(BASE / "row1_move15_marks/receipt.json")["levels"][-1]
        for chart in (raw, material):
            compare_chart(self.link, chart["endpoint_raw"], self.offsets)
            compare_chart(self.link, chart["endpoint_normalized"], {})
            assert chart["marks"] == self.sources
            assert all(intervals[k] == chart["lower_attaching_intervals"][name][k]
                       for name, intervals in self.intervals.items() for k in KEYS)
        self.lineage = FIRST["movie_context"](old["retained_movie_context"], stage_1,
                                              old["inherited_static_A_comparison"])
        self.start = start

    def mapping(self):
        return MOVES["mapped_projection"](self.link, self.target, self.pure_to_raw, self.offsets)

    def support(self):
        return MOVES["triangle_region"](self.link, self.stage, self.mapping())

    def foot_report(self, mapping):
        rows = {}
        edges, arrows = edge_map(self.link), arrow_map(self.link)
        for foot in self.foot_paths:
            name = foot["mark"]
            start, end = (REGION["lift_dart"](d, self.link, mapping) for d in foot["pure_dart_then_pure_mate"])
            route = REGION["joint_side"](start, mapping)
            assert route[-1].opposite() == end
            path = [(label(d), edges[label(d)]) for d in route]
            center_dart, center = self.marks[name]
            piece, = self.intervals[name]["normalized"]
            receiving = tuple(map(tuple, piece["directed_joint_edge"]))
            lo, hi = map(lambda val: Fraction(*val), piece["closed_joint_interval"])
            assert receiving == (center_dart, edges[center_dart]) and receiving in path
            assert arrows[center_dart] == -1 and 0 < lo < center < hi < 1
            assert piece["closed_pure_interval"] == [[5, 12], [7, 12]]
            assert foot["fraction_along_pure_edge_from_named_dart"] == [1, 2]
            if name == "foot-2":
                assert self.marks["Lminus"] == (center_dart, hi)
            (raw,), (normal,) = (self.intervals[name][key] for key in KEYS)
            assert raw == dict(normal, directed_joint_edge=[
                list(rename(d, self.offsets, True)) for d in receiving])
            rows[name] = dict(pure_edge=foot["pure_dart_then_pure_mate"], center_in_pure=[1, 2],
                              center_joint=str(center), receiving_subedge_index=path.index(receiving),
                              joint_route_normalized=path,
                              joint_route_raw=[tuple(rename(d, self.offsets, True) for d in edge) for edge in path],
                              endpoint_port="Lminus" if name == "foot-2" else None)
        return rows

    def level(self):
        mapping = self.mapping()
        assert MOVE15["projected_twins"](self.link, self.offsets, mapping) == self.pure
        level = FIRST["marked_level"](self.link, self.offsets, mapping, self.expected, self.marks, self.sources)
        for k in ("cyclic_orders", "ordered_open_intervals", "ordered_pure_arrows"):
            assert self.start[k] == level[k]
        disk = [row for row in level["marks"] if row["kind"] == "puncture"]
        assert Counter(row["component"] for row in disk) == {"I0": 4, "m": 2, "gamma_u": 1}
        assert [sum(row["intersection_sign"] for row in disk if row["component"] == c)
                for c in ("I0", "m", "gamma_u")] == [0, 0, -1]
        sides, _, inside, out = self.support()
        return canonical(dict(level, attaching_intervals=self.intervals, receiving_feet=self.foot_report(mapping),
                              rim_lengths=list(map(len, sides)), interior_faces=len(inside),
                              whole_edge_collar_faces=len(out)))

    def operation(self, raw, kind):
        offsets = self.offsets
        edges, arrows, signs = edge_map(self.link), arrow_map(self.link), crossing_signs(self.link)
        _, faces, interior, collar = self.support()
        if kind == "III":
            support = cycle(rename(tuple(d), offsets) for d in raw)
            assert support in interior | collar
            assert any(abs(arrows[d]) >= 3 for d in support)
            self.offsets, correspondence, paths, inverse = move_triangle(self.link, offsets, support)
            step = dict(kind="mixed RIII", strand_paths=paths)
            assert MOVE15["transport_marks"](self.marks, correspondence) == AFFINE["transport_marks"](
                self.marks, step, edges, offsets, self.offsets)
        else:
            assert kind == "birth"
            raw_ports, raw_labels = raw[:2], raw[2:]
            assert all(slot == 0 for _, slot in raw_labels)
            news = {c for c, _ in raw_labels}
            positions = [rename(tuple(d), offsets) for d in raw_ports]
            support, = [face for face in interior | collar if all(d in face for d in positions)]
            face_darts = {label(d): d for d in faces[support]}
            assert positions[0] not in (positions[1], edges[positions[1]])
            assert sorted(abs(arrows[d]) >= 3 for d in positions) == [False, True]
            hit = set(positions) | {edges[d] for d in positions}
            assert all(d not in hit for d, _ in self.marks.values())
            assert all(tuple(p["directed_joint_edge"][0]) not in hit
                       for rows in self.intervals.values() for p in rows["normalized"])
            self.offsets, forward_marks, paths = MOVES["move_birth"](
                self.link, offsets, self.marks, [face_darts[d] for d in positions], [c for c, _ in raw_labels])
            assert all(path["cuts"] == ["1/2", "3/4"] for path in paths)
            assert all([d["mate_normalized"][1] % 2 for d in path["after"][:-1]] == [h, h]
                       for path, h in zip(paths, (1, 0), strict=True))
            assert crossing_signs(self.link) == signs | {c: crossing_signs(self.link)[c] for c in news}
            remap = {d: rename(rename(d, offsets, True), self.offsets) for d in edges}
            new_edges = edge_map(self.link)
            assert all(new_edges[remap[d]] == remap[edges[d]] for d in edges.keys() - hit)
            assert set(new_edges) - set(remap.values()) == {(c, i) for c in news for i in range(4)}
            inverse, = [cycle(map(label, f)) for f in self.link.faces()
                        if len(f) == 2 and {d.crossing.label for d in f} == news]
            assert {tuple(d[1] % 2 for d in (p, new_edges[p])) for p in inverse} == {(0, 0), (1, 1)}
            assert {crossing_signs(self.link)[c] for c in news} == {-1, 1}
            step = dict(kind="inverse mixed RII", strand_paths=paths)
            assert forward_marks == AFFINE["transport_marks"](self.marks, step, edges, offsets, self.offsets)

        self.marks = AFFINE["transport_marks"](self.marks, step, edges, offsets, self.offsets)
        self.intervals = AFFINE["transport_intervals"](self.intervals, step, offsets, self.offsets)
        return canonical(dict(step,
                              raw_support=FIRST["raw_cycle"](support, offsets), normalized_support=support,
                              region="interior" if support in interior else "whole-edge exterior collar",
                              raw_inverse_support=FIRST["raw_cycle"](inverse, self.offsets),
                              normalized_inverse_support=inverse))

    def inverse(self, step):
        offsets = self.offsets
        edges = edge_map(self.link)
        inverse_face = cycle(rename(tuple(d), offsets) for d in step["raw_inverse_support"])
        if step["kind"] == "mixed RIII":
            self.offsets, back, paths, forward_face = move_triangle(self.link, offsets, inverse_face)
            assert canonical(forward_face) == step["normalized_support"]
            inverted_paths = [dict(row, before=row["after"], after=row["before"])
                              for row in step["strand_paths"]]
            assert sorted(paths, key=lambda row: row["before"][0]["dart_raw"]) == sorted(
                inverted_paths, key=lambda row: row["before"][0]["dart_raw"])
            inverse_marks = MOVE15["transport_marks"](self.marks, back)
        else:
            face, = [f for f in self.link.faces() if cycle(map(label, f)) == inverse_face]
            rotations, inverse_marks, _ = EIGHT["delete_bigon"](self.link, face, offsets, self.marks)
            self.offsets = MOVES["update_offsets"](offsets, rotations)
        new_edges = edge_map(self.link)
        assert inverse_marks == AFFINE["transport_marks"](self.marks, step, edges, self.offsets, offsets,
                                                          inverse=True)
        self.marks = inverse_marks
        self.intervals = AFFINE["transport_intervals"](self.intervals, step, self.offsets, offsets, inverse=True)
        assert all(d in new_edges for d, _ in self.marks.values())


def independently_replay():
    replay = Replay()
    levels = [replay.level()]
    operations = []
    for i, (kind, raw) in enumerate(replay.selected):
        step = replay.operation(raw, kind)
        if kind == "birth":
            newborns = {c for c, _ in raw[2:]}
            next_kind, next_raw = replay.selected[i + 1]
            moved_corners = {c for c, _ in next_raw}
            saved_corners = {replay.pure_to_raw[c][0] for c, _ in replay.stage["move"][1]}
            assert next_kind == "III" and moved_corners & newborns and moved_corners & saved_corners
        operations.append(step)
        levels.append(replay.level())

    sides, _, _, _ = replay.support()
    terminal = FIRST["inventory"](replay.link, replay.offsets, sides, levels[-1],
                                  replay.intervals, replay.pure_labels)
    assert not terminal["eligible_mixed_moves_excluding_births"]

    for step, previous in zip(operations[::-1], levels[-2::-1], strict=True):
        replay.inverse(step)
        compare_chart(replay.link, previous["normalized_chart"], {})
        restored = replay.level()
        assert {k: v for k, v in restored.items() if k != "normalized_chart"} == {
            k: v for k, v in previous.items() if k != "normalized_chart"
        }

    return dict(task="SSR-E03bp", date="2026-11-30", timezone="America/New_York",
                intended_author="Edward B. Baker III", assistance="OpenAI Codex",
                requested_dispatch="gpt-6.2-sol/ultra", exact_serving_telemetry="unavailable",
                request_baseline="455500f61110", spherogram=version("spherogram"), snappy=version("snappy"),
                input_sha256=dict(FIRST["INPUTS"], selected_search=SELECTION_HASH, request=digest(REQUEST)),
                statement="Selected operation list only. The literal saved pure move 16 stays pending.",
                ordered_components=FIRST["COMPONENTS"], handle_framings=[["m", 3], ["gamma_u", 0], ["gamma_l", 0]],
                lineage=replay.lineage, selected=replay.selected, operations=operations, levels=levels,
                pure_stage_index=14, projected_directed_twins_at_every_level=replay.pure,
                full_inverse_replay=True, terminal_saved_support=terminal)


def compare_producer(result):
    """Compare only after reconstructing and checking against the frozen receipt."""
    assert digest(WORD) == WORD_HASH
    producer = read(WORD)
    levels = result["levels"]
    transferred = []
    for i, (selected, local, peer) in enumerate(
            zip(result["selected"], result["operations"], producer["steps"], strict=True), 1):
        assert peer["move"] == selected
        assert peer["region"] == local["region"]
        assert canonical(cycle(map(tuple, peer["support_face"]))) == local["raw_support"]
        assert peer["incoming_rim"] == levels[i - 1]["rim_lengths"]
        assert peer["crossings_after"] == levels[i]["crossings"]
        assert canonical(cycle(map(tuple, peer["inverse"]["face"]))) == local["raw_inverse_support"]
        if selected[0] == "birth":
            assert peer["inverse"]["kind"] == "delete"
            assert all(p["cuts"] == peer["inverse"]["cuts_from_each_forward_port"] for p in local["strand_paths"])
        else:
            assert peer["inverse"]["kind"] == "III"
        changed = []
        for a, b in zip(levels[i - 1]["marks"], levels[i]["marks"], strict=True):
            assert a["mark"] == b["mark"]
            old, new = [[row["dart_raw"], row["mate_raw"]] for row in (a, b)]
            if old != new:
                changed.append([a["mark"], old, new])
        assert changed == peer["moving_names"]
        if changed:
            transferred.append([i, changed])

    final, peer = levels[-1], producer["endpoint"]
    link = reader.diagram(final["normalized_chart"])
    offsets = dict(final["raw_to_normalized_slot_rotations"])
    compare_chart(link, peer["endpoint_raw"], offsets)
    compare_chart(link, peer["endpoint_normalized"], {})
    assert peer["stage_index"] == result["pure_stage_index"]
    assert sorted(peer["raw_to_pure"]) == sorted(
        [raw, saved] for saved, raw, _, _ in result["projected_directed_twins_at_every_level"]["raw"]
    )
    assert final["marks"] == peer["marks"]
    for name, rows in final["attaching_intervals"].items():
        expected = peer["lower_attaching_intervals"][name]
        assert rows == {k: expected[k] for k in KEYS}
        assert final["receiving_feet"][name]["pure_edge"] == expected["pure_edge_in_printed_direction"]

    local, support = result["terminal_saved_support"], peer["saved_move16_support"]
    assert local["side_lengths"] == support["side_lengths"]
    assert support["lifted_corners"] == [side[0]["raw"] for side in local["side_subedges"]]
    assert support["sides"] == [
        [[row["raw"], row["mate_raw"]] for row in side] for side in local["side_subedges"]
    ]
    normalized_edges = edge_map(link)
    rim = {tuple(d) for side in support["sides"] for pair in side for d in pair}
    for region, field in (("interior", "raw_interior_faces"), ("exterior", "raw_side_neighbor_faces")):
        rows = support[f"{region}_faces"]
        assert sorted(canonical(cycle(map(tuple, row["face"]))) for row in rows) == local[field]
        for row in rows:
            edge_darts = {dart for d in row["face"] for dart in
                          (tuple(d), rename(normalized_edges[rename(tuple(d), offsets)], offsets, True))} - rim
            names = [p["mark"] for p in final["marks"] if tuple(p["dart_raw"]) in edge_darts]
            feet = [name for name, pieces in final["attaching_intervals"].items()
                    if any(tuple(p["directed_joint_edge"][0]) in edge_darts for p in pieces["raw"])]
            assert names == row["names"] and feet == row["attaching_intervals"]
    assert peer["eligible_nonbirth_on_rim_neighborhood"] == local["eligible_mixed_moves_excluding_births"] == []
    assert support["literal_face"] is False
    return dict(
        independent_receipt_sha256=digest(HERE / "receipt.json"), producer_sha256=WORD_HASH,
        prescribed_operations_and_inverse_faces=12, identical_terminal_joint_darts_per_convention=316,
        identical_terminal_ordered_joint_arrows=4, identical_terminal_pure_darts_per_convention=48,
        identical_terminal_ordered_pure_arrows=2, identical_terminal_marks=21, identical_closed_feet=2,
        terminal_rim=support["side_lengths"], terminal_interior_faces=len(support["interior_faces"]),
        terminal_whole_edge_collar_faces=len(support["exterior_faces"]), terminal_mixed_nonbirth_candidates=0,
        all_terminal_face_material_rows_match=True, raw_material_transfers=transferred,
    )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--compare", action="store_true", help="also check the producer against the frozen receipt")
    args = parser.parse_args()
    result = independently_replay()
    if args.compare:
        assert result == read(HERE / "receipt.json")
        result = compare_producer(result)
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
