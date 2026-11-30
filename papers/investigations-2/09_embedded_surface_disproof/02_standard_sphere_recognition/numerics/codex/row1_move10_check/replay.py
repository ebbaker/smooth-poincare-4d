"""Replay SSR-E03au with the normalized Spherogram diagram and fixed raw slots."""

import argparse
from collections import deque
from fractions import Fraction
from importlib.metadata import version
import json
from pathlib import Path
import runpy

from spherogram.links import simplify


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REQUEST = BASE.parents[2] / "research-progress/handoffs/REQUEST_SSR_E03_MOVE10_20261130.md"
PRODUCER = BASE / "row1_move10_faces"
PRIOR = runpy.run_path(str(BASE / "row1_move9_corner_check/replay.py"))
MOVES = PRIOR["PRIOR"]
EIGHT = MOVES["PRIOR"]
REGION = EIGHT["PRIOR"]
reader = PRIOR["reader"]
read, digest, label, cycle = (PRIOR[k] for k in ("read", "digest", "label", "cycle"))
chart_compare, arrow_map, edge_map, rename = (
    PRIOR[k] for k in ("compare_chart", "arrow_map", "edge_map", "rename")
)
FIRST = [(0, 1), (43, 3), (62, 2)]
INPUTS = {
    "row1_move9_corner_search/arm_b.json": "83b945fe931a32954723ee804037412671189f667b30c8028ddffe7a82ab4886",
    "row1_move9_corner_check/receipt.json": "80bf380ff1d6f86231e367ba3457d4e0b708e68cba0d6e578e257680ca9b4299",
    "row1_move9_corner_marks/arm_b.json": "2c94afdd44099a8d3970f1ba677f4f4f72029d0ceb4315defab4c9cc8b4f11d3",
    **{key: value for key, value in PRIOR["INPUTS"].items() if "stage_" in key},
}


def canonical(value):
    """Convert tuples to arrays uniformly for comparisons with receipts."""
    return json.loads(json.dumps(value))


def as_mark_objects(rows):
    return {row["mark"]: (tuple(row["dart_normalized"]), Fraction(*row["fraction_from_dart_to_mate"]))
            for row in rows}


def check_mark(rows, name, dart, mate, fraction):
    mark, = [row for row in rows if row["mark"] == name]
    assert (mark["dart_raw"], mark["mate_raw"], mark["fraction_from_dart_to_mate"]) == (
        list(dart), list(mate), list(fraction)
    )


def height(dart):
    return "over" if dart[1] % 2 else "under"


def face_data(link, face, offsets, marks, legal_triangles, pure_labels):
    edges, arrows = edge_map(link), arrow_map(link)
    signs = PRIOR["crossing_signs"](link)
    labels = {d[0] for d in face}
    heights = [[height(d), height(edges[d])] for d in face]
    participants = sorted({abs(arrows[d]) - 1 for d in face})
    legal_bigon = (len(face) == len(labels) == 2
                   and sorted(signs[c] for c in labels) == [-1, 1]
                   and sorted(heights) == [["over", "over"], ["under", "under"]])
    mixed = labels - pure_labels and max(participants) >= 2
    edge_darts = set(face) | {edges[d] for d in face}
    return dict(
        raw_face=cycle(rename(d, offsets, True) for d in face), normalized_face=face,
        crossing_signs=sorted((c, signs[c]) for c in labels), edge_heights=heights,
        participants=participants, legal_mixed_III=bool(mixed and face in legal_triangles),
        legal_mixed_II=bool(mixed and legal_bigon),
        marks=[row["mark"] for row in marks if tuple(row["dart_normalized"]) in edge_darts],
    )


