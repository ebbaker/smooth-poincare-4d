#!/usr/bin/env python3
"""Independent signed and marked Spherogram replay of SSR-E03bd."""

import argparse
from fractions import Fraction
from importlib.metadata import version
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REQUEST = BASE.parents[2] / "research-progress/handoffs/REQUEST_SSR_E03_MOVE13_20261130.md"
WORD = BASE / "row1_move13_faces/word.json"
MATERIAL = BASE / "row1_move13_marks/receipt.json"
PRIOR = runpy.run_path(str(BASE / "row1_move12_check/replay.py"))
MOVES, EIGHT, SUPPORT = (PRIOR[k] for k in ("MOVES", "EIGHT", "SUPPORT"))
reader, simplify = PRIOR["reader"], PRIOR["simplify"]
read, digest, label, cycle = (PRIOR[k] for k in ("read", "digest", "label", "cycle"))
rename, edge_map, arrow_map = (PRIOR[k] for k in ("rename", "edge_map", "arrow_map"))
compare_chart, crossing_signs, invariants, canonical = (
    PRIOR[k] for k in ("compare_chart", "crossing_signs", "invariants", "canonical")
)
FIRST = ((36, 3), (51, 2), (54, 0))
PURE_FEET = BASE / "row1_move5_feet/receipt.json"
INPUTS = {
    "row1_move12_faces/word.json": "da386bcc4b4b5b413132edf182b1f6279583c1ca24cc5d16c898e370bfff9a64",
    "row1_move12_check/receipt.json": "297569574a976ba82f2320c2614e8e4d16d4b2b80b14d567701a53928a6f2360",
    "row1_move12_marks/receipt.json": "5a0be7068f146d4603036a27104959f26231f731b2cce03a878e323783dbd512",
    **{key: value for key, value in PRIOR["PRIOR"]["INPUTS"].items()
       if "stage_" in key or "arm_a" in key or "move5_feet" in key},
}
ZERO, ONE = Fraction(0), Fraction(1)
FULL = (ZERO, ONE)


def ratio(q):
    return [q.numerator, q.denominator]


def edge_row(row, key, reverse=False):
    return tuple(tuple(row[f"{end}_{key}"]) for end in (("mate", "dart") if reverse else ("dart", "mate")))


def path_edges(strand, when, key):
    path = strand[when]
    return [edge_row(row, key) for row in (path if isinstance(path, list) else [path])]


def mirror(bounds):
    return 1 - bounds[1], 1 - bounds[0]


def affine(bounds, source, target):
    a, b = source
    c, d = target
    return tuple(c + (q - a) * (d - c) / (b - a) for q in bounds)


def directed_pieces(step, convention):
    """Read exact edge charts in both arrows from the independently replayed strands."""
    pieces = {}
    for path in step["strand_paths"]:
        before = path_edges(path, "before", convention)
        after = path_edges(path, "after", convention)
        if step["kind"] == "inverse mixed RII":
            cuts = (ZERO, *map(Fraction, path["cuts"]), ONE)
            rows = ((before[0], interval, edge, FULL)
                    for interval, edge in zip(zip(cuts, cuts[1:]), after, strict=True))
        elif step["kind"] == "mixed RII deletion":
            cuts = (ZERO, Fraction(1, 3), Fraction(2, 3), ONE)
            rows = ((edge, FULL, after[0], interval)
                    for edge, interval in zip(before, zip(cuts, cuts[1:]), strict=True))
        else:
            rows = ((a, FULL, b, FULL) for a, b in zip(before, after, strict=True))
        for a, interval, b, target in rows:
            pieces.setdefault(a, set()).add((interval, b, target))
            pieces.setdefault(a[::-1], set()).add((mirror(interval), b[::-1], mirror(target)))
    return pieces


