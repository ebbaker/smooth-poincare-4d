"""SSR-E03be. Replay the named material and both closed intervals for move 13."""

import argparse
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import runpy
import sys


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE13_20261130.md"
INPUTS = {
    REQUEST: "75a829c964ff665fc67228064d25623707a12371d8e12779b39da0db06d0b8e4",
    "row1_move12_marks/replay.py":
        "ba27640d2b7edad1b1af4b987d3cd281880497652333db758edf571cea0159e8",
    "row1_move12_faces/word.json":
        "da386bcc4b4b5b413132edf182b1f6279583c1ca24cc5d16c898e370bfff9a64",
    "row1_move12_check/receipt.json":
        "297569574a976ba82f2320c2614e8e4d16d4b2b80b14d567701a53928a6f2360",
    "row1_move12_marks/receipt.json":
        "5a0be7068f146d4603036a27104959f26231f731b2cce03a878e323783dbd512",
}
MIXED_III, PURE_III = "mixed RIII", "pure RIII"
BIRTH, DELETION = "inverse mixed RII", "mixed RII deletion"
FIRST = [MIXED_III, [[36, 3], [51, 2], [54, 0]]]
NEARBY = [MIXED_III, [[23, 1], [53, 2], [36, 3]]]
FIRST_STAGE_FACE = [[4, 1], [1, 0], [16, 3]]
NEXT_STAGE_FACE = [[6, 1], [1, 0]]
FULL = (Fraction(0), Fraction(1))
CONTACTS = [{"foot": "foot-2", "endpoint": "upper", "mark": "Lminus"}]


class RejectedLift(Exception):
    def __init__(self, evidence):
        super().__init__("protected attaching interval leaves its signed receiving pure edge")
        self.evidence = evidence


def read_inputs():
    detached = {}
    for relative, expected in INPUTS.items():
        contents = (BASE / relative).read_bytes()
        assert sha256(contents).hexdigest() == expected, relative
        if relative.endswith(".json"):
            detached[relative] = json.loads(contents)
    move12 = runpy.run_path(str(BASE / "row1_move12_marks/replay.py"))
    move11, move10, prior = move12["read_inputs"]()
    return move12, move11, move10, prior | detached


def initial_data(engine, inputs):
    raw, previous = engine["raw"], engine["previous"]
    material = inputs["row1_move12_marks/receipt.json"]
    inherited = material["levels"][-1]
    producer = inputs["row1_move12_faces/word.json"]["certificate"]["levels"][-1]
    independent = inputs["row1_move12_check/receipt.json"]["levels"][-1]
    original = raw["initial"](inherited["endpoint_raw"])
    assert len(original[0]) == 4 * 63 and original == raw["initial"](producer["endpoint_raw"])
    slots, normalized = previous["normalize"](raw, original)
    assert normalized == raw["initial"](independent["normalized_chart"])
    assert normalized == raw["initial"](producer["endpoint_normalized"])
    assert normalized == raw["initial"](inherited["endpoint_normalized"])
    for convention in ("raw", "normalized"):
        key = f"stage_to_{convention}_chart"
        assert inherited["pure_projection"][key] == independent[key] == producer["pure_projection"][key]
    assert inherited["marks"] == independent["marks"]
    assert inherited["signed_invariants"] == independent["signed_invariants"] == producer["signed_data"]
    return material, inherited, {"raw": original, "normalized": normalized}, slots


