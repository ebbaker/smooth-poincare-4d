"""CERT E36 exact two-factor tests in C3*C2 and C3*C4."""

import argparse
from collections import Counter
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import platform
from time import monotonic

from e27_ledger_replay import AK, NATIVE, exponent_matrix, replay
from e34_terminal_quotient import (
    HERE, OPERATIONS, PROJECTIONS, SOURCE, evaluate_projection, invert_matrix,
    invert_syllables, orient_and_lift, read_pinned, reduce_syllables, signed_order,
)

WORD_CAP = 15_000
TIME_CAP = 600
PLACEMENT_CAP = 2_000_000
TAG_CAP = 2048


class Limit(Exception):
    """A frozen resource bound interrupted an unfinished test."""


class Budget:
    def __init__(self):
        self.started = monotonic()
        self.placements = Counter()

    def check_time(self):
        if monotonic() - self.started >= TIME_CAP:
            raise Limit("time_cap")

    def placement(self, lane):
        self.check_time()
        if sum(self.placements.values()) >= PLACEMENT_CAP:
            raise Limit("placement_cap")
        self.placements[lane] += 1


def prefixes(word):
    return tuple(word[:i] for i in range(max(1, len(word))))


def rotations(word):
    return tuple(word[i:] + word[:i] for i in range(max(1, len(word))))


class FreeProduct:
    def __init__(self, orders, budget):
        self.orders = orders
        self.budget = budget
        self.shifts = ((),) + tuple(((slot, exponent),)
                                    for slot, order in enumerate(orders)
                                    for exponent in range(1, order))
        self.intersections = {}
        self.cache = {}
        self.cached_calls = 0

    def inv(self, word):
        return invert_syllables(word, self.orders)

    def mul(self, *words):
        return reduce_syllables((syllable for word in words for syllable in word), self.orders)

    def conjugate(self, by, word):
        return self.mul(by, word, self.inv(by))

    def join_reduced(self, left, right):
        """Multiply reduced words by carrying out only their junction reduction."""
        i, j = len(left) - 1, 0
        while i >= 0 and j < len(right) and left[i][0] == right[j][0]:
            factor, power = left[i]
            joined = (power + right[j][1]) % self.orders[factor]
            if joined:
                return left[:i] + ((factor, joined),) + right[j + 1:]
            i -= 1
            j += 1
        return left[:i + 1] + right[j:]

    def cyclic_split(self, word):
        """Return h,r with word = h r h^-1 and r cyclically reduced."""
        left, right = 0, len(word) - 1
        while left < right and word[left][0] == word[right][0]:
            factor, power = word[left]
            joined = (power + word[right][1]) % self.orders[factor]
            left += 1
            if joined:
                return word[:left], word[left:right] + ((factor, joined),)
            right -= 1
        return word[:left], word[left:right + 1]

    def cls(self, word):
        return min(rotations(self.cyclic_split(word)[1]))

    def conjugator(self, source, destination):
        """Find h with h source h^-1 = destination when oriented classes agree."""
        left, p = self.cyclic_split(source)
        right, q = self.cyclic_split(destination)
        for phase, rotation in zip(prefixes(p), rotations(p)):
            if rotation == q:
                by = self.mul(right, self.inv(phase), self.inv(left))
                assert self.conjugate(by, source) == destination
                return by
        raise ValueError("distinct oriented conjugacy classes")

    def two_factors(self, first, second, target):
        key = tuple(map(self.cls, (first, second, target)))
        if key in self.cache:
            self.cached_calls += 1
        else:
            self.cache[key] = self.find_two_factors(*key)
        match = self.cache[key]
        if match is None:
            return None
        lane, p, q = match
        to_based = self.conjugator(key[2], target)
        p, q = (self.conjugate(to_based, factor) for factor in (p, q))
        assert self.mul(p, q) == target
        assert (self.cls(p), self.cls(q)) == key[:2]
        return lane, p, q

    def find_two_factors(self, p, q, w):
        if min(len(p), len(q)) < 2:
            raise ValueError("two-factor rule requires hyperbolic factors")
        # A shared vertex gives either the same edge or two edges at one vertex.
        if len(w) <= len(p) + len(q):
            match = self.intersecting_products(p, q).get(w)
            if match is not None:
                found, first, second = match
                by = self.conjugator(found, w)
                return "intersecting_axes", self.conjugate(by, first), self.conjugate(by, second)
        # If axes are disjoint, the product axis contains a full p-period.
        if len(w) >= len(p) + len(q) + 2:
            reversed_periods = tuple(self.inv(period) for period in rotations(p))
            for (w_prefix, w_period), p_inverse in product(
                zip(prefixes(w), rotations(w)), reversed_periods
            ):
                self.budget.placement("disjoint_axes")
                residual = self.join_reduced(p_inverse, w_period)
                cyclic = self.cyclic_split(residual)[1]
                if len(cyclic) == len(q) and min(rotations(cyclic)) == q:
                    first = self.conjugate(w_prefix, self.inv(p_inverse))
                    second = self.conjugate(w_prefix, residual)
                    return "disjoint_axes", first, second
        return None

    def intersecting_products(self, p, q):
        if (p, q) not in self.intersections:
            products = {}
            for first, second, shift in product(rotations(p), rotations(q), self.shifts):
                self.budget.placement("intersecting_axes")
                moved_second = self.conjugate(shift, second)
                found = self.mul(first, moved_second)
                products.setdefault(self.cls(found), (found, first, moved_second))
            self.intersections[p, q] = products
        return self.intersections[p, q]


