"""SSR-E03ac. Transport seven disk punctures and twelve ports by exact maps."""

from collections import Counter, defaultdict
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import runpy

from spherogram.links import simplify


HERE = Path(__file__).resolve().parent
BASE = HERE.parents[1]
DISK = HERE.parent / "receipt.json"
SOURCE = BASE / "row1_move4_face_replay/receipt.json"
WORD = BASE / "row1_move5_faces/receipt.json"
CHECK = BASE / "row1_move5_check/receipt.json"
CURL = BASE / "row1_curl6/receipt.json"
X = runpy.run_path(str(CHECK.with_name("replay.py")))
W = runpy.run_path(str(WORD.with_name("search.py")))
RAW = W["raw"]
READER, MOVIE = X["reader"], X["movie"]
read, label, shift = X["read"], X["label"], X["shift"]
arrows, edges, cycle = X["arrow_map"], X["edge_map"], X["cycle"]
COMPONENTS = ["I0", "I1", "m", "gamma_u"]


def number(dart):
    return 4 * dart[0] + dart[1]


def compare_raw(link, twins, directions):
    def normalized(d):
        return tuple(RAW.display(RAW.normalized_slot(directions, d)))
    assert edges(link) == {normalized(d): normalized(e) for d, e in twins.items()}
    assert arrows(link) == {normalized(d): value for d, value in directions.items()}
    assert all(c.sign == RAW.crossing_sign(directions, 4 * c.label) for c in link.crossings)
    assert link.is_planar() and len(link.link_components) == 4


def orders(link, points):
    """Cyclic order of point names, grouped when they coincide exactly."""
    edge_points = defaultdict(lambda: defaultdict(list))
    signed = arrows(link)
    mates = edges(link)
    for mark, (dart, t) in points.items():
        assert 0 < t < 1
        if signed[dart] > 0:
            dart, t = mates[dart], 1 - t
        edge_points[dart][t].append(mark)
    components = []
    for component in link.link_components:
        groups = []
        for entry in component:
            positions = edge_points.pop(label(entry.rotate(2)), {})
            groups.extend(tuple(sorted(names)) for _, names in sorted(positions.items()))
        components.append(cycle(groups) if groups else ())
    assert not edge_points
    return components


def point_table(link, points, offsets, metadata):
    table = []
    mates, signed = edges(link), arrows(link)
    for mark, (dart, t) in points.items():
        mate = mates[dart]
        data = metadata[mark]
        assert signed[dart] == data["signed_component"] == -signed[mate]
        table.append(dict(mark=mark, **data, dart_normalized=dart, mate_normalized=mate,
                          dart_raw=shift(dart, offsets), mate_raw=shift(mate, offsets),
                          fraction=[t.numerator, t.denominator]))
    return table


def check_ports(table, expected, curl=False):
    actual = {p["mark"]: p for p in table}
    for port in expected:
        p = actual[port["arc"] + port["end"]]
        assert p["dart_normalized"] == tuple(port["normalized"])
        assert p["mate_normalized"] == tuple(port["mate_normalized"])
        assert p["dart_raw"] == tuple(port["raw"])
        assert p["mate_raw"] == tuple(port["mate_raw"])
        t = Fraction(*port["parameter_from_dart"]) if curl else Fraction(port["parameter_from_dart"])
        assert Fraction(*p["fraction"]) == t and p["signed_component"] == port["signed_component"]


def setup_marks(link, witness, inherited):
    points, metadata = {}, {}
    for port in inherited:
        name = port["arc"] + port["end"]
        points[name] = tuple(port["normalized"]), Fraction(port["parameter_from_dart"])
        metadata[name] = dict(kind="port", signed_component=port["signed_component"])
    mates, signed = edges(link), arrows(link)
    for i, puncture in enumerate(witness["punctures"], 1):
        (crossing, entry), second = puncture["edge"]
        dart = crossing, (entry + 2) % 4
        component = puncture["component"]
        assert mates[dart] == tuple(second)
        assert signed[dart] == -signed[tuple(second)] == -(COMPONENTS.index(component) + 1)
        name = f"disk-{i}"
        points[name] = dart, Fraction(*puncture["parameter"])
        metadata[name] = dict(kind="puncture", component=component,
                              signed_component=signed[dart], intersection_sign=puncture["sign"])
    assert len(points) == 19
    return points, metadata