def material_pieces(step, convention, inverse):
    active = directed_pieces(step, convention)
    if not inverse:
        return active
    reverse = {}
    for start, pieces in active.items():
        for src, end, dst in pieces:
            reverse.setdefault(end, set()).add((dst, start, src))
    return reverse


def transport_intervals(intervals, step, before, after, inverse=False):
    """Map each closed protected piece and preserve its ordered pure material labels."""
    result = {}
    conventions = ("raw", "normalized")
    maps = {key: material_pieces(step, key, inverse) for key in conventions}
    old, new = (after, before) if inverse else (before, after)
    for name, source in intervals.items():
        result[name] = {key: [] for key in conventions}
        for key, active in maps.items():
            for row in source[key]:
                edge = tuple(map(tuple, row["directed_joint_edge"]))
                bounds = tuple(Fraction(*q) for q in row["closed_joint_interval"])
                if edge not in active:
                    image = tuple(rename(rename(d, old, True), new) for d in edge) if key == "normalized" else edge
                    candidates = {(FULL, image, FULL)}
                else:
                    candidates = active[edge]
                (src, dest, dst), = [p for p in candidates if p[0][0] <= bounds[0] <= bounds[1] <= p[0][1]]
                result[name][key].append(dict(row, directed_joint_edge=dest,
                                              closed_joint_interval=list(map(ratio, affine(bounds, src, dst)))))
    return canonical(result)


def transport_marks(marks, step, edges, before, after, inverse=False):
    """Check point images using the reconstructed interval pieces."""
    active = material_pieces(step, "normalized", inverse)
    old, new = (after, before) if inverse else (before, after)
    mapped = {}
    for name, (dart, q) in marks.items():
        edge = dart, edges[dart]
        if edge in active:
            (src, dest, dst), = [p for p in active[edge] if p[0][0] < q < p[0][1]]
            mapped[name] = dest[0], affine((q,), src, dst)[0]
        else:
            mapped[name] = rename(rename(dart, old, True), new), q
    return mapped


