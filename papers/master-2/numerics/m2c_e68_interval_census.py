"""Verify E68 reductions and replay the 21 closed colors on the literal export.

Run in this directory with paths to stdout from m2c_b44_exterior.py --export
and m2c_b44_intervals.py. The closed representatives are recorded here as
zero-based indices in the lexicographically ordered even permutations.
"""

from collections import Counter
from hashlib import sha256
from itertools import permutations, product
import json
from pathlib import Path
import sys


CLOSED_TEN_TO_THIRTEEN = ((10, 11), (10, 12), (10, 13), (11, 12), (11, 13), (12, 13))
CLOSED = (
    ((1, 5, 0, 1), CLOSED_TEN_TO_THIRTEEN),
    ((1, 5, 0, 2), CLOSED_TEN_TO_THIRTEEN),
    ((1, 5, 2, 0), ((13, 15),)),
    ((3, 12, 0, 3), ((7, 8), (7, 9), (8, 9), (10, 11))),
    ((3, 13, 8, 3), ((2, 3),)),
    ((16, 18, 48, 0), ((25, 26),)),
    ((16, 26, 32, 48), ((14, 16), (15, 16))),
)
MODES = ((1, 1), (1, 2), (2, 2), (2, 1))


def compose(left, right):
    return tuple(left[x] for x in right)


def inverse_permutation(value):
    return tuple(value.index(x) for x in range(5))


def cycle_shape(value):
    unseen = set(range(5))
    lengths = []
    while unseen:
        point = min(unseen)
        length = 0
        while point in unseen:
            unseen.remove(point)
            length += 1
            point = value[point]
        lengths.append(length)
    return tuple(sorted(lengths))


def permutation_data():
    symmetric = list(permutations(range(5)))
    even = [value for value in symmetric if len(cycle_shape(value)) % 2]
    indexes = {value: index for index, value in enumerate(even)}
    multiply = [[indexes[compose(a, b)] for b in even] for a in even]
    inverse = [indexes[inverse_permutation(value)] for value in even]
    actions = {value: [indexes[compose(compose(value, other), inverse_permutation(value))]
                       for other in even] for value in symmetric}
    return even, multiply, inverse, actions


def verify_orbits(data, even, actions):
    expected = {}
    roots = set(range(1, 60))
    while roots:
        h = min(roots)
        roots -= {action[h] for action in actions.values()}
        centralizer = [action for action in actions.values() if action[h] == h]
        distinct = {actions[value][h] for value in even} - {h}
        while distinct:
            k = min(distinct)
            distinct -= {action[k] for action in centralizer}
            stabilizer = [action for action in centralizer if action[k] == k]
            unvisited = set(product(range(60), repeat=2))
            for x, y in product(range(60), repeat=2):
                if (x, y) in unvisited:
                    orbit = {(action[x], action[y]) for action in stabilizer}
                    assert orbit <= unvisited
                    unvisited -= orbit
                    weight = len(orbit) * 120 // len(stabilizer)
                    expected[h, k, x, y] = weight

    emitted = {}
    root_pair_count = next(data)
    for _ in range(root_pair_count):
        h, k, count = (next(data) for _ in range(3))
        for _ in range(count):
            x, y, weight = (next(data) for _ in range(3))
            assert (h, k, x, y) not in emitted
            emitted[h, k, x, y] = weight
    assert expected == emitted
    assert len({pair[:2] for pair in emitted}) == root_pair_count == 10
    assert len(emitted) == 25682 and sum(emitted.values()) == 3074400
    return emitted


def station_runs(marked):
    actions = marked['movie']
    assert actions[0] == ['cup', 'L', 'R']
    for station in range(1, 30):
        target = station + 1
        rename, cup, run, cap, keep = actions[5 * station - 4:5 * station + 1]
        assert rename == ['rename', 'R', 'A'] and cup == ['cup', 'R', 'B']
        assert run[:2] == ['crossings', f'station {station}']
        assert cap[:2] == ['cap', target] and keep[2] == target
        assert {cap[2], keep[1]} == {'A', 'B'}
        yield target, cap[2], keep[1], run[2]
    assert actions[146] == ['cap', 'L', 'R']


def raw_station_values(target, dead, live, events, h, x, y, before, after, multiply, invert):
    active = {0: x, 1: y, 'L': invert[h], 'R': after, 'A': before, 'B': invert[after]}
    transport = [0] * 31
    for high, low, sign in events:
        # A donor color is never read as a multiplier in any early event.
        factor = active[low] if sign == 1 else invert[active[low]]
        if high in active:
            active[high] = multiply[multiply[factor][active[high]]][invert[factor]]
        if isinstance(high, int):
            transport[high] = multiply[factor][transport[high]]
    assert active['L'] == invert[h] and active['R'] == after
    conjugator = transport[target]
    required = multiply[multiply[invert[conjugator]][invert[active[dead]]]][conjugator]
    transport[target] = 0
    return [required, active[live], *transport]


