"""Audit the cap disks and verified lower-movie prefix from signed receipts."""

from collections import defaultdict
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import sys

BASE = Path(__file__).resolve().parent.parent
# Reuse this reviewer's signed rotation reader, separate from E03j.
sys.path.insert(0, str(BASE / "row1_move3_check"))
from replay import Diagram, cycles, rotate


def check_identity(first, second):
    chart, = first.match(second)
    assert all(dart == image for dart, image in chart.items())


def face_data(diagram):
    faces = diagram.faces(-1)
    return faces, {dart: face for face in faces for dart in face}


def regions_cut_by(diagram, cap):
    faces, face_of = face_data(diagram)
    slots = diagram.slots()
    adjacent = defaultdict(set)
    for dart, mate in diagram.mate.items():
        if slots[dart] != cap:
            adjacent[face_of[dart]].add(face_of[mate])
    unvisited = set(faces)
    regions = []
    while unvisited:
        begin = min(unvisited)
        seen = {begin}
        pending = [begin]
        while pending:
            for other in adjacent[pending.pop()] - seen:
                seen.add(other)
                pending.append(other)
        unvisited -= seen
        regions.append(seen)
    regions_by_dart = {dart: i for i, region in enumerate(regions)
                       for face in region for dart in face}
    return regions, regions_by_dart


def orientation(diagram, cap, region, region_of):
    # Face walks with rotation -1 keep each face to the left of its dart.
    edge_sides = ((region_of[rotate(entry, 2)], region_of[diagram.mate[rotate(entry, 2)]])
                  for entry in diagram.words[cap])
    sides = {1 if left == region else -1 for left, right in edge_sides if region in (left, right)}
    normal, = sides
    return normal


