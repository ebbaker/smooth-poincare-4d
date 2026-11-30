"""Exact transport of the move-10 marks and both closed attaching intervals."""

import argparse
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE10_20261130.md"
INPUTS = {
    REQUEST: "eb2861ee437a28b533d3f93aa443c663a0ead6dfe94f5e9d4825778f53123155",
    "row1_move9_corner_search/arm_a.json":
        "dd98780da4329f1d2da4c654841a1137a30458cc32162eda5ed502ca8537a170",
    "row1_move9_corner_search/arm_b.json":
        "83b945fe931a32954723ee804037412671189f667b30c8028ddffe7a82ab4886",
    "row1_move9_corner_check/receipt.json":
        "80bf380ff1d6f86231e367ba3457d4e0b708e68cba0d6e578e257680ca9b4299",
    "row1_move9_corner_marks/arm_a.json":
        "75ca335f131ec2cdfb72a2e9a44745112c7d0502b4ef4a663e44e58c6aa9692a",
    "row1_move9_corner_marks/arm_b.json":
        "2c94afdd44099a8d3970f1ba677f4f4f72029d0ceb4315defab4c9cc8b4f11d3",
    "row1_movie/stage_1.json":
        "af35b3abf265d7931dd1b65b21033444e5a32b6dadfd0fbb295d71b5005b726f",
    "row1_movie/stage_2.json":
        "dccdff45f69396cf5ff58a24ecf2fc833f83b72af1302b88afe95c354c697a9f",
    "row1_move5_feet/receipt.json":
        "bfab4a753c0f9e07f18ed24b48f98560eb64552311fa7211461ebeb6eae96f0d",
    "row1_belts/receipt.json":
        "f7c9cdc5cb995ed2b5d0a55bdcd2058ddd04ad8cd783e67262c9ca775217e953",
    "row1_move9_corner_marks/replay.py":
        "7b69201792ae49f8c4b345176a372cdc9862e1ff98aabfea4a195d1bb17ea6ff",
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
    "row1_move5_feet/replay.py":
        "86eb3ef26167a1af17d7a44643681419923fa668a1657de378ca8d63211db30c",
    "../../../numerics/codex/census/seed_1.json":
        "00436307b52786e66c94f74afca83efc46df1912e056bcc2b874c5ff68223d82",
}
PURE_FACE = [[4, 0], [10, 0], [7, 1]]
FIRST = ["mixed RIII", [[43, 3], [62, 2], [0, 1]]]
COMPONENTS = ["I0", "I1", "m", "gamma_u"]
COEFFICIENTS = [3, 0]


def read_inputs():
    inputs = {}
    for rel, expected in INPUTS.items():
        contents = (BASE / rel).read_bytes()
        assert sha256(contents).hexdigest() == expected, rel
        if rel.endswith(".json"):
            inputs[rel] = json.loads(contents)
    return inputs


def stable_json(value):
    return json.loads(json.dumps(value))


def interval_segments(report, convention, pack):
    return {
        name: [(pack(segment["directed_joint_edge"][0]),
                *(Fraction(*r) for r in segment["closed_joint_interval"]))
               for segment in row[convention]]
        for name, row in report.items()
    }


def map_interval(segments, mapping, interpolate):
    """Map an entire closed interval, clipping and joining affine pieces."""
    result = []
    for dart, low, high in segments:
        for piece in sorted(mapping[dart], key=lambda part: part.source):
            left = max(low, piece.source[0])
            right = min(high, piece.source[1])
            if left >= right:
                continue
            a, b = (interpolate(t, piece.source, piece.target) for t in (left, right))
            if result and result[-1][0] == piece.dart and result[-1][2] == a:
                result[-1] = (piece.dart, result[-1][1], b)
            else:
                result.append((piece.dart, a, b))
    assert result
    return result


def check_interval_map(before, after, maps, engine):
    interpolate = engine["marked"]["interpolate"]
    for convention, pieces in maps.items():
        old = interval_segments(before, convention, engine["pack"])
        new = interval_segments(after, convention, engine["pack"])
        for name, segments in old.items():
            assert map_interval(segments, pieces, interpolate) == new[name], (convention, name)


