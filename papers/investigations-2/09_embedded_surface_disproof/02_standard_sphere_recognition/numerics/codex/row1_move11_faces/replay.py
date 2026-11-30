"""SSR-E03aw. Replay the prescribed mixed III and the exposed negative RI."""

from fractions import Fraction
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
MOVE10 = runpy.run_path(str(BASE / "row1_move10_faces/search.py"))
PRIOR = MOVE10["PRIOR"]
raw = MOVE10["raw"]
show, pack, digest, cycle_key, neighborhood = (
    MOVE10[key] for key in ("show", "pack", "digest", "cycle_key", "neighborhood")
)
emit, invariants = (PRIOR[key] for key in ("emit", "invariants"))
MARKS = runpy.run_path(str(BASE / "row1_move7_marks/replay.py"))
MATERIAL = runpy.run_path(str(BASE / "row1_move8_marks/replay.py"))
REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE11_20261130.md"
INPUTS = {
    REQUEST: "7ad96d5a83a5bd8f961cc2e546d0240e8d0c1acccc4137ef5ce1263d8faf9276",
    "row1_move10_faces/word.json": "68856b0654f57784ac620d5267ec325909c0cc9e3f4f6fa4d704817d8e9c9448",
    "row1_move10_check/receipt.json": "e6792750972a4d0d19dd37b5cf35d7c33d103f6c18f35c9d4fcabca0e2de1ef0",
    "row1_move10_marks/receipt.json": "3c241ef233413515245f1f996c6124f59d58a51715cd8d9141b7b44aeb27d080",
    "row1_movie/stage_1.json": "af35b3abf265d7931dd1b65b21033444e5a32b6dadfd0fbb295d71b5005b726f",
    "row1_movie/stage_2.json": "dccdff45f69396cf5ff58a24ecf2fc833f83b72af1302b88afe95c354c697a9f",
    "row1_move5_feet/receipt.json": "bfab4a753c0f9e07f18ed24b48f98560eb64552311fa7211461ebeb6eae96f0d",
    "row1_belts/receipt.json": "f7c9cdc5cb995ed2b5d0a55bdcd2058ddd04ad8cd783e67262c9ca775217e953",
    "row1_move9_corner_search/arm_a.json": "dd98780da4329f1d2da4c654841a1137a30458cc32162eda5ed502ca8537a170",
    "row1_move9_corner_marks/arm_a.json": "75ca335f131ec2cdfb72a2e9a44745112c7d0502b4ef4a663e44e58c6aa9692a",
}
DEPENDENCIES = (
    "row1_move10_faces/search.py", "row1_move9_faces/search.py", "row1_move8_faces/replay.py",
    "row1_move7_faces/search.py", "row1_move4_faces/search.py", "row1_move3_search/search.py",
    "row1_move7_marks/replay.py", "row1_move8_marks/replay.py",
)
FIRST_FACE = pack(((0, 1), (20, 0), (60, 2)))
CURL = pack(((0, 1),))[0]
COEFFICIENTS = [3, 0]
FRAMINGS = [["m", 3], ["gamma_u", 0], ["gamma_l", 0]]


