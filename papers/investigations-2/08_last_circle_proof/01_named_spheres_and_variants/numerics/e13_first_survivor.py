"""Replay NSV-E13: k=3 finite witness and the two complete signed stabilizers."""

from functools import partial
from itertools import product
from time import monotonic

from e01_k3_trace import IDENTITY, determinant, inverse, multiply, trace, word_value
from e09_commutator_family import (COMMUTATOR, H, R, W, conjugate, invert_word,
                                   patched_word_value, reduced)


PRIMES = (23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97)
NORMALIZATION = "Yxxxxxx", "x"
INVERSE_NORMALIZATION = "y", "yyyyyyX"
TIME_LIMIT = 300


def substitute(word, images):
    x, y = images
    letters = {"x": x, "y": y, "X": invert_word(x), "Y": invert_word(y)}
    return reduced("".join(letters[letter] for letter in word))


def exponent_row(word):
    return word.count("x") - word.count("X"), word.count("y") - word.count("Y")


def cyclically_reduced(word):
    trim = 0
    while 2 * trim < len(word) and word[trim].swapcase() == word[-1 - trim]:
        trim += 1
    return word[trim:len(word) - trim]


def oriented_class(word):
    return min(word[i:] + word[:i] for i in range(len(word)))


def gaps(word):
    positions = [i for i, letter in enumerate(word) if letter in "xX"]
    wrapped_word = word + word
    for left, right in zip(positions, positions[1:] + [positions[0] + len(word)]):
        left_sign = 1 if wrapped_word[left] == "x" else -1
        right_sign = 1 if wrapped_word[right] == "x" else -1
        gap = wrapped_word[left + 1:right]
        gap_exponent = gap.count("y") - gap.count("Y")
        assert len(gap) == abs(gap_exponent)
        assert left_sign == right_sign or gap_exponent != 0
        yield left_sign, gap_exponent, right_sign


