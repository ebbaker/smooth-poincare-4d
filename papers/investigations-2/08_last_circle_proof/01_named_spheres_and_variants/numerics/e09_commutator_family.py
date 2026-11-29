"""Exact witness sieve for NSV-E09, with all calculations over finite groups."""

import argparse
from functools import partial
from itertools import permutations, product
from math import lcm

from e01_k3_trace import (IDENTITY, determinant, inverse, multiply,
                          representatives, trace, word_value)


PRIMES = (2, 3, 5, 7, 11, 13, 17, 19)
DEGREES = range(2, 7)
CAP = 100_000
R = "XyyxYYY"
H = "XyyyxYYYY"


def invert_word(word):
    return word[::-1].swapcase()


def conjugate_word(by, word):
    return by + word + invert_word(by)


def reduced(word):
    stack = []
    for letter in word:
        if stack and letter.swapcase() == stack[-1]:
            stack.pop()
        else:
            stack.append(letter)
    return "".join(stack)


V = H + conjugate_word("y", H)
Z = "".join(conjugate_word("y" * j, invert_word(R)) for j in range(3))
W = reduced(invert_word(V) + "xx" + V + "XX" + Z + "XX" + Z + "xxX")
COMMUTATOR = R + H + invert_word(R) + invert_word(H)


def sl2(p):
    for a, c in product(range(p), repeat=2):
        if a:
            a_inverse = pow(a, -1, p)
            for b in range(p):
                yield a, b, c, (1 + b * c) * a_inverse % p
        elif c:
            b = -pow(c, -1, p) % p
            for d in range(p):
                yield a, b, c, d


def second_representatives(first, elements, mul, inv):
    """Orbit representatives for conjugation by powers of first."""
    unseen = set(elements)
    first_inverse = inv(first)
    for second in elements:
        if second not in unseen:
            continue
        current = second
        while current in unseen:
            unseen.remove(current)
            current = mul(first, mul(current, first_inverse))
        assert current == second
        yield second


def conjugate(by, element, mul, inv):
    return mul(by, mul(element, inv(by)))


def witness_power(w, commutator, identity, mul, inv):
    """Return (order, exponent) when w times the commutator power is 1."""
    target = inv(w)
    exponent = 0 if target == identity else None
    current = commutator
    order = 1
    while current != identity:
        if current == target:
            exponent = order
        current = mul(current, commutator)
        order += 1
    if exponent is None:
        return None
    return order, exponent


def patched_word_value(x, y, r, h, mul, inv):
    v = mul(h, conjugate(y, h, mul, inv))
    r_inverse = inv(r)
    y_squared = mul(y, y)
    z = mul(mul(r_inverse, conjugate(y, r_inverse, mul, inv)),
            conjugate(y_squared, r_inverse, mul, inv))
    x_squared = mul(x, x)
    x_inverse_squared = inv(x_squared)
    left = mul(conjugate(inv(v), x_squared, mul, inv), x_inverse_squared)
    right = mul(mul(z, mul(x_inverse_squared, z)), x_squared)
    return mul(mul(left, right), inv(x))


def sieve_pairs(first_choices, second_choices, word_eval, identity, mul, inv, signature):
    tested = 0
    separate = 0
    witnesses = {}
    for x in first_choices:
        for y in second_representatives(x, second_choices, mul, inv):
            tested += 1
            assert tested <= CAP
            r, h = word_eval(R, x, y), word_eval(H, x, y)
            invariant_r, invariant_h = signature(r), signature(h)
            if invariant_r == invariant_h:
                continue
            separate += 1
            w = patched_word_value(x, y, r, h, mul, inv)
            commutator = mul(conjugate(r, h, mul, inv), inv(h))
            residue = witness_power(w, commutator, identity, mul, inv)
            if residue is None:
                continue
            assert word_eval(W, x, y) == w
            assert word_eval(COMMUTATOR, x, y) == commutator
            witness = x, y, invariant_r, invariant_h, w, commutator
            witnesses.setdefault(residue, []).append(witness)
    return tested, separate, witnesses


