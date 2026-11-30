#!/usr/bin/env python3
"""Independent signed Spherogram replay of SSR-E03ba."""

import argparse
from fractions import Fraction
from importlib.metadata import version
import json
from pathlib import Path
import runpy

from spherogram.links import simplify
from spherogram.links.bands.core import Band, add_one_band


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REQUEST = BASE.parents[2] / "research-progress/handoffs/REQUEST_SSR_E03_MOVE12_20261130.md"
WORD = BASE / "row1_move12_faces/word.json"
MATERIAL = BASE / "row1_move12_marks/receipt.json"
PRIOR = runpy.run_path(str(BASE / "row1_move11_check/replay.py"))
MOVES, EIGHT, HELPERS = (PRIOR[key] for key in ("MOVES", "EIGHT", "HELPERS"))
reader = PRIOR["reader"]
read, digest, label, cycle = (PRIOR[key] for key in ("read", "digest", "label", "cycle"))
rename, edge_map, arrow_map = (PRIOR[key] for key in ("rename", "edge_map", "arrow_map"))
compare_chart, crossing_signs, invariants, canonical, across = (
    PRIOR[key] for key in ("compare_chart", "crossing_signs", "invariants", "canonical", "across")
)
SUPPORT = PRIOR["PRIOR"]
FIRST = ((29, 1), (58, 2), (64, 1))
INPUTS = {
    "row1_move11_faces/word.json": "c60a8c6369b3e774ff36b102f123854392d2f708e69b96b1b2698762ee6d3042",
    "row1_move11_check/receipt.json": "bbc317077338ef74ed950c66380817a0a065592f977dfa900bcd4e49c11d709c",
    "row1_move11_marks/receipt.json": "883d70165fcdeec60325721116ba3d924fc4a183b74555dddf6675840ee26e26",
    **{key: value for key, value in PRIOR["INPUTS"].items() if "stage_" in key or "arm_a" in key},
}