def fixed_inputs():
    for filename, expected in INPUTS.items():
        assert digest(BASE / filename) == expected, filename
    production = raw.read(BASE / "row1_move10_faces/word.json")["certificate"]["levels"][-1]
    independent = raw.read(BASE / "row1_move10_check/receipt.json")
    material = raw.read(BASE / "row1_move10_marks/receipt.json")
    source = material["levels"][-1]
    assert independent["exact_production_chart_agreement"]
    assert material["exact_production_chart_and_material_agreement"]
    assert material["production_word_sha256"] == INPUTS["row1_move10_faces/word.json"]
    assert raw.initial(production["endpoint_normalized"]) == raw.initial(independent["levels"][-1]["normalized_chart"])
    assert source["marks"] == production["marks"] == independent["levels"][-1]["marks"]
    assert len(source["marks"]) == 21 and len(source["lower_attaching_intervals"]) == 2
    MOVE10["mark_at"](source["marks"], "Rplus", [4, 3], [13, 2], [2, 3])
    MOVE10["mark_at"](source["marks"], "disk-1", [25, 3], [35, 0], [2, 3])
    stages = raw.read(BASE / "row1_movie/stage_1.json")["search"]["moves"]
    labels = {old: full for old, full, _ in production["pure_projection"]["stage_to_raw_chart"]}
    assert stages[10]["move"] == ["RI", 7, [7]] and labels[7] == CURL // 4
    assert stages[11]["move"] == ["RIII", [[1, 1], [4, 0], [3, 1]]]
    feet = raw.read(BASE / "row1_move5_feet/receipt.json")
    inverse_feet = feet["inverse_levels_17_through_5"]
    context = material["retained_movie_context"]
    assert len(stages) == 17 and context["interstage_moves"] == [s["move"] for s in stages]
    assert context["bands"] == ["23160407_2_1", "0a05_0_1"]
    assert context["cap_closure_order"] == ["U1", "U2", "U0"]
    stage_2 = raw.read(BASE / "row1_movie/stage_2.json")["search"]["moves"]
    closures = []
    for number, step in enumerate(stage_2, 1):
        isolated = step["isolated_components"]
        if isolated and (not closures or isolated != closures[-1][1]):
            closures.append([number, isolated])
    assert closures == context["terminal_stage_2_cap_closures"] == [[5, [1]], [8, [1, 2]], [9, [1, 2, 0]]]
    assert context["signed_endpoint_map"] == feet["signed_endpoint_map"]
    assert context["inverse_III_13_foot_2"] == {
        "choice": feet["first_underdetermination_with_exterior_convention"],
        "level_12": inverse_feet["12"][1], "level_13": inverse_feet["13"][1],
    }
    lower = raw.read(BASE / "row1_belts/receipt.json")["lower_saddle"]
    assert material["lower_geometry_reference"]["saddle_circle_below_band"]["local_framing"] == lower["local_circle_framing"] == 0
    assert source["attaching_coefficients"] == COEFFICIENTS
    return production, source, labels, stages, inverse_feet


def projection(chart, labels, stage, index):
    """Compare the pure twin, arrow and oriented cycles in both slot conventions."""
    pure_twins, pure_arrows = raw.initial(stage)
    kept = {4 * labels[label] for label in stage["crossing_labels"]}
    charts, _ = MOVE10["chart_views"](*chart)
    report = {"saved_move_index": index,
              "saved_chart": f"row1_movie/stage_1.json:search.moves[{index}].diagram",
              "checked_darts": len(pure_twins), "checked_darts_per_convention": len(pure_twins),
              "matched_both_arrows": True}
    for convention, (twins, arrows) in charts.items():
        mapping = {}
        for dart in pure_twins:
            label, slot = divmod(raw.normalized_slot(pure_arrows, dart), 4)
            mapping[dart] = raw.normalized_slot(arrows, 4 * labels[label] + slot)
        assert set(mapping.values()) == {d for base in kept for d in range(base, base + 4)}
        for dart, mate in sorted(pure_twins.items()):
            path, terminal = raw.side(twins, mapping[dart], kept)
            assert terminal == mapping[mate]
            assert all(arrows[d] == pure_arrows[dart] for d in path)
            assert arrows[terminal] == pure_arrows[mate]
        cycles = zip(stage["component_entries_by_live_slot"], emit(twins, arrows)["component_entries_by_live_slot"])
        for saved, full in cycles:
            surviving = tuple(d for d in pack(full) if d & ~3 in kept)
            assert cycle_key(surviving) == cycle_key(tuple(mapping[d] for d in pack(saved)))
        report[f"stage_to_{convention}_chart"] = [
            [label, labels[label], mapping[4 * label] % 4] for label in sorted(stage["crossing_labels"])
        ]
        report[f"projected_{convention}_directed_twins"] = [
            [raw.display(d), *show((mapping[d], mapping[e])), pure_arrows[d]]
            for d, e in sorted(pure_twins.items())
        ]
    return report


def verify_feet(charts, projected, feet, paths):
    for saved, path in zip(feet, paths, strict=True):
        assert [saved["dart"], saved["mate"]] == path["pure_dart_then_pure_mate"]
        assert Fraction(saved["normalized_subedge_position"]) == Fraction(*path["fraction_along_pure_edge_from_named_dart"])
        for convention, (mates, _) in charts.items():
            labels = {pure: 4 * full + shift for pure, full, shift
                      in projected[f"stage_to_{convention}_chart"]}
            start, finish = (raw.rotate(labels[c], i) for c, i in (saved["dart"], saved["mate"]))
            subedges, end = raw.side(mates, start, {base & ~3 for base in labels.values()})
            assert end == finish
            assert [show((d, mates[d])) for d in subedges] == path[f"{convention}_joint_subedges_printed_order"]


