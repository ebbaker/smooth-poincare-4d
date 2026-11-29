"""Generate and replay the R05 outer ledgers and check its middle quotient."""

import argparse
from collections import Counter
from dataclasses import dataclass
from hashlib import sha256
from itertools import permutations, product
import json
from pathlib import Path
import sys


CERT_NUMERICS = Path(__file__).resolve().parents[3] / "05_certificates" / "numerics"
sys.path.insert(0, str(CERT_NUMERICS))
from e24_seed_ledger_replay import reduce_word as replay_reduce, replay_based


R, H = "XyyxYYY", "XyyyxYYYY"
S, T = "YxxyXXX", "yXXyx"
W = (
    "yyyyyXYYYxyyyXYYYxxyyyxYYYXyyyxYYYYYXX"
    "yyyXYYxyyyyXYYxyyyyXYYxYYXXyyyXYYxyyyyXYYxyyyyXYYxYYx"
)
K3 = (H, "XYxxY")
AK = ("xyxYXY", "xxxYYYY")
RELATORS = {"r": R, "h": H}
I2 = (1, 0, 0, 1)


def inverse(word):
    return word[::-1].swapcase()


def reduce_word(word):
    reduced = []
    for letter in word:
        if reduced and reduced[-1] == letter.swapcase():
            reduced.pop()
        else:
            reduced.append(letter)
    return "".join(reduced)


def conjugate(whisker, word):
    return whisker + word + inverse(whisker)


@dataclass(frozen=True)
class Factor:
    relator: str
    sign: int
    whisker: str = ""

    def inverted(self):
        return Factor(self.relator, -self.sign, self.whisker)

    def expanded(self):
        word = RELATORS[self.relator]
        return conjugate(self.whisker, word if self.sign == 1 else inverse(word))


def expand(template):
    return "".join(part if isinstance(part, str) else part.expanded() for part in template)


def inverse_template(template):
    return [
        inverse(part) if isinstance(part, str) else part.inverted()
        for part in reversed(template)
    ]


def A(template):
    return inverse_template(template) + ["xx"] + template + ["XX"]


def B(template):
    return template + ["XX"] + template + ["xx"]


def erasure_slides(template, indices):
    """Erase each factor by one signed-conjugate right multiplication."""
    current = template[:]
    slides = []
    for index in indices:
        factor = current[index]
        suffix = expand(current[index + 1:])
        correction = Factor(
            factor.relator, -factor.sign, reduce_word(inverse(suffix) + factor.whisker)
        )
        before = expand(current)
        current[index] = ""
        assert reduce_word(before + correction.expanded()) == reduce_word(expand(current))
        slides.append(correction)
    return slides, reduce_word(expand(current))


def erasure_indices(template, relator, start, stop):
    return [
        index for index in range(start, stop)
        if isinstance(template[index], Factor) and template[index].relator == relator
    ]


def reversed_slides(slides):
    return [factor.inverted() for factor in reversed(slides)]


def generate(start, slides, finish, invert_partner=False):
    """Emit one elementary move and its literal freely reduced state at a time."""
    current = list(start)
    steps = []

    def record(move, index, word, argument=None):
        current[index] = reduce_word(word)
        step = {"move": move, "relator_index": index, "after": current[:]}
        if argument is not None:
            step["argument"] = argument
        steps.append(step)

    def change_held_representative(whisker):
        for letter in reversed(whisker):
            record("conjugate", 0, conjugate(letter, current[0]), letter)

    for factor in slides:
        assert current[0] == RELATORS[factor.relator]
        if factor.sign == -1:
            record("invert", 0, inverse(current[0]))
        change_held_representative(factor.whisker)
        assert current[0] == reduce_word(factor.expanded())
        record("right_multiply", 1, current[1] + current[0], 0)
        change_held_representative(inverse(factor.whisker))
        if factor.sign == -1:
            record("invert", 0, inverse(current[0]))
        assert current[0] == RELATORS[factor.relator]

    if invert_partner:
        record("invert", 1, inverse(current[1]))
    assert tuple(current) == finish
    return {"start": start, "end": finish, "steps": steps}