def check_stabilizer(k, word):
    assert exponent_row(word) == (-1, 6)
    assert tuple(substitute(image, INVERSE_NORMALIZATION) for image in NORMALIZATION) == ("x", "y")
    assert tuple(substitute(image, NORMALIZATION) for image in INVERSE_NORMALIZATION) == ("x", "y")
    normalized = cyclically_reduced(substitute(word, NORMALIZATION))
    assert exponent_row(normalized) == (0, 1)
    original_class = oriented_class(normalized)
    inverse_class = oriented_class(invert_word(normalized))
    assert original_class != inverse_class
    gap_data = tuple(gaps(normalized))
    x_length = len(gap_data)
    y_length = len(normalized) - x_length
    shortest_same_sign_gap = min(abs(r) for s, r, t in gap_data if s == t)
    bound = y_length + shortest_same_sign_gap

    lengths = []
    stabilizers = []
    for epsilon, delta, twist in product((1, -1), (1, -1), range(-bound, bound + 1)):
        power = "y" * twist if twist >= 0 else "Y" * -twist
        x_image = ("x" if epsilon == 1 else "X") + power
        y_image = "y" if delta == 1 else "Y"
        image = cyclically_reduced(substitute(normalized, (x_image, y_image)))
        calculated = x_length + sum(abs(delta * r + twist * ((s + t) // 2))
                                    for s, r, t in gap_data)
        assert len(image) == calculated
        if len(image) == len(normalized):
            lengths.append((epsilon, delta, twist))
            if oriented_class(image) in (original_class, inverse_class):
                stabilizers.append((epsilon, delta, twist))
    expected = {0: (91, 117, 92, 25), 3: (151, 181, 138, 43)}
    assert (len(word), len(normalized), x_length, y_length) == expected[k]
    assert shortest_same_sign_gap == 0
    assert lengths == [(a, b, 0) for a, b in product((1, -1), repeat=2)]
    assert stabilizers == [(1, 1, 0)]
    print(f"k={k}: word={word}")
    print(f"  normalized cyclic length {len(normalized)}, Lx={x_length}, Ly={y_length}, "
          f"twist bound {bound}, {4 * (2 * bound + 1)} lifts")
    print(f"  length passes={lengths}, signed stabilizers={stabilizers}")


def first_trace_lift(a, b, c, p, roots, half):
    """Lift traces x=a, y=b, xy=c in the fixed companion basis of x."""
    for u in range(p):
        d = (b - u) % p
        linear = (c - a * d) % p
        constant = (1 - u * d) % p
        root = roots.get((linear * linear - 4 * constant) % p)
        if root is not None:
            w = min((root - linear) * half % p, (-root - linear) * half % p)
            v = (linear + w) % p
            return u, v, w, d
    return None


def check_known_witness(p, x, y, k, word, expected_r, expected_h, expected_w, expected_c):
    assert determinant(x, p) == determinant(y, p) == 1
    r = word_value(R, x, y, p)
    h = word_value(H, x, y, p)
    assert r == expected_r and h == expected_h
    assert trace(r, p) != trace(h, p)
    assert word_value(W, x, y, p) == expected_w
    c = word_value(COMMUTATOR, x, y, p)
    assert c == expected_c
    power = IDENTITY
    for _ in range(k):
        power = multiply(power, c, p)
    assert word_value(word, x, y, p) == multiply(expected_w, power, p) == IDENTITY
    return power


def search(w3):
    deadline = monotonic() + TIME_LIMIT
    for p in PRIMES:
        roots = {i * i % p: i for i in range(p)}
        half = pow(2, -1, p)
        mul, inv = partial(multiply, p=p), partial(inverse, p=p)
        signatures = 0
        tested = 0
        for a in range(p):
            if monotonic() >= deadline:
                raise SystemExit(f"Search stopped at F{p} after {tested} lifts (time limit)")
            x = (0, p - 1, 1, a)
            lifts = []
            for b, c in product(range(p), repeat=2):
                signatures += 1
                y = first_trace_lift(a, b, c, p, roots, half)
                if y is not None:
                    lifts.append((y, b, c))
            # Preserve the ascending first-column order of the discovery sweep.
            lifts.sort(key=lambda lift: (lift[0][0], lift[0][2], lift[0][1], lift[0][3]))
            for y, b, c in lifts:
                tested += 1
                assert determinant(y, p) == 1
                assert trace(y, p) == b and trace(mul(x, y), p) == c
                r, h = word_value(R, x, y, p), word_value(H, x, y, p)
                if trace(r, p) == trace(h, p):
                    continue
                w = patched_word_value(x, y, r, h, mul, inv)
                commutator = mul(conjugate(r, h, mul, inv), inv(h))
                cube = mul(mul(commutator, commutator), commutator)
                if mul(w, cube) != IDENTITY:
                    continue
                assert word_value(w3, x, y, p) == IDENTITY
                assert word_value(W, x, y, p) == w
                assert word_value(COMMUTATOR, x, y, p) == commutator
                print(f"F{p}: {signatures} signatures considered, {tested} lifts tested")
                print(f"  trace signature {(a, b, c)}, x={x}, y={y}")
                print(f"  r={r}, h={h}, traces {(trace(r, p), trace(h, p))}")
                print(f"  w={w}, C={commutator}, C^3={cube}")
                return p, x, y
        print(f"F{p}: {signatures} signatures considered, {tested} lifts tested, no witness")
    return None


def main():
    w0, w3 = W, reduced(W + COMMUTATOR * 3)
    check_stabilizer(0, w0)
    check_stabilizer(3, w3)
    check_known_witness(11, (0, 10, 1, 10), (0, 2, 5, 9), 0, w0,
                        (8, 6, 4, 10), (0, 6, 9, 5), IDENTITY, (2, 7, 0, 6))
    print("F11 at k=0: traces (7,5) and held word I")
    x, y = (0, 28, 1, 25), (1, 5, 4, 21)
    assert search(w3) == (29, x, y)
    cube = check_known_witness(29, x, y, 3, w3, (18, 9, 25, 19), (25, 24, 5, 6),
                               (28, 0, 0, 28), (26, 17, 18, 4))
    assert cube == (28, 0, 0, 28)


if __name__ == "__main__":
    main()
