#!/usr/bin/env python3
"""Independent normalized Spherogram replay for SSR-E03bg."""

import argparse
from fractions import Fraction
from hashlib import sha256
from importlib.metadata import version
from itertools import permutations, product
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REQUEST = BASE.parents[2] / "research-progress/handoffs/REQUEST_SSR_E03_MOVE14_20261130.md"
PREVIOUS = runpy.run_path(str(BASE / "row1_move13_check/replay.py"))
CHECKS = PREVIOUS["PRIOR"]
MOVES = PREVIOUS["MOVES"]
SUPPORT = PREVIOUS["SUPPORT"]
REGION = SUPPORT["REGION"]
EIGHT = PREVIOUS["EIGHT"]
reader = PREVIOUS["reader"]
simplify = PREVIOUS["simplify"]
read, digest, label, cycle, canonical = (
    PREVIOUS[k] for k in ("read", "digest", "label", "cycle", "canonical")
)
rename, edge_map, arrow_map, crossing_signs, invariants, compare_chart = (
    PREVIOUS[k] for k in ("rename", "edge_map", "arrow_map", "crossing_signs",
                          "invariants", "compare_chart")
)
transport_intervals, transport_marks = (
    PREVIOUS[k] for k in ("transport_intervals", "transport_marks")
)
WORD = BASE / "row1_move14_faces/word.json"
MATERIAL = BASE / "row1_move14_marks/receipt.json"
INPUTS = {
    "row1_move13_faces/word.json": "610835017989576e01a4f93f42779dbe5def691249e1c00ec324d4cd26924bd2",
    "row1_move13_check/receipt.json": "a89e5348b797b0aa46593d01b7898d9c97daea4f309b7a674c0b5dcc517a6824",
    "row1_move13_marks/receipt.json": "5f776485b05527fe9edb602719e591333f5136a83703e5821eb12718be32d6f2",
    **{key: value for key, value in PREVIOUS["INPUTS"].items()
       if "stage_" in key or "arm_a" in key or "move5_feet" in key},
}
FIRST = ((53, 2), (54, 3))
FINAL = ((1, 1), (25, 0))
BIRTH = "inverse mixed RII"
MIXED_DELETION = "mixed RII deletion"
PURE_DELETION = "pure RII deletion"


def height(dart):
    return "over" if dart[1] % 2 else "under"


def mark_regions(level, support, link):
    """Classify material edges, using whole subedges for the exterior collar."""
    edges = edge_map(link)
    rim = {tuple(row["normalized"]) for side in support["side_subedges"] for row in side}
    boundary = rim | {edges[d] for d in rim}
    groups = {"boundary": boundary}
    for name, key in (("interior", "normalized_interior_faces"),
                      ("exterior_collar", "normalized_side_neighbor_faces")):
        darts = {tuple(d) for face in support[key] for d in face}
        groups[name] = (darts | {edges[d] for d in darts}) - boundary
    return {region: [row for row in level["marks"] if tuple(row["dart_normalized"]) in darts]
            for region, darts in groups.items()}


