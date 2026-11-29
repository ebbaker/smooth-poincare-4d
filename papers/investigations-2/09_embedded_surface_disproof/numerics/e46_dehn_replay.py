#!/usr/bin/env python3
"""Replay the E41 triples with corner equations at the sign character."""

from collections import Counter, defaultdict
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path


W, S, E, N = range(4)
TURNS = {1, 7}
SOURCE = (
    Path(__file__).resolve().parents[2]
    / "07_counterexample_tests/01_examples/notes/E08_SIGNED_INPUT.md"
)
DIGEST = "f8102835b2008bc535970e1ac34a868333d2ce338bed21b364bc0ac1c13e5348"


def old_projection():
    pd = json.loads(SOURCE.read_text().split("```json\n", 1)[1].splitlines()[0])
    assert sha256(json.dumps(pd, separators=(",", ":")).encode()).hexdigest() == DIGEST
    return pd


def model(turns, right=True):
    """Visits name entering and leaving compass ports, prior to sewing edges."""
    original = old_projection()
    heights = {}
    signs = {}
    visits = defaultdict(list)
    normal = 1 if right else -1
    for number, (under, first_over, outgoing, second_over) in enumerate(original, 1):
        assert outgoing == under % 32 + 1
        tau = 1 if second_over == first_over % 32 + 1 else -1
        over = first_over if tau > 0 else second_over
        assert (second_over if tau > 0 else first_over) == over % 32 + 1
        under_lanes = range(3) if under <= 12 else range(1)
        over_lanes = range(3) if over <= 12 else range(1)
        over_ports = (S, N) if tau > 0 else (N, S)
        for u in under_lanes:
            for o in over_lanes[::tau * normal]:
                vertex = number, u, o
                visits[under, u].append((vertex, W, E))
                heights[vertex] = {W, E} if number in turns and o else {S, N}
                signs[vertex] = -tau * (-1 if number in turns and o else 1)
        for o in over_lanes:
            for u in under_lanes[::-tau * normal]:
                visits[over, o].append(((number, u, o), *over_ports))

    def path(arcs, lane):
        return [visit for arc in arcs for visit in visits[arc, lane]]

    interval = range(1, 13)
    return_path = [(v, end, start) for v, start, end in reversed(path(interval, 1))]
    short = path(interval, 0) + return_path
    long = path(interval, 2) + path(range(13, 33), 0)
    return (short, long), heights, signs


def faces(circuits):
    """Sew consecutive ports and follow right faces by twin then advance."""
    twins = {}
    for circuit in circuits:
        for previous, following in zip(circuit[-1:] + circuit[:-1], circuit):
            tail = previous[0], previous[2]
            head = following[0], following[1]
            assert tail not in twins and head not in twins
            twins[tail], twins[head] = head, tail
    index = {}
    boundaries = []
    for origin in sorted(twins):
        if origin in index:
            continue
        current = origin
        boundary = []
        while current not in index:
            index[current] = len(boundaries)
            boundary.append(current)
            vertex, port = twins[current]
            current = vertex, (port + 1) % 4
        assert current == origin
        boundaries.append(boundary)
    return index, boundaries, twins


def rank_and_determinant(matrix):
    """Exact rational Gaussian elimination, including singular controls."""
    work = [[Fraction(entry) for entry in row] for row in matrix]
    result = Fraction(1)
    rank = 0
    for i in range(len(matrix)):
        pivot = next((j for j in range(rank, len(work)) if work[j][i]), None)
        if pivot is None:
            continue
        if pivot != rank:
            work[rank], work[pivot] = work[pivot], work[rank]
            result = -result
        value = work[rank][i]
        result *= value
        for j in range(rank + 1, len(work)):
            coeff = work[j][i] / value
            if coeff:
                for k in range(i + 1, len(work)):
                    work[j][k] -= coeff * work[rank][k]
                work[j][i] = 0
        rank += 1
    if rank < len(matrix):
        return rank, 0
    assert result.denominator == 1
    return rank, abs(result.numerator)


def dehn(circuits, heights):
    face, boundaries, twins = faces(circuits)
    assert len(boundaries) == len(heights) + 2
    based_edge = min(twins)
    pinned = {face[based_edge], face[twins[based_edge]]}
    assert len(pinned) == 2
    free = sorted(set(range(len(boundaries))) - pinned)
    matrix = []
    for vertex, over in sorted(heights.items()):
        equations = (-1, -1, 1, 1) if over == {W, E} else (-1, 1, 1, -1)
        eq = [0] * len(boundaries)
        for port, coefficient in enumerate(equations):
            eq[face[vertex, port]] += coefficient
        matrix.append([eq[i] for i in free])
    rank, det = rank_and_determinant(matrix)
    return len(boundaries), len(free) - rank, det, pinned


