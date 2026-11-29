"""Generate and replay the E49 based paths and verify the middle obstruction."""

import argparse
from collections import Counter
from functools import partial
from hashlib import sha256
from itertools import product
from pathlib import Path
from time import monotonic

from e01_k3_trace import (
    IDENTITY, determinant, inverse as matrix_inverse, multiply, representatives, trace,
    word_value,
)
from e08_common_partner import (
    A, B, Factor, H, K3, R, S, T, conjugate, expand, exponents, inverse,
    reduce_word, reversed_slides,
)
from e13_first_survivor import (
    INVERSE_NORMALIZATION, NORMALIZATION, cyclically_reduced, gaps, oriented_class,
    substitute,
)
from e22_integer_whiskers import A as LEFT, T as RIGHT, V, Z
from e30_surviving_word import determinant_one, erase_to_pair, stream_outer, suffix


WORD = (
    "yyyyyXYYYxyyyXYYYxxyyyxYYYXyyyxYYYYYX"
    "yyyXYYxyyyyXYYxyyyyXYYxYYXXyyyXYYxyyyyXYYxyyyyXYYxYY"
)
WORD_SHA256 = "0a22ba9eba6f5b47e74af088d9afb80ca5ebddd5dca4cad844bceac27f71de37"
PRIMES = (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47,
          53, 59, 61, 67, 71, 73, 79, 83, 89, 97, 101)
SEARCH_SECONDS = 180


def whiskered_partner(template):
    return ["x"] + B(template) + ["XX"]


def outer_products():
    lift = [
        Factor("r", -1), Factor("h", 1), Factor("r", -1, "y"),
        Factor("h", 1, "y"), Factor("r", -1, "yy"),
    ]
    v = [factor for factor in lift if factor.relator == "h"]
    z = [factor for factor in lift if factor.relator == "r"]
    assert reduce_word(expand(lift)) == "y"
    assert expand(v) == V and expand(z) == Z
    assert reduce_word(expand(A(v) + whiskered_partner(z))) == WORD
    assert reduce_word(LEFT + conjugate("x", RIGHT)) == WORD
    assert (len(WORD), len(cyclically_reduced(WORD)), exponents(WORD)) == (89, 85, (-1, 6))
    assert sha256(WORD.encode()).hexdigest() == WORD_SHA256

    (to_word, native_word), (to_s, native_partner) = erase_to_pair(
        A(lift) + whiskered_partner(z), "r", len(A(lift))
    )
    (to_whiskered_t, whiskered_t), (from_word, target_word) = erase_to_pair(
        A(v) + whiskered_partner(lift), "h", len(A(v))
    )
    assert native_word == target_word == WORD and native_partner == S
    assert whiskered_t == reduce_word(conjugate("x", T)) == "xyXXy"
    assert (len(to_word), len(to_s), len(to_whiskered_t), len(from_word)) == (6, 6, 4, 4)
    native = reversed_slides(to_s) + to_word
    target = reversed_slides(from_word) + to_whiskered_t
    assert reduce_word(S + expand(native)) == WORD
    assert reduce_word(WORD + expand(target)) == whiskered_t
    return native, target, whiskered_t


def replay_paths(native, target, whiskered_t, output):
    destination = (R, WORD)
    stream_outer("P1 to (r,w)", (R, S), native, destination, (), destination, output)
    terminal_moves = [("conjugate", 1, "X"), ("invert", 1)]
    stream_outer("(h,w) to K3", (H, WORD), target, (H, whiskered_t), terminal_moves, K3, output)
    suffix(output)


def check_stabilizer():
    assert tuple(substitute(w, INVERSE_NORMALIZATION) for w in NORMALIZATION) == ("x", "y")
    assert tuple(substitute(w, NORMALIZATION) for w in INVERSE_NORMALIZATION) == ("x", "y")
    normalized = cyclically_reduced(substitute(WORD, NORMALIZATION))
    assert exponents(normalized) == (0, 1)
    representatives_by_sign = {1: oriented_class(normalized), -1: oriented_class(inverse(normalized))}
    gap_data = tuple(gaps(normalized))
    x_length = len(gap_data)
    y_length = len(normalized) - x_length
    oriented_same_sign = Counter(s * m for s, m, t in gap_data if s == t)
    opposite_sign_length = sum(abs(m) for s, m, t in gap_data if s != t)
    assert (len(normalized), x_length, y_length) == (103, 80, 23)
    assert oriented_same_sign == {0: 57, -1: 6, 1: 1}
    assert opposite_sign_length == 16
    doubled = normalized + normalized
    probes = ("xx", "XX", "xy", "yx")
    probe_counts = tuple(sum(doubled.startswith(probe, k) for k in range(len(normalized)))
                         for probe in probes)
    assert probe_counts == (31, 26, 6, 1)

    length_passes, stabilizers = [], []
    for epsilon, delta, j in product((1, -1), (1, -1), range(-y_length, y_length + 1)):
        power = ("y" if j >= 0 else "Y") * abs(j)
        x = ("x" if epsilon == 1 else "X") + power
        y = "y" if delta == 1 else "Y"
        image = cyclically_reduced(substitute(normalized, (x, y)))
        gap_length = x_length + sum(
            abs(delta * m + j * ((s + t) // 2)) for s, m, t in gap_data
        )
        assert len(image) == gap_length == 96 + 57 * abs(j) + 6 * abs(j - delta) + abs(j + delta)
        if len(image) == len(normalized):
            length_passes.append((epsilon, delta, j))
            if oriented_class(image) == representatives_by_sign[delta]:
                stabilizers.append((epsilon, delta, j))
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
                if conj(x, right) == inv(left):
                    return p, tested, x, y, r, h
        print(f"F{p}: {tested} pairs without an unequal-trace witness")
    return None


def verify_witness(witness):
    p, tested, x, y, r, h = witness
    assert witness == (19, 95_829, (0, 18, 1, 12), (0, 4, 14, 11),
                       (9, 15, 7, 16), (18, 9, 14, 6))
    value = partial(word_value, a=x, b=y, p=p)
    assert value(WORD) == IDENTITY
    assert (value(R), value(H)) == (r, h)
    assert all(determinant(matrix, p) == 1 for matrix in (x, y, r, h))
    signed_traces = tuple((trace(matrix, p), trace(matrix_inverse(matrix, p), p))
                          for matrix in (r, h))
    assert signed_traces == ((6, 6), (5, 5))
    assert value(LEFT) == (6, 1, 6, 17)
    assert value(V) == (9, 10, 15, 2)
    assert value(Z) == (9, 4, 18, 6)
    assert value(RIGHT) == (13, 15, 1, 10)
    assert value(conjugate("x", RIGHT)) == (17, 18, 13, 6)
    assert multiply(value(LEFT), value(conjugate("x", RIGHT)), p) == IDENTITY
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
    witness = find_witness()
    if witness is None:
        raise SystemExit("No unequal-trace witness in the bounded prime-field search")
    verify_witness(witness)


if __name__ == "__main__":
    main()