def level(chart, inherited, labels, stages, index, move, points, feet):
    twins, arrows = chart
    slots = MOVE10["rotations"](arrows)
    charts, _ = MOVE10["chart_views"](*chart)
    raw.check_arrows(twins, arrows)
    raw.state_key(twins, arrows, {4 * labels[c] for c in stages[index]["diagram"]["crossing_labels"]})
    raw_faces = tuple(raw.walk_faces(twins))
    normalized = charts["normalized"]
    normal_faces = tuple(raw.walk_faces(normalized[0]))
    crossings = len(twins) // 4
    assert len(raw_faces) == crossings + 2
    assert {cycle_key(tuple(slots[d] for d in f)) for f in raw_faces} == {cycle_key(f) for f in normal_faces}
    endpoints = {f"endpoint_{c}": emit(*view) for c, view in charts.items()}
    assert all(raw.initial(endpoints[f"endpoint_{c}"]) == view for c, view in charts.items())
    for convention, (mates, directions) in charts.items():
        for attaching in inherited["lower_attaching_intervals"].values():
            for part in attaching[convention]:
                d, e = pack(part["directed_joint_edge"])
                assert mates[d] == e and directions[d] == -1
    metadata = {row["mark"]: {k: row[k] for k in ("kind", "signed_component", "intersection_sign") if k in row}
                for row in inherited["marks"]}
    material = MATERIAL["checked_report"](MARKS, vars(raw), chart, points, metadata, move,
                                          inherited, inherited["marks"])
    assert material["marks"] == inherited["marks"] and not material["changed_mark_rows"]
    projected = projection(chart, labels, stages[index]["diagram"], index)
    verify_feet(charts, projected, feet, inherited["lower_foot_paths"])
    return {
        **material, **endpoints, "darts": len(twins), "faces": len(raw_faces),
        "face_cycles_raw": [show(f) for f in raw_faces], "face_cycles_normalized": [show(f) for f in normal_faces],
        "signed_data": invariants(arrows), "attaching_coefficients": COEFFICIENTS,
        "lower_foot_paths": inherited["lower_foot_paths"],
        "lower_attaching_intervals": inherited["lower_attaching_intervals"],
        "pure_projection": projected,
    }


def local_support(chart, sides, marks):
    twins, arrows = chart
    record = MOVE10["support_record"](twins, arrows, sides, marks)
    inner, outer, boundary = neighborhood(twins, sides)
    slots = MOVE10["rotations"](arrows)
    interior_edges = {d for f in inner for x in f for d in (x, twins[x])} - boundary
    # Only the immediate exterior faces share a full rim subedge.
    exterior_edges = {d for f in outer for x in f for d in (x, twins[x])} - boundary
    for kind, edges in (("boundary", boundary), ("interior", interior_edges),
                        ("exterior_collar", exterior_edges)):
        rows = [r for r in marks if pack((r["dart_raw"],))[0] in edges]
        if kind != "exterior_collar":
            assert [r["mark"] for r in rows] == record[f"{kind}_marks"]
        record[f"{kind}_mark_rows"] = rows
    record["short_face_tests"] = []
    for scope, faces in (("interior", inner), ("exterior", outer)):
        for face in faces:
            if len(face) > 3:
                continue
            record["short_face_tests"].append({
                "region": scope,
                "face_raw": show(face),
                "face_normalized": show(slots[d] for d in face),
                "signs": [raw.crossing_sign(arrows, d & ~3) for d in face],
                "height_parities": [d & 1 for d in face],
                "deletion_or_flip_legal": len(face) == 1
                or PRIOR["admissible_deletion"](twins, arrows, face) or raw.normalize_triangle(face) is not None,
            })
    return record