def pure_reference_checks(engine, move12, move11, move10, inputs, material):
    movie = material["retained_movie_context"]
    references = move11["check_bands"](engine, move10, inputs, movie)
    stage1, stage2 = (inputs[f"row1_movie/stage_{i}.json"] for i in (1, 2))
    references["signed_stage_two_moves_and_caps"] = move12["stage_two_reference"](engine, stage2)
    assert references == material["reference_checks"]
    convention = movie["inverse_III_13_foot_2"]
    assert convention["level_12"]["dart"] == [4, 1] and convention["level_12"]["mate"] == [16, 0]
    assert convention["level_13"]["dart"] == [16, 2] and convention["level_13"]["mate"] == [4, 3]
    raw, pack, show = (engine[k] for k in ("raw", "pack", "show"))
    steps = stage1["search"]["moves"]
    pure_before, pure_after = (raw["initial"](steps[i]["diagram"]) for i in (11, 12))
    face = tuple(map(pack, FIRST_STAGE_FACE))
    assert raw["type_three"](*pure_before, face) == pure_after
    forward, _ = engine["mark_engine"]["triangle_map"](raw, face, pure_before, pure_after)
    old, new = ([pack(convention[f"level_{i}"][key]) for key in ("dart", "mate")] for i in (12, 13))
    assert all(forward[a] == b for a, b in zip(old, new, strict=True))
    central = {d for corner in face for d in (corner, raw["rotate"](corner, 1))}
    assert set(old) <= central
    refs_face = raw["normalize_triangle"](tuple(raw["rotate"](d, 2) for d in face))
    assert raw["type_three"](*pure_after, refs_face) == pure_before
    new_central = {d for corner in refs_face for d in (corner, raw["rotate"](corner, 1))}
    assert set(new) <= new_central
    references["explicit_central_to_central_pure_III_13_map"] = {
        "forward": [list(map(show, old)), list(map(show, new))],
        "inverse": [list(map(show, new)), list(map(show, old))],
        "printed_I0_direction": True,
        "pure_foot_parameter": [1, 2],
        "pure_Lminus_parameter": [7, 12],
    }
    a, _, charts, _, points, support = move10["start_arm"](engine, inputs, "a", stage1)
    static = material["static_move_9_A"]
    assert a["retained_movie_context"] == movie
    assert a["levels"][-1]["marks"] == static["points"]
    assert a["levels"][-1]["lower_attaching_intervals"] == static["closed_attaching_intervals"]
    assert support == static["support_for_pure_move_10"]
    for key in charts:
        assert charts[key] == raw["initial"](static[f"endpoint_{key}"])
        assert points[key]["disk-1"] == (pack([39, 1]), pack([25, 1]), Fraction(2, 3))
    return references


def protected_receiving_check(engine, charts, lookup, references, attachments, step, move):
    raw, pack = engine["raw"], engine["pack"]
    edge = engine["marked"]["edge"]
    evidence = []
    for convention, chart in charts.items():
        kept = {d & ~3 for d in lookup[convention].values()}
        for i, pure in enumerate(references, 1):
            name = f"foot-{i}"
            dart, mate = (lookup[convention][pack(pure[key])] for key in ("dart", "mate"))
            path, finish = raw["side"](chart[0], dart, kept)
            assert mate == finish
            actual = attachments[name][convention]
            off_path = [part for part in actual if pack(part["directed_joint_edge"][0]) not in path]
            if off_path:
                evidence.append({
                    "convention": convention, "foot": name,
                    "prescribed_pure_directed_edge": [pure["dart"], pure["mate"]],
                    "signed_receiving_path": [edge(chart, d) for d in path],
                    "off_path_closed_pieces": off_path,
                })
    if evidence:
        raise RejectedLift({"status": "legal_geometry_rejected_as_marked_lift",
                            "operation_index": step, "move": move,
                            "reason": "protected closed interval off its prescribed receiving pure edge",
                            "receiving_path_evidence": evidence})


def verify_contact(move12, level):
    contact, = move12["terminal_contacts"](level)["named_attaching_interval_endpoints"]
    assert {k: contact[k] for k in ("foot", "endpoint", "mark")} == CONTACTS[0]
    for convention in ("raw", "normalized"):
        port, = [m for m in level["marks"] if m["mark"] == "Lminus"]
        part = level["lower_attaching_intervals"]["foot-2"][convention][-1]
        assert part["directed_joint_edge"] == [port[f"dart_{convention}"], port[f"mate_{convention}"]]
        assert part["closed_joint_interval"][1] == port["fraction_from_dart_to_mate"]
        assert part["closed_pure_interval"][1] == [7, 12]


def mark_row(level, name):
    return next(row for row in level["marks"] if row["mark"] == name)


def foot_material_case(level, edge):
    for c in ("raw", "normalized"):
        part, = level["lower_attaching_intervals"]["foot-2"][c]
        assert part["directed_joint_edge"] == edge
        assert part["closed_joint_interval"] == [[1, 6], [1, 2]]
        assert part["closed_pure_interval"] == [[5, 12], [7, 12]]
        for name, coordinate in (("foot-2", [1, 3]), ("Lminus", [1, 2])):
            mark = mark_row(level, name)
            assert [mark[f"dart_{c}"], mark[f"mate_{c}"]] == edge
            assert mark["fraction_from_dart_to_mate"] == coordinate