def prefix_levels():
    levels = [{(): exponent_matrix(SOURCE)}]
    for _ in range(4):
        layer = {}
        for prefix, rows in levels[-1].items():
            for slot, sign in OPERATIONS:
                changed = list(rows)
                changed[slot] = tuple(a + sign * b for a, b in zip(rows[slot], rows[1 - slot]))
                invert_matrix(changed)
                layer[prefix + ((slot, sign),)] = changed
        levels.append(layer)
    assert list(map(len, levels)) == [1, 4, 16, 64, 256]
    return levels


def reverse_factors(pattern):
    factors = [(), ()]
    factors[pattern[-1][0]] = (1,)
    for slot, sign in reversed(pattern):
        partner = factors[1 - slot]
        factors[slot] += partner if sign == -1 else tuple(-e for e in reversed(partner))
    assert min(map(len, factors)) <= 2
    return tuple(factors)


def compact(word):
    # a and A denote powers 1 and 2 of the first factor.
    # b, c and B denote powers 1, 2 and 3 of the second factor.
    return "".join(("aA", "bcB")[factor][power - 1] for factor, power in word)


def compact_witness(witness):
    if witness is None:
        return None
    lane, first, second = witness
    return [lane, compact(first), compact(second)]


def controls(groups):
    group = groups[(3, 4)]
    p = ((0, 1), (1, 1))
    q = group.conjugate(((0, 2), (1, 2)), p)
    distant = group.mul(p, q)
    assert len(group.cls(distant)) > 2 * len(p)
    near = group.mul(p, p)
    cases = [
        ("disjoint_axes", p, p, distant, (p, q)),
        ("intersecting_axes", p, p, near, (p, p)),
        ("intersecting_axes", p, group.inv(p), (), (p, group.inv(p))),
        (None, p, p, (), None),
    ]
    evidence = []
    for expected, first, second, word, input_factors in cases:
        if input_factors is not None:
            assert tuple(map(group.cls, input_factors)) == (group.cls(first), group.cls(second))
            assert group.mul(*input_factors) == word
        else:
            # In C3 x C4 the two positive copies have nonzero class (2,2).
            assert tuple(sum(n for i, n in first + second if i == factor) % order
                         for factor, order in enumerate(group.orders)) == (2, 2)
        witness = group.two_factors(first, second, word)
        assert (witness[0] if witness is not None else None) == expected
        evidence.append([expected, *map(compact, (first, second, word)),
                         None if input_factors is None else list(map(compact, input_factors)),
                         compact_witness(witness)])
    # Exercise junction cancellation and cyclic reconstruction on signed controls.
    periods = tuple(set(word for case in cases for word in case[1:4]))
    words = tuple(group.conjugate(by, word) for by, word in product(group.shifts, periods))
    for left, right in product(words, repeat=2):
        assert group.join_reduced(left, right) == group.mul(left, right)
    for word in words:
        prefix, cyclic = group.cyclic_split(word)
        assert group.conjugate(prefix, cyclic) == word
    return evidence