class Replay(PREVIOUS["Replay"]):
    def __init__(self):
        previous = read(BASE / "row1_move13_check/receipt.json")
        source = previous["levels"][-1]
        self.context = previous["retained_movie_context"]
        self.link = reader.diagram(source["normalized_chart"])
        self.offsets = dict(source["raw_to_normalized_slot_rotations"])
        self.sources = source["marks"]
        self.marks = SUPPORT["as_mark_objects"](self.sources)
        self.signs = {row["mark"]: row["intersection_sign"]
                      for row in self.sources if row["kind"] == "puncture"}
        self.saved = 13
        self.stages = read(BASE / "row1_movie/stage_1.json")["search"]["moves"]
        assert [row["move"] for row in self.stages] == self.context["interstage_moves"]
        self.targets = {i: reader.diagram(self.stages[i - 1]["diagram"]) for i in (13, 14)}
        self.pure_to_raw = {p: (q, r) for p, q, r in source["stage_to_raw_chart"]}
        self.initial_orders = source["cyclic_orders"]
        self.expected = invariants(self.link)
        self.used_labels = set(reader.labels(self.link))
        self.intervals = previous["closed_lower_attaching_intervals"][-1]
        self.pure_feet = read(PREVIOUS["PURE_FEET"])["inverse_levels_17_through_5"]
        self.initial = self.level()
        assert self.initial == source

    def geometry(self):
        mapping = self.mapping()
        stage = self.stages[self.saved]
        if self.saved == 14:
            assert stage["move"] == ["RIII", [[2, 2], [14, 2], [8, 3]]]
            return MOVES["triangle_region"](self.link, stage, mapping)
        assert stage["move"] == ["RII", 1, [1, 6]]
        saved_face, = stage["supporting_faces"]
        assert saved_face == [[6, 1], [1, 0]]
        sides = [REGION["joint_side"](REGION["lift_dart"](d, self.link, mapping), mapping)
                 for d in saved_face]
        for side, previous in zip(sides, sides[::-1], strict=True):
            assert side[-1].opposite() == previous[0].rotate(1)
        return sides, *REGION["face_region"](self.link, sides)

    def inspect_next(self, level):
        link, offsets = self.link, self.offsets
        sides, _, interior, exterior = self.geometry()
        stage = self.stages[self.saved]
        saved_face, = stage["supporting_faces"]
        signed = SUPPORT["PRIOR"]["side_counts"](sides, self.pure_labels, arrow_map(link),
                                               edge_map(link), crossing_signs(link))
        for side in signed:
            for visit in side["visits"]:
                visit["raw_visit"] = self.raw(visit["normalized_visit"])
                visit["spectator_height"] = "over" if visit["pure_height"] == "under" else "under"
        audit = self.face_rows(interior, exterior, level["marks"])
        support = REGION["support_report"](link, sides, interior, exterior, offsets, stage["move"])
        support.update(
            saved_pure_face=saved_face, saved_move_index=self.saved, executed=False,
            corners_raw=[self.raw(label(side[0])) for side in sides],
            corners_normalized=[label(side[0]) for side in sides],
            literal_support_present=all(len(side) == 1 for side in sides),
            side_counts=signed, face_audit=audit,
            permitted_excluding_births=[row for row in audit if row["legal_mixed_III"] or row["legal_mixed_II"]],
        )
        support["marks_by_region"] = mark_regions(level, support, link)
        edges = edge_map(link)
        support["closed_protected_intervals_by_region"] = {}
        for region, face_key in (("interior", "normalized_interior_faces"),
                                 ("exterior_collar", "normalized_side_neighbor_faces")):
            half_edges = {tuple(d) for face in support[face_key] for d in face}
            region_edges = {frozenset((d, edges[d])) for d in half_edges}
            boundary = {frozenset((tuple(row["normalized"]), tuple(row["mate_normalized"])))
                        for side in support["side_subedges"] for row in side}
            support["closed_protected_intervals_by_region"][region] = [
                [name, row] for name, interval in self.intervals.items()
                for row in interval["normalized"]
                if frozenset(map(tuple, row["directed_joint_edge"])) in region_edges - boundary
            ]
        support["closed_protected_intervals_by_region"]["boundary"] = [
            [name, row] for name, interval in self.intervals.items()
            for row in interval["normalized"]
            if frozenset(map(tuple, row["directed_joint_edge"])) in boundary
        ]
        return canonical(support)

    def step(self, move, final=False):
        kind, given = move
        raw_face = cycle(map(tuple, given["face"] if isinstance(given, dict) else given))
        target = cycle(rename(d, self.offsets) for d in raw_face)
        sides, faces, interior, exterior = self.geometry()
        assert target in interior | exterior
        region = "interior" if target in interior else "side-adjacent exterior"
        arrows, edges, signs = arrow_map(self.link), edge_map(self.link), crossing_signs(self.link)
        corners = {d[0] for d in target}
        participants = {abs(arrows[d]) - 1 for d in target}
        old_offsets, old_marks, old_intervals = self.offsets.copy(), self.marks.copy(), self.intervals
        if kind == "mixed RIII":
            assert corners - self.pure_labels and max(participants) >= 2
            step = self.triangle(raw_face)
        else:
            if kind == PURE_DELETION:
                assert final and self.saved == 13 and raw_face == FINAL
                assert len(corners) == 2 and corners == {1, 25} and corners <= self.pure_labels
                assert participants <= {0, 1} and all(len(side) == 1 for side in sides)
                assert target == cycle(label(side[0]) for side in sides)
                # Both arms are pure, so apply precisely the same local splice
                # and prove that only the intended crossings were removed.
                rotations, self.marks, paths = EIGHT["delete_bigon"](
                    self.link, faces[target], self.offsets, self.marks
                )
                assert sorted(signs[c] for c in corners) == [-1, 1]
                assert {tuple(height(d) for d in (p, edges[p])) for p in target} == {
                    ("over", "over"), ("under", "under")
                }
                self.offsets = MOVES["update_offsets"](self.offsets, rotations)
                paths = EIGHT["trace_strands"](self.link, paths, set(), self.offsets)
                for path in paths:
                    path["joined_target_pieces"] = [["0", "1/3"], ["1/3", "2/3"], ["2/3", "1"]]
                assert crossing_signs(self.link) == {c: s for c, s in signs.items() if c not in corners}
                self.pure_to_raw = {p: q for p, q in self.pure_to_raw.items() if q[0] not in corners}
                self.saved = 14
                step = canonical(dict(raw_support=raw_face, normalized_support=target,
                                      participant_slots=sorted(participants),
                                      crossing_signs_before=sorted((c, signs[c]) for c in corners),
                                      crossing_signs_after=[], strand_paths=paths,
                                      complete_adjacency_and_arrow_correspondence=True))
            else:
                assert kind in (BIRTH, MIXED_DELETION)
                temporary = []
                if kind == BIRTH:
                    for name, interval in self.intervals.items():
                        for i, row in enumerate(interval["normalized"]):
                            dart = tuple(row["directed_joint_edge"][0])
                            for j, bounds in enumerate(row["closed_joint_interval"]):
                                key = ("protected endpoint", name, i, j)
                                temporary.append(key)
                                self.marks[key] = (dart, Fraction(*bounds))
                step = self.type_II(kind, given, raw_face, target, faces[target], participants,
                                    signs, edges, arrows, corners)
                for key in temporary:
                    del self.marks[key]
        step.update(kind=kind, region=region)
        affine_step = step | {"kind": MIXED_DELETION} if kind == PURE_DELETION else step
        assert transport_marks(old_marks, affine_step, edges, old_offsets, self.offsets) == self.marks
        assert transport_marks(self.marks, affine_step, edge_map(self.link), old_offsets,
                               self.offsets, inverse=True) == old_marks
        self.intervals = transport_intervals(old_intervals, affine_step, old_offsets, self.offsets)
        assert transport_intervals(self.intervals, affine_step, old_offsets,
                                   self.offsets, inverse=True) == old_intervals
        if kind != BIRTH:
            for path in step["strand_paths"]:
                for key, rows in (("before", path["before"]), ("after", path["after"])):
                    path[f"heights_{key}"] = [height(row["mate_normalized"]) for row in rows[:-1]]
        return step