def mandatory_first_check(initial, first):
    foot_material_case(initial, [[23, 1], [51, 0]])
    foot_material_case(first, [[23, 1], [36, 0]])
    assert set(first["changed_mark_rows"]) == {"foot-2", "Lminus"}
    assert first["lower_attaching_intervals"]["foot-1"] == initial["lower_attaching_intervals"]["foot-1"]
    assert first["lower_attaching_intervals"]["foot-2"]["pure_edge_in_printed_direction"] == [[4, 1], [16, 0]]
    assert initial["next_pure_support"]["side_lengths"] == [7, 1, 7]
    assert first["next_pure_support"]["side_lengths"] == [6, 1, 6]
    for convention in ("raw", "normalized"):
        before, after = (l["next_pure_support"][convention] for l in (initial, first))
        old_visits = [{r["crossing"] for r in side} for side in before["crossing_visits_on_open_sides"]]
        new_visits = [{r["crossing"] for r in side} for side in after["crossing_visits_on_open_sides"]]
        assert 51 in old_visits[0] and 54 in old_visits[2]
        assert not any(side & {51, 54} for side in new_visits)
        assert after["boundary_marks"] == before["boundary_marks"] == ["Lminus", "Rplus", "disk-3", "foot-2"]
        assert after["interior_marks"] == before["interior_marks"] == ["disk-6"]
    inverse = first["local_strand_maps"]
    assert inverse["inverse_face_raw"] == [[51, 0], [54, 2], [36, 1]]
    assert inverse["inverse_face_normalized"] == [[51, 0], [54, 0], [36, 1]]
    return {
        "old_interval": initial["lower_attaching_intervals"]["foot-2"],
        "new_interval": first["lower_attaching_intervals"]["foot-2"],
        "coordinates_on_that_directed_interval": {"foot-2": [1, 3], "Lminus": [1, 2]},
        "map": "increasing identity across the incoming exterior germ",
        "raw_inverse_face": inverse["inverse_face_raw"],
        "normalized_inverse_face": inverse["inverse_face_normalized"],
    }


def word_data(path, candidate, reject_neighbor, engine):
    if reject_neighbor:
        return [FIRST, NEARBY], False, None, None
    if path is None:
        return [FIRST], False, None, None
    contents = path.read_bytes()
    payload = json.loads(contents)
    if candidate:
        moves = payload
        assert moves
        success = moves[-1][0] == PURE_III
        production = None
    else:
        moves = payload["certificate"]["moves"]
        success = payload["success"]
        production = payload["certificate"]["levels"]
        assert len(production) == len(moves) + 1
    assert 1 <= len(moves) <= 24
    assert len(moves) - int(success) <= 23
    assert sum(kind == BIRTH for kind, _ in moves) <= 5
    assert all(kind in (MIXED_III, BIRTH, DELETION) for kind, _ in moves[:-1])
    assert success == (moves[-1][0] == PURE_III)
    assert moves[0][0] == MIXED_III
    cycle, pack = engine["rotate_cycle"], engine["pack"]
    assert cycle(tuple(map(pack, moves[0][1]))) == cycle(tuple(map(pack, FIRST[1])))
    return moves, success, production, sha256(contents).hexdigest()


def checked_final_central_map(engine, old, new, maps, chart_views):
    pack = engine["pack"]
    record = {}
    for c, chart in chart_views.items():
        assert old["lower_attaching_intervals"]["foot-2"]["pure_edge_in_printed_direction"] == [[4, 1], [16, 0]]
        assert new["lower_attaching_intervals"]["foot-2"]["pure_edge_in_printed_direction"] == [[16, 2], [4, 3]]
        source, = old["lower_foot_paths"][1][f"{c}_joint_subedges_printed_order"]
        target, = new["lower_foot_paths"][1][f"{c}_joint_subedges_printed_order"]
        old_piece, = old["lower_attaching_intervals"]["foot-2"][c]
        new_piece, = new["lower_attaching_intervals"]["foot-2"][c]
        assert old_piece["directed_joint_edge"] == source and new_piece["directed_joint_edge"] == target
        assert old_piece["closed_joint_interval"] == new_piece["closed_joint_interval"]
        for before, after in zip(map(pack, source), map(pack, target), strict=True):
            piece, = maps[c][before]
            assert (piece.source, piece.dart, piece.target) == (FULL, after, FULL)
        assert chart[0][pack(target[0])] == pack(target[1])
        record[c] = {"old_central_joint_edge": source, "new_central_joint_edge": target,
                     "protected_joint_interval": new_piece["closed_joint_interval"],
                     "protected_pure_interval": new_piece["closed_pure_interval"]}
    return record


