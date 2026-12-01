"""SSR-E03bi, one literal type III on the marked B chart."""

from fractions import Fraction
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
PRIOR = runpy.run_path(str(BASE / "row1_move11_faces/replay.py"))
raw = PRIOR["raw"]
show, pack, digest, cycle_key, neighborhood = (
    PRIOR[key] for key in ("show", "pack", "digest", "cycle_key", "neighborhood")
)
MARKS = PRIOR["MARKS"]
MATERIAL = PRIOR["MATERIAL"]
chart_views = PRIOR["MOVE10"]["chart_views"]
REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE15_20261130.md"
INPUTS = {
    "row1_move14_faces/word.json": "cbcd8da71af8d58b813a3009cac6b56b1f7d771511dbefabc60592f4c1e755fe",
    "row1_move14_check/receipt.json": "877b6abb2922a3c7979fdb61f227fec1fccc539e0298244ded7654362afc8a2f",
    "row1_move14_marks/receipt.json": "236d9cdca874cfc3b5308e48e698c9dfc39a8af7f668f14971a0e87704fedd23",
    REQUEST: "d79f0f77465a7f0bd6a036bfb02dbdff1c2b63173e232fab0dc8361645bcff2a",
    **{name: value for name, value in PRIOR["INPUTS"].items()
       if name.startswith(("row1_movie/", "row1_move5_feet/", "row1_move9_corner_"))},
}
FACE = [[6, 2], [33, 2], [11, 3]]
PREVIOUS = "0e13b02f16fa"
MOVE_KIND = "pure RIII"


def fixed_inputs():
    for name, expected in INPUTS.items():
        assert digest(BASE / name) == expected, name
    word, signed, material = (raw.read(BASE / name) for name in tuple(INPUTS)[:3])
    start = word["certificate"]["levels"][-1]
    inherited = material["levels"][-1]
    for convention in ("raw", "normalized"):
        field = f"endpoint_{convention}"
        assert raw.initial(start[field]) == raw.initial(inherited[field])
    assert raw.initial(start["endpoint_normalized"]) == raw.initial(signed["levels"][-1]["normalized_chart"])
    assert start["marks"] == inherited["marks"] == signed["levels"][-1]["marks"]
    assert start["lower_attaching_intervals"] == inherited["lower_attaching_intervals"]
    assert word["success"] and signed["exact_production_chart_face_strand_arrow_and_inverse_agreement"]
    assert material["exact_round_trip_of_all_21_rows_and_both_closed_attaching_intervals"]
    assert word["retained_movie_context"] == material["retained_movie_context"]
    assert start["next_pure_support"]["corners_raw"] == FACE
    assert start["next_pure_support"]["literal_support_present"]
    assert start["pure_projection"]["saved_move_index"] == 13
    stages = raw.read(BASE / "row1_movie/stage_1.json")["search"]["moves"]
    assert len(stages) == 17
    assert all(len(stages[i]["diagram"]["component_entries_by_live_slot"]) == 2 for i in (13, 14))
    context = material["retained_movie_context"]
    assert context["interstage_moves"] == [row["move"] for row in stages]
    caps = raw.read(BASE / "row1_movie/stage_2.json")["search"]["moves"]
    assert [caps[index - 1]["isolated_components"] for index in (5, 8, 9)] == [[1], [1, 2], [1, 2, 0]]
    feet = raw.read(BASE / "row1_move5_feet/receipt.json")
    assert feet["signed_endpoint_map"] == context["signed_endpoint_map"]
    assert context["bands"] == ["23160407_2_1", "0a05_0_1"]
    assert context["cap_closure_order"] == ["U1", "U2", "U0"]
    labels = {saved: joint for saved, joint, _ in start["pure_projection"]["stage_to_raw_chart"]}
    return word, material, stages, feet["inverse_levels_17_through_5"], labels


def edge(twins, dart, slots):
    return show((slots[dart], slots[twins[dart]]))


def checked_flip(chart, face):
    twins, arrows = chart
    assert face in {raw.normalize_triangle(row) for row in raw.walk_faces(twins)}
    assert all(abs(arrows[d]) in (1, 2) for d in face)
    changed = raw.type_three(*chart, face)
    local, _ = MARKS["triangle_map"](vars(raw), face, chart, changed)
    assert set(local) == set(local.values()) and len(local) == 12
    full = {dart: local.get(dart, dart) for dart in twins}
    return changed, full


