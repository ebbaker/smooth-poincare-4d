"""SSR-E03bl. Replay the one specified mixed III inside saved move 16."""

from fractions import Fraction
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
MOVE15 = runpy.run_path(str(BASE / "row1_move15_faces/replay.py"))
PRIOR = MOVE15["PRIOR"]
raw, show, pack, digest, cycle_key, neighborhood, chart_views = (
    MOVE15[key] for key in ("raw", "show", "pack", "digest", "cycle_key", "neighborhood", "chart_views")
)
REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE16_INTERIOR_20261130.md"
INPUTS = {
    "row1_move15_faces/word.json": "93e757f2d937b5f74e8a27cc3791a55f0334fabab94ae3ec6b6f5ce75737bd61",
    "row1_move15_check/receipt.json": "de6b26a9a4e86bf9fc50d78dcbbd7a1ea6767b8a83a84cb4887e33f694e3cf35",
    "row1_move15_marks/receipt.json": "ed090b4dc688067f25b9527d245bcbff0868325d85c1c2cee3d46c05df6acc88",
    REQUEST: "880af8d883fdd9c2fa743f244505aedefc72e08f7ec8406a02b7899c14a6483c",
    **{name: sha for name, sha in PRIOR["INPUTS"].items()
       if name.startswith(("row1_movie/", "row1_move5_feet/", "row1_move9_corner_"))},
}
FACE = [[6, 2], [15, 2], [18, 3]]
KIND = "mixed RIII"
COMPONENTS = ("I0", "I1", "m", "gamma_u")
CONVENTIONS = ("raw", "normalized")


def fixed_inputs():
    for name, expected in INPUTS.items():
        assert digest(BASE / name) == expected, name
    word, signed, marked = (raw.read(BASE / name) for name in tuple(INPUTS)[:3])
    start = word["certificate"]["levels"][-1]
    inherited = marked["levels"][-1]
    for convention in CONVENTIONS:
        endpoint = f"endpoint_{convention}"
        assert raw.initial(start[endpoint]) == raw.initial(inherited[endpoint])
        projection = start["pure_projection"]
        assert projection[f"projected_{convention}_directed_twins"] == signed[
            "projected_directed_twins"][-1][convention]
        assert projection[f"stage_to_{convention}_chart"] == inherited["pure_projection"][
            f"stage_to_{convention}_chart"]
    assert raw.initial(start["endpoint_normalized"]) == raw.initial(signed["levels"][-1]["normalized_chart"])
    assert word["success"] and signed["producer_comparison"]["all_joint_and_pure_darts_and_ordered_arrows_match"]
    assert signed["material_round_trip"] and signed["signed_chart_round_trip"]
    assert start["marks"] == inherited["marks"] == signed["levels"][-1]["marks"]
    assert start["lower_attaching_intervals"] == inherited["lower_attaching_intervals"]
    assert start["pure_projection"]["saved_move_index"] == inherited["stage_1_index"] == 14

    stages = raw.read(BASE / "row1_movie/stage_1.json")["search"]["moves"]
    assert stages[15]["move"] == ["RIII", [[10, 3], [2, 2], [4, 1]]]
    assert stages[15]["supporting_faces"] == [stages[15]["move"][1]]
    for index in (14, 15):
        pure_twins, pure_arrows = raw.initial(stages[index]["diagram"])
        assert len(pure_twins) == 48 and set(map(abs, pure_arrows.values())) == {1, 2}
    context = word["retained_movie_context"]
    assert len(stages) == 17 and context["interstage_moves"] == [s["move"] for s in stages]
    assert all(context[key] == value for key, value in signed["retained_movie_context"].items())
    for key in ("band_data", "interstage_moves", "signed_endpoint_map", "cap_closure_order"):
        assert context[key] == marked["retained_movie_context"][key]
    assert context["bands"] == ["23160407_2_1", "0a05_0_1"]
    closure = raw.read(BASE / "row1_movie/stage_2.json")["search"]["moves"]
    assert context["terminal_stage_2_cap_closures"] == [[n, closure[n - 1]["isolated_components"]]
                                                        for n in (5, 8, 9)]
    assert context["cap_closure_order"] == ["U1", "U2", "U0"]
    assert [entry["move"] for entry in closure] == marked["retained_movie_context"]["stage_2_moves"]
    assert word["closed_movie_lineage"] == marked["retained_movie_context"]["cap_lineage"]
    assert word["handle_framings"] == PRIOR["FRAMINGS"]
    feet = raw.read(BASE / "row1_move5_feet/receipt.json")
    assert context["signed_endpoint_map"] == feet["signed_endpoint_map"]

    a_chart = raw.read(BASE / "row1_move9_corner_search/arm_a.json")["certificate"]["levels"][-1]
    a_material = raw.read(BASE / marked["separate_A_witness"])["levels"][-1]
    a_comparison = word["static_A_comparison"]
    assert a_comparison == signed["inherited_static_A_comparison"]
    assert a_chart["crossings"] == a_material["crossings"] == a_comparison["crossings"] == 58
    assert a_chart["pure_projection"]["saved_chart"] == "row1_movie/stage_1.json:search.moves[8].diagram"
    assert a_comparison["stage_1_move_index"] == 8
    assert a_comparison["puncture_1"] in a_material["marks"]
    assert a_comparison["puncture_1"] not in start["marks"]

    labels = {saved: joint for saved, joint, _ in start["pure_projection"]["stage_to_raw_chart"]}
    return word, start, stages, feet["inverse_levels_17_through_5"]["15"], labels


