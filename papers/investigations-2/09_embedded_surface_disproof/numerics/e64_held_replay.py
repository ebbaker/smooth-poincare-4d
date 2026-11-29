#!/usr/bin/env python3
"""Rebuild the held pairs and compute homology from every presentation row."""

from collections import defaultdict
from hashlib import sha256
from math import gcd
import json

from e61_remote_full_pair import theta_graph


def pair_diagram(sign, keep_short, swap_sockets=False):
    band, clean, upper, hands = theta_graph(sign)
    common = clean if keep_short else upper
    other_input = upper if keep_short else clean
    doubled = set(common)
    band_visits = set(band) if keep_short else set()
    crossed = {}
    passages = {}
    for name, hand in hands.items():
        over, under = (name, False), (name, True)
        overs = tuple(range(2 if over in doubled else 1))
        unders = tuple(range(2 if under in doubled else 1))
        # Under points along (1,0) and over along (0,-hand). The right
        # offsets therefore project to (0,-j) and (-hand*i,0).
        for i in overs:
            passages[over, i] = [
                ((name, i, j), False) for j in sorted(unders, key=lambda j: hand * j)
            ]
        for j in unders:
            passages[under, j] = [
                ((name, i, j), True) for i in sorted(overs, key=lambda i: -hand * i)
            ]
        reverse_hand = (over in band_visits) != (under in band_visits)
        for i in overs:
            for j in unders:
                crossed[name, i, j] = -hand if reverse_hand else hand

    def follow(edge, lane=0):
        return [visit for old in edge for visit in passages[old, lane]]

    output_lane = int(swap_sockets)
    common_output = follow(common, output_lane)
    common_input = follow(common, 1 - output_lane)
    output_tail = follow(band)
    if keep_short:
        output_tail.reverse()
    input_tail = follow(other_input)
    reference = linking(common_output + output_tail, common_input + input_tail, crossed)
    wanted = (sign - 1) if keep_short else (1 - sign)
    turns = wanted - reference
    braid = [[], []]
    for index in range(2 * abs(turns)):
        name = ("common framing", index)
        crossed[name] = 1 if turns > 0 else -1
        output_under = bool((index + (turns < 0)) % 2)
        braid[0].append((name, output_under))
        braid[1].append((name, not output_under))
    output = braid[0] + common_output + output_tail
    held = braid[1] + common_input + input_tail
    assert linking(output, held, crossed) == wanted
    return pd_from_visits((output, held), crossed), reference, wanted


def linking(left, right, hands):
    mixed = {name for name, _ in left} & {name for name, _ in right}
    twice = sum(hands[name] for name in mixed)
    assert twice % 2 == 0
    return twice // 2


def pd_from_visits(words, hands):
    endpoints = defaultdict(dict)
    count = 0
    for word in words:
        previous = count + len(word)
        for current, (name, under) in enumerate(word, count + 1):
            assert under not in endpoints[name]
            endpoints[name][under] = (previous, current)
            previous = current
        count += len(word)
    pd = []
    for name, hand in hands.items():
        incoming, outgoing = endpoints[name][True]
        over = endpoints[name][False]
        first, second = over if hand < 0 else over[::-1]
        pd.append([incoming, first, outgoing, second])
    return pd


def face_count(pd):
    flags = defaultdict(list)
    for crossing, row in enumerate(pd):
        for corner, edge in enumerate(row):
            flags[edge].append(4 * crossing + corner)
    assert all(len(ends) == 2 for ends in flags.values())
    mate = {x: y for a, b in flags.values() for x, y in [(a, b), (b, a)]}
    unseen = set(mate)
    count = 0
    while unseen:
        mark = start = min(unseen)
        while mark in unseen:
            unseen.remove(mark)
            other = mate[mark]
            crossing, corner = divmod(other, 4)
            mark = 4 * crossing + (corner + 1) % 4
        assert mark == start
        count += 1
    return count


def relation_rows(pd):
    root = {arc: arc for row in pd for arc in row}

    def strand(arc):
        while arc != root[arc]:
            arc = root[arc]
        return arc

    for _, b, _, d in pd:
        root[strand(b)] = strand(d)
    strands = sorted({strand(arc) for arc in root})
    assert len(strands) == len(pd)
    base = strands[0]
    rows = []
    for a, b, c, _ in pd:
        row = defaultdict(int)
        for arc, coefficient in ((a, 1), (c, 1), (b, -2)):
            row[strand(arc)] += coefficient
        rows.append({j: value for j, value in row.items() if j != base and value})
    return rows, strands[1:]


def eliminate_units(rows, columns):
    columns = set(columns)
    units = 0
    while True:
        pivot = next(
            ((i, col) for i, row in enumerate(rows) for col, val in row.items() if abs(val) == 1),
            None,
        )
        if pivot is None:
            return rows, sorted(columns), units
        i, col = pivot
        using = rows.pop(i)
        columns.remove(col)
        for row in rows:
            factor = row.pop(col, 0) * using[col]
            if factor:
                for j, val in using.items():
                    if j != col:
                        updated = row.get(j, 0) - factor * val
                        if updated:
                            row[j] = updated
                        else:
                            row.pop(j, None)
        units += 1


def determinant(matrix):
    if not matrix:
        return 1
    previous = 1
    for k in range(len(matrix) - 1):
        which = next((i for i in range(k, len(matrix)) if matrix[i][k]), None)
        if which is None:
            return 0
        matrix[k], matrix[which] = matrix[which], matrix[k]
        pivot = matrix[k][k]
        for i in range(k + 1, len(matrix)):
            for j in range(k + 1, len(matrix)):
                value = pivot * matrix[i][j] - matrix[i][k] * matrix[k][j]
                matrix[i][j], remainder = divmod(value, previous)
                assert not remainder
        previous = pivot
    return abs(matrix[-1][-1])


def order(pd):
    rows, columns, units = eliminate_units(*relation_rows(pd))
    assert len(rows) == len(columns) + 1
    remaining = [[row.get(col, 0) for col in columns] for row in rows]
    minors = [
        determinant([row[:] for i, row in enumerate(remaining) if i != k])
        for k in range(len(remaining))
    ]
    return gcd(*minors), units, sorted(set(minors))


def main():
    expected_orders = (18, 14, 2124, 20, 2088, 24)
    for i, (sign, short) in enumerate((s, k) for s in (0, -1, 1) for k in (True, False)):
        pd, reference, wanted = pair_diagram(sign, short)
        faces = face_count(pd)
        assert faces == len(pd) + 2
        amount, units, minors = order(pd)
        assert amount == expected_orders[i]
        digest = sha256(json.dumps(pd, separators=(",", ":")).encode("ascii")).hexdigest()
        swapped, _, _ = pair_diagram(sign, short, swap_sockets=True)
        swap_deficit = len(swapped) + 2 - face_count(swapped)
        assert swap_deficit == 4
        print(
            f"{sign:+d} {'short' if short else 'long'} lk {reference:+d} -> {wanted:+d}, "
            f"{len(pd)} crossings / {faces} faces, {units} unit pivots, "
            f"maximal-minor values {minors}, |H1| {amount}, "
            f"swapped-socket face deficit {swap_deficit}, PD {digest}"
        )


if __name__ == "__main__":
    main()