def support_data(link, stage, mapping, offsets, rows, pure_labels):
    sides, faces, interior, exterior = MOVES["triangle_region"](link, stage, mapping)
    report = MOVES["support"](link, stage, mapping, offsets, rows)
    edges, arrows = edge_map(link), arrow_map(link)
    report["side_counts"] = PRIOR["side_counts"](
        sides, pure_labels, arrows, edges, PRIOR["crossing_signs"](link)
    )
    for side in report["side_counts"]:
        for visit in side["visits"]:
            visit["raw_visit"] = rename(visit["normalized_visit"], offsets, True)
            visit["spectator_height"] = "over" if visit["pure_height"] == "under" else "under"
    legal = {cycle(map(label, f)) for f in simplify.possible_type_III_moves(link)}
    report["small_faces"] = [
        dict(face_data(link, face, offsets, rows, legal, pure_labels),
             region="interior" if face in interior else "side-adjacent exterior")
        for face in sorted(interior | exterior) if len(face) in (2, 3)
    ]
    return report


class Replay:
    def __init__(self, arm="b"):
        normalized = read(BASE / "row1_move9_corner_check/receipt.json")[f"arm_{arm}"]["levels"][-1]
        raw = read(BASE / f"row1_move9_corner_search/arm_{arm}.json")["certificate"]["levels"][-1]
        marks = read(BASE / f"row1_move9_corner_marks/arm_{arm}.json")["levels"][-1]["marks"]
        assert marks == normalized["marks"]
        self.link = reader.diagram(normalized["normalized_chart"])
        self.offsets = dict(normalized["raw_to_normalized_slot_rotations"])
        chart_compare(self.link, raw["endpoint_raw"], self.offsets)
        chart_compare(self.link, raw["endpoint_normalized"], {})
        self.sources = marks
        self.marks = as_mark_objects(marks)
        self.signs = {row["mark"]: row["intersection_sign"] for row in marks if row["kind"] == "puncture"}
        self.expected = PRIOR["invariants"](self.link)
        assert self.expected == normalized["signed_invariants"]
        self.stages = read(BASE / "row1_movie/stage_1.json")["search"]["moves"]
        assert len(self.stages) == 17
        self.targets = {i: reader.diagram(self.stages[i - 1]["diagram"]) for i in (9, 10)}
        self.pure_to_raw = {p: (c, r) for p, c, r in normalized["stage_to_raw_chart"]}
        self.pure_labels = {c for c, _ in self.pure_to_raw.values()}
        self.saved = 9
        self.initial_orders = normalized["cyclic_orders"]
        self.used_labels = set(reader.labels(self.link))

    def mapping(self):
        return MOVES["mapped_projection"](self.link, self.targets[self.saved], self.pure_to_raw, self.offsets)

    def level(self):
        mapping = self.mapping()
        level = MOVES["record_level"](self.link, self.offsets, mapping, self.saved, self.expected,
                                      self.marks, self.sources, self.signs)
        assert level["cyclic_orders"] == self.initial_orders
        if self.saved == 9:
            level["support"] = support_data(self.link, self.stages[9], mapping, self.offsets,
                                            level["marks"], self.pure_labels)
        return canonical(level)

    def step(self, move, last=False, control=False):
        kind, raw = move
        raw_face = raw["face"] if kind == "inverse mixed RII" else raw
        norm = cycle(rename(tuple(d), self.offsets) for d in raw_face)
        assert self.saved == 9
        sides, faces, interior, exterior = MOVES["triangle_region"](self.link, self.stages[9], self.mapping())
        assert control or norm in interior | exterior
        face = faces[norm]
        old_signs = PRIOR["crossing_signs"](self.link)
        arrows, edges = arrow_map(self.link), edge_map(self.link)
        pure = kind == "pure RIII"
        inserted, removed = set(), set()
        support_crossings = {d[0] for d in norm}
        if kind == "inverse mixed RII":
            ports_norm = [rename(tuple(d), self.offsets) for d in raw["ports"]]
            ports = {label(d): d for d in face}
            participants = {abs(arrows[d]) - 1 for d in ports_norm}
            assert participants in ({0, 2}, {1, 2})
            assert ports_norm[1] not in (ports_norm[0], edges[ports_norm[0]])
            inserted = set(raw["new_labels"])
            assert len(inserted) == 2 and not inserted & self.used_labels
            self.used_labels.update(inserted)
            self.offsets, self.marks, paths = MOVES["move_birth"](
                self.link, self.offsets, self.marks, [ports[d] for d in ports_norm], raw["new_labels"]
            )
            for path, wanted in zip(paths, ("over", "under"), strict=True):
                assert [height(row["mate_normalized"]) for row in path["after"][:-1]] == [wanted] * 2
            support_crossings = inserted
        else:
            participants = {abs(arrows[c, i]) - 1 for c in support_crossings for i in (0, 1)}
            assert (max(participants) < 2) == pure
            if kind == "mixed RII deletion":
                assert len(norm) == len(support_crossings) == 2
                assert sorted(old_signs[c] for c in support_crossings) == [-1, 1]
                assert sorted((height(d), height(edges[d])) for d in norm) == [
                    ("over", "over"), ("under", "under")
                ]
                rotations, self.marks, old_paths = EIGHT["delete_bigon"](
                    self.link, face, self.offsets, self.marks
                )
                self.offsets = MOVES["update_offsets"](self.offsets, rotations)
                paths = MOVES["trace_strands"](self.link, old_paths, set(), self.offsets)
                removed = support_crossings
            else:
                assert kind in ("pure RIII", "mixed RIII")
                choices = {cycle(map(label, row)): row for row in simplify.possible_type_III_moves(self.link)}
                if pure:
                    assert last and all(len(side) == 1 for side in sides)
                    assert norm == cycle(label(side[0]) for side in sides)
                    self.saved = 10
                self.offsets, self.marks, paths = MOVES["move_triangle"](
                    self.link, self.offsets, self.marks, choices[norm]
                )
        signs_after = PRIOR["crossing_signs"](self.link)
        assert signs_after.keys() == (old_signs.keys() - removed) | inserted
        assert all(old_signs[c] == signs_after[c] for c in old_signs.keys() - removed)
        return canonical(dict(
            kind=kind, raw_support=cycle(map(tuple, raw_face)), normalized_support=norm,
            region=("interior" if norm in interior else
                    "side-adjacent exterior" if norm in exterior else "outside frozen region"),
            participating_slots=sorted(participants),
            crossing_signs_before=sorted((c, old_signs[c]) for c in support_crossings if c in old_signs),
            crossing_signs_after=sorted((c, signs_after[c]) for c in support_crossings if c in signs_after),
            strand_paths=paths,
        ))


