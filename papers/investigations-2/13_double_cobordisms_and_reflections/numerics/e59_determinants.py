"""Exact sign-character determinants for the 192 frozen R23 forests."""

from collections import Counter
from hashlib import sha256
from itertools import product

from e29_band_word import RELATORS, free_reduce, inverse, multiply, read_earlier_rows
from e42_band_basis import rank_preserving_rose


SECTION = {"x": 1, "X": -1, "y": 3, "Y": -3}
PETALS = tuple(petal for petal in range(1, 24) if petal not in (1, 3))
KERNEL_WORD = (4, -3)


def inputs():
    rows = read_earlier_rows()
    images = [free_reduce(whisker + RELATORS[family - 1] + whisker[::-1].swapcase())
              for family, whisker in rows]
    _, labels, generators = rank_preserving_rose(images)
    transitions = []
    for family in (1, 2):
        indices = [index for index, (owner, _) in enumerate(rows) if owner == family]
        for a, b in zip(indices, indices[1:]):
            d = free_reduce(rows[a][1] + rows[b][1][::-1].swapcase())
            transitions.append((generators[a], tuple(SECTION[letter] for letter in d),
                                generators[b]))
    assert len(transitions) == 21
    return labels, transitions


def attachment(transition, prefix=()):
    left, connector, right = transition
    lift = multiply(prefix, connector)
    return multiply(left, lift, inverse(right), inverse(lift))


def ambient_image(word, labels):
    return free_reduce("".join(
        labels[letter - 1] if letter > 0 else labels[-letter - 1].upper()
        for letter in word
    ))


def sign_row(word, scales):
    row = Counter()
    prefix_scale = 1
    for letter in word:
        scale = scales[abs(letter) - 1]
        if letter > 0:
            row[letter] += prefix_scale
            prefix_scale *= scale
        else:
            prefix_scale *= scale
            row[-letter] -= prefix_scale
    assert prefix_scale == 1
    return [row[petal] for petal in PETALS]


def determinant(matrix):
    """Fraction-free elimination with row pivoting."""
    work = [row.copy() for row in matrix]
    size = len(work)
    denominator = 1
    sign = 1
    for column in range(size - 1):
        pivot_row = next((row for row in range(column, size) if work[row][column]), None)
        if pivot_row is None:
            return 0
        if pivot_row != column:
            work[column], work[pivot_row] = work[pivot_row], work[column]
            sign = -sign
        pivot = work[column][column]
        for row in range(column + 1, size):
            for entry in range(column + 1, size):
                numerator = (pivot * work[row][entry]
                             - work[row][column] * work[column][entry])
                work[row][entry], remainder = divmod(numerator, denominator)
                assert remainder == 0
            work[row][column] = 0
        denominator = pivot
    return sign * work[-1][-1]


def column_cofactors(matrix, column):
    result = []
    for position in range(len(matrix)):
        replacement = [row.copy() for row in matrix]
        for index, row in enumerate(replacement):
            row[column] = int(index == position)
        result.append(determinant(replacement))
    return result


def direct_permutation(word, scales, shifts, prime):
    result = []
    for point in range(prime):
        for letter in reversed(word):
            scale = scales[abs(letter) - 1]
            shift = shifts[abs(letter) - 1]
            if letter > 0:
                point = (scale * point + shift) % prime
            else:
                point = scale * (point - shift) % prime
        result.append(point)
    return tuple(result)


def main():
    labels, transitions = inputs()
    assert labels == "xxyyyyyxyxxyyyxxxyyxyxy"
    canonical = [attachment(transition) for transition in transitions]
    digest = sha256(";".join(",".join(map(str, word)) for word in canonical).encode()).hexdigest()
    assert digest == "faee5dcfe42251d30b402ee3ae0cd4047e1aa78e11a8ef35cd48cc7a94776d0f"
    assert not ambient_image(KERNEL_WORD, labels)
    edits = {
        (index, sign): attachment(transitions[index], KERNEL_WORD if sign == 1 else inverse(KERNEL_WORD))
        for index, sign in product(range(2, 21), (1, -1))
    }
    assert all(not ambient_image(word, labels) for word in canonical)
    assert all(not ambient_image(word, labels) for word in edits.values())
    cases = list(product(range(2, 18), (1, -1), range(18, 21), (1, -1)))
    column = PETALS.index(4)
    all_results = {}

    for x, y in product((1, -1), repeat=2):
        scales = tuple(x if label == "x" else y for label in labels)
        ordinary = [sign_row(word, scales) for word in canonical]
        old_determinant = determinant(ordinary)
        cofactors = column_cofactors(ordinary, column)
        changed_rows = {key: sign_row(word, scales) for key, word in edits.items()}
        results = {}
        for first, e, second, f in cases:
            changed = ordinary.copy()
            changed[first] = changed_rows[first, e]
            changed[second] = changed_rows[second, f]
            value = determinant(changed)
            assert value == (old_determinant + e * (y - 1) * cofactors[first]
                             + f * (x - 1) * cofactors[second])
            results[first, e, second, f] = value
        all_results[x, y] = results
        print(f"({x:+},{y:+}) original det {old_determinant}, "
              f"nonunits {sum(abs(value) != 1 for value in results.values())}/192")
        if y == -1:
            print("  first-family cofactors:", cofactors[2:18])
        if x == -1:
            print("  second-family cofactors:", cofactors[18:21])

    first_sign = all_results[1, -1]
    opposite_sign = all_results[-1, 1]
    assert len(first_sign) == 192 and all(abs(value) > 1 for value in first_sign.values())
    assert sum(first_sign[case] % 3 != 0 and opposite_sign[case] % 3 != 0
               for case in cases) == 96
    example = (16, 1, 19, 1)  # Transitions 17 and 20, both positive.
    assert first_sign[example] == -5 and opposite_sign[example] == -1
    scales = tuple(1 if label == "x" else -1 for label in labels)
    shifts = (0, 3, 0, 1, 4, 1, 4, 0, 2, 4, 2, 3, 2, 3, 2, 3, 0, 4, 0, 2, 3, 0, 0)
    example_words = canonical.copy()
    for index in (16, 19):
        example_words[index] = edits[index, 1]
    assert all(direct_permutation(word, scales, shifts, 5) == tuple(range(5))
               for word in example_words)
    assert direct_permutation(KERNEL_WORD, scales, shifts, 5) == (1, 2, 3, 4, 0)
    print("96 cases pass both mod-3 sign checks; the integral (+,-) check obstructs all 192")
    print("Five-point direct witness verified for transitions (17,+) and (20,+)")


if __name__ == "__main__":
    main()