class Replay(PRIOR["Replay"]):
    def __init__(self):
        receipt = read(BASE / "row1_move12_check/receipt.json")
        tracked = read(BASE / "row1_move12_marks/receipt.json")
        self.context = receipt["retained_movie_context"]
        assert self.context == tracked["retained_movie_context"]
        source = receipt["levels"][-1]
        self.link = reader.diagram(source["normalized_chart"])
        self.offsets = dict(source["raw_to_normalized_slot_rotations"])
        compare_chart(self.link, source["normalized_chart"], {})
        raw = read(BASE / "row1_move12_faces/word.json")["certificate"]["levels"][-1]
        compare_chart(self.link, raw["endpoint_raw"], self.offsets)
        compare_chart(self.link, tracked["levels"][-1]["endpoint_raw"], self.offsets)
        self.sources = source["marks"]
        self.marks = SUPPORT["as_mark_objects"](self.sources)
        assert self.sources == tracked["levels"][-1]["marks"]
        self.signs = {row["mark"]: row["intersection_sign"]
                      for row in self.sources if row["kind"] == "puncture"}
        self.saved = 12
        self.stages = read(BASE / "row1_movie/stage_1.json")["search"]["moves"]
        self.targets = {i: reader.diagram(self.stages[i - 1]["diagram"]) for i in (12, 13)}
        self.pure_to_raw = {p: (q, r) for p, q, r in source["stage_to_raw_chart"]}
        self.initial_orders = source["cyclic_orders"]
        self.expected = invariants(self.link)
        self.used_labels = set(reader.labels(self.link))
        self.intervals = {name: {key: row[key] for key in ("raw", "normalized")}
                          for name, row in tracked["levels"][-1]["lower_attaching_intervals"].items()}
        self.pure_feet = read(PURE_FEET)["inverse_levels_17_through_5"]
        self.initial = self.level()

    def inspect_next(self, level):
        link, offsets, mapping = self.link, self.offsets, self.mapping()
        stage = self.stages[self.saved]
        rows = EIGHT["mark_rows"](link, offsets, self.marks, self.sources)
        assert canonical(rows) == level["marks"]
        if stage["move"][0] == "RIII":
            sides, _, interior, exterior = MOVES["triangle_region"](link, stage, mapping)
            report = MOVES["support"](link, stage, mapping, offsets, rows)
        else:
            assert self.saved == 13 and stage["move"] == ["RII", 1, [1, 6]]
            saved_face, = stage["supporting_faces"]
            assert saved_face == [[6, 1], [1, 0]]
            helpers = SUPPORT["REGION"]
            corners = [helpers["lift_dart"](d, link, mapping) for d in saved_face]
            sides = [helpers["joint_side"](d, mapping) for d in corners]
            for side, previous in zip(sides, sides[::-1], strict=True):
                assert side[-1].opposite() == previous[0].rotate(1)
            _, interior, exterior = helpers["face_region"](link, sides)
            report = helpers["support_report"](link, sides, interior, exterior, offsets, stage["move"])
            report["corners_raw"] = [self.raw(label(d)) for d in corners]
            report["corners_normalized"] = list(map(label, corners))
            report["saved_pure_face"] = saved_face
            report["literal_support_present"] = all(len(side) == 1 for side in sides)
        signed = SUPPORT["PRIOR"]["side_counts"](sides, self.pure_labels, arrow_map(link),
                                               edge_map(link), crossing_signs(link))
        for side in signed:
            for visit in side["visits"]:
                visit["raw_visit"] = self.raw(visit["normalized_visit"])
                visit["spectator_height"] = "over" if visit["pure_height"] == "under" else "under"
        audit = self.face_rows(interior, exterior, rows)
        return canonical(report | dict(
            saved_move_index=self.saved, executed=False, side_counts=signed, face_audit=audit,
            permitted_excluding_births=[row for row in audit if row["legal_mixed_III"] or row["legal_mixed_II"]],
        ))

    def step(self, move, final=False):
        kind, provided = move
        raw_face = cycle(map(tuple, provided["face"] if isinstance(provided, dict) else provided))
        target = cycle(rename(d, self.offsets) for d in raw_face)
        sides, faces, interior, exterior = MOVES["triangle_region"](
            self.link, self.stages[self.saved], self.mapping()
        )
        assert target in interior | exterior
        region = "interior" if target in interior else "side-adjacent exterior"
        arrows, edges, signs = arrow_map(self.link), edge_map(self.link), crossing_signs(self.link)
        participants = {abs(arrows[d]) - 1 for d in target}
        offsets = self.offsets.copy()
        old_intervals, old_marks = self.intervals, self.marks.copy()
        if kind in ("mixed RIII", "pure RIII"):
            pure = kind == "pure RIII"
            assert (max(participants) < 2) == pure
            if pure:
                assert self.saved == 12 and final
                assert all(len(side) == 1 for side in sides)
                assert target == cycle(label(side[0]) for side in sides)
                assert self.stages[12]["move"] == ["RIII", [[4, 1], [1, 0], [16, 3]]]
            step = self.triangle(raw_face)
            if pure:
                self.saved = 13
        else:
            # Include every protected closed endpoint when finding the terminal
            # open gap for a birth, even if the endpoint has no separate name.
            endpoints = []
            if kind == "inverse mixed RII":
                for foot, conventions in self.intervals.items():
                    for piece, row in enumerate(conventions["normalized"]):
                        dart = tuple(row["directed_joint_edge"][0])
                        for index, q in enumerate(row["closed_joint_interval"]):
                            name = ("protected endpoint", foot, piece, index)
                            endpoints.append(name)
                            self.marks[name] = (dart, Fraction(*q))
            corners = {d[0] for d in target}
            step = self.type_II(kind, provided, raw_face, target, faces[target], participants,
                                signs, edges, arrows, corners)
            for name in endpoints:
                del self.marks[name]

        step.update(kind=kind, region=region)
        assert transport_marks(old_marks, step, edges, offsets, self.offsets) == self.marks
        assert transport_marks(self.marks, step, edge_map(self.link), offsets, self.offsets,
                               inverse=True) == old_marks
        self.intervals = transport_intervals(old_intervals, step, offsets, self.offsets)
        assert transport_intervals(self.intervals, step, offsets, self.offsets, inverse=True) == old_intervals
        return step

    def receiving_edges(self):
        mapping = self.mapping()
        helpers = SUPPORT["REGION"]
        edges, arrows = edge_map(self.link), arrow_map(self.link)
        result = {}
        for i, foot in enumerate(self.pure_feet[str(self.saved)], start=1):
            name = f"foot-{i}"
            start, end = (helpers["lift_dart"](foot[k], self.link, mapping) for k in ("dart", "mate"))
            route = helpers["joint_side"](start, mapping)
            assert route[-1].opposite() == end
            path = [(label(d), label(d.opposite())) for d in route]
            mark, fraction = self.marks[name]
            positions = []
            for row in self.intervals[name]["normalized"]:
                d, e = map(tuple, row["directed_joint_edge"])
                assert edges[d] == e and arrows[d] == -1
                assert (d, e) in path, (name, [d, e], [foot["dart"], foot["mate"]], path)
                positions.append(path.index((d, e)))
            assert positions == sorted(positions)
            assert any(d == mark and Fraction(*row["closed_joint_interval"][0]) < fraction
                       < Fraction(*row["closed_joint_interval"][1])
                       for row in self.intervals[name]["normalized"]
                       for d in (tuple(row["directed_joint_edge"][0]),))
            for raw, normalized in zip(self.intervals[name]["raw"], self.intervals[name]["normalized"], strict=True):
                assert canonical([rename(tuple(d), self.offsets) for d in raw["directed_joint_edge"]]
                                 ) == normalized["directed_joint_edge"]
                for key in ("closed_joint_interval", "closed_pure_interval"):
                    assert raw[key] == normalized[key]
            result[name] = dict(
                pure_edge=[foot["dart"], foot["mate"]], raw_joint_path=[(self.raw(d), self.raw(e)) for d, e in path],
                normalized_joint_path=path, raw_foot_edge=(self.raw(mark), self.raw(edges[mark])),
                joint_foot_fraction=ratio(fraction), pure_foot_fraction=foot["normalized_subedge_position"],
            )
        contact, q = self.marks["Lminus"]
        final = self.intervals["foot-2"]["normalized"][-1]
        assert contact == tuple(final["directed_joint_edge"][0])
        assert q == Fraction(*final["closed_joint_interval"][1])
        return canonical(result)


