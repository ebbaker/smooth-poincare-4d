"""Replay the based E16 outer paths and test the middle word for g=y."""

import argparse
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
from time import monotonic

from e01_k3_trace import IDENTITY, determinant, multiply, representatives, trace, word_value
from e08_common_partner import (
    A, AK, B, CERT_NUMERICS, H, K3, R, S, T, W, Factor, conjugate, describe,
    erasure_indices, erasure_slides, expand, generate, inverse, inverse_template,
    record_json, reduce_word, replay_based, replay_outer, replay_reduce,
    reversed_slides,
)
from e09_commutator_family import COMMUTATOR, V, Z, sl2
from e13_first_survivor import (
    INVERSE_NORMALIZATION, NORMALIZATION, cyclically_reduced, exponent_row, gaps,
    oriented_class, substitute,
)


WORD = (
    "yyyyyXYYYxyyyXYYYxxyyyxYYYXyyyxYYYYYXX"
    "yyyXYYxyyyyXYYxyyyyXYYxyXYYxyyyyXYYxyyyyXYYxYYXX"
    "yyyXYYxyyyyXYYxyyyyXYYxYYxyyXyyxYYYYXyyxYYYYXyyxYYY"
)
PRIMES = (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59,
          61, 67, 71, 73, 79, 83, 89, 97)


def whiskered_partner(template):
    """Substitute q for y in y t Y, keeping signed factors available."""
    return template + B(template) + ["X"] + inverse_template(template)


def outer_ledgers():
    lift = [
        Factor("r", -1), Factor("h", 1), Factor("r", -1, "y"),
        Factor("h", 1, "y"), Factor("r", -1, "yy"),
    ]
    v = [factor for factor in lift if factor.relator == "h"]
    z = [factor for factor in lift if factor.relator == "r"]
    assert reduce_word(expand(lift)) == "y"
    assert reduce_word(expand(A(v) + whiskered_partner(z))) == WORD
    assert reduce_word(expand(A(["y"]) + ["X"])) == S

    native_template = A(lift) + whiskered_partner(z)
    split = len(A(lift))
    to_word, native_word = erasure_slides(
        native_template, erasure_indices(native_template, "r", 0, split)
    )
    to_s, native_partner = erasure_slides(
        native_template,
        erasure_indices(native_template, "r", split, len(native_template)),
    )
    assert (native_word, native_partner) == (WORD, S)
    native = generate((R, S), reversed_slides(to_s) + to_word, (R, WORD))
    replay_outer(native)

    target_template = A(v) + whiskered_partner(lift)
    split = len(A(v))
    to_word, target_word = erasure_slides(
        target_template,
        erasure_indices(target_template, "h", split, len(target_template)),
    )
    to_whiskered_t, whiskered_t = erasure_slides(
        target_template, erasure_indices(target_template, "h", 0, split)
    )
    assert target_word == WORD
    assert whiskered_t == conjugate("y", T) == "yyXXyxY"
    target = generate(
        (H, WORD), reversed_slides(to_word) + to_whiskered_t, (H, whiskered_t)
    )
    replay_outer(target)
    # Replay the last two literal operations with the CERT-E24 reducer.
    assert replay_reduce(conjugate("Y", target["end"][1])) == T
    assert replay_reduce(inverse(T)) == K3[1]
    target["steps"].extend([
        {"move": "conjugate", "relator_index": 1, "argument": "Y", "after": [H, T]},
        {"move": "invert", "relator_index": 1, "after": list(K3)},
    ])
    target["end"] = K3
    return native, target


def normalize(word):
    return cyclically_reduced(substitute(word, NORMALIZATION))


def signed_class(word):
    cyclic = cyclically_reduced(word)
    return min(oriented_class(cyclic), oriented_class(inverse(cyclic)))