def local_material(level, intervals, step):
    """Retain all names and interval pieces incident to either three-piece strand."""
    affected = {
        frozenset(PREVIOUS["edge_row"](row, "normalized"))
        for strand in step["strand_paths"] for row in strand["before"]
    }
    return dict(
        incident_edge_count=len(affected),
        marks=[row for row in level["marks"] if frozenset(
            PREVIOUS["edge_row"](row, "normalized")) in affected],
        intervals=[[name, row] for name, interval in intervals.items() for row in interval["normalized"]
                   if frozenset(map(tuple, row["directed_joint_edge"])) in affected],
    )


def deletion_inverses(step, before, after):
    """Read candidate reinsertion ports from the two oriented stitched strands."""
    offsets = dict(after["raw_to_normalized_slot_rotations"])
    old_offsets = dict(before["raw_to_normalized_slot_rotations"])
    labels = [c for c, _ in step["crossing_signs_before"]]
    arms = [tuple(map(tuple, (path["after"][0]["dart_raw"], path["after"][0]["mate_raw"])))
            for path in step["strand_paths"]]
    expected = reader.diagram(before["normalized_chart"])
    expected_edges = edge_map(expected)
    expected_arrows = arrow_map(expected)
    expected_signs = crossing_signs(expected)
    source = reader.diagram(after["normalized_chart"])
    faces = {cycle(map(label, f)) for f in source.faces()}
    matches = []
    for first, second in permutations(arms):
        for raw_ports in product(first, second):
            ports = tuple(rename(d, offsets) for d in raw_ports)
            for face in sorted(f for f in faces if set(ports) <= set(f)):
                for assignment in permutations(labels):
                    link = reader.diagram(after["normalized_chart"])
                    choices = [f for f in link.faces() if cycle(map(label, f)) == face]
                    selected, = choices
                    darts = {label(d): d for d in selected}
                    rotations, _, paths = MOVES["move_birth"](
                        link, offsets, {}, [darts[d] for d in ports], list(assignment)
                    )
                    if (edge_map(link), arrow_map(link), crossing_signs(link)) != (
                            expected_edges, expected_arrows, expected_signs):
                        continue
                    compare_chart(link, before["normalized_chart"], {})
                    assert {tuple(height(row["mate_normalized"]) for row in path["after"][:-1])
                            for path in paths} == {("over", "over"), ("under", "under")}
                    turns = {c: (rotations[c] - old_offsets[c]) % 4 for c in rotations}
                    assert not {c for c, turn in turns.items() if turn} - set(labels)
                    matches.append(dict(
                        raw_support_face=cycle(rename(d, offsets, True) for d in face),
                        normalized_support_face=face, ordered_raw_birth_ports=raw_ports,
                        ordered_normalized_birth_ports=ports, reinserted_labels=assignment,
                        raw_return_rotations=sorted((c, turns[c]) for c in labels),
                        checked_signed_joint_darts=len(expected_edges),
                        all_component_arrows_restored=True,
                    ))
    assert matches
    return canonical(matches)


