"""Generate and replay the signed E30 outer paths and search the middle quotient."""

import argparse
from collections import Counter
from functools import partial
from hashlib import sha256
import json
from pathlib import Path
from time import monotonic

from e01_k3_trace import (
    IDENTITY, determinant, inverse as matrix_inverse, multiply as matrix_multiply,
    representatives, trace, word_value,
)
from e08_common_partner import (
    A, AK, B, CERT_NUMERICS, H, K3, R, S, T, Factor, conjugate,
    erasure_indices, erasure_slides, expand, exponents, inverse,
    inverse_template, record_json, reduce_word, replay_based, reversed_slides,
)
from e13_first_survivor import cyclically_reduced
from e22_integer_whiskers import A as LEFT, T as RIGHT, Z, conjugation_orbit, middle_word
from e25_family_stabilizers import check_individual, normalized


J = 17
PRIMES = (23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79,
          83, 89, 97, 101)
WORD_SHA256 = "0cc18a671d32f51c07deff2590c20c8ba687989f0de5c5827710fe4d2dad0804"


def whiskered_partner(q):
    return q * J + B(q) + ["X"] + inverse_template(q) * J


def erase_to_pair(template, relator, split):
    """Delete only the designated factors on each side of the template junction."""
    first = erasure_indices(template, relator, 0, split)
    last = erasure_indices(template, relator, split, len(template))
    return (erasure_slides(template, first), erasure_slides(template, last))


def outer_products():
    lift = [
        Factor("r", -1), Factor("h", 1), Factor("r", -1, "y"),
        Factor("h", 1, "y"), Factor("r", -1, "yy"),
    ]
    v = [factor for factor in lift if factor.relator == "h"]
    z = [factor for factor in lift if factor.relator == "r"]
    assert reduce_word(expand(lift)) == "y"
    word = reduce_word(expand(A(v) + whiskered_partner(z)))
    assert word == reduce_word(middle_word(J))
    assert (len(word), len(cyclically_reduced(word)), exponents(word)) == (809, 803, (-1, 6))
    assert sha256(word.encode()).hexdigest() == WORD_SHA256

    (to_word, native_word), (to_s, native_partner) = erase_to_pair(
        A(lift) + whiskered_partner(z), "r", len(A(lift))
    )
    (to_whiskered_t, whiskered_t), (from_word, target_word) = erase_to_pair(
        A(v) + whiskered_partner(lift), "h", len(A(v))
    )
    assert native_word == target_word == word and native_partner == S
    assert whiskered_t == reduce_word(conjugate("y" * J, T))
    assert (len(to_word), len(to_s), len(to_whiskered_t), len(from_word)) == (6, 108, 4, 72)
    native, target = reversed_slides(to_s) + to_word, reversed_slides(from_word) + to_whiskered_t

    # Check the complete ordered normal products without the elementary expansion.
    for start, factors, end in ((S, native, word), (word, target, whiskered_t)):
        assert reduce_word(start + expand(factors)) == end
    return word, native, target, whiskered_t


def splice(left, right):
    """Reduce a product of two already reduced words by boundary cancellation."""
    cut = 0
    while cut < min(len(left), len(right)) and left[-1 - cut].swapcase() == right[cut]:
        cut += 1
    return left[:len(left) - cut] + right[cut:]


def replay_step(state, record):
    move, index = record["move"], record["relator_index"]
    assert index in (0, 1)
    word = state[index]
    if move == "conjugate":
        letter = record["argument"]
        assert letter in ("x", "X", "y", "Y")
        word = splice(splice(letter, word), letter.swapcase())
    elif move == "invert":
        assert "argument" not in record
        word = word.swapcase()[::-1]
    else:
        other = record["argument"]
        assert move == "right_multiply" and other == 1 - index
        word = splice(word, state[other])
    state[index] = word
    assert state == record["after"]


