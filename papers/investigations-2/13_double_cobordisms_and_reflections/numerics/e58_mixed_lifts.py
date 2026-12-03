"""Certify finite affine kernel witnesses for all 192 marked R23 edits."""

import argparse
from collections import Counter
from hashlib import sha256
from itertools import product
from typing import NamedTuple

from e29_band_word import RELATORS, free_reduce, inverse, multiply, read_earlier_rows
from e42_band_basis import rank_preserving_rose


SECTION = {"x": 1, "X": -1, "y": 3, "Y": -3}
PETALS = tuple(j for j in range(1, 24) if j not in (1, 3))
COLUMN = {j: index for index, j in enumerate(PETALS)}
CHANGED_COLUMN = COLUMN[4]
KERNEL_WORD = (4, -3)


class Edit(NamedTuple):
    first: int
    second: int
    first_sign: int
    second_sign: int


class Transition(NamedTuple):
    left: tuple
    right: tuple
    connector: tuple


def forest():
    rows = read_earlier_rows()
    words = [free_reduce(u + RELATORS[i - 1] + u[::-1].swapcase()) for i, u in rows]
    _, labels, generators = rank_preserving_rose(words)
    assert labels == "xxyyyyyxyxxyyyxxxyyxyxy"
    transitions = []
    for family in (1, 2):
        path = [j for j, (i, _) in enumerate(rows) if i == family]
        for a, b in zip(path, path[1:]):
            difference = free_reduce(rows[a][1] + rows[b][1][::-1].swapcase())
            connector = tuple(SECTION[letter] for letter in difference)
            transitions.append(Transition(generators[a], generators[b], connector))
    assert len(transitions) == 21
    return labels, transitions


def relators(transitions, edit=None):
    changed = {} if edit is None else {
        edit.first: edit.first_sign, edit.second: edit.second_sign,
    }
    words = []
    for index, (left, right, connector) in enumerate(transitions, start=1):
        if index in changed:
            prefix = KERNEL_WORD if changed[index] == 1 else inverse(KERNEL_WORD)
            connector = multiply(prefix, connector)
        words.append(multiply(left, connector, inverse(right), inverse(connector)))
    return words


def underlying_word(word, labels):
    return free_reduce("".join(
        labels[j - 1] if j > 0 else labels[-j - 1].upper() for j in word
    ))


def equation(word, scales, prime):
    """Linear translation coefficients with section translations normalized to zero."""
    coefficients = [0] * len(PETALS)
    prefix_scale = 1
    for letter in word:
        petal = abs(letter)
        scale = scales[petal - 1]
        if letter < 0:
            scale = pow(scale, -1, prime)
        if petal in COLUMN:
            index = COLUMN[petal]
            local = 1 if letter > 0 else -scale
            coefficients[index] = (coefficients[index] + prefix_scale * local) % prime
        prefix_scale = prefix_scale * scale % prime
    assert prefix_scale == 1
    return coefficients


def kernel(matrix, prime):
    matrix = [list(row) for row in matrix]
    pivots = []
    width = len(matrix[0])
    for column in range(width):
        target = len(pivots)
        pivot = next((j for j in range(target, len(matrix)) if matrix[j][column]), None)
        if pivot is None:
            continue
        matrix[target], matrix[pivot] = matrix[pivot], matrix[target]
        normalizer = pow(matrix[target][column], -1, prime)
        lead = [entry * normalizer % prime for entry in matrix[target]]
        matrix[target] = lead
        for j, row in enumerate(matrix):
            if j != target and row[column]:
                matrix[j] = [(a - row[column] * b) % prime for a, b in zip(row, lead)]
        pivots.append(column)

    vectors = []
    for free in range(width):
        if free not in pivots:
            vector = [0] * width
            vector[free] = 1
            for j, pivot in enumerate(pivots):
                vector[pivot] = -matrix[j][free] % prime
            vectors.append(vector)
    return vectors


def permutation(word, scales, shifts, prime):
    values = list(range(prime))
    for letter in reversed(word):
        petal = abs(letter)
        scale = scales[petal - 1]
        shift = shifts.get(petal, 0)
        if letter > 0:
            values = [(scale * value + shift) % prime for value in values]
        else:
            reciprocal = pow(scale, -1, prime)
            values = [reciprocal * (value - shift) % prime for value in values]
    return tuple(values)


