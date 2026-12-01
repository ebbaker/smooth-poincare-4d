#!/usr/bin/env python3
"""Reconstruct the first signed move-16 support change from frozen old inputs."""

import argparse
from fractions import Fraction
from importlib.metadata import version
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REQUEST = BASE.parents[2] / "research-progress/handoffs/REQUEST_SSR_E03_MOVE16_INTERIOR_20261130.md"
PRIOR = runpy.run_path(str(BASE / "row1_move15_check/replay.py"))
MOVES, REGION, reader, simplify = (PRIOR[k] for k in ("MOVES", "REGION", "reader", "simplify"))
read, digest, label, cycle, canonical = (PRIOR[k] for k in ("read", "digest", "label", "cycle", "canonical"))
rename, edge_map, arrow_map, crossing_signs, invariants, compare_chart = (
    PRIOR[k] for k in ("rename", "edge_map", "arrow_map", "crossing_signs", "invariants", "compare_chart")
)
INPUTS = {
    "row1_move15_faces/word.json": "93e757f2d937b5f74e8a27cc3791a55f0334fabab94ae3ec6b6f5ce75737bd61",
    "row1_move15_check/receipt.json": "de6b26a9a4e86bf9fc50d78dcbbd7a1ea6767b8a83a84cb4887e33f694e3cf35",
    "row1_move15_marks/receipt.json": "ed090b4dc688067f25b9527d245bcbff0868325d85c1c2cee3d46c05df6acc88",
    **{path: value for path, value in PRIOR["INPUTS"].items()
       if "stage_" in path or "arm_a" in path},
}
FACE = ((6, 2), (15, 2), (18, 3))
COMPONENTS = ["I0", "I1", "m", "gamma_u"]
STAGE_INDEX = 14


def raw_cycle(face, offsets):
    return cycle(rename(d, offsets, True) for d in face)


def signed_darts(link, offsets):
    """Record all darts, twin incidences and signed component entries in both views."""
    edges, arrows = edge_map(link), arrow_map(link)
    return {
        "normalized": sorted((d, mate, arrows[d]) for d, mate in edges.items()),
        "raw": sorted((rename(d, offsets, True), rename(mate, offsets, True), arrows[d])
                      for d, mate in edges.items()),
    }


def site_rows(level, darts, intervals):
    marks = [row["mark"] for row in level["marks"] if tuple(row["dart_normalized"]) in darts]
    feet = sorted(name for name, rows in intervals.items()
                  if any(tuple(piece["directed_joint_edge"][0]) in darts
                         for piece in rows["normalized"]))
    return {"marks": marks, "closed_intervals": feet}


