"""Test the 38 frozen one-lift changes in the original E42 rose."""

from hashlib import sha256
from itertools import product
from typing import NamedTuple

from e29_band_word import RELATORS, free_reduce, inverse, multiply, read_earlier_rows
from e42_band_basis import rank_preserving_rose


SECTION = {"x": 1, "X": -1, "y": 3, "Y": -3}
COLUMNS = tuple(j for j in range(1, 24) if j not in (1, 3))
COLUMN = {generator: j for j, generator in enumerate(COLUMNS)}
KERNEL_WORD = (4, -3)
E54_SHIFTS = {
    4: 2, 5: 1, 6: 2, 7: 2, 9: 1, 10: 1, 12: 1,
    15: 2, 16: 2, 18: 2, 19: 1, 20: 2, 21: 2, 22: 1,
}


class Edge(NamedTuple):
    family: int
    left: int
    right: int
    connector: tuple


def ambient(word, labels):
    return free_reduce("".join(
        labels[letter - 1] if letter > 0 else labels[-letter - 1].upper()
        for letter in word
    ))


def forest():
    rows = read_earlier_rows()
    images = [free_reduce(u + RELATORS[i - 1] + u[::-1].swapcase()) for i, u in rows]
    _, labels, generators = rank_preserving_rose(images)
    assert labels == "xxyyyyyxyxxyyyxxxyyxyxy"
    assert [ambient(word, labels) for word in generators] == images
    edges = []
    for family in (1, 2):
        indices = [j for j, (i, _) in enumerate(rows) if i == family]
        for left, right in zip(indices, indices[1:]):
            difference = free_reduce(rows[left][1] + rows[right][1][::-1].swapcase())
            edges.append(Edge(family, left + 1, right + 1,
                              tuple(SECTION[letter] for letter in difference)))
    assert [(e.left, e.right) for e in edges[:2]] == [(1, 3), (3, 4)]
    assert len(edges) == 21 and ambient(KERNEL_WORD, labels) == ""
    return labels, generators, edges


def relation(edge, generators, change=()):
    connector = multiply(change, edge.connector)
    return multiply(generators[edge.left - 1], connector,
                    inverse(generators[edge.right - 1]), inverse(connector))


def affine_row(word, scales, prime):
    """Return the affine scale and the linear row for its translation."""
    prefix_scale = 1
    row = [0] * len(COLUMNS)
    for letter in word:
        petal = abs(letter)
        scale = scales[petal - 1]
        if letter < 0:
            prefix_scale = prefix_scale * pow(scale, -1, prime) % prime
        if petal in COLUMN:
            column = COLUMN[petal]
            sign = 1 if letter > 0 else -1
            row[column] = (row[column] + sign * prefix_scale) % prime
        if letter > 0:
            prefix_scale = prefix_scale * scale % prime
    return prefix_scale, row


def matrix(relators, scales, prime):
    rows = []
    for word in relators:
        scale, row = affine_row(word, scales, prime)
        assert scale == 1
        rows.append(row)
    return rows


def echelon(matrix, prime):
    rows = [row.copy() for row in matrix]
    pivots = []
    for column in range(len(rows[0])):
        next_row = len(pivots)
        pivot = next((j for j in range(next_row, len(rows)) if rows[j][column]), None)
        if pivot is None:
            continue
        rows[next_row], rows[pivot] = rows[pivot], rows[next_row]
        inverse_lead = pow(rows[next_row][column], -1, prime)
        lead_row = [entry * inverse_lead % prime for entry in rows[next_row]]
        rows[next_row] = lead_row
        for j in range(next_row + 1, len(rows)):
            factor = rows[j][column]
            if factor:
                rows[j] = [(a - factor * b) % prime for a, b in zip(rows[j], lead_row)]
        pivots.append(column)
    return rows, pivots


def null_vector(matrix, prime):
    rows, pivots = echelon(matrix, prime)
    free_column = next(j for j in range(len(COLUMNS)) if j not in pivots)
    vector = [0] * len(COLUMNS)
    vector[free_column] = 1
    for row, pivot in reversed(list(zip(rows, pivots))):
        vector[pivot] = -sum(a * b for a, b in zip(row, vector)) % prime
    assert all(sum(a * b for a, b in zip(row, vector)) % prime == 0 for row in matrix)
    return {petal: value for petal, value in zip(COLUMNS, vector) if value}


