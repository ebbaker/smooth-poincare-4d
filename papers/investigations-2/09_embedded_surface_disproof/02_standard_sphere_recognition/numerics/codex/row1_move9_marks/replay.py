"""SSR-E03am exact marked replay of the move-9 preparation and accepted word."""

import argparse
from collections import defaultdict
from dataclasses import dataclass
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
INPUTS = {
    "row1_move8_faces/word.json":
        "7d61476164d41b93a281d75dc19db1744617da44b174050d9e9e418c3ea12580",
    "row1_move8_check/receipt.json":
        "67797d4319d76d9b9fe89fdf0345e0676b22867b0c466e5bee0efb7d204f4fea",
    "row1_move8_marks/receipt.json":
        "46607669aeefaa6e7e918b55145b58de7b75940614e8fefe894d6fc8d1cfc7cd",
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
    "row1_move8_marks/replay.py":
        "e34b75677d0cb5bb2abfb1a05c059220f7e11eb24ff4a2cf8acc38fc59827a64",
}
FIRST = ["mixed RIII", [[44, 1], [39, 0], [25, 1]]]
PURE_CORNERS = [[1, 0], [15, 2], [7, 1]]
ZERO, ONE = Fraction(0), Fraction(1)
FULL = (ZERO, ONE)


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


def ratio(value):
    return [value.numerator, value.denominator]


def edge(chart, dart):
    return [show(dart), show(chart[0][dart])]


def interpolate(x, source, target):
    a, b = source
    c, d = target
    return c + (d - c) * (x - a) / (b - a)


def complement(interval):
    return 1 - interval[1], 1 - interval[0]


@dataclass(frozen=True)
class Piece:
    source: tuple
    dart: int
    target: tuple


def birth_intervals(before, after, ports, added, points):
    assert set(after[0]) - set(before[0]) == {base + slot for base in added for slot in range(4)}
    assert set(before[0]) < set(after[0])
    mapping = {d: [Piece(FULL, d, FULL)] for d in before[0]}
    report = []
    for port in ports:
        mate = before[0][port]
        fractions = {name: t if d == port else 1 - t
                     for name, (d, _, t) in points.items() if d in (port, mate)}
        furthest = max(fractions.values(), default=ZERO)
        cuts = (ZERO, (1 + furthest) / 2, (3 + furthest) / 4, ONE)
        assert furthest < cuts[1] < cuts[2] < 1
        subedges = [port]
        for _ in range(2):
            crossing = after[0][subedges[-1]]
            assert crossing & ~3 in added
            subedges.append(crossing ^ 2)
        assert after[0][subedges[-1]] == mate
        assert {after[0][d] & ~3 for d in subedges[:2]} == added
        forward = [Piece((cuts[i], cuts[i + 1]), d, FULL) for i, d in enumerate(subedges)]
        mapping[port] = forward
        mapping[mate] = [Piece(complement(p.source), after[0][p.dart], FULL)
                         for p in reversed(forward)]
        report.append({
            "before_ordered_edge": edge(before, port),
            "furthest_mark_fraction": ratio(furthest),
            "marks_in_support_direction": {k: ratio(v) for k, v in fractions.items()},
            "birth_sites_from_ordered_dart": [ratio(cut) for cut in cuts[1:-1]],
            "birth_sites_from_mate_in_reverse_order": [ratio(1 - cut) for cut in cuts[2:0:-1]],
            "after_ordered_subedges": [edge(after, d) for d in subedges],
        })
    return mapping, report


def inverse_map(before, after, mapping):
    assert mapping.keys() == before[0].keys()
    inverse = defaultdict(list)
    for dart, pieces in mapping.items():
        for piece in pieces:
            assert before[1][dart] == after[1][piece.dart]
            assert Piece(complement(piece.source), after[0][piece.dart], complement(piece.target)) in (
                mapping[before[0][dart]])
            inverse[piece.dart].append(Piece(piece.target, dart, piece.source))
    assert inverse.keys() == after[0].keys()
    for full_map in (mapping, inverse):
        for pieces in full_map.values():
            portions = sorted(piece.source for piece in pieces)
            assert portions[0][0] == 0 and portions[-1][1] == 1
            assert all(0 <= a < b <= 1 for a, b in portions)
            assert all(x[1] == y[0] for x, y in zip(portions, portions[1:]))
    return inverse


