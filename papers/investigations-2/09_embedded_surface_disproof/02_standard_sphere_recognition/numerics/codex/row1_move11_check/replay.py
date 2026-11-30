"""Replay the frozen SSR-E03ax operations in Spherogram."""

import argparse
from fractions import Fraction
from importlib.metadata import version
import json
from pathlib import Path
import runpy

from spherogram.links import simplify


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REQUEST = BASE.parents[2] / "research-progress/handoffs/REQUEST_SSR_E03_MOVE11_20261130.md"
PRODUCER = BASE / "row1_move11_faces"
MATERIAL = BASE / "row1_move11_marks"
PRIOR = runpy.run_path(str(BASE / "row1_move10_check/replay.py"))
MOVES, EIGHT = PRIOR["MOVES"], PRIOR["EIGHT"]
HELPERS = MOVES["MOVES"]
reader = PRIOR["reader"]
read, digest, label, cycle = (PRIOR[key] for key in ("read", "digest", "label", "cycle"))
rename, edge_map, arrow_map = (PRIOR[key] for key in ("rename", "edge_map", "arrow_map"))
compare_chart = PRIOR["chart_compare"]
crossing_signs = PRIOR["PRIOR"]["crossing_signs"]
invariants = PRIOR["PRIOR"]["invariants"]
FIRST = ((0, 1), (20, 0), (60, 2))
RI = ((0, 1),)
FIRST_INVERSE = ((0, 3), (20, 2), (60, 0))
INPUTS = {
    "row1_move10_faces/word.json": "68856b0654f57784ac620d5267ec325909c0cc9e3f4f6fa4d704817d8e9c9448",
    "row1_move10_check/receipt.json": "e6792750972a4d0d19dd37b5cf35d7c33d103f6c18f35c9d4fcabca0e2de1ef0",
    "row1_move10_marks/receipt.json": "3c241ef233413515245f1f996c6124f59d58a51715cd8d9141b7b44aeb27d080",
    "row1_movie/stage_1.json": "af35b3abf265d7931dd1b65b21033444e5a32b6dadfd0fbb295d71b5005b726f",
    "row1_movie/stage_2.json": "dccdff45f69396cf5ff58a24ecf2fc833f83b72af1302b88afe95c354c697a9f",
    **PRIOR["STATIC_INPUTS"],
}


def canonical(value):
    return json.loads(json.dumps(value))


def across(dart):
    return dart[0], (dart[1] + 2) % 4


def chain(stubs, edges, arrows, offsets):
    """Read a strand cut at its two boundary germs, allowing a shared exterior edge."""
    near, far = stubs
    center = across(near)
    assert edges[center] == across(far)
    path = [EIGHT["edge_row"](d, edges, offsets, arrows) for d in (edges[near], center, far)]
    assert len({row["signed_component"] for row in path}) == 1
    return path