def directed_branches(before, after, face, mapping, old_slots, new_slots):
    old_twins, old_arrows = before
    new_twins, new_arrows = after
    corners = {d & ~3 for d in face}
    rows, germs = [], []
    for d in face:
        assert old_arrows[d] < 0
        before_path = old_twins[d ^ 2], d, old_twins[d] ^ 2
        after_path = tuple(mapping[u] for u in before_path)
        assert all(old_arrows[u] == new_arrows[v] == old_arrows[d]
                   for u, v in zip(before_path, after_path, strict=True))
        assert after_path[0] == before_path[0]
        assert new_twins[after_path[2]] == old_twins[before_path[2]]
        assert all(new_twins[u] ^ 2 == v for u, v in zip(after_path, after_path[1:]))
        rows.append({
            "signed_component": old_arrows[d],
            "before": [edge(old_twins, u, old_slots) for u in before_path],
            "after": [edge(new_twins, v, new_slots) for v in after_path],
        })
        germs.extend((out, old_twins[out], new_twins[out])
                     for out in (before_path[0], old_twins[before_path[2]]))
    assert len({out for out, _, _ in germs}) == 6
    assert all(out & ~3 not in corners and mapping[out] == out and mapping[old] == new
               and old_slots[out] == new_slots[out] for out, old, new in germs)
    return rows, [{
        "exterior_dart": raw.display(old_slots[out]),
        "before_incidence": raw.display(old_slots[old]),
        "after_incidence": raw.display(new_slots[new]),
        "signed_arrow_at_exterior_dart": old_arrows[out],
    } for out, old, new in germs]


def full_level(chart, inherited, labels, stage, index, feet, mapping, move):
    twins, arrows = chart
    views, slots = chart_views(*chart)
    points = {}
    for convention, (mates, directions) in views.items():
        point_rows = {}
        for mark in inherited["marks"]:
            d, e = (mapping[dart] for dart in pack((mark["dart_raw"], mark["mate_raw"])))
            if convention == "normalized":
                d, e = slots[d], slots[e]
            assert mates[d] == e and directions[d] == mark["signed_component"]
            t = Fraction(*mark["fraction_from_dart_to_mate"])
            point_rows[mark["mark"]] = d, e, t
        points[convention] = point_rows
    metadata = {row["mark"]: {key: row[key] for key in ("kind", "signed_component", "intersection_sign")
                               if key in row} for row in inherited["marks"]}
    material = MATERIAL["checked_report"](MARKS, vars(raw), chart, points, metadata, move,
                                          inherited, inherited["marks"])
    for key in ("disk_unsigned_intersections", "disk_algebraic_intersections"):
        assert material[key] == inherited[key]
    assert material["changed_mark_rows"] == (
        ["Lplus", "Rminus", "disk-2", "disk-4"] if move else []
    )
    protected = inherited["lower_attaching_intervals"]
    projection = PRIOR["projection"](chart, labels, stage, index)
    assert projection["checked_darts_per_convention"] == 48 and projection["matched_both_arrows"]
    PRIOR["verify_feet"](views, projection, feet, inherited["lower_foot_paths"])
    for convention, (mates, directions) in views.items():
        for name, intervals in protected.items():
            part, = intervals[convention]
            d, e = pack(part["directed_joint_edge"])
            assert mates[d] == e and directions[d] == -1
            lo, hi = (Fraction(*end) for end in part["closed_joint_interval"])
            center, expected = {"foot-1": (Fraction(1, 2), (Fraction(5, 12), Fraction(7, 12))),
                                "foot-2": (Fraction(4, 9), (Fraction(7, 18), Fraction(1, 2)))}[name]
            assert (lo, hi) == expected
            assert points[convention][name] == (d, e, center) and lo < center < hi
            assert part["closed_pure_interval"] == [[5, 12], [7, 12]]
            if name == "foot-2":
                assert points[convention]["Lminus"] == (d, e, hi)
    endpoints = {key: PRIOR["emit"](*view) for key, view in views.items()}
    assert all(raw.initial(endpoints[key]) == view for key, view in views.items())
    faces = {key: list(raw.walk_faces(view[0])) for key, view in views.items()}
    assert {cycle_key(tuple(slots[d] for d in f)) for f in faces["raw"]} == {
        cycle_key(f) for f in faces["normalized"]
    }
    raw.check_arrows(*chart)
    raw.state_key(twins, arrows, {4 * joint for joint in labels.values()})
    assert len(twins) == 292 and len(faces["raw"]) == len(faces["normalized"]) == 75
    return {
        "move": move, "crossings": 73, "darts": 292, "faces": 75,
        "attaching_coefficients": PRIOR["COEFFICIENTS"], "signed_data": PRIOR["invariants"](arrows),
        "pure_projection": projection,
        **{f"endpoint_{key}": endpoint for key, endpoint in endpoints.items()},
        **{f"face_cycles_{key}": [show(f) for f in cycles] for key, cycles in faces.items()},
        **material,
        "protected_rows": [row for row in material["marks"] if row["mark"] in ("foot-1", "foot-2", "Lminus")],
        "lower_foot_paths": inherited["lower_foot_paths"],
        "lower_attaching_intervals": protected,
    }