def first_replay():
    for path, expected in INPUTS.items():
        assert digest(BASE / path) == expected, path
    replay = Replay()
    initial = replay.level()
    assert initial["saved_pure_move"] == 9 and initial["crossings"] == 58
    assert initial["support"]["side_lengths"] == [3, 1, 5]
    check_mark(initial["marks"], "disk-1", (25, 3), (35, 0), (2, 3))
    step = replay.step(["mixed RIII", FIRST])
    after = replay.level()
    assert step["region"] == "interior" and after["saved_pure_move"] == 9
    for level in (initial, after):
        check_mark(level["marks"], "Rplus", (13, 0), (4, 1), (2, 3))
    assert after["support"]["side_subedges"][1] == initial["support"]["side_subedges"][1]
    assert before_after_gamma(initial, after) == [[[43], [], [62]], [[], [], []]]
    assert after["support"]["side_lengths"] == [2, 1, 4]
    initial_chart = initial["normalized_chart"]
    inverse_check = Replay()
    inverse_check.step(["mixed RIII", FIRST])
    inverse_face, = [
        cycle(rename(label(d), replay.offsets, True) for d in face)
        for face in simplify.possible_type_III_moves(replay.link)
        if {label(d)[0] for d in face} == {0, 43, 62}
    ]
    inverse_step = inverse_check.step(["mixed RIII", inverse_face], control=True)
    chart_compare(inverse_check.link, initial_chart, {})
    result = dict(
        task="SSR-E03au", date="2026-11-30", timezone="America/New_York",
        intended_author="Edward B. Baker III", assistance="OpenAI Codex",
        requested_dispatch="gpt-6.2-sol/ultra", exact_serving_telemetry="unavailable",
        request_baseline="ec51610caf74", spherogram=version("spherogram"), snappy=version("snappy"),
        input_sha256=dict(INPUTS, request=digest(REQUEST)), levels=[initial, after], steps=[step],
        immediate_inverse_raw_face=inverse_face, immediate_inverse_region=inverse_step["region"],
        inverse_restores_full_normalized_chart=True,
        gamma_on_sides_before_after=before_after_gamma(initial, after),
    )
    return result, replay