class Replay:
    def __init__(self):
        source = read(BASE / "row1_move10_check/receipt.json")
        last = source["levels"][-1]
        word = read(BASE / "row1_move10_faces/word.json")
        producer_last = word["certificate"]["levels"][-1]
        material = read(BASE / "row1_move10_marks/receipt.json")
        self.context = source["retained_movie_context"]
        assert self.context == material["retained_movie_context"] == word["retained_movie_context"]
        assert self.context["cap_closure_order"] == ["U1", "U2", "U0"]
        assert self.context["ordered_attaching_coefficients"] == [["m", 3], ["gamma_u", 0]]
        self.link = reader.diagram(last["normalized_chart"])
        self.offsets = dict(last["raw_to_normalized_slot_rotations"])
        compare_chart(self.link, last["normalized_chart"], {})
        compare_chart(self.link, producer_last["endpoint_normalized"], {})
        compare_chart(self.link, producer_last["endpoint_raw"], self.offsets)
        self.sources = last["marks"]
        assert self.sources == material["levels"][-1]["marks"]
        self.marks = PRIOR["as_mark_objects"](self.sources)
        self.signs = {row["mark"]: row["intersection_sign"] for row in self.sources if row["kind"] == "puncture"}
        self.saved = 10
        self.stages = read(BASE / "row1_movie/stage_1.json")["search"]["moves"]
        assert [row["move"] for row in self.stages] == self.context["interstage_moves"]
        assert len(self.stages) == 17
        self.targets = {i: reader.diagram(self.stages[i - 1]["diagram"]) for i in (10, 11)}
        self.pure_to_raw = {p: (q, r) for p, q, r in last["stage_to_raw_chart"]}
        self.initial_orders = last["cyclic_orders"]
        self.initial_invariants = last["signed_invariants"]
        assert self.initial_invariants == producer_last["signed_data"] == invariants(self.link)
        self.expected = self.initial_invariants
        self.initial = self.level()
        assert {k: v for k, v in self.initial.items() if k != "normalized_chart"} == {
            k: v for k, v in last.items() if k != "normalized_chart"
        }
        PRIOR["check_mark"](self.sources, "disk-1", (25, 3), (35, 0), (2, 3))
        PRIOR["check_mark"](self.sources, "Rplus", (4, 3), (13, 2), (2, 3))

    @property
    def pure_labels(self):
        return {q for q, _ in self.pure_to_raw.values()}

    def mapping(self):
        return MOVES["mapped_projection"](self.link, self.targets[self.saved], self.pure_to_raw, self.offsets)

    def level(self):
        level = canonical(MOVES["record_level"](self.link, self.offsets, self.mapping(), self.saved,
                                                self.expected, self.marks, self.sources, self.signs))
        assert level["cyclic_orders"] == self.initial_orders
        return level

    def raw(self, d):
        return rename(d, self.offsets, True)

    def face_rows(self, interior, exterior, marks):
        legal = {cycle(map(label, face)) for face in simplify.possible_type_III_moves(self.link)}
        pure_labels = self.pure_labels
        return [
            dict(PRIOR["face_data"](self.link, face, self.offsets, marks, legal, pure_labels),
                 region="interior" if face in interior else "side-adjacent exterior")
            for face in sorted(interior | exterior)
        ]

    def curl(self, level):
        return PRIOR["inspect_curl"](self, level)

    def triangle(self, raw_face):
        target = cycle(rename(d, self.offsets) for d in raw_face)
        face, = [f for f in simplify.possible_type_III_moves(self.link) if cycle(map(label, f)) == target]
        signs = crossing_signs(self.link)
        edges, arrows = edge_map(self.link), arrow_map(self.link)
        support = {d[0] for d in target}
        stubs = [(across(d), across(edges[d])) for d in map(label, face)]
        before_paths = [chain(pair, edges, arrows, self.offsets) for pair in stubs]
        germ_map = HELPERS["triangle_map"](face)
        old_raw = {d: self.raw(d) for d in edges}
        marks, rotations = HELPERS["triangle"](self.link, face, list(self.marks.values()))
        self.marks = dict(zip(self.marks, marks, strict=True))
        self.offsets = MOVES["update_offsets"](self.offsets, rotations)
        after_edges, after_arrows = edge_map(self.link), arrow_map(self.link)
        renamed = {d: rename(germ_map.get(d, d), rotations) for d in edges}
        assert len(set(renamed.values())) == len(renamed)
        assert after_edges == {renamed[d]: renamed[e] for d, e in edges.items()}
        assert after_arrows == {renamed[d]: a for d, a in arrows.items()}
        assert crossing_signs(self.link) == signs
        after_paths = [chain(tuple(renamed[d] for d in pair), after_edges, after_arrows, self.offsets)
                       for pair in stubs]
        before_stub_set = {d for pair in stubs for d in pair}
        exterior_edges = sorted((d, edges[d]) for d in before_stub_set
                                if edges[d] in before_stub_set and d < edges[d])
        assert len(exterior_edges) == 1
        return canonical(dict(
            kind="mixed RIII", raw_support=raw_face, normalized_support=target,
            crossing_signs_before=sorted((c, signs[c]) for c in support),
            crossing_signs_after=sorted((c, signs[c]) for c in support),
            boundary_germs=[dict(before_raw=[old_raw[d] for d in pair],
                                 after_raw=[self.raw(renamed[d]) for d in pair],
                                 before_normalized=pair, after_normalized=[renamed[d] for d in pair])
                            for pair in stubs],
            strand_paths=[dict(before=a, after=b) for a, b in zip(before_paths, after_paths, strict=True)],
            exterior_edge_between_two_boundary_germs={
                "before_raw": [[old_raw[d], old_raw[e]] for d, e in exterior_edges],
                "after_raw": [[self.raw(renamed[d]), self.raw(renamed[e])] for d, e in exterior_edges],
            },
            complete_adjacency_and_arrow_correspondence=True,
        ))

    def delete_curl(self, curl):
        assert curl["literal_RI_face_present"] and not curl["loop_marks"] and not curl["interior_marks"]
        key, = [tuple(row["normalized_face"][0]) for row in curl["incident_faces"]
                if row["region"] == "interior"]
        assert key == rename(RI[0], self.offsets) == (0, 1)
        face, = [f for f in self.link.faces() if cycle(map(label, f)) == (key,)]
        crossing = face[0].crossing
        signs = crossing_signs(self.link)
        edges, arrows = edge_map(self.link), arrow_map(self.link)
        assert signs[crossing.label] == -1 and set(crossing.strand_components) == {1}
        first_endpoint = edges[0, 3]
        previous = [first_endpoint, (0, 1), (0, 0)]
        assert [arrows[d] for d in previous] == [2] * 3
        finish = edges[previous[-1]]
        assert first_endpoint[0] != crossing.label != finish[0]
        old_path = [EIGHT["edge_row"](d, edges, self.offsets, arrows) for d in previous]
        starts = EIGHT["anchors"](self.link, {crossing.label})
        removed, _ = simplify.reidemeister_I(self.link, crossing)
        assert removed == {crossing}
        rotations = EIGHT["reorient"](self.link, starts)
        stitched = {first_endpoint: finish, finish: first_endpoint}
        dart_map = {d: rename(d, rotations) for d in edges if d[0] != crossing.label}
        new_edges, new_arrows = edge_map(self.link), arrow_map(self.link)
        assert new_edges == {n: dart_map[stitched.get(d, edges[d])] for d, n in dart_map.items()}
        assert new_arrows == {n: arrows[d] for d, n in dart_map.items()}
        assert crossing_signs(self.link) == {c: s for c, s in signs.items() if c != crossing.label}
        self.offsets = MOVES["update_offsets"](self.offsets, rotations)
        positions = {}
        for index, dart in enumerate(previous):
            positions[dart] = (first_endpoint, index)
            positions[edges[dart]] = (finish, 2 - index)
        new_marks = {}
        for mark, (dart, t) in self.marks.items():
            if dart in positions:
                endpoint, index = positions[dart]
                new_marks[mark] = (dart_map[endpoint], (index + t) / 3)
            else:
                new_marks[mark] = (dart_map[dart], t)
        self.marks = new_marks
        del self.pure_to_raw[7]
        self.saved = 11
        self.expected = dict(self.initial_invariants, self_writhes=[2, 0, 3, 0])
        result_path = [EIGHT["edge_row"](dart_map[first_endpoint], new_edges, self.offsets, new_arrows)]
        return canonical(dict(
            kind="pure RI", raw_support=RI, normalized_support=(key,), crossing_sign=-1,
            removed_raw_crossing=0, removed_stage_crossing=7, component="I1",
            strand_path={"before": old_path, "after": result_path},
            directed_fractions=[["0", "1/3"], ["1/3", "2/3"], ["2/3", "1"]],
            ordered_external_join_raw=[self.raw(dart_map[d]) for d in (first_endpoint, finish)],
            complete_surviving_adjacencies_and_arrows=True,
        ))

    def inspect_next(self, level):
        assert self.saved == 11
        stage = self.stages[11]
        mapping = self.mapping()
        link, offsets = self.link, self.offsets
        rows = EIGHT["mark_rows"](link, offsets, self.marks, self.sources)
        assert canonical(rows) == level["marks"]
        sides, _, interior, exterior = MOVES["triangle_region"](link, stage, mapping)
        report = MOVES["support"](link, stage, mapping, offsets, rows)
        arrows, edges = arrow_map(link), edge_map(link)
        signed_sides = PRIOR["PRIOR"]["side_counts"](
            sides, self.pure_labels, arrows, edges, crossing_signs(link)
        )
        for side in signed_sides:
            for visit in side["visits"]:
                visit["raw_visit"] = self.raw(visit["normalized_visit"])
                visit["spectator_height"] = "over" if visit["pure_height"] == "under" else "under"
        choices = self.face_rows(interior, exterior, rows)
        for choice in choices:
            corners = {c for c, _ in choice["normalized_face"]}
            choice["incident_exterior_marks"] = [
                row["mark"] for row in rows
                if row["mark"] not in choice["marks"]
                and corners.intersection([row["dart_normalized"][0], row["mate_normalized"][0]])
            ]
            if len(choice["normalized_face"]) == 3:
                choice["cyclic_heights"] = len(corners) == 3 and len({
                    d[1] % 2 for d in choice["normalized_face"]
                }) == 1
        report.update(
            saved_move_index=11, executed=False, side_counts=signed_sides,
            signed_boundary=PRIOR["signed_boundary_audit"]({"support": dict(report, side_counts=signed_sides)}),
            face_audit=choices,
            permitted_excluding_births=[row for row in choices if row["legal_mixed_III"] or row["legal_mixed_II"]],
        )
        return canonical(report)