def birth(link, selected, new_labels, points):
    """Use x's first cutoff and one rational position after it per arc."""
    old = dict(points)
    before = edges(link)
    inherited = [point for name, point in old.items() if not name.startswith("disk-")]
    inherited_after, rotations = X["birth"](link, selected, new_labels, inherited)
    after = edges(link)
    placements = []
    for port in selected:
        near = label(port)
        far = before[near]
        point_parameters = [(name, d, t if d == near else 1 - t)
                            for name, (d, t) in old.items() if d in (near, far)]
        port_max = max((t for name, _, t in point_parameters if not name.startswith("disk-")),
                       default=Fraction(0))
        first = (1 + port_max) / 2
        assert all(t != first for _, _, t in point_parameters), "puncture at the frozen cutoff"
        second = (1 + first) / 2
        while any(t == second for _, _, t in point_parameters):
            second = (1 + second) / 2
        d = shift(near, rotations)
        ends = [d]
        for _ in range(2):
            e, i = after[ends[-1]]
            assert e in new_labels
            ends.append((e, (i + 2) % 4))
        assert after[ends[-1]] == shift(far, rotations)
        bounds = [Fraction(0), first, second, Fraction(1)]
        for name, old_dart, t in point_parameters:
            for head, left, right in zip(ends, bounds[:-1], bounds[1:], strict=True):
                if left < t < right:
                    s = (t - left) / (right - left)
                    points[name] = (head, s) if near == old_dart else (after[head], 1 - s)
                    break
            else:
                raise AssertionError("point lies on a new crossing")
        placements.append(dict(near=near, far=far,
                               first=str(first), second=str(second),
                               incident_marks=[name for name, _, _ in point_parameters]))
    expected = [(shift(d, rotations), t) for d, t in inherited_after]
    assert [point for name, point in points.items() if not name.startswith("disk-")] == expected
    return points, placements


def ri_marks(link, points, crossing):
    mate = edges(link)
    externals = [d for d, e in mate.items() if d[0] != crossing and e[0] == crossing]
    assert len(externals) == 2
    mapping = {}
    for start in externals:
        path = [start]
        while mate[path[-1]][0] == crossing:
            c, i = mate[path[-1]]
            path.append((c, (i + 2) % 4))
        assert len(path) == 3 and mate[path[-1]] in externals
        mapping.update((d, (start, k)) for k, d in enumerate(path))
    final = {}
    for name, (d, t) in points.items():
        if d in mapping:
            start, k = mapping[d]
            final[name] = start, (k + t) / 3
        else:
            assert d[0] != crossing
            final[name] = d, t
    return final


def diagram_check(link, points, expected_orders, offsets, metadata, move):
    assert orders(link, points) == expected_orders
    serialized = json.dumps(MOVIE.diagram(link), sort_keys=True)
    return dict(move=move, crossings=len(link.crossings),
                diagram_sha256=sha256(serialized.encode()).hexdigest(),
                marks=point_table(link, points, offsets, metadata))