def before_after_gamma(*levels):
    return [[[row["crossing"] for row in side["visits"] if row["spectator_component"] == 3]
             for side in level["support"]["side_counts"]] for level in levels]


def same_face(a, b):
    return cycle(map(tuple, a)) == cycle(map(tuple, b))


def signed_boundary_audit(level):
    support = level["support"]
    starts, ends = [], []
    directions = []
    for side in support["side_subedges"]:
        starts.append(side[0]["raw"])
        ends.append(side[-1]["mate_raw"])
        direction, = {-1 if row["signed_component"] > 0 else 1 for row in side}
        directions.append(direction)
    columns = {}
    for spectator, name in ((2, "m"), (3, "gamma_u")):
        columns[name] = [{height: sum(row["sign"] for row in side["visits"]
                                      if row["spectator_component"] == spectator
                                      and row["spectator_height"] == height)
                          for height in ("over", "under")} for side in support["side_counts"]]
    corners = []
    for j, (start, end) in enumerate(zip(starts, ends, strict=True), start=1):
        (other_side, arriving), = [
            (i, incoming) for i, incoming in enumerate(ends, start=1) if incoming[0] == start[0]
        ]
        assert height(start) != height(arriving) and start[0] != end[0]
        low, high = (j, other_side) if height(start) == "under" else (other_side, j)
        corners.append(dict(raw_corner=start[0], lower_side=low, higher_side=high))
    return dict(
        traversal_multipliers=directions, columns_by_spectator_height=columns,
        corners=sorted(corners, key=lambda row: row["raw_corner"]),
        above_boundary_flux={name: sum(mult * side["over"]
                                       for mult, side in zip(directions, rows, strict=True))
                             for name, rows in columns.items()},
    )


def event_at_corner(step, before, after):
    if step["kind"] != "mixed RIII":
        return None
    raw_face = step["raw_support"]
    pure_corners = {d[0] for side in before["support"]["side_subedges"]
                    for d in (side[0]["raw"], side[-1]["mate_raw"])}
    pure_touched = pure_corners & {d[0] for d in raw_face}
    if not pure_touched:
        return None
    corner, = pure_touched
    contacts = []
    for path in step["strand_paths"]:
        middle = path["before"][1]
        reverse = middle["mate_raw"] if middle["dart_raw"][0] == corner else middle["dart_raw"]
        pure = middle["dart_raw"] if middle["dart_raw"][0] == corner else middle["mate_raw"]
        if pure[0] != corner:
            spectator = abs(middle["signed_component"]) - 1
            continue
        contacts.append(dict(raw_pure_corner_dart=pure, raw_mixed_crossing=reverse[0],
                             mixed_crossing_sign=dict(step["crossing_signs_before"])[reverse[0]],
                             spectator_height="under" if height(reverse) == "over" else "over"))
    assert len(contacts) == 2 and spectator >= 2
    name = PRIOR["COMPONENTS"][spectator]
    prev_audit, next_audit = map(signed_boundary_audit, (before, after))
    change = next_audit["above_boundary_flux"][name] - prev_audit["above_boundary_flux"][name]
    middle = contacts[0]["spectator_height"] != contacts[1]["spectator_height"]
    assert abs(change) == int(middle)
    return dict(raw_corner=corner, spectator=name, contacts=contacts,
                height_class="between" if middle else contacts[0]["spectator_height"] + " both",
                above_boundary_flux_change=change)


