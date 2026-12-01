"""Three graph placements keeping U1 disjoint from a disk for U2."""
from hashlib import sha256
import json
from pathlib import Path
import runpy

import networkx as nx

HERE = Path(__file__).resolve().parent
BASE = HERE.parent
reader = runpy.run_path(str(BASE / "row1_dot_boundary/replay.py"))
source = BASE / "row1_lower_strip/receipt.json"


def solve(side, dot_height):
    data = json.loads(source.read_bytes())
    diagram = reader["Diagram"].read(data["chart_in_raw_slots_and_inherited_printed_arrows"])
    sides, sizes = reader["cut_sides"](diagram)
    edges = []
    for component, cycle in enumerate(diagram.words):
        if component == 2:
            continue
        for start, end in zip(cycle, cycle[1:] + cycle[:1]):
            if sides[reader["rotate"](start, 2)] == side:
                edges.append((component, start, end))
    assert (dot_height is None) == all(i != 1 for i, _, _ in edges)
    rim = {l for l, _ in diagram.words[2]}
    used = {d for _, a, b in edges for d in (a, b)}
    base = len(edges) + 1
    priorities = [3, 4, 0, 5]
    weights = {i: base**j for j, i in enumerate(reversed(priorities))}
    rigid = base**4
    graph = nx.DiGraph()

    def add(a, b, capacity):
        old = graph.get_edge_data(a, b, {}).get("capacity", 0)
        graph.add_edge(a, b, capacity=old + capacity)

    for component, a, b in edges:
        if component == 1:
            for d in (a, b):
                if dot_height == "high":
                    add("high", d, rigid)
                else:
                    add(d, "low", rigid)
        else:
            add(a, b, weights[component])
            add(b, a, weights[component])
    for label, slot in sorted(used):
        dart = (label, slot)
        if label in rim:
            if slot % 2:
                add("high", dart, rigid)
            else:
                add(dart, "low", rigid)
        elif slot % 2 == 0:
            over, = (d for d in used if d[0] == label and d[1] % 2)
            add(dart, over, rigid)
    value, (high, _) = nx.minimum_cut(graph, "high", "low")
    flow_value, flow = nx.maximum_flow(graph, "high", "low")
    assert value == flow_value < rigid
    # Integral dual certificate; a verifier only needs capacities/conservation.
    balance = {n: 0 for n in graph}
    nonzero = []
    for a, outgoing in flow.items():
        for b, f in outgoing.items():
            assert 0 <= f <= graph[a][b]["capacity"]
            balance[a] -= f
            balance[b] += f
            if f:
                nonzero.append([a, b, f])
    assert all(k in ("low", "high") or b == 0 for k, b in balance.items())
    assert balance["low"] == value == -balance["high"]
    heights = {}
    for d in used:
        l, k = d
        if l in rim:
            heights[d] = 1 if k % 2 else -1
        else:
            other, = (p for p in used if p != d and p[0] == l)
            if (d in high) != (other in high):
                heights[d] = 1 if k % 2 else -1
            elif d in high:
                heights[d] = 2 if k % 2 else 1
            else:
                heights[d] = -1 if k % 2 else -2
        assert (heights[d] > 0) == (d in high)
    hits = []
    counts = [0] * 6
    sums = [0] * 6
    for i, a, b in edges:
        h, k = heights[a], heights[b]
        if h*k < 0:
            normal = 1 if side == "left" else -1
            sign = normal * (1 if k > h else -1)
            hits.append([data["ordered_components"][i], a, b, abs(h), abs(h-k), sign])
            counts[i] += 1
            sums[i] += sign
    assert sums == data["raw_printed_linking_matrix"][2]
    # Consecutive forced opposite signs on an excursion require a hit
    # even if the trefoil is allowed arbitrarily many graph intersections.
    upper = diagram.words[4]
    start = next(i for i, (label, _) in enumerate(upper) if label in rim)
    upper = upper[start:] + upper[:start] + (upper[start],)
    dot_labels = {label for label, _ in diagram.words[1]}
    pins, excursion, previous = [], [], upper[0]
    for visit in upper[1:]:
        if sides[reader["rotate"](previous, 2)] == side:
            if not excursion:
                excursion = [(previous, previous[1] % 2)]
            label, slot = visit
            if label in rim:
                excursion.append((visit, slot % 2))
                pins.append(excursion)
                excursion = []
            elif label in dot_labels and (slot % 2 == (dot_height == "high")):
                excursion.append((visit, slot % 2))
        previous = visit
    assert not excursion
    forced = sum(a[1] != b[1] for path in pins for a, b in zip(path, path[1:]))
    assert forced <= counts[4]
    assert sum(counts[i]*w for i, w in weights.items()) == value
    return dict(task="SSR-E03cp" if side == "right" else "SSR-E03cq", side=side, dot_height=dot_height, baseline="31ec30b9b93e", source_sha256=sha256(source.read_bytes()).hexdigest(),
                faces=sizes, side_edges=len(edges), component_order=data["ordered_components"],
                geometric_counts=counts, signed_counts=sums, hits=hits, heights=sorted(heights.items()),
                priorities=priorities, weight_base=base, cut=value, flow=nonzero,
                upper_excursion_pins=pins, upper_forced_sign_changes=forced)


if __name__ == "__main__":
    print(json.dumps([solve("right", None), solve("left", "high"), solve("left", "low")], indent=2))