def first_replay():
    for name, expected in INPUTS.items():
        assert digest(BASE / name) == expected, name
    replay = Replay()
    before = replay.initial
    before_support = replay.inspect_next(before)
    before_paths = replay.receiving_edges()
    old_intervals = replay.intervals
    assert before_support["side_lengths"] == [4, 8]
    first_choice, = before_support["permitted_excluding_births"]
    assert first_choice["region"] == "interior"
    assert first_choice["raw_face"] == canonical(FIRST)
    step = replay.step([MIXED_DELETION, FIRST])
    assert step["normalized_support"] == [[53, 0], [54, 1]]
    assert step["crossing_signs_before"] == [[53, -1], [54, 1]]
    assert step["participant_slots"] == [0, 2]
    assert {tuple(row["heights_before"]) for row in step["strand_paths"]} == {
        ("over", "over"), ("under", "under")
    }
    joined = {tuple(map(tuple, (path["after"][0]["dart_raw"], path["after"][0]["mate_raw"])))
              for path in step["strand_paths"]}
    assert ((28, 2), (25, 1)) in joined
    touched = local_material(before, old_intervals, step)
    assert touched == {"incident_edge_count": 6, "marks": [], "intervals": []}
    after = replay.level()
    after_support = replay.inspect_next(after)
    after_paths = replay.receiving_edges()
    assert (before["checked_darts"], after["checked_darts"]) == (284, 276)
    assert (before["plane_faces"], after["plane_faces"]) == (73, 71)
    assert (before["checked_pure_darts"], after["checked_pure_darts"]) == (56, 56)
    assert before["ordered_pure_arrows"] == after["ordered_pure_arrows"] == [[0, 1], [1, 1]]
    assert after_support["side_lengths"] == [2, 8]
    assert before["marks"] == after["marks"]
    assert before_paths == after_paths and old_intervals == replay.intervals
    assert before["ordered_open_intervals"] == after["ordered_open_intervals"]
    for report in (before_support, after_support):
        assert report["marks_by_region"]["boundary"] == report["marks_by_region"]["interior"] == []
        assert report["closed_protected_intervals_by_region"]["boundary"] == []
        assert report["closed_protected_intervals_by_region"]["interior"] == []
        SUPPORT["check_mark"](report["marks_by_region"]["exterior_collar"], "Hplus",
                              (12, 1), (48, 3), (1, 2))
    for name, d, e, ratio in (
        ("foot-1", (27, 1), (19, 0), (1, 2)),
        ("foot-2", (36, 2), (4, 3), (4, 9)),
        ("Lminus", (36, 2), (4, 3), (1, 2)),
    ):
        SUPPORT["check_mark"](after["marks"], name, d, e, ratio)
    for name, bounds in (("foot-1", [[5, 12], [7, 12]]), ("foot-2", [[7, 18], [1, 2]])):
        piece, = replay.intervals[name]["raw"]
        assert piece["closed_joint_interval"] == bounds
        assert piece["closed_pure_interval"] == [[5, 12], [7, 12]]
    inverses = deletion_inverses(step, before, after)
    return replay, dict(
        task="SSR-E03bg", date="2026-11-30", timezone="America/New_York",
        intended_author="Edward B. Baker III", assistance="OpenAI Codex",
        requested_dispatch="gpt-6.2-sol/ultra", exact_serving_telemetry="unavailable",
        request_baseline="4fd38228698d", spherogram=version("spherogram"), snappy=version("snappy"),
        input_sha256=dict(INPUTS, request=digest(REQUEST)),
        ordered_components=["I0", "I1", "m", "gamma_u"], retained_movie_context=replay.context,
        levels=[before, after], steps=[step], support=[before_support, after_support],
        closed_lower_attaching_intervals=[old_intervals, replay.intervals],
        receiving_pure_edges=[before_paths, after_paths], incident_material=touched,
        immediate_inverse_candidates=inverses,
        exact_forward_and_inverse_material=True,
    )