class Replay(PRIOR["Replay"]):
    def __init__(self):
        normalized = read(BASE / "row1_move11_check/receipt.json")
        material = read(BASE / "row1_move11_marks/receipt.json")
        self.context = normalized["retained_movie_context"]
        assert self.context == material["retained_movie_context"]
        assert self.context == SUPPORT["retained_context"]()
        source = normalized["levels"][-1]
        self.link = reader.diagram(source["normalized_chart"])
        self.offsets = dict(source["raw_to_normalized_slot_rotations"])
        compare_chart(self.link, source["normalized_chart"], {})
        raw_before = read(BASE / "row1_move11_faces/word.json")["certificate"]["levels"][-1]
        compare_chart(self.link, raw_before["endpoint_raw"], self.offsets)
        compare_chart(self.link, material["levels"][-1]["endpoint_raw"], self.offsets)
        self.sources = source["marks"]
        self.marks = SUPPORT["as_mark_objects"](self.sources)
        assert self.sources == material["levels"][-1]["marks"]
        self.signs = {row["mark"]: row["intersection_sign"]
                      for row in self.sources if row["kind"] == "puncture"}
        assert len(self.signs) == 7 and len(self.marks) == 21
        self.saved = 11
        self.stages = read(BASE / "row1_movie/stage_1.json")["search"]["moves"]
        self.targets = {i: reader.diagram(self.stages[i - 1]["diagram"]) for i in (11, 12)}
        self.pure_to_raw = {p: (q, r) for p, q, r in source["stage_to_raw_chart"]}
        self.initial_orders = source["cyclic_orders"]
        self.expected = invariants(self.link)
        self.used_labels = set(reader.labels(self.link))
        self.initial = self.level()
        assert {k: v for k, v in self.initial.items() if k != "normalized_chart"} == {
            k: v for k, v in source.items() if k != "normalized_chart"
        }
        self.intervals = material["levels"][-1]["lower_attaching_intervals"]
        self.feet = material["levels"][-1]["lower_foot_paths"]

    def inspect_next(self, level):
        if self.saved == 11:
            return super().inspect_next(level)
        mapping = self.mapping()
        stage = self.stages[12]
        rows = EIGHT["mark_rows"](self.link, self.offsets, self.marks, self.sources)
        assert canonical(rows) == level["marks"]
        report = SUPPORT["support_data"](self.link, stage, mapping, self.offsets, rows, self.pure_labels)
        return canonical(report | {"saved_move_index": 12, "executed": False})

    def triangle(self, raw_face):
        target = cycle(rename(d, self.offsets) for d in raw_face)
        face, = [f for f in simplify.possible_type_III_moves(self.link) if cycle(map(label, f)) == target]
        signs = crossing_signs(self.link)
        edges, arrows = edge_map(self.link), arrow_map(self.link)
        stubs = [(across(d), across(edges[d])) for d in map(label, face)]
        before_paths = [PRIOR["chain"](pair, edges, arrows, self.offsets) for pair in stubs]
        old_raw = {d: self.raw(d) for d in edges}
        germ_map = HELPERS["triangle_map"](face)
        marks, rotations = HELPERS["triangle"](self.link, face, list(self.marks.values()))
        self.marks = dict(zip(self.marks, marks, strict=True))
        self.offsets = MOVES["update_offsets"](self.offsets, rotations)
        after_edges, after_arrows = edge_map(self.link), arrow_map(self.link)
        renamed = {d: rename(germ_map.get(d, d), rotations) for d in edges}
        assert len(set(renamed.values())) == len(renamed)
        assert after_edges == {renamed[d]: renamed[e] for d, e in edges.items()}
        assert after_arrows == {renamed[d]: a for d, a in arrows.items()}
        assert crossing_signs(self.link) == signs
        after_paths = [PRIOR["chain"](tuple(renamed[d] for d in pair), after_edges, after_arrows,
                                    self.offsets) for pair in stubs]
        corners = {d[0] for d in target}
        inverse, = [cycle(self.raw(label(d)) for d in f)
                    for f in simplify.possible_type_III_moves(self.link)
                    if {label(d)[0] for d in f} == corners]
        return canonical(dict(
            raw_support=raw_face, normalized_support=target, raw_inverse_support=inverse,
            normalized_inverse_support=cycle(rename(d, self.offsets) for d in inverse),
            crossing_signs_before=sorted((c, signs[c]) for c in corners),
            crossing_signs_after=sorted((c, signs[c]) for c in corners),
            strand_paths=[dict(before=a, after=b) for a, b in zip(before_paths, after_paths, strict=True)],
            complete_adjacency_and_arrow_correspondence=True,
        ))

    def step(self, move, final=False):
        kind, raw = move
        raw_face = cycle(map(tuple, raw["face"] if isinstance(raw, dict) else raw))
        target = cycle(rename(d, self.offsets) for d in raw_face)
        sides, faces, interior, exterior = MOVES["triangle_region"](
            self.link, self.stages[self.saved], self.mapping()
        )
        assert target in interior | exterior
        region = "interior" if target in interior else "side-adjacent exterior"
        face = faces[target]
        arrows, edges = arrow_map(self.link), edge_map(self.link)
        signs = crossing_signs(self.link)
        corners = {d[0] for d in target}
        participants = {abs(arrows[d]) - 1 for d in target}
        if kind in ("mixed RIII", "pure RIII"):
            pure = kind == "pure RIII"
            assert (max(participants) < 2) == pure
            if pure:
                assert final and self.saved == 11
                assert all(len(side) == 1 for side in sides)
                assert target == cycle(label(side[0]) for side in sides)
            result = self.triangle(raw_face)
            if pure:
                self.saved += 1
            return dict(result, kind=kind, region=region, participant_slots=sorted(participants))

        result = self.type_II(kind, raw, raw_face, target, face, participants, signs, edges, arrows, corners)
        return dict(result, kind=kind, region=region)

    def type_II(self, kind, raw, raw_face, target, face, participants, signs, edges, arrows, corners):
        """Verify the ordered heights, the local splice and exact affine pieces."""
        if kind == "inverse mixed RII":
            positions = [rename(tuple(d), self.offsets) for d in raw["ports"]]
            face_darts = {label(d): d for d in face}
            assert positions[0] not in (positions[1], edges[positions[1]])
            ports = [face_darts[d] for d in positions]
            participants = {abs(arrows[d]) - 1 for d in positions}
            assert len(participants & {0, 1}) == len(participants & {2, 3}) == 1
            added = set(raw["new_labels"])
            assert len(added) == 2 and not added & self.used_labels
            self.used_labels.update(added)
            old_offsets = self.offsets.copy()
            self.offsets, self.marks, paths = MOVES["move_birth"](
                self.link, self.offsets, self.marks, ports, raw["new_labels"]
            )
            new_edges = edge_map(self.link)
            remap = {d: rename(rename(d, old_offsets, True), self.offsets) for d in edges}
            modified = set(positions) | {edges[d] for d in positions}
            assert all(new_edges[remap[d]] == remap[edges[d]] for d in edges.keys() - modified)
            assert set(new_edges) - set(remap.values()) == {(c, d) for c in added for d in range(4)}
            for direction, path, port in zip((1, 0), paths, positions, strict=True):
                assert [row["mate_normalized"][1] % 2 for row in path["after"][:-1]] == [direction] * 2
                for foot in self.intervals.values():
                    for piece in foot["normalized"]:
                        d, e = map(tuple, piece["directed_joint_edge"])
                        a, b = map(lambda x: Fraction(*x), piece["closed_joint_interval"])
                        if (d, e) == (edges[port], port):
                            a, b = 1 - b, 1 - a
                        if {d, e} == {port, edges[port]}:
                            assert b < Fraction(path["cuts"][0]) or Fraction(path["cuts"][1]) < a
            before_signs, after_signs = {}, {c: crossing_signs(self.link)[c] for c in added}
            assert set(after_signs.values()) == {-1, 1}
            assert crossing_signs(self.link) == signs | after_signs
        else:
            assert kind == "mixed RII deletion" and len(target) == len(corners) == 2
            assert max(participants) >= 2
            assert sorted(signs[c] for c in corners) == [-1, 1]
            assert {tuple(d[1] % 2 for d in (p, edges[p])) for p in target} == {(0, 0), (1, 1)}
            rotations, self.marks, old_paths = EIGHT["delete_bigon"](
                self.link, face, self.offsets, self.marks
            )
            self.offsets = MOVES["update_offsets"](self.offsets, rotations)
            paths = EIGHT["trace_strands"](self.link, old_paths, set(), self.offsets)
            for path in paths:
                path["joined_target_pieces"] = [["0", "1/3"], ["1/3", "2/3"], ["2/3", "1"]]
            before_signs, after_signs = {c: signs[c] for c in corners}, {}
            assert crossing_signs(self.link) == {c: s for c, s in signs.items() if c not in corners}
        return canonical(dict(
            raw_support=raw_face, normalized_support=target, participant_slots=sorted(participants),
            crossing_signs_before=sorted(before_signs.items()), crossing_signs_after=sorted(after_signs.items()),
            strand_paths=paths, complete_adjacency_and_arrow_correspondence=True,
        ))

    def verify_first_intervals(self, step, fits):
        support_edges = {
            frozenset((tuple(row["dart_raw"]), tuple(row["mate_raw"])))
            for strand in step["strand_paths"] for row in strand["before"]
        }
        edges = edge_map(self.link)
        for foot in self.feet:
            coordinate, = self.intervals[foot["mark"]]["raw"]
            d, e = map(tuple, coordinate["directed_joint_edge"])
            assert frozenset((d, e)) not in support_edges
            assert edges[rename(d, self.offsets)] == rename(e, self.offsets)
            assert coordinate["closed_pure_interval"] == [[5, 12], [7, 12]]
            mark, = [row for row in fits["marks"] if row["mark"] == foot["mark"]]
            assert [mark["dart_raw"], mark["mate_raw"]] == [list(d), list(e)]
        return self.intervals


