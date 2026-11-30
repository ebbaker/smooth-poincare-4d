"""SSR-E03ag exact simultaneous transport through the supplied move-seven word."""

import argparse
from collections import Counter, defaultdict
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
INPUTS = {
    "row1_curl6/receipt.json":
        "44a645a2db19e3dbb0ecf5ddb38f629807c64050bc8040ea15124e4272cc6e78",
    "row1_cap2_upper_disk/transport/receipt.json":
        "a3a4f783caed6af63a36755867eadb3441734c7a093db134781133cf77c1e680",
    "row1_cap2_upper_disk/intervals/receipt.json":
        "7d6a1048a957a4d5be39d701dd149511a7e77d2b0b69f2358903b89bdc468add",
    "row1_move5_feet/receipt.json":
        "bfab4a753c0f9e07f18ed24b48f98560eb64552311fa7211461ebeb6eae96f0d",
    "row1_movie/stage_1.json":
        "af35b3abf265d7931dd1b65b21033444e5a32b6dadfd0fbb295d71b5005b726f",
    "row1_movie/stage_2.json":
        "dccdff45f69396cf5ff58a24ecf2fc833f83b72af1302b88afe95c354c697a9f",
    "row1_move5_check/receipt.json":
        "7c4c05ac0c9cde12475205736cdb70c6a35565e0cdf6eadbce6b84bed8159253",
    "row1_move3_search/search.py":
        "271706d4a23455759b84ee9d0766addd78b32debf25deb28245e8f1803e07249",
}
COMPONENTS = ["I0", "I1", "m", "gamma_u"]


def frozen_inputs():
    contents = []
    for name, expected in INPUTS.items():
        data = (BASE / name).read_bytes()
        assert sha256(data).hexdigest() == expected, name
        if name.endswith(".json"):
            contents.append(json.loads(data))
    return contents


def packed(dart):
    label, slot = dart
    assert 0 <= slot < 4
    return 4 * label + slot


def shown(dart):
    return list(divmod(dart, 4))


def rational(value):
    return [value.numerator, value.denominator]


def fraction_list(values):
    return list(map(rational, values))


def cycle_key(sequence):
    sequence = tuple(sequence)
    return min(sequence[i:] + sequence[:i] for i in range(len(sequence))) if sequence else ()


def outgoing_path(twins, kept, start):
    path = [start]
    while twins[path[-1]] // 4 not in kept:
        next_dart = twins[path[-1]] ^ 2
        assert next_dart not in path, "strand returns without reaching a surviving crossing"
        path.append(next_dart)
    return path, twins[path[-1]]


def triangle_map(raw, face, before, after):
    before_twins, before_arrows = before
    after_twins, after_arrows = after
    a, b, c = face
    rot = raw["rotate"]
    old_ports = (rot(c, -1), c ^ 2, rot(a, -1), a ^ 2, rot(b, -1), b ^ 2)
    new_ports = (a, rot(b, 1), b, rot(c, 1), c, rot(a, 1))
    mapping = {}
    for old, new in zip(old_ports, new_ports, strict=True):
        mapping[old] = new
        mapping[old ^ 2] = new ^ 2
    assert len(set(mapping.values())) == len(mapping) == 12
    assert before_twins.keys() == after_twins.keys()
    assert all(after_twins[mapping.get(d, d)] == mapping.get(e, e)
               for d, e in before_twins.items())
    assert all(after_arrows[mapping.get(d, d)] == arrow for d, arrow in before_arrows.items())

    strands = []
    for start in old_ports:
        central_mate = before_twins[start ^ 2]
        finish = central_mate ^ 2
        assert finish in old_ports
        if before_arrows[start] < 0:
            continue
        old = (start, start ^ 2, central_mate, finish)
        new = tuple(mapping[d] for d in old)
        assert new[1] == new[0] ^ 2 and new[3] == new[2] ^ 2
        assert after_twins[new[1]] == new[2]
        strands.append(dict(
            signed_component=before_arrows[start],
            before_raw=list(map(shown, old)),
            after_raw=list(map(shown, new)),
            exterior_mates_before_raw=[shown(before_twins[start]), shown(before_twins[finish])],
            exterior_mates_after_raw=[shown(after_twins[new[0]]), shown(after_twins[new[3]])],
        ))
    assert len(strands) == 3
    return mapping, strands