def rank(matrix, prime):
    return len(echelon(matrix, prime)[1])


def scales_for(labels, x, y):
    return tuple(x if label == "x" else y for label in labels)


def permutation(word, scales, shifts, prime):
    """Evaluate a word directly as a permutation, rightmost letter first."""
    images = []
    for domain_point in range(prime):
        point = domain_point
        for letter in reversed(word):
            petal = abs(letter)
            scale, shift = scales[petal - 1], shifts.get(petal, 0)
            if letter > 0:
                point = (scale * point + shift) % prime
            else:
                point = (pow(scale, -1, prime) * (point - shift)) % prime
        images.append(point)
    return tuple(images)


def select_change(labels, generators, edges, old_relators):
    scales = scales_for(labels, 1, 2)
    old_matrix = matrix(old_relators, scales, 3)
    old_rank = rank(old_matrix, 3)
    assert old_rank == 20
    assert all(permutation(word, scales, E54_SHIFTS, 3) == (0, 1, 2)
               for word in old_relators)
    assert permutation(KERNEL_WORD, scales, E54_SHIFTS, 3) == (2, 0, 1)
    print("Old (1,-1) rank 20; direct old kernel permutation (2,0,1).")
    saved = None
    for index in range(2, len(edges)):
        edge = edges[index]
        ranks = []
        for sign in (-1, 1):
            change = KERNEL_WORD if sign > 0 else inverse(KERNEL_WORD)
            changed = relation(edge, generators, change)
            assert ambient(changed, labels) == ""
            changed_row = matrix([changed], scales, 3)[0]
            meridian_scale, _ = affine_row(generators[edge.left - 1], scales, 3)
            expected = old_matrix[index].copy()
            expected[COLUMN[4]] = (expected[COLUMN[4]] + sign * (meridian_scale - 1)) % 3
            assert changed_row == expected
            after = old_matrix[:index] + [changed_row] + old_matrix[index + 1:]
            new_rank = rank(after, 3)
            ranks.append(new_rank)
            if new_rank == len(COLUMNS):
                saved = index, sign, changed
        print(f"{index + 1:2d} ({edge.left:2d},{edge.right:2d}): ranks (-,+) {tuple(ranks)}")
    return saved


def check_other_characters(labels, old, new):
    for prime in (2, 3, 5, 7):
        defects = []
        for x, y in product(range(1, prime), repeat=2):
            scales = scales_for(labels, x, y)
            old_rank = rank(matrix(old, scales, prime), prime)
            new_rank = rank(matrix(new, scales, prime), prime)
            if min(old_rank, new_rank) < len(COLUMNS):
                defects.append((x, y, old_rank, new_rank))
        print(f"F_{prime} deficient in either forest (x,y,old,new): {defects}")

    scales = scales_for(labels, 2, 1)
    assert matrix(old, scales, 3) == matrix(new, scales, 3)
    shifts = null_vector(matrix(new, scales, 3), 3)
    assert all(permutation(word, scales, shifts, 3) == (0, 1, 2) for word in new)
    petal = min(shifts)
    same_label = SECTION[labels[petal - 1]]
    separating_word = (petal, -same_label)
    assert ambient(separating_word, labels) == ""
    action = permutation(separating_word, scales, shifts, 3)
    assert action != (0, 1, 2)
    print("Reverse-character shifts:", shifts)
    print("Ambient-kernel word and direct permutation:", separating_word, action)


def main():
    labels, generators, edges = forest()
    old = [relation(edge, generators) for edge in edges]
    assert all(ambient(word, labels) == "" for word in old)
    digest = sha256(";".join(",".join(map(str, row)) for row in old).encode()).hexdigest()
    assert digest == "faee5dcfe42251d30b402ee3ae0cd4047e1aa78e11a8ef35cd48cc7a94776d0f"
    print("Old ordered marked forest digest:", digest)
    selected = select_change(labels, generators, edges, old)
    if selected is not None:
        index, sign, changed = selected
        print(f"Selected transition {index + 1}, rows {(edges[index].left, edges[index].right)}, e={sign}")
        new = old[:index] + [changed] + old[index + 1:]
        assert [j for j, (a, b) in enumerate(zip(old, new)) if a != b] == [index]
        check_other_characters(labels, old, new)


if __name__ == "__main__":
    main()
