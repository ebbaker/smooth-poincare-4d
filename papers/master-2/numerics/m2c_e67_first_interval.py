"""Replay E67 from the frozen B44 export on stdin.

Run `python3 m2c_b44_exterior.py --export | python3 m2c_e67_first_interval.py`
from this directory. The only changed positive root label is on interval 1.
"""

from collections import Counter
from hashlib import sha256
from itertools import permutations, product
import json
import sys


TRACKS = range(31)
ROOT_L, ROOT_R, RAIL_A, RAIL_B = range(31, 35)
EXTRA = dict(zip('LRAB', range(31, 35)))
MARKED = 'dddc5892c991181ae9f10e3dddde92c40ee00d38dab7c81d1999f7c9cc803a82'
POSITIVE_CLASSES = ('01342', '02143', '12340', '12403')


def inverse_word(word):
    return tuple(-letter for letter in reversed(word))


def reduce_word(*words):
    answer = []
    for word in words:
        for letter in word:
            if answer and answer[-1] == -letter:
                answer.pop()
            else:
                answer.append(letter)
    return tuple(answer)


def track_index(track):
    return EXTRA[track] if isinstance(track, str) else track


def crossings(events):
    assert events[0] == 'crossings'
    return [(track_index(high), track_index(low), power < 0) for high, low, power in events[2]]


def read_movie(marked):
    assert sha256(json.dumps(marked, sort_keys=True, separators=(',', ':')).encode()).hexdigest() == MARKED
    initial, *rest = marked['movie']
    assert initial == ['cup', 'L', 'R']
    stations = []
    for target in range(2, 31):
        rename, cup, event, cap, continue_rail = rest[:5]
        rest = rest[5:]
        assert rename == ['rename', 'R', 'A'] and cup == ['cup', 'R', 'B']
        assert event[1] == f'station {target - 1}'
        assert cap[:2] == ['cap', target] and continue_rail[2] == target
        dead, live = track_index(cap[2]), track_index(continue_rail[1])
        assert {dead, live} == {RAIL_A, RAIL_B}
        stations.append((target, dead, live, crossings(event)))
    assert rest[0] == ['cap', 'L', 'R']
    assert [event[1] for event in rest[1:]] == [f'slot {i}' for i in range(1, 8)]
    return stations, [cross for event in rest[1:] for cross in crossings(event)]


def compile_stations(stations):
    """Check formal independence of donor colors and compile the equal-root steps."""
    equal_plans = {}
    sizes = {}
    h, k = 32, 33
    for target, dead, live, events in stations:
        cases = [(h, h)]
        if target == 2:
            cases.append((h, k))
        if target == 3:
            cases.append((k, h))
        for before, after in cases:
            words = [(j + 1,) for j in TRACKS] + [(-h,), (after,), (before,), (-after,)]
            factors = [() for _ in TRACKS]
            for high, low, inverted in events:
                by = inverse_word(words[low]) if inverted else words[low]
                words[high] = reduce_word(by, words[high], inverse_word(by))
                if high in TRACKS:
                    factors[high] = reduce_word(by, factors[high])
            allowed = {1, 2, h, k}
            assert words[ROOT_L] == (-h,) and words[ROOT_R] == (after,)
            for word in [*factors, words[dead], words[live]]:
                assert {abs(letter) for letter in word} <= allowed
            for track in TRACKS:
                by = factors[track]
                assert words[track] == reduce_word(by, (track + 1,), inverse_word(by))
            if before != after:
                sizes[target - 1] = [len(factors[0]), len(factors[1]), len(factors[target]),
                                     len(words[dead]), len(words[live])]
                continue
            assert all(not factor for track, factor in enumerate(factors) if track != target)
            by = factors[target]
            cap_solution = reduce_word(inverse_word(by), inverse_word(words[dead]), by)
            assert words[live] == cap_solution
            equal_plans[target] = cap_solution
    return equal_plans, sizes


def a5_tables():
    group = [p for p in permutations(range(5))
             if sum(p[i] > p[j] for i in range(5) for j in range(i + 1, 5)) % 2 == 0]
    index = {p: i for i, p in enumerate(group)}
    multiply = [bytes(index[tuple(p[i] for i in q)] for q in group) for p in group]
    invert = bytes(row.index(0) for row in multiply)
    conjugate = [bytes(multiply[multiply[p][q]][invert[p]] for q in range(60))
                 for p in range(60)]
    standard = [index[tuple(map(int, representative))] for representative in POSITIVE_CLASSES]
    return group, multiply, invert, conjugate, standard


def simultaneous_orbits(h, changed, conjugate):
    orbit_h = frozenset(row[h] for row in conjugate)
    centralizer = [row for row in conjugate if row[h] == h]
    candidates = orbit_h - {h} if changed else {h}
    unseen = set(product(candidates, range(60), range(60)))
    initial_count = len(unseen)
    weight_sum = 0
    while unseen:
        k, x, y = unseen.pop()
        orbit = {(row[k], row[x], row[y]) for row in centralizer}
        unseen.difference_update(orbit)
        weight = len(orbit)
        assert len(centralizer) % weight == 0
        weight_sum += weight
        yield min(orbit), weight, len(orbit_h)
    assert weight_sum == initial_count