def visit_columns(support):
    """Count visits in (A0, A1, B0, B1), deduced from normalized side arrows."""
    columns = {name: [[] for _ in range(4)] for name in ("m", "gamma_u")}
    assert len(support["side_counts"]) == 2
    for side, report in enumerate(support["side_counts"]):
        for visit in report["visits"]:
            slot = visit["spectator_component"]
            assert slot in (2, 3)
            column = side + (0 if visit["spectator_height"] == "over" else 2)
            columns[("m", "gamma_u")[slot - 2]][column].append(
                [visit["crossing"], visit["sign"]]
            )
    return columns


def parity(columns):
    return [len(col) % 2 for col in columns]


def required_corner_parity(row):
    assert sum(row) % 2 == 0
    return [sum(row[:i]) % 2 for i in range(1, 4)]


def corner_parities(result):
    column_names = ("A0", "A1", "B0", "B1")
    toggles = {
        (1, 1, 0, 0): "above both",
        (0, 1, 1, 0): "between",
        (0, 0, 1, 1): "below both",
    }
    bigon_levels = len(result["levels"]) - result["literal_saved_move_14"]
    records = []
    for level, support in zip(result["levels"][:bigon_levels], result["support"][:bigon_levels], strict=True):
        arrows = arrow_map(reader.diagram(level["normalized_chart"]))
        # At each corner the odd branch I0 is above the even branch I1.
        for c in (1, 25):
            assert [abs(arrows[c, s]) for s in range(4)] == [2, 1, 2, 1]
        cols = visit_columns(support)
        records.append(dict(
            columns=cols, parity={name: parity(row) for name, row in cols.items()},
            required_corner_parity={name: required_corner_parity(parity(row)) for name, row in cols.items()},
        ))
    assert records[1]["parity"] == {"m": [1, 1, 0, 0], "gamma_u": [0, 1, 0, 1]}
    assert records[1]["required_corner_parity"] == {"m": [1, 0, 0], "gamma_u": [0, 1, 1]}
    events = []
    for i, step in enumerate(result["steps"][:bigon_levels - 1], start=1):
        before, after = records[i - 1]["parity"], records[i]["parity"]
        participants = {c for c, _ in step["crossing_signs_before"]}
        corner = sorted(participants & {1, 25}) if step["kind"] == "mixed RIII" else []
        changed = {name: tuple(a ^ b for a, b in zip(before[name], after[name], strict=True))
                   for name in before if before[name] != after[name]}
        if corner:
            (spectator, signature), = changed.items()
            assert len(corner) == 1
            mode = toggles[signature]
            coord = list(toggles).index(signature)
            old = records[i - 1]["required_corner_parity"][spectator]
            new = records[i]["required_corner_parity"][spectator]
            assert [a ^ b for a, b in zip(old, new, strict=True)] == [int(j == coord) for j in range(3)]
            heights = [tuple(path["heights_before"]) for path in step["strand_paths"]
                       if abs(path["before"][0]["signed_component"]) == {"m": 3, "gamma_u": 4}[spectator]]
            height_pair, = heights
            assert mode == {("over", "over"): "above both", ("under", "under"): "below both"}.get(
                height_pair, "between"
            )
            events.append(dict(step=i, corner=corner[0], spectator=spectator, height=mode, toggle=signature))
        else:
            assert not changed
    return dict(column_order=column_names, corner_event_order=list(toggles.values()), levels=records,
                parity_changing_corner_events=events,
                terminal_required_corner_parity=records[-1]["required_corner_parity"])


