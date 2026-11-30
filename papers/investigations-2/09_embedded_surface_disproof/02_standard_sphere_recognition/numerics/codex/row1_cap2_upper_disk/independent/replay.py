"""Independent signed-dart and feasible-flow replay for SSR-E03aa."""

from collections import Counter, defaultdict
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent
COMPUTATIONS = HERE.parent.parent
CHART = COMPUTATIONS / "row1_move4_face_replay/receipt.json"
CERTIFICATE = HERE.parent / "receipt.json"
COMPONENTS = ("I0", "I1", "m", "gamma_u")
SOURCE, SINK = -1, -2


def rotate(dart, slots=2):
    label, slot = dart
    return label, (slot + slots) % 4


def chart_darts(chart):
    edge_darts = defaultdict(list)
    for label, edge_ids in zip(chart["crossing_labels"], chart["pd"]):
        for slot, edge_id in enumerate(edge_ids):
            edge_darts[edge_id].append((label, slot))
    assert all(len(pair) == 2 for pair in edge_darts.values())
    twins = {dart: mate for a, b in edge_darts.values() for dart, mate in ((a, b), (b, a))}
    cycles = {name: tuple(map(tuple, seq)) for name, seq in
              zip(COMPONENTS, chart["component_entries_by_live_slot"])}
    assert len(cycles) == len(COMPONENTS) and all(cycles.values())
    arrows = {}
    for name, cycle in cycles.items():
        for dart, successor in zip(cycle, cycle[1:] + cycle[:1]):
            assert dart not in arrows and rotate(dart) not in arrows
            arrows[dart], arrows[rotate(dart)] = (name, 1), (name, -1)
            assert twins[rotate(dart)] == successor
    assert twins.keys() == arrows.keys()
    assert all(arrows[d] == (arrows[e][0], -arrows[e][1]) for d, e in twins.items())
    for label, sign in zip(chart["crossing_labels"], chart["crossing_signs"]):
        actual = -arrows[label, 0][1] * arrows[label, 1][1]
        assert actual == sign
    return twins, arrows, cycles


def retain(twins, arrows, cycles, names):
    labels = {label for label, slot in twins if slot == 0 and
              all(arrows[label, s][0] in names for s in (0, 1))}
    kept = {}
    for dart in twins:
        if dart[0] in labels:
            target = twins[dart]
            while target[0] not in labels:
                target = twins[rotate(target)]
            kept[dart] = target
    kept_arrows = {dart: arrows[dart] for dart in kept}
    kept_cycles = {name: tuple(d for d in cycle if d in kept)
                   for name, cycle in cycles.items() if name in names}
    for cycle in kept_cycles.values():
        assert cycle and all(kept[rotate(d)] == e for d, e in zip(cycle, cycle[1:] + cycle[:1]))
    return kept, kept_arrows, kept_cycles


def face_key(face):
    darts = tuple(map(tuple, face))
    return min(darts[i:] + darts[:i] for i in range(len(darts)))


def faces(twins):
    first = min(twins)
    reached, queue = {first}, [first]
    for dart in queue:
        for neighbor in (twins[dart], rotate(dart, 1)):
            if neighbor not in reached:
                reached.add(neighbor)
                queue.append(neighbor)
    assert reached == twins.keys()
    seen = {}
    boundaries = []
    for start in sorted(twins):
        if start in seen:
            continue
        dart, cycle = start, []
        while dart not in seen:
            seen[dart] = len(boundaries)
            cycle.append(dart)
            dart = twins[rotate(dart, 1)]
        assert dart == start
        boundaries.append(tuple(cycle))
    assert len(boundaries) == 2 + len(twins) // 4
    return seen, boundaries


