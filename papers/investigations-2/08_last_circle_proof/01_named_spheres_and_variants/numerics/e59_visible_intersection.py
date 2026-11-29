"""Generate the E59 signed ledgers and verify its literal middle obstruction."""

import argparse
from collections import Counter
from functools import partial
from hashlib import sha256
from itertools import product
from pathlib import Path
from time import monotonic

from e01_k3_trace import (
    IDENTITY, determinant, inverse as matrix_inverse, multiply, representatives, trace, word_value,
)
from e08_common_partner import (
    A, B, Factor, H, K3, R, S, T, conjugate, evaluate, expand, exponents, inverse,
    permutation_inverse, permutation_product, reduce_word, reversed_slides,
)
from e13_first_survivor import (
    INVERSE_NORMALIZATION, NORMALIZATION, cyclically_reduced, gaps, oriented_class, substitute,
)
from e22_integer_whiskers import A as LEFT, T as RIGHT, V, Z
from e30_surviving_word import determinant_one, erase_to_pair, stream_outer, suffix
from e37_surviving_progression import (
    determinant as extension_determinant, matrix_inverse as extension_inverse,
    matrix_multiply as extension_multiply, word_evaluator,
)
from e49_x_whisker import PRIMES, SEARCH_SECONDS


WORD = (
    "yyyyyXYYYxyyyXYYYxxyyyxYYYXyyyxYYYYYXXXyyyXYYxyyyyXYYxyyyyXYYxYYXX"
    "yyyXYYxyyyyXYYxyyyyXYYxYYxxyyxYYYXXyyyxYYYYxyyyXyyXYYYx"
)
WORD_SHA256 = "59b0350f033b50ae57d59be1305d659ad3fe532571830dd9456174875d2bb8d2"
XR = reduce_word(conjugate("x", R))
PERTURBATION = reduce_word(conjugate(XR, H) + inverse(H))
UNPERTURBED = reduce_word(LEFT + conjugate("X", RIGHT))


def whiskered_partner(template):
    return ["X"] + B(template)


def outer_products():
    lift = [
        Factor("r", -1), Factor("h", 1), Factor("r", -1, "y"),
        Factor("h", 1, "y"), Factor("r", -1, "yy"),
    ]
    v = [factor for factor in lift if factor.relator == "h"]
    z = [factor for factor in lift if factor.relator == "r"]
    assert reduce_word(expand(lift)) == "y"
    assert expand(v) == V and expand(z) == Z
    assert reduce_word(expand(A(v) + whiskered_partner(z))) == UNPERTURBED

    r_factors = [Factor("r", 1, "x"), Factor("r", -1, H + "x")]
    h_factors = [Factor("h", 1, XR), Factor("h", -1)]
    assert reduce_word(expand(r_factors)) == reduce_word(expand(h_factors)) == PERTURBATION
    assert PERTURBATION == "yyxYYYXXyyyxYYYYxyyyXyyXYYYx"
    assert reduce_word(UNPERTURBED + PERTURBATION) == WORD
    assert tuple(map(len, (PERTURBATION, UNPERTURBED, WORD, cyclically_reduced(WORD)))) == (28, 93, 121, 121)
    assert exponents(PERTURBATION) == (0, 0) and exponents(WORD) == (-1, 6)
    assert sha256(WORD.encode()).hexdigest() == WORD_SHA256

    (to_base, native_word), (to_s, native_partner) = erase_to_pair(
        A(lift) + whiskered_partner(z), "r", len(A(lift))
    )
    (to_whiskered_t, whiskered_t), (from_base, target_word) = erase_to_pair(
        A(v) + whiskered_partner(lift), "h", len(A(v))
    )
    assert native_word == target_word == UNPERTURBED and native_partner == S
    assert whiskered_t == reduce_word(conjugate("X", T)) == "XyXXyxx"
    assert (len(to_base), len(to_s), len(to_whiskered_t), len(from_base)) == (6, 6, 4, 4)

    native_base = reversed_slides(to_s) + to_base
    target_base = reversed_slides(from_base) + to_whiskered_t
    assert reduce_word(S + expand(native_base)) == UNPERTURBED
    assert reduce_word(UNPERTURBED + expand(target_base)) == whiskered_t
    native = native_base + r_factors
    target = reversed_slides(h_factors) + target_base
    assert reduce_word(S + expand(native)) == WORD
    assert reduce_word(WORD + expand(target)) == whiskered_t
    return native, target, whiskered_t