def first_replay():
    for name, expected in INPUTS.items():
        assert digest(BASE / name) == expected, name
    replay = Replay()
    before = replay.initial
    old_offsets, old_intervals = replay.offsets.copy(), replay.intervals
    before_support = replay.inspect_next(before)
    before_paths = replay.receiving_edges()
    assert old_intervals["foot-2"]["raw"] == [{
        "directed_joint_edge": [[23, 1], [51, 0]], "closed_joint_interval": [[1, 6], [1, 2]],
        "closed_pure_interval": [[5, 12], [7, 12]],
    }]
    assert before_support["side_lengths"] == [7, 1, 7]
    assert before["checked_darts"] == 252
    assert any(tuple(map(tuple, row["raw_face"])) == FIRST and row["region"] == "interior"
               for row in before_support["permitted_excluding_births"])
    step = replay.step(["mixed RIII", FIRST])
    assert step["normalized_support"] == [[36, 3], [51, 2], [54, 2]]
    after = replay.level()
    after_support = replay.inspect_next(after)
    after_paths = replay.receiving_edges()
    expected_interval = dict(old_intervals["foot-2"]["raw"][0], directed_joint_edge=[[23, 1], [36, 0]])
    assert replay.intervals["foot-2"] == {key: [expected_interval] for key in ("raw", "normalized")}
    assert replay.intervals["foot-1"] == old_intervals["foot-1"]
    SUPPORT["check_mark"](after["marks"], "foot-2", (23, 1), (36, 0), (1, 3))
    SUPPORT["check_mark"](after["marks"], "Lminus", (23, 1), (36, 0), (1, 2))
    assert before["checked_pure_darts"] == after["checked_pure_darts"] == 56
    assert before["ordered_pure_arrows"] == after["ordered_pure_arrows"] == [[0, 1], [1, 1]]
    assert after["checked_darts"] == 252 and after_support["side_lengths"] == [6, 1, 6]
    for i, crossing in ((0, 51), (2, 54)):
        assert crossing in {v["crossing"] for v in before_support["side_counts"][i]["visits"]}
        assert crossing not in {v["crossing"] for v in after_support["side_counts"][i]["visits"]}
    assert old_intervals == transport_intervals(replay.intervals, step, old_offsets, replay.offsets, inverse=True)
    control = Replay()
    control.link = reader.diagram(after["normalized_chart"])
    control.offsets = replay.offsets.copy()
    control.marks = SUPPORT["as_mark_objects"](after["marks"])
    undo = control.triangle(tuple(map(tuple, step["raw_inverse_support"]))) | {"kind": "mixed RIII"}
    compare_chart(control.link, before["normalized_chart"], {})
    assert control.level() == before
    assert old_intervals == transport_intervals(replay.intervals, undo, replay.offsets, control.offsets)
    named = ("foot-1", "foot-2", "Lminus", "disk-3", "disk-6", "Rplus")
    result = dict(
        task="SSR-E03bd", date="2026-11-30", timezone="America/New_York",
        intended_author="Edward B. Baker III", assistance="OpenAI Codex",
        requested_dispatch="gpt-6.2-sol/ultra", exact_serving_telemetry="unavailable",
        request_baseline="a3373c7d93f0", spherogram=version("spherogram"), snappy=version("snappy"),
        input_sha256=dict(INPUTS, request=digest(REQUEST)),
        ordered_components=["I0", "I1", "m", "gamma_u"], retained_movie_context=replay.context,
        levels=[before, after], steps=[step], support=[before_support, after_support],
        named_positions=[PRIOR["current_marks"](level, named) for level in (before, after)],
        closed_lower_attaching_intervals=[old_intervals, replay.intervals],
        receiving_pure_edges=[before_paths, after_paths],
        immediate_inverse=undo, exact_inverse_of_252_signed_joint_darts_all_arrows_and_material=True,
    )
    return replay, result


