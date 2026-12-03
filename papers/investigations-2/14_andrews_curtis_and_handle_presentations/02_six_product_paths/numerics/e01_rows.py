"""ACS-E01: enumerate signed depth-six row schedules from the identity."""

from collections import Counter, defaultdict
from itertools import product


DEPTH = 6
LABELS = ("A", "B")
SIGNS = (1, -1)
TERMINALS = {
    (alpha, beta): ((alpha, 0), (0, beta))
    for alpha, beta in product(SIGNS, repeat=2)
}


def sign_string(signs):
    return "".join("+" if sign == 1 else "-" for sign in signs)


def main():
    visits = Counter()
    checks = 0
    passing = defaultdict(list)

    def visit(rows, order, signs):
        nonlocal checks
        visits[len(order)] += 1
        if len(order) == DEPTH:
            for mask, terminal in TERMINALS.items():
                checks += 1
                if rows == terminal:
                    passing[order, mask].append(signs)
            return

        for updated, label in enumerate(LABELS):
            other = 1 - updated
            for sign in SIGNS:
                next_rows = list(rows)
                next_rows[updated] = tuple(
                    entry + sign * multiplier
                    for entry, multiplier in zip(rows[updated], rows[other])
                )
                visit(tuple(next_rows), order + label, signs + (sign,))

    visit(TERMINALS[1, 1], "", ())
    assert visits == {depth: 4**depth for depth in range(DEPTH + 1)}
    assert checks == 4 ** (DEPTH + 1)

    print(f"Visits by depth: {', '.join(str(visits[d]) for d in range(DEPTH + 1))}")
    print(f"Prefix nodes (root and leaves included): {visits.total()}")
    print(f"Leaf/mask comparisons: {checks}")
    print()
    print("Order A-count Terminal Count Chronological multiplier signs")
    totals = Counter()
    for (order, mask), assignments in sorted(passing.items()):
        a_count = order.count("A")
        totals[a_count, mask] += len(assignments)
        print(
            order,
            a_count,
            sign_string(mask),
            len(assignments),
            " ".join(sign_string(signs) for signs in assignments),
        )

    print()
    print("A-count ++ +- -+ -- Total")
    for a_count in range(DEPTH + 1):
        counts = [totals[a_count, mask] for mask in TERMINALS]
        print(a_count, *counts, sum(counts))
    mask_counts = [
        sum(totals[a_count, mask] for a_count in range(DEPTH + 1))
        for mask in TERMINALS
    ]
    print("Total", *mask_counts, totals.total())


if __name__ == "__main__":
    main()
