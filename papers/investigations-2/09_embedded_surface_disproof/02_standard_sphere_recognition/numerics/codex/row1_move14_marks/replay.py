"""SSR-E03bh. Carry all signed row-1 material through the bounded move-14 word."""

import argparse
from fractions import Fraction
from hashlib import sha256
from itertools import permutations, product
import json
from pathlib import Path
import runpy
import sys


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
INPUTS = {
    "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE14_20261130.md":
        "2027aca9b9792485743c0b820eeb1c7afce3ec6c0fa1aa1c09084547bd870157",
    "row1_move13_faces/word.json":
        "610835017989576e01a4f93f42779dbe5def691249e1c00ec324d4cd26924bd2",
    "row1_move13_check/receipt.json":
        "a89e5348b797b0aa46593d01b7898d9c97daea4f309b7a674c0b5dcc517a6824",
    "row1_move13_marks/receipt.json":
        "5f776485b05527fe9edb602719e591333f5136a83703e5821eb12718be32d6f2",
    "row1_move13_marks/replay.py":
        "3f30b526ad4830091166d5b8ab0d079a7b0e1c3bf0f6d99d0fe827b2dd3cf833",
}
DELETION, PURE_II = "mixed RII deletion", "pure RII deletion"
MIXED_III, BIRTH = "mixed RIII", "inverse mixed RII"
FIRST = [DELETION, [[53, 2], [54, 3]]]
FIRST_NORMALIZED = [[53, 0], [54, 1]]
TARGET_RII = ["RII", 1, [1, 6]]
FULL = (Fraction(0), Fraction(1))


def read_inputs():
    frozen = {}
    for relative, expected in INPUTS.items():
        contents = (BASE / relative).read_bytes()
        assert sha256(contents).hexdigest() == expected, relative
        if relative.endswith(".json"):
            frozen[relative] = json.loads(contents)
    move13 = runpy.run_path(str(BASE / "row1_move13_marks/replay.py"))
    move12, move11, move10, prior = move13["read_inputs"]()
    return move13, move12, move11, move10, prior | frozen


def starting_data(engine, inputs):
    raw, previous = engine["raw"], engine["previous"]
    material = inputs["row1_move13_marks/receipt.json"]
    inherited = material["levels"][-1]
    production = inputs["row1_move13_faces/word.json"]["certificate"]["levels"][-1]
    independent = inputs["row1_move13_check/receipt.json"]["levels"][-1]
    chart = raw["initial"](inherited["endpoint_raw"])
    slots, normalized = previous["normalize"](raw, chart)
    assert len(chart[0]) == 284 and chart == raw["initial"](production["endpoint_raw"])
    assert all(normalized == raw["initial"](r) for r in (
        production["endpoint_normalized"], inherited["endpoint_normalized"], independent["normalized_chart"]))
    for convention in ("raw", "normalized"):
        key = f"stage_to_{convention}_chart"
        assert inherited["pure_projection"][key] == independent[key] == production["pure_projection"][key]
    assert inherited["marks"] == independent["marks"]
    assert inherited["signed_invariants"] == independent["signed_invariants"] == production["signed_data"]
    return material, inherited, {"raw": chart, "normalized": normalized}, slots