def replay_outer(ledger):
    """Replay every recorded state with CERT-E24's leftmost-pair reducer."""
    state = list(ledger["start"])
    for step in ledger["steps"]:
        move, index = step["move"], step["relator_index"]
        word = state[index]
        if move == "invert":
            word = inverse(word)
        elif move == "conjugate":
            letter = step["argument"]
            assert index == 0 and len(letter) == 1 and letter in "xXyY"
            word = conjugate(letter, word)
        else:
            assert move == "right_multiply" and index == 1 and step["argument"] == 0
            word += state[0]
        state[index] = replay_reduce(word)
        assert state == step["after"]
    assert tuple(state) == ledger["end"]


def construct_outer():
    a, b = "Xyx", "y"
    c = reduce_word(a + inverse(b))
    assert reduce_word(a * 2 + inverse(b) * 3) == R
    assert reduce_word(a * 3 + inverse(b) * 4) == H
    assert reduce_word(H + conjugate(b, inverse(R))) == c
    assert reduce_word(c + conjugate(b, c)) == reduce_word(R + b)
    assert reduce_word(inverse(R) + c + conjugate(b, c)) == b

    lift = [
        Factor("r", -1), Factor("h", 1), Factor("r", -1, b),
        Factor("h", 1, b), Factor("r", -1, b * 2),
    ]
    v = [factor for factor in lift if factor.relator == "h"]
    z = [factor for factor in lift if factor.relator == "r"]
    assert reduce_word(expand(lift)) == b
    assert reduce_word(expand(v)) == "XyyyxYYYXyyyxYYYYY"
    assert reduce_word(expand(z)) == "yyyXYYxyyyyXYYxyyyyXYYxYY"
    assert reduce_word(expand(A(v) + B(z) + ["X"])) == W
    assert reduce_word(expand(A([b]) + ["X"])) == S
    assert reduce_word(expand(B([b]) + ["X"])) == T and inverse(T) == K3[1]

    native_template = A(lift) + B(z) + ["X"]
    split = len(A(lift))
    to_w, w_from_native = erasure_slides(
        native_template, erasure_indices(native_template, "r", 0, split)
    )
    to_s, s_from_native = erasure_slides(
        native_template, erasure_indices(native_template, "r", split, len(native_template))
    )
    assert (w_from_native, s_from_native) == (W, S)
    native = generate((R, S), reversed_slides(to_s) + to_w, (R, W))

    target_template = A(v) + B(lift) + ["X"]
    split = len(A(v))
    to_w, w_from_target = erasure_slides(
        target_template, erasure_indices(target_template, "h", split, len(target_template))
    )
    to_t, t_from_target = erasure_slides(
        target_template, erasure_indices(target_template, "h", 0, split)
    )
    assert (w_from_target, t_from_target) == (W, T)
    target = generate((H, W), reversed_slides(to_w) + to_t, K3, invert_partner=True)
    for ledger in (native, target):
        replay_outer(ledger)
    return native, target


def record_json(value):
    return json.dumps(value, sort_keys=True, separators=(",", ":"))


def describe(name, ledger):
    states = [ledger["start"], *(step["after"] for step in ledger["steps"])]
    counts = Counter(step["move"] for step in ledger["steps"])
    digest = sha256(record_json(ledger).encode()).hexdigest()
    print(f"{name}: {sum(counts.values())} moves {dict(counts)}")
    print(f"  based peaks {max(sum(map(len, pair)) for pair in states)} total, "
          f"{max(len(word) for pair in states for word in pair)} single")
    print(f"  SHA-256 {digest}")


def exponents(word):
    return tuple(word.count(letter) - word.count(letter.upper()) for letter in "xy")


def determinant(pair):
    (a, b), (c, d) = map(exponents, pair)
    return a * d - b * c


def evaluate(word, multiply, identity, images):
    value = identity
    for letter in word:
        value = multiply(value, images[letter])
    return value


def cycle_type(permutation):
    unseen = set(range(len(permutation)))
    lengths = []
    while unseen:
        index, length = min(unseen), 0
        while index in unseen:
            unseen.remove(index)
            index = permutation[index]
            length += 1
        lengths.append(length)
    return tuple(sorted(lengths))


def permutation_product(p, q):
    return tuple(p[index] for index in q)


def permutation_inverse(p):
    return tuple(p.index(index) for index in range(len(p)))