def inventory(link, offsets, sides, level, intervals, pure_labels):
    """Traverse the interior dual graph and audit each whole-edge external incidence."""
    faces, inside, collar = REGION["face_region"](link, sides)
    report = REGION["support_report"](link, sides, inside, collar, offsets, None)
    edges, arrows, signs = edge_map(link), arrow_map(link), crossing_signs(link)
    face_at = {dart: face for face in faces for dart in face}
    rim = {label(d) for side in sides for d in side}
    reverse_rim = {edges[d] for d in rim}
    for dart, face in face_at.items():
        opposite = face_at[edges[dart]]
        if (face in inside) != (opposite in inside):
            assert dart in rim | reverse_rim
    assert collar == {face_at[edges[d]] for d in rim}
    assert all(face_at[d] in inside for d in rim)

    legal_triangles = {cycle(map(label, f)) for f in simplify.possible_type_III_moves(link)}
    report.update(
        rim_incidences=[
            [
                {"edge_normalized": [d, edges[d]],
                 "edge_raw": [rename(d, offsets, True), rename(edges[d], offsets, True)],
                 "interior_face_normalized": face_at[d],
                 "interior_face_raw": raw_cycle(face_at[d], offsets),
                 "collar_face_normalized": face_at[edges[d]],
                 "collar_face_raw": raw_cycle(face_at[edges[d]], offsets)}
                for d in map(label, side)
            ]
            for side in sides
        ],
        short_faces=[],
        material={
            "rim": site_rows(level, rim | reverse_rim, intervals),
            **{region: site_rows(level, {d for face in group for dart in face
                                        for d in (dart, edges[dart])} - rim - reverse_rim, intervals)
               for region, group in (("interior", inside), ("whole_edge_collar", collar))},
        },
    )
    for region, group in (("interior", inside), ("whole_edge_collar", collar)):
        for face in sorted(group):
            if len(face) not in (2, 3):
                continue
            corners = {d[0] for d in face}
            heights = [[d[1] % 2, edges[d][1] % 2] for d in face]
            participants = sorted({abs(arrows[d]) - 1 for d in face})
            mixed = bool(corners - pure_labels) and any(i >= 2 for i in participants)
            ii = (len(face) == len(corners) == 2 and sorted(signs[c] for c in corners) == [-1, 1]
                  and sorted(heights) == [[0, 0], [1, 1]])
            report["short_faces"].append(dict(
                region=region, raw_face=raw_cycle(face, offsets), normalized_face=face,
                corner_signs=[signs[d[0]] for d in face], edge_height_parities=heights,
                components=[COMPONENTS[i] for i in participants],
                legal_mixed_III=mixed and face in legal_triangles, legal_mixed_II=mixed and ii,
            ))
    report["eligible_mixed_moves_excluding_births"] = [
        row for row in report["short_faces"] if row["legal_mixed_III"] or row["legal_mixed_II"]
    ]
    return canonical(report)


def describe_move(strands, old_arrows):
    """Identify the three heights, fixed germs and exact directed parameter map."""
    result = {}
    for convention, paths in strands.items():
        records = []
        for path in paths:
            a, b = path["before"][1]
            heights = (a[1] % 2, b[1] % 2)
            height = ("bottom" if heights == (0, 0) else "top" if heights == (1, 1) else "middle")
            after_heights = tuple(d[1] % 2 for d in path["after"][1])
            assert sorted(after_heights) == sorted(heights)
            records.append(dict(path, height=height, component=COMPONENTS[abs(path["signed_component"]) - 1],
                                directed_parameter="t", parameter_read_from_mate="1-t"))
        result[convention] = sorted(records, key=lambda row: ("bottom", "middle", "top").index(row["height"]))
        assert [(r["height"], r["component"]) for r in result[convention]] == [
            ("bottom", "I0"), ("middle", "I0"), ("top", "m")]
        for row in result[convention]:
            for before_dart, after_dart in ((row["before"][0][0], row["after"][0][0]),
                                            (row["before"][-1][-1], row["after"][-1][-1])):
                assert before_dart == after_dart
                assert tuple(before_dart) in old_arrows[convention]
    return result


def exterior_germs(strands, old_arrows):
    return {
        convention: [
            {"exterior_dart": dart, "before_incidence": first, "after_incidence": second,
             "signed_arrow_at_exterior_dart": old_arrows[convention][tuple(dart)]}
            for path in paths
            for dart, first, second in (
                (path["before"][0][0], path["before"][0][1], path["after"][0][1]),
                (path["before"][-1][1], path["before"][-1][0], path["after"][-1][0]),
            )
        ]
        for convention, paths in strands.items()
    }