def linking(diagram, cap):
    slots = diagram.slots()
    signed_totals = [0] * len(diagram.words)
    for c, sign in diagram.signs.items():
        under, over = slots[c, 0], slots[c, 1]
        if under != over and cap in (under, over):
            other = over if under == cap else under
            signed_totals[other] += sign
    assert all(value % 2 == 0 for value in signed_totals)
    return [value // 2 for value in signed_totals]


def walled_counts(diagram, cap):
    slots = diagram.slots()
    result = {key: {"counts": [0] * len(diagram.words), "signs_by_crossing": {}}
              for key in ("above", "below")}
    for c, sign in sorted(diagram.signs.items()):
        under, over = slots[c, 0], slots[c, 1]
        if cap == under:
            assert cap != over
            wall = result["above"]
            slot = over
        elif cap == over:
            wall = result["below"]
            slot = under
        else:
            continue
        wall["counts"][slot] += 1
        wall["signs_by_crossing"][c] = (slot, sign)
    for wall in result.values():
        sums = [0] * len(diagram.words)
        for slot, sign in wall["signs_by_crossing"].values():
            sums[slot] += sign
        assert sums == linking(diagram, cap)
    return result


def disk_edges(diagram, cap, normal_by_region, region_of):
    edges = {}
    for slot, word in enumerate(diagram.words):
        if slot == cap:
            continue
        for first, last in zip(word, cycles(word)):
            departure = rotate(first, 2)
            region = region_of[departure]
            assert region == region_of[diagram.mate[departure]]
            if region in normal_by_region:
                edges[first, last] = slot, normal_by_region[region]
    return edges


def count_punctures(edges, heights, component_count):
    counts, signed = [0] * component_count, [0] * component_count
    punctures = {}
    for edge, (slot, normal) in edges.items():
        start, end = (heights[d] for d in edge)
        if start * end < 0:
            up = 1 if end > start else -1
            sign = normal * up
            punctures[edge] = (slot, up, sign, (abs(start), abs(start) + abs(end)))
            counts[slot] += 1
            signed[slot] += sign
    return tuple(counts), signed, punctures


def full_disk(diagram, cap, region_ids, region_of, receipt):
    normal_by_region = {r: orientation(diagram, cap, r, region_of) for r in region_ids}
    edges = disk_edges(diagram, cap, normal_by_region, region_of)
    assert {(tuple(a), tuple(b), slot) for a, b, slot in receipt["all_interior_edges"]} == {
        (a, b, slot) for (a, b), (slot, _) in edges.items()}
    pins = set(d for edge in edges for d in edge)
    slots = diagram.slots()
    fixed = {}
    interior = defaultdict(list)
    for dart in sorted(pins):
        c, port = dart
        under, over = slots[c, 0], slots[c, 1]
        if cap in (under, over):
            fixed[dart] = 1 if port % 2 else -1
        else:
            interior[c].append(dart)
    assert set(interior) == set(receipt["interior_crossing_labels"])
    for darts in interior.values():
        darts.sort(key=lambda dart: dart[1] % 2)
    assert all(len(darts) == 2 and darts[0][1] % 2 == 0 and darts[1][1] % 2
               for darts in interior.values())
    realizable = set()
    for local_heights in product(((-2, -1), (-1, 1), (1, 2)), repeat=len(interior)):
        samples = fixed.copy()
        for darts, pair in zip(interior.values(), local_heights, strict=True):
            samples.update(zip(darts, pair, strict=True))
        counts, sums, _ = count_punctures(edges, samples, len(diagram.words))
        assert sums == linking(diagram, cap)
        realizable.add(counts)
    assert sorted(realizable) == [tuple(x) for x in receipt["possible_unsigned_counts"]]
    witnesses = []
    for row in receipt["witnesses"]:
        samples = {tuple(dart): height for dart, height in row["height_samples"]}
        assert set(samples) == pins
        assert all(samples[dart] == height for dart, height in fixed.items())
        assert all(samples[under] < samples[over] for under, over in interior.values())
        counts, sums, hits = count_punctures(edges, samples, len(diagram.words))
        assert counts == tuple(row["unsigned_counts"])
        assert sums == linking(diagram, cap)
        assert {edge: (slot, up, parameter) for edge, (slot, up, _, parameter) in hits.items()} == {
            (tuple(h["start"]), tuple(h["end"])):
                (h["slot"], h["direction_in_projection_height"], tuple(h["parameter"]))
            for h in row["intersections"]}
        witnesses.append({
            "unsigned_counts": counts,
            "oriented_punctures": [
                {"edge": edge, "slot": slot, "disk_sign": sign}
                for edge, (slot, _, sign, _) in sorted(hits.items())
            ],
        })
    return {
        "normal_by_region": normal_by_region,
        "unsigned_counts": sorted(realizable),
        "checked_witnesses": witnesses,
    }


def disk_audit(diagram, cap, record):
    regions, region_of = regions_cut_by(diagram, cap)
    face_refs = {index: frozenset(map(tuple, corners)) for index, corners in enumerate(record["faces"])}
    region_indices = {frozenset(map(frozenset, faces)): i for i, faces in enumerate(regions)}
    result = {}
    slots = diagram.slots()
    self_crossings = [c for c in diagram.signs if slots[c, 0] == slots[c, 1] == cap]
    if self_crossings:
        cross, = self_crossings
        construction = record["construction"]
        assert len(regions) == 3 and construction["crossing_for_cap_band"] == cross == 1
        assert len(set(region_of[cross, slot] for slot in range(4))) == 3
        lobe_sectors = [slot for slot in range(4) if region_of[cross, slot] != region_of[cross, (slot + 2) % 4]]
        assert lobe_sectors == construction["smoothing_corners"] == [0, 2]
        entries = diagram.inwards()
        assert all(((cross, slot) in entries) != ((cross, (slot + 1) % 4) in entries)
                   for slot in lobe_sectors)
        result["lobe_sectors"] = lobe_sectors
        result["normal_at_smoothing_sector"] = {
            slot: orientation(diagram, cap, region_of[cross, slot], region_of)
            for slot in lobe_sectors
        }
        result["self_crossing_sign"] = diagram.signs[cross]
        expected = [{region_of[cross, slot] for slot in lobe_sectors}]
    else:
        assert len(regions) == 2
        expected = [{i} for i in range(len(regions))]
        result["walled_lids"] = walled_counts(diagram, cap)
        assert {direction: row["counts"] for direction, row in result["walled_lids"].items()} ==             record["construction"]["walled_lid_unsigned_counts"]
    result["disk_choices"] = []
    found = []
    for row in record["disks"]:
        region_ids = [region_indices[frozenset(face_refs[i] for i in face_ids)]
                      for face_ids in row["projected_face_groups"]]
        result["disk_choices"].append(full_disk(diagram, cap, region_ids, region_of, row))
        found.append(set(region_ids))
    assert all(choice in expected for choice in found) and len(found) == len(expected)
    result["linking_vector"] = linking(diagram, cap)
    return result


def remove_bigon(diagram, support):
    a, b = tuple(support)
    labels = {a[0], b[0]}
    assert len(labels) == 2 and diagram.signs[a[0]] == -diagram.signs[b[0]]
    assert any(set(face) == support for face in diagram.faces(-1))
    assert all(dart[1] % 2 == diagram.mate[dart][1] % 2 for dart in support)
    return diagram.rebuild([tuple(d for d in word if d[0] not in labels) for word in diagram.words],
                           {c: s for c, s in diagram.signs.items() if c not in labels})


def movie_prefix(report, stage, belts):
    initial = Diagram.read(report["initial_chart"])
    first = Diagram.read(report["first_fixed_move"]["diagram"])
    assert report["initial_chart"] == belts["lower_saddle"]["projection_of_disk_boundary"]
    assert report["pinned_lower_circle"] == belts["lower_saddle"]["disk_section_darts_and_far_ends"]
    moves = stage["search"]["moves"]
    pure, _ = initial.project(3)
    check_identity(pure, Diagram.read(stage["start"]))
    first_support = tuple(map(tuple, moves[0]["move"][1]))
    check_identity(initial.triangle(first_support, -1), first)
    pure, _ = first.project(3)
    check_identity(pure, Diagram.read(moves[0]["diagram"]))
    old_bigon = set(map(tuple, moves[1]["supporting_faces"][0]))
    quad, = (face for face in first.faces(-1) if old_bigon.issubset(face))
    assert len(quad) == 4 and set(quad) == set(map(tuple, report["originally_blocked"]["decorated_face"]))
    inverse, mixed1, mixed2, repaired = report["repaired_trace"]
    inserted = Diagram.read(inverse["diagram"])
    inserted_labels = set(inverse["move"][-1])
    insertion_heads = set(map(tuple, inverse["move"][1:3]))
    assert insertion_heads <= set(quad)
    affected_darts = insertion_heads | {first.mate[dart] for dart in insertion_heads}
    assert affected_darts == {dart for dart in first.mate if first.mate[dart] != inserted.mate[dart]}
    slots = inserted.slots()
    assert all((slots[c, 0], slots[c, 1]) == (3, 0) for c in inserted_labels)
    inserted_bigon, = (set(face) for face in inserted.faces(-1)
                       if len(face) == 2 and {dart[0] for dart in face} == inserted_labels)
    check_identity(remove_bigon(inserted, inserted_bigon), first)
    prior = inserted
    for row in (mixed1, mixed2):
        after = Diagram.read(row["diagram"])
        support = tuple(map(tuple, row["move"][1]))
        check_identity(prior.triangle(support, -1), after)
        shadow, _ = after.project(3)
        check_identity(shadow, pure)
        prior = after
    final = Diagram.read(repaired["diagram"])
    check_identity(remove_bigon(prior, old_bigon), final)
    shadow, _ = final.project(3)
    check_identity(shadow, Diagram.read(moves[1]["diagram"]))
    triangle = tuple(map(tuple, moves[2]["supporting_faces"][0]))
    faces = final.faces(-1)
    assert not any(set(triangle) == set(face) for face in faces)
    actual_faces = {frozenset(face) for face in faces if set(triangle).intersection(face)}
    assert actual_faces == {
        frozenset(map(tuple, face)) for face in report["next_blocked"]["actual_faces"]}
    for proposed in report["next_blocked"]["permitted_mixed_triangles"]:
        support = tuple(map(tuple, proposed))
        advanced = final.triangle(support, -1)
        new_shadow, _ = advanced.project(3)
        check_identity(new_shadow, shadow)
    side_heads = []
    for start, next_corner in zip(triangle, cycles(triangle)):
        departures, arrive = final.walk(rotate(start, 1), shadow.signs)
        assert arrive == next_corner
        side_heads.append(tuple(final.mate[d] for d in departures))
    assert side_heads == [tuple(map(tuple, path)) for path in report["next_blocked"]["side_edge_heads"]]
    diagrams = {"initial": initial, "after_first": first, "repaired": final}
    for diagram in diagrams.values():
        assert len(diagram.faces(-1)) == len(diagram.signs) + 2
    return diagrams, {
        "checked_fixed_moves": [1, 2],
        "fixed_move_2_before_repair_face": quad,
        "fixed_move_3_expected_face": triangle,
        "fixed_move_3_actual_side_heads": side_heads,
        "adjacent_mixed_triangles_checked": report["next_blocked"]["permitted_mixed_triangles"],
    }


def main():
    paths = ("row1_lower_common/receipt.json", "row1_movie/stage_2.json", "row1_belts/receipt.json")
    raw = [(BASE / path).read_bytes() for path in paths]
    report, stage, belts = (json.loads(data) for data in raw)
    diagrams, prefix = movie_prefix(report, stage, belts)
    disks = {name: [disk_audit(diagram, cap, source) for cap, source in enumerate(report["disk_tests"][name])]
             for name, diagram in diagrams.items()}
    print(json.dumps({
        "input_sha256": {f: sha256(data).hexdigest() for f, data in zip(paths, raw, strict=True)},
        "movie": prefix,
        "disks": disks,
    }, indent=2))


if __name__ == "__main__":
    main()