def pure_reference(engine, inputs, movie):
    pure = runpy.run_path(str(BASE / "row1_move5_feet/replay.py"))
    feet = inputs["row1_move5_feet/receipt.json"]
    assert stable_json(pure["main"]()) == feet
    stage_one = inputs["row1_movie/stage_1.json"]
    stage_two = inputs["row1_movie/stage_2.json"]
    assert stage_one["input"] == stage_two["input"]
    levels = [pure["Diagram"](stage_one["start"])]
    maps = []
    for move in stage_one["search"]["moves"]:
        old, new = levels[-1], pure["Diagram"](move["diagram"])
        method = pure["third_map"] if move["move"][0] == "RIII" else pure["deletion_map"]
        mapping, _ = method(old, new, move)
        maps.append(mapping)
        levels.append(new)
    assert len(maps) == 17
    stored = pure["Diagram"](stage_one["input"]["stored_intermediate"])
    endpoint = pure["signed_endpoint_map"](levels[-1], stored, movie["signed_endpoint_map"])
    maps.append(endpoint)
    levels.append(stored)

    interval = list(map(engine["fraction"], engine["ATTACHMENT_INTERVAL"]))
    recorded = feet["inverse_levels_17_through_5"]
    references = [recorded[str(i)] for i in range(5, 18)]
    references.append(feet["lower_band_stored_feet_in_band_top_order"])
    paths = []
    for index, rows in enumerate(references, 5):
        chart = levels[index]
        reverse = pure["invert"](maps[index - 1]) if index > 5 else None
        step = []
        for j, row in enumerate(rows):
            dart, mate = tuple(row["dart"]), tuple(row["mate"])
            assert chart.mate[dart] == mate
            assert chart.sign(dart) == row["printed_arrow_sign_toward_dart"] == -1
            assert "1/2" == row["normalized_subedge_position"]
            step.append({"edge": [row["dart"], row["mate"]], "closed_interval": interval})
            if reverse is not None:
                old = references[index - 6][j]
                for source, target in ((tuple(old["dart"]), dart), (tuple(old["mate"]), mate)):
                    assert maps[index - 1][source] == target
                    assert reverse[target] == source
        paths.append({"reference_level": index if index <= 17 else "stored-band-top",
                      "ordered_attachments": step})
    return {"replayed_all_17_saved_signed_moves": True,
            "signed_endpoint_dart_map_size": len(endpoint),
            "interval_parameter_map_on_each_matched_directed_edge": "t -> t",
            "directed_intervals_from_pure_level_5_to_stored_band_top": paths}


def foot_profiles_from_receipt(engine, report):
    pack = engine["pack"]
    return {
        row["mark"]: {
            convention: {
                pack(dart): [tuple(Fraction(*f) for f in pair) for pair in knots]
                for (dart, _), knots in zip(
                    row[f"{convention}_joint_subedges_printed_order"],
                    row["pure_coordinate_knots_by_ordered_subedge"], strict=True)
            }
            for convention in ("raw", "normalized")
        }
        for row in report
    }


def replay_operation(engine, chart, neighborhood, move):
    if move[0] != "inverse mixed RII":
        return engine["replay_operation"](chart, neighborhood, move)

    raw, pack = engine["raw"], engine["pack"]
    twins, arrows = chart
    support = move[1]
    face = tuple(map(pack, support["face"]))
    allowed = neighborhood[1] + neighborhood[2]
    cycle = engine["rotate_cycle"]
    assert cycle(face) in {cycle(f) for f in allowed}
    over, under = map(pack, support["ports"])
    assert over in face and under in face and over != under and twins[over] != under
    assert {abs(arrows[over]), abs(arrows[under])} in ({1, 3}, {2, 3})
    added = {4 * label for label in support["new_labels"]}
    assert len(added) == 2 and added.isdisjoint(twins)
    after, carried = engine["marked"]["replay_move"](raw, chart, move)
    assert sum(raw["crossing_sign"](carried, d) for d in added) == 0
    retained = {d for d in twins if d % 4 == 0}
    assert all(raw["crossing_sign"](arrows, d) == raw["crossing_sign"](carried, d)
               for d in retained)
    for port, height in ((over, 1), (under, 0)):
        path, end = raw["side"](after, port, retained)
        assert end == twins[port] and len(path) == 3
        assert all(d % 2 == height for d in path[1:])
    return after, carried