def movie_context(context, stages, old_a):
    assert len(stages) == 17 and [stage["move"] for stage in stages] == context["interstage_moves"]
    assert [b["spec"] for b in context["band_data"]] == context["bands"] == ["23160407_2_1", "0a05_0_1"]
    assert all(b["half_twists"] == 1 for b in context["band_data"])
    assert context["lower_band_dual_path_in_saved_face_labels"] == [10, 9, 6]
    signed_endpoint = context["signed_endpoint_map"]
    assert signed_endpoint["component_images_and_arrow_multipliers"] == [[0, 1], [1, -1]]
    assert len(signed_endpoint["slot_rotations"]) == 10
    stage_2 = read(BASE / "row1_movie/stage_2.json")["search"]["moves"]
    assert len(stage_2) == 9
    endings = [[step, stage["isolated_components"]] for step, stage in enumerate(stage_2, 1)
               if step in (5, 8, 9)]
    assert endings == context["terminal_stage_2_cap_closures"]
    assert [context["cap_slots"][i] for i in endings[-1][1]] == context["cap_closure_order"]
    assert context["cap_closure_order"] == ["U1", "U2", "U0"]
    arm_a = read(BASE / "row1_move9_corner_search/arm_a.json")
    marks_a = read(BASE / "row1_move9_corner_marks/arm_a.json")
    assert len(arm_a["certificate"]["levels"][-1]["endpoint_normalized"]["crossing_labels"]) == old_a["crossings"]
    old_puncture = old_a["puncture_1"]
    assert any(old_puncture == row for row in marks_a["levels"][-1]["marks"])
    return dict(inherited=context, separate_a=old_a, closing_4_handle=1)


def marked_level(link, offsets, mapping, expected, marks, source):
    signs = {row["mark"]: row["intersection_sign"] for row in source if row["kind"] == "puncture"}
    return canonical(MOVES["record_level"](link, offsets, mapping, STAGE_INDEX + 1, expected,
                                           marks, source, signs))


