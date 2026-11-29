#!/usr/bin/env python3
"""Construct and test bare lower splittings of the signed WEX two-switch row."""

import argparse
import json
from collections import Counter, defaultdict
from itertools import groupby, product

from e11_shortcut_determinants import WEX, determinant, fox
from e17_unknotting_witness import faces


VISITS = 2 * len(WEX)
SWITCH_VISITS = ((1, 4), (10, 29))
SWITCH_ROWS = (1, 7)
ORIENTATION = (1, -1, 1)


def path_after(gap, length):
    """Incoming labels of the visits after the initial foot, in traversal order."""
    return tuple((gap + i) % VISITS + 1 for i in range(length))


def build(gap, length, side, moving):
    """Return the two oriented words, crossing signs, linking number, and PD."""
    interval = path_after(gap, length)
    complement = path_after(gap + length, VISITS - length)
    selected = dict(zip(SWITCH_ROWS, moving, strict=True))
    arrivals = defaultdict(list)
    signs = {}

    for row, (under_visit, b, _, d) in enumerate(WEX, 1):
        tau = 1 if d == b % VISITS + 1 else -1
        over_visit = b if tau == 1 else d
        original_under_lanes = (0, 1, 2) if under_visit in interval else (0,)
        original_over_lanes = (0, 1, 2) if over_visit in interval else (0,)
        # Positive side is right: the over lane crosses the +x under strand at x=tau*lane.
        by_offset = lambda lane: tau * side * lane
        chosen_visit = selected.get(row)
        if chosen_visit is not None:
            assert chosen_visit in interval and chosen_visit in (over_visit, under_visit)

        def flips(o, u):
            return ((chosen_visit == over_visit and o != 0) or
                    (chosen_visit == under_visit and u != 0))

        for u in original_under_lanes:
            for o in sorted(original_over_lanes, key=by_offset):
                crossing = (row, o, u)
                flipped = flips(o, u)
                arrivals[u, under_visit].append((crossing, not flipped))
                signs[crossing] = -tau * ORIENTATION[u] * ORIENTATION[o] * (-1 if flipped else 1)
        for o in original_over_lanes:
            for u in sorted(original_under_lanes, key=by_offset, reverse=True):
                crossing = (row, o, u)
                arrivals[o, over_visit].append((crossing, flips(o, u)))

    def along(lane, visits):
        return [crossing for visit in visits for crossing in arrivals[lane, visit]]

    stationary = along(0, interval)
    first_side = along(1, interval)
    second_side = along(2, interval)
    outside = along(0, complement)
    short = stationary + first_side[::-1]
    long = second_side + outside
    linking = link_number(short, long, signs)
    # The two local increments to linking equal the opposite source signs.
    assert linking == 0
    pd = planar_diagram((short, long), signs)
    faces(pd)
    return (short, long), signs, linking, pd


def link_number(first, second, signs):
    mixed = {crossing for crossing, _ in first} & {crossing for crossing, _ in second}
    signed_sum = sum(signs[crossing] for crossing in mixed)
    assert signed_sum % 2 == 0
    return signed_sum // 2


def planar_diagram(words, signs):
    """Restore the counterclockwise PD using the labels on each oriented component."""
    lanes = defaultdict(dict)
    start = 1
    for word in words:
        for i, (crossing, under) in enumerate(word):
            assert under not in lanes[crossing]
            lanes[crossing][under] = (start + i, start + (i + 1) % len(word))
        start += len(word)
    diagram = []
    for crossing, hand in signs.items():
        a, c = lanes[crossing][True]
        b, d = lanes[crossing][False]
        if hand == 1:
            b, d = d, b
        diagram.append((a, b, c, d))
    return diagram


def component_word(word):
    names = Counter(crossing for crossing, _ in word)
    return [(crossing, under) for crossing, under in word if names[crossing] == 2]


