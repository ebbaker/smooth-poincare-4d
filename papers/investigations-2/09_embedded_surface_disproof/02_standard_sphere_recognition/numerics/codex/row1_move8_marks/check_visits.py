"""Reconstruct the marked move-8 lift from the ordered visits of the four components."""

from fractions import Fraction
from pathlib import Path
import runpy


BASE = Path(__file__).resolve().parent.parent
VISITS = runpy.run_path(str(BASE / "row1_move7_marks/check_visits.py"))
read = VISITS["read"]
DELETED = {8, 50}
TRIANGLE = [(29, 3), (35, 2), (13, 3)]


def starting_points(cycles, rows):
    positions = VISITS["directors"](cycles)
    points = {}
    for row in rows:
        component, index, forward = positions[tuple(row["dart_raw"])]
        assert positions[tuple(row["mate_raw"])] == (component, index, not forward)
        fraction = Fraction(*row["fraction_from_dart_to_mate"])
        points[row["mark"]] = component, index, forward, fraction
    assert len(points) == len(rows) == 21
    return points


def delete_bigon(cycles, points):
    """A run of three old intervals between surviving visits maps to equal thirds."""
    survivors, interval_map = [], {}
    joined = []
    for component, cycle in enumerate(cycles):
        kept = [i for i, visit in enumerate(cycle) if visit[0] not in DELETED]
        survivors.append([cycle[i] for i in kept])
        for new_index, i in enumerate(kept):
            j = kept[(new_index + 1) % len(kept)]
            width = (j - i) % len(cycle)
            assert width in (1, 3)
            if width == 3:
                assert {cycle[(i + k) % len(cycle)][0] for k in (1, 2)} == DELETED
                joined.append(component)
            for k in range(width):
                interval_map[component, (i + k) % len(cycle)] = new_index, k, width
    assert joined == [0, 2]
    result = {}
    for name, (component, index, forward, t) in points.items():
        new_index, k, width = interval_map[component, index]
        offset = k if forward else width - 1 - k
        result[name] = component, new_index, forward, (offset + t) / width
    return survivors, result


def reconstruct():
    before = read("row1_move7_faces/word.json")["certificate"]["levels"][-1]
    rows = read("row1_move7_marks/receipt.json")["levels"][-1]["marks"]
    cycles = VISITS["visits"](before["endpoint_raw"])
    points = starting_points(cycles, rows)
    joined, transported = delete_bigon(cycles, points)
    moved = VISITS["swap_visits"](joined, TRIANGLE)
    return [(cycles, points), (joined, transported), (moved, transported)]


def inspect_next_support(cycles, points, projection):
    """Read the two sides of each edge directly from the final cyclic visits."""
    positions = VISITS["directors"](cycles)
    rotate = VISITS["rotate"]

    def mate(dart):
        component, i, forward = positions[dart]
        strand = cycles[component]
        return strand[(i + 1) % len(strand)] if forward else rotate(strand[i], 2)

    labels = {pure: joint for pure, joint, rotation in projection if rotation == 0}
    assert len(labels) == len(projection) == 15
    move = read("row1_movie/stage_1.json")["search"]["moves"][8]["move"]
    assert move == ["RIII", [[1, 0], [15, 2], [7, 1]]]
    sides = []
    for label, slot in move[1]:
        dart = labels[label], slot
        side = [dart]
        while mate(dart)[0] not in labels.values():
            dart = rotate(mate(dart), 2)
            assert dart not in side
            side.append(dart)
        sides.append(side)
    assert sides == [[(25, 0)], [(35, 2), (37, 3), (40, 2), (39, 1)], [(0, 1), (20, 0)]]

    def face_at(dart):
        face = [dart]
        next_dart = mate(rotate(dart, 1))
        while next_dart != dart:
            assert next_dart not in face
            face.append(next_dart)
            next_dart = mate(rotate(next_dart, 1))
        i = face.index(min(face))
        return tuple(face[i:] + face[:i])

    boundary = {d for side in sides for d in side}
    interior = {face_at(d) for d in boundary}
    # Each nonboundary edge of these three faces has its other side in the union.
    for face in interior:
        for d in face:
            if d not in boundary:
                assert mate(d) not in boundary and face_at(mate(d)) in interior
    assert sorted(map(len, interior)) == [2, 3, 6]
    bigon, triangle, _ = sorted(interior, key=len)
    assert bigon == ((39, 2), (40, 2))
    assert triangle == ((20, 0), (37, 0), (35, 2))
    assert all(slot % 2 == 0 for _, slot in bigon + triangle)
    marks = VISITS["marked_edges"](cycles, points)
    assert {k for k, (a, b, _) in marks.items() if a in boundary or b in boundary} == {"disk-1"}
    assert {k for k, (a, b, _) in marks.items() if face_at(a) in interior
            and face_at(b) in interior} == {"disk-6"}
    exterior = {face_at(mate(d)) for d in boundary}
    exterior_triangles = {face for face in exterior if len(face) == 3}
    assert exterior_triangles == {((0, 2), (38, 0), (25, 3)), ((25, 1), (44, 1), (39, 0))}
    mixed_triangles = [face for face in exterior_triangles
                       if any(label not in labels.values() for label, _ in face)
                       and sum(slot % 2 for _, slot in face) in (1, 2)]
    assert mixed_triangles == [((25, 1), (44, 1), (39, 0))]


def main():
    geometry = read("row1_move8_faces/word.json")["certificate"]["levels"]
    material = read("row1_move8_marks/receipt.json")["levels"]
    inherited = {p["mark"]: p for p in read("row1_move7_marks/receipt.json")["levels"][-1]["marks"]}
    for (cycles, points), chart, level in zip(reconstruct(), geometry, material, strict=True):
        rows = {p["mark"]: p for p in level["marks"]}
        assert rows.keys() == inherited.keys() == points.keys()
        VISITS["check_partition"](points)
        for convention, strands in (("raw", cycles), ("normalized", VISITS["normalized_cycles"](cycles))):
            VISITS["check_chart"](strands, chart["endpoint_" + convention])
            for name, (tail, head, t) in VISITS["marked_edges"](strands, points).items():
                p = rows[name]
                assert tuple(p["dart_" + convention]) == tail
                assert tuple(p["mate_" + convention]) == head
                assert Fraction(*p["fraction_from_dart_to_mate"]) == t
                assert p["signed_component"] == inherited[name]["signed_component"]
                assert p.get("intersection_sign") == inherited[name].get("intersection_sign")
    inspect_next_support(cycles, points, geometry[-1]["pure_projection"]["stage_to_raw_chart"])
    print("All 21 positions, both coincidences and the two foot intervals agree at all three levels.")
    print("Move 9 has sides (1,4,2), with puncture 1 on the boundary and 6 in the interior.")


if __name__ == "__main__":
    main()
