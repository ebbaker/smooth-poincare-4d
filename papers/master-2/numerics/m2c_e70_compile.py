"""Compile frozen E70 inputs, or check an emitted witness against all relators.

The input is `m2c_b44_exterior.py --export` on stdin. Pass --verify followed
by the 61 integer colors on the search's witness line to check a witness, or
pass --control followed by all the numbers on a control line.
"""

from hashlib import sha256
from itertools import permutations
import json
from pathlib import Path
import sys

from m2c_b44_intervals import late_blocks
from m2c_e69_hole_meridians import crossing_words


MARKED = 'dddc5892c991181ae9f10e3dddde92c40ee00d38dab7c81d1999f7c9cc803a82'
MATERIAL = '124f44695686b8b9b6c2e92feb3ef8dddc3b1c0657232188e95b18f1cd0c67a1'
SEEDS = (('01342', '01234', '12340'), ('01342', '12340', '01234'),
         ('02143', '01342', '12340'))


class Circuit:
    """Signed node names for words in five independent input colors."""

    def __init__(self):
        self.nodes = [None] * 6  # 0=identity; 1,2,3=h,p,q; 4,5=x,y
        self.index = {}

    def product(self, left, right):
        if not left or not right:
            return left or right
        if left == -right:
            return 0
        if left >= 6 and self.nodes[left][1] == -right:
            return self.nodes[left][0]
        if right >= 6 and self.nodes[right][0] == -left:
            return self.nodes[right][1]
        pair = (left, right)
        if pair not in self.index:
            node = len(self.nodes)
            self.nodes.append(pair)
            self.index[pair] = node
            self.index[-right, -left] = -node
        return self.index[pair]

    def conjugate(self, by, word):
        if not by or not word or abs(by) == abs(word):
            return word
        return self.product(by, self.product(word, -by))

    def output(self, words):
        used = {abs(node) for node in words}
        for node in range(len(self.nodes) - 1, 5, -1):
            if node in used:
                used.update(map(abs, self.nodes[node]))
        indices = sorted(node for node in used if node >= 6)
        names = {i: i for i in range(6)}
        names.update({node: i for i, node in enumerate(indices, 6)})

        def name(node):
            return names[node] if node >= 0 else -names[-node]

        print(len(indices))
        for node in indices:
            print(*map(name, self.nodes[node]))
        print(*map(name, words))


def compile_station(events, band):
    circuit = Circuit()
    target = band['station'] + 1
    labels = {0: 4, 1: 5, 'L': -1, 'R': 3, 'A': 2, 'B': -3}
    factors = [0] * 31
    for high, low, power in events:
        # In the frozen stationary quarter, no section is ever a low track.
        assert low in labels
        by = power * labels[low]
        if isinstance(high, int):
            factors[high] = circuit.product(by, factors[high])
        if high in labels:
            labels[high] = circuit.conjugate(by, labels[high])
    assert labels['L'] == -1 and labels['R'] == 3
    dead, live = ('B', 'A') if band['sign'] == 1 else ('A', 'B')
    required = circuit.conjugate(-factors[target], -labels[dead])
    earlier = set(factors[2:target]) or {0}
    later = set(factors[target + 1:]) or {0}
    assert len(earlier) == len(later) == 1, (band['station'], earlier, later)
    circuit.output([required, labels[live], earlier.pop(), later.pop(), *factors[:2]])
    return dead, live


def group_data():
    group = [p for p in permutations(range(5))
             if sum(p[i] > p[j] for i in range(5) for j in range(i + 1, 5)) % 2 == 0]
    index = {p: i for i, p in enumerate(group)}
    multiply = [[index[tuple(p[i] for i in q)] for q in group] for p in group]
    return group, index, multiply


def check_late_conjugators(slots, late):
    blocks = [[0], [1], list(range(2, 5)), list(range(5, 31))]
    representatives = {block[0]: i for i, block in enumerate(blocks)}
    initial = {i: (i + 1,) for i in range(31)}
    totals = {i: tuple(track + 1 for track in reversed(block))
              for i, block in enumerate(blocks)}
    compact = []
    for events in slots:
        small = [(representatives[a], representatives[b], power) for a, b, power in events
                 if a in representatives and b in representatives]
        _, literal = crossing_words(initial, events)
        _, by_block = crossing_words(totals, small)
        for i, block in enumerate(blocks):
            assert all(literal[track] == by_block[i] for track in block)
        compact.extend(small)
    assert compact == late