def current_marks(level, names):
    return {row["mark"]: row for row in level["marks"] if row["mark"] in names}


def independent_first():
    for path, expected in INPUTS.items():
        assert digest(BASE / path) == expected, path
    replay = Replay()
    before = replay.initial
    rim_before = replay.inspect_next(before)
    assert rim_before["side_lengths"] == [5, 3, 3]
    step = replay.step(["mixed RIII", FIRST])
    assert step["region"] == "interior" and step["normalized_support"] == [[29, 1], [58, 0], [64, 1]]
    after = replay.level()
    assert (before["checked_darts"], after["checked_darts"]) == (236, 236)
    assert (before["checked_pure_darts"], after["checked_pure_darts"]) == (56, 56)
    assert before["ordered_pure_arrows"] == after["ordered_pure_arrows"] == [[0, 1], [1, 1]]
    rim_after = replay.inspect_next(after)
    assert rim_after["side_lengths"] == [4, 3, 2]
    assert rim_before["marks_at_support"]["disk-3"]["region"] == "boundary"
    assert rim_after["marks_at_support"]["disk-3"]["region"] == "incident exterior"
    assert rim_before["marks_at_support"]["disk-6"]["region"] == rim_after["marks_at_support"]["disk-6"]["region"] == "interior"
    SUPPORT["check_mark"](before["marks"], "disk-3", (64, 2), (29, 1), (1, 3))
    SUPPORT["check_mark"](after["marks"], "disk-3", (29, 3), (64, 0), (1, 3))
    intervals = replay.verify_first_intervals(step, after)
    check = Replay()
    check.step(["mixed RIII", FIRST])
    inverse = check.triangle(tuple(map(tuple, step["raw_inverse_support"])))
    compare_chart(check.link, before["normalized_chart"], {})
    restored = check.level()
    assert restored == before
    assert check.verify_first_intervals(step, restored) == intervals
    names = ("disk-3", "disk-6", "Rplus", "foot-1", "foot-2")
    affected = {a["mark"]: {"before": a, "after": b}
                for a, b in zip(before["marks"], after["marks"], strict=True) if a != b}
    assert set(affected) == {"disk-3"}
    result = dict(
        task="SSR-E03ba", date="2026-11-30", timezone="America/New_York",
        intended_author="Edward B. Baker III", assistance="OpenAI Codex",
        requested_dispatch="gpt-6.2-sol/ultra", exact_serving_telemetry="unavailable",
        request_baseline="55f7b9737ede", spherogram=version("spherogram"), snappy=version("snappy"),
        input_sha256=dict(INPUTS, request=digest(REQUEST)),
        ordered_components=["I0", "I1", "m", "gamma_u"],
        retained_movie_context=replay.context,
        levels=[before, after], steps=[step], support=[rim_before, rim_after],
        named_positions_before_after=[current_marks(level, names) for level in (before, after)],
        changed_marks=affected, closed_lower_attaching_intervals=intervals, immediate_inverse=inverse,
        inverse_restores_all_236_joint_darts_signs_arrows_and_21_mark_rows=True,
    )
    return replay, result