def compare_inverse(records, proposed):
    assert proposed["recovers_exact_joint_chart"]
    actual, = [r for r in records if r["ordered_raw_birth_ports"] == proposed["ports_raw_over_then_under"]
               and r["reinserted_labels"] == proposed["new_labels"]]
    assert cycle(map(tuple, actual["raw_support_face"])) == cycle(map(tuple, proposed["face_raw"]))
    slots = dict(actual["raw_return_rotations"])
    assert [slots[c] for c in actual["reinserted_labels"]] == proposed["slot_rotations_on_new_labels"]


def compare_support_level(support, proposed, link, offsets):
    """Extend the inherited short-face test to include pure II supports."""
    audit = {cycle(map(tuple, row["raw_face"])): row for row in support["face_audit"]}
    revised_tests = []
    for test in proposed["short_face_tests"]:
        actual = audit[cycle(map(tuple, test["face_raw"]))]
        face = tuple(map(tuple, actual["normalized_face"]))
        width = len(face)
        legal_pure_bigon = (
            width == 2 and len(actual["crossing_signs"]) == 2
            and sorted(sign for _, sign in actual["crossing_signs"]) == [-1, 1]
            and {tuple(row) for row in actual["edge_heights"]} == {("over", "over"), ("under", "under")}
            and not actual["legal_mixed_II"]
        )
        if legal_pure_bigon or width == 1:
            assert test["deletion_or_flip_legal"]
            test = test | {"deletion_or_flip_legal": False}
        revised_tests.append(test)
    CHECKS["check_support_level"](
        support, proposed | {"short_face_tests": revised_tests}, link, offsets
    )


def compare_selection(result, path):
    word = read(path)
    certificate = word["certificate"]
    success = result["literal_saved_move_14"]
    assert word["success"] == success
    assert word["ordered_components"] == result["ordered_components"]
    assert word["retained_movie_context"] == result["retained_movie_context"]
    assert certificate["moves"][0] == canonical([MIXED_DELETION, FIRST])
    assert certificate["requested_first_face_raw"] == canonical(FIRST)
    for i, (level, proposed) in enumerate(zip(result["levels"], certificate["levels"], strict=True)):
        link, offsets = CHECKS["check_chart_level"](level, proposed)
        support = result["support"][i]
        final = success and i == len(result["steps"])
        source = proposed["next_pure_support"] if final else proposed
        compare_support_level(support, source, link, offsets)
        PREVIOUS["check_local_marks"](level, support, source, link)
        for name, attached in result["closed_lower_attaching_intervals"][i].items():
            expected = proposed["lower_attaching_intervals"][name]
            assert {k: expected[k] for k in attached} == attached
            assert expected["pure_edge_in_printed_direction"] == result["receiving_pure_edges"][i][name]["pure_edge"]
        if final:
            for key in ("saved_move_index", "saved_pure_face", "corners_raw",
                        "corners_normalized", "literal_support_present", "executed"):
                assert support[key] == source[key]
            assert support["pure_move"] == source["saved_pure_move"]
    for i, (step, proposed) in enumerate(zip(result["steps"], certificate["replay_steps"], strict=True)):
        start, end = result["levels"][i:i + 2]
        assert step["kind"] == proposed["kind"]
        # The same directed path and inverse checks apply to either deletion.
        check = (step | {"kind": MIXED_DELETION}, proposed | {"kind": MIXED_DELETION}) \
            if step["kind"] == PURE_DELETION else (step, proposed)
        CHECKS["check_step"](*check, start, end)
        if "raw_affine_pieces" in proposed:
            PREVIOUS["compare_affine_pieces"](*check)
        if "raw_inverse_affine_pieces" in proposed:
            expected = {(
                tuple(map(tuple, row["old_edge"])), tuple(Fraction(*r) for r in row["old_interval"]),
                tuple(map(tuple, row["new_edge"])), tuple(Fraction(*r) for r in row["new_interval"]),
            ) for row in proposed["raw_inverse_affine_pieces"]}
            inverse = PREVIOUS["material_pieces"](check[0], "raw", True)
            actual = {(edge, src, target, dst) for edge, rows in inverse.items() for src, target, dst in rows}
            assert actual == expected
        if "inverse_birth" in proposed:
            compare_inverse(result["deletion_inverses"][str(i + 1)], proposed["inverse_birth"])
    last = result["levels"][-1]
    assert certificate["stage_to_endpoint_chart"] == last["stage_to_raw_chart"]
    assert certificate["signed_data"] == last["signed_invariants"]
    assert certificate["component_map"] == [[i, 1] for i in range(4)]
    link = reader.diagram(last["normalized_chart"])
    compare_chart(link, certificate["endpoint"], dict(last["raw_to_normalized_slot_rotations"]))
    compare_chart(link, certificate["endpoint_normalized"], {})
    assert word["handle_framings"] == [["m", 3], ["gamma_u", 0], ["gamma_l", 0]]
    arm_a, = [row for row in read(BASE / "row1_move9_corner_marks/arm_a.json")["levels"][-1]["marks"]
              if row["mark"] == "disk-1"]
    assert word["static_A_comparison"]["puncture_1"] == arm_a
    return word