def protected_deletion_report(levels):
    records = []
    for index, (old, new) in enumerate(zip(levels, levels[1:]), 1):
        if new["move"][0] != DELETION:
            continue
        local = new["local_strand_maps"]
        for convention in ("raw", "normalized"):
            old_interval = old["lower_attaching_intervals"]["foot-2"][convention]
            new_interval = new["lower_attaching_intervals"]["foot-2"][convention]
            if old_interval == new_interval:
                continue
            source, = old_interval
            target, = new_interval
            piece, = (p for p in local["affine_pieces"][convention]
                      if p["old_edge"] == source["directed_joint_edge"])
            assert piece["old_interval"] == [[0, 1], [1, 1]]
            low, high = (Fraction(*t) for t in piece["new_interval"])
            assert high - low == Fraction(1, 3)
            assert piece["new_edge"] == target["directed_joint_edge"]
            assert all(low + Fraction(*a) / 3 == Fraction(*b)
                       for a, b in zip(source["closed_joint_interval"], target["closed_joint_interval"]))
            assert source["closed_pure_interval"] == target["closed_pure_interval"]
            for name in ("foot-2", "Lminus"):
                before = Fraction(*mark_row(old, name)["fraction_from_dart_to_mate"])
                after = Fraction(*mark_row(new, name)["fraction_from_dart_to_mate"])
                assert low + before / 3 == after
            records.append({"operation_index": index, "convention": convention,
                            "affine_piece": piece, "old_closed_interval": source,
                            "new_closed_interval": target})
    return records


