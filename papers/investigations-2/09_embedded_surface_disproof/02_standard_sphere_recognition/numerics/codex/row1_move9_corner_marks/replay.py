"""SSR-E03ar exact marked replay of the two frozen move-9 corner arms."""

import argparse
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
PRODUCER = BASE / "row1_move9_corner_search"
REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE9_CORNER_TEST_20261130.md"
INPUTS = {
    REQUEST: "aba826ff24cac2c1c6b445bba44c5c006336361eaec11f550aa37eeba439a025",
    "row1_move9_faces/word.json":
        "2fd2f232ce7fad5bf6954982b0d678c4b0fa149be0d59888010e8d5275e32205",
    "row1_move9_check/receipt.json":
        "d612d8759dc0c83bf89a907f885532f48de30aff7d76385f9d93f997b2598292",
    "row1_move9_marks/receipt.json":
        "4422f7e6dc5711ea7a28644127ec7673971a7b9ca1500358d526424f45845413",
    "row1_movie/stage_1.json":
        "af35b3abf265d7931dd1b65b21033444e5a32b6dadfd0fbb295d71b5005b726f",
    "row1_movie/stage_2.json":
        "dccdff45f69396cf5ff58a24ecf2fc833f83b72af1302b88afe95c354c697a9f",
    "row1_move5_feet/receipt.json":
        "bfab4a753c0f9e07f18ed24b48f98560eb64552311fa7211461ebeb6eae96f0d",
    "row1_belts/receipt.json":
        "f7c9cdc5cb995ed2b5d0a55bdcd2058ddd04ad8cd783e67262c9ca775217e953",
    "row1_move9_marks/replay.py":
        "b0842de0889181a6434666f433e7840b708c809274d9dd4e97ba58e0acd0c253",
    "row1_move8_marks/replay.py":
        "e34b75677d0cb5bb2abfb1a05c059220f7e11eb24ff4a2cf8acc38fc59827a64",
    "row1_move7_marks/replay.py":
        "ab3276a396d73f45433c9e11e0368fcc54a7c7e62a75827f689d025269f1d34e",
    "row1_move4_faces/search.py":
        "ff6fdf5abdc55a9977928b2c2c02343113d789e1d865cd61f2c77fc568146884",
    "row1_move3_search/search.py":
        "271706d4a23455759b84ee9d0766addd78b32debf25deb28245e8f1803e07249",
}
COMPONENTS = ["I0", "I1", "m", "gamma_u"]
COEFFICIENTS = [3, 0]
PURE_CORNERS = [[1, 0], [15, 2], [7, 1]]
NEXT_PURE_CORNERS = [[4, 0], [10, 0], [7, 1]]
CORNER_LABELS = {25, 35, 0}
FIRST_A = ["inverse mixed RII", {
    "face": [[0, 1], [25, 0], [39, 1], [40, 3], [35, 2]],
    "ports": [[40, 3], [25, 0]],
    "new_labels": [61, 62],
}]
FIRST_B = ["mixed RIII", [[44, 1], [39, 0], [25, 1]]]
ATTACHMENT_INTERVAL = (Fraction(5, 12), Fraction(7, 12))

raw = runpy.run_path(str(BASE / "row1_move3_search/search.py"))
mark_engine = runpy.run_path(str(BASE / "row1_move7_marks/replay.py"))
previous = runpy.run_path(str(BASE / "row1_move8_marks/replay.py"))
marked = runpy.run_path(str(BASE / "row1_move9_marks/replay.py"))
local = runpy.run_path(str(BASE / "row1_move4_faces/search.py"))
pack, show, edge, fraction, rotate_cycle = (
    marked[k] for k in ("pack", "show", "edge", "ratio", "cycle_key")
)


def read_inputs():
    inputs = {}
    for rel, expected in INPUTS.items():
        contents = (BASE / rel).read_bytes()
        assert sha256(contents).hexdigest() == expected, rel
        if rel.endswith(".json"):
            inputs[rel] = json.loads(contents)
    return inputs


def packed_face(face):
    return tuple(map(pack, face))


def shown_face(face):
    return [show(d) for d in face]


