#!/usr/bin/env python3
"""Verify the signed two-crossing unknotting sequence on the WEX diagram."""

from collections import defaultdict

from e07_kh_comparison import source_pd


SWITCHES = (1, 7)
# Entries give the move, then the current crossing rows and outgoing face edges.
MOVES = (
    (3, (12, 13, 16), (19, 26, 32)),
    (3, (14, 16, 15), (27, 31, 23)),
    (2, (7, 8), (29, 11)),
    (1, (14,), (26,)),
    (2, (12, 13), (25, 21)),
    (2, (10, 11), (17, 22)),
    (3, (7, 8, 9), (10, 15, 17)),
    (1, (9,), (16,)),
    (2, (6, 8), (9, 14)),
    (3, (1, 2, 3), (1, 7, 3)),
    (3, (3, 4, 5), (4, 10, 6)),
    (1, (3,), (5,)),
    (3, (3, 4, 5), (4, 7, 9)),
    (1, (5,), (8,)),
    (3, (2, 4, 3), (6, 4, 8)),
    (1, (4,), (5,)),
    (2, (2, 3), (4, 6)),
    (1, (1,), (2,)),
)


def signed_visits(pd):
    """Put the crossing number on under visits and its negative on over visits."""
    size = 2 * len(pd)
    visits = [0] * size
    hands = {}
    for crossing, (a, b, c, d) in enumerate(pd, start=1):
        assert a % size + 1 == c
        assert (b % size + 1 == d) != (d % size + 1 == b)
        over = d if b % size + 1 == d else b
        assert visits[c - 1] == visits[over - 1] == 0 and c != over
        visits[c - 1], visits[over - 1] = crossing, -crossing
        hands[crossing] = -1 if over == d else 1
    return visits, hands


def planar_diagram(visits, hands):
    """Recover the PD from traversal and crossing handedness."""
    incoming_under, incoming_over = {}, {}
    for incoming in range(1, len(visits) + 1):
        following = visits[incoming % len(visits)]
        if following > 0:
            incoming_under[following] = incoming
        else:
            incoming_over[-following] = incoming
    assert set(incoming_under) == set(incoming_over) == set(hands)
    pd = []
    for crossing in hands:
        a = incoming_under[crossing]
        c = a % len(visits) + 1
        x = incoming_over[crossing]
        y = x % len(visits) + 1
        b, d = (y, x) if hands[crossing] == 1 else (x, y)
        pd.append([a, b, c, d])
    return pd


def faces(pd):
    """Walk the rotation system with counterclockwise slots 0, 1, 2, 3."""
    ends = defaultdict(list)
    for row, crossing in enumerate(pd, start=1):
        for slot, edge in enumerate(crossing):
            ends[edge].append((row, slot))
    twins = {}
    for left, right in ends.values():
        twins[left], twins[right] = right, left
    remaining = set(twins)
    result = []
    while remaining:
        start = min(remaining)
        dart = start
        face = []
        while dart in remaining:
            face.append(dart)
            remaining.remove(dart)
            row, slot = twins[dart]
            dart = (row, (slot + 1) % 4)
        assert dart == start
        result.append(face)
    assert len(result) == len(pd) + 2
    return result


def replay(pd):
    visits, hands = signed_visits(pd)
    assert planar_diagram(visits, hands) == pd
    visits = [-crossing if abs(crossing) in SWITCHES else crossing for crossing in visits]
    for crossing in SWITCHES:
        hands[crossing] *= -1

    counts = [len(hands)]
    for move, rows, edges in MOVES:
        pd = planar_diagram(visits, hands)
        (face,) = (
            face for face in faces(pd)
            if tuple(row for row, _ in face) == rows
            and tuple(pd[row - 1][slot] for row, slot in face) == edges
        )
        assert len(face) == len(set(rows)) == move
        names = tuple(hands)
        if move == 3:
            edge_kinds = []
            active_visits = set()
            for index, (_, slot) in enumerate(face):
                # Entry precedes exit in the face walk's counterclockwise order.
                next_exit = face[(index + 1) % 3][1]
                edge_kinds.append((slot % 2, (next_exit - 1) % 2))
                first, second = edges[index] - 1, edges[index] % len(visits)
                assert not active_visits.intersection({first, second})
                active_visits.update({first, second})
                visits[first], visits[second] = visits[second], visits[first]
            assert (0, 0) in edge_kinds and (1, 1) in edge_kinds
        else:
            removed = {names[row - 1] for row in rows}
            if move == 2:
                (_, first_slot), (_, second_slot) = face
                assert first_slot % 2 != second_slot % 2
                assert sum(hands[crossing] for crossing in removed) == 0
            visits = [crossing for crossing in visits if abs(crossing) not in removed]
            for crossing in removed:
                del hands[crossing]
        counts.append(len(hands))

    assert visits == [] and hands == {}
    return counts


if __name__ == "__main__":
    print("Switched rows:", *SWITCHES)
    print("Crossing counts:", *replay(source_pd()))
