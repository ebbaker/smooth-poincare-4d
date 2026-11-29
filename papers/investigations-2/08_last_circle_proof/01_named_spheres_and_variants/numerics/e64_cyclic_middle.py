"""Construct and replay the R39 signed outer paths, then check the stabilizer."""

import argparse
from collections import Counter
from hashlib import sha256
from itertools import product
from pathlib import Path

from e08_common_partner import (
    Factor, H, K3, R, S, T, conjugate, erasure_indices, erasure_slides, expand,
    exponents, inverse, inverse_template, reduce_word, reversed_slides,
)
from e13_first_survivor import (
    INVERSE_NORMALIZATION, NORMALIZATION, cyclically_reduced, gaps, oriented_class,
    substitute,
)
from e30_surviving_word import stream_outer, suffix


def power(letter, exponent):
    return (letter if exponent >= 0 else inverse(letter)) * abs(exponent)


def y(exponent):
    return power("y", exponent)


U = y(6) + "X"
F = "X" + y(18) + "x" + y(-4)
Z = conjugate(inverse(F), U)
V = reduce_word(U * 2 + inverse(Z) + inverse(U) + Z)
WORD_SHA256 = "b676528089caabdd30bde076418a31b8bb038fa5131a9112896c1b519609bbb5"


def cycle_word(letters, gap_exponents):
    return "".join(letter + y(exponent) for letter, exponent in zip(letters, gap_exponents))


def outer_conjugator(index):
    """Verify the cyclic rotation, pinch and integer slide equations."""
    b = 18 // index * (index + 1) - 4
    assert b == {2: 23, 3: 20}[index]
    z = conjugate(y(-b), U)
    word = U * 2 + inverse(z) + inverse(U) + z
    rotating_prefix = U * 2 + y(-b)
    initial = (b - 6, -b, b + 6, 6, -b)
    before = cycle_word("xxXXX", initial)
    assert reduce_word(conjugate(inverse(rotating_prefix), word)) == reduce_word(before)

    if index == 2:
        letters, slopes = "xxXXX", (-7, -2, -10, 3, 4)
        target, target_prefix, partner = (0, 1, 0, 0, -1), "Y", S
    else:
        assert b % (index + 1) == 0
        pinch = -b // (index + 1) * index
        initial = (initial[0] + pinch + initial[2], initial[3], initial[4])
        letters, slopes = "xXX", (-4, 2, 3)
        target, target_prefix, partner = (1, 0, 1), "yXXy", T

    left = [index if letter == "x" else index + 1 for letter in letters]
    right = [index + 1 if letter == "x" else index for letter in letters]
    n = len(letters)
    slid = tuple(initial[k] + right[k] * slopes[k]
                 - left[(k + 1) % n] * slopes[(k + 1) % n] for k in range(n))
    assert slid == target
    assert reduce_word(conjugate(target_prefix, cycle_word(letters, target))) == partner
    return reduce_word(target_prefix + y(left[0] * slopes[0]) + inverse(rotating_prefix))


def pinch_template(index, label, letter, exponent):
    """Express the live pinch as a raw template with one held factor per power."""
    a, b = "X" + y(index) + "x", y(index + 1)
    if letter == "X":
        quotient = exponent // index
        unit = [Factor(label, 1), b]        # A = p B
        wrap = "", ""
        result = y((index + 1) * quotient)
    else:
        quotient = exponent // (index + 1)
        unit = [Factor(label, -1), a]       # B = p^-1 A
        wrap = "x", "X"
        result = y(index * quotient)
    if quotient < 0:
        unit = inverse_template(unit)
    return [wrap[0], *(unit * abs(quotient)), wrap[1]], result


def reduce_defect(defect, index, label):
    """Reduce a based null word by leftmost Britton pinches and record each correction."""
    live = reduce_word(defect)
    erasures, pinches = [], []
    while live:
        positions = [k for k, letter in enumerate(live) if letter in "xX"]
        for start, stop in zip(positions, positions[1:]):
            first, last = live[start], live[stop]
            if first != inverse(last):
                continue
            gap = live[start + 1:stop]
            exponent = gap.count("y") - gap.count("Y")
            assert len(gap) == abs(exponent)
            divisor = index if first == "X" else index + 1
            if exponent % divisor:
                continue
            local, result = pinch_template(index, label, first, exponent)
            prefix, tail = live[:start], live[stop + 1:]
            raw = [prefix, *local, tail]
            assert reduce_word(expand(raw)) == live
            corrections, live = erasure_slides(raw, erasure_indices(raw, label, 0, len(raw)))
            assert live == reduce_word(prefix + result + tail)
            erasures.extend(corrections)
            pinches.append((first, exponent, len(corrections), len(live)))
            break
        else:
            raise AssertionError(f"BS({index},{index + 1}) defect stuck at {live}")
    assert reduce_word(defect + expand(erasures)) == ""
    print(f"BS({index},{index + 1}) defect pinches (initial sign, gap, factors, remaining length):")
    print(f"  {pinches}")
    return reversed_slides(erasures)


