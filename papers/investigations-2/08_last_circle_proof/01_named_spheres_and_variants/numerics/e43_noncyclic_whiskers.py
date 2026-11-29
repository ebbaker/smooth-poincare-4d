"""Check the three E37 finite targets on general conjugators and perturbations."""

from functools import partial
from itertools import product
from math import lcm

from e01_k3_trace import (
    IDENTITY, inverse as prime_inverse, multiply as prime_multiply, trace as prime_trace,
)
from e08_common_partner import H, R, inverse, reduce_word
from e13_first_survivor import substitute
from e22_integer_whiskers import A, T, Z, conjugation_orbit
from e37_surviving_progression import (
    field_multiply, matrix_inverse, matrix_multiply, trace, word_evaluator,
)


def determinant_one_projective_powers(matrix, multiply, minus_identity):
    powers = [IDENTITY]
    value = matrix
    while value not in (IDENTITY, minus_identity):
        powers.append(value)
        value = multiply(value, matrix)
    return powers


def conjugate(by, matrix, multiply, invert):
    return multiply(multiply(by, matrix), invert(by))


def check_target(p, x, y, multiply, invert, tr, scalar_multiply):
    minus_one = 6 if p == 49 else p - 1
    minus_identity = (minus_one, 0, 0, minus_one)
    value = word_evaluator(x, y, multiply, invert)
    z, left, right = map(value, (Z, A, T))
    r_trace, h_trace = map(tr, (value(R), value(H)))
    trace_squares = tuple(scalar_multiply(s, s) for s in (r_trace, h_trace))
    assert trace_squares[0] != trace_squares[1]
    conjugator_value = word_evaluator(x, z, multiply, invert)

    def actual_word_value(g, d=""):
        conjugator_word = substitute(g, ("x", Z))
        literal = A + conjugator_word + T + inverse(conjugator_word) + d
        literal_value = value(reduce_word(literal))
        c = conjugator_value(g)
        structured = multiply(multiply(left, conjugate(c, right, multiply, invert)), value(d))
        assert literal_value == structured
        return literal_value

    x_powers = determinant_one_projective_powers(x, multiply, minus_identity)
    z_powers = determinant_one_projective_powers(z, multiply, minus_identity)
    orbit = conjugation_orbit(z, right, multiply, invert)
    assert len(orbit) == 3
    correct = invert(left)
    assert tr(right) == tr(correct) != 0
    hits = set()
    preserving = []
    for k, power in enumerate(x_powers):
        moved = [conjugate(power, element, multiply, invert) for element in orbit]
        if set(moved) == set(orbit):
            preserving.append(k)
        hits.update((k, j) for j, element in enumerate(moved) if element == correct)
    assert preserving == [0]
    print(f"F{p}: (x,z) projective orders {(len(x_powers), len(z_powers))}; "
          f"hits {sorted(hits)}; trace squares {trace_squares}")
    return len(x_powers), len(z_powers), hits, actual_word_value, minus_identity


def main():
    results = {}
    for p, x, y in (
        (17, (0, 16, 1, 11), (0, 4, 4, 5)),
        (5, (0, 4, 1, 4), (0, 2, 2, 2)),
        (49, (0, 6, 1, 17), (4, 13, 46, 24)),
    ):
        if p == 49:
            operations = (matrix_multiply, matrix_inverse, trace, field_multiply)
        else:
            operations = tuple(partial(f, p=p) for f in (prime_multiply, prime_inverse, prime_trace))
            operations += (lambda a, b, modulus=p: a * b % modulus,)
        results[p] = check_target(p, x, y, *operations)

    assert [(nx, nz) for nx, nz, _, _, _ in results.values()] == [(4, 3), (3, 3), (5, 3)]
    assert [hits for _, _, hits, _, _ in results.values()] == [
        {(0, 0), (3, 1)}, {(0, 1), (1, 1), (2, 1)}, {(0, 2)},
    ]
    period = lcm(*(result[0] for result in results.values()))
    assert period == 60
    caught = set()
    for k, j in product(range(period), range(3)):
        if any((k % nx, j) in hits for nx, _, hits, _, _ in results.values()):
            caught.add((k, j))
    assert caught == {(k, j) for k, j in product(range(period), range(3))
                      if j == 1 or (j == 0 and k % 4 == 0) or (j == 2 and k % 5 == 0)}
    assert len(caught) == 87
    assert [k for k in range(period) if all((k, j) in caught for j in range(3))] == [0, 20, 40]
    print("x^k y^j catches 87 of 180 classes, full rows k = 0, 20, 40 (mod 60)")

    def values(g, d=""):
        return [word_value(g, d) for _, _, _, word_value, _ in results.values()]

    expected_escapes = {
        "x": [(6, 14, 16, 12), (1, 1, 3, 4), (29, 16, 24, 35)],
        "X": [(5, 7, 14, 13), (2, 2, 0, 3), (40, 9, 44, 37)],
        "y" + "x" * 20: [(6, 14, 16, 12), (2, 2, 0, 3), (25, 3, 27, 3)],
        "y" + "x" * 40: [(6, 14, 16, 12), (3, 0, 4, 2), (25, 3, 27, 3)],
    }
    for g, expected in expected_escapes.items():
        evaluations = values(g)
        assert evaluations == expected
        assert all(matrix not in (IDENTITY, result[-1])
                   for matrix, result in zip(evaluations, results.values()))
    assert IDENTITY in values("")
    assert IDENTITY in values("xy")
    print("x and X escape even projectively; shortest escape length 1")

    commutator = R + H + inverse(R) + inverse(H)
    perturbation = reduce_word(commutator * 36)
    assert perturbation
    central_values = [
        results[17][3]("", perturbation),
        results[5][3]("y", perturbation),
        results[49][3]("yy", perturbation),
    ]
    assert central_values == [IDENTITY, IDENTITY, results[49][-1]]
    print(f"Central perturbation [r,h]^36 takes values {central_values}")


if __name__ == "__main__":
    main()