def map_points(before, after, mapping, points):
    result = {}
    for name, (dart, mate, t) in points.items():
        assert before[0][dart] == mate and 0 < t < 1
        piece, = (piece for piece in mapping[dart] if piece.source[0] < t < piece.source[1])
        result[name] = piece.dart, after[0][piece.dart], interpolate(t, piece.source, piece.target)
    return result


def replay_move(raw, old, move):
    twins, arrows = old
    kind, support = move
    if kind == "inverse mixed RII":
        ports = tuple(map(pack, support["ports"]))
        bases = tuple(4 * label for label in support["new_labels"])
        assert len(set(bases)) == 2
        assert ports[0] != ports[1] and twins[ports[0]] != ports[1]
        return raw["insert_two"](twins, arrows, *ports, *bases)
    face = tuple(map(pack, support))
    if kind == "mixed RII deletion":
        return raw["delete_two"](twins, arrows, face)
    assert kind in ("mixed RIII", "pure RIII")
    assert face in {raw["normalize_triangle"](f) for f in raw["walk_faces"](twins)}
    return raw["type_three"](twins, arrows, face)


def step_maps(raw, marks, old_marks, charts, slots, points, move):
    kind, support = move
    old, new = charts
    raw_old, raw_new = old["raw"], new["raw"]
    old_slots, new_slots = slots
    maps = {}
    reported = {}
    if kind == "inverse mixed RII":
        added = {4 * label for label in support["new_labels"]}
        ports = tuple(map(pack, support["ports"]))
        for convention, ordered_ports in (("raw", ports), ("normalized", [old_slots[d] for d in ports])):
            maps[convention], reported[convention] = birth_intervals(
                old[convention], new[convention], ordered_ports, added, points[convention])
    elif kind == "mixed RII deletion":
        face = tuple(map(pack, support))
        for convention, support_face in (("raw", face), ("normalized", [old_slots[d] for d in face])):
            before, after = old[convention], new[convention]
            intervals, strands = old_marks["deletion_intervals"](before, after, support_face)
            maps[convention] = {d: [Piece(FULL, e, (a, b))] for d, (e, a, b) in intervals.items()}
            reported[convention] = [
                {"before_subedges": [edge(before, d) for d in path], "after_edge": edge(after, start)}
                for path, start in strands
            ]
    else:
        face = tuple(map(pack, support))
        germs, strands = marks["triangle_map"](raw, face, raw_old, raw_new)
        maps["raw"] = {d: [Piece(FULL, germs.get(d, d), FULL)] for d in raw_old[0]}
        reported = {"raw": strands}
    conjugated = {
        old_slots[d]: [Piece(p.source, new_slots[p.dart], p.target) for p in pieces]
        for d, pieces in maps["raw"].items()
    }
    assert maps.get("normalized", conjugated) == conjugated
    maps["normalized"] = conjugated
    return maps, reported


def projection_data(raw, old_marks, charts, slots, canonical, stage_chart, level):
    raw_darts = {normal: old for old, normal in slots.items()}
    descriptor = {
        "stage_to_normalized_chart": canonical,
        "stage_to_raw_chart": [[pure, full, raw_darts[4 * full + offset] % 4]
                               for pure, full, offset in canonical],
    }
    return old_marks["pure_projection"](raw, charts, descriptor, stage_chart, level)


def interpolation(knots, t):
    for (a, c), (b, d) in zip(knots, knots[1:]):
        if a <= t <= b:
            return interpolate(t, (a, b), (c, d))
    raise ValueError(f"foot coordinate not covered at {t}")


def transport_profile(profile, mapping):
    """Push the pure-edge material coordinate through the same local maps."""
    result = defaultdict(dict)
    for dart, knots in profile.items():
        for piece in mapping[dart]:
            left, right = piece.source
            samples = [left, *(a for a, _ in knots if left < a < right), right]
            for t in samples:
                local = interpolate(t, piece.source, piece.target)
                pure = interpolation(knots, t)
                assert result[piece.dart].setdefault(local, pure) == pure
    return {dart: sorted(knots.items()) for dart, knots in result.items()}