def zero_birth_audit(first_result):
    """Independently exhaust the tiny local zero-birth graph, keeping raw labels."""
    replay = Replay()
    replay.step(["mixed RIII", FIRST])
    initial = replay.level()
    queue = deque([([["mixed RIII", FIRST]], initial)])
    seen = set()
    results = []
    while queue:
        path, level = queue.popleft()
        signature = chart_key(level)
        if signature in seen:
            continue
        seen.add(signature)
        support = level["support"]
        assert support["side_lengths"] != [1, 1, 1]
        assert len(path) < 16
        candidates = [
            ["mixed RIII" if row["legal_mixed_III"] else "mixed RII deletion", row["raw_face"]]
            for row in support["small_faces"] if row["legal_mixed_III"] or row["legal_mixed_II"]
        ]
        results.append(dict(word=path, side_lengths=support["side_lengths"], raw_legal_candidates=candidates,
                            signed_boundary=signed_boundary_audit(level)))
        for move in candidates:
            if same_face(move[1], first_result["immediate_inverse_raw_face"]):
                continue
            trial = Replay()
            for earlier in path:
                trial.step(earlier)
            trial.step(move)
            queue.append((path + [move], trial.level()))
    return results


def chart_key(level):
    link = reader.diagram(level["normalized_chart"])
    offsets = dict(level["raw_to_normalized_slot_rotations"])
    edges, arrows = edge_map(link), arrow_map(link)
    labels = sorted(edges)
    raw = lambda d: rename(d, offsets, True)
    raw_rows = sorted((raw(d), raw(edges[d]), arrows[d]) for d in labels)
    return tuple(raw_rows), tuple(sorted(PRIOR["crossing_signs"](link).items()))


STATIC_INPUTS = {
    "row1_move9_corner_search/arm_a.json": "dd98780da4329f1d2da4c654841a1137a30458cc32162eda5ed502ca8537a170",
    "row1_move9_corner_marks/arm_a.json": "75ca335f131ec2cdfb72a2e9a44745112c7d0502b4ef4a663e44e58c6aa9692a",
    "row1_move5_feet/receipt.json": "bfab4a753c0f9e07f18ed24b48f98560eb64552311fa7211461ebeb6eae96f0d",
}


def inspect_curl(replay, level):
    link, offsets = replay.link, replay.offsets
    reference = replay.stages[10]
    assert reference["move"] == ["RI", 7, [7]]
    (pure_dart,), = reference["supporting_faces"]
    mapping = replay.mapping()
    lift = REGION["lift_dart"]
    start = lift(pure_dart, link, mapping)
    side = REGION["joint_side"](start, mapping)
    pure_edges = edge_map(replay.targets[10])
    end = lift(pure_edges[tuple(pure_dart)], link, mapping)
    assert side[-1].opposite() == end and start.crossing == end.crossing
    _, interior, exterior = REGION["face_region"](link, [side])
    arrows, edges = arrow_map(link), edge_map(link)
    norm_darts = list(map(label, side))
    signed_side = [EIGHT["edge_row"](dart, edges, offsets, arrows) for dart in norm_darts]
    legal = {cycle(map(label, face)) for face in simplify.possible_type_III_moves(link)}
    face_rows = [
        dict(face_data(link, face, offsets, level["marks"], legal, replay.pure_labels),
             region="interior" if face in interior else "side-adjacent exterior")
        for face in sorted(interior | exterior)
    ]
    side_darts = set(norm_darts) | {edges[dart] for dart in norm_darts}
    inside = {dart for face in interior for dart in face}
    marks_on_boundary = [row for row in level["marks"] if tuple(row["dart_normalized"]) in side_darts]
    marks_inside = [row for row in level["marks"]
                    if (d := tuple(row["dart_normalized"])) in inside and edges[d] in inside]
    counts, = PRIOR["side_counts"](
        [side], replay.pure_labels, arrows, edges, PRIOR["crossing_signs"](link)
    )
    for visit in counts["visits"]:
        visit["raw_visit"] = rename(visit["normalized_visit"], offsets, True)
    return canonical(dict(
        saved_move_number=11, saved_move=reference["move"], executed=False,
        reference_pure_support=[pure_dart, pure_edges[tuple(pure_dart)]],
        full_loop=signed_side, literal_RI_face_present=(tuple([label(start)]) in interior),
        visits=counts["visits"], incident_faces=face_rows,
        loop_marks=marks_on_boundary, interior_marks=marks_inside,
        legal_mixed_III_or_II=[row for row in face_rows if row["legal_mixed_III"] or row["legal_mixed_II"]],
    ))


