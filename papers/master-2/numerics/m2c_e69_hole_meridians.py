"""Verify the E69 free-word identities on the frozen B44 export on stdin.

From this directory run
    python3 m2c_b44_exterior.py --export | python3 m2c_e69_hole_meridians.py
"""

from hashlib import sha256
import json
from pathlib import Path
import sys


MARKED = 'dddc5892c991181ae9f10e3dddde92c40ee00d38dab7c81d1999f7c9cc803a82'
MATERIAL = '124f44695686b8b9b6c2e92feb3ef8dddc3b1c0657232188e95b18f1cd0c67a1'
SECTIONS = range(2, 31)
H, P, Q = 32, 33, 34


def inverse(word):
    return tuple(-letter for letter in reversed(word))


def product(*words):
    stack = []
    for word in words:
        for letter in word:
            if stack and stack[-1] == -letter:
                stack.pop()
            else:
                stack.append(letter)
    return tuple(stack)


def crossing_words(labels, events):
    labels = labels.copy()
    conjugators = {track: () for track in labels}
    for high, low, power in events:
        assert power in (1, -1)
        by = labels[low] if power == 1 else inverse(labels[low])
        labels[high] = product(by, labels[high], inverse(by))
        conjugators[high] = product(by, conjugators[high])
    return labels, conjugators


def check_stations(movie, bands):
    assert movie[0] == ['cup', 'L', 'R']
    free_sections = {track: (track + 1,) for track in SECTIONS}
    station_ends = {**free_sections, 0: (), 1: (), 'L': (-H,), 'R': (Q,), 'A': (P,), 'B': (-Q,)}
    for i, band in enumerate(bands):
        rename, cup, braid, cap, keep = movie[1 + 5*i:6 + 5*i]
        assert band['station'] == i + 1
        target = i + 2
        dead, live = ('B', 'A') if band['sign'] == 1 else ('A', 'B')
        assert rename == ['rename', 'R', 'A'] and cup == ['cup', 'R', 'B']
        assert braid[:2] == ['crossings', f'station {i + 1}']
        assert cap == ['cap', target, dead] and keep == ['rename', live, target]
        out, conjugators = crossing_words(station_ends, braid[2])
        assert out['L'] == (-H,) and out['R'] == (Q,)
        assert out['A'] == (Q, P, -Q) and out['B'] == (-Q,)
        assert out[0] == out[1] == ()
        for track in SECTIONS:
            by = (Q, -P) if track < target else (Q,) if track == target else ()
            assert conjugators[track] == by
            assert out[track] == product(by, free_sections[track], inverse(by))
        cap_solution = product((-Q,), inverse(out[dead]), (Q,))
        assert cap_solution == ((Q,) if band['sign'] == 1 else (-P,))
        for track in (0, 1):
            # After all r_i equal h, each station has zero hole-longitude increment.
            assert {abs(letter) for letter in conjugators[track]} <= {H, P, Q}
            assert sum(1 if letter > 0 else -1 for letter in conjugators[track]) == 0
    cap_index = 1 + 5 * len(bands)
    assert movie[cap_index] == ['cap', 'L', 'R']
    return movie[cap_index + 1:]


def check_late(slots, bands):
    assert [slot[:2] for slot in slots] == [['crossings', f'slot {i}'] for i in range(1, 8)]
    assert [len(slot[2]) for slot in slots] == [58, 58, 214, 58, 58, 214, 214]
    initial = {0: (), 1: (), **{track: (track + 1,) for track in SECTIONS}}
    first = tuple(track + 1 for track in reversed(SECTIONS) if bands[track - 2]['donor'] == 1)
    second = tuple(track + 1 for track in reversed(SECTIONS) if bands[track - 2]['donor'] == 2)
    mixed_prefix = (product(inverse(product(second, first)), first), inverse(first))
    prefixes = [((), ()), ((), ()), mixed_prefix, mixed_prefix, mixed_prefix,
                ((), ()), (second, product(second, first, inverse(second)))]
    events = []
    for slot, family_factors in zip(slots, prefixes, strict=True):
        events.extend(slot[2])
        out, factors = crossing_words(initial, events)
        for track in SECTIONS:
            by = family_factors[bands[track - 2]['donor'] - 1]
            assert factors[track] == by
            assert out[track] == product(by, initial[track], inverse(by))
        assert out[0] == out[1] == ()
    inverse_longitude_exponents = [sum(bands[abs(letter) - 3]['sign'] * (1 if letter > 0 else -1)
                                       for letter in factors[hole]) for hole in (0, 1)]
    assert inverse_longitude_exponents == [0, -1]
    return first, second, inverse_longitude_exponents


def check_signed_excursion(bands):
    assert [band['donor'] for band in bands] == [1] * 3 + [2] * 26
    assert [band['sign'] for band in bands[:3]] == [-1, 1, -1]
    heights = [0]
    lower_endpoints = []
    signs = [band['sign'] for band in bands[3:]]
    for sign in signs:
        new_height = heights[-1] + sign
        lower_endpoints.append(min(new_height, heights[-1]))
        heights.append(new_height)
    base = min(heights)
    edges = [sign * (height - base + 1) for height, sign in zip(lower_endpoints, signs, strict=True)]
    assert heights[-1] == 0 and product(tuple(reversed(edges))) == ()
    return heights


def check_infinite_cyclic_model(marked, bands):
    """Check h=1 in additive Z, including the signed literal cup variables."""
    names = marked['generator_names']
    assert marked['initial_holes'] == [1, 2] and marked['root_meridian'] == 32
    values = [0, 0, 0, *(band['sign'] for band in bands), 1]
    count_cups = 0

    def exponent(word):
        return sum(values[letter] if letter > 0 else -values[-letter] for letter in word)

    for relator in marked['movie_relators']:
        if len(relator) == 4:
            new = -relator[0]
            while len(values) < new:
                assert names[len(values) - 1] == 'cup R/B'
                values.append(-1)
                count_cups += 1
            assert len(values) == new
            values.append(exponent(relator[1:]))
        assert exponent(relator) == 0
    assert count_cups == 29 and len(values) == len(names) + 1
    assert values[marked['root_meridian']] == 1
    return [exponent(word) for word in marked['inverse_product_longitudes']]


def main():
    marked = json.load(sys.stdin)['marked']
    packed = json.dumps(marked, sort_keys=True, separators=(',', ':')).encode()
    assert sha256(packed).hexdigest() == MARKED
    raw = Path(__file__).with_name('m2c_b43_material.json').read_bytes()
    assert sha256(raw).hexdigest() == MATERIAL
    bands = json.loads(raw)['bands']
    slots = check_stations(marked['movie'], bands)
    first, second, slopes = check_late(slots, bands)
    heights = check_signed_excursion(bands)
    assert check_infinite_cyclic_model(marked, bands) == slopes
    print(json.dumps({'stations': len(bands), 'late_crossings': sum(len(s[2]) for s in slots),
                      'family_sizes': [len(first), len(second)], 'second_family_heights': heights,
                      'inverse_product_longitude_exponents': slopes,
                      'literal_movie_relators_satisfied_in_Z': len(marked['movie_relators'])}, indent=2))


if __name__ == '__main__':
    main()
