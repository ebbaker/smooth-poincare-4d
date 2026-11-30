"""Transport the marked disk boundary and two full closed foot intervals through move 11."""

import argparse
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
PRIOR_PATH = "row1_move10_marks/replay.py"
NEW_INPUTS = {
    "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE11_20261130.md":
        "7ad96d5a83a5bd8f961cc2e546d0240e8d0c1acccc4137ef5ce1263d8faf9276",
    PRIOR_PATH: "b8630dd96a6b057158bcb65e3edb3fc0709c1353961b89e5d4d5bfa05a1e0a1f",
    "row1_move10_marks/receipt.json":
        "3c241ef233413515245f1f996c6124f59d58a51715cd8d9141b7b44aeb27d080",
    "row1_move10_faces/word.json":
        "68856b0654f57784ac620d5267ec325909c0cc9e3f4f6fa4d704817d8e9c9448",
    "row1_move10_check/receipt.json":
        "e6792750972a4d0d19dd37b5cf35d7c33d103f6c18f35c9d4fcabca0e2de1ef0",
}
FIRST = ["mixed RIII", [[0, 1], [20, 0], [60, 2]]]
SECOND = ["pure RI", [[0, 1]]]
COMPONENTS = ["I0", "I1", "m", "gamma_u"]
COEFFICIENTS = [3, 0]
FULL = (Fraction(0), Fraction(1))
THIRDS = tuple(Fraction(i, 3) for i in range(4))
PRODUCER_SHA256 = "c60a8c6369b3e774ff36b102f123854392d2f708e69b96b1b2698762ee6d3042"


def verified_inputs():
    inputs = {}
    for path, digest in NEW_INPUTS.items():
        contents = (BASE / path).read_bytes()
        assert sha256(contents).hexdigest() == digest, path
        if path.endswith(".json"):
            inputs[path] = json.loads(contents)
    prior = runpy.run_path(str(BASE / PRIOR_PATH))
    return prior, {**prior["read_inputs"](), **inputs}


def json_values(value):
    return json.loads(json.dumps(value))