def immediate_controls():
    """Read the three actual second-operation options without any births."""
    _, first = first_replay()
    controls = []
    for audit in first["support"][-1]["permitted_excluding_births"]:
        replay, _ = first_replay()
        face = audit["raw_face"]
        replay.step(["mixed RIII", face])
        level = replay.level()
        live = replay.inspect_next(level)
        side_one = [(row["raw"], row["mate_raw"]) for row in live["side_subedges"][0]]
        interval = replay.intervals["foot-2"]["raw"]
        on_side_one = all(tuple(row["directed_joint_edge"]) in side_one for row in interval)
        if on_side_one:
            replay.receiving_edges()
        controls.append(dict(
            face=face, region=audit["region"], side_lengths=live["side_lengths"],
            protected_interval=interval, side_one=side_one, accepted_on_receiving_side=on_side_one,
        ))
    assert sum(row["accepted_on_receiving_side"] for row in controls) == 1
    return controls


def record_selection(replay, result, moves, success):
    assert 1 <= len(moves) <= 24
    assert sum(kind == "inverse mixed RII" for kind, _ in moves) <= 5
    assert moves[0][0] == "mixed RIII" and cycle(map(tuple, moves[0][1])) == FIRST
    assert (moves[-1][0] == "pure RIII") == success
    if len(moves) >= 2 and moves[1][0] == "mixed RIII":
        assert cycle(map(tuple, moves[1][1])) != cycle(map(tuple, result["steps"][0]["raw_inverse_support"]))
    for i, move in enumerate(moves[1:], start=2):
        final = i == len(moves) and success
        step = replay.step(move, final=final)
        level = replay.level()
        receiving = replay.receiving_edges()
        assert level["checked_pure_darts"] == 56
        assert level["ordered_pure_arrows"] == [[0, 1], [1, 1]]
        assert level["saved_pure_move"] == (13 if final else 12)
        if final:
            before = result["receiving_pure_edges"][-1]["foot-2"]
            assert before["pure_edge"] == [[4, 1], [16, 0]]
            assert receiving["foot-2"]["pure_edge"] == [[16, 2], [4, 3]]
            assert len(before["raw_joint_path"]) == len(receiving["foot-2"]["raw_joint_path"]) == 1
            a = tuple(map(tuple, before["raw_joint_path"][0]))
            b = tuple(map(tuple, receiving["foot-2"]["raw_joint_path"][0]))
            assert (FULL, b, FULL) in directed_pieces(step, "raw")[a]
            result["central_interval_convention"] = dict(
                pure_edge_before=before["pure_edge"], pure_edge_after=receiving["foot-2"]["pure_edge"],
                joint_directed_edge_before=a, joint_directed_edge_after=b,
                interval_pure_labels=[[5, 12], [7, 12]],
            )
        result["steps"].append(step)
        result["levels"].append(level)
        result["receiving_pure_edges"].append(receiving)
        result["closed_lower_attaching_intervals"].append(replay.intervals)
        result["support"].append(replay.inspect_next(level))
    result["literal_saved_move_13"] = success
    result["both_closed_intervals_and_endpoint_contact_checked_each_level"] = True
    result["immediate_zero_birth_controls"] = immediate_controls()
    if success:
        assert result["support"][-2]["side_lengths"] == [1, 1, 1]
    result["archived_pure_movie_replay"] = PRIOR["replay_pure_stages"]()
    return result


