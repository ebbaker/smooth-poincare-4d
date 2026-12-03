"""Check the literal R21 forest and its affine quotient over F_3."""

from hashlib import sha256
from itertools import product

from e29_band_word import RELATORS, free_reduce, inverse, multiply, read_earlier_rows
from e42_band_basis import rank_preserving_rose


SECTION = {"x": 1, "X": -1, "y": 3, "Y": -3}
COLUMNS = tuple(j for j in range(1, 24) if j not in (1, 3))
DISPLACEMENTS = {
    4: 2, 5: 1, 6: 2, 7: 2, 9: 1, 10: 1, 12: 1,
    15: 2, 16: 2, 18: 2, 19: 1, 20: 2, 21: 2, 22: 1,
}


def ambient(word, labels):
    return free_reduce("".join(
        labels[letter - 1] if letter > 0 else labels[-letter - 1].upper()
        for letter in word
    ))


def terminal_presentation():
    rows = read_earlier_rows()
    images = [free_reduce(u + RELATORS[i - 1] + u[::-1].swapcase())
              for i, u in rows]
    _, labels, generators = rank_preserving_rose(images)
    assert labels == "xxyyyyyxyxxyyyxxxyyxyxy"
    assert [ambient(word, labels) for word in generators] == images
    whiskers = [tuple(SECTION[a] for a in u) for _, u in rows]
    families = [[j for j, (i, _) in enumerate(rows) if i == family]
                for family in (1, 2)]
    relators = []
    for indices in families:
        for left, right in zip(indices, indices[1:]):
            connector = multiply(whiskers[left], inverse(whiskers[right]))
            relation = multiply(generators[left], connector,
                                inverse(generators[right]), inverse(connector))
            assert ambient(relation, labels) == ""
            relators.append(relation)
    assert len(relators) == 21
    assert len(relators[0]) == 56
    assert relators[0].count(8) == 1 and -8 not in relators[0]
    return labels, generators, whiskers, families, relators


def fox_matrix(relators, slopes, modulus):
    column = {generator: j for j, generator in enumerate(COLUMNS)}
    rows = []
    for word in relators:
        prefix = 1
        row = [0] * len(COLUMNS)
        for letter in word:
            generator = abs(letter)
            slope = slopes[generator - 1]
            if letter < 0:
                prefix = prefix * pow(slope, -1, modulus) % modulus
            if generator in column:
                j = column[generator]
                row[j] = (row[j] + (prefix if letter > 0 else -prefix)) % modulus
            if letter > 0:
                prefix = prefix * slope % modulus
        assert prefix == 1
        rows.append(row)
    return rows


def rank(matrix, modulus):
    matrix = [row.copy() for row in matrix]
    next_row = 0
    for column in range(len(matrix[0])):
        pivot = next((i for i in range(next_row, len(matrix))
                      if matrix[i][column]), None)
        if pivot is None:
            continue
        matrix[pivot], matrix[next_row] = matrix[next_row], matrix[pivot]
        lead = matrix[next_row][column]
        for i in range(next_row + 1, len(matrix)):
            factor = matrix[i][column] * pow(lead, -1, modulus) % modulus
            matrix[i] = [(a - factor * b) % modulus
                         for a, b in zip(matrix[i], matrix[next_row])]
        next_row += 1
    return next_row


def affine(word, slopes, modulus):
    """Evaluate the marked affine witness by direct word composition."""
    prefix_scale = 1
    prefix_shift = 0
    for letter in word:
        scale = slopes[abs(letter) - 1]
        shift = DISPLACEMENTS.get(abs(letter), 0)
        if letter < 0:
            scale = pow(scale, -1, modulus)
            shift = -scale * shift
        prefix_shift = (prefix_shift + prefix_scale * shift) % modulus
        prefix_scale = prefix_scale * scale % modulus
    return prefix_scale, prefix_shift


def main():
    labels, generators, whiskers, families, relators = terminal_presentation()
    digest = sha256(";".join(",".join(map(str, row)) for row in relators).encode())
    print("Family rows:", [[j + 1 for j in family] for family in families])
    print("R21 reduced relators:", len(relators), "letters:", sum(map(len, relators)))
    print("Relator digest:", digest.hexdigest())

    ranks = {}
    for modulus in (2, 3):
        for x, y in product(range(1, modulus), repeat=2):
            slopes = tuple(x if label == "x" else y for label in labels)
            ranks[modulus, x, y] = rank(fox_matrix(relators, slopes, modulus), modulus)
    assert ranks == {
        (2, 1, 1): 21, (3, 1, 1): 21, (3, 1, 2): 20, (3, 2, 1): 20, (3, 2, 2): 21,
    }
    print("Relative Fox ranks:", ranks)

    slopes = tuple(1 if label == "x" else 2 for label in labels)
    vector = [DISPLACEMENTS.get(j, 0) for j in COLUMNS]
    jacobian = fox_matrix(relators, slopes, 3)
    assert not any(sum(a * b for a, b in zip(row, vector)) % 3 for row in jacobian)
    normalized = []
    for indices in families:
        adjusted_maps = set()
        for j in indices:
            adjusted = multiply(inverse(whiskers[j]), generators[j], whiskers[j])
            adjusted_maps.add(affine(adjusted, slopes, 3))
        normalized.append(adjusted_maps)
    assert normalized == [{(2, 2)}, {(1, 2)}]
    assert {affine(word, slopes, 3) for word in relators} == {(1, 0)}
    assert ambient((4, -3), labels) == ""
    assert affine((4, -3), slopes, 3) == (1, 2)
    print("Adjusted family maps (scale, shift):", normalized)
    print("All relators map to the identity. p4 p3^-1 maps to t + 2.")


if __name__ == "__main__":
    main()
