"""Rebuild the marked B44 presentation from the frozen JSON movie on stdin.

Run from this directory:
    python3 m2c_b44_exterior.py --export | python3 m2c_e64_peripheral.py

The replay uses no producer imports and performs no meridian-triviality test.
"""

from collections import Counter, defaultdict
from hashlib import sha256
from itertools import count
import json
from pathlib import Path
import sys


HERE = Path(__file__).resolve().parent
HOLES = {0: 'x', 1: 'y'}
MARKED_SHA = 'dddc5892c991181ae9f10e3dddde92c40ee00d38dab7c81d1999f7c9cc803a82'
MATERIAL_SHA = '124f44695686b8b9b6c2e92feb3ef8dddc3b1c0657232188e95b18f1cd0c67a1'
LEDGER_SHA = '0fb5da6ebdfa081d436e9ae04f3fdb31cd882c62f0afea15d187d914b9de5a96'


def digest(data, sort_keys=False):
    return sha256(json.dumps(data, sort_keys=sort_keys, separators=(',', ':')).encode()).hexdigest()


def read_fixed(name, checksum):
    raw = (HERE / name).read_bytes()
    assert sha256(raw).hexdigest() == checksum, name
    return json.loads(raw)


def inverse_text(word):
    return word[::-1].swapcase()


def reduce_text(word):
    reduced = []
    for letter in word:
        if reduced and reduced[-1] == letter.swapcase():
            reduced.pop()
        else:
            reduced.append(letter)
    return ''.join(reduced)


def presentation(movie, tracks):
    fresh = count(1)
    initial = {track: next(fresh) for track in tracks}
    labels = initial.copy()
    relators = []
    inverse_longitudes = {track: [] for track in HOLES}
    refilling = {label: HOLES.get(track, '') for track, label in initial.items()}
    root = None

    def image(n):
        return refilling[n] if n > 0 else inverse_text(refilling[-n])

    for kind, *args in movie:
        if kind == 'cup':
            first, second = args
            generator = next(fresh)
            if root is None:
                root = generator
            labels[first], labels[second] = -generator, generator
            refilling[generator] = ''
        elif kind == 'cap':
            relators.append([labels.pop(track) for track in args])
        elif kind == 'rename':
            old, new = args
            labels[new] = labels.pop(old)
        elif kind == 'crossings':
            for high, low, power in args[1]:
                a, b, new = labels[high], power * labels[low], next(fresh)
                relators.append([-new, b, a, -b])
                refilling[new] = reduce_text(image(b) + image(a) + image(-b))
                labels[high] = new
                if high in HOLES:
                    inverse_longitudes[high].append(b)
    assert initial.keys() == labels.keys()
    relators += [[-generator, labels[track]] for track, generator in initial.items()]
    fillings = [inverse_longitudes[track][::-1] for track in HOLES]
    for relator in relators + fillings:
        assert reduce_text(''.join(map(image, relator))) == '', relator
    assert image(root) == ''
    assert [image(initial[track]) for track in HOLES] == ['x', 'y']
    return relators, fillings, root, refilling