def independent_first():
    for path, expected in INPUTS.items():
        assert digest(BASE / path) == expected, path
    replay = Replay()
    initial = replay.initial
    curl_before = replay.curl(initial)
    assert [tuple(row["dart_raw"]) for row in curl_before["full_loop"]] == [(0, 1), (60, 1), (20, 0)]
    only_move, = curl_before["legal_mixed_III_or_II"]
    assert only_move["region"] == "interior" and cycle(map(tuple, only_move["raw_face"])) == FIRST
    assert not curl_before["loop_marks"] and not curl_before["interior_marks"]
    first = replay.triangle(FIRST)
    assert first["normalized_support"] == [[0, 1], [20, 0], [60, 0]]
    after = replay.level()
    assert after["marks"] == initial["marks"]
    assert after["checked_pure_darts"] == initial["checked_pure_darts"] == 60
    assert after["signed_invariants"] == initial["signed_invariants"]
    curl_after = replay.curl(after)
    assert len(curl_after["full_loop"]) == 1 and curl_after["literal_RI_face_present"]
    assert not curl_after["loop_marks"] and not curl_after["interior_marks"]
    assert not curl_after["visits"]
    assert first["exterior_edge_between_two_boundary_germs"] == {
        "before_raw": [[[20, 2], [60, 1]]], "after_raw": [[[0, 2], [0, 1]]]
    }
    control = Replay()
    control.link = reader.diagram(after["normalized_chart"])
    control.offsets = dict(after["raw_to_normalized_slot_rotations"])
    control.marks = PRIOR["as_mark_objects"](after["marks"])
    reverse = control.triangle(FIRST_INVERSE)
    restored = control.level()
    compare_chart(control.link, initial["normalized_chart"], {})
    assert restored["raw_to_normalized_slot_rotations"] == initial["raw_to_normalized_slot_rotations"]
    assert restored["marks"] == initial["marks"]
    assert restored["stage_to_normalized_chart"] == initial["stage_to_normalized_chart"]
    return replay, canonical(dict(
        task="SSR-E03ax", date="2026-11-30", timezone="America/New_York",
        intended_author="Edward B. Baker III", assistance="OpenAI Codex",
        requested_dispatch="gpt-6.2-sol/ultra", exact_serving_telemetry="unavailable",
        request_baseline="06ad1b07554f", spherogram=version("spherogram"), snappy=version("snappy"),
        input_sha256=dict(INPUTS, request=digest(REQUEST)),
        ordered_components=["I0", "I1", "m", "gamma_u"],
        levels=[initial, after], steps=[first],
        curl_before=curl_before, curl_after=curl_after,
        immediate_inverse=reverse, inverse_restores_raw_and_normalized_adjacencies_signs_and_all_arrows=True,
        inverse_restores_all_21_mark_rows=True,
    ))