def lower_reference(movie, stage2, belts):
    strip = movie["band_data"][1]
    assert strip == stage2["input"]["bands"][1]
    assert strip["spec"] == "0a05_0_1" and strip["half_twists"] == 1
    assert not strip["strand_under_band"]
    assert strip["slots"] == [p["dart"] for p in movie["lower_band_stored_feet_in_band_top_order"]]
    assert strip["witness"]["dual_face_path"] == movie["lower_band_dual_path_in_saved_face_labels"]
    assert movie["lower_band_interior_face_side_darts"] == [[1, 1], [0, 3]]
    saddle = belts["lower_saddle"]
    assert saddle["twist_crossing_label"] == 10
    assert saddle["disk_section_darts_and_far_ends"] == [[[10, 1], [0, 1]], [[10, 2], [2, 0]]]
    twins, _ = raw["initial"](stage2["start"])
    for dart, mate in saddle["disk_section_darts_and_far_ends"]:
        assert twins[pack(dart)] == pack(mate)
    assert saddle["local_circle_framing"] == 0
    assert saddle["oriented_disk_intersections_by_induced_output_component"] == [1, -1, 0]
    return {
        "band": strip,
        "attachment_intervals_in_band_top_order": {
            "centers_in_stored_chart": movie["lower_band_stored_feet_in_band_top_order"],
            "interior_face_side_darts": movie["lower_band_interior_face_side_darts"],
            "pure_interval_convention": list(map(fraction, ATTACHMENT_INTERVAL)),
            "interval_choice": "A small closed representative around each stored midpoint. "
                               "The saved band does not specify a width.",
        },
        "saddle_circle_below_band": {
            "reference": "row1_belts/receipt.json:lower_saddle",
            "component": "gamma_l",
            "local_framing": saddle["local_circle_framing"],
            "twist_crossing_label": saddle["twist_crossing_label"],
            "disk_section_darts_and_far_ends": saddle["disk_section_darts_and_far_ends"],
            "induced_signed_disk_intersections_on_U0_U1_U2":
                saddle["oriented_disk_intersections_by_induced_output_component"],
            "red_component_entries": saddle["red_component_entries"],
        },
        "common_placement_of_strip_and_saddle_circle_relative_to_disk": "open",
    }


def attachment_intervals(charts, profiles, foot_rows):
    """Locate chosen pure intervals in the carried piecewise affine coordinates."""
    intervals = {}
    low, high = ATTACHMENT_INTERVAL
    for row in foot_rows:
        name = row["mark"]
        assert low < Fraction(*row["fraction_along_pure_edge_from_named_dart"]) < high
        record = {"pure_edge_in_printed_direction": row["pure_dart_then_pure_mate"]}
        for convention, chart in charts.items():
            segments = []
            cursor = low
            for dart, mate in row[f"{convention}_joint_subedges_printed_order"]:
                path = profiles[name][convention][pack(dart)]
                segment_low = max(low, path[0][1])
                segment_high = min(high, path[-1][1])
                if segment_low >= segment_high:
                    continue
                assert segment_low == cursor and chart[0][pack(dart)] == pack(mate)
                inverse = [(p, t) for t, p in path]
                in_subedge = [marked["interpolation"](inverse, p)
                              for p in (segment_low, segment_high)]
                segments.append({
                    "directed_joint_edge": [dart, mate],
                    "closed_joint_interval": list(map(fraction, in_subedge)),
                    "closed_pure_interval": list(map(fraction, (segment_low, segment_high))),
                })
                cursor = segment_high
            assert cursor == high
            record[convention] = segments
        intervals[name] = record
    return intervals