def check_slot(group, source, terminal, signs):
    if not signs:
        return ("pass" if not source else "fail"), None
    factors = tuple(terminal if sign == 1 else group.inv(terminal) for sign in signs)
    if len(signs) == 1:
        return ("pass" if group.cls(source) == group.cls(factors[0]) else "fail"), None
    if len(signs) == 2:
        if any(len(group.cls(factor)) < 2 for factor in factors):
            return "untested_elliptic_factor", None
        witness = group.two_factors(*factors, source)
        return ("pass" if witness is not None else "fail"), compact_witness(witness)
    return "outside_factor_bound", None


def run():
    budget = Budget()
    ledger = read_pinned("e31_ordered_classical_ledger.json")
    assert len(ledger["steps"]) == 66 and replay(NATIVE, ledger)[0] == SOURCE
    groups = {order: FreeProduct(order, budget) for order in ((3, 2), (3, 4))}
    terminal_data = {}
    for held in range(2):
        projection = PROJECTIONS["AK", held]
        assert evaluate_projection(AK[held], projection) == ()
        assert tuple(evaluate_projection(word, projection) for word in projection[2]) == (
            ((0, 1),), ((1, 1),))
        group = groups[projection[0]]
        other = evaluate_projection(AK[1 - held], projection)
        assert len(group.cls(other)) >= 2
        terminal_data[held] = [projection, compact(other), compact(group.cls(other))]

    # Controls use separate caches but share the placement and elapsed-time bounds.
    control_receipt = controls({order: FreeProduct(order, budget) for order in groups})
    control_placements = dict(budget.placements)
    counts, slot_counts, factor_sizes = Counter(), Counter(), Counter()
    records, survivors = [], []
    cutoff = None
    maxima = [0, 0, 0, 0]
    levels = prefix_levels()
    for (pattern_index, (pattern, rows)), swap, mask in product(
        enumerate(levels[-1].items()), range(2), range(4)
    ):
        index = 8 * pattern_index + 4 * swap + mask
        target = signed_order(AK, swap, mask)
        last = pattern[-1][0]
        held = (1 - last) ^ swap
        projection = PROJECTIONS["AK", held]
        group = groups[projection[0]]
        factors = reverse_factors(pattern)
        matrix = basis = backwards = projected = None
        tests = []
        try:
            budget.check_time()
            matrix, basis, backwards, expanded, lifted = orient_and_lift(SOURCE, rows, target)
            maxima[0] = max(maxima[0], *expanded)
            if lifted is None:
                raise Limit("word_cap")
            maxima[1] = max(maxima[1], *map(len, lifted))
            sizes = [sum(len(projection[1]["xy".index(letter.lower())]) for letter in word)
                     for word in (*lifted, target[last])]
            maxima[2] = max(maxima[2], *sizes)
            if max(sizes) > WORD_CAP:
                raise Limit("word_cap")
            projected = tuple(evaluate_projection(word, projection) for word in lifted)
            terminal = evaluate_projection(target[last], projection)
            maxima[3] = max(maxima[3], *map(len, projected), len(terminal))
            for slot in range(2):
                budget.check_time()
                tests.append(check_slot(group, projected[slot], terminal, factors[slot]))
        except Limit as exc:
            cutoff = str(exc)
        statuses = [status for status, _ in tests]
        if "fail" in statuses:
            result = "excluded"
        elif cutoff or "untested_elliptic_factor" in statuses:
            result = "untested"
        else:
            result = "survives"
            survivors.append({
                "tag": index, "pattern": pattern, "order": swap, "inversion_mask": mask,
                "signed_target": target, "basis": basis, "inverse_basis": backwards,
                "lifted_source": lifted, "total_lifted_based_length": sum(map(len, lifted)),
                "canonical_held": held, "projected_source": list(map(compact, projected)),
                "projected_terminal_partner": compact(terminal), "factor_signs": factors,
                "tests": tests,
            })
        counts[held, result] += 1
        factor_sizes[tuple(map(len, factors))] += 1
        for signs, (status, _) in zip(factors, tests):
            slot_counts[held, len(signs), status] += 1
        records.append([index, held, factors, result, matrix, basis, backwards,
                        None if projected is None else list(map(compact, projected)), tests])
        if cutoff:
            break
    assert len(records) <= TAG_CAP
    files = [Path(__file__), HERE / "e31_ordered_classical_ledger.json",
             HERE / "e34_terminal_quotient.py", HERE / "e32_three_product.py",
             HERE / "e27_ledger_replay.py", HERE / "e27_e31_replay.py"]
    return {
        "task": "SP4-CERT-E36",
        "input_revision": "cf64966eb4d2a835fc98a1dacf6ff0387a61a717 plus frozen SPB handoffs",
        "source": SOURCE, "AK": AK, "e31_replayed_moves": len(ledger["steps"]),
        "terminal_projection_partner_and_class": terminal_data,
        "prefix_level_sizes": list(map(len, levels)),
        "bounds": {"tags": TAG_CAP, "expanded_symbols_per_input": WORD_CAP,
                   "relative_placements": PLACEMENT_CAP, "seconds": TIME_CAP},
        "status": cutoff or "exhausted",
        "unstarted_tags": TAG_CAP - len(records),
        "operation_slot_and_sign_in_pattern_order": OPERATIONS,
        "tag_index": "8 * pattern_index + 4 * target_swap + inversion_mask (bit 0 first ordered slot)",
        "syllable_encodings_by_factor_and_power": ["aA", "bcB"],
        "max_immediate_expansions_and_reduced_lengths_in_free_group_then_projection": maxima,
        "tag_counts_canonical_held_result_count": [(*k, n) for k, n in sorted(counts.items())],
        "slot_test_counts_canonical_held_factors_result_count": [(*k, n) for k, n in sorted(slot_counts.items())],
        "reverse_factor_count_pairs": [(*k, n) for k, n in sorted(factor_sizes.items())],
        "placements_including_controls": dict(budget.placements),
        "control_placements": control_placements, "controls": control_receipt,
        "cache_by_orders_pair_tables_triples_cached_calls": [
            [orders, len(group.intersections), len(group.cache), group.cached_calls]
            for orders, group in groups.items()
        ],
        "surviving_tags": [row["tag"] for row in survivors],
        "shortest_survivor": min(survivors, key=lambda row: (
            row["total_lifted_based_length"], row["tag"]), default=None),
        "tag_fields": ["index", "canonical_held", "factor_signs", "result", "matrix", "basis",
                       "inverse_basis", "projected_source", "slot_tests_result_and_two_factor_witness"],
        "tags": records,
        "execution": {"seconds": monotonic() - budget.started, "python": platform.python_version(),
                      "platform": platform.platform(),
                      "sha256_by_filename": {file.name: sha256(file.read_bytes()).hexdigest()
                                              for file in files}},
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=HERE / "e36_two_factors_receipt.json")
    args = parser.parse_args()
    result = run()
    tags = result.pop("tags")
    header = json.dumps(result, indent=2)
    rows = ",\n".join("    " + json.dumps(row, separators=(",", ":")) for row in tags)
    receipt = header[:-2] + ',\n  "tags": [\n' + rows + "\n  ]\n}\n"
    if len(receipt.encode()) >= 1024**2:
        raise ValueError("Receipt reaches the repository size limit")
    args.output.write_text(receipt)
    print(json.dumps({name: result[name] for name in (
        "status", "unstarted_tags", "placements_including_controls",
        "tag_counts_canonical_held_result_count", "shortest_survivor")}))


if __name__ == "__main__":
    main()