def replay_pure_stages():
    """Check both archived bands and the pure closure carried by their signed endpoint map."""
    movie = EIGHT["movie"]
    stages = [read(BASE / f"row1_movie/stage_{i}.json") for i in (1, 2)]
    inputs, source, bands = stages[0]["input"], [], []
    assert inputs == stages[1]["input"]
    for name, band_record in zip(("source_link", "stored_intermediate"), inputs["bands"], strict=True):
        source.append(reader.diagram(inputs[name]))
        band = Band(band_record["spec"])
        assert canonical(band.cs_along_top) == band_record["slots"]
        assert band.arc_is_under == band_record["strand_under_band"]
        assert band.num_twist == band_record["half_twists"]
        bands.append(band)
    endpoints, cap_slots, direct_outputs = [], [], []
    for archived, link, band in zip(stages, source, bands, strict=True):
        start = add_one_band(link, band)
        direct_outputs.append(start)
        compare_chart(start, archived["start"], {})
        readback = canonical(movie.band_witness(link, band, start))
        stage = archived["stage"]
        assert readback == inputs["bands"][stage - 1]["witness"]
        live, splits = list(range(len(start.link_components))), []
        result = start
        for i, row in enumerate(archived["search"]["moves"], 1):
            result, live, new_splits = movie.apply_move(result, row["move"], live, splits)
            compare_chart(result, row["diagram"], {})
            assert row["live_components"] == live
            assert row["isolated_components"] == new_splits
            if new_splits != splits:
                cap_slots.append([stage, i, new_splits[len(splits):]])
            splits = new_splits
        compare_chart(result, archived["search"]["endpoint"], {})
        endpoints.append(result)
    combined = stages[0]["search"]
    mapping, = movie.chart_maps(endpoints[0], source[1])
    endpoint_map = canonical(movie.transport_report(endpoints[0], mapping, bands[1]))
    assert combined["endpoint_maps"] == [endpoint_map]
    assert endpoint_map["component_images_and_arrow_multipliers"] == [[0, 1], [1, -1]]
    carried = movie.carry_second_band(endpoints[0], source[1], bands[1], direct_outputs[1])
    assert canonical(carried) == combined["carried_second_band"]
    assert cap_slots == [[2, 5, [1]], [2, 8, [2]], [2, 9, [0]]]
    assert not endpoints[1].crossings and endpoints[1].unlinked_unknot_components == 3
    return dict(
        scope="pure movie of the original row-1 disk",
        band_records_replayed=inputs["bands"],
        stage_1_operations=len(combined["moves"]),
        stage_2_operations=len(stages[1]["search"]["moves"]),
        signed_endpoint_map=endpoint_map,
        cap_events=cap_slots, cap_order=["U1", "U2", "U0"],
    )