def checked_flip(chart, face):
    twins, arrows = chart
    assert face in {raw.normalize_triangle(row) for row in raw.walk_faces(twins)}
    assert {abs(arrows[d]) for d in face} == {1, 3}
    after = raw.type_three(*chart, face)
    local, _ = MOVE15["MARKS"]["triangle_map"](vars(raw), face, chart, after)
    assert len(local) == 12 and set(local) == set(local.values())
    for dart in twins:
        if dart % 4 == 0:
            assert raw.crossing_sign(arrows, dart) == raw.crossing_sign(after[1], dart)
    return after, {dart: local.get(dart, dart) for dart in twins}


def signed_heights(chart, face, slots):
    twins, arrows = chart
    strands = []
    for dart in face:
        mate = twins[dart]
        tail, head = (dart, mate) if arrows[dart] < 0 else (mate, dart)
        height = ("bottom", "middle", "top")[(dart & 1) + (mate & 1)]
        strands.append({
            "height": height, "component": COMPONENTS[abs(arrows[tail]) - 1],
            "signed_component": arrows[tail], "central_edge_raw": show((tail, head)),
            "central_edge_normalized": show((slots[tail], slots[head])),
        })
    return strands


def support_inventory(chart, level, labels, stages):
    record = MOVE15["pure_support"](chart, level, labels, stages, 15, False)
    twins, arrows = chart
    views, slots = chart_views(*chart)
    face_tags = []
    for convention in CONVENTIONS:
        mates, directions = views[convention]
        sides = [pack(side) for side in record[f"side_subedges_{convention}"]]
        inner, outer, boundary = neighborhood(mates, sides)
        assert len(boundary) == 2 * sum(record["side_lengths"])
        assert sum(map(len, raw.walk_faces(mates))) == 292
        for region, faces in (("interior", inner), ("exterior", outer)):
            expected = {cycle_key(pack(f)) for f in record[f"{region}_faces_{convention}"]}
            assert expected == {cycle_key(f) for f in faces}
    for region in ("interior", "exterior"):
        for row in record[f"{region}_faces_raw"]:
            face = pack(row)
            tags = {
                "region": "interior" if region == "interior" else "exterior_collar",
                "face_raw": row, "face_normalized": show(slots[d] for d in face),
                "supports_mixed_III": False, "supports_II_deletion": False,
            }
            if len(face) == 3:
                participants = sorted({abs(arrows[raw.rotate(d, slot)]) for d in face for slot in (0, 1)})
                triangle = raw.normalize_triangle(face)
                tags.update({
                    "components": [COMPONENTS[i - 1] for i in participants],
                    "supports_mixed_III": bool(triangle and max(participants) >= 3),
                    "crossing_signs": [raw.crossing_sign(arrows, d & ~3) for d in face],
                    "corner_parities": [d & 1 for d in face],
                    "signed_heights": signed_heights(chart, face, slots),
                    "test": "distinct corners and three ordered heights with a retained extra component",
                })
                if tags["supports_mixed_III"]:
                    tags["move_face_raw"] = show(triangle)
                    tags["move_face_normalized"] = show(slots[d] for d in triangle)
            elif len(face) == 2:
                tags.update({
                    "supports_II_deletion": PRIOR["PRIOR"]["admissible_deletion"](twins, arrows, face),
                    "crossing_signs": [raw.crossing_sign(arrows, d & ~3) for d in face],
                    "corner_parities": [d & 1 for d in face],
                    "test": "distinct corners, opposite crossing signs, same over-strand on both crossings",
                })
            else:
                tags["test"] = "number of sides excludes III and II"
            face_tags.append(tags)
    assert sum(row["supports_mixed_III"] or row["supports_II_deletion"] for row in face_tags) == len(
        record["permitted_mixed_moves_excluding_births"]
    )
    return record | {"face_tests": face_tags}


