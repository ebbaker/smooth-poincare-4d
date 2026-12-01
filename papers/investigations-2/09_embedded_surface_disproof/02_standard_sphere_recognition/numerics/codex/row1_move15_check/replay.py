#!/usr/bin/env python3
"""Independently replay the signed move 15 before comparing the raw certificate."""

import argparse
from fractions import Fraction
from hashlib import sha256
from importlib.metadata import version
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REQUEST = BASE.parents[2] / "research-progress/handoffs/REQUEST_SSR_E03_MOVE15_20261130.md"
WORD = BASE / "row1_move15_faces/word.json"
MATERIAL = BASE / "row1_move15_marks/receipt.json"
PRIOR = runpy.run_path(str(BASE / "row1_move14_check/replay.py"))
MOVES, EIGHT, REGION = (PRIOR[key] for key in ("MOVES", "EIGHT", "REGION"))
HELPERS = PRIOR["CHECKS"]["HELPERS"]
reader, simplify = PRIOR["reader"], PRIOR["simplify"]
read, digest, label, cycle, canonical = (
    PRIOR[key] for key in ("read", "digest", "label", "cycle", "canonical")
)
rename, edge_map, arrow_map, crossing_signs, invariants, compare_chart = (
    PRIOR[key] for key in ("rename", "edge_map", "arrow_map", "crossing_signs",
                           "invariants", "compare_chart")
)
INPUTS = {
    "row1_move14_faces/word.json": "cbcd8da71af8d58b813a3009cac6b56b1f7d771511dbefabc60592f4c1e755fe",
    "row1_move14_check/receipt.json": "877b6abb2922a3c7979fdb61f227fec1fccc539e0298244ded7654362afc8a2f",
    "row1_move14_marks/receipt.json": "236d9cdca874cfc3b5308e48e698c9dfc39a8af7f668f14971a0e87704fedd23",
    **{key: value for key, value in PRIOR["INPUTS"].items()
       if "stage_" in key or "arm_a" in key or "move5_feet" in key},
}
FACE = ((6, 2), (33, 2), (11, 3))
FRAMINGS = [["m", 3], ["gamma_u", 0], ["gamma_l", 0]]
CONVENTIONS = ("raw", "normalized")


def straight(dart):
    return dart[0], (dart[1] + 2) % 4


def branches(face, edges, arrows):
    """Trace three strands in the printed direction using the six exterior germs."""
    paths = []
    for central in face:
        far = edges[central]
        if arrows[central] > 0:
            central, far = far, central
        first = edges[straight(central)]
        path = (first, central, straight(far))
        assert all(arrows[d] == arrows[first] < 0 for d in path)
        paths.append(tuple((d, edges[d]) for d in path))
    return paths


def move_triangle(link, offsets, face_key):
    """Apply Spherogram III and verify the induced full signed chart correspondence."""
    face, = [f for f in simplify.possible_type_III_moves(link) if cycle(map(label, f)) == face_key]
    before_edges, before_arrows, signs = edge_map(link), arrow_map(link), crossing_signs(link)
    ports = branches(face_key, before_edges, before_arrows)
    support = {c for c, _ in face_key}
    assert len(support) == 3 and len({frozenset(edge) for path in ports for edge in path}) == 9
    germ_map = HELPERS["triangle_map"](face)
    _, rotations = HELPERS["triangle"](link, face, [])
    after_offsets = MOVES["update_offsets"](offsets, rotations)
    dart_map = {d: rename(germ_map.get(d, d), rotations) for d in before_edges}
    after_edges, after_arrows = edge_map(link), arrow_map(link)
    assert len(dart_map) == len(set(dart_map.values())) == len(after_edges) == 292
    assert after_edges == {dart_map[d]: dart_map[e] for d, e in before_edges.items()}
    assert after_arrows == {dart_map[d]: a for d, a in before_arrows.items()}
    assert crossing_signs(link) == signs
    assert len(link.link_components) == 4

    strands = {key: [] for key in CONVENTIONS}
    exterior = []
    for before in ports:
        anchor = dart_map[before[0][0]]
        after = []
        for _ in before:
            mate = after_edges[anchor]
            after.append((anchor, mate))
            anchor = straight(mate)
        assert before[0][0] == after[0][0] and before[-1][1] == after[-1][1]
        assert before[0][0][0] not in support and before[-1][1][0] not in support
        assert [d[0] for _, d in before[:2]][::-1] == [d[0] for _, d in after[:2]]
        assert {c: slot % 2 for _, (c, slot) in before[:2]} == {
            c: slot % 2 for _, (c, slot) in after[:2]
        }
        assert [tuple(map(dart_map.__getitem__, e)) for e in before] == after
        exterior.extend([
            dict(exterior_dart=before[0][0], before_inside_germ=before[0][1], after_inside_germ=after[0][1]),
            dict(exterior_dart=before[-1][1], before_inside_germ=before[-1][0], after_inside_germ=after[-1][0]),
        ])
        strands["normalized"].append(dict(signed_component=before_arrows[before[0][0]],
                                          before=before, after=after))
        strands["raw"].append(dict(signed_component=before_arrows[before[0][0]],
                                   before=[tuple(rename(d, offsets, True) for d in edge) for edge in before],
                                   after=[tuple(rename(d, after_offsets, True) for d in edge) for edge in after]))
    assert len({row["exterior_dart"] for row in exterior}) == 6
    return after_offsets, dart_map, canonical(strands), exterior