def lobe_geometry(twins, arrows, cycles):
    cap = cycles["I1"]
    multiplicity = Counter(d[0] for d in cap)
    curl, = [label for label, count in multiplicity.items() if count == 2]
    sign = -arrows[curl, 0][1] * arrows[curl, 1][1]
    visits = [i for i, d in enumerate(cap) if d[0] == curl]
    outgoing, incoming = [rotate(cap[i]) for i in visits], [cap[i] for i in visits]
    corners = []
    for depart, arrive in zip(outgoing, reversed(incoming)):
        assert (depart[1] - arrive[1]) % 4 in (1, 3)
        corners.append(arrive if rotate(arrive, 1) == depart else depart)
    assert rotate(corners[0]) == corners[1]
    at_face, boundaries = faces(twins)

    # Delete the cap edges from the dual graph, then flood the two smoothing sectors.
    adjacency = defaultdict(set)
    for d, mate in twins.items():
        if arrows[d][0] != "I1":
            adjacency[at_face[d]].add(at_face[mate])

    def flood(seed):
        reached, queue = {seed}, [seed]
        for present in queue:
            for other in adjacency[present] - reached:
                reached.add(other)
                queue.append(other)
        return reached

    regions = [flood(at_face[d]) for d in corners]
    assert not regions[0] & regions[1]
    exterior = set(range(len(boundaries))) - regions[0] - regions[1]
    assert exterior == flood(min(exterior))
    face_normal = {}
    recorded_lobes = []
    for region in regions:
        approach_signs = set()
        for entry in cap:
            depart = rotate(entry)
            arrive = twins[depart]
            # With counterclockwise slot numbering the face walk keeps the face on the right.
            # The arrival dart belongs to the face reached along the oriented cap edge.
            if at_face[arrive] in region:
                approach_signs.add(-1)
                assert at_face[depart] in exterior
            if at_face[depart] in region:
                approach_signs.add(1)
                assert at_face[arrive] in exterior
        normal, = approach_signs
        face_normal.update((face, normal) for face in region)
        recorded_lobes.append({"normal": normal, "faces": sorted(boundaries[f] for f in region)})
    assert {lobe["normal"] for lobe in recorded_lobes} == {-1, 1}
    assert all(sum(at_face[d] in region or at_face[twins[d]] in region for region in regions) == 1
               for d in cap)

    inside_edges = {}
    for name, cycle in cycles.items():
        if name == "I1":
            continue
        for entry in cycle:
            depart = rotate(entry)
            arrive = twins[depart]
            first = face_normal.get(at_face[depart])
            second = face_normal.get(at_face[arrive])
            assert first == second
            if first is not None:
                inside_edges[entry, arrive] = (name, first)
    return [curl, sign], sorted(d[1] for d in corners), recorded_lobes, inside_edges