def check_closed_intervals(replay, level, step):
    edges = edge_map(replay.link)
    affected = set()
    for strand in step["strand_paths"]:
        path = strand["before"] if isinstance(strand["before"], list) else [strand["before"]]
        affected.update(frozenset((tuple(row["dart_raw"]), tuple(row["mate_raw"]))) for row in path)
    for mark, interval in replay.intervals.items():
        rows = current_marks(level, (mark,))
        raw, = interval["raw"]
        normalized, = interval["normalized"]
        d, e = map(tuple, raw["directed_joint_edge"])
        assert frozenset((d, e)) not in affected
        dn, en = rename(d, replay.offsets), rename(e, replay.offsets)
        assert edges[dn] == en
        assert normalized["directed_joint_edge"] == [list(dn), list(en)]
        assert [rows[mark]["dart_raw"], rows[mark]["mate_raw"]] == [list(d), list(e)]
        a, b = [Fraction(*t) for t in normalized["closed_joint_interval"]]
        assert a < Fraction(*rows[mark]["fraction_from_dart_to_mate"]) < b


def replay_selection(replay, result, moves, success):
    assert 1 <= len(moves) <= (16 if success else 15)
    assert sum(kind == "inverse mixed RII" for kind, _ in moves) <= 3
    assert moves[0][0] == "mixed RIII" and cycle(map(tuple, moves[0][1])) == FIRST
    assert (moves[-1][0] == "pure RIII") == success
    if len(moves) >= 2 and moves[1][0] == "mixed RIII":
        assert cycle(map(tuple, moves[1][1])) != tuple(map(tuple, result["steps"][0]["raw_inverse_support"]))
    for i, move in enumerate(moves[1:], start=2):
        step = replay.step(move, final=i == len(moves) and success)
        level = replay.level()
        check_closed_intervals(replay, level, step)
        assert level["checked_pure_darts"] == 56
        assert level["ordered_pure_arrows"] == [[0, 1], [1, 1]]
        assert level["saved_pure_move"] == (12 if i == len(moves) and success else 11)
        result["steps"].append(step)
        result["levels"].append(level)
        result["support"].append(replay.inspect_next(level))
    result["literal_saved_move_12"] = success
    result["both_closed_attaching_intervals_on_checked_directed_edges_at_every_level"] = True
    if success:
        assert result["support"][-2]["side_lengths"] == [1, 1, 1]
        result["archived_pure_movie_replay"] = replay_pure_stages()
    return result


