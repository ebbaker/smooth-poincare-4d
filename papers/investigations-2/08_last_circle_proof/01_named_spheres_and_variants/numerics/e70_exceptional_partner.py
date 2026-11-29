"""Replay the R41 outer paths, signed stabilizer and finite obstruction."""

import argparse
from collections import Counter
from functools import partial
from hashlib import sha256
from itertools import product
from pathlib import Path
from time import monotonic

from e01_k3_trace import IDENTITY, determinant, inverse as matrix_inverse, multiply, representatives, trace, word_value
from e08_common_partner import H, K3, R, S, T, conjugate, expand, exponents, inverse, reduce_word
from e13_first_survivor import INVERSE_NORMALIZATION, NORMALIZATION, cyclically_reduced, gaps, oriented_class, substitute
from e30_surviving_word import determinant_one, stream_outer, suffix
from e49_x_whisker import PRIMES
from e64_cyclic_middle import cycle_count, cycle_word, letter_conjugations, power, reduce_defect, y


U = y(6) + "X"
F = "X" + y(24) + "xy"
Z = conjugate(inverse(F), U)
WORD = reduce_word(U * 3 + inverse(Z) * 2)
WORD_SHA256 = "3be26fc61514d613ac192ebc0090c23bed9370616a80ca6890280d4eeaf08c45"
SEARCH_SECONDS = 120


def outer_conjugator(index):
    b = 24 // index * (index + 1) + 1
    assert b == {2: 37, 3: 33}[index]
    word = reduce_word(U * 3 + conjugate(y(-b), inverse(U) * 2))
    assert word == U * 3 + y(-b) + "x" + y(-6) + "x" + y(b - 6)
    if index == 2:
        letters, gaps_before = "xxXXX", (-6, 37, 6, 6, -37)
        rotating_prefix = U * 3 + y(-b)
        slopes = (-32, -51, -39, -24, -14)
        target, target_prefix, partner = (0, 1, 0, 0, -1), "Y", S
    else:
        assert b % index == 0
        pinch = -b // index * (index + 1)
        letters, gaps_before = "XXx", (6, pinch, b)
        word = y(6) + "X" + y(6) + "X" + y(pinch) + "x" + y(b - 6)
        rotating_prefix = y(6)
        slopes = (-22, -15, -30)
        target, target_prefix, partner = (0, 1, 1), "y", T

    assert reduce_word(conjugate(inverse(rotating_prefix), word)) == cycle_word(letters, gaps_before)
    left = [index if letter == "x" else index + 1 for letter in letters]
    right = [index + 1 if letter == "x" else index for letter in letters]
    n = len(letters)
    gaps_after = tuple(gaps_before[k] + right[k] * slopes[k]
                       - left[(k + 1) % n] * slopes[(k + 1) % n] for k in range(n))
    assert gaps_after == target
    assert reduce_word(conjugate(target_prefix, cycle_word(letters, target))) == partner
    return reduce_word(target_prefix + y(left[0] * slopes[0]) + inverse(rotating_prefix))


def replay_paths(output):
    a_s, a_t = outer_conjugator(2), outer_conjugator(3)
    assert a_s == y(-28) + ("x" + y(-6)) * 3
    assert a_t == y(-93)
    native_product = reduce_word(conjugate(a_s, WORD))
    target_product = reduce_word(conjugate(inverse(a_t), T))
    native = reduce_defect(inverse(S) + native_product, 2, "r")
    target = reduce_defect(inverse(WORD) + target_product, 3, "h")
    assert reduce_word(S + expand(native)) == native_product
    assert reduce_word(WORD + expand(target)) == target_product
    stream_outer("P1 to (r,W')", (R, S), native, (R, native_product),
                 letter_conjugations(inverse(a_s)), (R, WORD), output)
    stream_outer("(h,W') to K3", (H, WORD), target, (H, target_product),
                 letter_conjugations(a_t) + [("invert", 1)], K3, output)
    suffix(output)