def signed_stabilizer():
    assert exponent_row(WORD) == (-1, 6)
    assert tuple(substitute(w, INVERSE_NORMALIZATION) for w in NORMALIZATION) == ("x", "y")
    assert tuple(substitute(w, NORMALIZATION) for w in INVERSE_NORMALIZATION) == ("x", "y")
    normalized = normalize(WORD)
    assert exponent_row(normalized) == (0, 1)
    gap_data = tuple(gaps(normalized))
    x_length = len(gap_data)
    y_length = len(normalized) - x_length
    least_same_sign_gap = min(abs(m) for s, m, t in gap_data if s == t)
    assert (len(normalized), x_length, y_length, least_same_sign_gap) == (157, 120, 37, 0)
    bound = y_length + least_same_sign_gap
    original_class = signed_class(normalized)

    length_passes, stabilizers = [], []
    signs = tuple(product((1, -1), repeat=2))
    for (epsilon, delta), j in product(signs, range(-bound, bound + 1)):
        power = ("y" if j >= 0 else "Y") * abs(j)
        x = ("x" if epsilon == 1 else "X") + power
        y = "y" if delta == 1 else "Y"
        image = cyclically_reduced(substitute(normalized, (x, y)))
        expected_length = x_length + sum(
            abs(delta * m + j * ((s + t) // 2)) for s, m, t in gap_data
        )
        assert len(image) == expected_length
        if len(image) == len(normalized):
            length_passes.append((epsilon, delta, j))
            if signed_class(image) == original_class:
                stabilizers.append((epsilon, delta, j))
    assert length_passes == [(epsilon, delta, 0) for epsilon, delta in signs]
    assert stabilizers == [(1, 1, 0)]
    print(f"normalized length {len(normalized)}, Lx={x_length}, Ly={y_length}, "
          f"|j| <= {bound}, {4 * (2 * bound + 1)} lifts")
    print(f"  length passes={length_passes}, signed stabilizers={stabilizers}")


def compare_old_classes():
    assert tuple(len(cyclically_reduced(w)) for w in (W, WORD)) == (91, 131)
    assert signed_class(W) != signed_class(WORD)
    for k in (-2, 2, 3):
        twist = COMMUTATOR if k > 0 else inverse(COMMUTATOR)
        assert signed_class(reduce_word(W + twist * abs(k))) != signed_class(WORD)

    # After normalization, the only cyclic cancellation is one X/x pair
    # on each W C^k, k != 0, once the based product is in this form.
    normalized_w = substitute(W, NORMALIZATION)
    for twist in (COMMUTATOR, inverse(COMMUTATOR)):
        image = substitute(twist, NORMALIZATION)
        core = cyclically_reduced(image)
        trim = (len(image) - len(core)) // 2
        prefix = image[:trim]
        suffix = inverse(prefix)
        start = reduce_word(normalized_w + prefix)
        assert image == prefix + core + suffix
        assert len(tuple(gaps(core))) == 14
        parts = (start, core, core, suffix)
        assert reduce_word("".join(parts)) == "".join(parts)
        base = start + core + suffix
        assert cyclically_reduced(base) == base[1:-1]
        assert len(tuple(gaps(base[1:-1]))) == 110
    assert len(tuple(gaps(normalize(W)))) == 92
    print("old family's normalized Lx: 92 at k=0 and 110 + 14(|k|-1) otherwise")


def first_witness():
    deadline = monotonic() + 300
    for p in PRIMES:
        tested = unequal = 0
        matrices = sorted(sl2(p))
        for x, y in product(representatives(p), matrices):
            if monotonic() >= deadline:
                raise RuntimeError(f"finite search reached the time limit at F{p}")
            tested += 1
            r, h = [word_value(word, x, y, p) for word in (R, H)]
            if trace(r, p) == trace(h, p):
                continue
            unequal += 1
            if word_value(WORD, x, y, p) != IDENTITY:
                continue
            assert all(determinant(matrix, p) == 1 for matrix in (x, y, r, h))
            print(f"F{p}: pair {tested}, unequal traces at {unequal} pairs tested")
            print(f"  {x=}, {y=}, {r=}, {h=}, traces={(trace(r, p), trace(h, p))}")
            return p, x, y, r, h
        print(f"F{p}: {tested} pairs, {unequal} unequal traces")
    raise RuntimeError("bounded search found no trace witness")


def witness_controls(p, x, y):
    left = word_value(inverse(V) + "xx" + V + "XX", x, y, p)
    right = word_value(Z * 2 + "XX" + Z + "x" + inverse(Z), x, y, p)
    assert left == (4, 1, 4, 0) and right == x
    assert multiply(left, right, p) == word_value(WORD, x, y, p) == IDENTITY
    assert word_value(W, x, y, p) == (3, 0, 4, 2)
    old_witnesses = [
        (11, (0, 10, 1, 10), (0, 2, 5, 9), W, (7, 6, 6, 10)),
        (29, (0, 28, 1, 25), (1, 5, 4, 21), W + COMMUTATOR * 3, (2, 25, 11, 22)),
    ]
    for prime, old_x, old_y, old_word, new_value in old_witnesses:
        assert word_value(old_word, old_x, old_y, prime) == IDENTITY
        assert word_value(WORD, old_x, old_y, prime) == new_value != IDENTITY


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--ledgers", type=Path, help="write the three literal ledgers as JSON")
    options = parser.parse_args()
    assert len(WORD) == 137 and reduce_word(WORD) == WORD
    print(f"w ({len(WORD)} letters): {WORD}")
    native, target = outer_ledgers()
    describe("P1 to (r,w)", native)
    describe("(h,w) to K3", target)
    receipt_bytes = (CERT_NUMERICS / "e23_k3_control_receipt.json").read_bytes()
    receipt = json.loads(receipt_bytes)
    suffix = receipt["elementary_k3_to_ak"]
    assert tuple(suffix["start"]) == K3 and tuple(suffix["end"]) == AK
    replay_based(suffix, receipt["ak_to_seed_canonical_path"])
    assert len(suffix["steps"]) == 47
    print(f"K3 to AK(3): 47 moves from receipt SHA-256 {sha256(receipt_bytes).hexdigest()}")
    if options.ledgers:
        ledgers = {"native": native, "target": target, "suffix": suffix}
        options.ledgers.write_text(record_json(ledgers) + "\n")
    signed_stabilizer()
    compare_old_classes()
    witness = (5, (0, 4, 1, 4), (0, 2, 2, 2), (0, 4, 1, 3), (3, 4, 3, 1))
    found = first_witness()
    assert found == witness
    witness_controls(*found[:3])


if __name__ == "__main__":
    main()