def fox_minor(words, row_names):
    """Ordinary Fox evaluation at t=-1 with one row and one column deleted."""
    rows = {crossing: defaultdict(int) for crossing in row_names}
    offset = 0
    for word in words:
        under_count = sum(under for _, under in word)
        assert under_count > 0
        variable = under_count - 1
        for crossing, under in word:
            row = rows[crossing]
            if under:
                row[offset + variable] -= 1
                variable = (variable + 1) % under_count
                row[offset + variable] -= 1
            else:
                row[offset + variable] += 2
        offset += under_count
    assert offset == len(rows)
    assert all(sum(row.values()) == 0 for row in rows.values())
    return [{key: value for key, value in row.items() if value and key != offset - 1}
            for row in list(rows.values())[:-1]]


def sparse_determinant(rows):
    """Eliminate unit pivots sparsely before computing the exact remaining minor."""
    columns = set(range(len(rows)))
    while rows:
        index = min(range(len(rows)), key=lambda i: len(rows[i]))
        row = rows[index]
        if not row:
            return 0
        pivot = next((column for column, value in row.items() if abs(value) == 1), None)
        if pivot is None:
            unit = next(((i, col) for i, other in enumerate(rows) for col, coefficient in other.items()
                         if abs(coefficient) == 1), None)
            if unit is None:
                return determinant([[r.get(column, 0) for column in sorted(columns)] for r in rows])
            index, pivot = unit
        row = rows.pop(index)
        columns.remove(pivot)
        pivot_value = row.pop(pivot)
        for other in rows:
            factor = other.pop(pivot, 0) * pivot_value
            if factor:
                for column, value in row.items():
                    other[column] = other.get(column, 0) - factor * value
                    if other[column] == 0:
                        del other[column]
    return 1


def component_determinant(word):
    names = [name for name, under in word if under]
    return sparse_determinant(fox_minor((word,), names)) if names else 1


def evaluate(gap, length, side, moving, keep_example=False):
    words, signs, lk, pd = build(gap, length, side, moving)
    minor = fox_minor(words, signs)
    det = sparse_determinant(minor)
    component_words = [component_word(word) for word in words]
    short_det, long_det = (component_determinant(word) for word in component_words)
    assert long_det == 1
    record = {"gap": gap, "length": length, "side": side, "moving": moving,
              "linking_number": lk, "crossings": len(pd),
              "determinant": det, "short_determinant": short_det, "long_determinant": long_det}
    if keep_example:
        assert [short_det, long_det] == [fox(word) for word in component_words]
        assert det == determinant([[r.get(i, 0) for i in range(len(signs)-1)]
                                   for r in fox_minor(words, signs)])
        record["PD"] = pd
    return record


def cases():
    for gap in range(1, VISITS + 1):
        for length in range(1, VISITS + 1):
            interval = path_after(gap, length)
            options = [[visit for visit in choice if visit in interval] for choice in SWITCH_VISITS]
            for side, row1, row7 in product((-1, 1), *options):
                yield gap, length, side, (row1, row7)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--early', action='store_true', help='Evaluate the two designated trials only')
    parser.add_argument('--all', action='store_true', help='Include every certificate record in the output')
    args = parser.parse_args()
    early = [evaluate(3, 7, side, (4, 10), keep_example=True) for side in (-1, 1)]
    e45 = [evaluate(32, 12, side, (1, 10), keep_example=True) for side in (-1, 1)]
    assert all(record['determinant'] == 112 for record in e45)
    if args.early:
        print(json.dumps({'early': early, 'e45': e45}, indent=2))
        return

    records = [evaluate(*case) for case in cases()]
    histogram = Counter(r['determinant'] for r in records)
    by_hand = []
    key = lambda record: (record['moving'], record['side'])
    for (moving, side), group in groupby(sorted(records, key=key), key):
        by_hand.append({'moving': moving, 'side': side,
                        'determinants': Counter(r['determinant'] for r in group)})
    result = {'count': len(records), 'gaps_and_lengths': len({(r['gap'], r['length']) for r in records}),
              'determinants': histogram, 'by_hand': by_hand, 'zero_count': histogram[0],
              'minimum_nonzero': min(det for det in histogram if det > 0),
              'short_determinants': Counter(r['short_determinant'] for r in records),
              'linking_numbers': Counter(r['linking_number'] for r in records),
              'early': early, 'e45': e45}
    if args.all:
        result['cases'] = records
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