def check_stabilizer():
    assert tuple(substitute(w, INVERSE_NORMALIZATION) for w in NORMALIZATION) == ("x", "y")
    assert tuple(substitute(w, NORMALIZATION) for w in INVERSE_NORMALIZATION) == ("x", "y")
    normalized = cyclically_reduced(substitute(WORD, NORMALIZATION))
    assert exponents(normalized) == (0, 1)
    targets = {1: normalized, -1: inverse(normalized)}
    data = tuple(gaps(normalized))
    x_length = len(data)
    y_length = len(normalized) - x_length
    assert (len(normalized), x_length, y_length) == (83, 74, 9)
    assert Counter(s * m for s, m, t in data if s == t) == {0: 68, -1: 2}
    assert sum(abs(m) for s, m, t in data if s != t) == 7

    length_passes, stabilizers = [], []
    for epsilon, delta, j in product((1, -1), (1, -1), range(-y_length, y_length + 1)):
        image = cyclically_reduced(substitute(normalized, (power("x", epsilon) + y(j),
                                                          power("y", delta))))
        gap_length = x_length + sum(abs(delta * m + j * ((s + t) // 2)) for s, m, t in data)
        assert len(image) == gap_length == 81 + 68 * abs(j) + 2 * abs(j - delta)
        if len(image) == len(normalized):
            length_passes.append((epsilon, delta, j))
            if oriented_class(image) == oriented_class(targets[delta]):
                stabilizers.append((epsilon, delta, j))
    for epsilon, delta, probe, expected in (
        (-1, 1, "XY", (2, 1)), (1, -1, "XY", (2, 1)), (-1, -1, "XYY", (1, 0)),
    ):
        image = substitute(normalized, (power("x", epsilon), power("y", delta)))
        assert (cycle_count(image, probe), cycle_count(targets[delta], probe)) == expected
    assert length_passes == [(epsilon, delta, 0) for epsilon, delta in product((1, -1), repeat=2)]
    assert stabilizers == [(1, 1, 0)]
    print(f"Normalized cyclic word ({len(normalized)} letters): {normalized}")
    print(f"  Lx={x_length}, Ly={y_length}, |j| <= {y_length}, {4 * (2 * y_length + 1)} lifts")
    print(f"  Length passes {length_passes}; signed stabilizer rows {stabilizers}")



def find_witness():
    deadline = monotonic() + SEARCH_SECONDS
    for p in PRIMES:
        mul = partial(multiply, p=p)
        tr = partial(trace, p=p)

        def inv(value):
            a, b, c, d = value
            return d, -b % p, -c % p, a

        def conj(by, value):
            return mul(mul(by, value), inv(by))

        tested = 0
        for x in representatives(p):
            x_inverse = inv(x)
            for y_matrix in determinant_one(p):
                if monotonic() >= deadline:
                    return None
                tested += 1
                a = conj(x_inverse, y_matrix)
                a2, y2 = mul(a, a), mul(y_matrix, y_matrix)
                y3 = mul(y2, y_matrix)
                r = mul(a2, inv(y3))
                h = mul(mul(a2, a), mul(inv(y3), inv(y_matrix)))
                if tr(r) == tr(h):
                    continue
                y6 = mul(y3, y3)
                y12 = mul(y6, y6)
                y24 = mul(y12, y12)
                u = mul(y6, x_inverse)
                u2 = mul(u, u)
                f = mul(conj(x_inverse, y24), y_matrix)
                if conj(inv(f), u2) == mul(u2, u):
                    return p, tested, x, y_matrix, r, h
        print(f"F{p}: {tested} pairs without an unequal-trace witness")
    return None


def verify_witness(witness):
    p, tested, x, y_matrix, r, h = witness
    assert witness == (19, 28_127, (0, 18, 1, 2), (2, 3, 10, 6), (7, 16, 16, 15), (1, 9, 0, 1))
    value = partial(word_value, a=x, b=y_matrix, p=p)
    assert value(WORD) == IDENTITY
    assert (value(R), value(H)) == (r, h)
    assert all(determinant(matrix, p) == 1 for matrix in (x, y_matrix, r, h))
    signed_traces = tuple((trace(matrix, p), trace(matrix_inverse(matrix, p), p))
                          for matrix in (r, h))
    assert signed_traces == ((3, 3), (2, 2))
    assert value(U) == (1, 13, 0, 1)
    assert value(F) == (8, 3, 0, 12)
    assert value(Z) == (1, 10, 0, 1)
    assert value(U * 3) == value(Z * 2) == (1, 1, 0, 1)
    c = "xyXY"
    d = conjugate("x", c)
    bracket = value(c + d + inverse(c) + inverse(d))
    assert bracket != IDENTITY
    print(f"F{p} pair {tested}: {x=}, y={y_matrix}, {r=}, {h=}, signed traces {signed_traces}")
    print(f"  Derived subgroup bracket {bracket}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--ledger", type=Path, help="stream the signed factors and moves to NDJSON")
    options = parser.parse_args()
    assert (len(WORD), len(cyclically_reduced(WORD)), exponents(WORD)) == (89, 89, (-1, 6))
    assert sha256(WORD.encode()).hexdigest() == WORD_SHA256
    print(f"W' ({len(WORD)} letters): {WORD}")
    print(f"  Literal word SHA-256 {WORD_SHA256}")
    if options.ledger:
        with options.ledger.open("xb") as output:
            replay_paths(output)
    else:
        replay_paths(None)
    check_stabilizer()
    witness = find_witness()
    if witness is None:
        raise SystemExit("No unequal-trace witness in the bounded prime-field search")
    verify_witness(witness)


if __name__ == "__main__":
    main()