def transport_marks(marks, dart_map):
    """The two directions of each edge use complementary affine parameters."""
    return {name: (dart_map[dart], q) for name, (dart, q) in marks.items()}


def transport_intervals(intervals, dart_map, before_offsets, after_offsets):
    report = {}
    for name, interval in intervals.items():
        report[name] = {}
        for convention, pieces in interval.items():
            report[name][convention] = []
            for row in pieces:
                edge = tuple(map(tuple, row["directed_joint_edge"]))
                if convention == "raw":
                    edge = tuple(rename(d, before_offsets) for d in edge)
                image = tuple(dart_map[d] for d in edge)
                if convention == "raw":
                    image = tuple(rename(d, after_offsets, True) for d in image)
                report[name][convention].append(dict(row, directed_joint_edge=image))
    return canonical(report)


def check_affine_marks(source, target, dart_map):
    """Check each written endpoint, signed arrow and the reverse reading of its coordinate."""
    for before, after in zip(source, target, strict=True):
        assert before["mark"] == after["mark"]
        for ends in (("dart", "mate"), ("mate", "dart")):
            old = [tuple(before[f"{end}_normalized"]) for end in ends]
            new = [tuple(after[f"{end}_normalized"]) for end in ends]
            assert [dart_map[d] for d in old] == new
            q, t = (Fraction(*row["fraction_from_dart_to_mate"]) for row in (before, after))
            if ends[0] == "mate":
                q, t = 1 - q, 1 - t
            assert q == t and 0 < q < 1


def projected_twins(link, offsets, mapping):
    pure = reader.retain(link, [0, 1])
    edges, arrows = edge_map(pure), arrow_map(pure)
    to_saved = {c.label: (d.label, r) for c, (d, r) in mapping.items()}
    by_convention = {key: [] for key in CONVENTIONS}
    for d, mate in edges.items():
        label_in_saved, rotation = to_saved[d[0]]
        source_dart = (label_in_saved, (d[1] + rotation) % 4)
        by_convention["normalized"].append((source_dart, d, mate, arrows[d]))
        by_convention["raw"].append((source_dart, rename(d, offsets, True),
                                     rename(mate, offsets, True), arrows[d]))
    assert len(edges) == 48 and len(pure.link_components) == 2
    return canonical({key: sorted(rows) for key, rows in by_convention.items()})


def faces(link, offsets):
    normalized = [cycle(map(label, face)) for face in link.faces()]
    raw = [cycle(rename(d, offsets, True) for d in face) for face in normalized]
    assert len(raw) == len(normalized) == 75 and sum(map(len, normalized)) == 292
    return canonical({"raw": sorted(raw), "normalized": sorted(normalized)})


