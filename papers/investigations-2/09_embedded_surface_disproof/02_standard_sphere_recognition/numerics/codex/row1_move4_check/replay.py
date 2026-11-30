"""Independent reconstruction and exact rational replay of marked move 4."""

from collections import deque
from fractions import Fraction
from functools import cmp_to_key
from hashlib import sha256
from itertools import combinations, pairwise
import json
from pathlib import Path
import sys

BASE = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(BASE / "row1_move3_check"))
from replay import (
    Diagram, export, intersection, local_diagram, oriented_after, ray_cmp, rotate,
)


def crossing_map(chart):
    return [(c, *image) for (c, slot), image in sorted(chart.items()) if slot == 0]


def signed_data(diagram):
    slots = diagram.slots()
    size = len(diagram.words)
    self_writhe = [0] * size
    mixed = [[0] * size for _ in range(size)]
    for crossing, sign in diagram.signs.items():
        a, b = slots[crossing, 0], slots[crossing, 1]
        if a == b:
            self_writhe[a] += sign
        else:
            mixed[a][b] += sign
            mixed[b][a] += sign
    assert all(count % 2 == 0 for row in mixed for count in row)
    return {
        "self_writhe": self_writhe,
        "linking_matrix": [[value // 2 for value in row] for row in mixed],
    }


def flood(diagram, boundary):
    faces = diagram.faces(-1)
    face_of = {dart: face for face in faces for dart in face}
    cut = boundary | {diagram.mate[dart] for dart in boundary}
    assert len(cut) == 2 * len(boundary)
    inside = {face_of[min(boundary)]}
    pending = deque(inside)
    while pending:
        for dart in pending.popleft():
            if dart in cut:
                continue
            another = face_of[diagram.mate[dart]]
            if another not in inside:
                inside.add(another)
                pending.append(another)
    assert all(face_of[dart] in inside and face_of[diagram.mate[dart]] not in inside for dart in boundary)
    return inside


def local_arcs(diagram, inside, boundary):
    vertices = {dart[0] for face in inside for dart in face}
    interior_vertices = vertices - {dart[0] for dart in boundary}
    finite_edges = {dart: diagram.mate[dart] for face in inside for dart in face}
    finite_edges.update({mate: dart for dart, mate in list(finite_edges.items())})
    assert all(dart[0] in vertices and mate[0] in vertices for dart, mate in finite_edges.items())
    all_local_darts = {(c, s) for c in vertices for s in range(4)}
    ports = {dart: diagram.mate[dart] for dart in all_local_darts - set(finite_edges)}
    assert all(mate[0] not in vertices for mate in ports.values())
    clockwise = []
    start = dart = min(ports)
    while True:
        if dart in ports:
            clockwise.append(dart)
            dart = rotate(dart, -1)
        else:
            dart = rotate(finite_edges[dart], -1)
        if dart == start:
            break
    assert len(clockwise) == len(ports) and set(clockwise) == set(ports)
    entries = diagram.inwards()
    slots = diagram.slots()
    visited = set()
    oriented = []
    for start in clockwise:
        if start not in entries:
            continue
        dart = start
        word = []
        while True:
            assert dart not in visited
            visited.add(dart)
            assert dart in entries and slots[dart] == slots[start]
            word.append({
                "entry": dart,
                "passes_over": bool(dart[1] % 2),
                "crossing_sign": diagram.signs[dart[0]],
            })
            out = rotate(dart, 2)
            if out in ports:
                break
            dart = finite_edges[out]
        oriented.append({
            "component_slot": slots[start],
            "boundary_inside": (start, out),
            "exterior_mates": (ports[start], ports[out]),
            "oriented_visits": word,
        })
    assert visited == all_local_darts & entries
    return interior_vertices, clockwise, ports, oriented


def source_audit(diagram, pure_source, pure_target, pure_move):
    pure, walks = diagram.project(2)
    before, = pure_source.match(pure)
    support = tuple(before[tuple(dart)] for dart in pure_move)
    assert any(set(support) == set(face) for face in pure.faces(-1))
    sided = [walks[dart] for dart in support]
    for i, (_, arrival) in enumerate(sided):
        assert rotate(arrival, -1) == support[i - 1]
    boundary = {dart for path, _ in sided for dart in path}
    inside = flood(diagram, boundary)
    interior_crossings, port_order, ports, arcs = local_arcs(diagram, inside, boundary)
    assert len(inside) == 6 and interior_crossings == {21}
    assert len(ports) == 14 and len(arcs) == 7
    assert {arc["component_slot"] for arc in arcs} == {0, 2}
    assert [len(path) for path, _ in sided] == [3, 3, 5]
    target, = pure.triangle(support, -1).match(pure_target)
    literal, = pure_source.triangle(tuple(map(tuple, pure_move)), -1).match(pure_target)
    assert all(dart == other for dart, other in literal.items())
    assert all(target[before[dart]] == dart for dart in before)
    report = {
        "stage_pure_to_joint_source_map": crossing_map(before),
        "joint_pure_target_to_stage_map": crossing_map(target),
        "support_darts": support,
        "subdivided_sides": [
            {
                "side_darts": darts,
                "arrive": far,
                "height_bottom_to_top": darts[0][1] % 2 + far[1] % 2,
                "crossing_passes_over": [(dart[0], bool(dart[1] % 2)) for dart in (*darts, far)],
            } for darts, far in sided
        ],
        "interior_faces": sorted(inside),
        "strictly_interior_crossings": sorted(interior_crossings),
        "clockwise_boundary_ports_with_exterior_mates": [(dart, ports[dart]) for dart in port_order],
        "oriented_tangle_arcs": arcs,
        "source_invariants": signed_data(diagram),
    }
    return report, target


def height(arc, point):
    x, _ = point
    if arc == "Q":
        return min(3, max(-3, 4 * (x - 3)))
    return {"L": -2, "R": 2, "H": 0, "P": 3, "T": -1, "V": 1}[arc]


def boundary_position(point):
    x, y = point
    if y == -8:
        return x + 16
    if x == 16:
        return 32 + y + 8
    if y == 8:
        return 48 + 16 - x
    assert x == -16
    return 80 + 8 - y


def projected_arcs(moved):
    # The vertex lists follow the marked arcs' own orientations.
    return {
        "L": [(-8, -8), (8, 8)],
        "R": [(-8, 8), (8, -8)],
        "P": [(-16, -1), (16, -1)],
        "T": [(-2, -8), (Fraction(13, 4), Fraction(-11, 4)), (16, Fraction(-11, 4))],
        "V": [(16, Fraction(-19, 4)), (Fraction(21, 4), Fraction(-19, 4)), (2, -8)],
        "H": [(16, -6), (14, -6), (4, 2), (-4, 2), (-14, -6), (-16, -6)] if moved
             else [(16, -6), (-16, -6)],
        "Q": [(16, -4), (Fraction(25, 8), -4), (3, 4), (Fraction(23, 8), -4), (-16, -4)] if moved
             else [(16, -4), (-16, -4)],
    }


def rational_geometry(moved, labels):
    arcs = projected_arcs(moved)
    hits = {}
    for a, b in combinations(sorted(arcs), 2):
        crossings = sorted(found
                           for p, q in pairwise(arcs[a])
                           for r, s in pairwise(arcs[b])
                           if (found := intersection(p, q, r, s)) is not None)
        expected = labels.get((a, b), [])
        assert len(crossings) == len(expected), (a, b, crossings, expected)
        for label, (point, (tangent_a, tangent_b)) in zip(expected, crossings, strict=True):
            h_a, h_b = height(a, point), height(b, point)
            assert h_a != h_b
            rays = []
            for arc, h, tangent in ((a, h_a, tangent_a), (b, h_b, tangent_b)):
                rays.extend(((tangent, (arc, False, h)),
                             (tuple(-coordinate for coordinate in tangent), (arc, True, h))))
            rays.sort(key=cmp_to_key(ray_cmp))
            assert label not in hits
            hits[label] = point, tuple(ray[1] for ray in rays)
    assert len({point for point, _ in hits.values()}) == len(hits)
    directed_orders = {
        arc: tuple(sorted((c for c, (_, rays) in hits.items()
                           if any(ray[0] == arc for ray in rays)),
                          key=lambda c: hits[c][0][0], reverse=arc in ("H", "Q", "V")))
        for arc in arcs
    }
    order_at_boundary = [tag for _, tag in sorted(
        (boundary_position(point), (arc, end))
        for arc, path in arcs.items()
        for end, point in enumerate((path[0], path[-1]))
    )]
    return hits, directed_orders, order_at_boundary


SOURCE_LABELS = {
    ("H", "L"): [36], ("H", "R"): [29], ("H", "T"): [37], ("H", "V"): [28],
    ("L", "P"): [15], ("L", "Q"): [23], ("L", "R"): [14],
    ("P", "R"): [18], ("Q", "R"): [17], ("Q", "T"): [21],
    ("R", "T"): [5], ("R", "V"): [8],
}


TARGET_LABELS = SOURCE_LABELS | {
    ("H", "P"): [49, 50], ("H", "Q"): [51, 52, 53, 54], ("L", "Q"): [23, 55, 56],
    ("P", "Q"): [57, 58], ("Q", "R"): [59, 60, 17], ("Q", "T"): [21, 61, 62],
}


def moved_point(arc, point):
    x, y = point
    z = height(arc, point)
    g = min(8, max(0, Fraction(4, 5) * (14 - abs(x))))
    w = max(0, 1 - 2 * abs(z))
    b = min(1, Fraction(y + 8, 2), Fraction(8 - y, 12))
    return x, y + g * w * b


def verify_graph_images():
    original = projected_arcs(False)
    moved = projected_arcs(True)
    assert [moved_point("H", (x, -6)) for x in (16, 14, 4, -4, -14, -16)] == moved["H"]
    q_breakpoints = (16, Fraction(25, 8), 3, Fraction(23, 8), -16)
    assert [moved_point("Q", (x, -4)) for x in q_breakpoints] == moved["Q"]
    assert all(Fraction(-4, 5) <= Fraction(b[1] - a[1], b[0] - a[0]) <= Fraction(4, 5)
               for a, b in pairwise(moved["H"]))
    assert all(moved[arc] == shape and abs(height(arc, shape[0])) >= 1
               for arc, shape in original.items() if arc not in ("Q", "H"))


def chart_coordinates(hits):
    return {c: tuple(map(str, p)) for c, (p, _) in sorted(hits.items())}


def main():
    paths = ["row1_upper_common/receipt.json", "row1_movie/stage_1.json",
             "row1_move4_height/receipt.json"]
    raw = [(BASE / path).read_bytes() for path in paths]
    upper, stage, lift = (json.loads(data) for data in raw)
    joint = Diagram.read(upper["move3"]["endpoint"])
    moves = stage["search"]["moves"]
    pure_source, pure_target = [Diagram.read(moves[i]["diagram"]) for i in (2, 3)]
    source, target_map = source_audit(joint, pure_source, pure_target, moves[3]["move"][1])
    intersection_data, orders, ports = rational_geometry(False, SOURCE_LABELS)
    local_source = local_diagram(joint, intersection_data, orders, ports)
    old_edges, old_ports, old_signs, old_rays = local_source
    assert all(joint.mate[a] == b for a, b in old_edges)
    assert all(joint.signs[c] == sign for c, sign in old_signs.items())
    assert all(inward == ((c, i) in joint.inwards())
               for c, rays in old_rays.items() for i, (_, inward) in enumerate(rays))
    recorded_ports = dict(source["clockwise_boundary_ports_with_exterior_mates"])
    assert set(old_ports.values()) == set(recorded_ports)
    assert all(joint.mate[dart] == recorded_ports[dart] for dart in old_ports.values())
    source.update({
        "rational_source_coordinates": chart_coordinates(intersection_data),
        "rational_source_directed_visit_orders": orders,
        "rational_source_counterclockwise_ports": [(tag, old_ports[tag]) for tag in ports],
    })
    verify_graph_images()
    target_hits, target_orders, target_ports = rational_geometry(True, TARGET_LABELS)
    for advertised, rebuilt in (("source_xy", intersection_data), ("endpoint_xy", target_hits)):
        assert {int(c): tuple(xy) for c, xy in lift[advertised].items()} == chart_coordinates(rebuilt)
    joint_slots = joint.slots()
    for arc, row in lift["arcs"].items():
        orientation = 1 if arc in ("L", "R", "P", "T") else -1
        assert row["increasing_x_arrow"] == orientation
        assert orders[arc][::orientation] == tuple(row["before"])
        assert target_orders[arc][::orientation] == tuple(row["after"])
        oriented_near_ends = tuple(old_ports[arc, i] for i in (0, 1))
        assert tuple(joint.mate[d] for d in oriented_near_ends)[::orientation] == tuple(map(tuple, row["outside_darts"]))
        assert all(joint_slots[dart] == row["slot"] for dart in oriented_near_ends)
    assert target_ports == ports
    new_labels = sorted(set(target_hits) - set(intersection_data))
    assert new_labels == list(range(49, 63))
    local_target = local_diagram(joint, target_hits, target_orders, target_ports, old_slots=old_rays)
    endpoint, exterior = oriented_after(joint, local_source, local_target)
    assert len(endpoint.signs) == 61 and len(endpoint.faces(-1)) == 63
    assert all(joint.mate[old_ports[end]] == exterior[end] for end in ports)
    observed, = endpoint.match(Diagram.read(lift["joint_after_move4"]))
    assert all(dart == image for dart, image in observed.items())
    pure, _ = endpoint.project(2)
    lift_chart, = pure.match(pure_target)
    assert lift_chart == target_map
    assert crossing_map(lift_chart) == [tuple(row) for row in lift["signed_pure_chart"]]
    assert lift["framings_by_attaching_slot"] == {"2": 3, "3": 0}
    assert signed_data(joint) == signed_data(endpoint)
    assert all(set(joint.words[slot]) == set(endpoint.words[slot]) for slot in (1, 3))
    assert all(endpoint.mate[dart] == joint.mate[dart] for slot in (1, 3)
               for entry in joint.words[slot] for dart in (entry, rotate(entry, 2)))
    endpoint_check = {
        "coordinates": chart_coordinates(target_hits),
        "directed_visit_orders": target_orders,
        "counterclockwise_boundary_ports": [
            {"end": end, "before": old_ports[end], "after": local_target[1][end],
             "fixed_exterior_mate": exterior[end]}
            for end in ports
        ],
        "added_crossing_labels": new_labels,
        "joint_crossings": len(endpoint.signs),
        "joint_faces": len(endpoint.faces(-1)),
        "reconstructed_joint": export(endpoint),
        "full_proposed_chart_has_identity_label_and_slot_map": True,
        "full_component_arrow_multipliers": [1, 1, 1, 1],
        "pure_move4_chart": crossing_map(lift_chart),
        "unchanged_signed_diagnostics": signed_data(endpoint),
        "ambiently_transported_attaching_framings": {"2": 3, "3": 0},
    }
    evidence = {
        "input_sha256": {p: sha256(data).hexdigest() for p, data in zip(paths, raw, strict=True)},
        "source": source,
        "height_lift": endpoint_check,
    }
    print(json.dumps(evidence, indent=2))


if __name__ == "__main__":
    main()