def check_chart_level(level, proposed):
    link = reader.diagram(level["normalized_chart"])
    offsets = dict(level["raw_to_normalized_slot_rotations"])
    compare_chart(link, proposed["endpoint_raw"], offsets)
    compare_chart(link, proposed["endpoint_normalized"], {})
    assert proposed["crossings"] == level["crossings"]
    assert proposed["darts"] == level["checked_darts"]
    assert proposed["faces"] == level["plane_faces"]
    assert proposed["signed_data"] == level["signed_invariants"]
    assert proposed["attaching_coefficients"] == level["attaching_coefficients"]
    if "marks" in proposed:
        assert proposed["marks"] == level["marks"]

    normalized_faces = [cycle(map(label, f)) for f in link.faces()]
    raw_faces = [cycle(rename(d, offsets, True) for d in f) for f in normalized_faces]
    assert sorted(raw_faces) == sorted(cycle(map(tuple, f)) for f in proposed["face_cycles_raw"])
    assert sorted(normalized_faces) == sorted(cycle(map(tuple, f)) for f in proposed["face_cycles_normalized"])

    pure = reader.retain(link, [0, 1])
    edges, arrows = edge_map(pure), arrow_map(pure)
    projection = proposed["pure_projection"]
    assert projection["saved_move_index"] == level["saved_pure_move"] - 1
    assert projection["checked_darts"] == level["checked_pure_darts"] == len(edges)
    assert projection["matched_both_arrows"] and level["ordered_pure_arrows"] == [[0, 1], [1, 1]]
    for convention in ("raw", "normalized"):
        stage_map = level[f"stage_to_{convention}_chart"]
        assert projection[f"stage_to_{convention}_chart"] == stage_map
        rows = []
        for stage, joint, rotation in stage_map:
            for slot in range(4):
                dart = joint, (slot + rotation) % 4
                normalized = rename(dart, offsets) if convention == "raw" else dart
                mate = edges[normalized]
                if convention == "raw":
                    mate = rename(mate, offsets, True)
                rows.append(((stage, slot), dart, mate, arrows[normalized]))
        assert projection[f"projected_{convention}_directed_twins"] == canonical(rows)
    return link, offsets


def check_support_level(support, proposed, link, offsets):
    sides = support["side_subedges"]
    assert support["side_lengths"] == proposed["side_lengths"]
    for convention in ("raw", "normalized"):
        assert proposed[f"side_subedges_{convention}"] == [[row[convention] for row in s] for s in sides]
        assert proposed[f"side_edges_{convention}"] == [
            [[row[convention], row[f"mate_{convention}"]] for row in s] for s in sides
        ]
        for side, role in (("interior", "interior"), ("exterior", "side_neighbor")):
            recorded = {cycle(map(tuple, face)) for face in proposed[f"{side}_faces_{convention}"]}
            assert recorded == {cycle(map(tuple, face)) for face in support[f"{convention}_{role}_faces"]}
    SUPPORT["compare_visits"](proposed["side_visits"], [side["visits"] for side in support["side_counts"]])
    audit = support.get("face_audit", support.get("small_faces"))
    SUPPORT["compare_choices"](proposed["permitted_mixed_moves_excluding_births"], audit)
    legal = {cycle(map(label, f)) for f in simplify.possible_type_III_moves(link)}
    small = {cycle(map(tuple, row["raw_face"])): row for row in audit if 1 <= len(row["raw_face"]) <= 3}
    recorded = {cycle(map(tuple, row["face_raw"])): row for row in proposed["short_face_tests"]}
    assert small.keys() == recorded.keys()
    for face, row in recorded.items():
        actual = small[face]
        signs = dict(actual["crossing_signs"])
        assert row["signs"] == [signs[d[0]] for d in row["face_raw"]]
        normal = tuple(rename(tuple(d), offsets) for d in row["face_raw"])
        assert list(map(list, normal)) == row["face_normalized"]
        assert row["height_parities"] == [d[1] % 2 for d in normal]
        assert cycle(normal) == cycle(map(tuple, actual["normalized_face"]))
        assert row["deletion_or_flip_legal"] == (cycle(normal) in legal or actual["legal_mixed_II"])