def compare_profiles(before, after):
    assert before.keys() == after.keys()
    for dart, knots in before.items():
        other = after[dart]
        sites = {t for t, _ in knots + other}
        assert all(interpolation(knots, t) == interpolation(other, t) for t in sites)


def foot_paths(raw, charts, projection, points, pure_feet, old_foot_report, prior_profiles, maps):
    feet, profiles = [], {}
    for i, expected in enumerate(pure_feet, 1):
        name = f"foot-{i}"
        pure_dart, pure_mate = (pack(expected[key]) for key in ("dart", "mate"))
        assert expected["printed_arrow_sign_toward_dart"] == -1
        assert expected["induced_arrow_sign_toward_dart"] == 1
        report = {
            "mark": name,
            "pure_dart_then_pure_mate": [show(pure_dart), show(pure_mate)],
            "pure_direction_agreement_with_printed_I0": 1,
            "pure_direction_agreement_with_disk_induced_I0": -1,
        }
        profiles[name] = {}
        material = {}
        for convention, chart in charts.items():
            lookup = projection[convention]
            retained = {dart & ~3 for dart in lookup.values()}
            path, finish = raw["side"](chart[0], lookup[pure_dart], retained)
            assert finish == lookup[pure_mate] and all(chart[1][d] == -1 for d in path)
            coordinates = points[convention]
            dart, mate, fraction = coordinates[name]
            assert dart in path and chart[0][dart] == mate, (name, convention, edge(chart, dart))
            if prior_profiles is None:
                inherited = old_foot_report[i - 1]
                assert [edge(chart, d) for d in path] == inherited[f"{convention}_joint_subedges_printed_order"]
                lengths = [Fraction(*pair) for pair in inherited["subedge_lengths_from_named_dart"]]
                profile = {}
                prefix = ZERO
                for d, length in zip(path, lengths, strict=True):
                    profile[d] = [(ZERO, prefix), (ONE, prefix + length)]
                    prefix += length
            else:
                profile = transport_profile(prior_profiles[name][convention], maps[convention])
            assert set(profile) == set(path), (name, convention, path, sorted(profile))
            start = ZERO
            for d in path:
                knots = profile[d]
                assert knots[0] == (ZERO, start) and knots[-1][0] == ONE
                assert all(a < b and c < e for (a, c), (b, e) in zip(knots, knots[1:]))
                start = knots[-1][1]
            assert start == ONE
            punctures = [n for n, (d, e, _) in coordinates.items()
                         if n.startswith("disk-") and (d in path or e in path)]
            assert not punctures
            pure_fraction = interpolation(profile[dart], fraction)
            assert pure_fraction == Fraction(expected["normalized_subedge_position"])
            profiles[name][convention] = profile
            report[f"{convention}_joint_subedges_printed_order"] = [edge(chart, d) for d in path]
            material[convention] = (path.index(dart), pure_fraction, [profile[d] for d in path])
        assert material["raw"] == material["normalized"]
        index, pure_fraction, knots = material["raw"]
        report.update(
            path_subedge_index=index, punctures_on_entire_pure_foot_edge=[],
            subedge_lengths_from_named_dart=[ratio(values[-1][1] - values[0][1]) for values in knots],
            fraction_along_pure_edge_from_named_dart=ratio(pure_fraction),
            pure_coordinate_knots_by_ordered_subedge=[
                [[ratio(t), ratio(pure_t)] for t, pure_t in values] for values in knots],
        )
        feet.append(report)
    return feet, profiles


def cycle_key(darts):
    return min(darts[i:] + darts[:i] for i in range(len(darts)))