def apply_map(mapping, points):
    # The same increasing piecewise-linear map pairs the three subedges of
    # each strand by boundary germ and middle segment, retaining edge fractions.
    return {name: (mapping.get(dart, dart), value) for name, (dart, value) in points.items()}


def initial_points(raw, curl, disk, intervals):
    raw_twins, raw_arrows = raw["initial"](curl["endpoint_raw"])
    normal_twins, normal_arrows = raw["initial"](curl["endpoint_normalized"])
    normalize = raw["normalized_slot"]
    dart_map = {dart: normalize(raw_arrows, dart) for dart in raw_twins}
    assert {dart_map[d]: dart_map[mate] for d, mate in raw_twins.items()} == normal_twins
    assert {dart_map[d]: value for d, value in raw_arrows.items()} == normal_arrows
    points, metadata = {}, {}
    rows = disk["series"][-1]["marks"]

    def add(name, named_dart, named_mate, normalized_dart, normalized_mate, t, data):
        assert name not in points
        dart, mate = map(packed, (named_dart, named_mate))
        assert raw_twins[dart] == mate and raw_arrows[dart] == data["signed_component"]
        assert [shown(dart_map[d]) for d in (dart, mate)] == [normalized_dart, normalized_mate]
        assert 0 < t < 1
        points[name] = dart, t
        metadata[name] = data

    for port in curl["ports"]:
        name = port["arc"] + port["end"]
        t = Fraction(*port["parameter_from_dart"])
        matching, = [row for row in rows if row["mark"] == name and row["kind"] == "port"]
        assert (port["normalized"], port["mate_normalized"], rational(t)) == (
            matching["dart_normalized"], matching["mate_normalized"], matching["fraction"])
        add(name, port["raw"], port["mate_raw"], port["normalized"], port["mate_normalized"],
            t, dict(kind="port", signed_component=port["signed_component"]))
    punctures = disk["disk_punctures_after_move6"]
    assert [row for row in rows if row["kind"] == "puncture"] == punctures
    for mark in punctures:
        data = {key: mark[key] for key in ("kind", "signed_component", "intersection_sign")}
        assert mark["component"] == COMPONENTS[abs(data["signed_component"]) - 1]
        add(mark["mark"], mark["dart_raw"], mark["mate_raw"], mark["dart_normalized"],
            mark["mate_normalized"], Fraction(*mark["fraction"]), data)
    for i, foot in enumerate(intervals["levels"][-1]["selected_feet"], 1):
        dart, mate = (packed(foot[key]) for key in ("dart", "mate"))
        raw_dart, raw_mate = (next(d for d, n in dart_map.items() if n == e)
                              for e in (dart, mate))
        add(f"foot-{i}", shown(raw_dart), shown(raw_mate), shown(dart), shown(mate),
            Fraction(*foot["fraction_from_dart_to_mate"]), dict(kind="foot", signed_component=-1))
    assert Counter(row["kind"] for row in metadata.values()) == {
        "port": 12, "puncture": 7, "foot": 2
    }
    return (raw_twins, raw_arrows), points, metadata


def component_cycles(twins, arrows):
    cycles = []
    for component in range(1, 5):
        members = {d for d, sign in arrows.items() if sign == -component}
        start = dart = min(members)
        route = []
        while dart in members:
            members.remove(dart)
            route.append(dart)
            dart = twins[dart] ^ 2
        assert dart == start and not members
        cycles.append(route)
    return cycles