def triangle_support(link, offsets, sides, marks, intervals):
    _, interior, exterior = REGION["face_region"](link, sides)
    support = canonical(REGION["support_report"](link, sides, interior, exterior, offsets, None))
    support["marks_by_region"] = PRIOR["mark_regions"]({"marks": marks}, support, link)
    edge_twins = edge_map(link)
    boundary = {frozenset((label(d), label(d.opposite()))) for side in sides for d in side}
    by_region = {"boundary": boundary}
    for name, region in (("interior", interior), ("exterior_collar", exterior)):
        by_region[name] = {frozenset((d, edge_twins[d])) for face in region for d in face} - boundary
    support["closed_intervals_by_region"] = {
        region: [name for name, interval in intervals.items()
                 if any(frozenset(map(tuple, piece["directed_joint_edge"])) in darts
                        for piece in interval["normalized"])]
        for region, darts in by_region.items()
    }
    return support


def check_mark_image(before, after, strands):
    before_rows, after_rows = ({row["mark"]: row for row in level["marks"]} for level in (before, after))
    edge_map = {}
    for strand in strands:
        for edge, image in zip(strand["before"], strand["after"], strict=True):
            edge_map[tuple(map(tuple, edge))] = tuple(map(tuple, image))
            edge_map[tuple(map(tuple, edge[::-1]))] = tuple(map(tuple, image[::-1]))
    assert len(edge_map) == 18 and len(set(edge_map.values())) == 18
    changes = []
    for name, source in before_rows.items():
        target = after_rows[name]
        old = tuple(tuple(source[f"{end}_raw"]) for end in ("dart", "mate"))
        new = tuple(tuple(target[f"{end}_raw"]) for end in ("dart", "mate"))
        assert new == edge_map.get(old, old)
        q = Fraction(*source["fraction_from_dart_to_mate"])
        assert Fraction(*target["fraction_from_dart_to_mate"]) == q
        for key in ("kind", "component", "signed_component", "intersection_sign"):
            assert source.get(key) == target.get(key)
        if old != new:
            changes.append(dict(mark=name, before=old, after=new, fraction=str(q),
                                reversed_fraction=str(1 - q), intersection_sign=source.get("intersection_sign")))
    assert [row["mark"] for row in changes] == ["Lplus", "Rminus", "disk-2", "disk-4"]
    return changes