def certify(transitions, labels, edit, character, scales, matrix, increments):
    prime, _, _ = character
    edited = relators(transitions, edit)
    direct = [equation(word, scales, prime) for word in edited]
    expected = [row.copy() for row in matrix]
    for row, sign in ((edit.first, edit.first_sign), (edit.second, edit.second_sign)):
        expected[row - 1][CHANGED_COLUMN] = (
            expected[row - 1][CHANGED_COLUMN] + sign * increments[row - 1]) % prime
    assert direct == expected
    vectors = kernel(direct, prime)
    assert vectors
    shifts = {j: value for j, value in zip(PETALS, vectors[0]) if value}
    witness_petal = 4 if 4 in shifts else min(shifts)
    witness = (witness_petal, -SECTION[labels[witness_petal - 1]])
    assert underlying_word(witness, labels) == ""
    identity = tuple(range(prime))
    assert all(underlying_word(word, labels) == "" for word in edited)
    assert all(permutation(word, scales, shifts, prime) == identity for word in edited)
    action = permutation(witness, scales, shifts, prime)
    assert action != identity
    return shifts, witness, action


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--certificates", action="store_true",
                        help="print all 192 verified finite assignments and words")
    args = parser.parse_args()
    labels, transitions = forest()
    old = relators(transitions)
    digest = sha256(";".join(",".join(map(str, word)) for word in old).encode()).hexdigest()
    assert digest == "faee5dcfe42251d30b402ee3ae0cd4047e1aa78e11a8ef35cd48cc7a94776d0f"
    edits = {Edit(*choice) for choice in product(range(3, 19), range(19, 22), (-1, 1), (-1, 1))}
    assert len(edits) == 192
    all_edits = edits.copy()
    witnesses = {}

    opposed = {(3, 1, 2): 48, (3, 2, 1): 64}
    characters = list(opposed) + [(3, 2, 2)]
    characters += [(p, x, y) for p in (5, 7) for x, y in product(range(1, p), repeat=2)]
    for character in characters:
        prime, x, y = character
        scales = tuple(x if label == "x" else y for label in labels)
        matrix = [equation(word, scales, prime) for word in old]
        others = [row[:CHANGED_COLUMN] + row[CHANGED_COLUMN + 1:] for row in matrix]
        annihilators = kernel(list(zip(*others)), prime)
        assert annihilators
        candidates = all_edits if character in opposed else edits
        increments = [pow(y, -1, prime) - 1] * 18 + [pow(x, -1, prime) - 1] * 3
        if len(annihilators) == 1:
            annihilator = annihilators[0]
            base = sum(c * row[CHANGED_COLUMN] for c, row in zip(annihilator, matrix))
            effect = [c * increment for c, increment in zip(annihilator, increments)]
            failing = {
                edit for edit in candidates
                if (base + edit.first_sign * effect[edit.first - 1]
                    + edit.second_sign * effect[edit.second - 1]) % prime == 0
            }
        else:
            # Adding one column cannot reach full rank when the other 20 have rank < 20.
            failing = candidates.copy()
        if character in opposed:
            assert len(annihilators) == 1 and len(failing) == opposed[character]
            print("Opposite sign (p, x, y), rank 20 / 21 over all cases:",
                  character, len(failing), len(all_edits - failing))
        failing &= edits
        for edit in sorted(failing):
            evidence = certify(transitions, labels, edit, character, scales, matrix, increments)
            witnesses[edit] = (character, *evidence)
        edits -= failing
        if character == (3, 2, 1):
            first = (4, 6, 7, 8, 9, 10, 12, 13, 14, 15, 16, 17)
            assert edits == {Edit(*choice) for choice in product(first, (19, 20), (-1, 1), (-1, 1))}
            print("Both opposite F_3 signs pass:", len(edits))
            print("First-family transitions:", first, "second family: (19, 20); all signs")
    assert not edits and len(witnesses) == 192
    counts = Counter(character for character, *_ in witnesses.values())
    assert counts[(3, 1, 2)] == counts[(3, 2, 1)] == 48
    assert counts[(3, 2, 2)] == 30
    assert sum(n for (prime, _, _), n in counts.items() if prime == 5) == 61
    assert sum(n for (prime, _, _), n in counts.items() if prime == 7) == 5
    print("First deficient character counts (p, x, y):", sorted(counts.items()))
    hard = Edit(10, 20, -1, 1)
    print("Explicit late witness:", tuple(hard), witnesses[hard])
    if args.certificates:
        for edit, evidence in sorted(witnesses.items()):
            print(tuple(edit), evidence)


if __name__ == "__main__":
    main()
