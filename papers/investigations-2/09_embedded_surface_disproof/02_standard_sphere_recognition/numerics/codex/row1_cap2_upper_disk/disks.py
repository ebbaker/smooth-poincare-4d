"""Minimize punctures of the two planar lobes at the surviving upper cap."""

from hashlib import sha256
from importlib.metadata import version
import json
from pathlib import Path
import runpy

import networkx as nx
from spherogram.links.links_base import CrossingStrand as Dart

HERE = Path(__file__).resolve().parent
BASE = HERE.parent
SOURCE = BASE / "row1_move4_face_replay/receipt.json"
STAGE = BASE / "row1_movie/stage_1.json"
PAIR = BASE / "row1_cap2_disk/receipt.json"
reader = runpy.run_path(str(BASE / "row1_joint_band_check/replay.py"))
lower = runpy.run_path(str(BASE / "row1_lower_common/replay.py"))
SOURCE_NODE, SINK_NODE = -1, -2


def dart_id(d):
    return (d.crossing.label, d.strand_index)


def vertex(d):
    label, slot = dart_id(d)
    return 4 * label + slot


def add_capacity(graph, a, b, weight):
    old = graph.get_edge_data(a, b, {}).get("capacity", 0)
    graph.add_edge(a, b, capacity=old + weight)


def cut_disk(edges, boundary, interior, priority, names, linking):
    # Each edge can contribute one puncture. Base B exceeds all attainable
    # component counts, so its digits encode the requested lexicographic order.
    base = len(edges) + 1
    weights = {name: base**power for power, name in enumerate(reversed(priority))}
    infinity = 1 + sum(weights[name] for _, _, name, _ in edges)
    graph = nx.DiGraph()
    for a, b, name, _ in edges:
        add_capacity(graph, vertex(a), vertex(b), weights[name])
        add_capacity(graph, vertex(b), vertex(a), weights[name])
    for p in boundary:
        if p.is_over_crossing():
            add_capacity(graph, SOURCE_NODE, vertex(p), infinity)
        else:
            add_capacity(graph, vertex(p), SINK_NODE, infinity)
    for c in interior:
        under, over = c.entry_points()
        assert not under.is_over_crossing() and over.is_over_crossing()
        add_capacity(graph, vertex(under), vertex(over), infinity)
    assert len(graph) <= 256
    value, (high, low) = nx.minimum_cut(graph, SOURCE_NODE, SINK_NODE)
    flow_value, flow = nx.maximum_flow(graph, SOURCE_NODE, SINK_NODE)
    assert value == flow_value < infinity

    heights = {p: 1 if p.is_over_crossing() else -1 for p in boundary}
    for c in interior:
        under, over = c.entry_points()
        if vertex(under) in high:
            heights[under], heights[over] = 1, 2
        elif vertex(over) in low:
            heights[under], heights[over] = -2, -1
        else:
            heights[under], heights[over] = -1, 1
    assert all((h > 0) == (vertex(p) in high) for p, h in heights.items())
    hits = []
    counts = dict.fromkeys(names, 0)
    signed = dict.fromkeys(names, 0)
    for a, b, name, normal in edges:
        h0, h1 = heights[a], heights[b]
        if h0 * h1 < 0:
            sign = normal * (1 if h1 > h0 else -1)
            counts[name] += 1
            signed[name] += sign
            hits.append(dict(edge=[dart_id(a), dart_id(b)], component=name, sign=sign,
                             parameter=[abs(h0), abs(h1-h0)]))
    assert signed == linking, (signed, linking)
    assert value == sum(weights[name]*num for name, num in counts.items())
    return dict(priority=priority, unsigned=counts, signed=signed, punctures=hits,
                heights=sorted((dart_id(p), h) for p, h in heights.items()),
                weight_base=base, infinity=infinity, nodes=len(graph), cut_value=value,
                positive_flow=sorted((a,b,f) for a,row in flow.items() for b,f in row.items() if f))


def inspect(link, names, priorities):
    cap = names.index("I1")
    curl, = (c for c in link.crossings if set(c.strand_components) == {cap})
    faces, face_id, regions = lower["projection_regions"](link, cap)
    region_of = {d: i for i,r in enumerate(regions) for d,j in face_id.items() if j in r}
    sectors = [region_of[Dart(curl,s)] for s in range(4)]
    corners = [s for s,i in enumerate(sectors) if sectors.count(i)==1]
    assert len(regions)==3 and len(corners)==2 and (corners[1]-corners[0])%4==2
    incoming = {a for a,_ in curl.directions}
    assert all((s in incoming) != ((s+1)%4 in incoming) for s in corners)
    normals = {}
    for s in corners:
        lobe = sectors[s]
        signs = set()
        for p in link.link_components[cap]:
            departure = p.rotate(2)
            left, right = region_of[departure], region_of[departure.opposite()]
            if lobe in (left,right):
                signs.add(1 if lobe==left else -1)
        normal, = signs
        normals[lobe] = normal
    edges = []
    for i, comp in enumerate(link.link_components):
        if i == cap:
            continue
        for a in comp:
            lobe = region_of[a.rotate(2)]
            if lobe in normals:
                edges.append((a, a.next(), names[i], normals[lobe]))
    pins = {p for a,b,_,_ in edges for p in (a,b)}
    boundary = {p for p in pins if cap in p.crossing.strand_components}
    assert boundary == {p.other() for p in link.link_components[cap] if p.crossing != curl}
    interior = sorted({p.crossing for p in pins-boundary}, key=lambda c:c.label)
    assert len(pins)==len(boundary)+2*len(interior)
    others = [name for name in names if name != "I1"]
    linking = dict.fromkeys(others, 0)
    for c in link.crossings:
        slots = set(c.strand_components)
        if len(slots)==2 and cap in slots:
            i, = slots-{cap}
            linking[names[i]] += c.sign
    assert all(v%2==0 for v in linking.values())
    linking = {k:v//2 for k,v in linking.items()}
    return dict(component_order=names, crossings=len(link.crossings), curl=[curl.label,curl.sign],
                band_corners=corners, oriented_cap_cycle=list(map(dart_id,link.link_components[cap])),
                lobes=[dict(normal=normals[i], faces=[list(map(dart_id,faces[j]))
                           for j in sorted(regions[i])]) for i in normals],
                edges=[(dart_id(a),dart_id(b),name,normal) for a,b,name,normal in edges],
                interior_crossings=[c.label for c in interior], linking=linking,
                witnesses=[cut_disk(edges,boundary,interior,p,others,linking) for p in priorities])


def main():
    normalized = json.loads(SOURCE.read_bytes())["spherogram_endpoint"]
    link = reader["diagram"](normalized)
    slots = ["I0","I1","m","gamma_u"]
    full = inspect(link, slots, [["gamma_u","m","I0"], ["I0","gamma_u","m"]])
    sublink = reader["retain"](link,[1,2,3])
    triple = inspect(sublink, slots[1:], [["gamma_u","m"]])
    assert json.loads(PAIR.read_bytes())["geometric_intersection_minimum"] == 2
    print(json.dumps(dict(task="SSR-E03z", date="2026-11-30", baseline="024650ca71a7",
        versions={p:version(p) for p in ["networkx","spherogram","snappy"]},
        inputs_sha256={str(p.relative_to(BASE)):sha256(p.read_bytes()).hexdigest()
                       for p in (SOURCE,STAGE,PAIR)}, full=full, triple=triple), indent=1))


if __name__ == "__main__":
    main()