def replay_independently():
    for path, expected in INPUTS.items():
        assert digest(BASE / path) == expected, path
    old_word = read(BASE / "row1_move14_faces/word.json")
    old_signed = read(BASE / "row1_move14_check/receipt.json")
    old_marks = read(BASE / "row1_move14_marks/receipt.json")
    before = old_signed["levels"][-1]
    raw = old_word["certificate"]["levels"][-1]
    material = old_marks["levels"][-1]
    context = old_signed["retained_movie_context"]
    assert context == old_word["retained_movie_context"] == old_marks["retained_movie_context"]
    assert old_word["handle_framings"] == FRAMINGS
    assert [row["spec"] for row in context["band_data"]] == ["23160407_2_1", "0a05_0_1"]
    assert context["signed_endpoint_map"]["component_images_and_arrow_multipliers"] == [[0, 1], [1, -1]]
    assert context["cap_closure_order"] == ["U1", "U2", "U0"]
    chart = before["normalized_chart"]
    link = reader.diagram(chart)
    offsets = dict(before["raw_to_normalized_slot_rotations"])
    compare_chart(link, chart, {})
    for row in (raw, material):
        compare_chart(link, row["endpoint_raw"], offsets)
        compare_chart(link, row["endpoint_normalized"], {})
        assert before["marks"] == row["marks"]
    intervals = old_signed["closed_lower_attaching_intervals"][-1]
    for name, rows in intervals.items():
        assert all(rows[key] == raw["lower_attaching_intervals"][name][key] ==
                   material["lower_attaching_intervals"][name][key] for key in CONVENTIONS)

    stages = read(BASE / "row1_movie/stage_1.json")["search"]["moves"]
    assert len(stages) == 17 and [row["move"] for row in stages] == context["interstage_moves"]
    expected = invariants(link)
    assert expected == before["signed_invariants"] == raw["signed_data"] == material["signed_invariants"]
    pure_to_raw = {p: (q, r) for p, q, r in before["stage_to_raw_chart"]}
    for index, shift in ((13, 14), (14, 15)):
        assert stages[index]["move"] == context["interstage_moves"][shift - 1]
    targets = {i: reader.diagram(stages[i]["diagram"]) for i in (13, 14)}
    mapping = MOVES["mapped_projection"](link, targets[13], pure_to_raw, offsets)
    pure_before = projected_twins(link, offsets, mapping)
    source_marks = before["marks"]
    marks = PRIOR["SUPPORT"]["as_mark_objects"](source_marks)
    signs = {row["mark"]: row["intersection_sign"] for row in source_marks if row["kind"] == "puncture"}
    old_level = canonical(MOVES["record_level"](link, offsets, mapping, 14, expected, marks, source_marks, signs))
    compare_chart(link, old_level["normalized_chart"], {})
    assert {k: v for k, v in old_level.items() if k != "normalized_chart"} == {
        k: v for k, v in before.items() if k != "normalized_chart"
    }
    old_edges, old_arrows = edge_map(link), arrow_map(link)
    faces_before = faces(link, offsets)

    assert stages[14]["move"] == ["RIII", [[2, 2], [14, 2], [8, 3]]]
    sides, _, interior, _ = MOVES["triangle_region"](link, stages[14], mapping)
    assert [len(side) for side in sides] == [1, 1, 1]
    assert {cycle(map(label, (side[0] for side in sides)))} == interior == {FACE}
    assert tuple(rename(d, offsets, True) for d in FACE) == FACE
    old_contact = triangle_support(link, offsets, sides, source_marks, intervals)

    after_offsets, forward, strands, germs = move_triangle(link, offsets, FACE)
    assert after_offsets == offsets
    expected_central = [
        [[[6, 2], [11, 0]], [[11, 2], [6, 0]]],
        [[[33, 2], [6, 3]], [[6, 1], [33, 0]]],
        [[[11, 3], [33, 3]], [[33, 1], [11, 1]]],
    ]
    for convention in CONVENTIONS:
        assert [[s["before"][1], s["after"][1]] for s in strands[convention]] == expected_central
    mapped_marks = transport_marks(marks, forward)
    mapped_intervals = transport_intervals(intervals, forward, offsets, after_offsets)
    assert mapped_intervals == intervals
    mapping = MOVES["mapped_projection"](link, targets[14], pure_to_raw, after_offsets)
    after = canonical(MOVES["record_level"](link, after_offsets, mapping, 15, expected,
                                          mapped_marks, source_marks, signs))
    pure_after = projected_twins(link, after_offsets, mapping)
    faces_after = faces(link, after_offsets)
    assert before["cyclic_orders"] == after["cyclic_orders"]
    assert before["ordered_open_intervals"] == after["ordered_open_intervals"]
    assert after["ordered_pure_arrows"] == [[0, 1], [1, 1]]
    changes = canonical(check_mark_image(before, after, strands["raw"]))

    corners = {c for c, _ in FACE}
    inverse_face, = [f for f in simplify.possible_type_III_moves(link)
                     if {label(d)[0] for d in f} == corners]
    inverse_norm = cycle(map(label, inverse_face))
    inverse_raw = cycle(rename(d, after_offsets, True) for d in inverse_norm)
    assert inverse_norm == inverse_raw == ((6, 0), (33, 0), (11, 1))
    new_contact = triangle_support(link, after_offsets, [[d] for d in inverse_face], after["marks"], intervals)
    assert {row["mark"] for row in changes} == {"Lplus", "Rminus", "disk-2", "disk-4"}
    for contact in (old_contact, new_contact):
        assert {row["mark"] for row in contact["marks_by_region"]["boundary"]} == {
            "Rminus", "disk-2", "disk-4", "Lplus"}
        assert not contact["marks_by_region"]["interior"]
        assert not contact["closed_intervals_by_region"]["boundary"]
        assert not contact["closed_intervals_by_region"]["interior"]
    assert {row["mark"] for row in old_contact["marks_by_region"]["exterior_collar"]} == {
        "Pminus", "Pplus", "disk-5", "foot-1"}
    for row in old_contact["marks_by_region"]["exterior_collar"]:
        assert row in after["marks"]
    by_name = {row["mark"]: row for row in after["marks"]}
    assert by_name["Rminus"]["dart_raw"] == by_name["disk-2"]["dart_raw"] == [11, 2]
    assert by_name["Rminus"]["fraction_from_dart_to_mate"] == by_name["disk-2"]["fraction_from_dart_to_mate"] == [1, 2]
    assert by_name["disk-2"]["intersection_sign"] == -1
    assert by_name["disk-4"]["dart_raw"] == by_name["Lplus"]["mate_raw"] == [6, 1]
    assert by_name["disk-4"]["intersection_sign"] == 1
    assert Fraction(*by_name["disk-4"]["fraction_from_dart_to_mate"]) == Fraction(1, 3)
    assert 1 - Fraction(*by_name["Lplus"]["fraction_from_dart_to_mate"]) == Fraction(1, 2)
    counts = {
        "unsigned": {c: sum(r["kind"] == "puncture" and r["component"] == c for r in after["marks"])
                     for c in ("I0", "m", "gamma_u")},
        "algebraic": {c: sum(r["intersection_sign"] for r in after["marks"]
                             if r["kind"] == "puncture" and r["component"] == c)
                      for c in ("I0", "m", "gamma_u")},
    }
    assert counts["unsigned"] == material["disk_unsigned_intersections"] == {"I0": 4, "m": 2, "gamma_u": 1}
    assert counts["algebraic"] == material["disk_algebraic_intersections"] == {"I0": 0, "m": 0, "gamma_u": -1}

    next_sides, _, _, _ = MOVES["triangle_region"](link, stages[15], mapping)
    next_support = triangle_support(link, after_offsets, next_sides, after["marks"], intervals)
    next_support.update(saved_stage_index=15, saved_pure_move=stages[15]["move"], executed=False)
    assert next_support["side_lengths"] == [9, 6, 6]

    restored_offsets, backward, inverse, reverse_germs = move_triangle(link, after_offsets, inverse_norm)
    assert restored_offsets == offsets
    assert all(backward[forward[d]] == d for d in old_edges)
    assert edge_map(link) == old_edges and arrow_map(link) == old_arrows
    compare_chart(link, chart, {})
    compare_chart(link, raw["endpoint_raw"], offsets)
    assert faces(link, offsets) == faces_before
    restored_marks = transport_marks(mapped_marks, backward)
    assert restored_marks == marks
    assert transport_intervals(mapped_intervals, backward, after_offsets, offsets) == intervals
    restored_mapping = MOVES["mapped_projection"](link, targets[13], pure_to_raw, offsets)
    assert projected_twins(link, offsets, restored_mapping) == pure_before
    check_affine_marks(source_marks, after["marks"], forward)
    check_affine_marks(after["marks"], source_marks, backward)
    for convention in CONVENTIONS:
        expected_inverse = [dict(row, before=row["after"], after=row["before"]) for row in strands[convention]]
        assert sorted(inverse[convention], key=lambda row: row["before"]) == sorted(
            expected_inverse, key=lambda row: row["before"])
    assert {(g["exterior_dart"], g["before_inside_germ"], g["after_inside_germ"]) for g in germs} == {
        (g["exterior_dart"], g["after_inside_germ"], g["before_inside_germ"]) for g in reverse_germs}

    for name, (center, bounds) in {"foot-1": (Fraction(1, 2), (Fraction(5, 12), Fraction(7, 12))),
                                  "foot-2": (Fraction(4, 9), (Fraction(7, 18), Fraction(1, 2)))}.items():
        for level, projection, pieces in ((before, pure_before, intervals), (after, pure_after, mapped_intervals)):
            row, = [r for r in level["marks"] if r["mark"] == name]
            assert Fraction(*row["fraction_from_dart_to_mate"]) == center
            assert bounds[0] < center < bounds[1]
            assert row["signed_component"] == -1
            for convention in CONVENTIONS:
                piece, = pieces[name][convention]
                assert piece["directed_joint_edge"] == [row[f"dart_{convention}"], row[f"mate_{convention}"]]
                assert tuple(Fraction(*q) for q in piece["closed_joint_interval"]) == bounds
                assert piece["closed_pure_interval"] == [[5, 12], [7, 12]]
                (pure_start, _, _, _), = [r for r in projection[convention]
                                         if r[1:3] == piece["directed_joint_edge"]]
                assert pure_start == material["lower_attaching_intervals"][name]["pure_edge_in_printed_direction"][0]
        assert material["lower_foot_paths"][int(name[-1]) - 1]["fraction_along_pure_edge_from_named_dart"] == [1, 2]
    assert by_name["Lminus"]["fraction_from_dart_to_mate"] == [1, 2]
    assert [by_name["Lminus"]["dart_raw"], by_name["Lminus"]["mate_raw"]] == intervals[
        "foot-2"]["raw"][0]["directed_joint_edge"]

    return canonical(dict(
        task="SSR-E03bj", date="2026-11-30", timezone="America/New_York",
        intended_author="Edward B. Baker III", assistance="OpenAI Codex",
        requested_dispatch="gpt-6.2-sol/ultra", exact_serving_telemetry="unavailable",
        request_baseline="0e13b02f16fa", spherogram=version("spherogram"), snappy=version("snappy"),
        input_sha256=dict(INPUTS, request=digest(REQUEST)),
        ordered_components=["I0", "I1", "m", "gamma_u"], handle_framings=FRAMINGS,
        forward_face_raw=FACE, forward_face_normalized=FACE, inverse_face_raw=inverse_raw,
        inverse_face_normalized=inverse_norm, exterior_germs=germs, strands=strands, inverse_strands=inverse,
        levels=[before, after], face_cycles=[faces_before, faces_after],
        projected_directed_twins=[pure_before, pure_after], pure_stage_indices=[13, 14],
        comparison_counts=dict(joint_darts_per_level=292, joint_arrows_per_level=4,
                               pure_darts_per_level=48, pure_arrows_per_level=2),
        changed_marks=changes, closed_lower_attaching_intervals=[intervals, mapped_intervals],
        disk_intersections=counts, material_round_trip=True, signed_chart_round_trip=True,
        support_contacts=[old_contact, new_contact], static_next_support=next_support,
        retained_movie_context=context, inherited_archived_pure_movie_replay=old_signed["archived_pure_movie_replay"],
        inherited_static_A_comparison=old_signed["static_A_comparison"],
    ))