def letter_conjugations(word):
    return [("conjugate", 1, letter) for letter in reversed(word)]


def replay_paths(output):
    a_s, a_t = outer_conjugator(2), outer_conjugator(3)
    assert a_s == y(8) + "x" + y(-6) + "x" + y(-6)
    assert a_t == "yXX" + y(9) + "x" + y(-6) + "x" + y(-6)
    native_product = reduce_word(conjugate(a_s, V))
    target_product = reduce_word(conjugate(inverse(a_t), T))
    native = reduce_defect(inverse(S) + native_product, 2, "r")
    target = reduce_defect(inverse(V) + target_product, 3, "h")
    assert reduce_word(S + expand(native)) == native_product
    assert reduce_word(V + expand(target)) == target_product
    stream_outer("P1 to (r,V)", (R, S), native, (R, native_product),
                 letter_conjugations(inverse(a_s)), (R, V), output)
    stream_outer("(h,V) to K3", (H, V), target, (H, target_product),
                 letter_conjugations(a_t) + [("invert", 1)], K3, output)
    suffix(output)


def cycle_count(word, probe):
    return sum((word + word).startswith(probe, k) for k in range(len(word)))


def check_stabilizer():
    assert tuple(substitute(w, INVERSE_NORMALIZATION) for w in NORMALIZATION) == ("x", "y")
    assert tuple(substitute(w, NORMALIZATION) for w in INVERSE_NORMALIZATION) == ("x", "y")
    normalized = cyclically_reduced(substitute(V, NORMALIZATION))
    assert exponents(normalized) == (0, 1)
    targets = {1: normalized, -1: inverse(normalized)}
    data = tuple(gaps(normalized))
    x_length = len(data)
    y_length = len(normalized) - x_length
    assert (len(normalized), x_length, y_length) == (117, 104, 13)
    assert Counter(s * m for s, m, t in data if s == t) == {0: 92, -1: 4}
    assert sum(abs(m) for s, m, t in data if s != t) == 9

    length_passes, stabilizers = [], []
    for epsilon, delta, j in product((1, -1), (1, -1), range(-y_length, y_length + 1)):
        image = cyclically_reduced(substitute(normalized, (power("x", epsilon) + y(j),
                                                          power("y", delta))))
        gap_length = x_length + sum(abs(delta * m + j * ((s + t) // 2)) for s, m, t in data)
        assert len(image) == gap_length == 113 + 92 * abs(j) + 4 * abs(j - delta)
        if len(image) == len(normalized):
            length_passes.append((epsilon, delta, j))
            if oriented_class(image) == oriented_class(targets[delta]):
                stabilizers.append((epsilon, delta, j))
    for epsilon, delta, probe, expected in (
        (-1, 1, "XY", (4, 2)), (1, -1, "XY", (4, 2)), (-1, -1, "XYY", (1, 0)),
    ):
        image = substitute(normalized, (power("x", epsilon), power("y", delta)))
        assert (cycle_count(image, probe), cycle_count(targets[delta], probe)) == expected
    assert length_passes == [(epsilon, delta, 0) for epsilon, delta in product((1, -1), repeat=2)]
    assert stabilizers == [(1, 1, 0)]
    print(f"Normalized cyclic word ({len(normalized)} letters): {normalized}")
    print(f"  Lx={x_length}, Ly={y_length}, |j| <= {y_length}, {4 * (2 * y_length + 1)} lifts")
    print(f"  Length passes {length_passes}; signed stabilizer rows {stabilizers}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--ledger", type=Path, help="stream the signed factors and moves to NDJSON")
    options = parser.parse_args()
    assert (len(V), len(cyclically_reduced(V)), exponents(V)) == (123, 115, (-1, 6))
    assert sha256(V.encode()).hexdigest() == WORD_SHA256
    print(f"V ({len(V)} letters): {V}")
    print(f"  Literal word SHA-256 {WORD_SHA256}")
    if options.ledger:
        with options.ledger.open("xb") as output:
            replay_paths(output)
    else:
        replay_paths(None)
    check_stabilizer()


if __name__ == "__main__":
    main()