def static_a(initial_b):
    replay = Replay("a")
    initial_a = replay.level()
    check_mark(initial_a["marks"], "disk-1", (39, 1), (25, 1), (2, 3))
    check_mark(initial_a["marks"], "Rplus", (13, 0), (4, 1), (2, 3))
    assert initial_a["support"]["side_lengths"] == [4, 1, 6]
    controls = PRIOR["endpoint_difference"]({"levels": [initial_a]}, {"levels": [initial_b]})
    assert [len(rows) for rows in controls["unshared_edges"].values()] == [13, 13]
    return dict(level=initial_a, comparison_with_unmodified_b=controls, operations_executed=0)


def retained_context():
    stage_1 = read(BASE / "row1_movie/stage_1.json")["search"]
    stage_2 = read(BASE / "row1_movie/stage_2.json")["search"]
    context = read(BASE / "row1_move9_corner_search/arm_b.json")["retained_movie_context"]
    assert context == read(BASE / "row1_move9_corner_search/arm_a.json")["retained_movie_context"]
    assert context == read(BASE / "row1_move9_corner_marks/arm_b.json")["retained_movie_context"]
    assert context["bands"] == ["23160407_2_1", "0a05_0_1"]
    assert context["interstage_moves"] == [move["move"] for move in stage_1["moves"]]
    assert len(context["interstage_moves"]) == 17
    assert [context["signed_endpoint_map"]] == stage_1["endpoint_maps"]
    assert context["signed_endpoint_map"]["component_images_and_arrow_multipliers"] == [[0, 1], [1, -1]]
    assert context["ordered_attaching_coefficients"] == [["m", 3], ["gamma_u", 0]]
    assert context["cap_closure_order"] == ["U1", "U2", "U0"]
    assert [[i, stage_2["moves"][i - 1]["isolated_components"]] for i in (5, 8, 9)] == context[
        "terminal_stage_2_cap_closures"
    ]
    feet = read(BASE / "row1_move5_feet/receipt.json")
    inverse = context["inverse_III_13_foot_2"]
    for i in (12, 13):
        assert inverse[f"level_{i}"] == feet["inverse_levels_17_through_5"][str(i)][1]
        assert inverse[f"level_{i}"]["normalized_subedge_position"] == "1/2"
    assert inverse["choice"]["chosen_before_dart"] == inverse["level_12"]["dart"] == [4, 1]
    return context


def compare_producer_levels(certificate, replayed):
    for expected, actual in zip(certificate["levels"], replayed, strict=True):
        support = actual.get("support")
        MOVES["check_level"](actual, expected, actual["saved_pure_move"], support)
        if support is not None:
            compare_visits(expected["side_visits"], [side["visits"] for side in support["side_counts"]])
            compare_choices(expected["permitted_mixed_moves_excluding_births"], support["small_faces"])
            for region in ("boundary", "interior"):
                assert sorted(expected[f"{region}_marks"]) == sorted(
                    name for name, row in support["marks_at_support"].items() if row["region"] == region
                )
        if "marks" in expected:
            actual_marks = {row["mark"]: row for row in actual["marks"]}
            assert len(expected["marks"]) == len(actual_marks)
            for mark in expected["marks"]:
                row = actual_marks[mark["mark"]]
                for name in ("dart_raw", "mate_raw", "dart_normalized", "mate_normalized",
                             "signed_component", "fraction_from_dart_to_mate"):
                    assert row[name] == mark[name], (mark["mark"], name)