def mixed_triangle(before):
    twins, arrows = before
    face = raw.normalize_triangle(FIRST_FACE)
    after = raw.type_three(twins, arrows, face)
    middle, new_arrows = after
    inverse = tuple(raw.rotate(d, 2) for d in FIRST_FACE)
    assert cycle_key(inverse) in {cycle_key(f) for f in raw.walk_faces(middle)}
    assert raw.type_three(*after, raw.normalize_triangle(inverse)) == before
    germs, strands = MARKS["triangle_map"](vars(raw), face, before, after)
    slots = MOVE10["rotations"](arrows)
    assert all(raw.crossing_sign(arrows, d) == raw.crossing_sign(new_arrows, d)
               for d in twins if d % 4 == 0)
    report = {
        "kind": "mixed RIII", "face_raw": show(FIRST_FACE),
        "face_normalized": show(slots[d] for d in FIRST_FACE),
        "inverse_face_raw": show(inverse), "inverse_restores_all_darts_and_arrows": True,
        "crossing_signs": [[d // 4, raw.crossing_sign(arrows, d & ~3)] for d in FIRST_FACE],
        "strand_boundary_germs_and_central_subedges": strands,
    }
    return after, germs, report


def delete_curl(before):
    twins, arrows = before
    local = set(range(CURL & ~3, (CURL & ~3) + 4))
    assert (CURL,) in tuple(raw.walk_faces(twins)) and twins[CURL] == CURL ^ 3
    assert {abs(arrows[d]) for d in local} == {2} and raw.crossing_sign(arrows, CURL & ~3) == -1
    stubs = {twins[d] for d in local} - local
    assert len(stubs) == 2
    start, = (d for d in stubs if arrows[d] > 0)
    path, finish = raw.side(twins, start, {d & ~3 for d in twins if d not in local})
    assert set((start, finish)) == stubs and len(path) == 3
    assert all(arrows[d] == arrows[start] for d in path)
    joined = {d: e for d, e in twins.items() if d not in local and e not in local}
    raw.connect(joined, start, finish)
    after = joined, {d: arrows[d] for d in joined}
    recovered = joined.copy()
    for d in path:
        raw.connect(recovered, d, twins[d])
    assert recovered == twins and (after[1] | {d: arrows[d] for d in local}) == arrows
    slots = MOVE10["rotations"](arrows)
    new_slots = MOVE10["rotations"](after[1])
    raw_edges = [show((d, twins[d])) for d in path]
    normalized_edges = [show((slots[d], slots[twins[d]])) for d in path]
    report = {
        "kind": "pure RI", "saved_move_stage_crossing": 7, "removed_crossing": 0,
        "face_raw": show((CURL,)), "face_normalized": show((slots[CURL],)),
        "component": "I1", "sign": -1,
        "inverse_restores_all_darts_and_arrows": True,
        "removed_local_arrows_raw": [[raw.display(d), arrows[d]] for d in sorted(local)],
        "path_before_raw": raw_edges, "joined_edge_raw": show((start, finish)),
        "path_before_normalized": normalized_edges, "joined_edge_normalized": show((new_slots[start], new_slots[finish])),
        "joined_coordinate_for_old_segment_j": "(j + t) / 3, j = 0, 1, 2 in the shown direction",
        "joined_coordinate_in_reverse": "Use the complementary coordinate and reversed segment order",
    }
    return after, path, report


def verify_point_transport(before, after, old_points, mapping):
    """For this input all signed points and attaching intervals lie off the moved edges."""
    before_charts, before_slots = MOVE10["chart_views"](*before)
    after_charts, after_slots = MOVE10["chart_views"](*after)
    old_twin, old_arrows = before_charts["raw"]
    new_twin, new_arrows = after_charts["raw"]
    for d, e, t in old_points["raw"].values():
        assert (mapping.get(d, d), mapping.get(e, e)) == (d, e)
        assert old_twin[d] == new_twin[d] == e and old_arrows[d] == new_arrows[d]
        assert 0 < Fraction(t) < 1
        assert (before_slots[d], before_slots[e]) == (after_slots[d], after_slots[e])


def next_support(chart, labels, stages, marks):
    step = stages[11]["move"]
    saved_twins, saved_arrows = raw.initial(stages[10]["diagram"], labels)
    kept = {d & ~3 for d in saved_twins}
    norm_corners = tuple(raw.normalized_slot(saved_arrows, 4 * labels[c] + i) for c, i in step[1])
    sides = raw.support_sides(*chart, kept, norm_corners)
    record = local_support(chart, sides, marks)
    assert record["side_lengths"] == [5, 3, 3]
    assert record["boundary_marks"] == ["disk-3"] and record["interior_marks"] == ["disk-6"]
    return record | {"saved_move_index": 11, "saved_pure_move": step,
                     "corners_raw": [side[0] for side in record["side_subedges_raw"]],
                     "corners_normalized": show(norm_corners),
                     "literal_support_present": False, "executed": False}


def replay():
    source_level, inherited, labels, stages, feet = fixed_inputs()
    source = raw.initial(source_level["endpoint_raw"])
    points = {key: MATERIAL["coordinates"](inherited, key) for key in ("raw", "normalized")}
    start_level = level(source, inherited, labels, stages, 9, None, points, feet["10"])
    assert start_level["endpoint_normalized"] == source_level["endpoint_normalized"]
    ref, ref_arrows = raw.initial(stages[9]["diagram"], labels)
    pure, = (f for f in raw.walk_faces(ref) if len(f) == 1 and f[0] // 4 == CURL // 4)
    assert raw.normalized_slot(ref_arrows, pure[0]) == raw.normalized_slot(source[1], CURL)
    pure_bases = {d & ~3 for d in ref}
    path, end = raw.side(source[0], CURL, pure_bases)
    assert show(path) == [[0, 1], [60, 1], [20, 0]]
    assert end == CURL ^ 3
    start_level["curl_support"] = local_support(source, [path], start_level["marks"])
    first_support = start_level["curl_support"]
    inherited_support = source_level["next_pure_support"]
    assert all(first_support[key] == inherited_support[key] for key in inherited_support if key in first_support)
    assert show(FIRST_FACE) in first_support["interior_faces_raw"]
    assert first_support["mixed_bigons"][0]["crossing_signs"] == [1, 1]
    assert not first_support["mixed_bigons"][0]["deletion_permitted"]

    middle, germs, triangle = mixed_triangle(source)
    verify_point_transport(source, middle, points, germs)
    for intervals in inherited["lower_attaching_intervals"].values():
        for part in intervals["raw"]:
            assert all(germs.get(d, d) == d for d in pack(part["directed_joint_edge"]))
    middle_level = level(middle, inherited, labels, stages, 9, triangle["kind"], points, feet["10"])
    rim, end = raw.side(middle[0], CURL, pure_bases)
    middle_level["curl_support"] = local_support(middle, [rim], middle_level["marks"])
    success = rim == [CURL] and end == CURL ^ 3 and (CURL,) in tuple(raw.walk_faces(middle[0]))
    levels, steps = [start_level, middle_level], [triangle]
    if success:
        assert not middle_level["curl_support"]["boundary_marks"] and not middle_level["curl_support"]["interior_marks"]
        final, deleted_path, curl = delete_curl(middle)
        affected = set(deleted_path) | {middle[0][d] for d in deleted_path}
        assert all(d not in affected and e not in affected for d, e, _ in points["raw"].values())
        for intervals in inherited["lower_attaching_intervals"].values():
            for part in intervals["raw"]:
                assert affected.isdisjoint(pack(part["directed_joint_edge"]))
        verify_point_transport(middle, final, points, {})
        final_level = level(final, inherited, labels, stages, 10, curl["kind"], points, feet["11"])
        final_level["next_pure_support"] = next_support(final, labels, stages, final_level["marks"])
        levels.append(final_level)
        steps.append(curl)
    assert [entry["signed_data"]["self_writhes"] for entry in levels] == [[2, -1, 3, 0]] * 2 + ([[2, 0, 3, 0]] if success else [])
    assert all(entry["signed_data"]["linking_matrix"] == source_level["signed_data"]["linking_matrix"]
               for entry in levels)
    comparison_a = raw.read(BASE / "row1_move9_corner_search/arm_a.json")["certificate"]["levels"][-1]
    a_marks = raw.read(BASE / "row1_move9_corner_marks/arm_a.json")["levels"][-1]["marks"]
    MOVE10["mark_at"](a_marks, "disk-1", [39, 1], [25, 1], [2, 3])
    return {
        "task": "SSR-E03aw", "date": "2026-11-30", "timezone": "America/New_York",
        "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
        "request_baseline": "06ad1b07554fdf4cbf56ec6002a2b23ca4112271", "input_sha256": INPUTS,
        "replay_dependencies_sha256": {name: digest(BASE / name) for name in DEPENDENCIES},
        "source_sha256": digest(Path(__file__)), "ordered_components": MOVE10["COMPONENTS"],
        "handle_framings": FRAMINGS,
        "success": success, "forward_operation_limit": 2, "initial_charts": 1,
        "static_A_comparison": {"crossings": comparison_a["crossings"],
                                "puncture_1": next(r for r in a_marks if r["mark"] == "disk-1"),
                                "stage_1_move_index": 8},
        "certificate": {"moves": [[step["kind"], step["face_raw"]] for step in steps],
                        "replay_steps": steps, "levels": levels},
    }


if __name__ == "__main__":
    print(json.dumps(replay(), indent=1))
