"""Replay the frozen E74 shift-three support, outer moves and middle tests."""

import argparse
from collections import Counter
from functools import partial
from hashlib import sha256
from itertools import product
from pathlib import Path

from e01_k3_trace import IDENTITY, determinant, inverse as matrix_inverse, multiply, representatives, trace, word_value
from e08_common_partner import H, K3, R, S, T, conjugate, expand, exponents, inverse, reduce_word
from e13_first_survivor import NORMALIZATION, cyclically_reduced, gaps, oriented_class, substitute
from e30_surviving_word import determinant_one, matrix_power, stream_outer, suffix
from e49_x_whisker import PRIMES
from e64_cyclic_middle import cycle_count, letter_conjugations, power, reduce_defect, y
from e70_exceptional_partner import U, outer_conjugator


F = reduce_word("xx" + y(-144) + "XXX" + y(-36) + "xx" + y(84) + "X" + y(99))
Z = reduce_word(conjugate(inverse(F), U))
W = reduce_word(U * 3 + inverse(Z) * 2)
PAIR_LIMIT = 2_000_000


def indexed(word):
    """Use x=u^{-1}y^6 and push all y powers to the right."""
    letters = []
    index = 0
    for letter in substitute(word, NORMALIZATION):
        if letter in "xX":
            index += 1 if letter == "x" else -1
        else:
            sign = 1 if letter == "y" else -1
            if letters and letters[-1] == (index, -sign):
                letters.pop()
            else:
                letters.append((index, sign))
    return tuple(letters), index


def indexed_spelling(letters, shift=0):
    return reduce_word("".join(conjugate(y(i), power(U, sign)) for i, sign in letters) + y(shift))


def check_support():
    letters, shift = indexed(F)
    assert indexed_spelling(letters, shift) == F
    assert letters == ((0, -1), (6, -1), (-138, 1), (-144, 1), (-150, 1),
                       (-186, -1), (-180, -1), (-96, 1)) and shift == 3
    v = indexed_spelling(((-141, 1), (-147, 1), (-153, 1), (-189, -1),
                          (-183, -1), (-99, 1)))
    c, d = (conjugate(y(i), U) for i in (-3, 3))
    assert reduce_word(conjugate(inverse(v) + d, c)) == Z
    letters, shift = indexed(W)
    assert indexed_spelling(letters) == W and shift == 0
    assert letters[0] != (letters[-1][0], -letters[-1][1])
    support = sorted({i for i, _ in letters})
    assert support == [-189, -183, -153, -147, -141, -99, -3, 0, 3]
    print(f"f* (indexed letters, trailing exponent): {indexed(F)}")
    print(f"W* (indexed letters, trailing exponent): {(letters, shift)}")
    print(f"  support {support}, width {support[-1] - support[0]}")


def check_stabilizer():
    normalized = cyclically_reduced(substitute(W, NORMALIZATION))
    digest = sha256(normalized.encode()).hexdigest()
    assert digest == "3c77e7cb2969fff3f9de653f740042c165290f3cf0a6fbcc196f73ee69ba2bfc"
    data = tuple(gaps(normalized))
    assert exponents(normalized) == (0, 1)
    assert (len(normalized), len(data), len(normalized) - len(data)) == (793, 774, 19)
    assert Counter(s * m for s, m, t in data if s == t) == {0: 758, -1: 8, 1: 2}
    assert sum(abs(m) for s, m, t in data if s != t) == 9

    probes = {(-1, 1): (5, 3), (1, -1): (5, 2), (-1, -1): (3, 2), (1, 1): (3, 3)}
    stabilizers = []
    for epsilon, delta in product((1, -1), repeat=2):
        image = substitute(normalized, (power("x", epsilon), power("y", delta)))
        target = normalized if delta == 1 else inverse(normalized)
        assert (cycle_count(image, "XY"), cycle_count(target, "XY")) == probes[epsilon, delta]
        if oriented_class(image) == oriented_class(target):
            stabilizers.append((epsilon, delta, 0))
    assert stabilizers == [(1, 1, 0)]
    print(f"Normalized cyclic word SHA-256 {digest}")
    print(f"  Zero-shear XY counts: {probes}; signed stabilizer rows {stabilizers}")


class LedgerDigest:
    def __init__(self, output):
        self.output = output
        self.digest = sha256()
        self.lines = 0
        self.nbytes = 0

    def write(self, row):
        if self.output is not None:
            self.output.write(row)
        self.digest.update(row)
        self.lines += 1
        self.nbytes += len(row)