def mark_report(raw, chart, points, metadata, step):
    twins, arrows = chart
    cycles = component_cycles(twins, arrows)
    by_component = [defaultdict(list) for _ in COMPONENTS]
    marks = []
    for name, (dart, fraction) in points.items():
        mate = twins[dart]
        data = metadata[name]
        assert arrows[dart] == data["signed_component"] == -arrows[mate]
        index = abs(arrows[dart]) - 1
        forward_dart, forward_fraction = (dart, fraction) if arrows[dart] < 0 else (mate, 1 - fraction)
        position = cycles[index].index(forward_dart) + forward_fraction
        by_component[index][position].append(name)
        marks.append(dict(mark=name, **data, component=COMPONENTS[index],
                          dart_raw=shown(dart), mate_raw=shown(mate),
                          dart_normalized=shown(raw["normalized_slot"](arrows, dart)),
                          mate_normalized=shown(raw["normalized_slot"](arrows, mate)),
                          fraction_from_dart_to_mate=rational(fraction)))
    orders = {}
    for component, groups in zip(COMPONENTS, by_component, strict=True):
        orders[component] = cycle_key(tuple(sorted(groups[p])) for p in sorted(groups))
    coincidences = [group for groups in orders.values() for group in groups if len(group) > 1]
    i0 = {name: p for p, group in by_component[0].items() for name in group}
    intervals = []
    for start, finish in (("foot-1", "foot-2"), ("foot-2", "foot-1")):
        period = len(cycles[0])
        length = (i0[finish] - i0[start]) % period
        distances = sorted(((p - i0[start]) % period, name) for name, p in i0.items()
                           if metadata[name]["kind"] == "puncture")
        assert all(distance not in (0, length) for distance, _ in distances)
        punctures = [name for distance, name in distances if 0 < distance < length]
        signs = [metadata[name]["intersection_sign"] for name in punctures]
        intervals.append(dict(from_foot=start, to_foot=finish, ordered_marks=punctures,
                              signs=signs, unsigned=len(signs), algebraic=sum(signs)))
    return dict(move=step, crossings=len(twins) // 4, marks=marks, cyclic_orders=orders,
                coincidences=coincidences, ordered_open_intervals=intervals)


def foot_report(raw, chart, pure_chart, pure_marks, rename, points, lengths_from_source):
    twins, arrows = chart
    pure_twins, pure_arrows = raw["initial"](pure_chart)
    inverted = {joint: pure for pure, joint in rename.items()}
    reports = []
    for i, expected in enumerate(pure_marks, 1):
        name = f"foot-{i}"
        dart, fraction = points[name]
        assert arrows[dart] == -1
        # Walk back to the preceding retained crossing, then trace the whole edge.
        anchor = dart
        while anchor // 4 not in inverted:
            anchor = twins[anchor ^ 2]
        path, terminal = outgoing_path(twins, inverted, anchor)
        assert dart in path
        for raw_dart, expected_dart in zip((anchor, terminal),
                                          (expected["dart"], expected["mate"]), strict=True):
            crossing, slot = divmod(raw["normalized_slot"](arrows, raw_dart), 4)
            assert [inverted[crossing], slot] == expected_dart
        pure_dart, pure_mate = map(packed, (expected["dart"], expected["mate"]))
        assert pure_twins[pure_dart] == pure_mate and pure_arrows[pure_dart] == -1
        assert expected["printed_arrow_sign_toward_dart"] == -1
        assert expected["induced_arrow_sign_toward_dart"] == 1
        raw_path = [[shown(d), shown(twins[d])] for d in path]
        normalized_path = [[shown(raw["normalized_slot"](arrows, e)) for e in (d, twins[d])]
                           for d in path]
        punctures = [other for other, (d, _) in points.items()
                     if other.startswith("disk-") and d in path]
        result = dict(mark=name, pure_dart_then_pure_mate=[expected["dart"], expected["mate"]],
                      pure_direction_agreement_with_printed_I0=1,
                      pure_direction_agreement_with_disk_induced_I0=-1,
                      normalized_joint_subedges_printed_order=normalized_path,
                      raw_joint_subedges_printed_order=raw_path,
                      punctures_on_entire_pure_foot_edge=punctures,
                      path_subedge_index=path.index(dart))
        source_path, lengths = lengths_from_source[i - 1]
        if normalized_path == source_path:
            index = path.index(dart)
            coordinate = sum(lengths[:index], Fraction(0)) + lengths[index] * fraction
            assert coordinate == Fraction(expected["normalized_subedge_position"])
            result["subedge_lengths_from_named_dart"] = fraction_list(lengths)
            result["fraction_along_pure_edge_from_named_dart"] = rational(coordinate)
        reports.append(result)
    return reports


