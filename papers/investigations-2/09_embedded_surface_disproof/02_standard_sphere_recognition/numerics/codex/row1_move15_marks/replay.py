"""SSR-E03bk: replay the marked branches at saved move 15 from the old inputs."""

import argparse
from collections import Counter, defaultdict
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path


BASE = Path(__file__).resolve().parent.parent
INPUTS = {
    "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE15_20261130.md":
        "d79f0f77465a7f0bd6a036bfb02dbdff1c2b63173e232fab0dc8361645bcff2a",
    "row1_move14_faces/word.json":
        "cbcd8da71af8d58b813a3009cac6b56b1f7d771511dbefabc60592f4c1e755fe",
    "row1_move14_check/receipt.json":
        "877b6abb2922a3c7979fdb61f227fec1fccc539e0298244ded7654362afc8a2f",
    "row1_move14_marks/receipt.json":
        "236d9cdca874cfc3b5308e48e698c9dfc39a8af7f668f14971a0e87704fedd23",
    "row1_movie/stage_1.json":
        "af35b3abf265d7931dd1b65b21033444e5a32b6dadfd0fbb295d71b5005b726f",
    "row1_movie/stage_2.json":
        "dccdff45f69396cf5ff58a24ecf2fc833f83b72af1302b88afe95c354c697a9f",
    "row1_move5_feet/receipt.json":
        "bfab4a753c0f9e07f18ed24b48f98560eb64552311fa7211461ebeb6eae96f0d",
    "row1_move9_corner_marks/arm_a.json":
        "75ca335f131ec2cdfb72a2e9a44745112c7d0502b4ef4a663e44e58c6aa9692a",
}
COMPONENTS = ("I0", "I1", "m", "gamma_u")
CONVENTIONS = ("raw", "normalized")


def pack(dart):
    label, slot = dart
    return 4 * label + slot


def show(dart):
    return list(divmod(dart, 4))


def rotate(dart, offset):
    label, slot = divmod(dart, 4)
    return 4 * label + (slot + offset) % 4


def rational(x):
    return [x.numerator, x.denominator]


def cycle(sequence):
    return min(sequence[i:] + sequence[:i] for i in range(len(sequence)))


def read_inputs():
    inputs = {}
    for path, digest in INPUTS.items():
        contents = (BASE / path).read_bytes()
        assert sha256(contents).hexdigest() == digest, path
        if path.endswith(".json"):
            inputs[path] = json.loads(contents)
    return inputs


def sign(arrows, label):
    return 1 if (arrows[4 * label] < 0) != (arrows[4 * label + 1] < 0) else -1


def parse(record, live_slots=None):
    labels = record["crossing_labels"]
    occurrences = defaultdict(list)
    for label, pd in zip(labels, record["pd"], strict=True):
        for slot, name in enumerate(pd):
            occurrences[name].append(4 * label + slot)
    twins = {}
    for first, second in occurrences.values():
        twins[first], twins[second] = second, first
    entries = record["component_entries_by_live_slot"]
    slots = range(len(entries)) if live_slots is None else live_slots
    arrows = {}
    for slot, component in zip(slots, entries, strict=True):
        for entry in component:
            dart = pack(entry)
            assert dart not in arrows and (dart ^ 2) not in arrows
            arrows[dart], arrows[dart ^ 2] = slot + 1, -slot - 1
    assert [sign(arrows, label) for label in labels] == record["crossing_signs"]
    assert twins.keys() == arrows.keys()
    assert all(arrows[d] == -arrows[e] for d, e in twins.items())
    return twins, arrows


def walks(successors):
    pending = set(successors)
    while pending:
        start = dart = min(pending)
        result = []
        while dart in pending:
            result.append(dart)
            pending.remove(dart)
            dart = successors[dart]
        assert dart == start
        yield tuple(result)


def faces(twins):
    return list(walks({d: twins[rotate(d, 1)] for d in twins}))