def directed_path(rows, convention, forward):
    letters = ("dart", "mate") if forward else ("mate", "dart")
    return [[row[f"{end}_{convention}"] for end in letters] for row in (rows if forward else rows[::-1])]


def check_step(step, proposed, old_level, new_level):
    assert proposed["kind"] == step["kind"]
    assert proposed["support_is_interior"] == (step["region"] == "interior")
    for name in ("raw", "normalized"):
        assert cycle(map(tuple, step[f"{name}_support"])) == cycle(map(tuple, proposed[f"support_face_{name}"]))
    for when in ("before", "after"):
        assert sorted(proposed[f"crossing_signs_{when}"]) == step[f"crossing_signs_{when}"]
    match_count = 0
    for local in step["strand_paths"]:
        before = local["before"] if isinstance(local["before"], list) else [local["before"]]
        paths = dict(before=before, after=local["after"])
        for forward in (True, False):
            arrow = before[0]["signed_component"] * (1 if forward else -1)
            for expected in proposed["strands"]:
                if expected["signed_component"] != arrow:
                    continue
                if all(expected[key] == directed_path(paths[when], name, forward)
                       for when in ("before", "after") for name in ("raw", "normalized")
                       if (key := f"path_{when}_{name}") in expected):
                    match_count += 1
                    for when, rows in paths.items():
                        if f"heights_{when}" in expected:
                            bits = [d[1][1] % 2 for d in directed_path(rows, "normalized", forward)[:-1]]
                            assert expected[f"heights_{when}"] == ["over" if bit else "under" for bit in bits]
    assert match_count == len(step["strand_paths"]) == len(proposed["strands"])

    inverse = proposed["inverse_face_raw"]
    if not inverse:
        assert step["kind"] == "mixed RII deletion"
        return
    check = Replay()
    check.link = reader.diagram(new_level["normalized_chart"])
    check.offsets = dict(new_level["raw_to_normalized_slot_rotations"])
    check.marks = {}
    face = cycle(rename(tuple(d), check.offsets) for d in inverse)
    assert face == cycle(map(tuple, proposed["inverse_face_normalized"]))
    if step["kind"] == "inverse mixed RII":
        bigon, = [f for f in check.link.faces() if cycle(map(label, f)) == face]
        rotations, _, _ = EIGHT["delete_bigon"](check.link, bigon, check.offsets, {})
        check.offsets = MOVES["update_offsets"](check.offsets, rotations)
    else:
        assert cycle(map(tuple, inverse)) == cycle(map(tuple, step["raw_inverse_support"]))
        check.triangle(cycle(map(tuple, inverse)))
    compare_chart(check.link, old_level["normalized_chart"], {})
    assert check.offsets == dict(old_level["raw_to_normalized_slot_rotations"])
    assert proposed["inverse_face_recovers_exact_joint_chart"]