def fixed_context(curl, feet, stage1, stage2):
    context = feet["preserved_movie"].copy()
    assert context["bands"] == [band["spec"] for band in stage1["input"]["bands"]]
    assert context["interstage_moves"] == [row["move"] for row in stage1["search"]["moves"]]
    assert len(context["interstage_moves"]) == 17
    cap_closures = []
    previous_caps = []
    for i, step in enumerate(stage2["search"]["moves"], 1):
        caps = step["isolated_components"]
        if caps != previous_caps:
            assert caps[:-1] == previous_caps
            cap_closures.append([i, caps])
        previous_caps = caps
    assert context["terminal_stage_2_cap_closures"] == cap_closures
    context["band_data"] = stage1["input"]["bands"]
    context["signed_endpoint_map"] = feet["signed_endpoint_map"]
    context["lower_band_stored_feet_in_band_top_order"] = feet["lower_band_stored_feet_in_band_top_order"]
    context["lower_band_dual_path_in_saved_face_labels"] = feet["lower_band_dual_path_in_saved_face_labels"]
    context["lower_band_interior_face_side_darts"] = feet["lower_band_interior_face_side_darts"]
    assert curl["attaching_coefficients"] == [3, 0]
    context["ordered_attaching_coefficients"] = [["m", 3], ["gamma_u", 0]]
    context["cap_slots"] = ["U0", "U1", "U2"]
    return context


def compare_chart(raw, chart, chart_records):
    assert chart == raw["initial"](chart_records["endpoint_raw"])
    twins, arrows = chart
    normalize = {dart: raw["normalized_slot"](arrows, dart) for dart in twins}
    normalized_chart = ({normalize[d]: normalize[e] for d, e in twins.items()},
                        {normalize[d]: arrow for d, arrow in arrows.items()})
    assert normalized_chart == raw["initial"](chart_records["endpoint_normalized"])
    assert chart_records["attaching_coefficients"] == [3, 0]