def supports(charts, slots, projection, points, pure_corners):
    record, data = {}, {}
    for convention, (twins, arrows) in charts.items():
        lookup = projection[convention]
        kept = {d & ~3 for d in lookup.values()}
        corners = tuple(lookup[pack(d)] for d in pure_corners)
        sides = [raw["side"](twins, corner, kept)[0] for corner in corners]
        inner, outer, boundary = local["neighborhood"](twins, sides)
        interior = {d for face in inner for d in face}
        visits, columns = [], []
        for side in sides:
            side_visits = []
            signed_sums = dict.fromkeys(("pure_over", "pure_under"), 0)
            for dart in side[:-1]:
                visit = twins[dart]
                other = (visit & ~3) + (1 - (visit & 1))
                height = "pure_over" if visit & 1 else "pure_under"
                sign = raw["crossing_sign"](arrows, visit & ~3)
                participant = COMPONENTS[abs(arrows[other]) - 1]
                side_visits.append({
                    "crossing": visit // 4, "opposite_component": participant,
                    "height": height, "sign": sign,
                })
                if participant == "gamma_u":
                    signed_sums[height] += sign
            visits.append(side_visits)
            columns.append(signed_sums)
        data[convention] = (sides, inner, outer, boundary)
        record[convention] = {
            "directed_sides": [[edge(charts[convention], d) for d in side] for side in sides],
            "interior_faces": list(map(shown_face, inner)),
            "side_adjacent_exterior_faces": list(map(shown_face, outer)),
            "boundary_marks": [n for n, (d, _, _) in points[convention].items() if d in boundary],
            "interior_marks": [n for n, (d, e, _) in points[convention].items()
                               if d in interior and e in interior],
            "crossing_visits_on_open_sides": visits,
            "upper_signed_side_sums": columns,
        }
    for key in ("boundary_marks", "interior_marks", "crossing_visits_on_open_sides",
                "upper_signed_side_sums"):
        assert record["raw"][key] == record["normalized"][key], key
    raw_sides, raw_inner, raw_outer, _ = data["raw"]
    normalized_sides, normalized_inner, normalized_outer, _ = data["normalized"]
    assert [[slots[d] for d in s] for s in raw_sides] == normalized_sides
    for a, b in ((raw_inner, normalized_inner), (raw_outer, normalized_outer)):
        assert {rotate_cycle(tuple(slots[d] for d in f)) for f in a} == {rotate_cycle(f) for f in b}
    record["side_lengths"] = list(map(len, raw_sides))
    return record, data["raw"]


def compare_support(record, producer):
    assert record["side_lengths"] == producer["side_lengths"]
    for convention in ("raw", "normalized"):
        assert record[convention]["directed_sides"] == producer[f"side_edges_{convention}"]
        for role, key in (("interior", "interior_faces"),
                          ("exterior", "side_adjacent_exterior_faces")):
            got = {rotate_cycle(packed_face(f)) for f in record[convention][key]}
            expected = {rotate_cycle(packed_face(f)) for f in producer[f"{role}_faces_{convention}"]}
            assert got == expected


def replay_operation(chart, neighborhood, move):
    twins, arrows = chart
    sides, inner, outer, _ = neighborhood
    kind, support = move
    face = packed_face(support["face"] if kind == "inverse mixed RII" else support)
    inside = {rotate_cycle(f) for f in inner}
    outside = {rotate_cycle(f) for f in outer}
    assert rotate_cycle(face) in inside | outside
    if kind == "inverse mixed RII":
        over, under = packed_face(support["ports"])
        assert over in face and under in face and over != under and twins[over] != under
        assert {abs(arrows[over]), abs(arrows[under])} in ({1, 4}, {2, 4})
        birth_bases = [4 * c for c in support["new_labels"]]
        assert len(set(birth_bases)) == 2 and all(b not in twins for b in birth_bases)
    else:
        bases = [d & ~3 for d in face]
        mixed = any(abs(arrows[d]) > 2 for base in bases for d in (base, base + 1))
        assert mixed == (kind != "pure RIII")
        if kind == "mixed RII deletion":
            assert len(face) == len(set(bases)) == 2
            assert (face[0] & 1) != (face[1] & 1)
            assert all((d & 1) == (twins[d] & 1) for d in face)
            assert sum(raw["crossing_sign"](arrows, b) for b in bases) == 0
        else:
            assert raw["normalize_triangle"](face) == face
            if kind == "pure RIII":
                assert list(map(len, sides)) == [1, 1, 1]
                assert face == raw["normalize_triangle"](tuple(side[0] for side in sides))
    new = marked["replay_move"](raw, chart, move)
    if kind == "inverse mixed RII":
        assert sum(raw["crossing_sign"](new[1], b) for b in birth_bases) == 0
        kept = {d & ~3 for d in twins}
        for port, height in ((over, 1), (under, 0)):
            path, mate = raw["side"](new[0], port, kept)
            assert mate == twins[port] and len(path) == 3
            assert all((d & 1) == height for d in path[1:])
    surviving = {d for d in arrows.keys() & new[1].keys() if d % 4 == 0}
    assert all(raw["crossing_sign"](arrows, d) == raw["crossing_sign"](new[1], d)
               for d in surviving)
    return new