def pure_support(chart, level, labels, stages, index, executed):
    saved_face, = stages[index]["supporting_faces"]
    assert stages[index]["move"] == ["RIII", saved_face]
    projection = level["pure_projection"]
    assert projection["saved_move_index"] == index - 1
    corners = {}
    for convention in ("raw", "normalized"):
        by_saved = {tuple(saved): d for saved, d, _, _ in projection[f"projected_{convention}_directed_twins"]}
        corners[convention] = [by_saved[tuple(d)] for d in saved_face]
    twins, _ = chart
    sides = [raw.side(twins, dart, {4 * j for j in labels.values()})[0]
             for dart in pack(corners["raw"])]
    inner, outer, rim = neighborhood(twins, sides)
    record = PRIOR["local_support"](chart, sides, level["marks"])
    interior = {d for face in inner for u in face for d in (u, twins[u])} - rim
    collar = {d for face in outer for u in face for d in (u, twins[u])} - rim
    face = pack(corners["raw"])
    literal = cycle_key(face) in {cycle_key(f) for f in inner} and raw.normalize_triangle(face) is not None
    assert literal == all(len(side) == 1 for side in sides)
    intervals = {}
    for name, bounds in level["lower_attaching_intervals"].items():
        dart, _ = pack(bounds["raw"][0]["directed_joint_edge"])
        region = ("rim" if dart in rim else "interior" if dart in interior
                  else "exterior_collar" if dart in collar else "outside")
        intervals[name] = {"region": region, **bounds}
    return record | {
        "saved_move_index": index, "saved_pure_move": stages[index]["move"], "saved_pure_face": saved_face,
        "corners_raw": corners["raw"], "corners_normalized": corners["normalized"],
        "literal_support_present": literal, "executed": executed,
        "closed_lower_attaching_intervals_by_region": intervals,
    }