def main(word_path=None):
    curl, disk, intervals, feet, stage1, stage2, move5 = frozen_inputs()
    raw = runpy.run_path(str(BASE / "row1_move3_search/search.py"))
    context = fixed_context(curl, feet, stage1, stage2)
    chart, points, metadata = initial_points(raw, curl, disk, intervals)
    starting_points = points.copy()
    rename = {pure: joint for joint, pure, shift in move5["endpoint"]["signed_projection"]
              if joint != curl["pure_RI_raw"][0][0] and shift == 0}
    assert set(rename) == set(stage1["search"]["moves"][5]["diagram"]["crossing_labels"])
    source_level = intervals["levels"][-1]
    assert source_level["move"] == 6
    source_lengths = [(row["normalized_joint_subedges_printed_order"],
                       tuple(Fraction(*length) for length in row["subedge_lengths_from_named_dart"]))
                      for row in source_level["selected_feet"]]
    pure_feet = feet["inverse_levels_17_through_5"]
    assert pure_feet["6"] == pure_feet["7"]
    source_report = mark_report(raw, chart, points, metadata, None)
    source_report["lower_foot_paths"] = foot_report(
        raw, chart, stage1["search"]["moves"][5]["diagram"], pure_feet["6"],
        rename, points, source_lengths)
    assert source_report["coincidences"] == [tuple(group) for group in disk["coincidences"]]
    assert [r["ordered_marks"] for r in source_report["ordered_open_intervals"]] == [
        r["ordered_marks"] for r in source_level["ordered_open_intervals"]]
    assert [r["signs"] for r in source_report["ordered_open_intervals"]] == [
        r["signs"] for r in source_level["ordered_open_intervals"]]
    assert [r["unsigned"] for r in source_report["ordered_open_intervals"]] == [2, 2]
    if word_path is None:
        return source_report

    word_bytes = word_path.read_bytes()
    word = json.loads(word_bytes)
    certificate = word["certificate"]
    steps = certificate["moves"]
    expected_charts = certificate["levels"]
    assert word["success"] and len(steps) == 4
    assert [kind for kind, _ in steps] == ["mixed RIII"] * 3 + ["pure RIII"]
    assert len(expected_charts) == len(steps) + 1
    compare_chart(raw, chart, expected_charts[0])
    levels = [source_report]
    forward_records = []
    for step, expected_chart in zip(steps, expected_charts[1:], strict=True):
        kind, support = step
        face = tuple(map(packed, support))
        assert face in [raw["normalize_triangle"](f) for f in raw["walk_faces"](chart[0])]
        after = raw["type_three"](*chart, face)
        compare_chart(raw, after, expected_chart)
        mapping, strands = triangle_map(raw, face, chart, after)
        points = apply_map(mapping, points)
        level = mark_report(raw, after, points, metadata, step)
        assert level["cyclic_orders"] == source_report["cyclic_orders"]
        assert level["coincidences"] == source_report["coincidences"]
        assert level["ordered_open_intervals"] == source_report["ordered_open_intervals"]
        pure_level = 7 if kind == "pure RIII" else 6
        level["lower_foot_paths"] = foot_report(
            raw, after, stage1["search"]["moves"][pure_level - 1]["diagram"],
            pure_feet[str(pure_level)], rename, points, source_lengths)
        level["RIII_strands"] = strands
        level["changed_mark_rows"] = [new["mark"] for old, new in
                                      zip(levels[-1]["marks"], level["marks"], strict=True)
                                      if old != new]
        levels.append(level)
        forward_records.append((chart, mapping))
        chart = after

    assert chart == raw["initial"](certificate["endpoint"])
    for (before, mapping), level in zip(reversed(forward_records), reversed(levels[:-1]), strict=True):
        reverse_map = {new: old for old, new in mapping.items()}
        points = apply_map(reverse_map, points)
        assert mark_report(raw, before, points, metadata, None)["marks"] == level["marks"]
    assert points == starting_points
    endpoint_punctures = [row for row in levels[-1]["marks"] if row["kind"] == "puncture"]
    assert Counter(row["component"] for row in endpoint_punctures) == disk["disk_counts"]
    assert {c: sum(row["intersection_sign"] for row in endpoint_punctures if row["component"] == c)
            for c in disk["algebraic_intersections"]} == disk["algebraic_intersections"]
    return {
        "packet": "SSR-E03ag",
        "date": "2026-11-30 America/New_York",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "dispatch": "gpt-6.2-sol/ultra",
        "serving_telemetry": "unavailable",
        "request_baseline": "01ac1ed919b0488496fafc68fc53fa846051aaf8",
        "input_sha256": INPUTS,
        "word_sha256": sha256(word_bytes).hexdigest(),
        "pure_move_7_completed": True,
        "components": COMPONENTS,
        "disk_boundary": "I1 continuing to U2",
        "disk_unsigned_intersections": disk["disk_counts"],
        "disk_algebraic_intersections": disk["algebraic_intersections"],
        "retained_movie_context": context,
        "forward_word_count": 1,
        "reverse_word_count": 1,
        "exact_round_trip_at_every_level": True,
        "levels": levels,
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("word", nargs="?", type=Path, help="omit to verify marked move-six inputs")
    args = parser.parse_args()
    print(json.dumps(main(args.word), indent=1))
