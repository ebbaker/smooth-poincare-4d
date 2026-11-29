#!/usr/bin/env python3
"""Replay the signed two-component diagram and the E45 Fox computation."""

import json
from collections import defaultdict
from hashlib import sha256
from math import gcd

from e11_shortcut_determinants import WEX, determinant, dual_graph, fox


SIGNED_SOURCE = "f8102835b2008bc535970e1ac34a868333d2ce338bed21b364bc0ac1c13e5348"
CLEAN = range(1, 13)
COMPLEMENT = range(13, 33)


def build_visits(switches):
    """Label a crossing by (original row, old over lane, old under lane)."""
    visits = defaultdict(list)
    hands = {}
    directions = (1, -1, 1)

    def lanes(incoming_arc):
        return (0, 1, 2) if incoming_arc in CLEAN else (0,)

    for row, (under, b, _, d) in enumerate(WEX, 1):
        tau = 1 if d == b % 32 + 1 else -1
        over = b if tau == 1 else d
        # In oriented chart coordinates, the old under branch points along +x
        # and the old over branch along tau*y. Lanes go to the right.
        over_order = sorted(lanes(over), reverse=tau == -1)
        under_order = sorted(lanes(under), reverse=tau == 1)
        for under_lane in under_order:
            for over_lane in over_order:
                crossing = (row, over_lane, under_lane)
                switched = row in switches and over_lane != 0
                visits[under_lane, under].append((crossing, not switched))
                original_hand = -tau * directions[over_lane] * directions[under_lane]
                hands[crossing] = -original_hand if switched else original_hand
        for over_lane in over_order:
            for under_lane in under_order:
                crossing = (row, over_lane, under_lane)
                switched = row in switches and over_lane != 0
                visits[over_lane, over].append((crossing, switched))

    def follow(lane, arcs):
        return [visit for edge in arcs for visit in visits[lane, edge]]

    short = follow(0, CLEAN) + follow(1, CLEAN)[::-1]
    long = follow(2, CLEAN) + follow(0, COMPLEMENT)
    return (short, long), dict(sorted(hands.items()))


def signed_pd(components, hands):
    """Give each component its own interval of consecutive oriented edge labels."""
    edges = defaultdict(dict)
    base = 0
    for word in components:
        for index, (crossing, under) in enumerate(word):
            incoming = base + ((index - 1) % len(word)) + 1
            outgoing = base + index + 1
            edges[crossing][under] = (incoming, outgoing)
        base += len(word)
    result = []
    for crossing, hand in hands.items():
        under_in, under_out = edges[crossing][True]
        over_in, over_out = edges[crossing][False]
        b, d = (over_out, over_in) if hand == 1 else (over_in, over_out)
        result.append([under_in, b, under_out, d])
    return result


def fox_at_minus_one(components, hands):
    """Wirtinger Fox specialization, with one variable per underpass interval."""
    rows = {crossing: [0] * len(hands) for crossing in hands}
    first = 0
    for word in components:
        count = sum(under for _, under in word)
        assert count > 0
        index = count - 1
        for crossing, under in word:
            row = rows[crossing]
            if under:
                row[first + index] -= 1
                index = (index + 1) % count
                row[first + index] -= 1
            else:
                row[first + index] += 2
        first += count
    assert first == len(hands)
    assert all(sum(row) == 0 for row in rows.values())
    return list(rows.values())


def unit_eliminate(matrix):
    """Use integral row and column operations to split off unit diagonal entries."""
    remaining = [row.copy() for row in matrix]
    pivots = 0
    while remaining and remaining[0]:
        pivot = next(
            ((i, j) for i, row in enumerate(remaining)
             for j, value in enumerate(row) if abs(value) == 1),
            None,
        )
        if pivot is None:
            break
        i, j = pivot
        source = remaining.pop(i)
        remaining = [
            [value - row[j] * source[j] * source[k]
             for k, value in enumerate(row) if k != j]
            for row in remaining
        ]
        pivots += 1
    return pivots, remaining


def main():
    compact = json.dumps(WEX, separators=(",", ":")).encode("ascii")
    assert sha256(compact).hexdigest() == SIGNED_SOURCE
    cases = (((), 0, 0, 1), ((1,), 1, 246, 123), ((7,), -1, 26, 13),
             ((1, 7), 0, 112, 1))
    for switches, expected_linking, expected_minor, expected_long in cases:
        components, hands = build_visits(switches)
        diagram = signed_pd(components, hands)
        assert len(diagram) == 52
        dual_graph(diagram)  # checks occurrence counts and the 54 planar faces
        visited = [set(word) for word in components]
        names = [{crossing for crossing, _ in word} for word in components]
        mutual_sum = sum(hands[crossing] for crossing in names[0] & names[1])
        assert mutual_sum == 2 * expected_linking
        component_determinants = [
            fox([(crossing, under) for crossing, under in word
                 if (crossing, not under) in visited[index]])
            for index, word in enumerate(components)
        ]
        assert component_determinants == [1, expected_long]
        matrix = fox_at_minus_one(components, hands)
        minor = determinant([row[:-1] for row in matrix[:-1]])
        assert minor == expected_minor
        print(f"Switches {switches}: lk={expected_linking}, Fox minor={minor}, "
              f"component determinants={component_determinants}")

    # For the double switch, retain all relation rows after removing the
    # base-meridian column. The maximal minors give the integral homology order.
    pivots, reduced = unit_eliminate([row[:-1] for row in matrix])
    minors = [determinant(reduced[:i] + reduced[i + 1:]) for i in range(len(reduced))]
    assert pivots == 47 and minors == [112] * 5
    assert tuple(map(len, components)) == (48, 56)
    print("Unit pivots:", pivots)
    print("Residual matrix:", reduced)
    print("Residual maximal minors:", minors)
    print("Branched-cover H_1 order:", gcd(*minors))
    print("Double-switch PD, with edge intervals 1–48 and 49–104:")
    print(json.dumps(diagram, separators=(",", ":")))


if __name__ == "__main__":
    main()