def matrix_sieve(p):
    elements = tuple(sl2(p))
    assert len(set(elements)) == p * (p * p - 1)
    assert all(determinant(element, p) == 1 for element in elements)
    return sieve_pairs(representatives(p), elements, partial(word_value, p=p), IDENTITY,
                       partial(multiply, p=p), partial(inverse, p=p), partial(trace, p=p))


def permutation_multiply(first, second):
    return tuple(first[j] for j in second)


def permutation_inverse(element):
    result = [0] * len(element)
    for i, j in enumerate(element):
        result[j] = i
    return tuple(result)


def cycle_type(element):
    unseen = set(range(len(element)))
    lengths = []
    while unseen:
        first = min(unseen)
        current = first
        length = 0
        while current in unseen:
            unseen.remove(current)
            length += 1
            current = element[current]
        lengths.append(length)
    return tuple(sorted(lengths))


def permutation_word_value(word, x, y):
    letters = {"x": x, "y": y, "X": permutation_inverse(x), "Y": permutation_inverse(y)}
    result = tuple(range(len(x)))
    for letter in word:
        result = permutation_multiply(result, letters[letter])
    return result


def permutation_sieve(degree):
    elements = tuple(permutations(range(degree)))
    cycle_representatives = {}
    for element in elements:
        cycle_representatives.setdefault(cycle_type(element), element)
    return sieve_pairs(cycle_representatives.values(), elements, permutation_word_value,
                       tuple(range(degree)), permutation_multiply, permutation_inverse, cycle_type)


def summarize(source, stats, all_witnesses, list_all):
    tested, separate, witnesses = stats
    accepted = sum(len(group) for group in witnesses.values())
    print(f"{source}: {tested} tested, {separate} separated, {accepted} accepted")
    print("  Orders and residues:", sorted(witnesses))
    for residue, group in sorted(witnesses.items()):
        all_witnesses.setdefault(residue, (source, group[0]))
        if list_all:
            for witness in group:
                print(f"  {residue}: {witness}")


def check_e08():
    p = 11
    x, y = (0, 10, 1, 10), (0, 2, 5, 9)
    assert determinant(x, p) == determinant(y, p) == 1
    r = word_value(R, x, y, p)
    h = word_value(H, x, y, p)
    assert r == (8, 6, 4, 10) and h == (0, 6, 9, 5)
    assert trace(r, p) == 7 and trace(h, p) == 5
    w = word_value(W, x, y, p)
    commutator = word_value(COMMUTATOR, x, y, p)
    assert w == IDENTITY and commutator == (2, 7, 0, 6)
    assert witness_power(w, commutator, IDENTITY, partial(multiply, p=p),
                         partial(inverse, p=p)) == (10, 0)
    assert word_value(W + COMMUTATOR, x, y, p) == commutator != IDENTITY
    print("E08 control: witness at k ≡ 0 mod 10, evaluation at k=1 equals its nonidentity C")


def check_cover(witnesses):
    compressed = {7: {1, 2, 6}, 9: {0, 1, 7, 8}, 10: {0, 5, 7},
                  11: {9}, 19: {4}}
    period = lcm(*compressed)
    raw_period = lcm(period, *(order for order, _ in witnesses))
    survivors = [k for k in range(period)
                 if all(k % modulus not in residues for modulus, residues in compressed.items())]
    survivor_set = set(survivors)
    for k in range(raw_period):
        covered = any(k % order == exponent for order, exponent in witnesses)
        assert covered == (k % period not in survivor_set)
    assert period == 131_670 and len(survivors) == 25_200 and survivors[0] == 3
    prospective = reduced(W + COMMUTATOR * survivors[0])
    print(f"Complement: {len(survivors)} per {period}, first k={survivors[0]}, "
          f"prospective word length={len(prospective)}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--all", action="store_true", help="list each accepted pair")
    args = parser.parse_args()
    print(f"W={W}; length={len(W)}")
    check_e08()
    all_witnesses = {}
    for p in PRIMES:
        summarize(f"F{p}", matrix_sieve(p), all_witnesses, args.all)
    for degree in DEGREES:
        summarize(f"S{degree}", permutation_sieve(degree), all_witnesses, args.all)
    for (order, exponent), witness in sorted(all_witnesses.items()):
        print(f"{exponent} mod {order}: {witness}")
    check_cover(all_witnesses)


if __name__ == "__main__":
    main()
