#!/usr/bin/env python3
"""Reconstruct the two marked lollipops and compute their Dehn determinants."""

from collections import defaultdict
from hashlib import sha256
import json
from pathlib import Path


SOURCE = (
    Path(__file__).resolve().parents[2]
    / "07_counterexample_tests/01_examples/notes/E08_SIGNED_INPUT.md"
)
SOURCE_DIGEST = "f8102835b2008bc535970e1ac34a868333d2ce338bed21b364bc0ac1c13e5348"
INSERTION = {
    1: [(17, "O"), (18, "O"), (19, "U"), (20, "O")],
    3: [(18, "U"), (19, "O")],
    9: [(20, "U"), (17, "U")],
}
LOCAL_SIGNS = {17: 1, 18: -1, 19: -1, 20: -1}


def source_diagram():
    literal = SOURCE.read_text().split("```json\n", 1)[1].splitlines()[0]
    diagram = json.loads(literal)
    compact = json.dumps(diagram, separators=(",", ":")).encode("ascii")
    assert sha256(compact).hexdigest() == SOURCE_DIGEST
    return diagram


def rotation_system(diagram):
    """Return right faces of departing darts, boundaries and darts per edge."""
    occurrences = defaultdict(list)
    darts = []
    for crossing, row in enumerate(diagram):
        for slot, label in enumerate(row):
            dart = crossing, slot
            darts.append(dart)
            occurrences[label].append(dart)
    twins = {}
    for first, second in occurrences.values():
        twins[first], twins[second] = second, first

    face_of = {}
    boundaries = []
    for start in darts:
        if start in face_of:
            continue
        face = []
        dart = start
        while dart not in face_of:
            face_of[dart] = len(boundaries)
            crossing, slot = dart
            face.append(diagram[crossing][slot])
            crossing, slot = twins[dart]
            dart = crossing, (slot + 1) % 4
        assert dart == start
        boundaries.append(tuple(face))

    return face_of, boundaries, occurrences


def marked_faces(diagram):
    size = 2 * len(diagram)
    face_of, boundaries, occurrences = rotation_system(diagram)
    print("Original face 0 and 5 boundaries:", boundaries[0], boundaries[5])
    sides = {}
    for edge in (1, 3, 9):
        outgoing, = [
            (i, j) for i, j in occurrences[edge]
            if diagram[i][(j + 2) % 4] % size + 1 == edge
        ]
        other, = [dart for dart in occurrences[edge] if dart != outgoing]
        sides[edge] = face_of[outgoing], face_of[other]
    return sides


def with_lollipop(diagram, direction):
    """Assemble signed PD from core traversal and one locally placed lollipop."""
    size = 2 * len(diagram)
    end_visit = {}
    signs = {}
    for crossing, (a, b, c, d) in enumerate(diagram, 1):
        assert a % size + 1 == c
        forward = b % size + 1 == d
        assert forward or d % size + 1 == b
        signs[crossing] = 1 if forward else -1
        end_visit[a] = (crossing, "U")
        end_visit[b if forward else d] = (crossing, "O")
    signs.update({crossing: direction * sign for crossing, sign in LOCAL_SIGNS.items()})

    traversal = []
    for edge in range(1, size + 1):
        insert = INSERTION.get(edge, [])
        traversal.extend(insert[::direction])
        traversal.append(end_visit[edge])

    passages = defaultdict(dict)
    for incoming, (crossing, track) in enumerate(traversal, 1):
        assert track not in passages[crossing]
        outgoing = incoming % len(traversal) + 1
        passages[crossing][track] = incoming, outgoing

    rows = []
    for crossing, pair in sorted(passages.items()):
        under_in, under_out = pair["U"]
        over_in, over_out = pair["O"]
        assert (under_in - over_in) % 2 == 1
        over_first, over_second = (over_in, over_out)[::signs[crossing]]
        rows.append((under_in, over_first, under_out, over_second))
    return rows


def bareiss(matrix):
    """Fraction-free determinant with row pivoting."""
    rows = [row.copy() for row in matrix]
    sign = previous = 1
    for j in range(len(rows) - 1):
        index = next((i for i in range(j, len(rows)) if rows[i][j]), None)
        if index is None:
            return 0
        if index != j:
            rows[j], rows[index] = rows[index], rows[j]
            sign = -sign
        pivot = rows[j][j]
        for i in range(j + 1, len(rows)):
            for k in range(j + 1, len(rows)):
                numerator = pivot * rows[i][k] - rows[i][j] * rows[j][k]
                rows[i][k], remainder = divmod(numerator, previous)
                assert remainder == 0
            rows[i][j] = 0
        previous = pivot
    return sign * rows[-1][-1]


def dehn_determinant(diagram):
    face_of, boundaries, occurrences = rotation_system(diagram)
    assert len(boundaries) == len(diagram) + 2
    base = {face_of[dart] for dart in occurrences[2 * len(diagram)]}
    assert len(base) == 2
    free = sorted(set(range(len(boundaries))) - base)
    matrix = []
    for crossing in range(len(diagram)):
        row = [0] * len(boundaries)
        for slot, coefficient in enumerate((-1, 1, 1, -1)):
            row[face_of[crossing, slot]] += coefficient
        matrix.append([row[face] for face in free])
    return len(boundaries), abs(bareiss(matrix))


def main():
    original = source_diagram()
    assert marked_faces(original) == {1: (0, 3), 3: (4, 5), 9: (0, 5)}
    trefoil = [(1, 4, 2, 5), (3, 6, 4, 1), (5, 2, 6, 3)]
    for name, diagram, expected in (
        ("signed source", original, (18, 1)),
        ("positive long excursion", with_lollipop(original, 1), (22, 121)),
        ("negative long excursion", with_lollipop(original, -1), (22, 123)),
        ("trefoil control", trefoil, (5, 3)),
    ):
        faces, determinant = dehn_determinant(diagram)
        assert (faces, determinant) == expected
        print(f"{name}: {faces} faces, determinant {determinant}")
        if len(diagram) == 20:
            print(json.dumps(diagram, separators=(",", ":")))


if __name__ == "__main__":
    main()