def replay_paths(output):
    for n, expected in ((2, (-64, -54, 56, 99)), (3, (-81, -48, 63, 99))):
        first = (-144 // (n + 1)) * n
        projections = (first // (n + 1) * n, -36 // n * (n + 1), 84 // (n + 1) * n, 99)
        assert -144 % (n + 1) == first % (n + 1) == -36 % n == 84 % (n + 1) == 0
        assert projections == expected
        print(f"BS({n},{n + 1}) factor exponents: {projections}, sum {sum(projections)}")

    a_s, a_t = outer_conjugator(2), outer_conjugator(3)
    assert a_s == y(-28) + ("x" + y(-6)) * 3 and a_t == y(-93)
    native_end = reduce_word(conjugate(a_s, W))
    target_end = reduce_word(conjugate(inverse(a_t), T))
    native = reduce_defect(inverse(S) + native_end, 2, "r")
    target = reduce_defect(inverse(W) + target_end, 3, "h")
    assert reduce_word(S + expand(native)) == native_end
    assert reduce_word(W + expand(target)) == target_end

    stream_outer("(r,s) to (r,W*)", (R, S), native, (R, native_end),
                 letter_conjugations(inverse(a_s)), (R, W), output)
    stream_outer("(h,W*) to K3", (H, W), target, (H, target_end),
                 letter_conjugations(a_t) + [("invert", 1)], K3, output)
    suffix(output)
    print(f"Combined stream: {output.lines} lines, {output.nbytes} bytes, "
          f"SHA-256 {output.digest.hexdigest()}")


def search():
    total = 0
    for prime in (p for p in PRIMES if p <= 31):
        mul, inv, tr = (partial(function, p=prime) for function in (multiply, matrix_inverse, trace))
        tested = 0
        for x in representatives(prime):
            x_inv = inv(x)
            xx = mul(x, x)
            xx_inv = inv(xx)
            for y_matrix in determinant_one(prime):
                if total == PAIR_LIMIT:
                    return None
                total += 1
                tested += 1

                y6 = matrix_power(y_matrix, 6, mul)
                u = mul(y6, x_inv)
                u2, u3 = matrix_power(u, 2, mul), matrix_power(u, 3, mul)
                if tr(u2) != tr(u3):
                    continue

                def y_power(exponent):
                    return matrix_power(y_matrix if exponent > 0 else inv(y_matrix), abs(exponent), mul)

                left = mul(mul(xx, y_power(-144)), xx_inv)
                middle = mul(mul(x_inv, y_power(-36)), x)
                right = mul(mul(x, y_power(84)), x_inv)
                f = mul(mul(mul(left, middle), right), y_power(99))
                if mul(u2, f) != mul(f, u3):
                    continue
                value = partial(word_value, a=x, b=y_matrix, p=prime)
                if tr(value(R)) != tr(value(H)):
                    return prime, tested, total, x, y_matrix
        print(f"F{prime}: {tested} pairs without unequal traces")
    return None


def verify_witness(result):
    prime, tested, total, x, y_matrix = result
    value = partial(word_value, a=x, b=y_matrix, p=prime)
    entries = {label: value(word) for label, word in
               (("u", U), ("f*", F), ("z*", Z), ("u^3", U * 3), ("z*^2", Z * 2),
                ("W*", W), ("r", R), ("h", H))}
    assert entries["W*"] == IDENTITY and entries["u^3"] == entries["z*^2"]
    assert all(determinant(matrix, prime) == 1 for matrix in (x, y_matrix, *entries.values()))
    r_trace, h_trace = (trace(entries[label], prime) for label in ("r", "h"))
    assert (r_trace, h_trace) == (trace(value(inverse(R)), prime), trace(value(inverse(H)), prime))
    assert r_trace != h_trace
    print(f"F{prime} pair {tested}, cumulative {total}: x={x}, y={y_matrix}")
    print(f"  {entries}")
    print(f"  Partner traces: {(r_trace, h_trace)}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--ledger", type=Path, help="also save the expanded NDJSON to a new file")
    options = parser.parse_args()
    assert (len(F), len(Z), len(W), len(cyclically_reduced(W)), exponents(W)) == (371, 747, 775, 775, (-1, 6))
    digest = sha256(W.encode()).hexdigest()
    assert digest == "3ffe95136ab6d23c5126fab7270864eab114e690a9d852f314f8ee1742da9133"
    print(f"W* SHA-256 {digest}")
    check_support()
    check_stabilizer()
    witness = search()
    if witness is None:
        print("No unequal-trace witness in the bounded scan")
    else:
        verify_witness(witness)
    if options.ledger:
        with options.ledger.open("xb") as output:
            replay_paths(LedgerDigest(output))
    else:
        replay_paths(LedgerDigest(None))


if __name__ == "__main__":
    main()
