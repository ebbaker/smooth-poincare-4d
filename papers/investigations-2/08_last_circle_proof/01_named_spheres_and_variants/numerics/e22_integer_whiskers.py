"""NSV-E22: exact finite-image sieve for the fixed-basis integer whiskers."""

from functools import partial
from itertools import permutations
from math import lcm

from e01_k3_trace import IDENTITY, inverse, multiply, representatives, trace, word_value
from e09_commutator_family import (
    conjugate_word,
    cycle_type,
    invert_word,
    permutation_inverse,
    permutation_multiply,
    permutation_word_value,
    second_representatives,
    sl2,
)


PRIMES = (2, 3, 5, 7, 11, 13, 17, 19)
R = "XyyxYYY"
H = "XyyyxYYYY"
V = H + conjugate_word("y", H)
Z = "".join(conjugate_word("y" * k, invert_word(R)) for k in range(3))
A = invert_word(V) + "xx" + V + "XX"
T = Z + "XX" + Z + "x"


def middle_word(j):
    whisker = Z * j if j >= 0 else invert_word(Z) * (-j)
    return A + conjugate_word(whisker, T)


def conjugation_orbit(z, t, mul, inv):
    """List the orbit from index zero up to the exact first return."""
    z_inverse = inv(z)
    orbit = [t]
    current = mul(mul(z, t), z_inverse)
    while current != t:
        orbit.append(current)
        current = mul(mul(z, current), z_inverse)
    return orbit


def matrix_sieve(p):
    elements = tuple(sl2(p))
    assert len(set(elements)) == p * (p * p - 1)
    mul, inv = partial(multiply, p=p), partial(inverse, p=p)
    signed_classes = {}

    def equal_trace_separates(r, h):
        if r == h or r == inv(h):
            return False
        if h not in signed_classes:
            orbit = {mul(mul(g, h), inv(g)) for g in elements}
            signed_classes[h] = orbit | {inv(value) for value in orbit}
        return r not in signed_classes[h]

    return sieve(elements, representatives(p), partial(word_value, p=p), mul, inv,
                 partial(trace, p=p), equal_trace_separates, IDENTITY)


def permutation_sieve(n):
    elements = tuple(permutations(range(n)))
    choices = {}
    for element in elements:
        choices.setdefault(cycle_type(element), element)
    return sieve(elements, choices.values(), permutation_word_value,
                 permutation_multiply, permutation_inverse, cycle_type,
                 lambda r, h: False, tuple(range(n)))


def sieve(elements, x_choices, evaluate, mul, inv, signature, same_signature_separates,
          identity):
    tested = distinct = accepted = same_signature_accepted = 0
    witnesses = {}
    for x in x_choices:
        for y in second_representatives(x, elements, mul, inv):
            tested += 1
            r, h = evaluate(R, x, y), evaluate(H, x, y)
            signatures = signature(r), signature(h)
            separates = signatures[0] != signatures[1]
            distinct += separates
            a, t = evaluate(A, x, y), evaluate(T, x, y)
            target = inv(a)
            if signature(t) != signature(target):
                continue
            z = evaluate(Z, x, y)
            orbit = conjugation_orbit(z, t, mul, inv)
            if target not in orbit:
                continue
            if not separates and not same_signature_separates(r, h):
                continue
            accepted += 1
            same_signature_accepted += not separates
            period, residue = len(orbit), orbit.index(target)
            assert evaluate(middle_word(residue), x, y) == identity
            assert evaluate(middle_word(residue - period), x, y) == identity
            witnesses.setdefault((period, residue), (x, y, signatures, z, a, t))
    return tested, distinct, accepted, same_signature_accepted, witnesses


def report(label, result, witnesses):
    tested, distinct, accepted, same_signature_accepted, local = result
    print(f"{label}: {tested} pairs, {distinct} unequal signatures, {accepted} accepted "
          f"({same_signature_accepted} with equal signatures)")
    print(f"  (period, residue): {sorted(local)}")
    for key, witness in local.items():
        witnesses.setdefault(key, (label, *witness))


def verify_cover(witnesses):
    expected = {
        (3, 0), (3, 1), (5, 1), (6, 2), (9, 1), (9, 2), (9, 4), (9, 5), (9, 7),
        (11, 0), (19, 4), (19, 10), (19, 18),
    }
    assert witnesses.keys() == expected
    modulus = lcm(*(period for period, _ in witnesses))
    survivors = []
    for j in range(modulus):
        survives = j % 18 == 17 and j % 5 != 1 and j % 11 != 0 and j % 19 not in {4, 10, 18}
        for index in (j, j - modulus):
            covered = any(index % period == residue for period, residue in witnesses)
            assert covered == (not survives)
        if survives:
            survivors.append(j)
    assert modulus == 18_810 and len(survivors) == 640 and survivors[0] == 17
    assert survivors[-1] - modulus == -37
    print(f"Modulus {modulus}: {modulus - len(survivors)} covered, {len(survivors)} survivors")
    print(f"First nonnegative survivor {survivors[0]}; last negative survivor {survivors[-1] - modulus}")


def main():
    witnesses = {}
    for p in PRIMES:
        report(f"F{p}", matrix_sieve(p), witnesses)
    for n in range(2, 7):
        report(f"S{n}", permutation_sieve(n), witnesses)
    for congruence, witness in sorted(witnesses.items()):
        print(f"{congruence}: {witness}")
    verify_cover(witnesses)


if __name__ == "__main__":
    main()