def diagram_and_tape(movie, tracks):
    """Make the crossing-free wires first, then restore through-crossing paths."""
    fresh = count()
    initial = {track: next(fresh) for track in tracks}
    ends = initial.copy()
    wires = defaultdict(list)
    root = None
    crossing_ports = []

    def wire(a, b):
        wires[a].append(b)
        wires[b].append(a)

    for kind, *args in movie:
        if kind == 'cup':
            left, right = args
            cup = next(fresh)
            for track in (left, right):
                ends[track] = next(fresh)
                wire(cup, ends[track])
            if root is None:
                root = (cup, ends[right])
        elif kind == 'cap':
            wire(*(ends.pop(track) for track in args))
        elif kind == 'rename':
            old, new = args
            ends[new] = ends.pop(old)
        elif kind == 'crossings':
            for high, low, power in args[1]:
                hi, li, ho, lo = (next(fresh) for _ in range(4))
                wire(ends[high], hi)
                wire(ends[low], li)
                ends[high], ends[low] = ho, lo
                crossing_ports.append((hi, li, ho, lo, high, low, power))
    for track, start in initial.items():
        wire(ends[track], start)

    def mark_wire(start, label):
        stack = [start]
        while stack:
            node = stack.pop()
            if node not in labels:
                labels[node] = label
                stack.extend(wires[node])

    labels = {}
    fresh_label = count()
    pd = []
    for hi, li, ho, lo, _, _, power in crossing_ports:
        row = []
        for node in (hi, li, ho, lo) if power > 0 else (hi, lo, ho, li):
            if node not in labels:
                mark_wire(node, next(fresh_label))
            row.append(labels[node])
        pd.append(row)
    assert set(Counter(edge for row in pd for edge in row).values()) == {2}
    hole_edges = [labels[initial[track]] for track in HOLES]

    paths = {a: [(b, '') for b in adjacent] for a, adjacent in wires.items()}
    for hi, li, ho, lo, _, low, power in crossing_ports:
        letter = HOLES.get(low, '')
        if power > 0:
            letter = letter.upper()
        paths[hi].append((ho, letter))
        paths[ho].append((hi, inverse_text(letter)))
        paths[li].append((lo, ''))
        paths[lo].append((li, ''))
    assert all(len(adjacent) == 2 for adjacent in paths.values())

    def trace(start, second):
        seen = {start}
        word = [letter for node, letter in paths[start] if node == second]
        previous, current = start, second
        oriented_edges = {(previous, current)}
        while current != start:
            assert current not in seen
            seen.add(current)
            (edge,) = [(node, letter) for node, letter in paths[current] if node != previous]
            previous, (current, letter) = current, edge
            oriented_edges.add((previous, current))
            word.append(letter)
        return seen, ''.join(word), oriented_edges

    knot, tape, oriented = trace(*root)
    remaining = set(paths) - knot
    for track in HOLES:
        start = initial[track]
        hole, word, _ = trace(start, paths[start][0][0])
        assert not word and hole <= remaining
        remaining -= hole
    assert not remaining
    reversed_underpasses = sum((ho, hi) in oriented for hi, _, ho, *_ in crossing_ports)
    return pd, hole_edges, labels[root[0]], tape, reversed_underpasses


def main():
    export = json.load(sys.stdin)
    frozen = json.loads((HERE / 'm2c_b44_exterior.json').read_bytes())
    marked = export['marked']
    assert digest(marked, sort_keys=True) == MARKED_SHA == frozen['marked_sha256']
    charts = read_fixed('m2c_b43_material.json', MATERIAL_SHA)
    ledger = read_fixed('m2c_b42_split_handle.json', LEDGER_SHA)
    tracks = range(len(HOLES) + len(charts['bands']))
    relators, fillings, meridian, refilling = presentation(marked['movie'], tracks)
    assert marked['initial_holes'] == [1, 2]
    assert relators == marked['movie_relators']
    assert fillings == marked['inverse_product_longitudes']
    assert meridian == marked['root_meridian'] == frozen['positive_K_meridian']

    pd, holes, root_edge, tape, reversed_underpasses = diagram_and_tape(marked['movie'], tracks)
    assert pd == export['PD'] and digest(pd) == frozen['PD_sha256']
    assert holes == frozen['hole_edge_labels']
    expected = []
    for band in charts['bands']:
        whisker = band['basing']
        donor = ledger['relators'][band['donor'] - 1]
        if band['sign'] < 0:
            donor = inverse_text(donor)
        expected += [whisker, donor, inverse_text(whisker)]
    assert tape == ''.join(expected) and reduce_text(tape) == 'y'
    print(json.dumps({
        'refilled_generator_count': len(refilling),
        'movie_relators': len(relators),
        'inverse_product_longitude_lengths': list(map(len, fillings)),
        'meridian_generator': meridian,
        'PD_sha256': digest(pd),
        'PD_hole_edges_in_xy_order': holes,
        'PD_root_cup_edge': root_edge,
        'K_underpasses_against_time': reversed_underpasses,
        'longitude_tape_length': len(tape),
        'longitude_tape_multiplicities': dict(Counter(tape)),
        'longitude_tape_sha256': sha256(tape.encode()).hexdigest(),
        'based_longitude_after_refilling': reduce_text(tape),
    }, indent=2))


if __name__ == '__main__':
    main()
