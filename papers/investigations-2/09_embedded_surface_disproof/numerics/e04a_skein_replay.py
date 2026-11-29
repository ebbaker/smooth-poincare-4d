"""Recompute the E04a unreduced Euler polynomial by matching contraction."""

from collections import Counter
from functools import cache
from hashlib import sha256
import json
from math import comb
from pathlib import Path
import re


TREFOIL = [(1, 4, 2, 5), (3, 6, 4, 1), (5, 2, 6, 3)]
STEVEDORE = [
    (1, 4, 2, 5), (7, 10, 8, 11), (3, 9, 4, 8),
    (9, 3, 10, 2), (5, 12, 6, 1), (11, 6, 12, 7),
]
K11N42 = [
    (4, 2, 5, 1), (8, 4, 9, 3), (12, 5, 13, 6), (2, 8, 3, 7),
    (9, 18, 10, 19), (11, 21, 12, 20), (6, 13, 7, 14),
    (15, 10, 16, 11), (17, 22, 18, 1), (19, 15, 20, 14), (21, 16, 22, 17),
]
SMOOTHINGS = (((0, 1), (2, 3)), ((0, 3), (1, 2)))


def signs(pd):
    labels = 2 * len(pd)
    values = []
    for a, b, c, d in pd:
        assert c == a % labels + 1
        if b == d % labels + 1:
            values.append(1)
        else:
            assert d == b % labels + 1
            values.append(-1)
    return values


def mirror(pd):
    return [
        (d, a, b, c) if sign == 1 else (b, c, d, a)
        for (a, b, c, d), sign in zip(pd, signs(pd))
    ]


def reverse(pd):
    limit = 2 * len(pd) + 1
    return [tuple(limit - x for x in (c, d, a, b)) for a, b, c, d in pd]


def edge_matching(pd):
    """Pair the two distinct ports carrying each edge label."""
    darts_by_label = {}
    for dart, label in enumerate(x for row in pd for x in row):
        darts_by_label.setdefault(label, []).append(dart)
    mates = [-1] * (4 * len(pd))
    assert sorted(darts_by_label) == list(range(1, 2 * len(pd) + 1))
    for a, b in darts_by_label.values():
        mates[a] = b
        mates[b] = a
    return tuple(mates)


def contract(mates, smoothing):
    """Eliminate one vertex, recording any closed circles in the process."""
    mates = list(mates)
    circles = 0
    for a, b in SMOOTHINGS[smoothing]:
        p, q = mates[a], mates[b]
        if p == b:
            circles += 1
        else:
            mates[p], mates[q] = q, p
    assert all(x >= 4 for x in mates[4:])
    return tuple(x - 4 for x in mates[4:]), circles


@cache
def bracket(mates):
    """Use F = F_0 - q F_1 and one q + q^-1 factor per closed circle."""
    if not mates:
        return ((0, 1),)
    result = Counter()
    for smoothing in (0, 1):
        smaller, circles = contract(mates, smoothing)
        for exponent, coefficient in bracket(smaller):
            for plus in range(circles + 1):
                degree = exponent + smoothing + 2 * plus - circles
                result[degree] += (-1) ** smoothing * comb(circles, plus) * coefficient
    return tuple(sorted((k, v) for k, v in result.items() if v))


def circle_count(mates, smoothing):
    count = 0
    while mates:
        mates, closed = contract(mates, smoothing)
        count += closed
    return count


def summarize(pd):
    if not pd:
        return {"writhe": 0, "state_circles": [1, 1],
                "chain_bounds": [-1, 1], "euler": {-1: 1, 1: 1}}
    local_signs = signs(pd)
    negative = local_signs.count(-1)
    shift = len(pd) - 3 * negative
    mates = edge_matching(pd)
    a = circle_count(mates, 0)
    b = circle_count(mates, 1)
    return {
        "writhe": sum(local_signs),
        "state_circles": [a, b],
        "chain_bounds": [shift - a, shift + len(pd) + b],
        "euler": {k + shift: (-1) ** negative * v for k, v in bracket(mates)},
    }


def determinant_from_euler(euler):
    """Evaluate the reduced polynomial at q=i after cancelling q+q^-1."""
    assert all(k % 2 for k in euler)
    phase = {k: (-1 if ((k - 1) // 2) % 2 else 1) for k in euler}
    assert sum(phase[k] * v for k, v in euler.items()) == 0
    numerator = sum(phase[k] * k * v for k, v in euler.items())
    assert numerator % 2 == 0
    return abs(numerator) // 2


def main():
    branch = Path(__file__).resolve().parents[2]
    source = branch / "07_counterexample_tests/01_examples/notes/E08_SIGNED_INPUT.md"
    pd = json.loads(re.search(r"```json\n([^\n]+)", source.read_text())[1])
    canonical = json.dumps(pd, separators=(",", ":")).encode("ascii")
    assert sha256(canonical).hexdigest() == (
        "f8102835b2008bc535970e1ac34a868333d2ce338bed21b364bc0ac1c13e5348"
    )
    result = {}
    controls = [
        ("unknot", [], 1), ("atlas trefoil", TREFOIL, 3), ("atlas 6_1", STEVEDORE, 9),
        ("E08 target", pd, 1), ("atlas K11n42", K11N42, 1),
    ]
    for name, diagram, expected_det in controls:
        original = summarize(diagram)
        reflected = summarize(mirror(diagram))
        assert summarize(reverse(diagram)) == original
        assert summarize(reverse(mirror(diagram))) == reflected
        assert reflected["euler"] == {-k: v for k, v in original["euler"].items()}
        determinant = determinant_from_euler(original["euler"])
        assert determinant == determinant_from_euler(reflected["euler"]) == expected_det
        result[name] = {"determinant": determinant, "literal": original, "mirror": reflected}

    assert result["unknot"]["literal"]["euler"] == {-1: 1, 1: 1}
    assert result["atlas trefoil"]["mirror"]["euler"] == {1: 1, 3: 1, 5: 1, 9: -1}
    assert result["E08 target"]["literal"]["euler"][-13] != 0
    assert result["E08 target"]["literal"]["euler"][13] != 0
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