def compare_charts_and_material(result, level, peer, intervals):
    link = reader.diagram(level["normalized_chart"])
    offsets = dict(level["raw_to_normalized_slot_rotations"])
    compare_chart(link, peer["endpoint_raw"], offsets)
    compare_chart(link, peer["endpoint_normalized"], {})
    assert peer["crossings"] == level["crossings"]
    for key in ("marks", "cyclic_orders"):
        assert level[key] == peer[key], key
    for actual, expected in zip(level["ordered_open_intervals"], peer["ordered_open_intervals"], strict=True):
        assert actual == {key: expected[key] for key in actual}
    for name in intervals:
        for convention in CONVENTIONS:
            assert intervals[name][convention] == peer["lower_attaching_intervals"][name][convention]
    assert peer["disk_unsigned_intersections"] == result["disk_intersections"]["unsigned"]
    assert peer["disk_algebraic_intersections"] == result["disk_intersections"]["algebraic"]


def compare_support(support, peer):
    assert support["side_lengths"] == peer["side_lengths"]
    for convention in CONVENTIONS:
        assert support[f"{convention}_interior_faces"] == peer[f"interior_faces_{convention}"]
        assert support[f"{convention}_side_neighbor_faces"] == peer[f"exterior_faces_{convention}"]
    for region, marks in support["marks_by_region"].items():
        assert marks == peer[f"{region}_mark_rows"]
        assert support["closed_intervals_by_region"][region] == [
            name for name, row in peer["closed_lower_attaching_intervals_by_region"].items()
            if row["region"] == region
        ]