def normalized_triangle_maps(engine, strands, old_slots, new_slots):
    pack, show = engine["pack"], engine["show"]
    records = []
    for strand in strands:
        normalized = {"signed_component": strand["signed_component"]}
        for key, slots in (("before_raw", old_slots), ("exterior_mates_before_raw", old_slots),
                           ("after_raw", new_slots), ("exterior_mates_after_raw", new_slots)):
            normalized[key.removesuffix("_raw") + "_normalized"] = [
                show(slots[pack(dart)]) for dart in strand[key]
            ]
        records.append(normalized)
    return records


def start_arm(engine, inputs, arm, stage):
    raw, old = engine["raw"], engine["previous"]
    word_path = f"row1_move9_corner_search/arm_{arm}.json"
    word = inputs[word_path]
    material = inputs[f"row1_move9_corner_marks/arm_{arm}.json"]
    check = inputs["row1_move9_corner_check/receipt.json"][f"arm_{arm}"]
    assert check["exact_production_chart_agreement"]
    assert word["success"] and material["pure_move_9_completed"]
    assert material["producer_word_sha256"] == INPUTS[word_path]
    assert material["retained_movie_context"] == word["retained_movie_context"]
    reported = word["certificate"]["levels"][-1]
    chart = raw["initial"](reported["endpoint_raw"])
    slots, normal = old["normalize"](raw, chart)
    charts = {"raw": chart, "normalized": normal}
    engine["mark_engine"]["compare_chart"](raw, chart, reported)
    last = check["levels"][-1]
    assert normal == raw["initial"](last["normalized_chart"])
    canonical = reported["pure_projection"]["stage_to_normalized_chart"]
    assert canonical == last["stage_to_normalized_chart"]

    inherited = material["levels"][-1]
    assert {m["mark"]: m for m in inherited["marks"]} == {m["mark"]: m for m in last["marks"]}
    points = {c: old["coordinates"](inherited, c) for c in charts}
    check_projection, projection = engine["marked"]["projection_data"](
        raw, old, charts, slots, canonical, stage["search"]["moves"][8]["diagram"], 9)
    assert check_projection == inherited["pure_projection"]
    support, _ = engine["supports"](charts, slots, projection, points, PURE_FACE)
    engine["compare_support"](support, reported["next_pure_support"])
    pack = engine["pack"]
    expected = ([39, 1], [25, 1]) if arm == "a" else ([25, 3], [35, 0])
    for positions in points.values():
        assert positions["Rplus"] == (pack([13, 0]), pack([4, 1]), Fraction(2, 3))
        assert positions["disk-1"] == (*map(pack, expected), Fraction(2, 3))
    return material, canonical, charts, slots, points, support