def compare_material(result, path, expected_sha):
    material = read(path)
    assert expected_sha == material["word_sha256"]
    assert result["retained_movie_context"] == material["retained_movie_context"]
    assert result["literal_saved_move_14"] == material["literal_pure_move_14_completed"]
    assert material["exact_round_trip_of_all_21_rows_and_both_closed_attaching_intervals"]
    for level, intervals, receiving, peer in zip(result["levels"], result["closed_lower_attaching_intervals"],
                                                 result["receiving_pure_edges"], material["levels"], strict=True):
        link = reader.diagram(level["normalized_chart"])
        compare_chart(link, peer["endpoint_raw"], dict(level["raw_to_normalized_slot_rotations"]))
        compare_chart(link, peer["endpoint_normalized"], {})
        for key in ("marks", "cyclic_orders", "signed_invariants"):
            assert level[key] == peer[key], key
        for actual, expected in zip(level["ordered_open_intervals"], peer["ordered_open_intervals"], strict=True):
            assert actual == {k: expected[k] for k in actual}
        for name, interval in intervals.items():
            other = peer["lower_attaching_intervals"][name]
            assert other["pure_edge_in_printed_direction"] == receiving[name]["pure_edge"]
            assert interval == {k: other[k] for k in interval}
    compared = json.dumps([material["word_sha256"], material["levels"]], sort_keys=True,
                          separators=(",", ":"))
    return dict(
        compared_word_and_levels_sha256=sha256(compared.encode()).hexdigest(),
        all_21_mark_rows_match_at_every_level=True,
        both_closed_interval_images_match_in_both_conventions=True,
        signed_charts_and_ordered_foot_to_foot_punctures_match=True,
    )


def inspect_literal_next(level, support, intervals):
    """Check legal heights and local contacts at the next pure triangle without moving it."""
    link = reader.diagram(level["normalized_chart"])
    offsets = dict(level["raw_to_normalized_slot_rotations"])
    darts = cycle(map(tuple, support["corners_normalized"]))
    face, = [candidate for candidate in simplify.possible_type_III_moves(link)
             if cycle(map(label, candidate)) == darts]
    chains = EIGHT["central_chains"](face, edge_map(link), offsets, arrow_map(link))
    material = local_material(level, intervals, {"strand_paths": [{"before": arm} for arm in chains]})
    assert material["incident_edge_count"] == 9 and not material["intervals"]
    assert [row["mark"] for row in material["marks"]] == ["Lplus", "Rminus", "disk-2", "disk-4"]
    for name, d, e, q in (
        ("Lplus", (6, 3), (33, 2), (1, 2)),
        ("Rminus", (6, 2), (11, 0), (1, 2)),
        ("disk-2", (6, 2), (11, 0), (1, 2)),
        ("disk-4", (33, 2), (6, 3), (1, 3)),
    ):
        SUPPORT["check_mark"](material["marks"], name, d, e, q)
    return canonical(dict(
        raw_face=support["corners_raw"], normalized_face=support["corners_normalized"],
        local_directed_strands=chains, incident_material=material,
        height_legal=True, executed=False,
    ))