def stream_outer(name, start, factors, product_end, terminal_moves, end, output):
    """Emit and check one based state at a time, with the signed normal factors."""
    state, replay = list(start), list(start)
    counts = Counter()
    digest = sha256()
    total_peak, single_peak = sum(map(len, state)), max(map(len, state))

    def emit(record):
        row = (record_json(record) + "\n").encode()
        digest.update(row)
        if output is not None:
            output.write(row)

    def step(move, index, argument=None):
        nonlocal total_peak, single_peak
        word = state[index]
        if move == "conjugate":
            word = conjugate(argument, word)
        elif move == "invert":
            word = inverse(word)
        else:
            assert move == "right_multiply"
            word += state[argument]
        state[index] = reduce_word(word)
        record = {"kind": "move", "move": move, "relator_index": index, "after": state}
        if argument is not None:
            record["argument"] = argument
        replay_step(replay, record)
        counts[move] += 1
        total_peak = max(total_peak, sum(map(len, state)))
        single_peak = max(single_peak, *map(len, state))
        emit(record)

    def conjugate_held(whisker):
        for letter in reversed(whisker):
            step("conjugate", 0, letter)

    emit({"kind": "begin", "ledger": name, "start": start})
    for number, factor in enumerate(factors, start=1):
        emit({"kind": "factor", "number": number, "relator": factor.relator,
              "sign": factor.sign, "whisker": factor.whisker})
        assert state[0] == start[0]
        if factor.sign == -1:
            step("invert", 0)
        conjugate_held(factor.whisker)
        assert state[0] == reduce_word(factor.expanded())
        step("right_multiply", 1, 0)
        conjugate_held(inverse(factor.whisker))
        if factor.sign == -1:
            step("invert", 0)
        assert state[0] == start[0]
    assert tuple(state) == product_end
    for move in terminal_moves:
        step(*move)
    assert tuple(state) == end
    emit({"kind": "end", "ledger": name, "end": end})
    print(f"{name}: {len(factors)} factors, signs {dict(Counter(f.sign for f in factors))}, "
          f"largest whisker {max(len(f.whisker) for f in factors)}")
    print(f"  {sum(counts.values())} moves {dict(counts)}, peaks {total_peak}/{single_peak}")
    print(f"  NDJSON SHA-256 {digest.hexdigest()}")


def suffix(output):
    raw = (CERT_NUMERICS / "e23_k3_control_receipt.json").read_bytes()
    digest = sha256(raw).hexdigest()
    assert digest == "a483dc206afe28f09fdf89d6070b255b611e3e964022f6bd782db1e0acf44e41"
    receipt = json.loads(raw)
    ledger = receipt["elementary_k3_to_ak"]
    assert tuple(ledger["start"]) == K3 and tuple(ledger["end"]) == AK
    counts, total_peak, single_peak = replay_based(ledger, receipt["ak_to_seed_canonical_path"])
    assert len(ledger["steps"]) == 47
    if output is not None:
        for record in (
            {"kind": "begin", "ledger": "K3 to AK(3)", "start": K3},
            *({"kind": "move", **step} for step in ledger["steps"]),
            {"kind": "end", "ledger": "K3 to AK(3)", "end": AK},
        ):
            output.write((record_json(record) + "\n").encode())
    print(f"K3 to AK(3): 47 moves {counts}, peaks {total_peak}/{single_peak}")
    print(f"  E23 receipt SHA-256 {digest}")


def determinant_one(p):
    inverses = tuple(0 if b == 0 else pow(b, -1, p) for b in range(p))
    for a in range(p):
        if a:
            for c in range(p):
                yield (a, 0, c, inverses[a])
        for b in range(1, p):
            for d in range(p):
                yield (a, b, (a * d - 1) * inverses[b] % p, d)


def matrix_power(value, power, multiply):
    result = IDENTITY
    while power:
        if power % 2:
            result = multiply(result, value)
        value = multiply(value, value)
        power //= 2
    return result