def compare_producer(result):
    word = read(WORD)
    assert word["success"]
    for key in ("ordered_components", "retained_movie_context", "handle_framings"):
        assert result[key] == word[key], key
    certificate = word["certificate"]
    assert certificate["moves"] == [["pure RIII", result["forward_face_raw"]]]
    assert certificate["component_map"] == [[i, 1] for i in range(4)]
    step, = certificate["replay_steps"]
    assert step["inverse_face_recovers_exact_joint_chart"]
    before = result["levels"][0]
    before_link = reader.diagram(before["normalized_chart"])
    arrows, signs = arrow_map(before_link), crossing_signs(before_link)
    expected_signs = [[c, signs[c]] for c, _ in result["forward_face_normalized"]]
    assert step["crossing_signs_before"] == step["crossing_signs_after"] == expected_signs
    for convention in CONVENTIONS:
        assert step[f"support_face_{convention}"] == result[f"forward_face_{convention}"]
        assert step[f"inverse_face_{convention}"] == result[f"inverse_face_{convention}"]
        for key, prefix in (("strands", ""), ("inverse_strands", "inverse_")):
            assert sorted(step[f"{prefix}strand_correspondences_{convention}"], key=lambda row: row["before"]) == sorted(
                result[key][convention], key=lambda row: row["before"])
        assert step[f"exterior_germs_{convention}"] == [
            dict(exterior_dart=row["exterior_dart"], before_incidence=row["before_inside_germ"],
                 after_incidence=row["after_inside_germ"], signed_arrow_at_exterior_dart=arrows[tuple(row["exterior_dart"])])
            for row in result["exterior_germs"]
        ]
    for i, (level, peer) in enumerate(zip(result["levels"], certificate["levels"], strict=True)):
        compare_charts_and_material(result, level, peer, result["closed_lower_attaching_intervals"][i])
        assert level["signed_invariants"] == peer["signed_data"]
        assert peer["darts"] == 292 and peer["faces"] == 75
        projection = peer["pure_projection"]
        assert projection["saved_move_index"] == result["pure_stage_indices"][i]
        assert projection["matched_both_arrows"]
        for convention in CONVENTIONS:
            assert projection[f"stage_to_{convention}_chart"] == level[f"stage_to_{convention}_chart"]
            assert projection[f"projected_{convention}_directed_twins"] == result["projected_directed_twins"][i][convention]
            assert sorted(cycle(map(tuple, face)) for face in peer[f"face_cycles_{convention}"]) == [
                tuple(map(tuple, face)) for face in result["face_cycles"][i][convention]]
    compare_support(result["support_contacts"][0], certificate["levels"][0])
    support = certificate["levels"][1]["next_pure_support"]
    assert support["executed"] is False and result["static_next_support"]["saved_stage_index"] == support["saved_move_index"]
    compare_support(result["static_next_support"], support)
    return dict(word_sha256=digest(WORD), all_joint_and_pure_darts_and_ordered_arrows_match=True,
                both_faces_all_exterior_germs_and_nine_directed_pieces_match=True,
                all_named_rows_both_closed_intervals_and_static_next_support_match=True)