def independent_word():
    replay, result = independent_first()
    assert result == read(HERE / "first.json"), "independent first changed after capture"
    replay_step = replay.delete_curl(result["curl_after"])
    endpoint = replay.level()
    assert endpoint["marks"] == result["levels"][0]["marks"]
    assert endpoint["checked_pure_darts"] == 56
    assert endpoint["crossings"] == 59 and endpoint["plane_faces"] == 61
    assert endpoint["signed_invariants"]["self_writhes"] == [2, 0, 3, 0]
    assert endpoint["signed_invariants"]["linking_matrix"] == result["levels"][0]["signed_invariants"]["linking_matrix"]
    assert replay_step["ordered_external_join_raw"] == [[60, 1], [20, 2]]
    result["steps"].append(replay_step)
    result["levels"].append(endpoint)
    result["next_pure_support"] = replay.inspect_next(endpoint)
    result["retained_movie_context"] = replay.context
    return result


def check_level(level, proposed):
    link = reader.diagram(level["normalized_chart"])
    offsets = dict(level["raw_to_normalized_slot_rotations"])
    compare_chart(link, proposed["endpoint_raw"], offsets)
    compare_chart(link, proposed["endpoint_normalized"], {})
    assert proposed["crossings"] == level["crossings"]
    assert proposed["darts"] == level["checked_darts"]
    assert proposed["faces"] == level["plane_faces"]
    assert proposed["signed_data"] == level["signed_invariants"]
    assert proposed["attaching_coefficients"] == level["attaching_coefficients"]
    assert proposed["marks"] == level["marks"]
    assert proposed["cyclic_orders"] == level["cyclic_orders"]
    for i, expected, actual in zip((1, 2), proposed["ordered_open_intervals"],
                                   level["ordered_open_intervals"], strict=True):
        assert expected == dict(actual, from_foot=f"foot-{i}", to_foot=f"foot-{3 - i}",
                                unsigned=len(actual["ordered_marks"]), algebraic=sum(actual["signs"]))
    normalized_faces = sorted(cycle(map(label, f)) for f in link.faces())
    assert normalized_faces == sorted(cycle(map(tuple, f)) for f in proposed["face_cycles_normalized"])
    raw_faces = sorted(cycle(rename(d, offsets, True) for d in f) for f in normalized_faces)
    assert raw_faces == sorted(cycle(map(tuple, f)) for f in proposed["face_cycles_raw"])

    pure = reader.retain(link, [0, 1])
    edges, arrows = edge_map(pure), arrow_map(pure)
    projection = proposed["pure_projection"]
    assert projection["saved_move_index"] == level["saved_pure_move"] - 1
    assert projection["checked_darts"] == level["checked_pure_darts"] == len(edges)
    assert projection["matched_both_arrows"]
    for convention in ("raw", "normalized"):
        stage_map = level[f"stage_to_{convention}_chart"]
        assert projection[f"stage_to_{convention}_chart"] == stage_map
        rows = []
        for stage, joint, rotation in stage_map:
            for slot in range(4):
                dart = joint, (slot + rotation) % 4
                if convention == "raw":
                    normalized = rename(dart, offsets)
                    mate = rename(edges[normalized], offsets, True)
                else:
                    normalized = dart
                    mate = edges[normalized]
                rows.append(((stage, slot), dart, mate, arrows[normalized]))
        assert projection[f"projected_{convention}_directed_twins"] == canonical(rows)