def check_word(replay, result, path, material=None):
    assert result == read(HERE / "first.json"), "first geometry changed after independent capture"
    word = read(path)
    moves = word["certificate"]["moves"]
    success = word["success"]
    births = sum(kind == BIRTH for kind, _ in moves)
    assert 1 <= len(moves) <= (20 if births else 16)
    assert births <= 4
    assert (moves[-1][0] == PURE_DELETION) == success
    result["literal_saved_move_14"] = success
    result["deletion_inverses"] = {"1": result["immediate_inverse_candidates"]}
    for i, move in enumerate(moves[1:], start=2):
        final = success and i == len(moves)
        step = replay.step(move, final=final)
        level = replay.level()
        if i == 2 and move[0] == BIRTH:
            inverse_ports = [row["ordered_raw_birth_ports"] for row in result["immediate_inverse_candidates"]]
            assert move[1]["ports"] not in inverse_ports
        if step["kind"] in (MIXED_DELETION, PURE_DELETION):
            result["deletion_inverses"][str(i)] = deletion_inverses(step, result["levels"][-1], level)
            step["incident_material"] = local_material(
                result["levels"][-1], result["closed_lower_attaching_intervals"][-1], step
            )
        assert level["checked_pure_darts"] == (48 if final else 56)
        assert level["ordered_pure_arrows"] == [[0, 1], [1, 1]]
        assert level["saved_pure_move"] == (14 if final else 13)
        receiving = replay.receiving_edges()
        result["steps"].append(step)
        result["levels"].append(level)
        result["receiving_pure_edges"].append(receiving)
        result["closed_lower_attaching_intervals"].append(replay.intervals)
        result["support"].append(replay.inspect_next(level))
    if success:
        assert result["support"][-2]["side_lengths"] == [1, 1]
        assert result["support"][-2]["literal_support_present"]
        assert result["receiving_pure_edges"][-2] == result["receiving_pure_edges"][-1]
    result["corner_height_parity"] = canonical(corner_parities(result))
    if success:
        result["next_pure_triangle_contact_audit"] = inspect_literal_next(
            result["levels"][-1], result["support"][-1], replay.intervals
        )
    if len(moves) > 1 and moves[1] == ["mixed RIII", [[25, 0], [28, 2], [77, 1]]]:
        only, = result["support"][1]["permitted_excluding_births"]
        assert only["raw_face"] == moves[1][1] and only["legal_mixed_III"]
        residual = result["support"][2]
        assert residual["side_lengths"] == [1, 7] and not residual["permitted_excluding_births"]
        result["independent_zero_birth_control"] = dict(
            admitted_marked_charts_including_first=2,
            allowed_after_first=moves[1], terminal_side_lengths=residual["side_lengths"],
            terminal_corner_parities=result["corner_height_parity"]["levels"][2]["required_corner_parity"],
            terminal_legal_nonbirth_moves=residual["permitted_excluding_births"],
        )
    word = compare_selection(result, path)
    result["producer_word_sha256"] = digest(path)
    result["static_A_comparison"] = word["static_A_comparison"]
    result["exact_production_chart_face_strand_arrow_and_inverse_agreement"] = True
    result["archived_pure_movie_replay"] = CHECKS["replay_pure_stages"]()
    if material is not None:
        result["peer_material_comparison"] = compare_material(result, material, digest(path))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--first-only", action="store_true")
    parser.add_argument("--word", type=Path, default=WORD)
    parser.add_argument("--material", type=Path, default=MATERIAL)
    parser.add_argument("--producer-only", action="store_true")
    args = parser.parse_args()
    replay, result = first_replay()
    if not args.first_only:
        check_word(replay, result, args.word, None if args.producer_only else args.material)
    print(json.dumps(result, indent=1) if args.first_only else json.dumps(result, separators=(",", ":")))


if __name__ == "__main__":
    main()