def linking(circuits, signs):
    short, long = circuits
    short_hits = Counter(v for v, _, _ in short)
    long_hits = Counter(v for v, _, _ in long)
    mixed = sorted(short_hits.keys() & long_hits.keys())
    # Exactly one of the visits at each mixed crossing is on the reversed lane
    # if that crossing involves lane 1.
    signed = {v: signs[v] * (-1 if 1 in v[1:] else 1) for v in mixed}
    by_row = Counter()
    for v, sign in signed.items():
        by_row[v[0]] += sign
    assert sum(signed.values()) % 2 == 0
    return sum(signed.values()) // 2, dict(sorted(by_row.items())), len(mixed)


def forget(circuit):
    counts = Counter(v for v, _, _ in circuit)
    return [visit for visit in circuit if counts[visit[0]] == 2]


def short_id(v):
    row, u, o = v
    return 4 * (row - 1) + 1 + 2 * o + u


def signed_word(circuit, heights, vertex_id):
    return [vertex_id(v) * (-1 if start in heights[v] else 1) for v, start, _ in circuit]


def verify_switched_long(long, heights, signs):
    expected = [0] * 32
    expected_signs = {}
    for row, (a, b, c, d) in enumerate(old_projection(), 1):
        forward = d == b % 32 + 1
        incoming_over = b if forward else d
        height = -1 if row in TURNS else 1
        expected[a - 1] = height * row
        expected[incoming_over - 1] = -height * row
        expected_signs[row] = height * (-1 if forward else 1)
    assert signed_word(long, heights, lambda vertex: vertex[0]) == expected
    assert {v[0]: signs[v] for v, _, _ in long} == expected_signs


def simplify_short(circuit, heights, signs):
    circuit = forget(circuit)
    moves = []
    while circuit:
        _, boundaries, twins = faces((circuit,))
        current_crossings = {v for v, _, _ in circuit}
        assert len(boundaries) == len(current_crossings) + 2
        for boundary in sorted(boundaries, key=lambda f: (len(f), f)):
            if len(boundary) == 1:
                removed = {boundary[0][0]}
                assert twins[boundary[0]][0] in removed
                move = "I"
                break
            if len(boundary) > 2:
                return moves, circuit
            removed = {v for v, _ in boundary}
            if len(removed) < 2:
                continue
            types = []
            for v, port in boundary:
                w, other_port = twins[v, port]
                left_over = port in heights[v]
                right_over = other_port in heights[w]
                types.append((left_over, right_over))
            if sorted(types) != [(False, False), (True, True)]:
                continue
            oriented_signs = {
                v: signs[v] * (-1) ** sum(lane == 1 for lane in v[1:]) for v in removed
            }
            assert sum(oriented_signs.values()) == 0
            move = "II"
            break
        else:
            return moves, circuit
        moves.append((move, sorted(removed)))
        circuit = [visit for visit in circuit if visit[0] not in removed]
    return moves, circuit


def main():
    controls = ((set(), 0, 1, 0), ({1}, 1, 0, 246), ({7}, -1, 0, 26), (TURNS, 0, 0, 112))
    for turns, expected_lk, expected_nullity, expected_det in controls:
        circuits, heights, signs = model(turns)
        lk, by_row, mixed = linking(circuits, signs)
        count, nullity, det, pinned = dehn(circuits, heights)
        print(f"turns={sorted(turns)} crossings={len(heights)} faces={count} lk={lk} "
              f"nullity={nullity} det={det} mixed={mixed} pinned={sorted(pinned)}")
        assert (len(heights), count, mixed) == (52, 54, 24)
        assert (lk, nullity, det) == (expected_lk, expected_nullity, expected_det)
        if turns == TURNS:
            print("oriented mixed sums by old row", by_row)
            short = forget(circuits[0])
            long = forget(circuits[1])
            assert len(short) == 24 and len(long) == 32
            print("short initial", signed_word(short, heights, short_id))
            moves, residue = simplify_short(circuits[0], heights, signs)
            assert not residue
            print("short simplification", [(move, sorted(map(short_id, names)))
                                           for move, names in moves])
            verify_switched_long(long, heights, signs)
            print("long visits", signed_word(long, heights, lambda vertex: vertex[0]))
    for turns, expected_nullity, expected_det in ((set(), 1, 0), (TURNS, 0, 112)):
        circuits, heights, signs = model(turns, right=False)
        lk, _, _ = linking(circuits, signs)
        count, nullity, det, _ = dehn(circuits, heights)
        assert (count, lk, nullity, det) == (54, 0, expected_nullity, expected_det)
        print(f"left turns={sorted(turns)} lk={lk} nullity={nullity} det={det}")


if __name__ == "__main__":
    main()