def rim_sites(contact, convention):
    """Read the order of names and coincidences in coordinate from the face dart."""
    report = []
    for (edge,) in contact["side_subedges"]:
        d, e = edge[convention], edge[f"mate_{convention}"]
        sites = {}
        for row in contact["marks_by_region"]["boundary"]:
            dart = row[f"dart_{convention}"]
            if dart in (d, e):
                t = Fraction(*row["fraction_from_dart_to_mate"])
                sites.setdefault(t if dart == d else 1 - t, []).append(row["mark"])
        report.append(dict(directed_edge=[d, e], sites_from_first_dart=[
            dict(t=[t.numerator, t.denominator], reverse_t=[t.denominator - t.numerator, t.denominator],
                 names=sorted(names)) for t, names in sorted(sites.items())
        ]))
    return report


def compare_material(result):
    peer = read(MATERIAL)
    context = result["retained_movie_context"]
    for key in ("band_data", "interstage_moves", "signed_endpoint_map", "cap_closure_order"):
        assert peer["retained_movie_context"][key] == context[key]
    assert peer["ordered_components"] == result["ordered_components"]
    assert peer["disk_boundary"] == "I1 continuing to U2"
    for i, (level, compared) in enumerate(zip(result["levels"], peer["levels"], strict=True)):
        compare_charts_and_material(result, level, compared, result["closed_lower_attaching_intervals"][i])
        assert level["signed_invariants"] == compared["signed_invariants"]
        assert compared["stage_1_index"] == result["pure_stage_indices"][i]
        assert compared["pure_projection"]["matched_both_arrows"]
        assert sorted(compared["coincidences"]) == [["Pminus", "disk-5"], ["Rminus", "disk-2"]]
    old_contact, new_contact = result["support_contacts"]
    next_support = result["static_next_support"]
    arrows = arrow_map(reader.diagram(result["levels"][0]["normalized_chart"]))
    for convention in CONVENTIONS:
        assert peer["faces"][convention]["forward"] == result[f"forward_face_{convention}"]
        assert peer["faces"][convention]["inverse_face_cycle"] == result[f"inverse_face_{convention}"]
        for key, other_key in (("strands", "forward_strands"), ("inverse_strands", "inverse_strands")):
            assert sorted(result[key][convention], key=lambda row: row["before"]) == sorted(
                peer[other_key][convention], key=lambda row: row["before"])
        for level, compared in zip(result["levels"], peer["levels"], strict=True):
            assert level[f"stage_to_{convention}_chart"] == compared["pure_projection"][f"stage_to_{convention}_chart"]
        for direction, ends in (("forward", ("before", "after")), ("inverse", ("after", "before"))):
            expected_germs = [
                dict(fixed_exterior_dart=row["exterior_dart"], before_mate=row[f"{ends[0]}_inside_germ"],
                     after_mate=row[f"{ends[1]}_inside_germ"], arrow=arrows[tuple(row["exterior_dart"])])
                for row in result["exterior_germs"]
            ]
            assert peer[f"{direction}_exterior_germs"][convention] == expected_germs
        old_faces = peer["incoming_support"][convention]
        assert old_faces["directed_rim_sites"] == rim_sites(old_contact, convention)
        assert peer["inverse_rim_sites"][convention] == rim_sites(new_contact, convention)
        after = peer["next_saved_support"][convention]
        assert not after["literal_face"] and after["side_lengths"] == next_support["side_lengths"]
        for region, side in (("interior", "interior"), ("exterior", "side_neighbor")):
            assert sorted(cycle(map(tuple, row["face"])) for row in after[f"{region}_faces"]) == [
                tuple(map(tuple, face)) for face in next_support[f"{convention}_{side}_faces"]]
    assert peer["next_saved_support"]["stage_1_index"] == next_support["saved_stage_index"]
    assert peer["next_saved_support"]["executed"] is False
    assert peer["closed_interval_endpoints_with_named_contact"] == [
        dict(foot="foot-2", convention=convention, mark="Lminus", endpoint="upper",
             joint_coordinate=[1, 2], pure_coordinate=[7, 12]) for convention in CONVENTIONS
    ]
    compared = [peer[key] for key in ("levels", "forward_strands", "inverse_strands")]
    data = json.dumps(compared, sort_keys=True, separators=(",", ":"))
    return dict(compared_levels_and_strands_sha256=sha256(data.encode()).hexdigest(),
                all_21_rows_orders_and_seven_signed_punctures_match=True,
                both_closed_intervals_and_foot_2_endpoint_contact_match=True,
                both_joint_and_pure_signed_charts_and_next_static_support_match=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    modes = parser.add_mutually_exclusive_group()
    modes.add_argument("--first-only", action="store_true")
    modes.add_argument("--producer-only", action="store_true")
    args = parser.parse_args()
    result = replay_independently()
    if not args.first_only:
        assert result == read(HERE / "first.json")
        result["producer_comparison"] = compare_producer(result)
        if not args.producer_only:
            result["material_comparison"] = compare_material(result)
    print(json.dumps(result, separators=(",", ":")))


if __name__ == "__main__":
    main()