def search_permutations():
    for degree in range(1, 7):
        identity = tuple(range(degree))
        all_permutations = list(permutations(identity))
        representatives = {}
        for p in all_permutations:
            representatives.setdefault(cycle_type(p), p)
        tested = killed = 0
        for p, q in product(representatives.values(), all_permutations):
            tested += 1
            images = {"x": p, "y": q, "X": permutation_inverse(p), "Y": permutation_inverse(q)}
            if evaluate(W, permutation_product, identity, images) != identity:
                continue
            killed += 1
            r, h = (evaluate(word, permutation_product, identity, images) for word in (R, H))
            if cycle_type(r) != cycle_type(h):
                print(f"S_{degree}: separated at pair {tested}, kill {killed}: {p=}, {q=}, {r=}, {h=}")
                return True
        print(f"S_{degree}: {tested} pairs, {killed} kill w, equal cycle types")
    return False


def search_sl2():
    for prime in (2, 3, 5, 7, 11, 13, 17, 19, 23):
        def multiply(left, right):
            a, b, c, d = left
            e, f, g, h = right
            return ((a * e + b * g) % prime, (a * f + b * h) % prime,
                    (c * e + d * g) % prime, (c * f + d * h) % prime)

        def inverse_matrix(matrix):
            a, b, c, d = matrix
            return d, -b % prime, -c % prime, a

        def trace(matrix):
            return (matrix[0] + matrix[3]) % prime

        matrices = [
            (a, b, c, d) for a, b, c, d in product(range(prime), repeat=4)
            if (a * d - b * c) % prime == 1
        ]
        assert len(matrices) == prime * (prime ** 2 - 1)
        minus_identity = (prime - 1, 0, 0, prime - 1)
        companions = [(0, prime - 1, 1, t) for t in range(prime)]
        representatives = list(dict.fromkeys([I2, minus_identity, *companions]))
        tested = killed = 0
        for x, y in product(representatives, matrices):
            if tested == 100_000:
                break
            tested += 1
            images = {"x": x, "y": y, "X": inverse_matrix(x), "Y": inverse_matrix(y)}
            if evaluate(W, multiply, I2, images) != I2:
                continue
            killed += 1
            r, h = (evaluate(word, multiply, I2, images) for word in (R, H))
            if trace(r) != trace(h):
                for a, b, c, d in (x, y, r, h):
                    assert (a * d - b * c) % prime == 1
                assert trace(r) == trace(inverse_matrix(r))
                assert trace(h) == trace(inverse_matrix(h))
                print(f"SL2(F_{prime}): separated at pair {tested}, kill {killed}: "
                      f"{x=}, {y=}, {r=}, {h=}, traces {(trace(r), trace(h))}")
                return True
        print(f"SL2(F_{prime}): {tested} pairs, {killed} kill w, equal traces")
    return False


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--ledgers", type=Path, help="write the three literal ledgers as JSON")
    options = parser.parse_args()
    native, target = construct_outer()
    receipt_path = CERT_NUMERICS / "e23_k3_control_receipt.json"
    receipt_bytes = receipt_path.read_bytes()
    receipt = json.loads(receipt_bytes)
    suffix = receipt["elementary_k3_to_ak"]
    assert tuple(suffix["start"]) == K3 and tuple(suffix["end"]) == AK
    replay_based(suffix, receipt["ak_to_seed_canonical_path"])
    assert len(suffix["steps"]) == 47
    print(f"w ({len(W)} letters): {W}")
    assert exponents(W) == (-1, 6)
    assert [determinant(pair) for pair in ((R, S), (R, W), (H, W), (H, T), K3, AK)] == [
        -1, -1, -1, -1, 1, -1
    ]
    describe("P1 to (r,w)", native)
    describe("(h,w) to K3", target)
    print(f"K3 to AK(3): 47 moves from receipt SHA-256 {sha256(receipt_bytes).hexdigest()}")
    if options.ledgers:
        ledgers = {"native": native, "target": target, "suffix": suffix}
        options.ledgers.write_text(record_json(ledgers) + "\n")
    if not (search_permutations() or search_sl2()):
        raise RuntimeError("bounded search gave no distinguishing witness")


if __name__ == "__main__":
    main()