def replay_deletion(engine, charts, neighborhood, move):
    raw, pack, cycle = (engine[k] for k in ("raw", "pack", "rotate_cycle"))
    chart = charts["raw"]
    twins, arrows = chart
    face = tuple(map(pack, move[1]))
    assert cycle(face) in {cycle(f) for f in neighborhood[1] + neighborhood[2]}
    assert len(face) == 2 and face[0] // 4 != face[1] // 4
    assert (face[0] ^ face[1]) & 1
    assert all(d % 2 == twins[d] % 2 for d in face)
    assert sum(raw["crossing_sign"](arrows, d & ~3) for d in face) == 0
    colors = [{abs(arrows[d & ~3]), abs(arrows[(d & ~3) + 1])} for d in face]
    assert colors[0] == colors[1] and len(colors[0]) == 2
    if move[0] == PURE_II:
        assert {d // 4 for d in face} == {1, 25} and colors[0] == {1, 2}
        sides = neighborhood[0]
        assert list(map(len, sides)) == [1, 1]
        assert cycle(face) == cycle(tuple(side[0] for side in sides))
    else:
        assert len(colors[0] & {1, 2}) == len(colors[0] & {3, 4}) == 1
    return raw["delete_two"](*chart, face)


def insertion_inverse(engine, before, after, strands, face):
    """Find literal inverse insertion ports, newborn order and half-turn offsets."""
    raw, pack, show = (engine[k] for k in ("raw", "pack", "show"))
    bases = tuple(pack(d) & ~3 for d in face)
    by_height = {}
    for strand in strands:
        (old_start, old_mate), *_ = strand["before_subedges"]
        assert pack(old_start) == pack(strand["after_edge"][0])
        by_height[pack(old_mate) & 1] = tuple(map(pack, strand["after_edge"]))
    for over, under, order, offsets in product(
        by_height[1], by_height[0], permutations(bases), product((0, 2), repeat=2)
    ):
        twins, arrows = raw["insert_two"](*after, over, under, *order)
        rotations = dict(zip(order, offsets, strict=True))
        relabel = {d: raw["rotate"](d, rotations.get(d & ~3, 0)) for d in twins}
        restored = ({relabel[d]: relabel[e] for d, e in twins.items()},
                    {relabel[d]: a for d, a in arrows.items()})
        if restored == before:
            return {
                "over_port": show(over), "under_port": show(under),
                "insertion_label_order": [b // 4 for b in order],
                "newborn_slot_rotations_in_insertion_order": offsets,
                "restored_signed_darts": len(before[0]),
            }
    raise AssertionError("no literal inverse insertion recovers the deletion")


def inverse_geometry(engine, before, after, move, old_slots, report):
    raw, pack, show = (engine[k] for k in ("raw", "pack", "show"))
    kind, support = move
    checked = {}
    for convention in ("raw", "normalized"):
        start, finish = before[convention], after[convention]
        if kind in (DELETION, PURE_II):
            face = support if convention == "raw" else [show(old_slots[pack(d)]) for d in support]
            checked[convention] = insertion_inverse(engine, start, finish, report[convention], face)
        elif kind == BIRTH:
            births = set(support["new_labels"])
            face = next(face for face in raw["walk_faces"](finish[0])
                        if len(face) == 2 and {d // 4 for d in face} == births
                        and raw["delete_two"](*finish, face) == start)
            checked[convention] = {"inverse_deletion_face": list(map(show, face)),
                                   "restored_signed_darts": len(start[0])}
        else:
            face = report[f"inverse_face_{convention}"]
            packed = tuple(map(pack, face))
            assert raw["normalize_triangle"](packed) == packed
            assert engine["rotate_cycle"](packed) in {
                engine["rotate_cycle"](f) for f in raw["walk_faces"](finish[0])}
            assert raw["type_three"](*finish, packed) == start
            checked[convention] = {"inverse_triangle_face": face,
                                   "restored_signed_darts": len(start[0])}
    return checked


def closure_lineage(material, references):
    movie = material["retained_movie_context"]
    upper, lower = movie["band_data"]
    assert (upper["spec"], lower["spec"]) == ("23160407_2_1", "0a05_0_1")
    assert [band["half_twists"] for band in (upper, lower)] == [1, 1]
    assert lower["witness"]["foot_components"] == [0, 0]
    assert lower["witness"]["dual_face_path"] == [10, 9, 6]
    upper_arrows = upper["witness"]["output_component_sources_and_arrow_multipliers"]
    lower_arrows = lower["witness"]["output_component_sources_and_arrow_multipliers"]
    signed_map = movie["signed_endpoint_map"]
    assert signed_map["component_images_and_arrow_multipliers"] == [[0, 1], [1, -1]]
    assert references["pure_reference"]["signed_endpoint_dart_map_size"] == 40
    assert len(movie["interstage_moves"]) == 17
    steps = references["signed_stage_two_moves_and_caps"]
    assert len(steps) == 9
    lineage = []
    for output, (stored, lower_multiplier) in enumerate(lower_arrows):
        intermediate, = [i for i, (slot, _) in enumerate(signed_map["component_images_and_arrow_multipliers"])
                         if slot == stored]
        _, upper_multiplier = upper_arrows[intermediate]
        _, middle_multiplier = signed_map["component_images_and_arrow_multipliers"][intermediate]
        cap_discharge = next(row["operation"] for row in steps if output in row["isolated_slots"])
        lineage.append({"cap": f"U{output}", "intermediate": f"I{intermediate}",
                        "orientation_relative_to_literal_lower_output":
                            upper_multiplier * middle_multiplier * lower_multiplier,
                        "closure_at_stage_2_move": cap_discharge})
    assert [row["intermediate"] for row in lineage] == ["I0", "I0", "I1"]
    assert [row["closure_at_stage_2_move"] for row in lineage] == [9, 5, 8]
    assert [row["orientation_relative_to_literal_lower_output"] for row in lineage] == [1, 1, 1]
    return {"caps_in_saved_slot_order": lineage, "reference_closed_handle_counts": [1, 3, 3, 0, 1],
            "retained_framings": {"m": 3, "gamma_u": 0, "gamma_l": 0}}

def first_material(engine, initial, final, before, after, report):
    raw, pack, cycle = (engine[k] for k in ("raw", "pack", "rotate_cycle"))
    mark = {row["mark"]: row for row in initial["marks"]}
    assert initial["marks"] == final["marks"]
    assert not final["changed_mark_rows"]
    assert initial["lower_attaching_intervals"] == final["lower_attaching_intervals"]
    assert initial["next_pure_support"]["side_lengths"] == [4, 8]
    assert final["next_pure_support"]["side_lengths"] == [2, 8]
    removed = {53, 54}
    expected_splices = {
        "raw": (
            [[[28, 2], [54, 1]], [[54, 3], [53, 3]], [[53, 1], [25, 1]]],
            [[[51, 1], [54, 2]], [[54, 0], [53, 2]], [[53, 0], [70, 0]]],
        ),
        "normalized": (
            [[[28, 2], [54, 3]], [[54, 1], [53, 1]], [[53, 3], [25, 1]]],
            [[[51, 1], [54, 0]], [[54, 2], [53, 0]], [[53, 2], [70, 0]]],
        ),
    }
    hplus_edge = [[12, 1], [48, 3]]
    outcome = {}
    for convention, face in (("raw", FIRST[1]), ("normalized", FIRST_NORMALIZED)):
        old_support = initial["next_pure_support"][convention]
        new_support = final["next_pure_support"][convention]
        assert old_support["boundary_marks"] == new_support["boundary_marks"] == []
        assert old_support["interior_marks"] == new_support["interior_marks"] == []
        assert old_support["exterior_collar_marks"] == new_support["exterior_collar_marks"]
        assert set(old_support["exterior_collar_marks"]) == {"Hplus", "Rplus", "disk-1", "disk-3"}
        legal_inner = [row["legal_move_darts"] for row in old_support["static_face_inspection"]
                       if row["region"] == "interior" and row["literal_deletion_or_III"] == DELETION]
        assert {cycle(tuple(map(pack, f))) for f in legal_inner} == {cycle(tuple(map(pack, face)))}
        prior_visits = old_support["crossing_visits_on_open_sides"]
        assert new_support["crossing_visits_on_open_sides"] == [
            [visit for visit in side if visit["crossing"] not in removed] for side in prior_visits]
        strands = report[convention]
        assert tuple(strand["before_subedges"] for strand in strands) == expected_splices[convention]
        assert [s["after_edge"] for s in strands] == [[[28, 2], [25, 1]], [[51, 1], [70, 0]]]
        affected = {pack(d) for strand in strands for edge in strand["before_subedges"] for d in edge}
        assert not any(pack(row[f"dart_{convention}"]) in affected for row in mark.values())
        for interval in initial["lower_attaching_intervals"].values():
            assert not any(pack(piece["directed_joint_edge"][0]) in affected for piece in interval[convention])
        for row, side in zip(strands, ("over", "under"), strict=True):
            arrow = before[convention][1]
            visits = [pack(edge[1]) for edge in row["before_subedges"][:-1]]
            assert [raw["crossing_sign"](arrow, d & ~3) for d in visits] == [1, -1]
            assert all(d % 2 == (side == "over") for d in visits)
            row["crossings_in_signed_direction"] = [
                {"label": d // 4, "sign": raw["crossing_sign"](arrow, d & ~3), "height": side}
                for d in visits]
        for before_edge, after_edge in zip(expected_splices[convention], strands, strict=True):
            for i, edge in enumerate(before_edge):
                piece, = [p for p in report["affine_pieces"][convention] if p["old_edge"] == edge]
                assert piece["old_interval"] == [[0, 1], [1, 1]]
                assert piece["new_edge"] == after_edge["after_edge"]
                assert tuple(Fraction(*bound) for bound in piece["new_interval"]) == (
                    Fraction(i, 3), Fraction(i+1, 3))
        foot2, = final["lower_attaching_intervals"]["foot-2"][convention]
        assert foot2["directed_joint_edge"] == [[36, 2], [4, 3]]
        assert foot2["closed_joint_interval"] == [[7, 18], [1, 2]]
        assert mark["foot-2"]["fraction_from_dart_to_mate"] == [4, 9]
        assert mark["Lminus"]["fraction_from_dart_to_mate"] == [1, 2]
        foot1, = final["lower_attaching_intervals"]["foot-1"][convention]
        assert foot1["directed_joint_edge"] == [[27, 1], [19, 0]]
        assert foot1["closed_joint_interval"] == [[5, 12], [7, 12]]
        assert mark["foot-1"]["fraction_from_dart_to_mate"] == [1, 2]
        assert [mark["Hplus"][f"{d}_{convention}"] for d in ("dart", "mate")] == hplus_edge
        assert mark["Hplus"]["fraction_from_dart_to_mate"] == [1, 2]
        old_face, new_face = ([r["face"] for r in support["static_face_inspection"]
                               if r["region"] == "exterior" and "Hplus" in r["named_points_on_face_edges"]]
                              for support in (old_support, new_support))
        old_face, = old_face
        new_face, = new_face
        old_shared, = [edge for band in old_support["directed_sides"] for edge in band if edge[1] in old_face]
        new_shared, = [edge for band in new_support["directed_sides"] for edge in band if edge[1] in new_face]
        assert old_shared[0] == [28, 2] and old_shared[1][0] == 54
        assert new_shared == [[28, 2], [25, 1]]
        outcome[convention] = {
            "face": face,
            "two_directed_splices": strands,
            "exact_joint_chart_inverse": insertion_inverse(
                engine, before[convention], after[convention], strands, face),
            "marks_or_intervals_on_affected_subedges": [],
            "Hplus": {"edge": hplus_edge, "coordinate": [1, 2],
                      "old_exterior_face": old_face, "new_exterior_face": new_face,
                      "old_shared_rim_edge": old_shared, "new_shared_rim_edge": new_shared},
        }
    return outcome


def read_word(path, candidate, engine):
    if path is None:
        return [FIRST], False, None, None
    contents = path.read_bytes()
    data = json.loads(contents)
    if candidate:
        moves = data
        success = moves[-1][0] == PURE_II
        production = None
    else:
        moves = data["certificate"]["moves"]
        success = data["success"]
        production = data["certificate"]["levels"]
        assert len(production) == len(moves) + 1
    count_births = sum(move[0] == BIRTH for move in moves)
    assert 1 <= len(moves) <= 20
    assert count_births <= 4 and success == (moves[-1][0] == PURE_II)
    assert all(move[0] in (DELETION, MIXED_III, BIRTH) for move in moves[:-1])
    assert moves[0][0] == DELETION
    cycle, pack = engine["rotate_cycle"], engine["pack"]
    assert cycle(tuple(map(pack, moves[0][1]))) == cycle(tuple(map(pack, FIRST[1])))
    return moves, success, production, sha256(contents).hexdigest()


def replay(move13, move12, move11, move10, inputs, path=None, candidate=False):
    engine = runpy.run_path(str(BASE / "row1_move9_corner_marks/replay.py"))
    raw, marked, previous, inventory, local, pack = (
        engine[k] for k in ("raw", "marked", "previous", "mark_engine", "local", "pack"))
    material, inherited, charts, slots = starting_data(engine, inputs)
    stage = inputs["row1_movie/stage_1.json"]["search"]["moves"]
    assert stage[13]["move"] == TARGET_RII and stage[13]["supporting_faces"] == [[[6, 1], [1, 0]]]
    assert stage[14]["move"] == ["RIII", [[2, 2], [14, 2], [8, 3]]]
    references = move13["pure_reference_checks"](
        engine, move12, move11, move10, inputs, inputs["row1_move12_marks/receipt.json"])
    assert references == material["reference_checks"]
    pure_labels = inherited["pure_projection"]["stage_to_raw_chart"]
    feet = inputs["row1_move5_feet/receipt.json"]["inverse_levels_17_through_5"]
    moves, success, production, digest = read_word(path, candidate, engine)
    points = {c: previous["coordinates"](inherited, c) for c in charts}
    metadata = {row["mark"]: {key: row[key] for key in ("kind", "signed_component", "intersection_sign")
                              if key in row} for row in inherited["marks"]}
    old, levels, undo, first = inherited, [], [], None
    initial_chart = charts["raw"]
    inverse_steps = []
    for index, move in enumerate([None] + moves):
        report = None
        if move is None:
            Piece = marked["Piece"]
            maps = {c: {d: [Piece(FULL, d, FULL)] for d in chart[0]} for c, chart in charts.items()}
        else:
            before, old_slots, old_points = charts, slots, points
            if move[0] == MIXED_III:
                triangle = raw["normalize_triangle"](tuple(map(pack, move[1])))
                assert triangle is not None
                move = [move[0], list(map(engine["show"], triangle))]
            if move[0] in (DELETION, PURE_II):
                chart = replay_deletion(engine, charts, neighborhood, move)
            else:
                chart = move12["replay_operation"](engine, charts["raw"], neighborhood, move)
            assert index != 2 or chart != initial_chart
            slots, normalized = previous["normalize"](raw, chart)
            charts = {"raw": chart, "normalized": normalized}
            # A mixed and a pure II have the same two directed material splices.
            material_move = [DELETION, move[1]] if move[0] == PURE_II else move
            maps, inverse, report = move12["maps_for_step"](
                engine, move11, move10, before, charts, slots, old_slots, points,
                old["lower_attaching_intervals"], material_move)
            undo.append((before, charts, old_points, inverse))
            if path is not None:
                inverse_steps.append(inverse_geometry(engine, before, charts, move, old_slots, report))
            points = {c: marked["map_points"](before[c], charts[c], maps[c], points[c]) for c in charts}
        pure_level = 14 if move and move[0] == PURE_II else 13
        labels = [row for row in pure_labels if pure_level == 13 or row[0] not in (1, 6)]
        for chart in charts.values():
            raw["check_arrows"](*chart)
            assert len(tuple(raw["walk_faces"](chart[0]))) == len(chart[0]) // 4 + 2
        projection, lookup = move11["signed_projection"](
            engine, charts, slots, labels, stage[pure_level-1]["diagram"], pure_level)
        assert projection["checked_darts_per_convention"] == (56 if pure_level == 13 else 48)
        intervals = move12["transfer_attachments"](engine, charts, maps, old["lower_attaching_intervals"])
        try:
            move13["protected_receiving_check"](engine, charts, lookup, feet[str(pure_level)], intervals, index, move)
        except move13["RejectedLift"] as error:
            error.evidence.update(word_sha256=digest, verified_prefix_length=len(levels)-1)
            raise
        contacts = move12["verify_attachment_locations"](engine, charts, lookup, points,
                                                         feet[str(pure_level)], intervals)
        chart = charts["raw"]
        level = previous["checked_report"](inventory, raw, chart, points, metadata, move, inherited, old["marks"])
        for key in ("disk_unsigned_intersections", "disk_algebraic_intersections"):
            assert level[key] == inherited[key]
        invariants = local["invariants"](chart[1])
        assert invariants == inherited["signed_invariants"]
        corners, = stage[pure_level]["supporting_faces"]
        support, neighborhood = move11["local_faces"](engine, charts, slots, lookup, points, intervals, corners)
        support.update(saved_pure_move=stage[pure_level]["move"], executed=False)
        level.update(
            attaching_coefficients=[3, 0],
            signed_invariants=invariants,
            pure_projection=projection,
            lower_foot_paths=contacts,
            lower_attaching_intervals=intervals,
            next_pure_support=support,
            local_strand_maps=report,
            endpoint_raw=local["emit"](*chart),
            endpoint_normalized=local["emit"](*charts["normalized"]),
        )
        level = move11["json_values"](level)
        move13["verify_contact"](move12, level)
        if index == 0:
            for key in ("marks", "lower_attaching_intervals", "next_pure_support"):
                assert level[key] == inherited[key], key
        elif index == 1:
            first = first_material(engine, old, level, before, charts, level["local_strand_maps"])
        levels.append(level)
        old = level

    intervals = levels[-1]["lower_attaching_intervals"]
    for index, (before, after, old_points, inverse) in reversed(list(enumerate(undo, 1))):
        points = {c: marked["map_points"](after[c], before[c], inverse[c], points[c]) for c in after}
        assert points == old_points
        intervals = move12["transfer_attachments"](engine, before, inverse, intervals)
        expected = levels[index-1]["lower_attaching_intervals"]
        for name, interval in intervals.items():
            interval["pure_edge_in_printed_direction"] = expected[name]["pure_edge_in_printed_direction"]
        assert intervals == expected
    comparison = move12["compare_producer"](production, levels, engine) if production is not None else None
    receipt = {
        "packet": "SSR-E03bh",
        "kind": "bounded E execution",
        "date": "2026-11-30 America/New_York",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra",
        "exact_serving_telemetry": "unavailable",
        "request_baseline": "4fd38228698d",
        "input_sha256": material["input_sha256"] | INPUTS,
        "word_sha256": digest,
        "production_comparison": comparison,
        "ordered_components": material["ordered_components"],
        "coefficients_of_m_gamma_u_gamma_l": [3, 0, 0],
        "disk_boundary": material["disk_boundary"],
        "static_move_9_A": material["static_move_9_A"],
        "retained_movie_context": material["retained_movie_context"],
        "reference_checks": references,
        "first_deletion_material": first,
        "terminal_marked_support": move12["terminal_contacts"](levels[-1]),
        "moves_applied": len(moves),
        "literal_pure_move_14_completed": success,
        "exact_round_trip_of_all_21_rows_and_both_closed_attaching_intervals": True,
        "round_trip_conventions": list(charts),
        "levels": levels,
    }
    if path is not None:
        receipt["signed_joint_geometry_inverses"] = inverse_steps
        receipt["closed_movie_lineage"] = closure_lineage(material, references)
    return receipt


def compare_independent(record, path):
    data = path.read_bytes()
    independent = json.loads(data)
    old_chart = runpy.run_path(str(BASE / "row1_move3_search/search.py"))["initial"]
    for index, (own, peer, intervals) in enumerate(zip(
        record["levels"], independent["levels"], independent["closed_lower_attaching_intervals"], strict=True
    )):
        assert old_chart(own["endpoint_normalized"]) == old_chart(peer["normalized_chart"]), index
        assert own["pure_projection"]["checked_darts_per_convention"] == peer["checked_pure_darts"]
        for convention in ("raw", "normalized"):
            field = f"stage_to_{convention}_chart"
            assert own["pure_projection"][field] == peer[field], (index, field)
            assert {k: v[convention] for k, v in own["lower_attaching_intervals"].items()} == {
                k: v[convention] for k, v in intervals.items()}, (index, convention)
        for field in ("marks", "cyclic_orders", "signed_invariants"):
            assert own[field] == peer[field], (index, field)
        assert [{k: row[k] for k in ("ordered_marks", "signs")} for row in own["ordered_open_intervals"]
                ] == peer["ordered_open_intervals"], index
    return {"sha256": sha256(data).hexdigest(), "levels_matched": len(record["levels"]),
            "normalized_signed_darts_both_pure_maps_21_rows_cyclic_orders_and_closed_intervals": "agree"}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("word", nargs="?", type=Path)
    parser.add_argument("--candidate", action="store_true", help="read a provisional list of operations")
    parser.add_argument("--independent", type=Path, help="compare the independent normalized receipt")
    args = parser.parse_args()
    prior = read_inputs()
    try:
        record = replay(*prior, args.word, args.candidate)
    except prior[0]["RejectedLift"] as error:
        prior[0]["print_receipt"](error.evidence)
        sys.exit(2)
    if args.independent:
        record["independent_comparison"] = compare_independent(record, args.independent)
    prior[0]["print_receipt"](record)
