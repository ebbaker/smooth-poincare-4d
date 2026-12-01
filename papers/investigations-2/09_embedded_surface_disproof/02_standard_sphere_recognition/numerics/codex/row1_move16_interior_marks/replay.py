"""SSR-E03bn: transport material and inspect both sides of the frozen mixed III."""

import argparse
from collections import defaultdict
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import runpy


BASE = Path(__file__).resolve().parent.parent
INPUTS = {
    "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE16_INTERIOR_20261130.md":
        "880af8d883fdd9c2fa743f244505aedefc72e08f7ec8406a02b7899c14a6483c",
    "row1_move15_faces/word.json":
        "93e757f2d937b5f74e8a27cc3791a55f0334fabab94ae3ec6b6f5ce75737bd61",
    "row1_move15_check/receipt.json":
        "de6b26a9a4e86bf9fc50d78dcbbd7a1ea6767b8a83a84cb4887e33f694e3cf35",
    "row1_move15_marks/receipt.json":
        "ed090b4dc688067f25b9527d245bcbff0868325d85c1c2cee3d46c05df6acc88",
    "row1_move15_marks/replay.py":
        "27d55c6ed669c2d8ffc3a9f80b2fb6f5798667577f7707f944f5196935cd41bf",
    "row1_movie/stage_1.json":
        "af35b3abf265d7931dd1b65b21033444e5a32b6dadfd0fbb295d71b5005b726f",
    "row1_movie/stage_2.json":
        "dccdff45f69396cf5ff58a24ecf2fc833f83b72af1302b88afe95c354c697a9f",
    "row1_move5_feet/receipt.json":
        "bfab4a753c0f9e07f18ed24b48f98560eb64552311fa7211461ebeb6eae96f0d",
    "row1_move9_corner_search/arm_a.json":
        "dd98780da4329f1d2da4c654841a1137a30458cc32162eda5ed502ca8537a170",
    "row1_move9_corner_marks/arm_a.json":
        "75ca335f131ec2cdfb72a2e9a44745112c7d0502b4ef4a663e44e58c6aa9692a",
}
PRIOR_PATH = "row1_move15_marks/replay.py"
assert sha256((BASE / PRIOR_PATH).read_bytes()).hexdigest() == INPUTS[PRIOR_PATH]
prior = runpy.run_path(str(BASE / PRIOR_PATH))
pack, show, rotate, cycle = (prior[k] for k in ("pack", "show", "rotate", "cycle"))
parse, emit, faces, normalized = (prior[k] for k in ("parse", "emit", "faces", "normalized"))
projection, joint_path = (prior[k] for k in ("projection", "joint_path"))
move_rows, attachments = (prior[k] for k in ("move_rows", "attachments"))
inventory, invariants = (prior[k] for k in ("inventory", "invariants"))
COMPONENTS, CONVENTIONS = prior["COMPONENTS"], prior["CONVENTIONS"]
FORWARD_FACE = ((6, 2), (15, 2), (18, 3))


def read_inputs():
    inputs = {}
    for path, digest in INPUTS.items():
        contents = (BASE / path).read_bytes()
        assert sha256(contents).hexdigest() == digest, path
        if path.endswith(".json"):
            inputs[path] = json.loads(contents)
    return inputs