def replay_deletion_inverse(step, start, end):
    """Reinsert the two deleted crossings in their original signed local chart."""
    assert step["raw_support"] == [[23, 1], [69, 0]]
    assert step["crossing_signs_before"] == [[23, 1], [69, -1]]
    link = reader.diagram(end["normalized_chart"])
    offsets = dict(end["raw_to_normalized_slot_rotations"])
    ordered_ports = [(36, 0), (54, 0)]
    normal = [rename(d, offsets) for d in ordered_ports]
    face, = [f for f in link.faces() if set(normal) <= set(map(label, f))]
    f = {label(d): d for d in face}
    before_face = [rename(d, offsets, True) for d in map(label, face)]
    labels = [69, 23]
    rotations, _, _ = MOVES["move_birth"](link, offsets, {}, [f[d] for d in normal], labels)
    compare_chart(link, start["normalized_chart"], {})
    old_offsets = dict(start["raw_to_normalized_slot_rotations"])
    local_rotations = {label: (rotations[label] - old_offsets[label]) % 4 for label in rotations}
    assert {d: k for d, k in local_rotations.items() if k} == {23: 2, 69: 2}
    raw_darts_restored = len(edge_map(link))
    assert raw_darts_restored == start["checked_darts"]
    return canonical(dict(
        ordered_raw_birth_ports=ordered_ports, raw_support_face=cycle(before_face),
        reinserted_labels=labels, raw_return_rotations=[[23, 2], [69, 2]],
        all_signed_joint_darts_restored=raw_darts_restored,
        normalized_signed_chart_and_all_component_arrows_restored=True,
        protected_subinterval_inverse="s ↦ 3s − 1 on the middle third",
    ))