def support(raw, charts, projection, points, record):
    report = {}
    for convention, chart in charts.items():
        retained = {dart & ~3 for dart in projection[convention].values()}
        corners = tuple(projection[convention][pack(d)] for d in PURE_CORNERS)
        sides = [raw["side"](chart[0], corner, retained)[0] for corner in corners]
        report[convention] = [[edge(chart, d) for d in side] for side in sides]
        assert report[convention] == record[f"side_edges_{convention}"]
        boundary = {d for side in sides for d in side}
        report[f"{convention}_boundary_marks"] = [
            name for name, (d, mate, _) in points[convention].items()
            if d in boundary or mate in boundary
        ]
        faces = {cycle_key(face) for face in raw["walk_faces"](chart[0])}
        inside = {cycle_key(tuple(map(pack, face))) for face in record[f"interior_faces_{convention}"]}
        assert inside <= faces
        interior_corners = {d for face in inside for d in face}
        report[f"{convention}_interior_marks"] = [
            name for name, (d, mate, _) in points[convention].items()
            if all(raw["rotate"](end, -1) in interior_corners for end in (d, mate))
        ]
    lengths = [len(side) for side in report["raw"]]
    assert lengths == [len(side) for side in report["normalized"]] == record["side_lengths"]
    for region in ("boundary", "interior"):
        assert report[f"raw_{region}_marks"] == report[f"normalized_{region}_marks"]
    report["side_lengths"] = lengths
    return report


def first_checks(levels):
    assert levels[0]["move_9_support"]["side_lengths"] == [1, 4, 2]
    assert levels[1]["move_9_support"]["side_lengths"] == [2, 3, 2]
    assert levels[1]["changed_mark_rows"] == ["disk-1"]
    for level, expected_mate in zip(levels, ([39, 3], [25, 1])):
        rows = {row["mark"]: row for row in level["marks"]}
        for convention in ("raw", "normalized"):
            assert level["move_9_support"][f"{convention}_interior_marks"] == ["disk-6"]
            assert level["move_9_support"][f"{convention}_boundary_marks"] == ["disk-1"]
            assert rows["disk-1"][f"dart_{convention}"] == [40, 2]
            assert rows["disk-1"][f"mate_{convention}"] == expected_mate
            assert rows["disk-6"][f"dart_{convention}"] == [20, 1]
            assert rows["disk-6"][f"mate_{convention}"] == [37, 0]
        assert rows["disk-1"]["fraction_from_dart_to_mate"] == [2, 3]
        assert rows["disk-6"]["fraction_from_dart_to_mate"] == [1, 2]
        assert rows["disk-1"]["intersection_sign"] == -1 and rows["disk-6"]["intersection_sign"] == 1


