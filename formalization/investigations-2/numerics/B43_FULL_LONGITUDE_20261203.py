"""Read the oriented longitude from the outgoing bridge movie after meridian filling.

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
The events are shared with the full exterior presentation. This independently
connects their strands and compares the resulting literal word to the B43 bands.
"""
from collections import Counter, defaultdict
from hashlib import sha256
from itertools import count
from pathlib import Path
import json

from B43_FULL_EXTERIOR_20261203 import movie, read_charts


def read_components(charts):
    # At every event create directed (in increasing time) segments. Births
    # and deaths have valence two but reverse traversal on one branch.
    tracks = range(2 + len(charts['bands']))
    graph = defaultdict(list)
    fresh = count()
    current = {track: next(fresh) for track in tracks}
    initial = current.copy()
    root_start = None

    def connect(start, end, letter=''):
        graph[start].append((end, letter))
        graph[end].append((start, letter.swapcase()))

    def advance(track, letter=''):
        point = next(fresh)
        connect(current[track], point, letter)
        current[track] = point

    for kind, *args in movie(charts):
        if kind == 'crossings':
            for high, low, power in args[1]:
                # Base stems face low Y. For increasing time the increment
                # of the tracked longitude is the inverse label multiplier.
                # After K-filling only underpasses of the two holes remain.
                letter = 'xy'[low] if low in (0, 1) else ''
                advance(high, letter.upper() if power > 0 else letter)
                advance(low)
        elif kind == 'rename':
            old, new = args
            current[new] = current.pop(old)
        elif kind == 'cup':
            left, right = args
            point = next(fresh)
            for track in (left, right):
                current[track] = point
                advance(track)
            if root_start is None:
                root_start = (point, current[right])
        elif kind == 'cap':
            point = next(fresh)
            for track in args:
                connect(current.pop(track), point)
        else:
            raise ValueError(kind)

    for track, start in initial.items():
        connect(current[track], start)

    assert all(len(adjacent) == 2 for adjacent in graph.values())

    def trace(start, second):
        vertices = {start}
        prev, node = start, second
        word = next(letter for end, letter in graph[start] if end == second)
        while node != start:
            assert node not in vertices
            vertices.add(node)
            (nxt, letter), = [(n, w) for n, w in graph[node] if n != prev]
            word += letter
            prev, node = node, nxt
        return vertices, word

    knot, word = trace(*root_start)
    x, wx = trace(initial[0], graph[initial[0]][0][0])
    y, wy = trace(initial[1], graph[initial[1]][0][0])
    assert not (wx or wy)
    assert knot.isdisjoint(x) and knot.isdisjoint(y) and x.isdisjoint(y)
    assert knot | x | y == set(graph)
    return word


def main():
    charts = read_charts()
    word = read_components(charts)
    master = Path(__file__).resolve().parents[3] / 'papers/master-2/numerics'
    ledger = (master / 'm2c_b42_split_handle.json').read_bytes()
    assert sha256(ledger).hexdigest() == charts['ledger_sha256']
    data = json.loads(ledger)
    donors = data['relators']
    expected = ''
    for row in charts['bands']:
        g, r = row['basing'], donors[row['donor'] - 1]
        if row['sign'] < 0:
            r = r[::-1].swapcase()
        expected += g + r + g[::-1].swapcase()
    assert word == expected
    reduced = []
    for letter in word:
        if reduced and reduced[-1] == letter.swapcase():
            reduced.pop()
        else:
            reduced.append(letter)
    assert reduced == ['y']
    print(json.dumps({'components': 3, 'letters': len(word), 'multiplicities': dict(Counter(word)),
                      'longitude_tape_sha256': sha256(word.encode()).hexdigest(),
                      'based_longitude_after_refilling': ''.join(reduced)}, indent=2))


if __name__ == '__main__':
    main()