def compare_producer_steps(certificate, replayed):
    for expected, actual in zip(certificate["replay_steps"], replayed, strict=True):
        # The older checker expects tuples in independently reconstructed paths.
        independently = dict(actual)
        for key in ("raw_support", "normalized_support", "crossing_signs_before", "crossing_signs_after"):
            independently[key] = list(map(tuple, actual[key]))
        participating = sorted({abs(row["signed_component"]) - 1 for row in expected["strands"]})
        MOVES["check_move"](independently, dict(expected, participating_slots=participating))
        if actual["kind"] == "inverse mixed RII":
            for slots in ("raw", "normalized"):
                for birth, path in zip(expected["local_material_correspondence"][slots],
                                       actual["strand_paths"], strict=True):
                    dart, mate = f"dart_{slots}", f"mate_{slots}"
                    assert birth["before_ordered_edge"] == [path["before"][dart], path["before"][mate]]
                    assert birth["after_ordered_subedges"] == [[edge[dart], edge[mate]] for edge in path["after"]]
                    cuts = list(map(Fraction, path["cuts"]))
                    assert [Fraction(*fraction) for fraction in birth["birth_sites_from_ordered_dart"]] == cuts
                    assert [Fraction(*fraction) for fraction in birth["birth_sites_from_mate_in_reverse_order"]] == [
                        1 - cut for cut in reversed(cuts)
                    ]


def compare_visits(expected, independent_sides):
    for actual, wanted in zip(expected, independent_sides, strict=True):
        assert actual == [
            dict(pure_visit_raw=row["raw_visit"], pure_visit_normalized=row["normalized_visit"],
                 spectator=PRIOR["COMPONENTS"][row["spectator_component"]],
                 pure_height=row["pure_height"], crossing_sign=row["sign"])
            for row in wanted
        ]


def compare_choices(expected, independent_faces):
    def key(raw, normalized, interior, kind):
        return cycle(map(tuple, raw)), cycle(map(tuple, normalized)), interior, kind

    assert {key(row["face_raw"], row["face_normalized"], row["interior"], row["move_raw"][0])
            for row in expected} == {
        key(row["raw_face"], row["normalized_face"], row["region"] == "interior",
            "mixed RIII" if row["legal_mixed_III"] else "mixed RII deletion")
        for row in independent_faces if row["legal_mixed_III"] or row["legal_mixed_II"]
    }


def compare_curl(expected, independent):
    assert expected["saved_move_index"] == independent["saved_move_number"] - 1
    assert expected["saved_pure_move"] == independent["saved_move"]
    assert not expected["executed"] and not independent["executed"]
    assert expected["literal_support_present"] == independent["literal_RI_face_present"]
    assert expected["side_lengths"] == [len(independent["full_loop"])]
    for slots in ("raw", "normalized"):
        loop = independent["full_loop"]
        assert expected[f"monogon_start_{slots}"] == loop[0][f"dart_{slots}"]
        assert expected[f"side_edges_{slots}"] == [
            [[row[f"dart_{slots}"], row[f"mate_{slots}"]] for row in loop]
        ]
        for region, key in (("interior", "interior"), ("side-adjacent exterior", "exterior")):
            assert sorted(cycle(map(tuple, f)) for f in expected[f"{key}_faces_{slots}"]) == sorted(
                cycle(map(tuple, row[f"{slots}_face"])) for row in independent["incident_faces"]
                if row["region"] == region
            )
    compare_visits(expected["side_visits"], [independent["visits"]])
    compare_choices(expected["permitted_mixed_moves_excluding_births"], independent["incident_faces"])
    assert expected["boundary_marks"] == [row["mark"] for row in independent["loop_marks"]]
    assert expected["interior_marks"] == [row["mark"] for row in independent["interior_marks"]]


def compare_peer_marks(result, material_path, word_hash):
    material = read(material_path)
    assert material["production_word_sha256"] == word_hash
    assert bool(material["pure_move_10_completed"]) == result["literal_pure_move10_replayed"]
    assert len(material["levels"]) == len(result["levels"])
    for independent, marked in zip(result["levels"], material["levels"], strict=True):
        PRIOR["compare_marked"](independent, marked)
    assert material["retained_movie_context"] == result["retained_movie_context"]
    assert material["pure_reference_replay"]["replayed_all_17_saved_signed_moves"]
    return dict(
        levels=len(material["levels"]), directed_marks_at_each_level=21,
        punctures_with_signs=7, all_mark_rows_agree=True, cyclic_orders_agree=True,
        ordered_open_intervals_agree=True,
    )


