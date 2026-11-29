"""NSV-E01b: exact rank-two, held-relator SL(2) trace test."""

from itertools import product


IDENTITY = (1, 0, 0, 1)
PRIMES = (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43)
NATIVE = ("XyyxYYY", "YxxyXXX")
TARGET = ("XyyyxYYYY", "XYxxY")
PAIR_CAP = 100_000


def mod(matrix, p):
    return tuple(entry % p for entry in matrix)


def multiply(left, right, p):
    a, b, c, d = left
    e, f, g, h = right
    return mod((a * e + b * g, a * f + b * h, c * e + d * g, c * f + d * h), p)


def determinant(matrix, p):
    a, b, c, d = matrix
    return (a * d - b * c) % p


def inverse(matrix, p):
    a, b, c, d = matrix
    factor = pow(determinant(matrix, p), -1, p)
    return mod((factor * d, -factor * b, -factor * c, factor * a), p)


def trace(matrix, p):
    return (matrix[0] + matrix[3]) % p


def scalar(matrix):
    a, b, c, d = matrix
    return a == d and b == c == 0


def word_value(word, a, b, p):
    letters = {"x": a, "X": inverse(a, p), "y": b, "Y": inverse(b, p)}
    result = IDENTITY
    for letter in word:
        result = multiply(result, letters[letter], p)
    return result


def native_trace(t, k, p):
    return (t + t * (t * t - 1) * (k - 2)) % p


def native_trace_image(k, p):
    return {native_trace(t, k, p) for t in range(p)}


def representatives(p):
    """Represent SL(2) matrices up to conjugation by GL(2)."""
    yield IDENTITY
    if p != 2:
        yield mod((-1, 0, 0, -1), p)
    for t in range(p):
        yield (0, p - 1, 1, t)


def column_image(matrix, vector, p):
    a, b, c, d = matrix
    x, y = vector
    return (a * x + b * y) % p, (c * x + d * y) % p


def from_columns(first, second):
    return first[0], second[0], first[1], second[1]


def first_held_pairs(p):
    """Use B's conjugacy representatives, solving B^3 A = A B^4."""
    for b in representatives(p):
        if b == IDENTITY:
            for a in representatives(p):
                yield a, b
            continue
        b2 = multiply(b, b, p)
        b3 = multiply(b2, b, p)
        b4 = multiply(b3, b, p)
        if trace(b3, p) != trace(b4, p) or scalar(b3) or scalar(b4):
            continue
        for vector in ((1, 0), (0, 1), (1, 1)):
            basis = from_columns(vector, column_image(b4, vector, p))
            if determinant(basis, p) != 0:
                break
        else:
            raise AssertionError("nonscalar B^4 has no cyclic vector")
        basis_inverse = inverse(basis, p)
        for image in product(range(p), repeat=2):
            a = multiply(from_columns(image, column_image(b3, image, p)), basis_inverse, p)
            if determinant(a, p) == 1:
                yield a, b


def traceless_matrices(p):
    """Enumerate all determinant-one matrices of trace zero."""
    for a in range(p):
        rhs = (-1 - a * a) % p
        for b in range(1, p):
            yield a, b, rhs * pow(b, -1, p) % p, -a % p
        if rhs == 0:
            for c in range(p):
                yield a, 0, c, -a % p


def square_roots(a3, p):
    """Enumerate C of determinant one with C^2 = A^3."""
    if scalar(a3):
        if a3 == IDENTITY:
            yield IDENTITY
            if p != 2:
                yield mod((-1, 0, 0, -1), p)
        if a3 == mod((-1, 0, 0, -1), p):
            for c in traceless_matrices(p):
                if not scalar(c):
                    yield c
        return
    # The centralizer of a nonscalar 2x2 matrix is its span with I.
    for s, t in product(range(p), repeat=2):
        c = mod(tuple(s * i + t * j for i, j in zip(IDENTITY, a3)), p)
        if determinant(c, p) == 1 and multiply(c, c, p) == a3:
            yield c