def check_support(proposed, sides, audit):
    assert proposed["side_lengths"] == list(map(len, sides))
    for convention in ("raw", "normalized"):
        dart, mate = f"dart_{convention}", f"mate_{convention}"
        assert proposed[f"side_subedges_{convention}"] == [[row[dart] for row in side] for side in sides]
        assert proposed[f"side_edges_{convention}"] == [
            [[row[dart], row[mate]] for row in side] for side in sides
        ]
        for key, name in (("interior", "interior"), ("exterior", "side-adjacent exterior")):
            assert sorted(cycle(map(tuple, f)) for f in proposed[f"{key}_faces_{convention}"]) == sorted(
                cycle(map(tuple, row[f"{convention}_face"])) for row in audit if row["region"] == name
            )
    PRIOR["compare_choices"](proposed["permitted_mixed_moves_excluding_births"], audit)
    small = {cycle(map(tuple, row["raw_face"])): row for row in audit if len(row["raw_face"]) in (1, 2, 3)}
    assert {cycle(map(tuple, row["face_raw"])) for row in proposed["short_face_tests"]} == small.keys()
    for test in proposed["short_face_tests"]:
        actual = small[cycle(map(tuple, test["face_raw"]))]
        signs = dict(actual["crossing_signs"])
        assert test["signs"] == [signs[d[0]] for d in test["face_raw"]]
        assert test["height_parities"] == [d[1] % 2 for d in test["face_normalized"]]
        assert cycle(map(tuple, test["face_normalized"])) == cycle(map(tuple, actual["normalized_face"]))
        legal = (actual["legal_mixed_III"] or actual["legal_mixed_II"] or
                 (len(actual["raw_face"]) == 1 and actual["raw_face"] == [[0, 1]]))
        assert test["deletion_or_flip_legal"] == legal


