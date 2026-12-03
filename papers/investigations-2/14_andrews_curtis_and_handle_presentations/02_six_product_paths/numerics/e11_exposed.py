"""ACS-E11a: formal cuff pairings with every endpoint occurrence exposed."""

import json
from collections import Counter, defaultdict
from itertools import permutations

from e01_rows import LABELS, TERMINALS, sign_string
from e06_pants_weights import (
    affine_weights,
    minimum_cost,
    passes_word_filters,
    row_schedules,
)


def make_pants(order, signs, weights):
    live = [-2, -1]
    pants = []
    for step, (label, sign, weight) in enumerate(zip(order, signs, weights)):
        slot = LABELS.index(label)
        old, donor = live[slot], live[1 - slot]
        orientation = 1 if weight > 0 else -1
        boundary = ((step, orientation), (old, -orientation), (donor, -sign * orientation))
        pants.extend([boundary] * abs(weight))
        live[slot] = step
    return pants, tuple(live)


def collect_cuffs(pants, final, mask):
    endpoints = {-2: ("H", 1), -1: ("U", 1),
                 final[0]: ("H", mask[0]), final[1]: ("V", mask[1])}
    exposed = [[] for _ in pants]
    interior = defaultdict(list)
    for i, boundary in enumerate(pants):
        for j, (symbol, orientation) in enumerate(boundary):
            if symbol in endpoints:
                label, sign = endpoints[symbol]
                exposed[i].append(sign_string((orientation * sign,)) + label)
            else:
                interior[symbol, orientation].append((i, j))
    pairs = []
    for symbol in sorted(set(range(6)) - set(final)):
        plus, minus = interior[symbol, 1], interior[symbol, -1]
        assert len(plus) == len(minus)
        pairs.append((plus, minus))
    return exposed, pairs


def match_cuffs(groups, counts, matching=()):
    counts["pairing_nodes"] += 1
    if counts["pairing_nodes"] > 1_000_000:
        raise RuntimeError("Pairing node cap")
    if not groups:
        counts["complete_pairings"] += 1
        if counts["complete_pairings"] > 50_000:
            raise RuntimeError("Complete pairing cap")
        yield matching
        return
    plus, minus = groups[0]
    for targets in permutations(minus):
        yield from match_cuffs(groups[1:], counts, matching + tuple(zip(plus, targets)))


def reverse(boundary):
    return tuple(sorted(("-" if label[0] == "+" else "+") + label[1] for label in boundary))


def components(exposed, matching):
    parent = list(range(len(exposed)))

    def root(pants):
        while parent[pants] != pants:
            pants = parent[pants]
        return pants

    for (i, _), (j, _) in matching:
        parent[root(i)] = root(j)
    parts = defaultdict(list)
    for i in range(len(exposed)):
        parts[root(i)].append(i)
    for members in parts.values():
        boundary = tuple(sorted(label for i in members for label in exposed[i]))
        twice_genus = 2 + len(members) - len(boundary)
        assert twice_genus >= 0 and twice_genus % 2 == 0
        charge = Counter()
        for sign, label in boundary:
            charge["H" if label == "H" else "U,V"] += 1 if sign == "+" else -1
        assert not any(charge.values())
        yield (twice_genus // 2, min(boundary, reverse(boundary))), members


def main():
    counts = Counter()
    inventory = defaultdict(set)
    examples = {}
    for order, signs, mask in row_schedules(TERMINALS[1, 1]):
        if not passes_word_filters(order):
            continue
        forms = affine_weights(order, signs, mask)
        minimum, _, _, _ = minimum_cost(forms)
        if minimum < 3:
            continue
        counts["rows"] += 1
        row = (order, sign_string(signs), sign_string(mask))
        for t in (-1, 0, 1):
            counts["tested_weights"] += 1
            weights = [a * t + b for a, b in forms]
            if not 1 <= sum(map(abs, weights)) <= 4:
                continue
            counts["used_weights"] += 1
            pants, final = make_pants(order, signs, weights)
            exposed, groups = collect_cuffs(pants, final, mask)
            for matching in match_cuffs(groups, counts):
                for key, members in components(exposed, matching):
                    counts["components"] += 1
                    if not key[1]:
                        counts["closed_components"] += 1
                        continue
                    inventory[key].add(row)
                    examples.setdefault(key, (row, t, weights, matching, members))

    assert counts["rows"] == 42 and counts["tested_weights"] == 126
    result = {
        "counts": dict(sorted(counts.items())),
        "components": [
            {"genus": g, "boundary": boundary, "rows": sorted(rows),
             "example": examples[g, boundary]}
            for (g, boundary), rows in sorted(inventory.items())
        ],
    }
    print(json.dumps(result, separators=(",", ":")))


if __name__ == "__main__":
    main()
