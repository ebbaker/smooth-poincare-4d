"""Check the three finite-image certificates for the entire integer-whisker family."""

import argparse
from functools import partial
from itertools import product
from time import monotonic

from e01_k3_trace import (
    IDENTITY, determinant as prime_determinant, inverse as prime_inverse,
    multiply as prime_multiply, trace as prime_trace,
)
from e08_common_partner import H, R, conjugate, evaluate, inverse, reduce_word
from e22_integer_whiskers import A, T, Z, conjugation_orbit, middle_word


# Encode a+b*u as a+7*b, where u^2=-1 and a,b lie in {0,...,6}.
def add(a, b):
    return (a % 7 + b % 7) % 7 + 7 * ((a // 7 + b // 7) % 7)


def negate(a):
    return (-a % 7) + 7 * (-(a // 7) % 7)


def subtract(a, b):
    return add(a, negate(b))


def field_multiply(a, b):
    a1, a0 = divmod(a, 7)
    b1, b0 = divmod(b, 7)
    return (a0 * b0 - a1 * b1) % 7 + 7 * ((a0 * b1 + a1 * b0) % 7)


def matrix_multiply(left, right):
    a, b, c, d = left
    e, f, g, h = right
    mul = field_multiply
    return (
        add(mul(a, e), mul(b, g)), add(mul(a, f), mul(b, h)),
        add(mul(c, e), mul(d, g)), add(mul(c, f), mul(d, h)),
    )


def determinant(matrix):
    a, b, c, d = matrix
    return subtract(field_multiply(a, d), field_multiply(b, c))


def matrix_inverse(matrix):
    a, b, c, d = matrix
    return d, negate(b), negate(c), a


def trace(matrix):
    return add(matrix[0], matrix[3])


def word_evaluator(x, y, multiply, invert):
    images = {"x": x, "X": invert(x), "y": y, "Y": invert(y)}
    return partial(evaluate, multiply=multiply, identity=IDENTITY, images=images)


def check_class(x, y, operations, residue, expected_traces):
    multiply, invert, tr, det = operations
    value = word_evaluator(x, y, multiply, invert)
    r, h, z, left, right = map(value, (R, H, Z, A, T))
    assert all(det(matrix) == 1 for matrix in (x, y, r, h, z, left, right))
    assert (tr(r), tr(h)) == (tr(invert(r)), tr(invert(h))) == expected_traces
    assert tr(r) != tr(h)
    orbit = conjugation_orbit(z, right, multiply, invert)
    assert len(orbit) == 3 and orbit.index(invert(left)) == residue
    for j in (residue, residue - 3, residue + 3):
        assert value(reduce_word(middle_word(j))) == IDENTITY
    for j in ((residue + 1) % 3, (residue + 2) % 3):
        assert value(reduce_word(middle_word(j))) != IDENTITY
    return value, (r, h, z, left, right), orbit


def verify():
    for p, x, y, residue, traces in (
        (17, (0, 16, 1, 11), (0, 4, 4, 5), 0, (11, 7)),
        (5, (0, 4, 1, 4), (0, 2, 2, 2), 1, (3, 4)),
    ):
        operations = tuple(partial(f, p=p) for f in
                           (prime_multiply, prime_inverse, prime_trace, prime_determinant))
        check_class(x, y, operations, residue, traces)
        print(f"F{p}: j = {residue} (mod 3), traces {traces}")

    assert (-1) % 7 not in {a * a % 7 for a in range(7)}
    x, y = (0, 6, 1, 17), (4, 13, 46, 24)
    operations = (matrix_multiply, matrix_inverse, trace, determinant)
    value, matrices, orbit = check_class(x, y, operations, 2, (44, 41))
    assert matrices == (
        (5, 33, 23, 46), (29, 0, 3, 12), (13, 1, 26, 44), (9, 35, 32, 16), (40, 37, 45, 41),
    )
    z = matrices[2]
    assert matrix_multiply(matrix_multiply(z, z), z) == (6, 0, 0, 6)
    for j in (17, -37):
        assert value(reduce_word(middle_word(j))) == IDENTITY
    c = "xyXY"
    d = conjugate("x", c)
    bracket = value(c + d + inverse(c) + inverse(d))
    assert bracket != IDENTITY
    print(f"F49: j = 2 (mod 3), traces 44, 41; orbit {orbit}")
    print(f"  derived subgroup bracket {bracket}; w_17 and w_-37 both evaluate to I")
    print("All three residues modulo 3 are covered.")


def structured_search():
    """Reproduce the successful restricted companion search in F49."""
    field = range(49)
    mul = field_multiply
    roots = {(k, add(mul(c, c), mul(k, c))): c for k, c in product(field, repeat=2)}
    deadline = monotonic() + 300
    searched = 0
    for alpha, beta, gamma in product(field, repeat=3):
        if monotonic() >= deadline:
            raise RuntimeError("five-minute structured search limit")
        square_sum = add(add(mul(alpha, alpha), mul(beta, beta)), mul(gamma, gamma))
        if subtract(square_sum, mul(mul(alpha, beta), gamma)) == 4:
            continue
        x = (0, 6, 1, alpha)
        for a in field:
            d = subtract(beta, a)
            k = subtract(gamma, mul(alpha, d))
            c = roots.get((k, subtract(mul(a, d), 1)))
            if c is not None:
                y = (a, add(k, c), c, d)
                break
        else:
            continue
        searched += 1
        assert determinant(y) == 1 and trace(matrix_multiply(x, y)) == gamma
        value = word_evaluator(x, y, matrix_multiply, matrix_inverse)
        if trace(value(R)) == trace(value(H)):
            continue
        left, z, right = map(value, (A, Z, T))
        if trace(left) != trace(right):
            continue
        orbit = conjugation_orbit(z, right, matrix_multiply, matrix_inverse)
        if len(orbit) and 18 % len(orbit) == 0 and orbit[-1] == matrix_inverse(left):
            assert (x, y) == ((0, 6, 1, 17), (4, 13, 46, 24))
            print(f"Successful F49 search regenerated at representative {searched}.")
            return
    raise RuntimeError("structured companion search found no full progression witness")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--search", action="store_true", help="regenerate the successful F49 search")
    options = parser.parse_args()
    if options.search:
        structured_search()
    verify()
