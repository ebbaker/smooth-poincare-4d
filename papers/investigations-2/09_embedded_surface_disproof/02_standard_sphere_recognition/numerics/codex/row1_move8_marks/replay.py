"""SSR-E03aj exact material transport and inverse on the frozen move-8 lift."""

import argparse
from collections import Counter, defaultdict
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
PRODUCTION = BASE / "row1_move8_faces/word.json"
INPUTS = {
    "row1_move7_faces/word.json":
        "33e6c22278ff61d2e0c6dfc5d59d3223bd1151485f1336be49128dd4c3b4938e",
    "row1_move7_marks/receipt.json":
        "3836ecd7ab5b290046cf31f0dc72fa414f4f110c7b15c0678ce2e8737dbbdfd3",
    "row1_move7_check/receipt.json":
        "dcc7fb21cdc873242b92b4dbdf2c6a7c424153d342c4f4b025cf120f7f4ca682",
    "row1_movie/stage_1.json":
        "af35b3abf265d7931dd1b65b21033444e5a32b6dadfd0fbb295d71b5005b726f",
    "row1_movie/stage_2.json":
        "dccdff45f69396cf5ff58a24ecf2fc833f83b72af1302b88afe95c354c697a9f",
    "row1_move5_feet/receipt.json":
        "bfab4a753c0f9e07f18ed24b48f98560eb64552311fa7211461ebeb6eae96f0d",
    "row1_move3_search/search.py":
        "271706d4a23455759b84ee9d0766addd78b32debf25deb28245e8f1803e07249",
    "row1_move7_marks/replay.py":
        "ab3276a396d73f45433c9e11e0368fcc54a7c7e62a75827f689d025269f1d34e",
}
COMPONENTS = ["I0", "I1", "m", "gamma_u"]
BIGON = [[8, 3], [50, 0]]
PENTAGON = [[8, 0], [29, 3], [35, 2], [13, 3], [50, 3]]
TRIANGLE = [[29, 3], [35, 2], [13, 3]]
FULL = (Fraction(0), Fraction(1))


def read_inputs():
    sources = {}
    for path, expected in INPUTS.items():
        data = (BASE / path).read_bytes()
        assert sha256(data).hexdigest() == expected, path
        if path.endswith(".json"):
            sources[path] = json.loads(data)
    return sources


def pack(dart):
    label, slot = dart
    assert 0 <= slot < 4
    return 4 * label + slot


def show(dart):
    return list(divmod(dart, 4))


def rational(value):
    return [value.numerator, value.denominator]


def normalize(raw, chart):
    twins, arrows = chart
    slots = {dart: raw["normalized_slot"](arrows, dart) for dart in twins}
    return slots, ({slots[d]: slots[e] for d, e in twins.items()},
                   {slots[d]: sign for d, sign in arrows.items()})


def edge(chart, dart):
    return [show(dart), show(chart[0][dart])]


def coordinates(level, convention):
    result = {}
    for row in level["marks"]:
        name = row["mark"]
        assert name not in result
        result[name] = (pack(row[f"dart_{convention}"]), pack(row[f"mate_{convention}"]),
                        Fraction(*row["fraction_from_dart_to_mate"]))
    assert len(result) == 21
    return result


