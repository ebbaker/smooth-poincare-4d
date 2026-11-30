"""Glue an exact, height-separated overpass to the saved 37-crossing diagram."""
from collections import defaultdict
from fractions import Fraction as F
from hashlib import sha256
import importlib.util
import itertools
import json
from pathlib import Path

from spherogram import Link
from spherogram.links.links_base import Crossing, CrossingStrand

HERE = Path(__file__).resolve().parent


def archived(folder):
    path = HERE.parent / folder / 'replay.py'
    spec = importlib.util.spec_from_file_location(folder, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


old_check = archived('row1_joint_band_check')
movie = archived('row1_movie')
INPUT = HERE.parent / 'row1_joint_band/receipt.json'
STAGE = HERE.parent / 'row1_movie/stage_1.json'
ARCS = {
    'L': [(-8, -8), (8, 8)],
    'R': [(-8, 8), (8, -8)],
    'P': [(-10, -1), (10, -1)],
    'Q': [(-10, -4), (10, -4)],
    'T': [(-2, -8), (F(13, 4), F(-11, 4)), (10, F(-11, 4))],
}
BEFORE = [(-10, -6), (10, -6)]
AFTER = [(-10, -6), (-9, -6), (0, 2), (9, -6), (10, -6)]
FIXED = {'LR': 14, 'LP': 15, 'LQ': 23, 'PR': 18, 'QR': 17, 'RT': 5, 'QT': 21}
OLD_H = {'HL': [33], 'HR': [11], 'HT': [34]}
NEW_H = {**OLD_H, 'HP': [40, 41], 'HQ': [39, 42]}


def height(name, x):
    if name == 'Q':
        return -3 + 2 * min(max(x - 2, 0), 2)
    return {'L': -2, 'R': 0, 'T': -1, 'P': 1, 'H': 3}[name]


def delta(a, b):
    return (b[0] - a[0], b[1] - a[1])


def det(v, w):
    return v[0] * w[1] - v[1] * w[0]


def intersections(patch):
    """Transverse interior intersections of the rational graph segments."""
    hits = defaultdict(list)
    for a, b in itertools.combinations(sorted(patch), 2):
        for p, p1 in zip(patch[a], patch[a][1:]):
            for q, q1 in zip(patch[b], patch[b][1:]):
                v, w = delta(p, p1), delta(q, q1)
                offset = delta(p, q)
                denominator = det(v, w)
                if not denominator:
                    assert det(offset, v) or max(p[0], q[0]) > min(p1[0], q1[0])
                    continue
                t = F(det(offset, w), denominator)
                u = F(det(offset, v), denominator)
                if 0 <= t <= 1 and 0 <= u <= 1:
                    assert 0 < t < 1 and 0 < u < 1
                    x, y = p[0] + t * v[0], p[1] + t * v[1]
                    assert height(a, x) != height(b, x)
                    under, over, turn = (a, b, denominator)
                    if height(a, x) > height(b, x):
                        under, over, turn = b, a, -denominator
                    hits[a + b].append((x, y, under, over, 1 if turn > 0 else -1))
    return hits


def layout(endpoint=False, directions=None):
    """Use slot 0 for the forward under-ray provisionally, or for its incoming ray."""
    patch = {**ARCS, 'H': AFTER if endpoint else BEFORE}
    pairs = {key: [label] for key, label in FIXED.items()}
    pairs.update(NEW_H if endpoint else OLD_H)
    hits = intersections(patch)
    assert set(hits) == set(pairs)
    chains = defaultdict(list)
    coords = {}
    for pair, numbers in pairs.items():
        assert len(hits[pair]) == len(numbers)
        for label, (x, y, under, over, turn) in zip(numbers, sorted(hits[pair])):
            assert (x, y) not in coords.values()
            coords[label] = (x, y)
            forward = 2 if directions and directions[under] == 1 else 0
            chains[under].append((x, label, forward))
            chains[over].append((x, label, (forward + turn) % 4))
    return {s: sorted(v) for s, v in chains.items()}, coords


def halfedge_graph(chains):
    links, ports = {}, {}
    for strand, sequence in chains.items():
        _, first, forward = sequence[0]
        ports[strand, '-'] = (first, (forward+2) % 4)
        for (_, a, i), (_, b, j) in zip(sequence, sequence[1:]):
            head, tail = (a, i), (b, (j+2) % 4)
            links[head], links[tail] = tail, head
        _, last, forward = sequence[-1]
        ports[strand, '+'] = (last, forward)
    return links, ports


def read_diagram(diagram):
    adj, occurrences = {}, defaultdict(list)
    for label, row in zip(diagram['crossing_labels'], diagram['pd']):
        for i, edge in enumerate(row):
            occurrences[edge].append((label, i))
    for a, b in occurrences.values():
        adj[a], adj[b] = b, a
    return adj


def main():
    source = json.loads(INPUT.read_text())['first_blocked']['current_joint']
    stage = json.loads(STAGE.read_text())['search']['moves']
    full = read_diagram(source)
    arrows = {tuple(d): slot for slot, comp in enumerate(source['component_entries_by_live_slot'])
              for d in comp}
    initial, xy = layout()
    inside, ports = halfedge_graph(initial)
    rotations = {}
    for (c, i), (b, _) in inside.items():
        possible, = [k for k in (0, 2) if full[c, (i+k) % 4][0] == b]
        assert rotations.setdefault(c, possible) == possible

    def align(d):
        c, i = d
        return c, (i+rotations[c]) % 4

    assert all(full[align(a)] == align(b) for a, b in inside.items())
    exterior = {key: full[align(d)] for key, d in ports.items()}
    assert len(exterior) == len(set(exterior.values())) == 12
    assert all(d[0] not in xy for d in exterior.values())
    directions, slots = {}, {}
    for s, chain in initial.items():
        (direction, slot), = {(1 if align((c, j)) not in arrows else -1,
                              arrows.get(align((c, j)), arrows.get(align((c, (j+2) % 4)))))
                              for _, c, j in chain}
        directions[s], slots[s] = direction, slot
    # With incoming under-rays in slot 0, the same source patch must glue literally.
    normalized, _ = layout(directions=directions)
    check_inside, check_ports = halfedge_graph(normalized)
    assert all(full[a] == b for a, b in check_inside.items())
    assert check_ports == {key: align(d) for key, d in ports.items()}

    final, final_xy = layout(endpoint=True, directions=directions)
    adjacency, final_ports = halfedge_graph(final)
    for key, d in final_ports.items():
        other = exterior[key]
        adjacency[d], adjacency[other] = other, d
    for a, b in full.items():
        if a[0] not in xy and b[0] not in xy:
            adjacency[a] = b
    labels = sorted({c for c, _ in adjacency})
    assert len(adjacency) == 4 * len(labels)
    crossings = {c: Crossing(c) for c in labels}
    for (a, i), (b, j) in adjacency.items():
        assert adjacency[b, j] == (a, i)
        crossings[a].adjacent[i] = (crossings[b], j)
    joint = Link(list(crossings.values()), build=False)
    starts = [next((crossings[c], i) for c, i in comp if c not in xy)
              for comp in source['component_entries_by_live_slot']]
    joint._orient_crossings([(c, (i+2) % 4) for c, i in starts])
    joint._build_components([CrossingStrand(c, i) for c, i in starts])
    joint._check_crossing_orientations()
    assert joint.is_planar() and len(joint.link_components) == 3
    data = movie.diagram(joint)
    after_arrows = {tuple(d): slot for slot, comp in enumerate(data['component_entries_by_live_slot'])
                    for d in comp}
    assert {d:s for d,s in arrows.items() if d[0] not in xy} == {
        d:s for d,s in after_arrows.items() if d[0] not in final_xy}
    for s, chain in final.items():
        assert all(after_arrows[c, (j + (2 if directions[s] == 1 else 0)) % 4] == slots[s]
                   for _, c, j in chain)
    pure = old_check.retain(joint, [0, 1])
    chart = old_check.match(pure, old_check.diagram(stage[2]['diagram']))
    assert old_check.compare_arrows(pure, chart) == [[0, 1], [1, 1]]
    assert all(c.sign == b.sign for c, (b, _) in chart.items())
    core = old_check.retain(joint, [2])
    assert [(c.label,c.sign) for c in core.crossings] == [(10,1),(16,1),(21,1)]
    print(json.dumps(dict(date='2026-11-30', baseline='2369602547e4',
        inputs_sha256={str(p.relative_to(HERE.parent)):sha256(p.read_bytes()).hexdigest()
                       for p in [INPUT, STAGE]},
        initial_xy={c:list(map(str,pos)) for c,pos in sorted(xy.items())},
        final_xy={c:list(map(str,pos)) for c,pos in sorted(final_xy.items())},
        arcs={s:dict(orientation_in_increasing_x=directions[s], slot=slots[s],
                    exterior_darts=[exterior[s,'-'],exterior[s,'+']],
                    before=[c for _,c,_ in initial[s]], after=[c for _,c,_ in final[s]])
              for s in sorted(initial)},
        joint_after_move3=data, pure_endpoint_chart=old_check.printable_map(chart),
        component_images_and_arrows=old_check.compare_arrows(pure, chart),
        core_slot=2, core_framing=3),indent=1))


if __name__ == '__main__':
    main()