def replay():
    word, materials, stages, feet, labels = fixed_inputs()
    start, inherited = word["certificate"]["levels"][-1], materials["levels"][-1]
    before = raw.initial(start["endpoint_raw"])
    face = pack(FACE)
    after, forward = checked_flip(before, face)
    inverse_face = tuple(d ^ 2 for d in face)
    recovered, inverse = checked_flip(after, inverse_face)
    assert recovered == before and all(inverse[v] == d for d, v in forward.items())
    before_views, old_slots = chart_views(*before)
    after_views, new_slots = chart_views(*after)
    normalized_face = tuple(old_slots[d] for d in face)
    normalized_inverse = tuple(new_slots[d] for d in inverse_face)
    assert checked_flip(before_views["normalized"], normalized_face)[0] == after_views["normalized"]
    assert checked_flip(after_views["normalized"], normalized_inverse)[0] == before_views["normalized"]
    unchanged = {dart: dart for dart in before[0]}
    levels = [
        full_level(before, inherited, labels, stages[13]["diagram"], 13, feet["14"], unchanged, None),
        full_level(after, inherited, labels, stages[14]["diagram"], 14, feet["15"], forward, MOVE_KIND),
    ]
    for level in levels:
        assert level["signed_data"] == start["signed_data"]
    assert all(inverse[forward[dart]] == dart for row in inherited["marks"]
               for dart in pack((row["dart_raw"], row["mate_raw"])))
    for bounds in inherited["lower_attaching_intervals"].values():
        assert all(forward[dart] == inverse[dart] == dart
                   for part in bounds["raw"] for dart in pack(part["directed_joint_edge"]))
    levels[0].update(pure_support(before, levels[0], labels, stages, 14, True))
    assert levels[0]["literal_support_present"] and levels[0]["corners_raw"] == FACE
    next_support = pure_support(after, levels[1], labels, stages, 15, False)
    assert not next_support["literal_support_present"] and next_support["side_lengths"] == [9, 6, 6]
    assert not next_support["boundary_mark_rows"] and not next_support["interior_mark_rows"]
    levels[1]["next_pure_support"] = next_support
    identity = {dart: dart for dart in before[0]}
    steps = {}
    for convention, a, b in (("raw", identity, identity), ("normalized", old_slots, new_slots)):
        rows, germs = directed_branches(before, after, face, forward, a, b)
        steps[f"strand_correspondences_{convention}"] = rows
        steps[f"inverse_strand_correspondences_{convention}"] = [
            {"signed_component": row["signed_component"], "before": row["after"], "after": row["before"]}
            for row in rows
        ]
        steps[f"exterior_germs_{convention}"] = germs
    assert [row["after"][1] for row in steps["strand_correspondences_raw"]] == [
        [[11, 2], [6, 0]], [[6, 1], [33, 0]], [[33, 1], [11, 1]],
    ]
    steps["strands"] = [{
        "signed_component": row["signed_component"], **{
            f"path_{key}_{convention}": steps[f"strand_correspondences_{convention}"][i][key]
            for key in ("before", "after") for convention in ("raw", "normalized")
        },
    } for i, row in enumerate(steps["strand_correspondences_raw"])]
    steps.update({
        "kind": MOVE_KIND, "support_face_raw": FACE, "support_face_normalized": show(normalized_face),
        "support_is_interior": True,
        "inverse_face_raw": show(inverse_face), "inverse_face_normalized": show(normalized_inverse),
        "inverse_face_recovers_exact_joint_chart": True,
        "signed_joint_darts_checked_in_each_convention_and_direction": 292,
        "directed_affine_parameter": "t -> t; opposite direction reads 1-t",
        "crossing_signs_before": [[d // 4, raw.crossing_sign(before[1], d & ~3)] for d in face],
        "crossing_signs_after": [[d // 4, raw.crossing_sign(after[1], d & ~3)] for d in face],
    })
    assert steps["crossing_signs_before"] == steps["crossing_signs_after"]
    dependencies = ("row1_move11_faces/replay.py", *PRIOR["DEPENDENCIES"])
    final = levels[-1]
    return {
        "task": "SSR-E03bi", "date": "2026-11-30", "timezone": "America/New_York",
        "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
        "request_baseline": PREVIOUS, "source_sha256": digest(Path(__file__)), "input_sha256": INPUTS,
        "replay_dependencies_sha256": {name: digest(BASE / name) for name in dependencies},
        "ordered_components": word["ordered_components"], "handle_framings": PRIOR["FRAMINGS"],
        "retained_movie_context": materials["retained_movie_context"],
        "closed_movie_lineage": materials["closed_movie_lineage"],
        "static_A_comparison": word["static_A_comparison"], "success": True,
        "certificate": {
            "moves": [[MOVE_KIND, FACE]], "levels": levels, "replay_steps": [steps],
            "endpoint": final["endpoint_raw"], "endpoint_normalized": final["endpoint_normalized"],
            "signed_data": final["signed_data"], "component_map": [[i, 1] for i in range(4)],
            "stage_to_endpoint_chart": final["pure_projection"]["stage_to_raw_chart"],
            "saved_pure_move15_face": stages[14]["supporting_faces"][0],
        },
    }


if __name__ == "__main__":
    print(json.dumps(replay(), indent=2))