def replay(engine, inputs, path=None):
    raw = engine["raw"]
    marked, prior, marks = (engine[k] for k in ("marked", "previous", "mark_engine"))
    first_face = engine["packed_face"](FIRST[1])
    stage1, stage2 = (inputs[f"row1_movie/stage_{i}.json"] for i in (1, 2))
    pure_steps = stage1["search"]["moves"]
    feet = inputs["row1_move5_feet/receipt.json"]
    a, _, a_charts, _, a_points, a_support = start_arm(engine, inputs, "a", stage1)
    b, canonical, charts, slots, points, b_support = start_arm(engine, inputs, "b", stage1)
    movie = b["retained_movie_context"]
    assert a["retained_movie_context"] == movie
    inherited = b["levels"][-1]
    first_pure_step = pure_steps[9]
    assert first_pure_step["move"] == ["RIII", PURE_FACE]
    assert pure_steps[10]["move"] == ["RI", 7, [7]]
    assert {c: [n for n, p in points[c].items() if a_points[c][n] != p]
            for c in charts} == {"raw": ["disk-1"], "normalized": ["disk-1"]}
    assert a["levels"][-1]["lower_attaching_intervals"] == inherited["lower_attaching_intervals"]
    assert all(a_charts[c] != charts[c] for c in charts)
    assert a_support["side_lengths"] == [4, 1, 6]
    assert b_support["side_lengths"] == [3, 1, 5]

    producer_levels, digest = None, None
    moves, complete = [FIRST], False
    if path is not None:
        contents = path.read_bytes()
        word = json.loads(contents)
        digest = sha256(contents).hexdigest()
        certificate = word["certificate"]
        moves, complete = certificate["moves"], word["success"]
        producer_levels = certificate["levels"]
        assert len(producer_levels) == len(moves) + 1
    assert 1 <= len(moves) <= 16
    assert sum(kind == "inverse mixed RII" for kind, _ in moves) <= 3
    assert all(kind != "pure RIII" for kind, _ in moves[:-1])
    assert complete == (moves[-1][0] == "pure RIII")
    assert moves[0][0] == FIRST[0]
    assert engine["rotate_cycle"](engine["packed_face"](moves[0][1])) == engine["rotate_cycle"](first_face)

    lower = engine["lower_reference"](movie, stage2, inputs["row1_belts/receipt.json"])
    reference = pure_reference(engine, inputs, movie)
    profiles = foot_profiles_from_receipt(engine, inherited["lower_foot_paths"])
    metadata = {row["mark"]: {key: row[key] for key in
                             ("kind", "signed_component", "intersection_sign") if key in row}
                for row in inherited["marks"]}
    levels, undo = [], []
    for index, move in enumerate([None] + moves):
        maps, local_maps = None, None
        if move is not None:
            before, old_slots, old_points = charts, slots, points
            next_chart = replay_operation(engine, before["raw"], neighborhood, move)
            assert index != 2 or next_chart != initial_chart
            slots, normal = prior["normalize"](raw, next_chart)
            charts = {"raw": next_chart, "normalized": normal}
            maps, local_maps = marked["step_maps"](
                raw, marks, prior, (before, charts), (old_slots, slots), points, move)
            inverse = {c: marked["inverse_map"](before[c], charts[c], maps[c]) for c in charts}
            undo.append((before, charts, old_points, profiles, inverse))
            points = {c: marked["map_points"](before[c], charts[c], maps[c], points[c]) for c in charts}
        else:
            initial_chart = charts["raw"]
            identity = (Fraction(0), Fraction(1))
            maps = {c: {d: [marked["Piece"](identity, d, identity)] for d in chart[0]}
                    for c, chart in charts.items()}

        chart = charts["raw"]
        raw["check_arrows"](*chart)
        assert len(list(raw["walk_faces"](chart[0]))) == len(chart[0]) // 4 + 2
        invariants = engine["local"]["invariants"](chart[1])
        assert invariants == inherited["signed_invariants"]
        pure_level = 10 if move and move[0] == "pure RIII" else 9
        projection_check, projection = marked["projection_data"](
            raw, prior, charts, slots, canonical, pure_steps[pure_level - 1]["diagram"], pure_level)
        old_level = levels[-1] if levels else inherited
        level = prior["checked_report"](marks, raw, chart, points, metadata,
                                        move, inherited, old_level["marks"])
        level.update(attaching_coefficients=COEFFICIENTS, signed_invariants=invariants,
                     pure_projection=projection_check)
        for invariant in ("disk_unsigned_intersections", "disk_algebraic_intersections"):
            assert level[invariant] == inherited[invariant]
        level["lower_foot_paths"], profiles = marked["foot_paths"](
            raw, charts, projection, points, feet["inverse_levels_17_through_5"][str(pure_level)],
            inherited["lower_foot_paths"], profiles, maps)
        intervals = engine["attachment_intervals"](charts, profiles, level["lower_foot_paths"])
        level["lower_attaching_intervals"] = intervals
        if move is None:
            assert level["marks"] == inherited["marks"]
            assert level["lower_foot_paths"] == inherited["lower_foot_paths"]
            assert intervals == inherited["lower_attaching_intervals"]
        else:
            check_interval_map(old_level["lower_attaching_intervals"], intervals, maps, engine)
            if move[0] in ("mixed RIII", "pure RIII"):
                local_maps["normalized"] = normalized_triangle_maps(
                    engine, local_maps["raw"], old_slots, slots)
            level["local_strand_maps"] = local_maps

        if pure_level == 9:
            support, neighborhood = engine["supports"](charts, slots, projection, points, PURE_FACE)
            level["move_10_support"] = support
        else:
            next_saved = pure_steps[10]
            corners, = next_saved["supporting_faces"]
            support, _ = engine["supports"](charts, slots, projection, points, corners)
            support.update(saved_pure_move=next_saved["move"], executed=False)
            level["next_pure_support"] = support

        if producer_levels is not None:
            record = producer_levels[index]
            marks["compare_chart"](raw, chart, record)
            production_support = record if pure_level == 9 else record["next_pure_support"]
            engine["compare_support"](support, production_support)
            for field in ("marks", "lower_foot_paths", "lower_attaching_intervals",
                          "ordered_open_intervals"):
                assert record[field] == level[field], (index, field)
            if pure_level == 10:
                assert production_support["saved_pure_move"] == support["saved_pure_move"]
                for field in ("boundary_marks", "interior_marks"):
                    assert production_support[field] == support["raw"][field], field
        levels.append(level)

    first = levels[1]
    assert first["move_10_support"]["side_lengths"] == [2, 1, 4]
    assert not first["changed_mark_rows"]
    assert first["lower_attaching_intervals"] == levels[0]["lower_attaching_intervals"]
    assert first["lower_foot_paths"] == levels[0]["lower_foot_paths"]
    assert first["move_10_support"]["raw"]["boundary_marks"] == ["Rplus"]
    assert first["move_10_support"]["raw"]["interior_marks"] == []
    assert [r["crossing"] for side in first["move_10_support"]["raw"]["crossing_visits_on_open_sides"]
            for r in side] == [3, 59, 60, 20]

    for i, (before, after, old_points, old_profiles, inverse) in reversed(list(enumerate(undo, 1))):
        points = {c: marked["map_points"](after[c], before[c], inverse[c], points[c]) for c in after}
        assert points == old_points
        for name, conventions in profiles.items():
            for c, profile in conventions.items():
                recovered = marked["transport_profile"](profile, inverse[c])
                marked["compare_profiles"](old_profiles[name][c], recovered)
        profiles = old_profiles
        check_interval_map(levels[i]["lower_attaching_intervals"],
                           levels[i - 1]["lower_attaching_intervals"], inverse, engine)

    result = {
        "packet": "SSR-E03av",
        "date": "2026-11-30 America/New_York",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "dispatch": "gpt-6.2-sol/ultra",
        "serving_telemetry": "unavailable",
        "request_baseline": "ec51610caf74540ef00bbfb8b6f0c9eaf3a97e76",
        "input_sha256": INPUTS,
        "production_word_sha256": digest,
        "exact_production_chart_and_material_agreement": producer_levels is not None,
        "components": COMPONENTS,
        "disk_boundary": b["disk_boundary"],
        "static_move_9_arm_a": {
            "move_10_support": a_support,
            "marks": a["levels"][-1]["marks"],
            "attaching_intervals": a["levels"][-1]["lower_attaching_intervals"],
        },
        "retained_movie_context": movie,
        "pure_reference_replay": reference,
        "lower_geometry_reference": lower,
        "moves_applied": len(moves),
        "pure_move_10_completed": complete,
        "exact_round_trip_of_all_21_rows_and_both_closed_attaching_intervals": True,
        "round_trip_conventions": ["raw", "normalized"],
        "levels": levels,
    }
    return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("word", nargs="?", type=Path,
                        help="selected production word, or omit for the prescribed first III alone")
    options = parser.parse_args()
    sources = read_inputs()
    corner = runpy.run_path(str(BASE / "row1_move9_corner_marks/replay.py"))
    print(json.dumps(replay(corner, sources, options.word), indent=1))
