#!/usr/bin/env python3
"""Check the fixed E61 diagrams with grounded Dehn and all Fox relations."""

from collections import Counter
from math import gcd

from e37_region_determinants import bareiss, rotation_system
from e61_remote_full_pair import build, signed_pd, theta_graph


def relation(coefficients, grounded):
    row = Counter()
    for index, coefficient in coefficients:
        if index not in grounded:
            row[index] += coefficient
    return {index: coefficient for index, coefficient in row.items() if coefficient}


def cancel_units(rows, columns):
    """Eliminate unit relations by integral substitution in the other rows."""
    columns = set(columns)
    while True:
        unit = next(
            ((i, j, value) for i, row in enumerate(rows)
             for j, value in row.items() if abs(value) == 1),
            None,
        )
        if unit is None:
            return [[row.get(j, 0) for j in sorted(columns)] for row in rows]
        i, j, sign = unit
        substitute = rows.pop(i)
        substitute.pop(j)
        columns.remove(j)
        for row in rows:
            factor = row.pop(j, 0) * sign
            if factor:
                for index, coefficient in substitute.items():
                    value = row.get(index, 0) - factor * coefficient
                    if value:
                        row[index] = value
                    else:
                        row.pop(index, None)


def dehn_order(diagram):
    face_of, faces, darts = rotation_system(diagram)
    assert len(faces) == len(diagram) + 2
    grounded = {face_of[dart] for dart in darts[1]}
    assert len(grounded) == 2
    rows = [
        relation(((face_of[i, j], value) for j, value in enumerate((-1, 1, 1, -1))),
                 grounded)
        for i in range(len(diagram))
    ]
    residual = cancel_units(rows, set(range(len(faces))) - grounded)
    return len(faces), abs(bareiss(residual)) if residual else 1


def fox_presentation(diagram):
    """Use arc variables without first identifying the two over-strand labels."""
    rows = []
    for under_in, over_first, under_out, over_second in diagram:
        rows.extend((
            relation(((over_first, 1), (over_second, -1)), {1}),
            relation(((under_in, 1), (under_out, 1), (over_first, -2)), {1}),
        ))
    return cancel_units(rows, range(2, 2 * len(diagram) + 1))


def mod_two_nullity(rows):
    pivots = {}
    for row in rows:
        vector = sum((value % 2) << j for j, value in enumerate(row))
        while vector:
            pivot = vector.bit_length()
            if pivot not in pivots:
                pivots[pivot] = vector
                break
            vector ^= pivots[pivot]
    return len(rows[0]) - len(pivots)


def main():
    expected = (
        (0, (5, 8, -4, -4), -1, 304, 240, [1, 1089]),
        (-1, (5, 8, -2, -4), -2, 506, 232, [1, 379]),
        (1, (6, 8, -6, -4), -1, 508, 232, [1, 2557]),
    )
    for sign, sums, reference, crossings, order, component_orders in expected:
        band, clean, upper, theta_hands = theta_graph(sign)
        on_edge = {visit: side for side, word in zip("BIU", (band, clean, upper))
                   for visit in word}
        signed = Counter()
        for name, hand in theta_hands.items():
            pair = "".join(sorted((on_edge[name, False], on_edge[name, True])))
            signed[pair] += hand
        bb, bi, bu, iu = (signed[pair] for pair in ("BB", "BI", "BU", "IU"))
        assert (bb, bi, bu, iu) == sums
        assert -2 * bb + bi - bu + iu == 2 * reference

        words, hands, _ = build(sign)
        short, long = ({name for name, _ in word} for word in words)
        assert sum(hands[name] for name in short & long) == 0
        component_replay = []
        for word, self_crossings in zip(words, (short - long, long - short)):
            one = [visit for visit in word if visit[0] in self_crossings]
            signs = {name: hands[name] for name, _ in one}
            component_replay.append(dehn_order(signed_pd((one,), signs))[1])
        assert component_replay == component_orders
        diagram = signed_pd(words, hands)
        assert len(diagram) == crossings
        faces, region_order = dehn_order(diagram)
        fox = fox_presentation(diagram)
        minors = [abs(bareiss(fox[:i] + fox[i + 1:])) for i in range(len(fox))]
        fox_order = gcd(*minors)
        assert region_order == fox_order == order
        nullity = mod_two_nullity(fox)
        assert nullity == 1
        print(f"sign {sign:+}: reference {reference:+}, {crossings} crossings, {faces} faces, "
              f"Dehn {region_order}, Fox gcd {fox_order}, Fox mod-2 nullity {nullity}")
        print(f"  Component determinants {component_replay}")
        print(f"  {len(fox)} by {len(fox[0])} Fox residual, maximal minor magnitudes "
              f"{sorted(set(minors))}")


if __name__ == "__main__":
    main()