def compare_production(result):
    path = PRODUCER / "word.json"
    assert digest(path) == "c60a8c6369b3e774ff36b102f123854392d2f708e69b96b1b2698762ee6d3042"
    word = read(path)
    assert word["success"]
    assert word["forward_operation_limit"] == 2
    assert word["ordered_components"] == result["ordered_components"]
    certificate = word["certificate"]
    assert certificate["moves"] == [[step["kind"], step["raw_support"]] for step in result["steps"]]
    for level, proposed in zip(result["levels"], certificate["levels"], strict=True):
        check_level(level, proposed)
    records = certificate["replay_steps"]
    for expected, actual in zip(records, result["steps"], strict=True):
        for convention in ("raw", "normalized"):
            assert expected[f"face_{convention}"] == actual[f"{convention}_support"]
    assert records[0]["inverse_face_raw"] == result["immediate_inverse"]["raw_support"]
    assert records[0]["crossing_signs"] == result["steps"][0]["crossing_signs_before"]
    for rows in result["steps"][0]["strand_paths"]:
        path_rows = {}
        mates = {}
        for when, strand in rows.items():
            left, middle, right = strand
            path_rows[when] = [left["mate_raw"], middle["dart_raw"], middle["mate_raw"], right["dart_raw"]]
            mates[when] = [left["dart_raw"], right["mate_raw"]]
        # These paths are listed by increasing arrow convention in the producer.
        assert any(
            all(path_rows[when][::direction] == proposal[f"{when}_raw"]
                and mates[when][::direction] == proposal[f"exterior_mates_{when}_raw"]
                for when in ("before", "after"))
            for direction in (1, -1) for proposal in records[0]["strand_boundary_germs_and_central_subedges"]
        )
    assert records[1]["sign"] == result["steps"][1]["crossing_sign"]
    assert records[1]["saved_move_stage_crossing"] == result["steps"][1]["removed_stage_crossing"]
    for convention in ("raw", "normalized"):
        path_rows = result["steps"][1]["strand_path"]
        dart, mate = f"dart_{convention}", f"mate_{convention}"
        assert records[1][f"path_before_{convention}"] == [[row[dart], row[mate]] for row in path_rows["before"]]
        row, = path_rows["after"]
        assert records[1][f"joined_edge_{convention}"] == [row[dart], row[mate]]

    for proposed, key in zip(certificate["levels"][:2], ("curl_before", "curl_after"), strict=True):
        support = proposed["curl_support"]
        curl = result[key]
        check_support(support, [curl["full_loop"]], curl["incident_faces"])
        PRIOR["compare_visits"](support["side_visits"], [curl["visits"]])
        assert support["boundary_marks"] == [row["mark"] for row in curl["loop_marks"]]
        assert support["interior_marks"] == [row["mark"] for row in curl["interior_marks"]]

    proposed = certificate["levels"][-1]["next_pure_support"]
    next_support = result["next_pure_support"]
    sides = [[dict(row, dart_raw=row["raw"], dart_normalized=row["normalized"]) for row in side]
             for side in next_support["side_subedges"]]
    check_support(proposed, sides, next_support["face_audit"])
    assert proposed["saved_move_index"] == next_support["saved_move_index"] == 11
    assert proposed["saved_pure_move"] == next_support["pure_move"]
    assert proposed["executed"] == next_support["executed"] is False
    PRIOR["compare_visits"](proposed["side_visits"], [side["visits"] for side in next_support["side_counts"]])
    for key, name in (("boundary_marks", "boundary"), ("interior_marks", "interior"),
                      ("exterior_collar_mark_rows", "incident exterior")):
        expected_names = sorted(row["mark"] if isinstance(row, dict) else row for row in proposed[key])
        assert expected_names == sorted(mark for mark, row in next_support["marks_at_support"].items()
                                        if row["region"] == name)

    source_arm_a = read(BASE / "row1_move9_corner_marks/arm_a.json")
    old_mark, = [row for row in source_arm_a["levels"][-1]["marks"] if row["mark"] == "disk-1"]
    assert word["static_A_comparison"]["puncture_1"] == old_mark
    PRIOR["check_mark"]([old_mark], "disk-1", (39, 1), (25, 1), (2, 3))
    result["static_A_comparison"] = word["static_A_comparison"]
    result["producer_word_sha256"] = digest(path)
    result["exact_production_chart_face_move_and_mark_agreement"] = True