def signed_projection(engine, charts, slots, raw_labels, stage, level):
    raw = engine["raw"]
    pure_twins, pure_arrows = raw["initial"](stage)
    raw_lookup = {
        4 * pure + i: 4 * full + (i + offset) % 4
        for pure, full, offset in raw_labels for i in range(4)
    }
    assert set(raw_lookup) == set(pure_twins)
    lookup = {
        "raw": raw_lookup,
        "normalized": {d: slots[e] for d, e in raw_lookup.items()},
    }
    projections = {}
    for convention, (twins, arrows) in charts.items():
        mapping = lookup[convention]
        kept = {d & ~3 for d in mapping.values()}
        for dart, pure_mate in pure_twins.items():
            _, end = raw["side"](twins, mapping[dart], kept)
            assert end == mapping[pure_mate]
            assert arrows[mapping[dart]] == pure_arrows[dart]
        projections[f"stage_to_{convention}_chart"] = [
            [d // 4, mapping[d] // 4, mapping[d] % 4] for d in sorted(mapping) if d % 4 == 0
        ]
        for dart, target in mapping.items():
            base_target = mapping[dart & ~3]
            assert target == raw["rotate"](base_target, dart % 4)
    return {
        "pure_level": level,
        "checked_darts_per_convention": len(pure_twins),
        "matched_both_arrows": True,
        **projections,
    }, lookup


def delete_curl(engine, chart):
    raw, pack = engine["raw"], engine["pack"]
    twins, arrows = chart
    face = tuple(map(pack, SECOND[1]))
    if face not in set(raw["walk_faces"](twins)):
        return None
    root, = face
    removed = {d for d in twins if d & ~3 == root & ~3}
    assert removed == set(range(4))
    assert raw["crossing_sign"](arrows, 0) == -1
    assert {arrows[d] for d in removed} == {-2, 2}
    assert twins[root] == 2 and twins[2] == root

    start, = (d for d in twins if d not in removed and twins[d] in removed and arrows[d] == -2)
    kept = {d & ~3 for d in twins if d not in removed}
    path, finish = raw["side"](twins, start, kept)
    assert len(path) == 3 and all(arrows[d] == -2 for d in path)
    joined = {d: mate for d, mate in twins.items() if d not in removed}
    raw["connect"](joined, start, finish)
    new_chart = joined, {d: arrow for d, arrow in arrows.items() if d not in removed}

    # The inverse chart replaces the joined edge by the same two stems and curl.
    restored = joined.copy()
    for dart in path:
        raw["connect"](restored, dart, twins[dart])
    assert restored == twins
    return new_chart, path


def curl_map(engine, before, after, path):
    Piece = engine["marked"]["Piece"]
    old_twins, _ = before
    start = path[0]
    finish = after[0][start]
    mapping = {}
    for i, dart in enumerate(path):
        interval = THIRDS[i:i + 2]
        complement = 1 - interval[1], 1 - interval[0]
        mapping[dart] = [Piece(FULL, start, interval)]
        mapping[old_twins[dart]] = [Piece(FULL, finish, complement)]
    assert len(mapping) == 6
    mapping.update({d: [Piece(FULL, d, FULL)] for d in old_twins if d not in mapping})
    return mapping


def normalized_map(engine, raw_map, old_slots, new_slots):
    Piece = engine["marked"]["Piece"]
    return {
        old_slots[d]: [Piece(p.source, new_slots[p.dart], p.target) for p in pieces]
        for d, pieces in raw_map.items()
    }


def local_faces(engine, charts, slots, projection, points, intervals, pure_corners):
    support, neighborhoods = engine["supports"](charts, slots, projection, points, pure_corners)
    raw, pack, show = (engine[k] for k in ("raw", "pack", "show"))
    for convention, (twins, arrows) in charts.items():
        row = support[convention]
        face_records = []
        pure_bases = {d & ~3 for d in projection[convention].values()}
        for region, key in (("interior", "interior_faces"), ("exterior", "side_adjacent_exterior_faces")):
            for shown_face in row[key]:
                face = tuple(map(pack, shown_face))
                corners = {d & ~3 for d in face}
                triangle = raw["normalize_triangle"](face)
                local_move = None
                if triangle is not None:
                    local_move = "pure RIII" if corners <= pure_bases else "mixed RIII"
                elif len(face) == 2 and len(corners) == 2 and (face[0] ^ face[1]) & 1:
                    signs = {raw["crossing_sign"](arrows, base) for base in corners}
                    if len(signs) == 2:
                        local_move = "pure RII deletion" if corners <= pure_bases else "mixed RII deletion"
                elif len(face) == 1:
                    local_move = "pure RI" if corners <= pure_bases else "mixed RI"
                incident = set(face) | {twins[d] for d in face}
                face_records.append({
                    "region": region,
                    "face": shown_face,
                    "literal_deletion_or_III": local_move,
                    "legal_move_darts": list(map(show, triangle or face)) if local_move else None,
                    "named_points_on_face_edges": sorted(n for n, (d, _, _) in points[convention].items()
                                                         if d in incident),
                    "attaching_intervals_on_face_edges": sorted(
                        n for n, interval in intervals.items()
                        if any(pack(p["directed_joint_edge"][0]) in incident for p in interval[convention])),
                })
        row["static_face_inspection"] = face_records
        row["exterior_collar_marks"] = sorted({
            name for face in face_records if face["region"] == "exterior"
            for name in face["named_points_on_face_edges"]
        })
    return support, neighborhoods


def check_bands(engine, prior, inputs, movie):
    raw, pack = engine["raw"], engine["pack"]
    stage1, stage2 = (inputs[f"row1_movie/stage_{i}.json"] for i in (1, 2))
    seed = inputs["../../../numerics/codex/census/seed_1.json"]["seed"]["certificate"]
    assert [band["spec"] for band in movie["band_data"]] == [seed[1], seed[3]]
    assert [band["half_twists"] for band in movie["band_data"]] == [1, 1]
    assert stage1["input"]["bands"] == stage2["input"]["bands"] == movie["band_data"]
    assert stage1["search"]["endpoint_maps"] == [movie["signed_endpoint_map"]]
    carried = stage1["search"]["carried_second_band"]
    assert carried["band_on_position_relabelled_endpoint"] == "2201_0_1"
    assert [row["move"] for row in stage1["search"]["moves"]] == movie["interstage_moves"]
    saved_choice = movie["inverse_III_13_foot_2"]
    assert saved_choice["level_12"]["dart"] == [4, 1]
    assert saved_choice["level_13"]["dart"] == [16, 2]
    pure_reference = prior["pure_reference"](engine, inputs, movie)

    steps = stage2["search"]["moves"]
    assert len(steps) == 9
    isolated = [step["isolated_components"] for step in steps]
    closure_changes = [[i+1, caps] for i, caps in enumerate(isolated)
                       if caps != (isolated[i-1] if i else [])]
    assert closure_changes == movie["terminal_stage_2_cap_closures"]
    closure = [f"U{x}" for x in isolated[-1]]
    assert closure == movie["cap_closure_order"] == ["U1", "U2", "U0"]
    assert stage2["search"]["endpoint"] == steps[-1]["diagram"]
    assert steps[-1]["diagram"]["isolated_unknots"] == 3
    assert not steps[-1]["diagram"]["pd"]
    belts = inputs["row1_belts/receipt.json"]
    upper = belts["upper_saddle"]
    twins, _ = raw["initial"](stage1["start"])
    assert all(twins[pack(d)] == pack(e) for d, e in upper["disk_section_darts_and_far_ends"])
    assert upper["local_circle_framing"] == 0
    assert upper["oriented_disk_intersections_by_induced_output_component"] == [-1, 1]
    return {
        "pure_reference": pure_reference,
        "lower_saddle_reference": engine["lower_reference"](movie, stage2, belts),
        "upper_saddle_reference": {k: upper[k] for k in (
            "twist_crossing_label", "disk_section_darts_and_far_ends", "local_circle_framing",
            "oriented_disk_intersections_by_induced_output_component")},
        "stage_2_cap_closures": closure_changes,
        "cap_closure_order": closure,
        "actual_strip_disk_and_lower_saddle_common_placement": "open",
    }


def curl_report(engine, charts, targets, slots, target_slots, path, points, intervals):
    mark, pack, show = (engine[k] for k in ("marked", "pack", "show"))
    record = {}
    for convention in charts:
        before, after = charts[convention], targets[convention]
        darts = path if convention == "raw" else [slots[d] for d in path]
        directed = [mark["edge"](before, d) for d in darts]
        start = path[0] if convention == "raw" else target_slots[path[0]]
        report = {
            "direction_signed_component": before[1][darts[0]],
            "before_three_edges_in_printed_direction": directed,
            "before_three_edges_in_reverse_direction": [edge[::-1] for edge in reversed(directed)],
            "joined_edge": mark["edge"](after, start),
            "reverse_joined_edge": mark["edge"](after, after[0][start]),
            "forward_target_intervals_in_list_order": [
                [mark["ratio"](t) for t in THIRDS[i:i+2]] for i in range(3)],
            "named_points_on_each_of_the_three_forward_edges": [
                [n for n, (d, e, _) in points[convention].items() if dart in (d, e)]
                for dart in darts
            ],
            "attaching_intervals_on_each_of_the_three_forward_edges": [
                [n for n, interval in intervals.items() if any(
                    dart in map(pack, part["directed_joint_edge"]) for part in interval[convention])]
                for dart in darts
            ],
        }
        assert report["direction_signed_component"] == -2
        assert report["named_points_on_each_of_the_three_forward_edges"] == [[], [], []]
        assert report["attaching_intervals_on_each_of_the_three_forward_edges"] == [[], [], []]
        record[convention] = report
    return record


def replay(prior, inputs, producer_path=None):
    engine = runpy.run_path(str(BASE / "row1_move9_corner_marks/replay.py"))
    raw, mark, old, inventory, local = (engine[k] for k in (
        "raw", "marked", "previous", "mark_engine", "local"))
    pack, show = engine["pack"], engine["show"]
    producer_in = inputs["row1_move10_faces/word.json"]
    material = inputs["row1_move10_marks/receipt.json"]
    inherited = material["levels"][-1]
    chart_in = producer_in["certificate"]["levels"][-1]
    independent_in = inputs["row1_move10_check/receipt.json"]["levels"][-1]
    assert material["exact_production_chart_and_material_agreement"] and material["pure_move_10_completed"]
    first_chart = raw["initial"](chart_in["endpoint_raw"])
    inventory["compare_chart"](raw, first_chart, chart_in)
    slots, normal = old["normalize"](raw, first_chart)
    charts = {"raw": first_chart, "normalized": normal}
    assert normal == raw["initial"](independent_in["normalized_chart"])
    assert inherited["marks"] == chart_in["marks"] == independent_in["marks"]
    pure_labels = chart_in["pure_projection"]["stage_to_raw_chart"]
    assert pure_labels == independent_in["stage_to_raw_chart"]

    stage1 = inputs["row1_movie/stage_1.json"]
    steps = stage1["search"]["moves"]
    assert steps[10]["move"] == ["RI", 7, [7]]
    assert steps[10]["supporting_faces"] == [[[7, 1]]]
    next_corners, = steps[11]["supporting_faces"]
    assert steps[11]["move"] == ["RIII", next_corners]
    a, _, a_charts, _, a_points, a_support = prior["start_arm"](engine, inputs, "a", stage1)
    movie = material["retained_movie_context"]
    assert a["retained_movie_context"] == movie == producer_in["retained_movie_context"]
    assert all(a_charts[c] != charts[c] for c in charts)
    restart_a = {
        "endpoint_raw": local["emit"](*a_charts["raw"]),
        "endpoint_normalized": local["emit"](*a_charts["normalized"]),
        "points": a["levels"][-1]["marks"],
        "closed_attaching_intervals": a["levels"][-1]["lower_attaching_intervals"],
        "support_for_pure_move_10": a_support,
        "pure_level": 9,
        "executed_operations_here": 0,
    }
    references = check_bands(engine, prior, inputs, movie)
    assert references["pure_reference"] == material["pure_reference_replay"]
    assert references["lower_saddle_reference"] == material["lower_geometry_reference"]

    points = {c: old["coordinates"](inherited, c) for c in charts}
    for convention in charts:
        assert a_points[convention]["disk-1"] == (pack([39, 1]), pack([25, 1]), Fraction(2, 3))
        assert points[convention]["disk-1"] == (pack([25, 3]), pack([35, 0]), Fraction(2, 3))
        assert points[convention]["Rplus"] == (pack([4, 3]), pack([13, 2]), Fraction(2, 3))
    profiles = prior["foot_profiles_from_receipt"](engine, inherited["lower_foot_paths"])
    metadata = {row["mark"]: {k: row[k] for k in ("kind", "signed_component", "intersection_sign")
                              if k in row} for row in inherited["marks"]}
    recorded_feet = inputs["row1_move5_feet/receipt.json"]["inverse_levels_17_through_5"]

    def record(move, pure_level, maps, local_maps=None):
        chart = charts["raw"]
        raw["check_arrows"](*chart)
        assert len(tuple(raw["walk_faces"](chart[0]))) == len(chart[0]) // 4 + 2
        projection, lookup = signed_projection(
            engine, charts, slots, pure_labels, steps[pure_level - 1]["diagram"], pure_level)
        count = 60 if pure_level == 10 else 56
        assert projection["checked_darts_per_convention"] == count
        level = old["checked_report"](inventory, raw, chart, points, metadata, move,
                                      inherited, inherited["marks"])
        assert level["marks"] == inherited["marks"]
        for key in ("disk_unsigned_intersections", "disk_algebraic_intersections"):
            assert level[key] == inherited[key]
        feet, next_profiles = mark["foot_paths"](
            raw, charts, lookup, points, recorded_feet[str(pure_level)],
            inherited["lower_foot_paths"], profiles, maps)
        intervals = engine["attachment_intervals"](charts, next_profiles, feet)
        assert feet == inherited["lower_foot_paths"]
        assert intervals == inherited["lower_attaching_intervals"]
        prior["check_interval_map"](intervals, intervals, maps, engine)
        corners = [[7, 1]] if pure_level == 10 else next_corners
        support, neighborhoods = local_faces(engine, charts, slots, lookup, points, intervals, corners)
        step_index = pure_level
        support.update(saved_pure_move=steps[step_index]["move"], executed=False)
        level.update(
            attaching_coefficients=COEFFICIENTS,
            signed_invariants=local["invariants"](chart[1]),
            pure_projection=projection,
            lower_foot_paths=feet,
            lower_attaching_intervals=intervals,
            next_pure_support=support,
            local_strand_maps=local_maps,
            endpoint_raw=local["emit"](*chart),
            endpoint_normalized=local["emit"](*charts["normalized"]),
        )
        return json_values(level), next_profiles, neighborhoods

    Piece = mark["Piece"]
    identity = {c: {d: [Piece(FULL, d, FULL)] for d in chart[0]} for c, chart in charts.items()}
    initial, profiles, (_, inner, _, _) = record(None, 10, identity)
    assert initial["next_pure_support"]["side_lengths"] == [3]
    assert not initial["next_pure_support"]["raw"]["boundary_marks"]
    assert not initial["next_pure_support"]["raw"]["interior_marks"]
    triangle = tuple(map(pack, FIRST[1]))
    triangle = raw["normalize_triangle"](triangle)
    assert triangle in {raw["normalize_triangle"](face) for face in inner}
    old_points = points
    levels, undos = [initial], []

    def advance(move, pure_level, target_chart, raw_map, local_maps):
        nonlocal charts, slots, points, profiles
        before, old_slots = charts, slots
        slots, normalized = old["normalize"](raw, target_chart)
        charts = {"raw": target_chart, "normalized": normalized}
        maps = {"raw": raw_map, "normalized": normalized_map(engine, raw_map, old_slots, slots)}
        inverse = {c: mark["inverse_map"](before[c], charts[c], maps[c]) for c in charts}
        undos.append((before, charts, points, profiles, inverse))
        points = {c: mark["map_points"](before[c], charts[c], maps[c], points[c]) for c in charts}
        local_report = local_maps(before, charts, old_slots, slots)
        level, profiles, _ = record(move, pure_level, maps, local_report)
        levels.append(level)

    next_chart = raw["type_three"](*first_chart, triangle)
    assert all(raw["crossing_sign"](first_chart[1], d) == raw["crossing_sign"](next_chart[1], d)
               for d in first_chart[0] if d % 4 == 0)
    germs, strands = inventory["triangle_map"](raw, triangle, first_chart, next_chart)
    tri_map = {d: [Piece(FULL, germs.get(d, d), FULL)] for d in first_chart[0]}
    inverse_face = tuple(map(pack, [[0, 3], [20, 2], [60, 0]]))
    assert raw["normalize_triangle"](inverse_face) in {
        raw["normalize_triangle"](f) for f in raw["walk_faces"](next_chart[0])}
    assert raw["type_three"](*next_chart, inverse_face) == first_chart

    def report_iii(before, after, old_slots, new_slots):
        return {"raw": strands, "normalized": prior["normalized_triangle_maps"](
            engine, strands, old_slots, new_slots),
            "inverse_face_raw": list(map(show, inverse_face)),
            "inverse_face_normalized": [show(new_slots[d]) for d in inverse_face]}

    advance(FIRST, 10, next_chart, tri_map, report_iii)
    assert levels[1]["signed_invariants"] == levels[0]["signed_invariants"]
    deletion = delete_curl(engine, next_chart)
    if deletion is not None:
        assert levels[1]["next_pure_support"]["side_lengths"] == [1]
        assert not levels[1]["next_pure_support"]["raw"]["boundary_marks"]
        assert not levels[1]["next_pure_support"]["raw"]["interior_marks"]
        target_chart, path = deletion
        assert [show(d) for d in path] == [[20, 2], [0, 2], [0, 3]]
        assert [p for p in pure_labels if p[0] == 7] == [[7, 0, 0]]
        pure_labels = [p for p in pure_labels if p[0] != 7]
        before_curl = points
        initial_rim, = initial["next_pure_support"]["raw"]["directed_sides"]
        original_darts = [pack(edge[0]) for edge in initial_rim]
        for interval in initial["lower_attaching_intervals"].values():
            assert not any(set(original_darts) & set(map(pack, part["directed_joint_edge"]))
                           for part in interval["raw"])
        post_iii_darts = [germs[dart] for dart in original_darts]
        assert post_iii_darts == [next_chart[0][dart] for dart in reversed(path)]

        def report_ri(before, after, old_slots, new_slots):
            report = curl_report(engine, before, after, old_slots, new_slots, path,
                                 before_curl, levels[1]["lower_attaching_intervals"])
            report["composite_from_original_curl_rim"] = {
                "before_III_raw_edges": initial_rim,
                "after_III_raw_edges": [mark["edge"](next_chart, d) for d in post_iii_darts],
                "after_RI_joined_raw_edge": report["raw"]["reverse_joined_edge"],
                "after_RI_target_intervals_in_list_order": report["raw"]["forward_target_intervals_in_list_order"],
            }
            return report

        advance(SECOND, 11, target_chart, curl_map(engine, next_chart, target_chart, path), report_ri)
        assert levels[2]["signed_invariants"]["self_writhes"] == [2, 0, 3, 0]
        assert levels[2]["signed_invariants"]["linking_matrix"] == levels[0]["signed_invariants"]["linking_matrix"]
        next_support = levels[2]["next_pure_support"]
        assert next_support["side_lengths"] == [5, 3, 3]
        assert next_support["raw"]["boundary_marks"] == ["disk-3"]
        assert next_support["raw"]["interior_marks"] == ["disk-6"]
        assert next_support["raw"]["exterior_collar_marks"] == ["Rplus", "disk-1", "disk-3"]
        faces = next_support["raw"]["static_face_inspection"]
        assert not any(face["attaching_intervals_on_face_edges"] for face in faces)
        literal_moves = {(face["region"], face["literal_deletion_or_III"], tuple(map(pack, face["legal_move_darts"])))
                         for face in faces if face["literal_deletion_or_III"] is not None}
        assert literal_moves == {
            ("interior", "mixed RIII", tuple(map(pack, [[29, 1], [58, 2], [64, 1]]))),
            ("exterior", "mixed RIII", tuple(map(pack, [[4, 1], [20, 0], [63, 3]]))),
        }

    for index, (before, after, previous_points, previous_profiles, inverse) in reversed(list(enumerate(undos, 1))):
        points = {c: mark["map_points"](after[c], before[c], inverse[c], points[c]) for c in after}
        assert points == previous_points
        for name, conventions in profiles.items():
            for c, profile in conventions.items():
                back = mark["transport_profile"](profile, inverse[c])
                mark["compare_profiles"](previous_profiles[name][c], back)
        profiles = previous_profiles
        prior["check_interval_map"](levels[index]["lower_attaching_intervals"],
                                   levels[index-1]["lower_attaching_intervals"], inverse, engine)
    assert points == old_points
    production = compare_producer(producer_path, levels, engine) if producer_path else None
    return {
        "packet": "SSR-E03ay",
        "kind": "bounded E execution",
        "date": "2026-11-30 America/New_York",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra",
        "exact_serving_telemetry": "unavailable",
        "request_baseline": "06ad1b07554f",
        "input_sha256": {**NEW_INPUTS, **prior["INPUTS"]},
        "production_comparison": production,
        "ordered_components": COMPONENTS,
        "coefficients_of_m_gamma_u_gamma_l": [3, 0, 0],
        "disk_boundary": material["disk_boundary"],
        "static_move_9_A": restart_a,
        "retained_movie_context": movie,
        "reference_checks": references,
        "moves_applied": len(levels) - 1,
        "literal_pure_move_11_completed": deletion is not None,
        "exact_round_trip_of_all_21_rows_and_both_closed_attaching_intervals": True,
        "round_trip_conventions": ["raw", "normalized"],
        "levels": levels,
    }


def compare_producer(path, levels, engine):
    contents = path.read_bytes()
    assert sha256(contents).hexdigest() == PRODUCER_SHA256
    production = json.loads(contents)["certificate"]["levels"]
    raw = engine["raw"]
    assert len(production) == len(levels)
    counts = []
    for observed, expected in zip(levels, production, strict=True):
        for field in ("endpoint_raw", "endpoint_normalized"):
            assert raw["initial"](observed[field]) == raw["initial"](expected[field])
        for field in ("marks", "lower_attaching_intervals", "cyclic_orders", "coincidences",
                      "ordered_open_intervals", "attaching_coefficients", "lower_foot_paths"):
            assert observed[field] == expected[field], field
        assert observed["signed_invariants"] == expected["signed_data"]
        support = observed["next_pure_support"]
        support_name = "next_pure_support" if "next_pure_support" in expected else "curl_support"
        produced_support = expected[support_name]
        engine["compare_support"](support, produced_support)
        for field in ("boundary_marks", "interior_marks"):
            assert support["raw"][field] == produced_support[field]
        counts.append(observed["crossings"] * 4)
    return {"sha256": PRODUCER_SHA256,
            "full_charts_material_and_next_supports_agree": True,
            "darts_per_convention_by_level": counts}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("word", nargs="?", type=Path, help="compare with the move-11 production word")
    options = parser.parse_args()
    frozen_prior, frozen_inputs = verified_inputs()
    print(json.dumps(replay(frozen_prior, frozen_inputs, options.word), indent=1))