def colour_interval(h, k, x, y, stations, late, equal_plans, multiply, invert, conjugate):
    initial = [x, y] + [0] * 29
    current = initial.copy()
    # For each unspliced section its present label is transport * initial * transport^-1.
    transport = [0] * 31
    for target, dead, live, events in stations:
        before = k if target == 3 else h
        after = k if target == 2 else h
        if before == after:
            value = 0
            colors = {1: current[0], 2: current[1], 32: h}
            for letter in equal_plans[target]:
                color = colors[abs(letter)]
                value = multiply[value][color if letter > 0 else invert[color]]
            initial[target] = conjugate[invert[transport[target]]][value]
            current[target] = value
            continue

        # Substitute the identity for the section colors in this calculation.
        # Their conjugators and the rail outputs were proved independent of them.
        labels = current[:2] + [0] * 29 + [invert[h], after, before, invert[after]]
        factors = [0] * 31
        for high, low, inverted in events:
            by = invert[labels[low]] if inverted else labels[low]
            labels[high] = conjugate[by][labels[high]]
            if high < 31:
                factors[high] = multiply[by][factors[high]]
        for track in TRACKS:
            transport[track] = multiply[factors[track]][transport[track]]
            current[track] = conjugate[factors[track]][current[track]]
        initial[target] = conjugate[invert[transport[target]]][invert[labels[dead]]]
        current[target] = labels[live]

    end = current.copy()
    inverse_slopes = transport[:2]
    for high, low, inverted in late:
        by = invert[end[low]] if inverted else end[low]
        end[high] = conjugate[by][end[high]]
        if high < 2:
            inverse_slopes[high] = multiply[by][inverse_slopes[high]]
    return initial, end, inverse_slopes


def literal_check(marked, initial, h, k, multiply, invert):
    """Evaluate the full literal export, keeping closure and filling residuals."""
    names = marked['generator_names']
    values = [0, *initial, h]
    station_cups = 0

    def signed_value(letter):
        return values[letter] if letter > 0 else invert[values[-letter]]

    def evaluate(relator):
        value = 0
        for letter in relator:
            value = multiply[value][signed_value(letter)]
        return value

    for relator in marked['movie_relators']:
        if len(relator) == 4:
            new, by, old, _ = relator
            while -new > len(values):
                assert names[len(values) - 1].startswith('cup ')
                station_cups += 1
                values.append(invert[k if station_cups == 1 else h])
            b, a = signed_value(by), signed_value(old)
            assert -new == len(values)
            values.append(multiply[multiply[b][a]][invert[b]])
    assert station_cups == 29 and len(values) == len(names) + 1
    assert values[marked['root_meridian']] == h != 0
    film, seam = marked['movie_relators'][:-31], marked['movie_relators'][-31:]
    assert all(evaluate(relator) == 0 for relator in film)
    return ([evaluate(relator) == 0 for relator in seam],
            [evaluate(relator) for relator in marked['inverse_product_longitudes']])


def census(marked, stations, late, equal_plans, changed, tables):
    group, multiply, invert, conjugate, standard = tables
    keys = ('tested', 'x_closed', 'y_closed', 'K_closed', 'all_closed',
            'x_filled', 'y_filled', 'both_filled', 'closed_x_filled',
            'closed_y_filled', 'closed_both_filled')
    results = []
    for h, representative in zip(standard, POSITIVE_CLASSES, strict=True):
        counts = dict.fromkeys(keys, 0)
        orbits = {key: Counter() for key in keys}
        witnesses = []
        literal_controls = set()
        for (k, x, y), weight, class_size in simultaneous_orbits(h, changed, conjugate):
            initial, end, slopes = colour_interval(h, k, x, y, stations, late, equal_plans,
                                                   multiply, invert, conjugate)
            x_close, y_close = (initial[i] == end[i] for i in range(2))
            k_close = initial[2:] == end[2:]
            closed = x_close and y_close and k_close
            x_fill, y_fill = (slope == 0 for slope in slopes)
            qualifies = (True, x_close, y_close, k_close, closed, x_fill, y_fill,
                         x_fill and y_fill, closed and x_fill, closed and y_fill,
                         closed and x_fill and y_fill)
            for key, passed in zip(keys, qualifies, strict=True):
                if passed:
                    counts[key] += weight
                    orbits[key][weight] += 1
            if qualifies not in literal_controls or qualifies[-1]:
                literal_controls.add(qualifies)
                closure_check, slope_check = literal_check(marked, initial, h, k, multiply, invert)
                assert closure_check == [initial[i] == end[i] for i in TRACKS]
                assert slope_check == slopes
            if qualifies[-1]:
                witnesses.append([group[i] for i in (h, k, x, y)])
        results.append({'h': representative, 'class_size': class_size,
                        'counts_at_fixed_h': counts, 'orbits_by_fixed_h_weight': orbits,
                        'literal_control_count': len(literal_controls), 'witnesses': witnesses})
    return results


def main():
    marked = json.load(sys.stdin)['marked']
    stations, late = read_movie(marked)
    equal_plans, sizes = compile_stations(stations)
    tables = a5_tables()
    result = {'formal_boundary_word_lengths': sizes,
              'first_interval': census(marked, stations, late, equal_plans, True, tables),
              'equal_root': census(marked, stations, late, equal_plans, False, tables)}
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