def compare_affine_pieces(step, proposed):
    expected = {
        (tuple(map(tuple, row["old_edge"])), tuple(Fraction(*r) for r in row["old_interval"]),
         tuple(map(tuple, row["new_edge"])), tuple(Fraction(*r) for r in row["new_interval"]))
        for row in proposed["raw_affine_pieces"]
    }
    actual = {(edge, a, target, b) for edge, pieces in directed_pieces(step, "raw").items()
              for a, target, b in pieces}
    assert actual == expected


def compare_material(result, path):
    material = read(path)
    assert result["producer_word_sha256"] == material["word_sha256"]
    assert result["retained_movie_context"] == material["retained_movie_context"]
    assert result["literal_saved_move_13"] == material["literal_pure_move_13_completed"]
    assert material["exact_round_trip_of_all_21_rows_and_both_closed_attaching_intervals"]
    for level, intervals, receiving, peer in zip(result["levels"], result["closed_lower_attaching_intervals"],
                                                 result["receiving_pure_edges"], material["levels"], strict=True):
        link = reader.diagram(level["normalized_chart"])
        offsets = dict(level["raw_to_normalized_slot_rotations"])
        compare_chart(link, peer["endpoint_raw"], offsets)
        compare_chart(link, peer["endpoint_normalized"], {})
        for key in ("marks", "cyclic_orders", "signed_invariants"):
            assert level[key] == peer[key], key
        for actual, expected in zip(level["ordered_open_intervals"], peer["ordered_open_intervals"], strict=True):
            assert actual == {key: expected[key] for key in actual}
        for name, attached in intervals.items():
            record = peer["lower_attaching_intervals"][name]
            assert record["pure_edge_in_printed_direction"] == receiving[name]["pure_edge"]
            assert attached == {key: record[key] for key in attached}, name
    result["peer_material_comparison"] = dict(
        sha256=digest(path), all_21_mark_rows_match_at_every_level=True,
        both_closed_interval_images_match_in_both_conventions=True,
        signed_charts_and_ordered_foot_to_foot_punctures_match=True,
    )


def check_local_marks(level, support, proposed, link):
    edges = edge_map(link)
    rim = {tuple(row["normalized"]) for side in support["side_subedges"] for row in side}
    boundary = rim | {edges[dart] for dart in rim}
    for region, faces in (("interior", "normalized_interior_faces"),
                          ("exterior_collar", "normalized_side_neighbor_faces")):
        darts = {tuple(d) for face in support[faces] for d in face}
        marked = (darts | {edges[d] for d in darts}) - boundary
        key = f"{region}_mark_rows"
        if key in proposed:
            assert [row for row in level["marks"] if tuple(row["dart_normalized"]) in marked] == proposed[key]
    if "boundary_mark_rows" in proposed:
        assert [row for row in level["marks"] if tuple(row["dart_normalized"]) in boundary] == (
            proposed["boundary_mark_rows"]
        )


def inspect_next_bigon_material(level, support, link, offsets):
    choice, = [row for row in support["permitted_excluding_births"] if row["legal_mixed_II"]]
    assert choice["raw_face"] == [[53, 2], [54, 3]]
    key = cycle(map(tuple, choice["normalized_face"]))
    face, = [f for f in link.faces() if cycle(map(label, f)) == key]
    chains = EIGHT["central_chains"](face, edge_map(link), offsets, arrow_map(link))
    incident = {frozenset(edge_row(row, "normalized")) for chain in chains for row in chain}
    touched = [row["mark"] for row in level["marks"] if frozenset(edge_row(row, "normalized")) in incident]
    assert not touched
    return canonical(dict(face=choice, inspected_strands=chains, named_material_on_strands=touched, executed=False))