def find_witness():
    deadline = monotonic() + 300
    for p in PRIMES:
        mul, inv, tr = (partial(f, p=p) for f in (matrix_multiply, matrix_inverse, trace))

        def conj(by, value):
            return mul(mul(by, value), inv(by))

        tested = 0
        for x in representatives(p):
            x_inverse = inv(x)
            x2 = mul(x, x)
            x2_inverse = inv(x2)
            for y in determinant_one(p):
                if monotonic() >= deadline:
                    raise RuntimeError(f"five-minute search reached at F{p} after {tested} pairs")
                tested += 1
                a, y_inverse = conj(x_inverse, y), inv(y)
                a2, y2 = mul(a, a), mul(y, y)
                y3_inverse = mul(inv(y2), y_inverse)
                r, h = mul(a2, y3_inverse), mul(mul(a2, a), mul(y3_inverse, y_inverse))
                if tr(r) == tr(h):
                    continue
                v, r_inverse = mul(h, conj(y, h)), inv(r)
                z = mul(r_inverse, mul(conj(y, r_inverse), conj(y2, r_inverse)))
                left = mul(conj(inv(v), x2), x2_inverse)
                right = mul(mul(mul(z, x2_inverse), z), x)
                if tr(left) != tr(right):
                    continue
                if conj(matrix_power(z, J, mul), right) == inv(left):
                    return p, tested, x, y, r, h
        print(f"F{p}: {tested} pairs without a separating image")
    raise RuntimeError("no trace witness in the declared companion search")


def verify_witness(word, witness):
    p, tested, x, y, r, h = witness
    assert witness == (23, 97_745, (0, 22, 1, 6), (1, 3, 13, 17),
                       (10, 19, 20, 22), (6, 16, 3, 12))
    assert all(determinant(matrix, p) == 1 for matrix in (x, y, r, h))
    assert word_value(word, x, y, p) == IDENTITY
    assert (word_value(R, x, y, p), word_value(H, x, y, p)) == (r, h)
    signed_traces = tuple((trace(matrix, p), trace(matrix_inverse(matrix, p), p))
                          for matrix in (r, h))
    assert signed_traces == ((9, 9), (18, 18))
    assert word_value(reduce_word(middle_word(J - 1)), x, y, p) != IDENTITY
    # Both commutators lie in the derived subgroup; a nontrivial bracket proves
    # that the generated image is nonmetabelian.
    c = "xyXY"
    d = conjugate("x", c)
    commutator = word_value(c + d + inverse(c) + inverse(d), x, y, p)
    assert commutator != IDENTITY
    print(f"F{p} pair {tested}: {x=}, {y=}, {r=}, {h=}, signed traces {signed_traces}")
    print(f"  derived subgroup bracket {commutator}")
    z, left, right = (word_value(part, x, y, p) for part in (Z, LEFT, RIGHT))
    orbit = conjugation_orbit(z, right, partial(matrix_multiply, p=p), partial(matrix_inverse, p=p))
    goal = matrix_inverse(left, p)
    assert (z, left, right) == ((22, 16, 22, 15), (22, 13, 10, 7), (12, 11, 8, 17))
    assert (len(orbit), orbit.index(goal)) == (11, 6)
    earlier_survivors = [
        j for j in range(18_810)
        if j % 18 == 17 and j % 5 != 1 and j % 11 != 0 and j % 19 not in {4, 10, 18}
    ]
    new_exclusions = sum(j % len(orbit) == orbit.index(goal) for j in earlier_survivors)
    assert (len(earlier_survivors), new_exclusions) == (640, 64)
    print("  orbit period 11, first hit 6, excludes 64 of the 640 earlier residue classes")


def replay(word, native, target, whiskered_t, output):
    stream_outer("P1 to (r,w)", (R, S), native, (R, word), (), (R, word), output)
    terminal_moves = [("conjugate", 1, "Y")] * J + [("invert", 1)]
    stream_outer("(h,w) to K3", (H, word), target, (H, whiskered_t), terminal_moves, K3, output)
    suffix(output)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--ledger", type=Path, help="stream the normal products and moves to NDJSON")
    options = parser.parse_args()
    word, native, target, whiskered_t = outer_products()
    print(f"w ({len(word)} letters): {word}", flush=True)
    print(f"  literal word SHA-256 {WORD_SHA256}")
    verify_witness(word, find_witness())
    check_individual(normalized(J), (829, 371, 11, 3, 6))
    print("E25/E26 j=17 template: normalized cyclic length 829, signed stabilizer inner")
    if options.ledger:
        with options.ledger.open("xb") as output:
            replay(word, native, target, whiskered_t, output)
    else:
        replay(word, native, target, whiskered_t, None)


if __name__ == "__main__":
    main()