def full_replay(result, replay, proposed, first_from_production):
    for path, expected in STATIC_INPUTS.items():
        assert digest(BASE / path) == expected, path
    assert result == read(HERE / "first.json"), "first reconstruction changed after freezing"
    first_cert = first_from_production["certificate"]
    compare_producer_levels(first_cert, result["levels"])
    compare_producer_steps(first_cert, result["steps"])
    result["exact_independent_first_chart_agreement"] = True
    result["zero_birth"] = zero_birth_audit(result)
    result["static_a"] = static_a(result["levels"][0])
    result["retained_movie_context"] = retained_context()
    result["input_sha256"].update(STATIC_INPUTS)

    cert = proposed["certificate"]
    word = cert["moves"]
    assert word[0][0] == "mixed RIII" and same_face(word[0][1], FIRST)
    assert 1 <= len(word) <= 16
    assert sum(kind == "inverse mixed RII" for kind, _ in word) <= 3
    assert all(kind != "pure RIII" for kind, _ in word[:-1])
    assert (word[-1][0] == "pure RIII") == proposed["success"]
    assert cert["component_map"] == [[i, 1] for i in range(4)]
    assert proposed["ordered_components"] == PRIOR["COMPONENTS"]
    assert proposed["attaching_coefficients"] == PRIOR["ATTACHING"]
    result["word"] = word
    result["signed_boundary_checks"] = list(map(signed_boundary_audit, result["levels"]))
    result["steps"][0]["corner_event"] = event_at_corner(result["steps"][0], *result["levels"])
    b_restart = Replay()
    original_feet = MOVES["foot_report"](
        b_restart.link, b_restart.mapping(), b_restart.offsets, b_restart.marks, b_restart.saved
    )
    feet = [original_feet, MOVES["foot_report"](
        replay.link, replay.mapping(), replay.offsets, replay.marks, replay.saved
    )]
    for index, move in enumerate(word[1:], start=1):
        if index == 1 and move[0] == "mixed RIII":
            assert not same_face(move[1], result["immediate_inverse_raw_face"])
        preceding = result["levels"][-1]
        step = replay.step(move, last=index == len(word) - 1)
        level = replay.level()
        step["corner_event"] = event_at_corner(step, preceding, level)
        feet.append(MOVES["foot_report"](replay.link, replay.mapping(), replay.offsets, replay.marks, replay.saved))
        result["steps"].append(step)
        result["levels"].append(level)
        if "support" in level:
            result["signed_boundary_checks"].append(signed_boundary_audit(level))
    assert all(row == original_feet for row in feet)
    result["foot_paths_at_every_level"] = original_feet
    result["literal_pure_move10_replayed"] = replay.saved == 10
    assert result["literal_pure_move10_replayed"] == proposed["success"]
    compare_producer_levels(cert, result["levels"])
    compare_producer_steps(cert, result["steps"])
    chart_compare(replay.link, cert["endpoint"], replay.offsets)
    chart_compare(replay.link, cert["endpoint_normalized"], {})
    assert cert["stage_to_endpoint_chart"] == result["levels"][-1]["stage_to_raw_chart"]
    result["exact_production_chart_agreement"] = True
    if replay.saved == 10:
        result["next_pure_support"] = inspect_curl(replay, result["levels"][-1])
        compare_curl(cert["levels"][-1]["next_pure_support"], result["next_pure_support"])
        result["exact_next_curl_support_agreement"] = True
    else:
        result["next_pure_support"] = result["levels"][-1]["support"]
    return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--first-only", action="store_true")
    args = parser.parse_args()
    result, replay = first_replay()
    if not args.first_only:
        word_path, first_path = (PRODUCER / f"{name}.json" for name in ("word", "first"))
        result = full_replay(canonical(result), replay, read(word_path), read(first_path))
        material_path = BASE / "row1_move10_marks/receipt.json"
        result["peer_mark_comparison"] = compare_peer_marks(result, material_path, digest(word_path))
        result["input_sha256"].update({str(path.relative_to(BASE)): digest(path)
                                       for path in (word_path, first_path, material_path)})
    print(json.dumps(result, indent=1))