def next_bigon_inspection(engine, level):
    raw, pack, show, edge = (engine[k] for k in ("raw", "pack", "show", "edge"))
    support = level["next_pure_support"]
    assert support["saved_pure_move"] == ["RII", 1, [1, 6]]
    hplus = mark_row(level, "Hplus")
    inspection = {"saved_pure_move": support["saved_pure_move"], "side_lengths": support["side_lengths"],
                  "performed": False}
    for convention in ("raw", "normalized"):
        row = support[convention]
        assert not row["boundary_marks"] and not row["interior_marks"]
        inside = [f for f in row["static_face_inspection"] if f["region"] == "interior"]
        assert not any(f["attaching_intervals_on_face_edges"] for f in inside)
        chart = raw["initial"](level[f"endpoint_{convention}"])
        twins, arrows = chart
        candidates = [f["legal_move_darts"] for f in inside
                      if f["literal_deletion_or_III"] == DELETION]
        candidate, = candidates
        cut = {pack(d) & ~3 for d in candidate}
        assert {d // 4 for d in cut} == {53, 54}
        kept = {d & ~3 for d in twins} - cut
        hplus_edge = [hplus[f"dart_{convention}"], hplus[f"mate_{convention}"]]
        assert all(pack(d) & ~3 in kept for d in hplus_edge)
        spectators = []
        affected = set()
        for d, mate in sorted(twins.items()):
            if d & ~3 in kept and mate & ~3 in cut and arrows[d] < 0:
                path, _ = raw["side"](twins, d, kept)
                assert len(path) == 3
                affected.update(path)
                affected.update(twins[e] for e in path)
                spectators.append([edge(chart, e) for e in path])
        assert len(spectators) == 2 and pack(hplus_edge[0]) not in affected
        outer, = [f["face"] for f in row["static_face_inspection"]
                  if f["region"] == "exterior" and "Hplus" in f["named_points_on_face_edges"]]
        shared = [e for side in row["directed_sides"] for e in side if e[1] in outer]
        assert len(shared) == 1 and shared[0][0] == [28, 2] and shared[0][1][0] == 54
        inspection[convention] = {"local_legal_mixed_bigon": candidate,
                                  "two_directed_strands_of_that_support": spectators,
                                  "Hplus_edge": hplus_edge,
                                  "Hplus_coordinate": hplus["fraction_from_dart_to_mate"],
                                  "Hplus_exterior_face": outer,
                                  "whole_rim_edge_shared_by_Hplus_face": shared[0],
                                  "Hplus_on_local_deletion_strands": False}
    return inspection


def replay(move12, move11, move10, inputs, path=None, candidate=False, reject_neighbor=False):
    engine = runpy.run_path(str(BASE / "row1_move9_corner_marks/replay.py"))
    raw, marked, previous, inventory, local, pack = (
        engine[k] for k in ("raw", "marked", "previous", "mark_engine", "local", "pack"))
    material, inherited, charts, slots = initial_data(engine, inputs)
    pure_labels = inherited["pure_projection"]["stage_to_raw_chart"]
    steps = inputs["row1_movie/stage_1.json"]["search"]["moves"]
    assert steps[12]["move"] == ["RIII", FIRST_STAGE_FACE]
    assert steps[12]["supporting_faces"] == [FIRST_STAGE_FACE]
    assert steps[13]["move"] == ["RII", 1, [1, 6]] and steps[13]["supporting_faces"] == [NEXT_STAGE_FACE]
    references = pure_reference_checks(engine, move12, move11, move10, inputs, material)
    moves, success, production, digest = word_data(path, candidate, reject_neighbor, engine)
    points = {c: previous["coordinates"](inherited, c) for c in charts}
    metadata = {row["mark"]: {k: row[k] for k in ("kind", "signed_component", "intersection_sign")
                              if k in row} for row in inherited["marks"]}
    pure_feet = inputs["row1_move5_feet/receipt.json"]["inverse_levels_17_through_5"]
    old = inherited
    original = charts["raw"]
    levels, undo = [], []
    final_material = None
    for index, move in enumerate([None] + moves):
        local_maps = None
        if move is None:
            Piece = marked["Piece"]
            maps = {c: {d: [Piece(FULL, d, FULL)] for d in ch[0]} for c, ch in charts.items()}
        else:
            before, old_slots, old_points = charts, slots, points
            if index == 1:
                triangle = raw["normalize_triangle"](tuple(map(pack, move[1])))
                assert triangle in {raw["normalize_triangle"](face) for face in neighborhood[1]}
            normalized_move = move
            if move[0] in (MIXED_III, PURE_III):
                face = raw["normalize_triangle"](tuple(map(pack, move[1])))
                normalized_move = [move[0], list(map(engine["show"], face))]
            chart = move12["replay_operation"](engine, charts["raw"], neighborhood, normalized_move)
            if index == 2 and move[0] == MIXED_III:
                assert chart != original
            slots, normalized = previous["normalize"](raw, chart)
            charts = {"raw": chart, "normalized": normalized}
            maps, inverse, local_maps = move12["maps_for_step"](
                engine, move11, move10, before, charts, slots, old_slots, points,
                old["lower_attaching_intervals"], normalized_move)
            undo.append((before, charts, old_points, inverse))
            points = {c: marked["map_points"](before[c], charts[c], maps[c], points[c]) for c in charts}

        pure_level = 13 if move and move[0] == PURE_III else 12
        chart = charts["raw"]
        for full in charts.values():
            raw["check_arrows"](*full)
            assert len(tuple(raw["walk_faces"](full[0]))) == len(full[0]) // 4 + 2
        projection, lookup = move11["signed_projection"](
            engine, charts, slots, pure_labels, steps[pure_level - 1]["diagram"], pure_level)
        assert projection["checked_darts_per_convention"] == 56
        attachments = move12["transfer_attachments"](engine, charts, maps, old["lower_attaching_intervals"])
        try:
            protected_receiving_check(engine, charts, lookup, pure_feet[str(pure_level)], attachments, index, move)
        except RejectedLift as error:
            evidence = error.evidence
            evidence["verified_prefix_length"] = len(levels) - 1
            evidence["word_sha256"] = digest
            evidence["side_lengths_of_verified_prefix"] = levels[-1]["next_pure_support"]["side_lengths"]
            evidence["attempted_local_material_map"] = local_maps
            evidence["projected_to_required_index"] = pure_level - 1
            restored = move12["transfer_attachments"](engine, before, inverse, attachments)
            for name, interval in restored.items():
                interval["pure_edge_in_printed_direction"] = old["lower_attaching_intervals"][name][
                    "pure_edge_in_printed_direction"]
            assert restored == old["lower_attaching_intervals"]
            assert all(marked["map_points"](charts[c], before[c], inverse[c], points[c]) == old_points[c]
                       for c in charts)
            evidence["local_physical_material_inverse_restores_all_points_and_closed_intervals"] = True
            raise
        feet = move12["verify_attachment_locations"](
            engine, charts, lookup, points, pure_feet[str(pure_level)], attachments)
        level = previous["checked_report"](inventory, raw, chart, points, metadata, move, inherited, old["marks"])
        for key in ("disk_unsigned_intersections", "disk_algebraic_intersections"):
            assert level[key] == inherited[key]
        invariants = local["invariants"](chart[1])
        assert invariants == inherited["signed_invariants"]
        corners = FIRST_STAGE_FACE if pure_level == 12 else NEXT_STAGE_FACE
        support, neighborhood = move11["local_faces"](engine, charts, slots, lookup, points, attachments, corners)
        support.update(saved_pure_move=steps[pure_level]["move"], executed=False)
        level.update(
            attaching_coefficients=[3, 0],
            signed_invariants=invariants,
            pure_projection=projection,
            lower_foot_paths=feet,
            lower_attaching_intervals=attachments,
            next_pure_support=support,
            local_strand_maps=local_maps,
            endpoint_raw=local["emit"](*chart),
            endpoint_normalized=local["emit"](*charts["normalized"]),
        )
        level = move11["json_values"](level)
        verify_contact(move12, level)
        if index == 0:
            for key in ("marks", "lower_attaching_intervals", "next_pure_support"):
                assert level[key] == inherited[key], key
        if pure_level == 13:
            final_material = checked_final_central_map(engine, old, level, maps, charts)
        levels.append(level)
        old = level

    first = mandatory_first_check(*levels[:2])
    attachments = levels[-1]["lower_attaching_intervals"]
    for index, (before, after, old_points, inverse) in reversed(list(enumerate(undo, 1))):
        points = {c: marked["map_points"](after[c], before[c], inverse[c], points[c]) for c in after}
        assert points == old_points
        attachments = move12["transfer_attachments"](engine, before, inverse, attachments)
        expected = levels[index - 1]["lower_attaching_intervals"]
        for name, interval in attachments.items():
            interval["pure_edge_in_printed_direction"] = expected[name]["pure_edge_in_printed_direction"]
        assert attachments == expected
    comparison = move12["compare_producer"](production, levels, engine) if production is not None else None
    return {
        "packet": "SSR-E03be",
        "kind": "bounded E execution",
        "date": "2026-11-30 America/New_York",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra",
        "exact_serving_telemetry": "unavailable",
        "request_baseline": "a3373c7d93f0",
        "input_sha256": material["input_sha256"] | INPUTS,
        "word_sha256": digest,
        "production_comparison": comparison,
        "ordered_components": material["ordered_components"],
        "coefficients_of_m_gamma_u_gamma_l": [3, 0, 0],
        "disk_boundary": material["disk_boundary"],
        "static_move_9_A": material["static_move_9_A"],
        "retained_movie_context": material["retained_movie_context"],
        "reference_checks": references,
        "first_exterior_germ": first,
        "terminal_marked_support": move12["terminal_contacts"](levels[-1]),
        "moves_applied": len(moves),
        "literal_pure_move_13_completed": success,
        "performed_central_to_central_marked_map": final_material,
        "protected_middle_third_deletion": protected_deletion_report(levels),
        "unperformed_next_bigon": next_bigon_inspection(engine, levels[-1]) if success and production else None,
        "exact_round_trip_of_all_21_rows_and_both_closed_attaching_intervals": True,
        "round_trip_conventions": list(charts),
        "levels": levels,
    }


def print_receipt(record):
    """Give each chart its own line while keeping every complete receipt below one MiB."""
    levels = record.pop("levels", None)
    if levels is None:
        print(json.dumps(record, indent=1))
        return
    print(json.dumps(record, indent=1)[:-2] + ',\n "levels": [')
    print(",\n".join(json.dumps(level, separators=(",", ":")) for level in levels))
    print(" ]\n}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("word", nargs="?", type=Path, help="selected production word")
    parser.add_argument("--candidate", action="store_true", help="read a provisional list of operations")
    parser.add_argument("--rejected-neighbor", action="store_true", help="check the fixed rejected second operation")
    options = parser.parse_args()
    if options.rejected_neighbor and options.word:
        parser.error("the replay of the rejected neighbor uses a fixed two-operation prefix")
    try:
        record = replay(*read_inputs(), options.word, options.candidate, options.rejected_neighbor)
    except RejectedLift as error:
        print_receipt(error.evidence)
        sys.exit(0 if options.rejected_neighbor else 2)
    if options.rejected_neighbor:
        raise AssertionError("the neighboring interior triangle unexpectedly preserved the protected interval")
    print_receipt(record)