def deletion_intervals(before, after, support):
    old_twins, old_arrows = before
    new_twins, new_arrows = after
    removed = {d // 4 for d in support}
    assert set(old_twins) - set(new_twins) == {4 * label + slot for label in removed
                                              for slot in range(4)}
    assert {d: old_arrows[d] for d in new_twins} == new_arrows
    mapping = {}
    changed_strands = []
    for start, finish in sorted(new_twins.items()):
        strand = [start]
        while old_twins[strand[-1]] // 4 in removed:
            next_dart = old_twins[strand[-1]] ^ 2
            assert next_dart not in strand
            strand.append(next_dart)
        assert old_twins[strand[-1]] == finish
        assert len(strand) in (1, 3)
        if len(strand) == 3 and new_arrows[start] < 0:
            changed_strands.append((strand, start))
        for i, old in enumerate(strand):
            assert old not in mapping
            mapping[old] = start, Fraction(i, len(strand)), Fraction(i + 1, len(strand))
    assert len(changed_strands) == 2
    return mapping, changed_strands


def interval_inverse(before, after, mapping):
    old_twins, old_arrows = before
    new_twins, new_arrows = after
    assert mapping.keys() == old_twins.keys()
    inverse = defaultdict(list)
    for old, (new, left, right) in mapping.items():
        assert 0 <= left < right <= 1
        assert old_arrows[old] == new_arrows[new]
        other, other_left, other_right = mapping[old_twins[old]]
        assert (other, other_left, other_right) == (new_twins[new], 1 - right, 1 - left)
        inverse[new].append((left, right, old))
    assert inverse.keys() == new_twins.keys()
    for intervals in inverse.values():
        intervals.sort()
        assert intervals[0][0] == 0 and intervals[-1][1] == 1
        assert all(a[1] == b[0] for a, b in zip(intervals, intervals[1:]))
    return inverse


def apply(before, after, points, mapping):
    result = {}
    for name, (dart, mate, t) in points.items():
        assert before[0][dart] == mate and 0 < t < 1
        new, left, right = mapping[dart]
        result[name] = new, after[0][new], left + (right - left) * t
    return result


def unapply(before, after, points, inverse):
    result = {}
    for name, (dart, mate, t) in points.items():
        assert after[0][dart] == mate
        (left, right, old), = (row for row in inverse[dart] if row[0] < t < row[1])
        result[name] = old, before[0][old], (t - left) / (right - left)
    return result


def projected_edge(raw, chart, start, pure_labels):
    strand, finish = raw["side"](chart[0], start, pure_labels)
    assert len(strand) == len(set(strand))
    return strand, finish


def pure_projection(raw, charts, old_projection, stage_chart, pure_level):
    pure_twins, pure_arrows = raw["initial"](stage_chart)
    records = {}
    for convention, chart in charts.items():
        label_map = old_projection[f"stage_to_{convention}_chart"]
        assert len(pure_twins) == 4 * len(label_map) == 60
        lookup = {4 * pure + i: 4 * full + (i + offset) % 4
                  for pure, full, offset in label_map for i in range(4)}
        kept = {dart & ~3 for dart in lookup.values()}
        for dart, mate in pure_twins.items():
            _, terminal = projected_edge(raw, chart, lookup[dart], kept)
            assert terminal == lookup[mate]
            assert pure_arrows[dart] == chart[1][lookup[dart]]
        records[convention] = lookup
    return {
        "pure_level": pure_level,
        "checked_darts_per_convention": len(pure_twins),
        "matched_both_arrows": True,
    }, records


def track_feet(raw, charts, points, projection, pure_feet, original, source, mapping):
    report = []
    for i, (expected, inherited) in enumerate(zip(pure_feet, original, strict=True), 1):
        name = f"foot-{i}"
        pure_dart, pure_mate = (pack(expected[key]) for key in ("dart", "mate"))
        assert expected["printed_arrow_sign_toward_dart"] == -1
        assert expected["induced_arrow_sign_toward_dart"] == 1
        row = dict(mark=name, pure_dart_then_pure_mate=[show(pure_dart), show(pure_mate)],
                   pure_direction_agreement_with_printed_I0=1,
                   pure_direction_agreement_with_disk_induced_I0=-1)
        values = {}
        for convention, chart in charts.items():
            lookup = projection[convention]
            kept = {dart & ~3 for dart in lookup.values()}
            path, terminal = projected_edge(raw, chart, lookup[pure_dart], kept)
            dart, mate, t = points[convention][name]
            assert dart in path and chart[0][dart] == mate
            assert terminal == lookup[pure_mate] and all(chart[1][d] == -1 for d in path)
            for point_name, (p, q, _) in points[convention].items():
                if point_name.startswith("disk-"):
                    assert p not in path and q not in path
            values[convention] = path.index(dart), t
            key = f"{convention}_joint_subedges_printed_order"
            row[key] = [edge(chart, d) for d in path]
            if mapping is not None:
                old_path = [pack(subedge[0]) for subedge in source[i - 1][key]]
                assert [mapping[convention][d] for d in old_path] == [
                    (d, *FULL) for d in path
                ]
        assert values["raw"] == values["normalized"]
        index, local_t = values["raw"]
        lengths = [Fraction(*value) for value in inherited["subedge_lengths_from_named_dart"]]
        assert len(lengths) == len(row["raw_joint_subedges_printed_order"]) and sum(lengths) == 1
        pure_t = sum(lengths[:index], Fraction(0)) + lengths[index] * local_t
        assert pure_t == Fraction(expected["normalized_subedge_position"]) == Fraction(1, 2)
        row.update(path_subedge_index=index, punctures_on_entire_pure_foot_edge=[],
                   subedge_lengths_from_named_dart=list(map(rational, lengths)),
                   fraction_along_pure_edge_from_named_dart=rational(pure_t))
        report.append(row)
    return report


def protected_movie(mark_reader, source_chart, source, pure, caps, feet):
    context = mark_reader["fixed_context"](source_chart, feet, pure, caps)
    assert context == source["retained_movie_context"]
    assert context["bands"] == ["23160407_2_1", "0a05_0_1"]
    assert pure["search"]["endpoint_maps"] == [context["signed_endpoint_map"]]
    assert caps["search"]["moves"][-1]["isolated_components"] == [1, 2, 0]
    context["cap_closure_order"] = ["U1", "U2", "U0"]
    choice = feet["first_underdetermination_with_exterior_convention"]
    transport, = (step for step in feet["local_strand_maps_6_through_17"]
                  if step["move_number"] == choice["inverse_move"])
    assert choice["inverse_move"] == 13
    assert transport["move"] == pure["search"]["moves"][12]["move"]
    assert transport["marks_using_central_subedge_matching"] == [1]
    pure_feet = feet["inverse_levels_17_through_5"]
    old = pure_feet["12"][1]
    new = pure_feet["13"][1]
    assert old["dart"] == choice["chosen_before_dart"] == [4, 1]
    assert transport["central_directed_subedge_map_before_to_after"].count(
        [old["dart"], new["dart"]]) == 1
    assert transport["central_directed_subedge_map_before_to_after"].count(
        [old["mate"], new["mate"]]) == 1
    assert old["normalized_subedge_position"] == new["normalized_subedge_position"] == "1/2"
    assert feet["forward_check"]["all_intermediate_marks_match_inverse"]
    assert feet["forward_check"]["recovers_literal_band_top_darts"]
    context["inverse_III_13_foot_2"] = {"choice": choice, "level_12": old, "level_13": new}
    return context


def checked_report(mark_reader, raw, chart, points, metadata, step, inherited, old_marks):
    rows = mark_reader["mark_report"](
        raw, chart, {name: (dart, t) for name, (dart, _, t) in points["raw"].items()},
        metadata, step)
    for convention in points:
        assert coordinates(rows, convention) == points[convention]
    for key in ("coincidences", "cyclic_orders", "ordered_open_intervals"):
        assert json.loads(json.dumps(rows[key])) == inherited[key], key
    names = Counter(row["kind"] for row in rows["marks"])
    assert names == {"port": 12, "puncture": 7, "foot": 2}
    punctures = [row for row in rows["marks"] if row["kind"] == "puncture"]
    rows["disk_unsigned_intersections"] = dict(Counter(row["component"] for row in punctures))
    rows["disk_algebraic_intersections"] = {
        component: sum(row["intersection_sign"] for row in punctures
                       if row["component"] == component)
        for component in rows["disk_unsigned_intersections"]
    }
    rows["mark_counts"] = dict(names)
    rows["distinct_points"] = sum(map(len, rows["cyclic_orders"].values()))
    assert rows["distinct_points"] == 19
    rows["changed_mark_rows"] = [b["mark"] for a, b in zip(old_marks, rows["marks"], strict=True)
                                 if a != b]
    return rows


def move_data(raw, chart):
    old_twins, old_arrows = chart
    bigon, pentagon, triangle = (tuple(map(pack, corners)) for corners in (BIGON, PENTAGON, TRIANGLE))
    faces = set(raw["walk_faces"](old_twins))
    assert bigon in faces and pentagon in faces
    assert [raw["crossing_sign"](old_arrows, 4 * label) for label in (8, 50)] == [-1, 1]
    middle = raw["delete_two"](old_twins, old_arrows, bigon)
    assert triangle in {raw["normalize_triangle"](face) for face in raw["walk_faces"](middle[0])}
    final = raw["type_three"](*middle, triangle)
    return [chart, middle, final], triangle


def main(word_path=None):
    sources = read_inputs()
    move7 = sources["row1_move7_faces/word.json"]["certificate"]["levels"][4]
    receipt = sources["row1_move7_marks/receipt.json"]
    inherited = receipt["levels"][-1]
    check = sources["row1_move7_check/receipt.json"]["endpoint"]
    pure = sources["row1_movie/stage_1.json"]
    feet = sources["row1_move5_feet/receipt.json"]
    caps = sources["row1_movie/stage_2.json"]
    pure_feet = feet["inverse_levels_17_through_5"]
    for name, support_mark in check["inherited_marks_on_or_in_next_support"].items():
        row, = (mark for mark in inherited["marks"] if mark["mark"] == name)
        for old, new in (("raw", "dart_raw"), ("mate_raw", "mate_raw"),
                         ("normalized", "dart_normalized"), ("mate_normalized", "mate_normalized"),
                         ("fraction", "fraction_from_dart_to_mate"), ("intersection_sign", "intersection_sign")):
            assert support_mark[old] == row[new]
    assert set(check["inherited_marks_on_or_in_next_support"]) == {"disk-3", "disk-6"}
    assert check["next_support"]["raw_interior_faces"] == [PENTAGON, BIGON]
    assert check["next_support"]["pure_move"] == pure["search"]["moves"][7]["move"]

    raw = runpy.run_path(str(BASE / "row1_move3_search/search.py"))
    marks = runpy.run_path(str(BASE / "row1_move7_marks/replay.py"))
    chart = raw["initial"](move7["endpoint_raw"])
    charts_raw, triangle = move_data(raw, chart)
    slots, normalized = zip(*(normalize(raw, diagram) for diagram in charts_raw), strict=True)
    assert normalized[0] == raw["initial"](move7["endpoint_normalized"])
    assert normalized[0] == raw["initial"](check["normalized_chart"])
    charts = [{"raw": r, "normalized": n} for r, n in zip(charts_raw, normalized, strict=True)]
    steps = [["mixed RII deletion", BIGON], ["pure RIII", TRIANGLE]]
    production_digest = None
    if word_path is not None:
        word_bytes = word_path.read_bytes()
        word = json.loads(word_bytes)
        assert word["success"]
        certificate = word["certificate"]
        assert certificate["moves"] == steps
        for diagram, recorded in zip(charts_raw, certificate["levels"], strict=True):
            marks["compare_chart"](raw, diagram, recorded)
        assert charts_raw[-1] == raw["initial"](certificate["endpoint"])
        production_digest = sha256(word_bytes).hexdigest()

    maps = [{}, {}]
    deleted_strands = {}
    for convention, support in (("raw", tuple(map(pack, BIGON))),
                                ("normalized", tuple(slots[0][pack(d)] for d in BIGON))):
        before, after = (diagram[convention] for diagram in charts[:2])
        mapping, strand_pieces = deletion_intervals(before, after, support)
        maps[0][convention] = mapping
        deleted_strands[convention] = [
            {"signed_component": before[1][start],
             "old_directed_subedges": [edge(before, d) for d in strand],
             "joined_directed_edge": edge(after, start),
             "joining_fractions": [[0, 1], [1, 3], [2, 3], [1, 1]]}
            for strand, start in strand_pieces
        ]
    assert maps[0]["normalized"] == {
        slots[0][d]: (slots[1][e], a, b) for d, (e, a, b) in maps[0]["raw"].items()
    }
    germs, triangle_strands = marks["triangle_map"](raw, triangle, *charts_raw[1:])
    maps[1]["raw"] = {d: (germs.get(d, d), *FULL) for d in charts_raw[1][0]}
    maps[1]["normalized"] = {
        slots[1][d]: (slots[2][e], a, b) for d, (e, a, b) in maps[1]["raw"].items()
    }
    for strand in triangle_strands:
        for side, i in (("before", 1), ("after", 2)):
            for key in (f"{side}_raw", f"exterior_mates_{side}_raw"):
                strand[key.replace("_raw", "_normalized")] = [
                    show(slots[i][pack(d)]) for d in strand[key]
                ]
    inverses = [
        {c: interval_inverse(charts[i][c], charts[i + 1][c], mapping[c]) for c in charts[i]}
        for i, mapping in enumerate(maps)
    ]
    points = [{c: coordinates(inherited, c) for c in charts[0]}]
    for i, mapping in enumerate(maps):
        points.append({c: apply(charts[i][c], charts[i + 1][c], points[-1][c], mapping[c])
                       for c in charts[i]})
    recovered = points[-1]
    for i in reversed(range(len(maps))):
        recovered = {c: unapply(charts[i][c], charts[i + 1][c], recovered[c], inverses[i][c])
                     for c in charts[i]}
        assert recovered == points[i]

    metadata = {row["mark"]: {key: row[key] for key in
                             ("kind", "signed_component", "intersection_sign") if key in row}
                for row in inherited["marks"]}
    source_feet = inherited["lower_foot_paths"]
    levels = []
    for i, (diagram, points_at_level, pure_level) in enumerate(zip(charts, points, (7, 7, 8), strict=True)):
        previous = levels[-1] if levels else inherited
        level = checked_report(marks, raw, diagram["raw"], points_at_level, metadata,
                               None if i == 0 else steps[i - 1], inherited, previous["marks"])
        stage_chart = pure["search"]["moves"][pure_level - 1]["diagram"]
        level["pure_projection"], projection = pure_projection(
            raw, diagram, move7["pure_projection"], stage_chart, pure_level)
        level["lower_foot_paths"] = track_feet(
            raw, diagram, points_at_level, projection, pure_feet[str(pure_level)], source_feet,
            previous["lower_foot_paths"], None if i == 0 else maps[i - 1])
        level["chart_comparison"] = {
            "darts_per_slot_convention": len(diagram["raw"][0]),
            "production_mates_and_signed_arrows_match": production_digest is not None,
        }
        assert level["disk_unsigned_intersections"] == receipt["disk_unsigned_intersections"]
        assert level["disk_algebraic_intersections"] == receipt["disk_algebraic_intersections"]
        levels.append(level)
    assert levels[0]["marks"] == inherited["marks"]
    assert levels[0]["lower_foot_paths"] == source_feet
    assert [level["crossings"] for level in levels] == [54, 52, 52]
    assert [level["changed_mark_rows"] for level in levels] == [
        [], ["disk-3", "disk-6"], ["Rplus", "disk-3"]
    ]
    levels[1]["RII_joined_strands"] = deleted_strands
    levels[2]["RIII_strands"] = triangle_strands
    context = protected_movie(marks, move7, receipt, pure, caps, feet)
    return {
        "packet": "SSR-E03aj",
        "date": "2026-11-30 America/New_York",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "dispatch": "gpt-6.2-sol/ultra",
        "serving_telemetry": "unavailable",
        "request_baseline": "01ac1ed919b0488496fafc68fc53fa846051aaf8",
        "input_sha256": INPUTS,
        "word_sha256": production_digest,
        "components": COMPONENTS,
        "disk_boundary": "I1 continuing to U2",
        "disk_unsigned_intersections": receipt["disk_unsigned_intersections"],
        "disk_algebraic_intersections": receipt["disk_algebraic_intersections"],
        "retained_movie_context": context,
        "forward_word_count": 1,
        "reverse_word_count": 1,
        "exact_round_trip_at_every_level": True,
        "round_trip_conventions": ["raw", "normalized"],
        "levels": levels,
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("word", nargs="?", type=Path, default=PRODUCTION)
    args = parser.parse_args()
    print(json.dumps(main(args.word), indent=1))