def main(word_path):
    sources = read_inputs()
    source_chart = sources["row1_move8_faces/word.json"]["certificate"]["levels"][-1]
    source_marking = sources["row1_move8_marks/receipt.json"]
    inherited = source_marking["levels"][-1]
    independently_checked = sources["row1_move8_check/receipt.json"]
    stage1 = sources["row1_movie/stage_1.json"]
    stage2 = sources["row1_movie/stage_2.json"]
    pure_feet = sources["row1_move5_feet/receipt.json"]
    assert independently_checked["exact_production_chart_agreement"]
    check = independently_checked["levels"][-1]
    assert {m["mark"]: m for m in check["marks"]} == {m["mark"]: m for m in inherited["marks"]}
    assert stage1["search"]["moves"][8]["move"] == ["RIII", PURE_CORNERS]

    raw = runpy.run_path(str(BASE / "row1_move3_search/search.py"))
    marks = runpy.run_path(str(BASE / "row1_move7_marks/replay.py"))
    old_marks = runpy.run_path(str(BASE / "row1_move8_marks/replay.py"))
    assert old_marks["protected_movie"](
        marks, source_chart, {"retained_movie_context": {
            key: value for key, value in source_marking["retained_movie_context"].items()
            if key not in ("inverse_III_13_foot_2", "cap_closure_order")
        }}, stage1, stage2, pure_feet) == source_marking["retained_movie_context"]

    word_bytes = word_path.read_bytes()
    word = json.loads(word_bytes)
    moves = word["certificate"]["moves"]
    assert 1 <= len(moves) <= 24
    assert moves[0][0] == FIRST[0]
    assert raw["normalize_triangle"](tuple(map(pack, moves[0][1]))) == tuple(map(pack, FIRST[1]))
    assert sum(move[0] == "inverse mixed RII" for move in moves) <= 4
    assert all(move[0] != "pure RIII" for move in moves[:-1])
    completed = moves[-1][0] == "pure RIII"
    assert word["success"] == completed

    initial_raw = raw["initial"](source_chart["endpoint_raw"])
    metadata = {row["mark"]: {key: row[key] for key in
                             ("kind", "signed_component", "intersection_sign") if key in row}
                for row in inherited["marks"]}
    points = {c: old_marks["coordinates"](inherited, c) for c in ("raw", "normalized")}
    canonical = source_chart["pure_projection"]["stage_to_normalized_chart"]
    raw_chart = initial_raw
    levels, undo = [], []
    foot_profiles = None
    pure_level = 8
    for i, (move, record) in enumerate(zip([None] + moves, word["certificate"]["levels"], strict=True)):
        strand_maps = None
        if move is None:
            slots, normal = old_marks["normalize"](raw, raw_chart)
            chart = {"raw": raw_chart, "normalized": normal}
            assert normal == raw["initial"](source_chart["endpoint_normalized"])
            assert normal == raw["initial"](check["normalized_chart"])
        else:
            before, before_slots = chart, slots
            raw_chart = replay_move(raw, raw_chart, move)
            slots, normal = old_marks["normalize"](raw, raw_chart)
            chart = {"raw": raw_chart, "normalized": normal}
            maps, strand_maps = step_maps(raw, marks, old_marks, (before, chart),
                                          (before_slots, slots), points, move)
            inverse = {c: inverse_map(before[c], chart[c], maps[c]) for c in chart}
            undo.append((before, chart, points, foot_profiles, inverse))
            points = {c: map_points(before[c], chart[c], maps[c], points[c]) for c in chart}
            pure_level = 9 if move[0] == "pure RIII" else 8
        marks["compare_chart"](raw, raw_chart, record)
        stage = stage1["search"]["moves"][pure_level - 1]["diagram"]
        pure_check, projection = projection_data(raw, old_marks, chart, slots, canonical, stage, pure_level)
        previous = levels[-1] if levels else inherited
        level = old_marks["checked_report"](
            marks, raw, raw_chart, points, metadata, move, inherited, previous["marks"])
        assert level["disk_unsigned_intersections"] == source_marking["disk_unsigned_intersections"]
        assert level["disk_algebraic_intersections"] == source_marking["disk_algebraic_intersections"]
        assert level["mark_counts"] == {"port": 12, "puncture": 7, "foot": 2}
        saved_feet = pure_feet["inverse_levels_17_through_5"][str(pure_level)]
        level["lower_foot_paths"], foot_profiles = foot_paths(
            raw, chart, projection, points, saved_feet, inherited["lower_foot_paths"],
            foot_profiles, None if i == 0 else maps)
        level["pure_projection"] = pure_check
        level["chart_match_darts_per_convention"] = len(raw_chart[0])
        if pure_level == 8:
            level["move_9_support"] = support(raw, chart, projection, points, record)
        if strand_maps is not None:
            level["local_strand_maps"] = strand_maps
        levels.append(level)
    assert raw_chart == raw["initial"](word["certificate"]["endpoint"])
    for before, after, prior, prior_profiles, inverse in reversed(undo):
        points = {c: map_points(after[c], before[c], inverse[c], points[c]) for c in after}
        assert points == prior
        for name, profiles in foot_profiles.items():
            for convention, profile in profiles.items():
                recovered = transport_profile(profile, inverse[convention])
                compare_profiles(prior_profiles[name][convention], recovered)
        foot_profiles = prior_profiles
    first_checks(levels)
    return {
        "packet": "SSR-E03am",
        "date": "2026-11-30 America/New_York",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "dispatch": "gpt-6.2-sol/ultra",
        "serving_telemetry": "unavailable",
        "request_baseline": "2fe7e3148bd4",
        "input_sha256": INPUTS,
        "producer_word_sha256": sha256(word_bytes).hexdigest(),
        "pure_move_9_completed": completed,
        "births": sum(move[0] == "inverse mixed RII" for move in moves),
        "components": source_marking["components"],
        "disk_boundary": source_marking["disk_boundary"],
        "retained_movie_context": source_marking["retained_movie_context"],
        "round_trip_conventions": ["raw", "normalized"],
        "exact_round_trip_at_every_level": True,
        "exact_pure_foot_coordinate_round_trip": True,
        "levels": levels,
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("word", nargs="?", type=Path, default=BASE / "row1_move9_faces/word.json")
    args = parser.parse_args()
    print(json.dumps(main(args.word), indent=1))