def flip(chart, face):
    twins, arrows = chart
    assert cycle(face) in faces(twins)
    vertices = {d // 4 for d in face}
    assert len(face) == len(vertices) == 3
    pairs, heights, germs = [], [], {}
    for side in face:
        outgoing = side if arrows[side] < 0 else twins[side]
        incoming = twins[outgoing]
        a, z = twins[outgoing ^ 2], twins[incoming ^ 2]
        assert a // 4 not in vertices and z // 4 not in vertices
        before = [(a, outgoing ^ 2), (outgoing, incoming), (incoming ^ 2, z)]
        after = [(a, incoming), (incoming ^ 2, outgoing ^ 2), (outgoing, z)]
        for first, last in before + after:
            assert arrows[first] == arrows[outgoing] < 0
            assert arrows[last] == -arrows[outgoing]
        first_height, last_height = outgoing % 2, incoming % 2
        height = "middle" if first_height != last_height else ("top" if first_height else "bottom")
        heights.append(height)
        for exterior, before_mate, after_mate in ((a, outgoing ^ 2, incoming), (z, incoming ^ 2, outgoing)):
            assert exterior not in germs
            germs[exterior] = {"fixed_exterior_dart": show(exterior), "arrow": arrows[exterior],
                               "before_mate": show(before_mate), "after_mate": show(after_mate)}
        pairs.append((before, after))
    assert sorted(heights) == ["bottom", "middle", "top"]
    replacement = twins.copy()
    changed_darts = {}
    branches = []
    for (before, after), height in zip(pairs, heights, strict=True):
        for (a, b), (c, d) in zip(before, after, strict=True):
            assert twins[a] == b and a not in changed_darts and b not in changed_darts
            changed_darts[a], changed_darts[b] = c, d
            replacement[c], replacement[d] = d, c
        branches.append({"height": height, "signed_component": arrows[before[0][0]],
                         "before": [list(map(show, edge)) for edge in before],
                         "after": [list(map(show, edge)) for edge in after]})
    assert len(changed_darts) == len(set(changed_darts.values())) == 18
    assert len(germs) == 6 and all(changed_darts[d] == d for d in germs)
    assert set(changed_darts) == set(changed_darts.values())
    transfer = {d: changed_darts.get(d, d) for d in twins}
    assert all(replacement[transfer[d]] == transfer[twins[d]] for d in twins)
    return (replacement, arrows), transfer, branches, [germs[d] for d in sorted(germs)]


def named_edge_data(chart, rows, intervals, convention):
    twins, arrows = chart
    points, feet = defaultdict(list), defaultdict(list)
    for row in rows:
        start = pack(row[f"dart_{convention}"])
        edge = frozenset((start, twins[start]))
        directed = start if arrows[start] < 0 else twins[start]
        parameter = Fraction(*row["fraction_from_dart_to_mate"])
        t = parameter if directed == start else 1 - parameter
        points[edge].append((t, row["mark"]))
    for name, parts in intervals.items():
        for part in parts[convention]:
            a, b = map(pack, part["directed_joint_edge"])
            assert arrows[a] == -1 and twins[a] == b
            feet[frozenset((a, b))].append({"foot": name, **part})
    return points, feet


def support(chart, corners, retained, rows, intervals, convention):
    twins, arrows = chart
    walks = [joint_path(twins, d, retained)[0] for d in corners]
    rim_darts = {d for side in walks for d in side}
    rim_edges = {frozenset((d, twins[d])) for d in rim_darts}
    assert len(rim_darts) == len(rim_edges) == sum(map(len, walks))
    plane_faces = faces(twins)
    owners = {d: f for f in plane_faces for d in f}
    inner = {owners[d] for d in rim_darts}
    collar = {owners[twins[d]] for d in rim_darts}
    pending = list(inner)
    while pending:
        for d in pending.pop():
            across = owners[twins[d]]
            if frozenset((d, twins[d])) not in rim_edges and across not in inner:
                inner.add(across)
                pending.append(across)
    assert not inner & collar
    for d in rim_darts:
        assert owners[d] in inner and owners[twins[d]] in collar

    points, feet = named_edge_data(chart, rows, intervals, convention)

    def edge_record(d):
        edge = frozenset((d, twins[d]))
        start, end = (d, twins[d]) if arrows[d] < 0 else (twins[d], d)
        return {"directed_edge": [show(start), show(end)], "component": COMPONENTS[-arrows[start] - 1],
                "point_names_and_exact_coordinates": [
                    {"name": name, "t": prior["rational"](t), "reverse_t": prior["rational"](1 - t)}
                    for t, name in sorted(points.get(edge, []))],
                "closed_attaching_intervals": feet.get(edge, [])}

    def incidence(f):
        return {"face": list(map(show, f)), "material_edges": [
            edge_record(d) for d in f if frozenset((d, twins[d])) in points.keys() | feet.keys()]}

    def region(face_set):
        return {frozenset((d, twins[d])) for f in face_set for d in f} - rim_edges

    regions = {"rim": rim_edges, "interior": region(inner), "exterior_collar": region(collar)}
    assert not regions["interior"] & regions["exterior_collar"]
    regions["outside"] = set(points.keys() | feet.keys()) - set().union(*regions.values())
    marks_by_region = {name: sorted(mark for e in edges for _, mark in points.get(e, []))
                       for name, edges in regions.items()}
    feet_by_region = {name: sorted(part["foot"] for e in edges for part in feet.get(e, []))
                      for name, edges in regions.items()}
    tests = []
    for f in sorted(inner | collar):
        if len(f) not in (2, 3) or len({d // 4 for d in f}) != len(f):
            continue
        parity = [d % 2 for d in f]
        signs = [prior["sign"](arrows, d // 4) for d in f]
        mixed = any(d // 4 not in retained for d in f)
        if len(f) == 2:
            eligible = (mixed and len(set(parity)) == 2 and sum(signs) == 0
                        and all(d % 2 == twins[d] % 2 for d in f))
            kind = "RII deletion"
        else:
            eligible = mixed and len(set(parity)) == 2
            kind = "RIII"
        tests.append({"face": list(map(show, f)), "region": "interior" if f in inner else "exterior_collar",
                      "kind": kind, "mixed": mixed, "signs": signs, "height_parities": parity,
                      "eligible_without_birth": eligible})
    return {"lifted_corners": list(map(show, corners)), "side_lengths": list(map(len, walks)),
            "literal_support_present": cycle(corners) in inner,
            "rim": [[{"rim_direction": [show(d), show(twins[d])], **edge_record(d)} for d in side]
                    for side in walks],
            "interior_faces": [incidence(f) for f in sorted(inner)],
            "exterior_collar_faces": [incidence(f) for f in sorted(collar)],
            "marks_by_region": marks_by_region, "closed_feet_by_region": feet_by_region,
            "short_faces": tests}


def canonical_faces(sequences):
    return {cycle(tuple(map(pack, face))) for face in sequences}


def directed_coordinate_transfers(old_rows, new_rows, charts, targets, convention):
    sources, targets = charts[convention], targets[convention]
    source_twins, source_arrows = sources
    target_twins, target_arrows = targets
    rows = []
    for old, new in zip(old_rows, new_rows, strict=True):
        name = old["mark"]
        assert name == new["mark"]
        a, b = (pack(r[f"dart_{convention}"]) for r in (old, new))
        t_old, t_new = (Fraction(*r["fraction_from_dart_to_mate"]) for r in (old, new))
        assert t_old == t_new
        printed_t = t_old
        if source_arrows[a] > 0:
            assert target_arrows[b] > 0
            a, b = source_twins[a], target_twins[b]
            printed_t = 1 - printed_t
        assert source_arrows[a] == target_arrows[b] < 0
        rows.append({
            "name": name, "entrance_edge": [show(a), show(source_twins[a])],
            "exit_edge": [show(b), show(target_twins[b])],
            "printed_t_at_both_levels": prior["rational"](printed_t),
            "reverse_t_at_both_levels": prior["rational"](1 - printed_t),
        })
    return rows


def replay(inputs):
    material = inputs["row1_move15_marks/receipt.json"]
    raw_word = inputs["row1_move15_faces/word.json"]
    signed_word = inputs["row1_move15_check/receipt.json"]
    inherited, raw_level, signed_level = (record["levels"][-1] for record in
                                         (material, raw_word["certificate"], signed_word))
    raw = parse(inherited["endpoint_raw"])
    slots, norm = normalized(raw)
    assert raw == parse(raw_level["endpoint_raw"])
    assert norm == parse(raw_level["endpoint_normalized"]) == parse(signed_level["normalized_chart"])
    assert norm == parse(inherited["endpoint_normalized"])
    before = dict(zip(CONVENTIONS, (raw, norm), strict=True))
    stage_1, stage_2 = (inputs[f"row1_movie/stage_{i}.json"] for i in (1, 2))
    saved = stage_1["search"]["moves"]
    assert inherited["stage_1_index"] == raw_level["pure_projection"]["saved_move_index"] == 14
    assert signed_level["saved_pure_move"] == 15
    pure = parse(saved[14]["diagram"])
    pure_corners, = saved[15]["supporting_faces"]
    assert saved[15]["move"] == ["RIII", pure_corners] == ["RIII", [[10, 3], [2, 2], [4, 1]]]
    material_rows = inherited["marks"]
    intervals = inherited["lower_attaching_intervals"]
    assert material_rows == raw_level["marks"] == signed_level["marks"]
    assert intervals == raw_level["lower_attaching_intervals"]
    assert {name: {c: part[c] for c in CONVENTIONS} for name, part in intervals.items()} == (
        signed_word["closed_lower_attaching_intervals"][-1])
    foot_refs = inputs["row1_move5_feet/receipt.json"]["inverse_levels_17_through_5"]["15"]
    forward, inverse, after, steps, lookups = {}, {}, {}, {}, {}
    forward_face = tuple(map(pack, FORWARD_FACE))
    for c, chart in before.items():
        face = forward_face if c == "raw" else tuple(slots[d] for d in forward_face)
        target, forward[c], branches, germs = flip(chart, face)
        after[c] = target
        vertices = {d // 4 for d in face}
        inverse_face, = [f for f in faces(target[0]) if len(f) == 3 and {d // 4 for d in f} == vertices]
        recovered, inverse[c], inverse_branches, inverse_germs = flip(target, inverse_face)
        assert recovered == chart and all(inverse[c][forward[c][d]] == d for d in chart[0])
        assert len(chart[0]) == len(target[0]) == 292
        assert len(faces(chart[0])) == len(faces(target[0])) == 75
        key = f"stage_to_{c}_chart"
        old_map = inherited["pure_projection"][key]
        assert old_map == raw_level["pure_projection"][key] == signed_level[key]
        lookups[c] = projection(chart, pure, old_map)[0]
        assert projection(target, pure, old_map)[0] == lookups[c]
        assert {abs(a) for a in chart[1].values()} == {1, 2, 3, 4}
        steps[c] = {"forward_face": list(map(show, face)), "inverse_face": list(map(show, inverse_face)),
                    "forward_branches": branches, "inverse_branches": inverse_branches,
                    "forward_exterior_germs": germs, "inverse_exterior_germs": inverse_germs,
                    "crossing_signs_on_forward_face": [prior["sign"](chart[1], d // 4) for d in face]}
    new_slots, new_norm = normalized(after["raw"])
    assert new_norm == after["normalized"]
    assert all(new_slots[forward["raw"][d]] == forward["normalized"][slots[d]] for d in raw[0])
    assert all(slots[inverse["raw"][d]] == inverse["normalized"][new_slots[d]] for d in raw[0])
    moved = move_rows(material_rows, before, after, forward)
    assert move_rows(moved, after, before, inverse) == material_rows
    changed_names = [old["mark"] for old, new in zip(material_rows, moved, strict=True) if old != new]
    assert changed_names == ["Lplus", "Rminus", "disk-2", "disk-4"]
    moved_intervals, contacts = attachments(intervals, moved, after, forward, pure, lookups, foot_refs)
    recovered, old_contacts = attachments(moved_intervals, material_rows, before, inverse, pure, lookups, foot_refs)
    assert recovered == moved_intervals == intervals and contacts == old_contacts
    assert {(row["foot"], row["endpoint"], row["mark"]) for row in contacts} == {("foot-2", "upper", "Lminus")}
    levels = []
    for label, charts, rows, feet in (("entrance", before, material_rows, intervals),
                                      ("exit", after, moved, moved_intervals)):
        details = inventory(charts["raw"], rows, "raw")
        assert details == inventory(charts["normalized"], rows, "normalized")
        assert all(inherited[k] == details[k] for k in details)
        level = {"label": label, "stage_1_index": 14, "crossings": 73, "marks": rows, **details,
                 "lower_attaching_intervals": feet, "closed_interval_endpoints_with_named_contact": contacts,
                 "signed_invariants": invariants(charts["raw"][1]), "support": {},
                 "mixed_triangle_support": {}, "projection": {}}
        for c, chart in charts.items():
            assert invariants(chart[1]) == inherited["signed_invariants"] == level["signed_invariants"]
            lookup = lookups[c]
            region = support(chart, tuple(lookup[pack(d)] for d in pure_corners),
                             {d // 4 for d in lookup.values()}, rows, feet, c)
            level["support"][c] = region
            level[f"endpoint_{c}"] = emit(chart)
            level["projection"][c] = [[show(d), show(lookup[d]), show(lookup[pure[0][d]]), pure[1][d]]
                                      for d in sorted(lookup)]
            assert not region["literal_support_present"]
            inverse_in_support = canonical_faces([steps[c]["inverse_face"]]) <= canonical_faces(
                f["face"] for f in region["interior_faces"] + region["exterior_collar_faces"])
            region["inverse_in_reinspected_support"] = label == "exit" and inverse_in_support
            if label == "exit":
                assert not inverse_in_support
            mixed_face = tuple(map(pack, steps[c]["forward_face" if label == "entrance" else "inverse_face"]))
            mixed_support = support(chart, mixed_face, {d // 4 for d in mixed_face}, rows, feet, c)
            assert mixed_support["marks_by_region"]["rim"] == mixed_support["marks_by_region"]["interior"] == []
            # Here all locally retained vertices are for rim walks only. The move's mixed status
            # is defined using the stage-1 projection, as checked in the saved-pure support.
            del mixed_support["short_faces"]
            level["mixed_triangle_support"][c] = mixed_support
            germs_key = "forward_branches" if label == "entrance" else "inverse_branches"
            local_edges = {frozenset(map(pack, edge)) for branch in steps[c][germs_key] for edge in branch["before"]}
            points, closed_feet = named_edge_data(chart, rows, feet, c)
            assert not local_edges & closed_feet.keys()
            assert {name for edge in local_edges for _, name in points.get(edge, [])} == set(changed_names)
            if label == "entrance":
                inherited_support = material["next_saved_support"][c]
                assert region["side_lengths"] == inherited_support["side_lengths"]
                for key, old_key in (("interior_faces", "interior_faces"), ("exterior_collar_faces", "exterior_faces")):
                    assert canonical_faces(f["face"] for f in region[key]) == canonical_faces(
                        f["face"] for f in inherited_support[old_key])
                assert region["marks_by_region"]["exterior_collar"] == sorted(
                    row["mark"] for row in raw_level["next_pure_support"]["exterior_collar_mark_rows"])
        assert level["support"]["raw"]["marks_by_region"] == level["support"]["normalized"]["marks_by_region"]
        assert level["support"]["raw"]["closed_feet_by_region"] == level["support"]["normalized"]["closed_feet_by_region"]
        levels.append(level)
    return {"packet": "SSR-E03bn", "date": "2026-11-30 America/New_York",
            "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
            "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
            "request_baseline": "455500f61110", "input_sha256": INPUTS,
            "object": "smooth oriented regular three-sphere of K13n3162 row 1 on signed friend #75",
            "ordered_components": COMPONENTS, "disk_boundary": material["disk_boundary"],
            "checked_joint_darts_per_level_per_convention": 292, "joint_component_arrows": 4,
            "checked_pure_darts_per_level_per_convention": 48, "pure_component_arrows": 2,
            "saved_pure_move": saved[15]["move"], "saved_pure_move_executed": False,
            "mixed_moves_executed": 1, "inverse_is_advance": False,
            "material_parameter": "t maps to t in printed component direction; reverse direction uses 1-t",
            "changed_names": changed_names, "local_steps": steps, "levels": levels,
            "directed_coordinate_transfer": {
                c: directed_coordinate_transfers(material_rows, moved, before, after, c) for c in CONVENTIONS},
            "retained_movie_context": closure_context(inputs, raw_word, signed_word, material, stage_1, stage_2),
            "lower_strip_and_lower_circle_status": "both framed strip sides and zero-framed gamma_l require joint placement against the carried disk"}


def closure_context(inputs, raw_word, signed_word, material, stage_1, stage_2):
    inherited = material["retained_movie_context"]
    reference = raw_word["retained_movie_context"]
    assert reference == signed_word["retained_movie_context"]
    assert stage_1["input"] == stage_2["input"]
    bands = stage_1["input"]["bands"]
    assert bands == inherited["band_data"] == reference["band_data"]
    assert [band["spec"] for band in bands] == ["23160407_2_1", "0a05_0_1"]
    assert [band["half_twists"] for band in bands] == [1, 1] and bands[1]["witness"]["dual_face_path"] == [10, 9, 6]
    moves = [step["move"] for step in stage_1["search"]["moves"]]
    assert moves == inherited["interstage_moves"] == reference["interstage_moves"] and len(moves) == 17
    endpoint_map, = stage_1["search"]["endpoint_maps"]
    assert endpoint_map == inherited["signed_endpoint_map"] == reference["signed_endpoint_map"]
    assert endpoint_map["component_images_and_arrow_multipliers"] == [[0, 1], [1, -1]]
    source = parse(stage_1["search"]["endpoint"])
    target = parse(stage_1["input"]["stored_intermediate"])
    relabel = {4 * a + i: rotate(4 * b, i + t)
               for a, b, t in endpoint_map["slot_rotations"] for i in range(4)}
    assert set(relabel) == set(source[0]) and set(relabel.values()) == set(target[0]) and len(relabel) == 40
    for d, e in source[0].items():
        assert target[0][relabel[d]] == relabel[e]
        arrow = source[1][d]
        assert target[1][relabel[d]] == (arrow if abs(arrow) == 1 else -arrow)
    assert [show(relabel[pack(d)]) for d in endpoint_map["band_slotted_path_on_endpoint"]] == bands[1]["slots"]
    cap_order, cap_slots = [], set()
    for i, step in enumerate(stage_2["search"]["moves"], 1):
        parse(step["diagram"], step["live_components"])
        for cap in sorted(set(step["isolated_components"]) - cap_slots):
            cap_order.append([i, [cap]])
            cap_slots.add(cap)
    assert cap_order == inherited["cap_closures"] == [[5, [1]], [8, [2]], [9, [0]]]
    assert stage_2["search"]["endpoint"]["isolated_unknots"] == 3
    lineage = inherited["cap_lineage"]
    assert lineage == raw_word["closed_movie_lineage"]
    assert lineage["retained_framings"] == {"m": 3, "gamma_u": 0, "gamma_l": 0}
    assert lineage["reference_closed_handle_counts"] == [1, 3, 3, 0, 1]
    a_word_path, a_marks_path = "row1_move9_corner_search/arm_a.json", "row1_move9_corner_marks/arm_a.json"
    a_word, a_marks = inputs[a_word_path], inputs[a_marks_path]
    assert a_word["arm"] == a_marks["case"] == "A" and a_marks["pure_move_9_completed"]
    assert a_marks["producer_word_sha256"] == INPUTS[a_word_path]
    separate_a = raw_word["static_A_comparison"]
    assert separate_a == signed_word["inherited_static_A_comparison"]
    assert separate_a["puncture_1"] in a_marks["levels"][-1]["marks"]
    assert separate_a["crossings"] == a_word["certificate"]["levels"][-1]["crossings"]
    return {**inherited, "trefoil_chirality": "right", "closing_four_handle_count": 1,
            "separate_A": {"word": a_word_path, "material": a_marks_path, **separate_a}}


def compare_support(own, producer, signed, convention):
    assert own["side_lengths"] == signed["side_lengths"]
    for own_key, signed_key in (("interior_faces", "interior_faces"),
                                ("exterior_collar_faces", "side_neighbor_faces")):
        assert canonical_faces(f["face"] for f in own[own_key]) == canonical_faces(
            signed[f"{convention}_{signed_key}"])
    rim_edges = [[row["rim_direction"] for row in side] for side in own["rim"]]
    assert rim_edges == [[[row[convention], row[f"mate_{convention}"]] for row in side]
                         for side in signed["side_subedges"]]
    region_map = {"rim": "rim", "interior": "interior", "exterior_collar": "whole_edge_collar"}
    for own_region, signed_region in region_map.items():
        assert own["marks_by_region"][own_region] == signed["material"][signed_region]["marks"]
        assert own["closed_feet_by_region"][own_region] == signed["material"][signed_region]["closed_intervals"]
    if producer is None:
        return
    assert own["side_lengths"] == producer["side_lengths"]
    assert rim_edges == producer[f"side_edges_{convention}"]
    for own_key, p_key in (("interior_faces", "interior_faces"), ("exterior_collar_faces", "exterior_faces")):
        assert canonical_faces(f["face"] for f in own[own_key]) == canonical_faces(producer[f"{p_key}_{convention}"])
    for own_region, p_region in (("rim", "boundary"), ("interior", "interior"), ("exterior_collar", "exterior_collar")):
        assert own["marks_by_region"][own_region] == sorted(r["mark"] for r in producer[f"{p_region}_mark_rows"])
    for foot, parts in producer["closed_lower_attaching_intervals_by_region"].items():
        assert foot in own["closed_feet_by_region"][parts["region"]]
    short = lambda observations, face_key, legal: {
        (cycle(tuple(map(pack, row[face_key]))), bool(legal(row))) for row in observations}
    assert short(own["short_faces"], "face", lambda row: row["eligible_without_birth"]) == short(
        signed["short_faces"], f"{convention}_face", lambda row: row["legal_mixed_II"] or row["legal_mixed_III"])
    assert short(own["short_faces"], "face", lambda row: row["eligible_without_birth"]) == short(
        producer["short_face_tests"], f"face_{convention}", lambda row: row["deletion_or_flip_legal"])


def compare(result, producer_path, signed_path):
    producer_bytes, signed_bytes = (path.read_bytes() for path in (producer_path, signed_path))
    producer, signed = (json.loads(data) for data in (producer_bytes, signed_bytes))
    certificate = producer["certificate"]
    step, = certificate["replay_steps"]
    assert step["inverse_face_recovers_exact_joint_chart"] and signed["joint_chart_and_material_exact_round_trip"]
    assert not result["saved_pure_move_executed"]
    assert not certificate["saved_pure_move16_executed"] and not signed["move_16_pure_stage_executed"]
    assert result["changed_names"] == signed["changed_marks"] == [r["mark"] for r in step["changed_marks"]]
    assert result["retained_movie_context"]["cap_lineage"] == producer["closed_movie_lineage"]
    for index, (level, p, s) in enumerate(zip(result["levels"], certificate["levels"], signed["levels"], strict=True)):
        assert level["marks"] == p["marks"] == s["marks"]
        assert level["lower_attaching_intervals"] == p["lower_attaching_intervals"]
        assert level["stage_1_index"] == p["pure_projection"]["saved_move_index"] == signed["pure_stage_indices"][index]
        assert level["cyclic_orders"] == p["cyclic_orders"] == s["cyclic_orders"]
        assert level["signed_invariants"] == p["signed_data"] == s["signed_invariants"]
        arcs = level["ordered_open_intervals"]
        assert arcs == p["ordered_open_intervals"]
        assert [{k: r[k] for k in ("ordered_marks", "signs")} for r in arcs] == s["ordered_open_intervals"]
        for field in ("disk_unsigned_intersections", "disk_algebraic_intersections", "coincidences"):
            assert level[field] == p[field]
        signed_normalized = parse(s["normalized_chart"])
        to_raw = {rotate(4 * label, slot + offset): 4 * label + slot
                  for label, offset in s["raw_to_normalized_slot_rotations"] for slot in range(4)}
        signed_raw = ({to_raw[d]: to_raw[e] for d, e in signed_normalized[0].items()},
                      {to_raw[d]: arrow for d, arrow in signed_normalized[1].items()})
        for convention, chart in zip(CONVENTIONS, (signed_raw, signed_normalized), strict=True):
            field = f"endpoint_{convention}"
            assert parse(level[field]) == parse(p[field]) == chart
            assert set(faces(chart[0])) == canonical_faces(p[f"face_cycles_{convention}"])
            assert set(faces(chart[0])) == canonical_faces(signed["face_cycles"][index][convention])
            projection_rows = level["projection"][convention]
            assert projection_rows == p["pure_projection"][f"projected_{convention}_directed_twins"]
            assert projection_rows == signed["projected_directed_twins"][index][convention]
            for name, parts in level["lower_attaching_intervals"].items():
                assert parts[convention] == signed["closed_lower_attaching_intervals"][index][name][convention]
            compare_support(level["support"][convention], p["next_pure_support"],
                            signed["saved_pure_support"][index], convention)
            compare_support(level["mixed_triangle_support"][convention], None,
                            signed["move_support"][index], convention)
    for c in CONVENTIONS:
        own = result["local_steps"][c]
        for own_key, p_key in (("forward_face", "support_face"), ("inverse_face", "inverse_face")):
            assert canonical_faces([own[own_key]]) == canonical_faces([step[f"{p_key}_{c}"]])
            assert canonical_faces([own[own_key]]) == canonical_faces([signed[f"{own_key}_{c}"]])
        form = lambda rows, fields: sorted(json.dumps({k: r[k] for k in fields}, sort_keys=True) for r in rows)
        minimum_fields = ("signed_component", "before", "after")
        for own_key, p_key, s_key in (("forward_branches", "strand_correspondences", "strands"),
                                      ("inverse_branches", "inverse_strand_correspondences", "inverse_strands")):
            assert form(own[own_key], minimum_fields) == form(step[f"{p_key}_{c}"], minimum_fields)
            assert form(own[own_key], (*minimum_fields, "height")) == form(signed[s_key][c], (*minimum_fields, "height"))
        for own_key, peer_key in (("forward_exterior_germs", "exterior_germs"), ("inverse_exterior_germs", "inverse_exterior_germs")):
            germ_map = {pack(r["fixed_exterior_dart"]): (r["before_mate"], r["after_mate"], r["arrow"]) for r in own[own_key]}
            for peer in (step[f"{peer_key}_{c}"], signed[peer_key][c]):
                assert germ_map == {pack(r["exterior_dart"]): (
                    r["before_incidence"], r["after_incidence"], r["signed_arrow_at_exterior_dart"]) for r in peer}
    assert signed["inverse_outside_outgoing_saved_pure_support"]
    return {"producer_sha256": sha256(producer_bytes).hexdigest(),
            "independent_signed_sha256": sha256(signed_bytes).hexdigest(),
            "levels": ["entrance", "exit"], "conventions": CONVENTIONS,
            "joint_darts_per_level_per_convention": 292, "joint_component_arrows": 4,
            "pure_darts_per_level_per_convention": 48, "pure_component_arrows": 2,
            "directed_subedges_per_direction": 9, "exterior_germs": 6,
            "named_rows_per_level": 21, "closed_feet_per_level": 2,
            "agreement": ["raw and normalized signed diagrams and projections",
                          "directed forward and inverse branches and exterior germs",
                          "complete material rows, exact coordinates, orders and closed intervals",
                          "both saved-pure support inventories, eligibility and material incidence",
                          "first mixed triangle and inverse peripheral inventories with the signed replay"]}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--compare", nargs=2, type=Path, metavar=("PRODUCER", "SIGNED"))
    options = parser.parse_args()
    result = replay(read_inputs())
    if options.compare:
        print(json.dumps(compare(result, *options.compare), indent=2))
    else:
        prior["print_receipt"](result)