def crossings_and_linking(arrows, cycles, edges):
    degree = Counter(d for edge in edges for d in edge)
    height_darts = set(degree)
    interior, boundary = {}, {}
    link_sums = dict.fromkeys((name for name in cycles if name != "I1"), 0)
    for label in sorted({dart[0] for dart in arrows}):
        first, second = arrows[label, 0], arrows[label, 1]
        names = (first[0], second[0])
        mixed_with_cap = names.count("I1") == 1
        if mixed_with_cap:
            other = names[0] if names[1] == "I1" else names[1]
            link_sums[other] -= first[1] * second[1]
        actual = {d for d in height_darts if d[0] == label}
        if mixed_with_cap:
            other_dart, = actual
            assert arrows[other_dart][0] == other and degree[other_dart] == 1
            boundary[other_dart] = 1 if other_dart[1] % 2 else -1
        elif actual:
            under, = [d for d in actual if d[1] % 2 == 0]
            over, = [d for d in actual if d[1] % 2 == 1]
            assert "I1" not in names and degree[under] == degree[over] == 2
            interior[label] = under, over
    assert all(value % 2 == 0 for value in link_sums.values())
    return height_darts, interior, boundary, {name: value // 2 for name, value in link_sums.items()}


def packed(dart):
    label, slot = dart
    return 4 * label + slot


def check_witness(witness, edges, height_darts, interior, boundary, linking):
    height = {tuple(d): h for d, h in witness["heights"]}
    assert len(height) == len(witness["heights"]) and height.keys() == height_darts
    assert all(isinstance(h, int) and h for h in height.values())
    assert all(height[under] < height[over] for under, over in interior.values())
    assert all(height[d] * sign > 0 for d, sign in boundary.items())
    punctures = {}
    unsigned, signed = dict.fromkeys(linking, 0), dict.fromkeys(linking, 0)
    for (first, second), (name, normal) in edges.items():
        begin, end = height[first], height[second]
        if begin * end < 0:
            sign = normal * (1 if end > begin else -1)
            fraction = Fraction(-begin, end - begin)
            assert 0 < fraction < 1
            punctures[first, second] = (name, sign, fraction)
            unsigned[name] += 1
            signed[name] += sign
    listed = {tuple(map(tuple, p["edge"])): (p["component"], p["sign"], Fraction(*p["parameter"]))
              for p in witness["punctures"]}
    assert len(listed) == len(witness["punctures"]) and punctures == listed
    assert unsigned == witness["unsigned"] and signed == witness["signed"] == linking

    priority = witness["priority"]
    assert len(priority) == len(linking) and set(priority) == set(linking)
    base = len(edges) + 1
    weights = {name: base ** (len(priority) - 1 - i) for i, name in enumerate(priority)}
    infinity = 1 + sum(weights[name] for name, _ in edges.values())
    capacity = Counter()
    for (first, second), (name, _) in edges.items():
        capacity[packed(first), packed(second)] += weights[name]
        capacity[packed(second), packed(first)] += weights[name]
    for under, over in interior.values():
        capacity[packed(under), packed(over)] += infinity
    for dart, sign in boundary.items():
        if sign > 0:
            capacity[SOURCE, packed(dart)] += infinity
        else:
            capacity[packed(dart), SINK] += infinity

    nodes = {node for edge in capacity for node in edge}
    assert nodes == {SOURCE, SINK, *(packed(d) for d in height_darts)}
    assert len(nodes) <= 256 and len(nodes) == witness["nodes"]
    assert base == witness["weight_base"] and infinity == witness["infinity"]
    reachable = {SOURCE, *(packed(d) for d, h in height.items() if h > 0)}
    cut = sum(value for (first, second), value in capacity.items()
              if first in reachable and second not in reachable)
    assert cut == witness["cut_value"] == sum(unsigned[n] * weights[n] for n in weights)

    balance = Counter()
    flow_arcs = set()
    for first, second, value in witness["positive_flow"]:
        assert (first, second) not in flow_arcs and isinstance(value, int)
        assert 0 < value <= capacity[first, second]
        flow_arcs.add((first, second))
        balance[first] -= value
        balance[second] += value
    assert all(balance[n] == 0 for n in nodes - {SOURCE, SINK})
    assert -balance[SOURCE] == balance[SINK] == cut
    return {"priority": priority, "nodes": len(nodes), "arcs": len(capacity),
            "positive_flow_arcs": len(flow_arcs), "flow_and_cut_value": cut,
            "unsigned": unsigned, "signed": signed, "punctures": witness["punctures"]}


def check_diagram(record, data):
    twins, arrows, cycles = data
    assert list(cycles) == record["component_order"] and len(twins) // 4 == record["crossings"]
    curl, corners, lobes, edges = lobe_geometry(*data)
    assert curl == record["curl"] and corners == record["band_corners"]
    assert face_key(cycles["I1"]) == face_key(record["oriented_cap_cycle"])
    by_normal = {lobe["normal"]: {face_key(f) for f in lobe["faces"]} for lobe in lobes}
    listed = {lobe["normal"]: {face_key(f) for f in lobe["faces"]} for lobe in record["lobes"]}
    assert by_normal == listed
    listed_edges = {(tuple(a), tuple(b)): (name, normal) for a, b, name, normal in record["edges"]}
    assert len(listed_edges) == len(record["edges"]) and edges == listed_edges
    height_darts, interior, boundary, linking = crossings_and_linking(arrows, cycles, edges)
    assert sorted(interior) == record["interior_crossings"] and linking == record["linking"]
    return {"component_order": list(cycles), "crossing_labels": sorted({d[0] for d in twins}),
            "component_entries": cycles, "curl": curl, "band_corner_sectors": corners,
            "lobe_faces_by_normal": {n: sorted(faces) for n, faces in sorted(by_normal.items())},
            "interior_edge_count": len(edges), "signed_linking": linking,
            "witnesses": [check_witness(w, edges, height_darts, interior, boundary, linking)
                          for w in record["witnesses"]]}


def fox_nullity(twins):
    edge_of = {}
    for dart in sorted(twins):
        if dart not in edge_of:
            edge_of[dart] = edge_of[twins[dart]] = len(edge_of) // 2
    size = len(edge_of) // 2
    rows = []
    for label in sorted({d[0] for d in twins}):
        under_a, over_a, under_b, over_b = (edge_of[label, slot] for slot in range(4))
        equal_over, crossing = [Fraction(0)] * size, [Fraction(0)] * size
        equal_over[over_a] += 1
        equal_over[over_b] -= 1
        crossing[under_a] += 1
        crossing[under_b] += 1
        crossing[over_a] -= 2
        rows.extend((equal_over, crossing))
    rank = 0
    for column in range(size):
        pivot = next((i for i in range(rank, len(rows)) if rows[i][column]), None)
        if pivot is None:
            continue
        rows[rank], rows[pivot] = rows[pivot], rows[rank]
        for i in range(rank + 1, len(rows)):
            multiplier = rows[i][column] / rows[rank][column]
            if multiplier:
                rows[i] = [a - multiplier * b for a, b in zip(rows[i], rows[rank])]
        rank += 1
    return size - rank


def main():
    chart = json.loads(CHART.read_bytes())["spherogram_endpoint"]
    record = json.loads(CERTIFICATE.read_bytes())
    full = chart_darts(chart)
    triple = retain(*full, ("I1", "m", "gamma_u"))
    cap_trefoil, _, _ = retain(*full, ("I1", "m"))
    nullity = fox_nullity(cap_trefoil)
    assert nullity == 1
    assert len(record["full"]["witnesses"]) == 2 and len(record["triple"]["witnesses"]) == 1
    hashes = {str(path.relative_to(COMPUTATIONS)): sha256(path.read_bytes()).hexdigest()
              for path in (CHART, CERTIFICATE)}
    chart_key = str(CHART.relative_to(COMPUTATIONS))
    assert hashes[chart_key] == record["inputs_sha256"][chart_key]
    print(json.dumps({"task": "SSR-E03aa", "date": "2026-11-30", "baseline": "024650ca71a7",
        "inputs_sha256": hashes, "full": check_diagram(record["full"], full),
        "triple": check_diagram(record["triple"], triple),
        "cap_trefoil_fox_coloring": {"crossings": len(cap_trefoil) // 4,
                                     "rational_nullity": nullity}}, indent=1))


if __name__ == "__main__":
    main()