def replay_paths(native, target, whiskered_t, output):
    destination = (R, WORD)
    stream_outer("P1 to (r,w)", (R, S), native, destination, (), destination, output)
    terminal_moves = [("conjugate", 1, "x"), ("invert", 1)]
    stream_outer("(h,w) to K3", (H, WORD), target, (H, whiskered_t), terminal_moves, K3, output)
    suffix(output)


def check_stabilizer():
    assert tuple(substitute(w, INVERSE_NORMALIZATION) for w in NORMALIZATION) == ("x", "y")
    assert tuple(substitute(w, NORMALIZATION) for w in INVERSE_NORMALIZATION) == ("x", "y")
    normalized = cyclically_reduced(substitute(WORD, NORMALIZATION))
    assert exponents(normalized) == (0, 1)
    oriented_targets = {1: oriented_class(normalized), -1: oriented_class(inverse(normalized))}
    gap_data = tuple(gaps(normalized))
    x_length = len(gap_data)
    y_length = len(normalized) - x_length
    opposite_sign_length = sum(abs(m) for s, m, t in gap_data if s != t)
    oriented_same_sign = Counter(s * m for s, m, t in gap_data if s == t)
    assert (len(normalized), x_length, y_length, opposite_sign_length) == (171, 136, 35, 20)
    assert oriented_same_sign == {0: 101, -1: 14, 1: 1}
    doubled = normalized + normalized
    probes = ("xx", "XX", "xy", "yx")
    probe_counts = tuple(sum(doubled.startswith(probe, k) for k in range(len(normalized)))
                         for probe in probes)
    assert probe_counts == (53, 48, 7, 2)

    length_passes, stabilizers = [], []
    for epsilon, delta, j in product((1, -1), (1, -1), range(-y_length, y_length + 1)):
        power = ("y" if j >= 0 else "Y") * abs(j)
        x = ("x" if epsilon == 1 else "X") + power
        y = "y" if delta == 1 else "Y"
        image = cyclically_reduced(substitute(normalized, (x, y)))
        gap_length = x_length + sum(
            abs(delta * m + j * ((s + t) // 2)) for s, m, t in gap_data
        )
        assert len(image) == gap_length == 156 + 101 * abs(j) + 14 * abs(j - delta) + abs(j + delta)
        if len(image) == len(normalized):
            length_passes.append((epsilon, delta, j))
            if oriented_class(image) == oriented_targets[delta]:
                stabilizers.append((epsilon, delta, j))
    assert length_passes == [(epsilon, delta, 0) for epsilon, delta in product((1, -1), repeat=2)]
    assert stabilizers == [(1, 1, 0)]
    print(f"Normalized cyclic word ({len(normalized)} letters): {normalized}")
    print(f"  Lx={x_length}, Ly={y_length}, |j| <= {y_length}, {4 * (2 * y_length + 1)} lifts")
    print(f"  Length passes {length_passes}; signed stabilizer rows {stabilizers}")


def projective_controls():
    words = UNPERTURBED, PERTURBATION, WORD
    for p, x, y, expected in (
        (17, (0, 16, 1, 11), (0, 4, 4, 5), ((5, 7, 14, 13), (5, 13, 12, 11), (7, 6, 5, 2))),
        (5, (0, 4, 1, 4), (0, 2, 2, 2), ((2, 2, 0, 3), (4, 3, 4, 2), (1, 0, 2, 1))),
        (49, (0, 6, 1, 17), (4, 13, 46, 24), ((40, 9, 44, 37), (17, 12, 24, 2), (43, 31, 13, 1))),
        (19, (0, 18, 1, 12), (0, 4, 14, 11), ((4, 12, 11, 0), (5, 7, 13, 7), (5, 17, 17, 1))),
        (23, (0, 22, 1, 6), (1, 3, 13, 17), ((4, 7, 17, 7), (14, 20, 16, 18), (7, 22, 5, 6))),
    ):
        if p == 49:
            value = word_evaluator(x, y, extension_multiply, extension_inverse)
            det = extension_determinant
            minus_one = 6
        else:
            value = partial(word_value, a=x, b=y, p=p)
            det = partial(determinant, p=p)
            minus_one = p - 1
        images = tuple(map(value, words))
        assert images == expected
        assert all(det(matrix) == 1 for matrix in (x, y, *images))
        assert all(matrix not in (IDENTITY, (minus_one, 0, 0, minus_one)) for matrix in images)
        print(f"F{p} prior assignment: unperturbed, perturbation, literal = {images}")

    x, y = (1, 2, 3, 4, 0), (0, 2, 3, 4, 1)
    identity = tuple(range(5))
    letters = {"x": x, "y": y, "X": permutation_inverse(x), "Y": permutation_inverse(y)}
    images = tuple(evaluate(w, permutation_product, identity, letters) for w in words)
    assert images == ((4, 2, 0, 1, 3), (3, 1, 4, 0, 2), (1, 2, 3, 4, 0))
    assert all(image != identity for image in images)
    print(f"S5 prior assignment: unperturbed, perturbation, literal = {images}")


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
            x2 = mul(x, x)
            x2_inverse = inv(x2)
            for y in determinant_one(p):
                if monotonic() >= deadline:
                    return None
                tested += 1
                a = conj(x_inverse, y)
                a2, y2 = mul(a, a), mul(y, y)
                y3_inverse = inv(mul(y2, y))
                r = mul(a2, y3_inverse)
                h = mul(mul(a2, a), mul(y3_inverse, inv(y)))
                if tr(r) == tr(h):
                    continue
                v = mul(h, conj(y, h))
                r_inverse = inv(r)
                z = mul(r_inverse, mul(conj(y, r_inverse), conj(y2, r_inverse)))
                left = mul(conj(inv(v), x2), x2_inverse)
                right = mul(mul(mul(z, x2_inverse), z), x)
                unperturbed = mul(left, conj(x_inverse, right))
                perturbation = mul(conj(conj(x, r), h), inv(h))
                if mul(unperturbed, perturbation) == IDENTITY:
                    return p, tested, x, y, r, h
        print(f"F{p}: {tested} pairs without an unequal-trace witness")
    return None


def verify_witness(witness):
    p, tested, x, y, r, h = witness
    assert witness == (11, 3_979, (0, 10, 1, 1), (0, 2, 5, 7), (5, 1, 6, 8), (3, 5, 2, 0))
    value = partial(word_value, a=x, b=y, p=p)
    assert value(WORD) == IDENTITY
    assert (value(R), value(H)) == (r, h)
    assert all(determinant(matrix, p) == 1 for matrix in (x, y, r, h))
    signed_traces = tuple((trace(matrix, p), trace(matrix_inverse(matrix, p), p))
                          for matrix in (r, h))
    assert signed_traces == ((2, 2), (3, 3))
    assert value(LEFT) == (3, 8, 6, 9)
    assert value(V) == (1, 5, 1, 6)
    assert value(Z) == (0, 8, 4, 2)
    assert value(RIGHT) == (8, 7, 10, 2)
    assert value(conjugate("X", RIGHT)) == (9, 2, 4, 1)
    assert value(UNPERTURBED) == (4, 3, 2, 10)
    assert value(PERTURBATION) == (10, 8, 9, 4)
    assert multiply(value(UNPERTURBED), value(PERTURBATION), p) == IDENTITY
    c = "xyXY"
    d = conjugate("x", c)
    bracket = value(c + d + inverse(c) + inverse(d))
    assert bracket != IDENTITY
    print(f"F{p} pair {tested}: {x=}, {y=}, {r=}, {h=}, signed traces {signed_traces}")
    print(f"  Derived subgroup bracket {bracket}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--ledger", type=Path, help="stream the signed factors and moves to NDJSON")
    options = parser.parse_args()
    native, target, whiskered_t = outer_products()
    print(f"w ({len(WORD)} letters): {WORD}")
    print(f"  Literal word SHA-256 {WORD_SHA256}")
    if options.ledger:
        with options.ledger.open("xb") as output:
            replay_paths(native, target, whiskered_t, output)
    else:
        replay_paths(native, target, whiskered_t, None)
    check_stabilizer()
    projective_controls()
    witness = find_witness()
    if witness is None:
        raise SystemExit("No unequal-trace witness in the bounded prime-field search")
    verify_witness(witness)


if __name__ == "__main__":
    main()