def check_word(replay, result, path, material):
    assert result == read(HERE / "first.json"), "first geometry changed after independent capture"
    word = read(path)
    certificate = word["certificate"]
    assert word["ordered_components"] == result["ordered_components"]
    assert word["retained_movie_context"] == result["retained_movie_context"]
    record_selection(replay, result, certificate["moves"], word["success"])
    for i, (level, proposed) in enumerate(zip(result["levels"], certificate["levels"], strict=True)):
        link, offsets = PRIOR["check_chart_level"](level, proposed)
        final = i == len(certificate["moves"]) and word["success"]
        support = result["support"][i]
        assert level["saved_pure_move"] == (13 if final else 12)
        source = proposed["next_pure_support"] if final else proposed
        PRIOR["check_support_level"](support, source, link, offsets)
        check_local_marks(level, support, source, link)
        for name, attached in result["closed_lower_attaching_intervals"][i].items():
            if "lower_attaching_intervals" in proposed:
                expected = proposed["lower_attaching_intervals"][name]
                assert {k: expected[k] for k in attached} == attached
                assert expected["pure_edge_in_printed_direction"] == result["receiving_pure_edges"][i][name]["pure_edge"]
        if final:
            for key in ("saved_move_index", "saved_pure_face", "corners_raw",
                        "corners_normalized", "literal_support_present", "executed"):
                assert support[key] == source[key]
            assert support["pure_move"] == source["saved_pure_move"]
            result["next_bigons_named_material"] = {
                key: source[f"{key}_mark_rows"] for key in ("boundary", "interior", "exterior_collar")
            }
            result["next_bigon_mixed_II_contact_audit"] = inspect_next_bigon_material(level, support, link, offsets)
    for i, (step, proposed) in enumerate(zip(result["steps"], certificate["replay_steps"], strict=True)):
        start, end = result["levels"][i:i + 2]
        PRIOR["check_step"](step, proposed, start, end)
        if step["kind"] in ("inverse mixed RII", "mixed RII deletion"):
            compare_affine_pieces(step, proposed)
        if step["kind"] == "mixed RII deletion":
            record = replay_deletion_inverse(step, start, end)
            raw_inverse = proposed["inverse_birth"]
            assert cycle(map(tuple, raw_inverse["face_raw"])) == cycle(map(tuple, record["raw_support_face"]))
            assert raw_inverse["ports_raw_over_then_under"] == record["ordered_raw_birth_ports"]
            assert raw_inverse["new_labels"] == record["reinserted_labels"]
            assert raw_inverse["slot_rotations_on_new_labels"] == [2, 2]
            assert raw_inverse["recovers_exact_joint_chart"]
            result["deletion_chart_inverse"] = record
    last = result["levels"][-1]
    assert certificate["stage_to_endpoint_chart"] == last["stage_to_raw_chart"]
    assert certificate["signed_data"] == last["signed_invariants"]
    assert certificate["component_map"] == [[i, 1] for i in range(4)]
    assert word["handle_framings"] == [["m", 3], ["gamma_u", 0], ["gamma_l", 0]]
    compare_chart(replay.link, certificate["endpoint"], replay.offsets)
    compare_chart(replay.link, certificate["endpoint_normalized"], {})
    arm_a, = [row for row in read(BASE / "row1_move9_corner_marks/arm_a.json")["levels"][-1]["marks"]
              if row["mark"] == "disk-1"]
    assert word["static_A_comparison"]["puncture_1"] == arm_a
    result.update(
        producer_word_sha256=digest(path), static_A_comparison=word["static_A_comparison"],
        exact_production_chart_face_strand_arrow_and_inverse_agreement=True,
    )
    compare_material(result, material)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--first-only", action="store_true")
    parser.add_argument("--word", type=Path, default=WORD)
    parser.add_argument("--material", type=Path, default=MATERIAL)
    args = parser.parse_args()
    replay, result = first_replay()
    if not args.first_only:
        check_word(replay, result, args.word, args.material)
    print(json.dumps(result, indent=1) if args.first_only else json.dumps(result, separators=(",", ":")))


if __name__ == "__main__":
    main()