def compare_material(result, material_path):
    material = read(material_path)
    assert result["producer_word_sha256"] == material["production_word_sha256"]
    assert result["retained_movie_context"] == material["retained_movie_context"]
    assert result["literal_saved_move_12"] == material["literal_pure_move_12_completed"]
    assert material["exact_round_trip_of_all_21_rows_and_both_closed_attaching_intervals"]
    for level, peer in zip(result["levels"], material["levels"], strict=True):
        link = reader.diagram(level["normalized_chart"])
        offsets = dict(level["raw_to_normalized_slot_rotations"])
        compare_chart(link, peer["endpoint_raw"], offsets)
        compare_chart(link, peer["endpoint_normalized"], {})
        for key in ("marks", "cyclic_orders", "signed_invariants"):
            assert level[key] == peer[key], key
        for actual, expected in zip(level["ordered_open_intervals"], peer["ordered_open_intervals"], strict=True):
            assert actual == {key: expected[key] for key in actual}
        for name, baseline in result["closed_lower_attaching_intervals"].items():
            interval = peer["lower_attaching_intervals"][name]
            for convention in ("raw", "normalized"):
                assert interval[convention] == baseline[convention]

    result["peer_material_comparison"] = dict(
        sha256=digest(material_path), all_21_mark_rows_agree_at_every_level=True,
        both_closed_attaching_intervals_agree_in_both_joint_conventions=True,
        signed_charts_and_oriented_foot_to_foot_punctures_agree_at_every_level=True,
    )


def check_word(replay, result, path):
    assert result == read(HERE / "first.json"), "first geometry changed after independent capture"
    word = read(path)
    certificate = word["certificate"]
    assert word["ordered_components"] == result["ordered_components"]
    assert word["retained_movie_context"] == result["retained_movie_context"]
    result = replay_selection(replay, result, certificate["moves"], word["success"])
    for i, (level, proposed) in enumerate(zip(result["levels"], certificate["levels"], strict=True)):
        link, offsets = check_chart_level(level, proposed)
        final = i == len(certificate["moves"]) and word["success"]
        assert level["saved_pure_move"] == (12 if final else 11)
        support = result["support"][i]
        stored_support = proposed["next_pure_support"] if final else proposed
        check_support_level(support, stored_support, link, offsets)
        if final:
            assert support["saved_move_index"] == stored_support["saved_move_index"] == 12
            assert support["pure_move"] == stored_support["saved_pure_move"]
            assert support["executed"] == stored_support["executed"] is False
    for i, (step, proposed) in enumerate(zip(result["steps"], certificate["replay_steps"], strict=True)):
        check_step(step, proposed, result["levels"][i], result["levels"][i + 1])
    last_level = result["levels"][-1]
    assert certificate["stage_to_endpoint_chart"] == last_level["stage_to_raw_chart"]
    assert certificate["signed_data"] == last_level["signed_invariants"]
    assert certificate["component_map"] == [[i, 1] for i in range(4)]
    assert word["handle_framings"] == [["m", 3], ["gamma_u", 0], ["gamma_l", 0]]
    compare_chart(replay.link, certificate["endpoint"], replay.offsets)
    compare_chart(replay.link, certificate["endpoint_normalized"], {})
    path_mark = BASE / "row1_move9_corner_marks/arm_a.json"
    arm_a, = [row for row in read(path_mark)["levels"][-1]["marks"] if row["mark"] == "disk-1"]
    assert word["static_A_comparison"]["puncture_1"] == arm_a
    SUPPORT["check_mark"]([arm_a], "disk-1", (39, 1), (25, 1), (2, 3))
    result.update(
        producer_word_sha256=digest(path),
        exact_production_chart_face_strand_arrow_and_inverse_agreement=True,
        first_two_production_levels_agree_on_all_named_marks=True,
        static_A_comparison=word["static_A_comparison"],
    )
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--first-only", action="store_true")
    parser.add_argument("--word", type=Path, default=WORD)
    parser.add_argument("--material", type=Path, default=MATERIAL)
    args = parser.parse_args()
    replay, result = independent_first()
    if not args.first_only:
        result = check_word(replay, result, args.word)
        compare_material(result, args.material)
    print(json.dumps(result, indent=1))


if __name__ == "__main__":
    main()