def second_held_pairs(p):
    """Use A's conjugacy representatives and C = BA, so C^2 = A^3."""
    for a in representatives(p):
        a_inverse = inverse(a, p)
        a3 = multiply(multiply(a, a, p), a, p)
        for c in square_roots(a3, p):
            yield a, multiply(c, a_inverse, p)


def evaluate_row(p, held, pairs):
    images = {k: native_trace_image(k, p) for k in range(p)}
    observed = set()
    outside = set()
    count = 0
    for a, b in pairs(p):
        count += 1
        assert count <= PAIR_CAP
        assert determinant(a, p) == determinant(b, p) == 1
        assert word_value(TARGET[held], a, b, p) == IDENTITY
        k = trace(word_value("xyXY", a, b, p), p)
        for word, native_generator in zip(NATIVE, (b, a)):
            direct = trace(word_value(word, a, b, p), p)
            assert direct == native_trace(trace(native_generator, p), k, p)
        partner_trace = trace(word_value(TARGET[1 - held], a, b, p), p)
        signature = (k, partner_trace)
        observed.add(signature)
        if partner_trace not in images[k]:
            outside.add(signature)
    return count, len(observed), len(outside)


def inverse_word(word):
    return word[::-1].swapcase()


def substitute(word, x_image, y_image):
    images = {"x": x_image, "X": inverse_word(x_image),
              "y": y_image, "Y": inverse_word(y_image)}
    return "".join(images[letter] for letter in word)


def same_endpoint_control(a, b, p, held):
    """Shear both words of a known match and recover it in the final basis."""
    r, s = TARGET[1 - held], TARGET[held]
    source_r = substitute("x" + inverse_word(r + s) + "X", "xy", "y")
    source_s = substitute(s, "xy", "y")
    a_sheared = multiply(a, inverse(b, p), p)
    assert word_value(source_s, a_sheared, b, p) == IDENTITY
    assert word_value(source_r, a_sheared, b, p) == word_value(
        "x" + inverse_word(r) + "X", a, b, p
    )
    assert trace(word_value(source_r, a_sheared, b, p), p) == trace(word_value(r, a, b, p), p)
    assert trace(word_value("xyXY", a_sheared, b, p), p) == trace(word_value("xyXY", a, b, p), p)


def main():
    print("p | U held: pairs, signatures, outside | V held: pairs, signatures, outside")
    for p in PRIMES:
        first = evaluate_row(p, 0, first_held_pairs)
        second = evaluate_row(p, 1, second_held_pairs)
        assert first[2] == 0
        print(f"{p:2} | {first} | {second}")

    p = 17
    a, b = (0, 16, 1, 1), (2, 1, 3, 2)
    assert word_value(TARGET[1], a, b, p) == IDENTITY
    commutator = word_value("xyXY", a, b, p)
    partner = word_value(TARGET[0], a, b, p)
    k = trace(commutator, p)
    image = sorted(native_trace_image(k, p))
    assert commutator == (7, 12, 6, 8) and partner == (7, 13, 12, 3)
    assert k == 15 and trace(partner, p) == 10 and 10 not in image
    assert image == [0, 1, 2, 5, 6, 8, 9, 11, 12, 15, 16]
    same_endpoint_control(a, b, p, 1)
    print(f"F17: commutator={commutator}, U={partner}, native image={image}")

    p = 29
    a, b = (0, 28, 1, 0), (16, 0, 0, 20)
    assert word_value(TARGET[0], a, b, p) == IDENTITY
    partner = word_value(TARGET[1], a, b, p)
    assert trace(partner, p) == 0 and partner != IDENTITY
    same_endpoint_control(a, b, p, 0)
    print(f"F29: U=I, V={partner}, tr(V)=0")


if __name__ == "__main__":
    main()