def compare_material(result):
    path = MATERIAL / "receipt.json"
    material = read(path)
    prior = read(BASE / "row1_move10_marks/receipt.json")["levels"][-1]
    assert material["production_comparison"]["sha256"] == result["producer_word_sha256"]
    assert material["retained_movie_context"] == result["retained_movie_context"]
    assert material["exact_round_trip_of_all_21_rows_and_both_closed_attaching_intervals"]

    # Confirm the two closed intervals miss both move supports as geometric edges.
    step_III, step_RI = result["steps"]
    III_edges = [row for strand in step_III["strand_paths"] for row in strand["before"]]
    RI_edges = step_RI["strand_path"]["before"]
    affected_edges = {frozenset((tuple(row["dart_raw"]), tuple(row["mate_raw"])))
                      for row in III_edges + RI_edges}
    for level, tracked in zip(result["levels"], material["levels"], strict=True):
        link = reader.diagram(level["normalized_chart"])
        offsets = dict(level["raw_to_normalized_slot_rotations"])
        compare_chart(link, tracked["endpoint_raw"], offsets)
        compare_chart(link, tracked["endpoint_normalized"], {})
        assert tracked["signed_invariants"] == level["signed_invariants"]
        assert tracked["marks"] == level["marks"] == prior["marks"]
        assert tracked["cyclic_orders"] == level["cyclic_orders"] == prior["cyclic_orders"]
        assert tracked["coincidences"] == prior["coincidences"]
        assert tracked["ordered_open_intervals"] == prior["ordered_open_intervals"]
        assert tracked["lower_foot_paths"] == prior["lower_foot_paths"]
        assert tracked["lower_attaching_intervals"] == prior["lower_attaching_intervals"]
        edges = edge_map(link)
        for foot in tracked["lower_foot_paths"]:
            assert foot["fraction_along_pure_edge_from_named_dart"] == [1, 2]
            foot_mark, = [row for row in level["marks"] if row["mark"] == foot["mark"]]
            d, e = foot["normalized_joint_subedges_printed_order"][foot["path_subedge_index"]]
            assert [d, e] == [foot_mark["dart_normalized"], foot_mark["mate_normalized"]]
            for row in tracked["lower_attaching_intervals"][foot["mark"]]["raw"]:
                raw_start, raw_end = map(tuple, row["directed_joint_edge"])
                assert frozenset((raw_start, raw_end)) not in affected_edges
                assert edges[rename(raw_start, offsets)] == rename(raw_end, offsets)
                assert row["closed_pure_interval"] == [[5, 12], [7, 12]]
    result["peer_material_comparison"] = dict(
        sha256=digest(path), full_charts_agree=True, all_21_mark_rows_agree_at_every_level=True,
        both_pure_foot_paths_and_closed_intervals_agree_at_every_level=True,
    )

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--first-only", action="store_true")
    parser.add_argument("--independent-only", action="store_true")
    args = parser.parse_args()
    if args.first_only:
        _, result = independent_first()
    else:
        result = independent_word()
        if not args.independent_only:
            compare_production(result)
            compare_material(result)
    print(json.dumps(result, indent=1))


if __name__ == "__main__":
    main()