def emit(chart):
    twins, arrows = chart
    labels = sorted(d // 4 for d in twins if d % 4 == 0)
    paths = sorted(walks({d: twins[d ^ 2] for d in arrows if arrows[d] > 0}),
                   key=lambda route: arrows[route[0]])
    assert [arrows[route[0]] for route in paths] == [1, 2, 3, 4]
    edges = {}
    for route in paths:
        for dart in route:
            edges[dart] = edges[twins[dart]] = len(edges) // 2
    return {"crossing_labels": labels, "pd": [[edges[4 * label + slot] for slot in range(4)]
                                               for label in labels],
            "crossing_signs": [sign(arrows, label) for label in labels],
            "component_entries_by_live_slot": [list(map(show, route)) for route in paths],
            "isolated_unknots": 0}


def normalized(chart):
    twins, arrows = chart
    slots = {d: (d ^ 2 if arrows[d - d % 4] < 0 else d) for d in twins}
    return slots, ({slots[d]: slots[e] for d, e in twins.items()},
                   {slots[d]: a for d, a in arrows.items()})


def triangle(chart, face):
    """Reverse the two local visits on each strand, fixing the exterior endpoints."""
    twins, arrows = chart
    assert len(face) == 3 and len({d // 4 for d in face}) == 3
    assert cycle(face) in faces(twins)
    inside = {4 * (d // 4) + slot for d in face for slot in range(4)}
    target = twins.copy()
    branches, germs, transfer = [], [], {}
    heights = []
    for first in face:
        last = twins[first]
        start, finish = (first, last) if arrows[first] < 0 else (last, first)
        left, right = twins[start ^ 2], twins[finish ^ 2]
        assert left not in inside and right not in inside
        before = ((left, start ^ 2), (start, finish), (finish ^ 2, right))
        after = ((left, finish), (finish ^ 2, start ^ 2), (start, right))
        heights.append(int(start % 2 == finish % 2) * (1 if start % 2 else -1))
        for (a, b), (c, d) in zip(before, after, strict=True):
            assert a not in transfer and b not in transfer
            assert arrows[a] == arrows[c] == -arrows[d] == -arrows[b]
            target[c], target[d] = d, c
            transfer[a], transfer[b] = c, d
        branches.append({"signed_component": arrows[start], "before": [list(map(show, p)) for p in before],
                         "after": [list(map(show, p)) for p in after]})
        for exterior in (left, right):
            assert transfer[exterior] == exterior
            germs.append({"fixed_exterior_dart": show(exterior), "before_mate": show(twins[exterior]),
                          "after_mate": show(target[exterior]), "arrow": arrows[exterior]})
    assert sorted(heights) == [-1, 0, 1]
    assert len(transfer) == 18 and len(set(transfer.values())) == 18
    assert len({tuple(row["fixed_exterior_dart"]) for row in germs}) == 6
    return (target, arrows), branches, germs, {d: transfer.get(d, d) for d in twins}


def joint_path(twins, start, retained):
    path = [start]
    while twins[path[-1]] // 4 not in retained:
        onward = twins[path[-1]] ^ 2
        assert onward not in path
        path.append(onward)
    return path, twins[path[-1]]


def projection(chart, pure, crossing_map):
    twins, arrows = chart
    pure_twins, pure_arrows = pure
    lookup = {}
    for old, new, _ in crossing_map:
        choices = [offset for offset in (0, 2) if all(
            arrows[rotate(4 * new, slot + offset)] == pure_arrows[4 * old + slot] for slot in range(4))]
        offset, = choices
        for slot in range(4):
            lookup[4 * old + slot] = rotate(4 * new, slot + offset)
    retained = {d // 4 for d in lookup.values()}
    assert len(lookup) == len(set(lookup.values())) == len(pure_twins) == 48
    for d, e in pure_twins.items():
        path, endpoint = joint_path(twins, lookup[d], retained)
        assert endpoint == lookup[e] and all(arrows[step] == pure_arrows[d] for step in path)
    report = [[d // 4, lookup[d] // 4, lookup[d] % 4] for d in sorted(lookup) if d % 4 == 0]
    return lookup, report


def move_rows(rows, charts, targets, maps):
    result = []
    for row in rows:
        moved = row.copy()
        for convention in CONVENTIONS:
            dart_key, mate_key = (f"{part}_{convention}" for part in ("dart", "mate"))
            dart, mate = pack(row[dart_key]), pack(row[mate_key])
            twins, arrows = charts[convention]
            assert twins[dart] == mate and arrows[dart] == row["signed_component"]
            dst, end = maps[convention][dart], maps[convention][mate]
            new_twins, new_arrows = targets[convention]
            assert new_twins[dst] == end and new_arrows[dst] == arrows[dart]
            moved[dart_key], moved[mate_key] = show(dst), show(end)
            assert 0 < Fraction(*row["fraction_from_dart_to_mate"]) < 1
        result.append(moved)
    assert len(result) == 21 and len({row["mark"] for row in result}) == 21
    assert Counter(row["kind"] for row in result) == {"port": 12, "puncture": 7, "foot": 2}
    return result


def inventory(chart, rows, convention):
    twins, arrows = chart
    routes = {arrows[r[0]]: r for r in walks({d: twins[d] ^ 2 for d in arrows if arrows[d] < 0})}
    assert set(routes) == {-1, -2, -3, -4}
    points = {c: defaultdict(list) for c in routes}
    for row in rows:
        dart = pack(row[f"dart_{convention}"])
        parameter = Fraction(*row["fraction_from_dart_to_mate"])
        code = arrows[dart]
        if code > 0:
            dart, parameter = twins[dart], 1 - parameter
        assert COMPONENTS[abs(code) - 1] == row["component"]
        points[-abs(code)][routes[-abs(code)].index(dart) + parameter].append(row)
    orders = {name: cycle([sorted(row["mark"] for row in points[-i][p]) for p in sorted(points[-i])])
              for i, name in enumerate(COMPONENTS, 1)}
    coincidences = [group for groups in orders.values() for group in groups if len(group) > 1]
    punctures = [row for row in rows if row["kind"] == "puncture"]
    counts = dict(Counter(row["component"] for row in punctures))
    sums = {c: sum(row["intersection_sign"] for row in punctures if row["component"] == c) for c in counts}
    positions = {row["mark"]: p for p, tied in points[-1].items() for row in tied}
    interval_report = []
    for start, end in (("foot-1", "foot-2"), ("foot-2", "foot-1")):
        distances = sorted(((positions[row["mark"]] - positions[start]) % len(routes[-1]), row)
                           for row in punctures if row["component"] == "I0")
        length = (positions[end] - positions[start]) % len(routes[-1])
        assert all(distance not in (0, length) for distance, _ in distances)
        interval = [row for distance, row in distances if 0 < distance < length]
        signs = [row["intersection_sign"] for row in interval]
        interval_report.append({"from_foot": start, "to_foot": end,
                                "ordered_marks": [row["mark"] for row in interval],
                                "signs": signs, "unsigned": len(signs), "algebraic": sum(signs)})
    return {"cyclic_orders": orders, "coincidences": coincidences, "ordered_open_intervals": interval_report,
            "disk_unsigned_intersections": counts, "disk_algebraic_intersections": sums}


def invariants(arrows):
    writhe = [0] * 4
    pair_counts = [[0] * 4 for _ in range(4)]
    for base in (d for d in arrows if d % 4 == 0):
        i, j = abs(arrows[base]) - 1, abs(arrows[base + 1]) - 1
        value = sign(arrows, base // 4)
        if i == j:
            writhe[i] += value
        else:
            pair_counts[i][j] += value
            pair_counts[j][i] += value
    assert all(value % 2 == 0 for row in pair_counts for value in row)
    return {"self_writhes": writhe, "linking_matrix": [[value // 2 for value in r] for r in pair_counts]}


def attachments(inherited, rows, charts, maps, pure, lookups, references):
    result, endpoints = {}, []
    marks = {row["mark"]: row for row in rows}
    for index, ref in enumerate(references, 1):
        name = f"foot-{index}"
        start, finish = pack(ref["dart"]), pack(ref["mate"])
        assert pure[0][start] == finish and pure[1][start] == ref["printed_arrow_sign_toward_dart"] == -1
        assert ref["induced_arrow_sign_toward_dart"] == 1
        result[name] = {"pure_edge_in_printed_direction": [ref["dart"], ref["mate"]]}
        for convention in CONVENTIONS:
            part, = inherited[name][convention]
            assert inherited[name]["pure_edge_in_printed_direction"] == [ref["dart"], ref["mate"]]
            twins, arrows = charts[convention]
            mapping = maps[convention]
            d, e = [mapping[pack(d)] for d in part["directed_joint_edge"]]
            lookup = lookups[convention]
            path, end = joint_path(twins, lookup[start], {x // 4 for x in lookup.values()})
            assert end == lookup[finish] and d in path and twins[d] == e and arrows[d] == -1
            lo, hi = map(lambda p: Fraction(*p), part["closed_joint_interval"])
            u, v = map(lambda p: Fraction(*p), part["closed_pure_interval"])
            assert (u, v) == (Fraction(5, 12), Fraction(7, 12)) and 0 < lo < hi < 1
            assert pack(marks[name][f"dart_{convention}"]) == d
            mid = Fraction(*marks[name]["fraction_from_dart_to_mate"])
            assert lo < mid < hi and u + (mid - lo) * (v - u) / (hi - lo) == Fraction(1, 2)
            assert Fraction(ref["normalized_subedge_position"]) == Fraction(1, 2)
            result[name][convention] = [{**part, "directed_joint_edge": [show(d), show(e)]}]
            for row in rows:
                first, last = (pack(row[f"{bound}_{convention}"]) for bound in ("dart", "mate"))
                if (first, last) not in ((d, e), (e, d)):
                    continue
                t = Fraction(*row["fraction_from_dart_to_mate"])
                t = t if first == d else 1 - t
                if t in (lo, hi):
                    endpoints.append({"foot": name, "convention": convention, "mark": row["mark"],
                                      "endpoint": "lower" if t == lo else "upper",
                                      "joint_coordinate": rational(t), "pure_coordinate": rational(u if t == lo else v)})
    return result, endpoints


def face_contacts(face, chart, rows, intervals, convention):
    twins, _ = chart
    edge_darts = set(face) | {twins[d] for d in face}
    return {"face": list(map(show, face)),
            "names": sorted(row["mark"] for row in rows if pack(row[f"dart_{convention}"]) in edge_darts),
            "attaching_intervals": [name for name, parts in intervals.items()
                                    if any(pack(part["directed_joint_edge"][0]) in edge_darts
                                           for part in parts[convention])]}


def rim_contacts(chart, face, rows, convention):
    """Use the face direction on each side, even when opposite to the printed component."""
    twins, _ = chart
    sides = []
    for d in face:
        e = twins[d]
        sites = defaultdict(list)
        for row in rows:
            first = pack(row[f"dart_{convention}"])
            if first in (d, e):
                fraction = Fraction(*row["fraction_from_dart_to_mate"])
                sites[fraction if first == d else 1 - fraction].append(row["mark"])
        sides.append({"directed_edge": [show(d), show(e)],
                      "sites_from_first_dart": [{"t": rational(t), "reverse_t": rational(1 - t),
                                                "names": sorted(sites[t])} for t in sorted(sites)]})
    return sides


def inspect_support(chart, lookup, pure_corners, rows, intervals, convention):
    twins, arrows = chart
    retained = {d // 4 for d in lookup.values()}
    corners = tuple(lookup[pack(d)] for d in pure_corners)
    sides = [joint_path(twins, d, retained)[0] for d in corners]
    chart_faces = faces(twins)
    face_of = {d: face for face in chart_faces for d in face}
    rim = {d for path in sides for d in path}
    far_rim = {twins[d] for d in rim}
    assert not rim & far_rim
    inner = {face_of[d] for d in rim}
    outer = {face_of[d] for d in far_rim}
    stack = list(inner)
    while stack:
        for d in stack.pop():
            adjacent = face_of[twins[d]]
            if d not in rim | far_rim and adjacent not in inner:
                assert adjacent not in outer
                inner.add(adjacent)
                stack.append(adjacent)
    assert not inner & outer
    interior_darts = {d for face in inner for d in face}
    return {"lifted_corners": list(map(show, corners)), "side_lengths": list(map(len, sides)),
            "literal_face": cycle(corners) in inner,
            "sides": [[[show(d), show(twins[d])] for d in path] for path in sides],
            "side_visits": [[{"crossing": twins[d] // 4,
                              "height_pure": "over" if twins[d] % 2 else "under",
                              "opposite_component": COMPONENTS[abs(arrows[twins[d] ^ 1]) - 1],
                              "crossing_sign": sign(arrows, twins[d] // 4)} for d in path[:-1]]
                            for path in sides],
            "interior_faces": [face_contacts(f, chart, rows, intervals, convention) for f in sorted(inner)],
            "exterior_faces": [face_contacts(f, chart, rows, intervals, convention) for f in sorted(outer)],
            "interior_names": [row["mark"] for row in rows
                               if all(pack(row[f"{k}_{convention}"]) in interior_darts for k in ("dart", "mate"))]}


def movie_context(old, stage_1, stage_2):
    retained = old["retained_movie_context"]
    assert stage_1["input"] == stage_2["input"]
    bands = stage_1["input"]["bands"]
    assert bands == retained["band_data"]
    assert [band["spec"] for band in bands] == retained["bands"] == ["23160407_2_1", "0a05_0_1"]
    assert [band["half_twists"] for band in bands] == [1, 1]
    assert bands[1]["witness"]["dual_face_path"] == [10, 9, 6]
    interstage = [level["move"] for level in stage_1["search"]["moves"]]
    assert interstage == retained["interstage_moves"] and len(interstage) == 17
    assert old["reference_checks"]["pure_reference"]["replayed_all_17_saved_signed_moves"]
    endpoint_map, = stage_1["search"]["endpoint_maps"]
    assert endpoint_map == retained["signed_endpoint_map"]
    assert endpoint_map["component_images_and_arrow_multipliers"] == [[0, 1], [1, -1]]
    source = parse(stage_1["search"]["endpoint"])
    stored = parse(stage_1["input"]["stored_intermediate"])
    slots = {4 * a + i: rotate(4 * b, i + t)
             for a, b, t in endpoint_map["slot_rotations"] for i in range(4)}
    assert slots.keys() == source[0].keys() and set(slots.values()) == set(stored[0]) and len(slots) == 40
    for d in source[0]:
        assert stored[0][slots[d]] == slots[source[0][d]]
        component = source[1][d]
        target_slot, multiplier = endpoint_map["component_images_and_arrow_multipliers"][abs(component) - 1]
        assert stored[1][slots[d]] == (target_slot + 1) * multiplier * (1 if component > 0 else -1)
    assert [show(slots[pack(d)]) for d in endpoint_map["band_slotted_path_on_endpoint"]] == bands[1]["slots"]
    caps, cumulative = [], []
    seen = set()
    for i, step in enumerate(stage_2["search"]["moves"], 1):
        # Check the saved ordered arrows in every level, retaining the original cap slots.
        parse(step["diagram"], step["live_components"])
        for cap in step["isolated_components"]:
            if cap not in seen:
                caps.append([i, [cap]])
                cumulative.append([i, step["isolated_components"]])
                seen.add(cap)
    assert cumulative == old["reference_checks"]["stage_2_cap_closures"]
    assert caps == [[5, [1]], [8, [2]], [9, [0]]]
    assert stage_2["search"]["endpoint"]["isolated_unknots"] == 3
    return {"band_data": bands, "interstage_moves": interstage,
            "signed_endpoint_map": endpoint_map, "signed_endpoint_darts_checked": len(slots),
            "stage_2_moves": [step["move"] for step in stage_2["search"]["moves"]],
            "cap_lineage": old["closed_movie_lineage"],
            "cap_closure_order": retained["cap_closure_order"], "cap_closures": caps}


def replay(inputs):
    separate_arm = inputs["row1_move9_corner_marks/arm_a.json"]
    assert separate_arm["case"] == "A" and separate_arm["pure_move_9_completed"]
    old = inputs["row1_move14_marks/receipt.json"]
    inherited = old["levels"][-1]
    previous_raw = inputs["row1_move14_faces/word.json"]["certificate"]["levels"][-1]
    previous_check = inputs["row1_move14_check/receipt.json"]
    previous_signed = previous_check["levels"][-1]
    raw = parse(inherited["endpoint_raw"])
    slots, norm = normalized(raw)
    before = dict(zip(CONVENTIONS, (raw, norm), strict=True))
    assert raw == parse(previous_raw["endpoint_raw"])
    assert all(norm == parse(item) for item in (inherited["endpoint_normalized"],
                                                previous_raw["endpoint_normalized"], previous_signed["normalized_chart"]))
    old_rows = inherited["marks"]
    assert old_rows == previous_raw["marks"] == previous_signed["marks"]
    old_intervals = inherited["lower_attaching_intervals"]
    for convention in CONVENTIONS:
        for name, interval in old_intervals.items():
            assert interval[convention] == previous_check["closed_lower_attaching_intervals"][-1][name][convention]
            assert interval[convention] == previous_raw["lower_attaching_intervals"][name][convention]
    stage = inputs["row1_movie/stage_1.json"]
    saved = stage["search"]["moves"]
    pure = [parse(saved[i]["diagram"]) for i in (13, 14)]
    assert saved[14]["move"] == ["RIII", [[2, 2], [14, 2], [8, 3]]]
    pure_face, = saved[14]["supporting_faces"]
    initial_lookup, final_lookup = {}, {}
    initial_map, final_map = {}, {}
    strands, inverse_strands, germs, inverse_germs = {}, {}, {}, {}
    after, forwards, backwards, forward_and_inverse_faces = {}, {}, {}, {}
    for convention, chart in before.items():
        key = f"stage_to_{convention}_chart"
        labels = inherited["pure_projection"][key]
        assert labels == previous_raw["pure_projection"][key] == previous_signed[key]
        initial_lookup[convention], initial_map[key] = projection(chart, pure[0], labels)
        assert initial_map[key] == labels
        face = tuple(initial_lookup[convention][pack(p)] for p in pure_face)
        assert list(map(show, face)) == [[6, 2], [33, 2], [11, 3]]
        after[convention], strands[convention], germs[convention], forwards[convention] = triangle(chart, face)
        assert len(chart[0]) == len(after[convention][0]) == 292
        assert len(faces(chart[0])) == len(faces(after[convention][0])) == 75
        final_lookup[convention], final_map[key] = projection(after[convention], pure[1], labels)
        vertices = {d // 4 for d in face}
        inverse_face, = [candidate for candidate in faces(after[convention][0])
                         if len(candidate) == 3 and {d // 4 for d in candidate} == vertices]
        restored, inverse_strands[convention], inverse_germs[convention], backwards[convention] = triangle(
            after[convention], inverse_face)
        assert restored == chart and {image: original for original, image in forwards[convention].items()} == backwards[convention]
        forward_and_inverse_faces[convention] = {"forward": list(map(show, face)),
                                                 "inverse_face_cycle": list(map(show, inverse_face))}
    new_slots, new_norm = normalized(after["raw"])
    assert new_norm == after["normalized"]
    assert all(new_slots[e] == forwards["normalized"][slots[d]] for d, e in forwards["raw"].items())
    new_rows = move_rows(old_rows, before, after, forwards)
    assert move_rows(new_rows, after, before, backwards) == old_rows
    assert [row["mark"] for old_row, row in zip(old_rows, new_rows, strict=True)
            if old_row != row] == ["Lplus", "Rminus", "disk-2", "disk-4"]
    feet_reference = inputs["row1_move5_feet/receipt.json"]["inverse_levels_17_through_5"]
    new_intervals, new_contacts = attachments(old_intervals, new_rows, after, forwards,
                                              pure[1], final_lookup, feet_reference["15"])
    recovered, old_contacts = attachments(new_intervals, old_rows, before, backwards,
                                           pure[0], initial_lookup, feet_reference["14"])
    assert recovered == new_intervals == old_intervals and old_contacts == new_contacts
    assert {tuple((row["foot"], row["endpoint"], row["mark"])) for row in new_contacts} == {
        ("foot-2", "upper", "Lminus")}
    levels = []
    inverse_rim, forward_rim = {}, {}
    for offset, (charts, rows, intervals, lookup, maps) in enumerate(
        ((before, old_rows, old_intervals, initial_lookup, initial_map),
         (after, new_rows, new_intervals, final_lookup, final_map)), 13
    ):
        inventory_raw = inventory(charts["raw"], rows, "raw")
        assert inventory_raw == inventory(charts["normalized"], rows, "normalized")
        assert all(inventory_raw[k] == inherited[k] for k in inventory_raw)
        values = invariants(charts["raw"][1])
        assert values == invariants(charts["normalized"][1]) == inherited["signed_invariants"]
        levels.append({"stage_1_index": offset, "crossings": 73, "checked_signed_joint_darts_per_convention": 292,
                       "checked_joint_component_arrows": 4, "marks": rows,
                       "pure_projection": {"checked_darts_per_convention": 48, "matched_both_arrows": True, **maps},
                       "signed_invariants": values, "lower_attaching_intervals": intervals, **inventory_raw,
                       **{f"endpoint_{c}": emit(chart) for c, chart in charts.items()}})
        for c, chart in charts.items():
            if offset == 13:
                rim_face = tuple(map(pack, forward_and_inverse_faces[c]["forward"]))
                forward_rim[c] = inspect_support(chart, lookup[c], pure_face, rows, intervals, c)
                assert forward_rim[c]["interior_names"] == [] and forward_rim[c]["literal_face"]
                forward_rim[c]["directed_rim_sites"] = rim_contacts(chart, rim_face, rows, c)
            else:
                rim_face = tuple(map(pack, forward_and_inverse_faces[c]["inverse_face_cycle"]))
                inverse_rim[c] = rim_contacts(chart, rim_face, rows, c)
    next_corners, = saved[15]["supporting_faces"]
    next_support = {c: inspect_support(chart, final_lookup[c], next_corners, new_rows, new_intervals, c)
                    for c, chart in after.items()}
    return {"packet": "SSR-E03bk", "date": "2026-11-30 America/New_York",
            "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
            "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
            "request_baseline": "0e13b02f16fa", "input_sha256": INPUTS,
            "object": "smooth oriented regular three-sphere of K13n3162 row 1 on signed friend #75",
            "ordered_components": COMPONENTS, "disk_boundary": old["disk_boundary"],
            "separate_A_witness": "row1_move9_corner_marks/arm_a.json",
            "retained_movie_context": movie_context(old, stage, inputs["row1_movie/stage_2.json"]),
            "faces": forward_and_inverse_faces, "forward_strands": strands, "inverse_strands": inverse_strands,
            "forward_exterior_germs": germs, "inverse_exterior_germs": inverse_germs,
            "material_parameter": "t -> t in matched direction; reading the opposite direction uses 1-t",
            "incoming_support": forward_rim, "inverse_rim_sites": inverse_rim,
            "levels": levels, "closed_interval_endpoints_with_named_contact": new_contacts,
            "next_saved_support": {"stage_1_index": 15, "move": saved[15]["move"], "executed": False, **next_support}}


def print_receipt(result):
    # Keep the two complete chart levels on separate lines in the receipt.
    levels = result["levels"]
    other = {key: value for key, value in result.items() if key != "levels"}
    print(json.dumps(other, indent=1)[:-2] + ',\n "levels": [')
    print(",\n".join(json.dumps(level, separators=(",", ":")) for level in levels))
    print(" ]\n}")


def canonical_faces(raw_faces):
    return {cycle(tuple(map(pack, face))) for face in raw_faces}


def canonical_rows(rows):
    return sorted(json.dumps(row, sort_keys=True) for row in rows)


def compare(result, producer_path, signed_path, inputs):
    producer_bytes, signed_bytes = producer_path.read_bytes(), signed_path.read_bytes()
    producer, signed = json.loads(producer_bytes), json.loads(signed_bytes)
    certificate = producer["certificate"]
    step, = certificate["replay_steps"]
    assert producer["success"] and signed["signed_chart_round_trip"] and signed["material_round_trip"]
    stages = inputs["row1_movie/stage_1.json"]["search"]["moves"]
    for level, production, signed_level, signed_feet, signed_faces, signed_projection in zip(
        result["levels"], certificate["levels"], signed["levels"], signed["closed_lower_attaching_intervals"],
        signed["face_cycles"], signed["projected_directed_twins"], strict=True
    ):
        assert level["signed_invariants"] == production["signed_data"] == signed_level["signed_invariants"]
        assert level["marks"] == production["marks"] == signed_level["marks"]
        assert level["cyclic_orders"] == production["cyclic_orders"] == signed_level["cyclic_orders"]
        arcs = level["ordered_open_intervals"]
        assert arcs == production["ordered_open_intervals"]
        assert [{k: row[k] for k in ("ordered_marks", "signs")} for row in arcs] == signed_level["ordered_open_intervals"]
        for field, peer_field in (("disk_unsigned_intersections", "unsigned"),
                                  ("disk_algebraic_intersections", "algebraic")):
            assert level[field] == production[field] == signed["disk_intersections"][peer_field]
        index = level["stage_1_index"]
        assert index == production["pure_projection"]["saved_move_index"] == signed_level["saved_pure_move"] - 1
        assert level["lower_attaching_intervals"] == production["lower_attaching_intervals"]
        normalized_peer = parse(signed_level["normalized_chart"])
        undo_slots = {rotate(4 * label, slot + offset): 4 * label + slot
                      for label, offset in signed_level["raw_to_normalized_slot_rotations"] for slot in range(4)}
        raw_peer = ({undo_slots[d]: undo_slots[e] for d, e in normalized_peer[0].items()},
                    {undo_slots[d]: arrow for d, arrow in normalized_peer[1].items()})
        for c, signed_chart in zip(CONVENTIONS, (raw_peer, normalized_peer), strict=True):
            field = f"endpoint_{c}"
            chart = parse(level[field])
            assert chart == parse(production[field]) == signed_chart
            own_faces = set(faces(chart[0]))
            assert own_faces == canonical_faces(production[f"face_cycles_{c}"]) == canonical_faces(signed_faces[c])
            labels = f"stage_to_{c}_chart"
            label_map = level["pure_projection"][labels]
            assert label_map == production["pure_projection"][labels] == signed_level[labels]
            pure = parse(stages[index]["diagram"])
            lookup, _ = projection(chart, pure, label_map)
            projected_rows = [[show(d), show(lookup[d]), show(lookup[pure[0][d]]), pure[1][d]]
                              for d in sorted(lookup)]
            assert projected_rows == production["pure_projection"][f"projected_{c}_directed_twins"]
            assert projected_rows == signed_projection[c]
            for name, intervals in level["lower_attaching_intervals"].items():
                assert intervals[c] == signed_feet[name][c]
    for c in CONVENTIONS:
        for own, raw, checked in (("forward_strands", "strand_correspondences", "strands"),
                                  ("inverse_strands", "inverse_strand_correspondences", "inverse_strands")):
            assert canonical_rows(result[own][c]) == canonical_rows(step[f"{raw}_{c}"])
            assert canonical_rows(result[own][c]) == canonical_rows(signed[checked][c])
        for field, pfield, sfield in (("forward", "support_face", "forward_face"),
                                      ("inverse_face_cycle", "inverse_face", "inverse_face")):
            assert canonical_faces([result["faces"][c][field]]) == canonical_faces([step[f"{pfield}_{c}"]])
            assert canonical_faces([result["faces"][c][field]]) == canonical_faces([signed[f"{sfield}_{c}"]])
        own = {pack(germ["fixed_exterior_dart"]): (germ["before_mate"], germ["after_mate"], germ["arrow"])
               for germ in result["forward_exterior_germs"][c]}
        peer = {pack(germ["exterior_dart"]): (germ["before_incidence"], germ["after_incidence"],
                                             germ["signed_arrow_at_exterior_dart"])
                for germ in step[f"exterior_germs_{c}"]}
        assert own == peer
        if c == "raw":
            assert {d: pair[:2] for d, pair in own.items()} == {
                pack(germ["exterior_dart"]): (germ["before_inside_germ"], germ["after_inside_germ"])
                for germ in signed["exterior_germs"]}
        support = result["next_saved_support"][c]
        pnext, snext = certificate["levels"][-1]["next_pure_support"], signed["static_next_support"]
        assert support["side_lengths"] == pnext["side_lengths"] == snext["side_lengths"]
        for own_field, signed_field in (("interior_faces", "interior_faces"), ("exterior_faces", "side_neighbor_faces")):
            own_faces = canonical_faces(row["face"] for row in support[own_field])
            assert own_faces == canonical_faces(pnext[f"{own_field}_{c}"])
            assert own_faces == canonical_faces(snext[f"{c}_{signed_field}"])
        assert {row["mark"] for row in snext["marks_by_region"]["exterior_collar"]} == {
            name for face in support["exterior_faces"] for name in face["names"]}
    assert result["retained_movie_context"]["cap_lineage"] == producer["closed_movie_lineage"]
    return {"producer_sha256": sha256(producer_bytes).hexdigest(),
            "independent_signed_sha256": sha256(signed_bytes).hexdigest(),
            "stage_1_indices": [13, 14], "joint_darts_per_level_per_convention": 292,
            "joint_component_arrows_per_level": 4, "joint_face_cycles_per_level_per_convention": 75,
            "pure_darts_per_level_per_convention": 48, "pure_component_arrows_per_level": 2,
            "local_directed_subedges_per_direction": 9, "fixed_exterior_germs": 6,
            "named_rows_per_level": 21, "closed_intervals_per_level": 2,
            "agreement": "signed charts, projection maps, local forward and inverse branches, "
                         "all named rows and orders, intervals, disk counts and next support"}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--compare", nargs=2, type=Path, metavar=("PRODUCER", "SIGNED"))
    options = parser.parse_args()
    inputs = read_inputs()
    result = replay(inputs)
    if options.compare:
        print(json.dumps(compare(result, *options.compare, inputs), indent=2))
    else:
        print_receipt(result)