def replay_independently():
    for path, expected_hash in INPUTS.items():
        assert digest(BASE / path) == expected_hash, path
    old_signed = read(BASE / "row1_move15_check/receipt.json")
    old_word = read(BASE / "row1_move15_faces/word.json")
    old_marks = read(BASE / "row1_move15_marks/receipt.json")
    incoming, raw, material = (old_signed["levels"][-1], old_word["certificate"]["levels"][-1],
                               old_marks["levels"][-1])
    context = old_signed["retained_movie_context"]
    assert context == old_word["retained_movie_context"]
    material_context = old_marks["retained_movie_context"]
    for key in ("band_data", "interstage_moves", "signed_endpoint_map", "cap_closure_order"):
        assert context[key] == material_context[key]
    assert material_context["signed_endpoint_darts_checked"] == 40
    assert material_context["cap_lineage"]["reference_closed_handle_counts"] == [1, 3, 3, 0, 1]
    stages = read(BASE / "row1_movie/stage_1.json")["search"]["moves"]
    lineage = movie_context(context, stages, old_signed["inherited_static_A_comparison"])
    assert stages[15]["move"] == ["RIII", [[10, 3], [2, 2], [4, 1]]]
    assert stages[15]["supporting_faces"] == [stages[15]["move"][1]]
    target = reader.diagram(stages[STAGE_INDEX]["diagram"])
    pure_to_raw = {p: (j, r) for p, j, r in incoming["stage_to_raw_chart"]}
    pure_labels = {j for j, _ in pure_to_raw.values()}

    link = reader.diagram(incoming["normalized_chart"])
    offsets = dict(incoming["raw_to_normalized_slot_rotations"])
    expected = invariants(link)
    assert expected == incoming["signed_invariants"] == raw["signed_data"] == material["signed_invariants"]
    assert old_signed["handle_framings"] == old_word["handle_framings"] == [["m", 3], ["gamma_u", 0], ["gamma_l", 0]]
    intervals = old_signed["closed_lower_attaching_intervals"][-1]
    sources = incoming["marks"]
    marks = {row["mark"]: (tuple(row["dart_normalized"]), Fraction(*row["fraction_from_dart_to_mate"]))
             for row in sources}
    for other in (raw, material):
        compare_chart(link, other["endpoint_raw"], offsets)
        compare_chart(link, other["endpoint_normalized"], {})
        assert other["marks"] == sources
        assert all(rows[k] == other["lower_attaching_intervals"][name][k]
                   for name, rows in intervals.items() for k in ("normalized", "raw"))
    before_darts = signed_darts(link, offsets)
    before_arrows = {key: {d: a for d, _, a in rows} for key, rows in before_darts.items()}
    before_faces = PRIOR["faces"](link, offsets)
    mapping = MOVES["mapped_projection"](link, target, pure_to_raw, offsets)
    pure_before = PRIOR["projected_twins"](link, offsets, mapping)
    assert pure_before == old_signed["projected_directed_twins"][-1]
    before = marked_level(link, offsets, mapping, expected, marks, sources)
    assert before == incoming
    sides, _, _, _ = MOVES["triangle_region"](link, stages[15], mapping)
    entrance = inventory(link, offsets, sides, before, intervals, pure_labels)
    assert entrance["side_lengths"] == [9, 6, 6]
    for key in ("raw_interior_faces", "raw_side_neighbor_faces",
                "normalized_interior_faces", "normalized_side_neighbor_faces"):
        assert entrance[key] == old_signed["static_next_support"][key]

    face = cycle(rename(d, offsets) for d in FACE)
    assert entrance["eligible_mixed_moves_excluding_births"][0]["raw_face"] == [list(d) for d in FACE]
    assert len(entrance["eligible_mixed_moves_excluding_births"]) == 1
    assert face == FACE
    before_signs = crossing_signs(link)
    forward_side = [[reader.dart(reader.labels(link)[c], slot)] for c, slot in face]
    local_before = inventory(link, offsets, forward_side, before, intervals, pure_labels)
    after_offsets, forward, paths, _ = PRIOR["move_triangle"](link, offsets, face)
    assert after_offsets == offsets
    assert before_signs == crossing_signs(link) and [before_signs[c] for c, _ in face] == [1, 1, -1]
    after_darts = signed_darts(link, after_offsets)
    after_arrows = {key: {d: a for d, _, a in rows} for key, rows in after_darts.items()}
    strands = describe_move(paths, before_arrows)
    germs = exterior_germs(strands, before_arrows)
    for convention in strands:
        assert len({tuple(g["exterior_dart"]) for g in germs[convention]}) == 6

    next_marks = PRIOR["transport_marks"](marks, forward)
    next_intervals = PRIOR["transport_intervals"](intervals, forward, offsets, after_offsets)
    assert next_intervals == intervals
    assert all(all(forward[tuple(d)] == tuple(d) for d in part["directed_joint_edge"])
               for rows in intervals.values() for part in rows["normalized"])
    mapping = MOVES["mapped_projection"](link, target, pure_to_raw, after_offsets)
    pure_after = PRIOR["projected_twins"](link, after_offsets, mapping)
    assert len(pure_after["raw"]) == len(pure_after["normalized"]) == 48
    assert pure_after == pure_before
    after = marked_level(link, after_offsets, mapping, expected, next_marks, sources)
    after_faces = PRIOR["faces"](link, after_offsets)
    sides, _, _, _ = MOVES["triangle_region"](link, stages[15], mapping)
    exit_support = inventory(link, after_offsets, sides, after, next_intervals, pure_labels)
    assert exit_support["side_lengths"] == [9, 5, 5]
    assert [(len(x["normalized_interior_faces"]), len(x["normalized_side_neighbor_faces"]))
            for x in (entrance, exit_support)] == [(10, 18), (9, 16)]
    (next_face,) = exit_support["eligible_mixed_moves_excluding_births"]
    assert next_face["region"] == "interior" and next_face["legal_mixed_III"]
    assert next_face["raw_face"] == [[5, 2], [6, 2], [49, 1]]
    assert all(not report["material"]["rim"]["marks"] and not report["material"]["rim"]["closed_intervals"]
               for report in (entrance, exit_support))
    for item in ("cyclic_orders", "ordered_open_intervals", "ordered_pure_arrows"):
        assert before[item] == after[item]
    PRIOR["check_affine_marks"](sources, after["marks"], forward)
    changes = [r["mark"] for r, s in zip(sources, after["marks"], strict=True) if r != s]
    assert changes == ["Lplus", "Rminus", "disk-2", "disk-4"]

    inverse_face, = [cycle(map(label, candidate)) for candidate in simplify.possible_type_III_moves(link)
                     if {d.crossing.label for d in candidate} == {c for c, _ in face}]
    assert inverse_face == raw_cycle(inverse_face, after_offsets) == ((6, 0), (15, 0), (18, 1))
    assert not any([list(d) for d in inverse_face] in exit_support[key]
                   for key in ("normalized_interior_faces", "normalized_side_neighbor_faces"))
    inverse_sides = [[reader.dart(reader.labels(link)[c], slot)] for c, slot in inverse_face]
    local_after = inventory(link, after_offsets, inverse_sides, after, next_intervals, pure_labels)
    restored_offsets, backward, reverse_paths, _ = PRIOR["move_triangle"](link, after_offsets, inverse_face)
    assert restored_offsets == offsets
    assert all(backward[forward[d]] == d for d in before_arrows["normalized"])
    assert signed_darts(link, offsets) == before_darts and PRIOR["faces"](link, offsets) == before_faces
    compare_chart(link, incoming["normalized_chart"], {})
    compare_chart(link, raw["endpoint_raw"], offsets)
    assert crossing_signs(link) == before_signs
    mapping = MOVES["mapped_projection"](link, target, pure_to_raw, offsets)
    assert PRIOR["projected_twins"](link, offsets, mapping) == pure_before
    restored_marks = PRIOR["transport_marks"](next_marks, backward)
    assert restored_marks == marks
    assert PRIOR["transport_intervals"](next_intervals, backward, after_offsets, offsets) == intervals
    PRIOR["check_affine_marks"](after["marks"], sources, backward)
    reverse_strands = describe_move(reverse_paths, after_arrows)
    reverse_germs = exterior_germs(reverse_strands, after_arrows)
    for key in strands:
        assert reverse_strands[key] == [dict(row, before=row["after"], after=row["before"]) for row in strands[key]]
        assert reverse_germs[key] == [dict(g, before_incidence=g["after_incidence"],
                                           after_incidence=g["before_incidence"]) for g in germs[key]]

    return canonical(dict(
        task="SSR-E03bm", date="2026-11-30", timezone="America/New_York",
        intended_author="Edward B. Baker III", assistance="OpenAI Codex",
        requested_dispatch="gpt-6.2-sol/ultra", exact_serving_telemetry="unavailable",
        request_baseline="455500f61110", spherogram=version("spherogram"), snappy=version("snappy"),
        input_sha256=dict(INPUTS, request=digest(REQUEST)), ordered_components=COMPONENTS,
        handle_framings=old_signed["handle_framings"], lineage=lineage,
        forward_face_raw=FACE, forward_face_normalized=face,
        inverse_face_raw=raw_cycle(inverse_face, after_offsets), inverse_face_normalized=inverse_face,
        crossing_signs_of_move={c: before_signs[c] for c, _ in face},
        strands=strands, inverse_strands=reverse_strands, exterior_germs=germs, inverse_exterior_germs=reverse_germs,
        face_cycles=[before_faces, after_faces], signed_darts=[before_darts, after_darts],
        levels=[before, after], projected_directed_twins=[pure_before, pure_after],
        pure_stage_indices=[STAGE_INDEX, STAGE_INDEX], saved_pure_move_16=stages[15]["move"],
        move_16_pure_stage_executed=False, closed_lower_attaching_intervals=[intervals, next_intervals],
        changed_marks=changes, move_support=[local_before, local_after],
        saved_pure_support=[entrance, exit_support], inverse_outside_outgoing_saved_pure_support=True,
        joint_chart_and_material_exact_round_trip=True,
    ))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.parse_args()
    print(json.dumps(replay_independently(), indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