def verify_station_circuits(data, stations, multiply, invert):
    for target, dead, live, events in stations:
        for before, after in MODES:
            nodes = [(next(data), next(data)) for _ in range(next(data))]
            outputs = [next(data) for _ in range(33)]
            for colors, _ in CLOSED:
                h, k, x, y = colors
                values = [0, h, k, x, y]

                def operand(index):
                    return values[index] if index >= 0 else invert[values[-index]]

                for a, b in nodes:
                    values.append(multiply[operand(a)][operand(b)])
                compiled = [operand(index) for index in outputs]
                direct = raw_station_values(target, dead, live, events, h, x, y,
                                            values[before], values[after], multiply, invert)
                assert compiled == direct
                if before == after:
                    assert compiled[0] == compiled[1] and all(not value for value in compiled[2:])


def verify_late_tape(data, marked):
    events = [event for item in marked['movie'][147:] for event in item[2]]
    selectors = {0: 0, 1: 1, 2: 2, 5: 3}
    selected = [(selectors[a], selectors[b], sign) for a, b, sign in events
                if a in selectors and b in selectors]
    compiled = [tuple(next(data) for _ in range(3)) for _ in range(next(data))]
    assert len(events) == 874 and len(compiled) == 34 and selected == compiled
    assert next(data, None) is None


def solve_initial(stations, bounds, colors, multiply, invert):
    h, k, x, y = colors
    i, j = bounds
    labels = {0: x, 1: y, 'L': invert[h], 'R': h}
    needed = [x, y] + [0] * 29
    transport = [0] * 31
    for target, dead, live, events in stations:
        positive_root = k if i <= target - 1 < j else h
        labels['A'] = labels['R']
        labels['R'], labels['B'] = positive_root, invert[positive_root]
        for high, low, sign in events:
            factor = labels[low] if sign == 1 else invert[labels[low]]
            if high in labels:
                labels[high] = multiply[multiply[factor][labels[high]]][invert[factor]]
            else:
                transport[high] = multiply[factor][transport[high]]
        turn = invert[labels.pop(dead)]
        stem = transport[target]
        needed[target] = multiply[multiply[invert[stem]][turn]][stem]
        labels[target] = labels.pop(live)
    return needed


def literal_rest(marked, bounds, initial, colors, multiply, invert):
    i, j = bounds
    h, k = colors[:2]
    values = [0, *initial, h]
    names = marked['generator_names']
    assert names[31] == 'cup L/R' and marked['root_meridian'] == 32
    station = 0

    def get(letter):
        return values[letter] if letter > 0 else invert[values[-letter]]

    def residual(relator):
        value = 0
        for letter in relator:
            value = multiply[value][get(letter)]
        return value

    for relator in marked['movie_relators']:
        if len(relator) == 4:
            index, factor, previous, unroll = relator
            while -index > len(values):
                assert names[len(values) - 1] == 'cup R/B'
                station += 1
                values.append(invert[k if i <= station < j else h])
            assert -index == len(values)
            values.append(multiply[multiply[get(factor)][get(previous)]][get(unroll)])
        assert residual(relator) == 0
    assert station == 29 and len(values) == len(names) + 1
    return tuple(residual(word) for word in marked['inverse_product_longitudes'])


def main():
    marked_path, compiled_path = map(Path, sys.argv[1:])
    marked = json.loads(marked_path.read_text())['marked']
    packed = json.dumps(marked, sort_keys=True, separators=(',', ':')).encode()
    assert sha256(packed).hexdigest() == 'dddc5892c991181ae9f10e3dddde92c40ee00d38dab7c81d1999f7c9cc803a82'
    even, multiply, invert, actions = permutation_data()
    data = iter(map(int, compiled_path.read_text().split()))
    assert all(next(data) == color for row in multiply for color in row)
    weights = verify_orbits(data, even, actions)
    stations = list(station_runs(marked))
    verify_station_circuits(data, stations, multiply, invert)
    verify_late_tape(data, marked)

    samples = []
    census = Counter()
    for colors, intervals in CLOSED:
        weight = weights[colors]
        for bounds in intervals:
            initial = solve_initial(stations, bounds, colors, multiply, invert)
            slopes = literal_rest(marked, bounds, initial, colors, multiply, invert)
            census[bounds, 'closed'] += 1
            census[bounds, 'weighted'] += weight
            census[bounds, 'x'] += slopes[0] == 0
            census[bounds, 'weighted_x'] += weight * (slopes[0] == 0)
            assert slopes[1] != 0
            samples.append({'interval': bounds,
                            'h_k_x_y': [''.join(map(str, even[color])) for color in colors],
                            'inverse_longitudes': [''.join(map(str, even[color])) for color in slopes],
                            'weight': weight})

    receipt = Path(__file__).with_name('m2c_b44_intervals.txt').read_text().splitlines()
    assert receipt[0] == 'orbit_totals 10 25682 3074400'
    rows = [list(map(int, row.split())) for row in receipt[1:]]
    assert [tuple(row[:2]) for row in rows] == [(i, j) for i in range(1, 29) for j in range(i+1, 30)]
    for i, j, tested, _, closed, closed_x, closed_y, witnesses, weighted_tested, _, weighted_closed, weighted_x, weighted_y, weighted_witnesses in rows:
        bounds = (i, j)
        assert tested == 25682 and weighted_tested == 3074400
        assert closed == census[bounds, 'closed'] and weighted_closed == census[bounds, 'weighted']
        assert closed_x == census[bounds, 'x'] and weighted_x == census[bounds, 'weighted_x']
        assert closed_y == witnesses == weighted_y == weighted_witnesses == 0
    print(json.dumps(samples, indent=2))


if __name__ == '__main__':
    main()