def main():
    disk = read(DISK)["full"]["witnesses"][0]
    source, proposed, checked, curl = map(read, (SOURCE, WORD, CHECK, CURL))
    source_signed = source["spherogram_endpoint"]
    link = READER.diagram(source_signed)
    raw_source = read(X["SOURCE_RAW"])["witness"]["endpoint"]
    twins, directions = RAW.initial(raw_source)
    compare_raw(link, twins, directions)
    offsets = dict(source["raw_to_spherogram_slot_rotations"])
    points, metadata = setup_marks(link, disk, checked["initial"]["ports"])
    expected_orders = orders(link, points)
    initial = diagram_check(link, points, expected_orders, offsets, metadata, "source after pure move 4")
    check_ports(initial["marks"], checked["initial"]["ports"])
    birth_sites = None
    steps = []
    path = proposed["witness"]["moves"]
    assert len(path) == len(checked["series"]) == 6
    for (kind, support), witness in zip(path, checked["series"], strict=True):
        assert kind == witness["kind"]
        if kind == "inverse mixed RII":
            first, second = (READER.dart(READER.labels(link)[c], i)
                             for c, i in (shift(d, offsets) for d in support["ports"]))
            assert birth_sites is None
            points, birth_sites = birth(link, [first, second], support["new_labels"], points)
            twins, directions = RAW.insert_two(twins, directions, *map(number, support["ports"]),
                                              *(4 * c for c in support["new_labels"]))
        else:
            assert kind in ("mixed RIII", "pure RIII")
            support_norm = cycle(shift(d, offsets) for d in support)
            assert support_norm == tuple(map(tuple, witness["normalized_support"]))
            face, = [face for face in simplify.possible_type_III_moves(link)
                     if cycle(map(label, face)) == support_norm]
            moved, rotations = X["triangle"](link, face, list(points.values()))
            points = {name: (shift(d, rotations), t)
                      for name, (d, t) in zip(points, moved, strict=True)}
            twins, directions = RAW.type_three(twins, directions, tuple(map(number, support)))
        compare_raw(link, twins, directions)
        offsets = {d // 4: 2 for d, v in directions.items() if d % 4 == 0 and v < 0}
        step = diagram_check(link, points, expected_orders, offsets, metadata, [kind, support])
        check_ports(step["marks"], witness["ports"])
        steps.append(step)
    assert birth_sites is not None
    X["compare_chart"](link, checked["endpoint"]["spherogram_endpoint"], {})
    X["compare_chart"](link, proposed["witness"]["endpoint"], offsets)
    move5 = steps[-1]

    face, = [f for f in simplify.possible_type_III_moves(link)
             if list(map(label, f)) == list(map(tuple, curl["mixed_III_normalized"]))]
    moved, rotations = X["triangle"](link, face, list(points.values()))
    points = {name: (shift(d, rotations), t)
              for name, (d, t) in zip(points, moved, strict=True)}
    X["compare_chart"](link, curl["after_III_normalized"], {})
    twins, directions = RAW.type_three(twins, directions, tuple(map(number, curl["mixed_III_raw"])))
    compare_raw(link, twins, directions)
    offsets = {d // 4: 2 for d, v in directions.items() if d % 4 == 0 and v < 0}
    middle = diagram_check(link, points, expected_orders, offsets, metadata, ["mixed RIII", curl["mixed_III_raw"]])
    stage_ports = {p["arc"] + p["end"]: tuple(p["after_III_normalized"]) for p in curl["ports"]}
    assert all(points[name][0] == d for name, d in stage_ports.items())
    steps.append(middle)

    ((crossing, slot),) = curl["pure_RI_raw"]
    assert slot == 0 and [crossing, slot] in [[*label(f[0])] for f in link.faces() if len(f) == 1]
    points = ri_marks(link, points, crossing)
    link, live, split = MOVIE.apply_move(link, ["RI", crossing, [crossing]], list(range(4)), [])
    assert live == list(range(4)) and not split
    offsets.pop(crossing, None)
    X["compare_chart"](link, curl["endpoint_normalized"], {})
    X["compare_chart"](link, curl["endpoint_raw"], offsets)
    move6 = diagram_check(link, points, expected_orders, offsets, metadata, ["pure RI", curl["pure_RI_raw"]])
    check_ports(move6["marks"], curl["ports"], curl=True)
    steps.append(move6)
    coincident = [group for groups in expected_orders for group in groups if len(group) > 1]
    final_punctures = [p for p in move6["marks"] if p["kind"] == "puncture"]
    assert Counter(p["component"] for p in final_punctures) == disk["unsigned"]
    assert {c: sum(p["intersection_sign"] for p in final_punctures if p["component"] == c)
            for c in disk["unsigned"]} == disk["signed"]
    files = [DISK, SOURCE, WORD, CHECK, CURL, X["SOURCE_RAW"], X["STAGE"]]
    return dict(task="SSR-E03ac", date="2026-11-30", baseline="024650ca71a7",
                components=COMPONENTS, attaching_coefficients=[3, 0],
                input_sha256={str(p.relative_to(BASE)): sha256(p.read_bytes()).hexdigest() for p in files},
                disk_counts=disk["unsigned"], algebraic_intersections=disk["signed"],
                initial=initial, birth_sites=birth_sites, cyclic_point_orders=expected_orders,
                coincidences=coincident, series=steps,
                disk_punctures_after_move5=[p for p in move5["marks"] if p["kind"] == "puncture"],
                disk_punctures_after_move6=final_punctures)


if __name__ == "__main__":
    print(json.dumps(main(), indent=1))
