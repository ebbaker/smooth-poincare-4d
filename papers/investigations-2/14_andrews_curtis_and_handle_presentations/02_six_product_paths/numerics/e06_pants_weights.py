"""CERT-E06: exact affine pants weights on the 82 ACS-E01 schedules."""

from collections import Counter
from fractions import Fraction

from e01_rows import DEPTH, LABELS, SIGNS, TERMINALS, sign_string


def row_schedules(rows, order="", signs=()):
    """Visit the full signed depth-six tree before applying the E01 filters."""
    if len(order) == DEPTH:
        for mask, terminal in TERMINALS.items():
            if rows == terminal:
                yield order, signs, mask
        return

    for slot, label in enumerate(LABELS):
        for sign in SIGNS:
            next_rows = list(rows)
            next_rows[slot] = tuple(
                entry + sign * multiplier
                for entry, multiplier in zip(rows[slot], rows[1 - slot])
            )
            yield from row_schedules(tuple(next_rows), order + label, signs + (sign,))


def passes_word_filters(order):
    return order.count("A") in (3, 4) and "AAAA" not in order


def add_scaled(left, sign, right):
    return tuple(a + sign * b for a, b in zip(left, right))


def affine_weights(order, signs, mask):
    alpha, beta = mask
    coefficients = [(1, 0), (0, beta)]
    weights = []
    for label, sign in reversed(tuple(zip(order, signs))):
        slot = LABELS.index(label)
        weight = coefficients[slot]
        weights.append(weight)
        other = 1 - slot
        coefficients[other] = add_scaled(coefficients[other], sign, weight)

    assert coefficients == [(alpha, 0), (0, 1)]
    return weights[::-1]


def check_formal_boundary(order, signs, mask, weights):
    """Sum six formal boundary vectors and check every independent symbol."""
    initial = (-2, -1)
    live_symbols = list(initial)
    boundary = dict.fromkeys(range(-2, DEPTH), (0, 0))
    for step, (label, sign, weight) in enumerate(zip(order, signs, weights)):
        slot = LABELS.index(label)
        old, multiplier = live_symbols[slot], live_symbols[1 - slot]
        for symbol, factor in ((step, 1), (old, -1), (multiplier, -sign)):
            boundary[symbol] = add_scaled(boundary[symbol], factor, weight)
        live_symbols[slot] = step

    alpha, beta = mask
    expected = dict.fromkeys(boundary, (0, 0))
    expected.update({initial[0]: (-alpha, 0), initial[1]: (0, -1)})
    expected.update({live_symbols[0]: (1, 0), live_symbols[1]: (0, beta)})
    assert boundary == expected


def minimum_cost(weights):
    candidates = {Fraction(0)}
    candidates.update(Fraction(-b, a) for a, b in weights if a)
    values = {t: sum(abs(a * t + b) for a, b in weights) for t in candidates}
    cost = min(values.values())
    minimizers = sorted(t for t, value in values.items() if value == cost)
    return cost, minimizers[0], minimizers[-1], len(candidates)


def main():
    passing = list(row_schedules(TERMINALS[1, 1]))
    assert len(passing) == 260
    survivors = sorted(row for row in passing if passes_word_filters(row[0]))
    assert Counter(mask for _, _, mask in survivors) == {(1, 1): 72, (-1, -1): 10}

    evaluations = 0
    costs = Counter()
    for order, signs, mask in survivors:
        weights = affine_weights(order, signs, mask)
        check_formal_boundary(order, signs, mask, weights)
        cost, low, high, tested = minimum_cost(weights)
        costs[order, mask, cost] += 1
        evaluations += tested
        forms = " ".join(f"({a},{b})" for a, b in weights)
        print(order, sign_string(signs), sign_string(mask), cost, f"[{low},{high}]", forms)

    assert evaluations <= 82 * 7
    print(f"Evaluated {evaluations} parameter values over {len(survivors)} schedules.")
    for (order, mask, cost), count in sorted(costs.items()):
        print(order, sign_string(mask), cost, count)


if __name__ == "__main__":
    main()