def corner_event(chart, move, before, after):
    if move[0] != "mixed RIII":
        return None
    bases = [pack(d) & ~3 for d in move[1]]
    pure = [b // 4 for b in bases if b // 4 in CORNER_LABELS]
    if len(pure) != 1:
        return None
    crossing_heights = []
    other_components_against_upper = []
    for base in bases:
        lower, upper = [COMPONENTS[abs(chart[1][base + i]) - 1] for i in (0, 1)]
        crossing_heights.append({"crossing": base // 4, "over": upper, "under": lower})
        if "gamma_u" in (lower, upper):
            other_components_against_upper.append(lower if upper == "gamma_u" else upper)
    if len(other_components_against_upper) != 2:
        return None
    old_columns = before["raw"]["upper_signed_side_sums"]
    new_columns = after["raw"]["upper_signed_side_sums"]
    return {
        "corner": pure[0],
        "crossing_heights": crossing_heights,
        "change_in_upper_signed_side_sums": [
            {key: b[key] - a[key] for key in a} for a, b in zip(old_columns, new_columns, strict=True)
        ],
    }


def validate_arm(case, moves, events, completed):
    assert 1 <= len(moves) <= 10
    assert sum(m[0] == "inverse mixed RII" for m in moves) <= 1
    assert all(k != "pure RIII" for k, _ in moves[:-1])
    assert completed == (moves[-1][0] == "pure RIII")
    if case == "A" or case == "A-control":
        assert moves[0][0] == "inverse mixed RII"
        if case == "A-control":
            assert moves == [FIRST_A]
        assert len(events) <= 2
        assert len({e["corner"] for e in events}) <= 1
        columns = set()
        for event in events:
            corner = event["corner"]
            assert corner in (25, 35)
            assert any(h["over"] == ("gamma_u" if corner == 25 else "I1")
                       and h["under"] == ("I1" if corner == 25 else "gamma_u")
                       for h in event["crossing_heights"])
            middle = event["change_in_upper_signed_side_sums"][1]
            assert sorted(middle.values()) == [-1, 0]
            column, = (k for k, v in middle.items() if v == -1)
            assert column not in columns
            columns.add(column)
        if completed:
            assert len(events) == len(columns) == 2
    else:
        assert case in ("B", "B-first")
        assert moves[0][0] == FIRST_B[0]
        assert rotate_cycle(packed_face(moves[0][1])) == rotate_cycle(packed_face(FIRST_B[1]))
        assert 1 <= len(events) <= 5 and events[0]["corner"] == 25
        if case == "B-first":
            assert len(moves) == 1
        if completed:
            assert len(events) >= 3
            if len(events) == 3:
                assert {e["corner"] for e in events} == CORNER_LABELS


def replay(case, word_path=None):
    inputs = read_inputs()
    restart_word = inputs["row1_move9_faces/word.json"]
    source_chart = restart_word["certificate"]["levels"][7]
    independent = inputs["row1_move9_check/receipt.json"]
    check = independent["levels"][7]
    source = inputs["row1_move9_marks/receipt.json"]
    inherited = source["levels"][7]
    stage1, stage2 = [inputs[f"row1_movie/stage_{i}.json"] for i in (1, 2)]
    pure_feet = inputs["row1_move5_feet/receipt.json"]
    assert independent["exact_production_chart_agreement"]
    assert check["attaching_coefficients"] == source_chart["attaching_coefficients"] == COEFFICIENTS
    assert {m["mark"]: m for m in check["marks"]} == {m["mark"]: m for m in inherited["marks"]}
    assert stage1["search"]["moves"][8]["move"] == ["RIII", PURE_CORNERS]
    movie = source["retained_movie_context"]
    assert previous["protected_movie"](mark_engine, source_chart, {"retained_movie_context": {
        key: value for key, value in movie.items()
        if key not in ("inverse_III_13_foot_2", "cap_closure_order")
    }}, stage1, stage2, pure_feet) == movie
    lower = lower_reference(movie, stage2, inputs["row1_belts/receipt.json"])

    producer = [None, None]
    producer_steps = [None]
    digest = None
    completed = False
    if word_path is None:
        moves = [FIRST_A if case == "A-control" else FIRST_B]
    else:
        word_bytes = word_path.read_bytes()
        word = json.loads(word_bytes)
        digest = sha256(word_bytes).hexdigest()
        moves = word["certificate"]["moves"]
        producer = word["certificate"]["levels"]
        producer_steps = word["certificate"]["replay_steps"]
        completed = word["success"]
        assert word["retained_movie_context"] == movie
    assert len(moves) + 1 == len(producer)
    chart_raw = raw["initial"](source_chart["endpoint_raw"])
    canonical = source_chart["pure_projection"]["stage_to_normalized_chart"]
    assert canonical == check["stage_to_normalized_chart"]
    metadata = {row["mark"]: {key: row[key] for key in
                             ("kind", "signed_component", "intersection_sign") if key in row}
                for row in inherited["marks"]}
    points = {c: previous["coordinates"](inherited, c) for c in ("raw", "normalized")}
    assert points["raw"]["disk-1"] == (pack([40, 2]), pack([39, 3]), Fraction(2, 3))
    assert points["raw"]["disk-6"] == (pack([37, 2]), pack([59, 2]), Fraction(1, 2))
    assert points["normalized"]["disk-1"] == points["raw"]["disk-1"]
    assert points["normalized"]["disk-6"] == (pack([37, 2]), pack([59, 0]), Fraction(1, 2))
    foot_profiles, prev_support = None, None
    levels, undo, events = [], [], []
    for index, (move, record) in enumerate(zip([None] + moves, producer, strict=True)):
        local_maps, maps = None, None
        if move is not None:
            before, old_slots = charts, slots
            chart_raw = replay_operation(before["raw"], neighborhood, move)
            if case == "B" and index == 2 and move[0] == "mixed RIII":
                assert chart_raw != raw["initial"](source_chart["endpoint_raw"])
        slots, normal = previous["normalize"](raw, chart_raw)
        charts = {"raw": chart_raw, "normalized": normal}
        if move is None:
            assert normal == raw["initial"](check["normalized_chart"])
            mark_engine["compare_chart"](raw, chart_raw, source_chart)
        else:
            maps, local_maps = marked["step_maps"](
                raw, mark_engine, previous, (before, charts), (old_slots, slots), points, move)
            inverse = {c: marked["inverse_map"](before[c], charts[c], maps[c]) for c in charts}
            undo.append((before, charts, points, foot_profiles, inverse))
            points = {c: marked["map_points"](before[c], charts[c], maps[c], points[c]) for c in charts}
        if record is not None:
            mark_engine["compare_chart"](raw, chart_raw, record)
        raw["check_arrows"](*chart_raw)
        assert len(list(raw["walk_faces"](chart_raw[0]))) == len(chart_raw[0]) // 4 + 2
        assert local["invariants"](chart_raw[1]) == source_chart["signed_data"]
        pure_level = 9 if move and move[0] == "pure RIII" else 8
        stage = stage1["search"]["moves"][pure_level - 1]["diagram"]
        pure_check, projection = marked["projection_data"](
            raw, previous, charts, slots, canonical, stage, pure_level)
        previous_level = levels[-1] if levels else inherited
        level = previous["checked_report"](
            mark_engine, raw, chart_raw, points, metadata, move, inherited, previous_level["marks"])
        for invariant in ("disk_unsigned_intersections", "disk_algebraic_intersections"):
            assert level[invariant] == inherited[invariant]
        level["attaching_coefficients"] = COEFFICIENTS
        level["signed_invariants"] = source_chart["signed_data"]
        level["pure_projection"] = pure_check
        level["raw_to_normalized_slot_rotations"] = [
            [d // 4, slots[d] % 4] for d in sorted(slots) if d % 4 == 0 and slots[d] % 4
        ]
        level["chart_match_darts_per_convention"] = len(chart_raw[0]) if record is not None else None
        level["lower_foot_paths"], foot_profiles = marked["foot_paths"](
            raw, charts, projection, points, pure_feet["inverse_levels_17_through_5"][str(pure_level)],
            inherited["lower_foot_paths"], foot_profiles, maps)
        level["lower_attaching_intervals"] = attachment_intervals(
            charts, foot_profiles, level["lower_foot_paths"])
        if pure_level == 8:
            support, neighborhood = supports(charts, slots, projection, points, PURE_CORNERS)
            if record is not None:
                compare_support(support, record)
            if move is None:
                compare_support(support, source_chart)
                assert support["side_lengths"] == [1, 3, 1]
                assert level["marks"] == inherited["marks"]
                assert level["lower_foot_paths"] == inherited["lower_foot_paths"]
            else:
                event = corner_event(before["raw"], move, prev_support, support)
                if event is not None:
                    event["level"] = index
                    events.append(event)
                    level["upper_circle_corner_event"] = event
            prev_support = support
            level["move_9_support"] = support
        else:
            next_move = stage1["search"]["moves"][9]["move"]
            assert next_move == ["RIII", NEXT_PURE_CORNERS]
            support, _ = supports(charts, slots, projection, points, NEXT_PURE_CORNERS)
            if record is not None:
                compare_support(support, record["next_pure_support"])
                assert not record["next_pure_support"]["executed"]
            support["saved_pure_move"] = next_move
            support["executed"] = False
            level["next_pure_support"] = support
        if local_maps is not None:
            if move[0] == "inverse mixed RII" and producer_steps[index - 1] is not None:
                assert local_maps == producer_steps[index - 1]["affine_birth_sites"]
            elif move[0] in ("mixed RIII", "pure RIII"):
                local_maps["normalized"] = []
                for old in local_maps["raw"]:
                    new = {"signed_component": old["signed_component"]}
                    for key, conversion in (
                        ("before_raw", old_slots),
                        ("exterior_mates_before_raw", old_slots),
                        ("after_raw", slots),
                        ("exterior_mates_after_raw", slots),
                    ):
                        new[key.removesuffix("_raw") + "_normalized"] = [
                            show(conversion[pack(d)]) for d in old[key]
                        ]
                    local_maps["normalized"].append(new)
            level["local_strand_maps"] = local_maps
        levels.append(level)

    validate_arm(case, moves, events, completed)
    for level in levels:
        assert set(level["changed_mark_rows"]) <= {"disk-1"}
    if completed:
        assert levels[-2]["move_9_support"]["side_lengths"] == [1, 1, 1]
    for before, after, prior, prior_profiles, inverse in reversed(undo):
        points = {c: marked["map_points"](after[c], before[c], inverse[c], points[c]) for c in after}
        assert points == prior
        for name, profiles in foot_profiles.items():
            for convention, profile in profiles.items():
                recovered = marked["transport_profile"](profile, inverse[convention])
                marked["compare_profiles"](prior_profiles[name][convention], recovered)
        foot_profiles = prior_profiles

    return {
        "packet": "SSR-E03ar",
        "date": "2026-11-30 America/New_York",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "dispatch": "gpt-6.2-sol/ultra",
        "serving_telemetry": "unavailable",
        "request_baseline": "801ea1905e830f163d8f1ec7f037bcdceaa47e1f",
        "input_sha256": INPUTS,
        "producer_word_sha256": digest,
        "case": case,
        "bounds": {"elementary_moves": 10, "births": 1,
                   "maximum_upper_corner_events": 2 if case.startswith("A") else 5},
        "moves_applied": len(moves),
        "births_applied": sum(m[0] == "inverse mixed RII" for m in moves),
        "pure_move_9_completed": completed,
        "upper_circle_corner_events": events,
        "components": COMPONENTS,
        "disk_boundary": source["disk_boundary"],
        "retained_movie_context": movie,
        "lower_geometry_reference": lower,
        "round_trip_conventions": ["raw", "normalized"],
        "exact_21_mark_round_trip_at_every_level": True,
        "exact_pure_foot_coordinate_and_attachment_interval_round_trip": True,
        "levels": levels,
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("case", choices=("A-control", "B-first", "A", "B"))
    parser.add_argument("word", nargs="?", type=Path)
    args = parser.parse_args()
    word = args.word
    if word is None and args.case in ("A", "B"):
        word = PRODUCER / f"arm_{args.case.lower()}.json"
    print(json.dumps(replay(args.case, word), indent=1))
