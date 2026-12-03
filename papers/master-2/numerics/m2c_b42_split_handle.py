"""Reconstruct the B42 split-handle slide words from the native seven slots.

Run with python3 -B. Uppercase letters are inverses. The resulting based
words specify handle-slide homotopy classes, including signs and order.
"""
import json
import re
from pathlib import Path


def reduce_word(word):
    stack = []
    for letter in word:
        if stack and stack[-1] == letter.swapcase():
            stack.pop()
        else:
            stack.append(letter)
    return "".join(stack)


def inverse(word):
    return word[::-1].swapcase()


def power(letter, exponent):
    return (letter if exponent >= 0 else inverse(letter)) * abs(exponent)


def conjugate(path, word):
    return reduce_word(path + word + inverse(path))


def read_relators():
    path = (Path(__file__).resolve().parents[2] / "investigations-2" /
            "05_certificates" / "numerics" / "e06_handles.json")
    handles = json.loads(path.read_text())["two_handles"]
    return ["".join(power(name, sign) for name, sign, *_ in h["slots"])
            for h in handles]


def leftmost_pinch(word):
    # Every gap between consecutive opposite stable letters. Lookahead
    # retains overlapping gaps, including a stable letter shared by two.
    for match in re.finditer(r"(?=([yY])([xX]*)([yY]))", word):
        start, run, end = match.groups()
        if start == end:
            continue
        exponent = run.count("x") - run.count("X")
        divisor, replacement = (2, 3) if start == "y" else (3, 2)
        quotient, remainder = divmod(exponent, divisor)
        if remainder == 0:
            return match.start(), start, len(run) + 2, quotient, replacement
    raise ValueError("Discrepancy has nontrivial HNN normal form")


def make_certificate():
    r1, r2 = read_relators()
    assert (r1, r2) == ("XyyxYYY", "XyxxYXX")
    front = [("X" * 24 + "yy", -1), ("X" * 24 + "yy" + "X" * 9, 1),
             ("X" * 24, -1)]
    first_product = reduce_word("".join(conjugate(p, power(r1, s)) for p, s in front))
    discrepancy = reduce_word(inverse(first_product) + "y")
    factors = []
    pinches = []
    while discrepancy:
        i, start, length, quotient, replacement = leftmost_pinch(discrepancy)
        prefix = discrepancy[:i]
        suffix = discrepancy[i + length:]
        next_word = reduce_word(prefix + power("x", replacement * quotient) + suffix)
        # g b^-1 is conjugate to r2 (upward) or r2^-1 (downward).
        # g^j b^-j is the product of b^k (g b^-1)^sign(j) b^-k.
        indices = range(quotient) if quotient > 0 else range(-1, quotient - 1, -1)
        base = "x" if start == "y" else "Yx"
        sign = (1 if start == "y" else -1) * (1 if quotient > 0 else -1)
        local = [(reduce_word(prefix + power("x", replacement * k) + base), sign)
                 for k in indices]
        product = "".join(conjugate(p, power(r2, s)) for p, s in local)
        assert reduce_word(product + next_word) == discrepancy
        factors.extend(local)
        pinches.append([start, quotient])
        discrepancy = next_word
    result = reduce_word(first_product + "".join(conjugate(p, power(r2, s))
                                                  for p, s in factors))
    assert result == "y"
    return {"source": "CERT E06 outward minus n=2", "relators": [r1, r2],
            "convention": "front entries [path,sign] give path r_i^sign path^-1",
            "r1_slides": front, "r2_slides": factors,
            "pinches": pinches, "slide_counts": [len(front), len(factors)],
            "final_reduced_word": result}


if __name__ == "__main__":
    print(json.dumps(make_certificate(), indent=2))