def verify(marked, data, group, multiply, expected=None):
    assert len(data) == 61
    root, initial = data[:30], data[30:]
    assert root[-1] == root[0] != 0
    assert all(0 <= value < 60 for value in data)
    invert = [row.index(0) for row in multiply]
    values = [0, *initial, root[0]]
    names = marked['generator_names']
    cup = 0

    def signed_value(letter):
        return values[letter] if letter > 0 else invert[values[-letter]]

    for relator in marked['movie_relators']:
        if len(relator) == 4:
            new, by, old, _ = relator
            while -new > len(values):
                assert names[len(values) - 1] == 'cup R/B'
                cup += 1
                values.append(invert[root[cup]])
            assert -new == len(values)
            b, a = signed_value(by), signed_value(old)
            values.append(multiply[multiply[b][a]][invert[b]])
    assert cup == 29 and len(values) == len(names) + 1
    def evaluate(relator):
        value = 0
        for letter in relator:
            value = multiply[value][signed_value(letter)]
        return value

    film = marked['movie_relators'][:-31]
    seam = marked['movie_relators'][-31:]
    assert all(evaluate(relator) == 0 for relator in film)
    seams = [evaluate(relator) == 0 for relator in seam]
    slopes = [evaluate(relator) for relator in marked['inverse_product_longitudes']]
    if expected is None:
        assert all(seams) and slopes == [0, 0]
        print('verified all 16283 literal relators; meridian', ''.join(map(str, group[root[0]])))
    else:
        labels = dict(enumerate(initial))
        station, earlier = 0, 0
        factors = {2: 0, 5: 0}
        for kind, *args in marked['movie']:
            if kind == 'cup':
                left, right = args
                if left == 'L':
                    labels[left], labels[right] = invert[root[0]], root[0]
                else:
                    q = root[station + 1]
                    labels[left], labels[right] = q, invert[q]
            elif kind == 'cap':
                for track in args:
                    labels.pop(track)
            elif kind == 'rename':
                old, new = args
                labels[new] = labels.pop(old)
            elif kind == 'crossings':
                late = args[0].startswith('slot')
                if not late:
                    station += 1
                for high, low, power in args[1]:
                    by = labels[low] if power > 0 else invert[labels[low]]
                    labels[high] = multiply[multiply[by][labels[high]]][invert[by]]
                    if late and high in factors:
                        factors[high] = multiply[by][factors[high]]
                    elif not late and station > 1 and high == 2:
                        earlier = multiply[by][earlier]
        guesses = [multiply[factors[track]][earlier] for track in (2, 5)]
        assert [*guesses, *seams[:2], *slopes] == expected
        print('verified control of literal caps, hole seams and slopes, and both late totals')


def main():
    marked = json.load(sys.stdin)['marked']
    packed = json.dumps(marked, sort_keys=True, separators=(',', ':')).encode()
    assert sha256(packed).hexdigest() == MARKED
    group, index, multiply = group_data()
    if len(sys.argv) > 1:
        assert sys.argv[1] in ('--verify', '--control')
        data = list(map(int, sys.argv[2:]))
        if sys.argv[1] == '--verify':
            verify(marked, data, group, multiply)
        else:
            verify(marked, data[6:], group, multiply, expected=data[:6])
        return
    raw = Path(__file__).with_name('m2c_b43_material.json').read_bytes()
    assert sha256(raw).hexdigest() == MATERIAL
    bands = json.loads(raw)['bands']
    movie = marked['movie']
    assert movie[0] == ['cup', 'L', 'R'] and movie[146] == ['cap', 'L', 'R']
    assert [b['donor'] for b in bands] == [1] * 3 + [2] * 26
    for row in multiply:
        print(*row)
    for seed in SEEDS:
        print(*(index[tuple(map(int, color))] for color in seed))
    for i, band in enumerate(bands, 1):
        rename, cup, run, cap, keep = movie[5*i - 4:5*i + 1]
        assert rename == ['rename', 'R', 'A'] and cup == ['cup', 'R', 'B']
        assert run[:2] == ['crossings', f'station {i}']
        dead, live = compile_station(run[2], band)
        assert cap == ['cap', i + 1, dead] and keep == ['rename', live, i + 1]
    slots = [run[2] for run in movie[147:]]
    late = late_blocks(slots, bands)
    check_late_conjugators(slots, late)
    assert len(late) == 34
    print(len(late))
    for event in late:
        print(*event)


if __name__ == '__main__':
    main()