def mark_images(before, after, forward, inverse):
    rows = []
    for old, new in zip(before["marks"], after["marks"], strict=True):
        assert old["mark"] == new["mark"]
        d, e = pack((old["dart_raw"], old["mate_raw"]))
        f, g = pack((new["dart_raw"], new["mate_raw"]))
        assert (forward[d], forward[e]) == (f, g) and (inverse[f], inverse[g]) == (d, e)
        assert old["fraction_from_dart_to_mate"] == new["fraction_from_dart_to_mate"]
        if old != new:
            t = Fraction(*old["fraction_from_dart_to_mate"])
            reverse_t = 1 - t
            rows.append({
                "mark": old["mark"],
                **{c: {"before": [old[f"dart_{c}"], old[f"mate_{c}"]],
                       "after": [new[f"dart_{c}"], new[f"mate_{c}"]]} for c in CONVENTIONS},
                "fraction": [t.numerator, t.denominator],
                "reversed_fraction": [reverse_t.numerator, reverse_t.denominator],
                "intersection_sign": old.get("intersection_sign"),
            })
    assert [row["mark"] for row in rows] == ["Lplus", "Rminus", "disk-2", "disk-4"]
    return rows


def replay():
    word, inherited, stages, feet, labels = fixed_inputs()
    before = raw.initial(inherited["endpoint_raw"])
    face = pack(FACE)
    after, forward = checked_flip(before, face)
    inverse_face = tuple(d ^ 2 for d in face)
    recovered, inverse = checked_flip(after, inverse_face)
    assert recovered == before and all(inverse[v] == d for d, v in forward.items())
    before_views, before_slots = chart_views(*before)
    after_views, after_slots = chart_views(*after)
    face_normalized = tuple(before_slots[d] for d in face)
    inverse_normalized = tuple(after_slots[d] for d in inverse_face)
    assert checked_flip(before_views["normalized"], face_normalized)[0] == after_views["normalized"]
    assert checked_flip(after_views["normalized"], inverse_normalized)[0] == before_views["normalized"]
    assert raw.initial(inherited["endpoint_normalized"]) == before_views["normalized"]

    identity = {dart: dart for dart in before[0]}
    levels = [MOVE15["full_level"](chart, inherited, labels, stages[14]["diagram"], 14, feet, mapping, move)
              for chart, mapping, move in ((before, identity, None), (after, forward, KIND))]
    for chart, level in zip((before, after), levels, strict=True):
        assert level["pure_projection"] == inherited["pure_projection"]
        assert level["signed_data"] == inherited["signed_data"]
        level["next_pure_support"] = support_inventory(chart, level, labels, stages)
    supports = [row["next_pure_support"] for row in levels]
    assert {key: supports[0][key] for key in inherited["next_pure_support"]} == inherited["next_pure_support"]
    assert [s["side_lengths"] for s in supports] == [[9, 6, 6], [9, 5, 5]]
    assert all(not s["literal_support_present"] and not s["executed"] for s in supports)
    assert [(len(s["interior_faces_raw"]), len(s["exterior_faces_raw"])) for s in supports] == [(10, 18), (9, 16)]
    assert all(not s["boundary_mark_rows"] and not s["interior_mark_rows"] for s in supports)
    assert [row["mark"] for row in supports[1]["exterior_collar_mark_rows"]] == [
        "Hplus", "Lminus", "Tminus", "disk-6", "foot-2",
    ]
    for support in supports:
        regions = support["closed_lower_attaching_intervals_by_region"]
        assert regions["foot-1"]["region"] == "outside"
        assert regions["foot-2"]["region"] == "exterior_collar"
    for s, expected in zip(supports, (FACE, [[5, 2], [6, 2], [49, 1]]), strict=True):
        (eligible,) = s["permitted_mixed_moves_excluding_births"]
        assert eligible["interior"] and eligible["move_raw"] == [KIND, expected]
        assert len(s["mixed_bigons"]) == 4 and all(not row["deletion_permitted"] for row in s["mixed_bigons"])
    assert all(cycle_key(inverse_face) != cycle_key(pack(f)) for part in ("interior", "exterior")
               for f in supports[1][f"{part}_faces_raw"])

    signs_before = [[d // 4, raw.crossing_sign(before[1], d & ~3)] for d in face]
    signs_after = [[d // 4, raw.crossing_sign(after[1], d & ~3)] for d in face]
    assert signs_before == signs_after == [[6, 1], [15, 1], [18, -1]]
    heights_before = signed_heights(before, face, before_slots)
    heights_after = signed_heights(after, inverse_face, after_slots)
    assert [row["height"] for row in heights_before] == ["bottom", "middle", "top"]
    steps = {
        "kind": KIND, "support_face_raw": FACE, "support_face_normalized": show(face_normalized),
        "support_is_interior": True, "inverse_face_raw": show(inverse_face),
        "inverse_face_normalized": show(inverse_normalized),
        "inverse_face_recovers_exact_joint_chart": True,
        "inverse_location_relative_to_saved_support": "outside interior and whole-edge exterior collar",
        "signed_joint_darts_checked_in_each_convention_and_direction": 292,
        "ordered_joint_arrows_checked_in_each_convention_and_direction": 4,
        "directed_affine_parameter": "t -> t; opposite direction reads 1-t",
        "crossing_signs_before": signs_before, "crossing_signs_after": signs_after,
        "forward_face_signed_heights": heights_before, "inverse_face_signed_heights": heights_after,
        "changed_marks": mark_images(*levels, forward, inverse),
    }
    for convention, old_slots, new_slots in (
        ("raw", identity, identity), ("normalized", before_slots, after_slots)
    ):
        rows, germs = MOVE15["directed_branches"](before, after, face, forward, old_slots, new_slots)
        assert sum(len(row["before"]) for row in rows) == 9 and len(germs) == 6
        steps[f"strand_correspondences_{convention}"] = rows
        steps[f"inverse_strand_correspondences_{convention}"] = [
            {"signed_component": row["signed_component"], "before": row["after"], "after": row["before"]}
            for row in rows
        ]
        steps[f"exterior_germs_{convention}"] = germs
        steps[f"inverse_exterior_germs_{convention}"] = [
            germ | {"before_incidence": germ["after_incidence"], "after_incidence": germ["before_incidence"]}
            for germ in germs
        ]
        steps[f"forward_dart_map_{convention}"] = [
            show((old_slots[d], new_slots[forward[d]]))
            for d in sorted(forward) if old_slots[d] != new_slots[forward[d]]
        ]
        steps[f"inverse_dart_map_{convention}"] = [
            show((new_slots[d], old_slots[inverse[d]]))
            for d in sorted(inverse) if new_slots[d] != old_slots[inverse[d]]
        ]
        for level, side in zip(levels, ("before", "after"), strict=True):
            local_edges = {tuple(map(tuple, edge)) for row in rows for edge in row[side]}
            assert len(local_edges) == 9
            for bounds in level["lower_attaching_intervals"].values():
                for part in bounds[convention]:
                    edge = tuple(map(tuple, part["directed_joint_edge"]))
                    assert edge not in local_edges and edge[::-1] not in local_edges
    steps["strands"] = [{
        "signed_component": row["signed_component"], "height": heights_before[i]["height"],
        **{f"path_{direction}_{convention}": steps[f"strand_correspondences_{convention}"][i][direction]
           for direction in ("before", "after") for convention in CONVENTIONS},
    } for i, row in enumerate(steps["strand_correspondences_raw"])]
    steps["dart_map_convention"] = "Each listed ordered pair is source and image. Unlisted darts are fixed."

    dependencies = ("row1_move15_faces/replay.py", "row1_move11_faces/replay.py", *PRIOR["DEPENDENCIES"])
    final = levels[-1]
    return {
        "task": "SSR-E03bl", "date": "2026-11-30", "timezone": "America/New_York",
        "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
        "request_baseline": "455500f61110", "source_sha256": digest(Path(__file__)), "input_sha256": INPUTS,
        "replay_dependencies_sha256": {name: digest(BASE / name) for name in dependencies},
        "ordered_components": word["ordered_components"], "handle_framings": word["handle_framings"],
        "retained_movie_context": word["retained_movie_context"],
        "closed_movie_lineage": word["closed_movie_lineage"],
        "static_A_comparison": word["static_A_comparison"], "success": True,
        "certificate": {
            "moves": [[KIND, FACE]], "levels": levels, "replay_steps": [steps],
            "endpoint": final["endpoint_raw"], "endpoint_normalized": final["endpoint_normalized"],
            "signed_data": final["signed_data"], "component_map": [[i, 1] for i in range(4)],
            "stage_to_endpoint_chart": final["pure_projection"]["stage_to_raw_chart"],
            "saved_pure_move16_face": stages[15]["supporting_faces"][0], "saved_pure_move16_executed": False,
        },
    }


if __name__ == "__main__":
    print(json.dumps(replay(), indent=2))
