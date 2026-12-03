"""Independent CERT E37 four-product test using free-product edge phases."""

import argparse
from collections import Counter
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import platform
from time import monotonic

from e33_three_product_replay import (
    INPUT_HASHES,
    MOVES,
    TARGET_SIGNS,
    exponent_matrix,
    inverse as matrix_inverse,
    invert_word,
    lift_basis,
    multiply as matrix_product,
    product_exponents,
    replay_ledger,
    substitute,
)

SOURCE = ("XXXXXyxxxYxYXYXYxyy", "XXXYxxy")
TARGET = ("xyxYXY", "xxxYYYY")
LEDGER = Path(__file__).with_name("e31_ordered_classical_ledger.json")
WORD_CAP = 15_000
PLACEMENT_CAP = 2_000_000
TIME_CAP = 600


class Exhausted(Exception):
    pass


class Budget:
    def __init__(self):
        self.started = monotonic()
        self.counts = Counter()

    def check_time(self):
        if monotonic() - self.started >= TIME_CAP:
            raise Exhausted("time")

    def placement(self, kind):
        self.check_time()
        if sum(self.counts.values()) >= PLACEMENT_CAP:
            raise Exhausted("placements")
        self.counts[kind] += 1


class FreeProduct:
    def __init__(self, orders, generator_images):
        self.orders = orders
        x, y = generator_images
        self.images = dict(zip("xyXY", (x, y, self.inv(x), self.inv(y))))
        self.shifts = ((),) + tuple(((factor, exponent),)
                                   for factor, order in enumerate(orders)
                                   for exponent in range(1, order))
        self.cache = {}

    def reduce(self, *words):
        normal = []
        for word in words:
            for factor, exponent in word:
                if normal and normal[-1][0] == factor:
                    exponent += normal.pop()[1]
                exponent %= self.orders[factor]
                if exponent:
                    normal.append((factor, exponent))
        return tuple(normal)

    def inv(self, word):
        return tuple((factor, self.orders[factor] - exponent)
                     for factor, exponent in reversed(word))

    def conjugate(self, whisker, word):
        return self.reduce(whisker, word, self.inv(whisker))

    def project(self, word):
        return self.reduce(*(self.images[letter] for letter in word))

    def canonical(self, base):
        """Find oriented cyclic form c and whisker with base = whisker*c*whisker^-1."""
        cyclic = base
        whisker = ()
        while len(cyclic) > 1 and cyclic[0][0] == cyclic[-1][0]:
            head = cyclic[:1]
            cyclic = self.reduce(cyclic[1:], head)
            whisker = self.reduce(whisker, head)
        if len(cyclic) > 1:
            cut = min(range(len(cyclic)), key=lambda cut: cyclic[cut:] + cyclic[:cut])
            whisker = self.reduce(whisker, cyclic[:cut])
            cyclic = cyclic[cut:] + cyclic[:cut]
        assert self.conjugate(whisker, cyclic) == base
        return cyclic, whisker

    def two_factors(self, p, q, w, budget):
        """Decide w as a product of conjugates of cyclic p and cyclic q."""
        assert len(p) > 1 and len(q) > 1
        key = (p, q, w)
        if key in self.cache:
            return self.cache[key]
        answer = self.find_placements(p, q, w, budget)
        self.cache[key] = answer
        return answer

    def find_placements(self, p, q, w, budget):
        # Disjoint axes contribute |p|+|q|+2*bridge length to translation length.
        if len(w) <= len(p) + len(q):
            seen = set()
            for p_phase in range(len(p)):
                for q_phase in range(len(q)):
                    for shift in self.shifts:
                        connector = self.reduce(p[:p_phase], shift, self.inv(q[:q_phase]))
                        if connector in seen:
                            continue
                        seen.add(connector)
                        budget.placement("intersecting")
                        candidate = self.reduce(p, self.conjugate(connector, q))
                        cyclic, candidate_whisker = self.canonical(candidate)
                        if cyclic == w:
                            first = self.inv(candidate_whisker)
                            second = self.reduce(first, connector)
                            return "intersecting", (first, second)
        # An intersecting pair gives translation length at most |p|+|q|.
        if len(w) > len(p) + len(q):
            seen = set()
            for w_phase in range(len(w)):
                for p_phase in range(len(p)):
                    first = self.reduce(w[:w_phase], self.inv(p[:p_phase]))
                    if first in seen:
                        continue
                    seen.add(first)
                    budget.placement("disjoint")
                    factor = self.conjugate(first, p)
                    remainder = self.reduce(self.inv(factor), w)
                    cyclic, second = self.canonical(remainder)
                    if cyclic == q:
                        return "disjoint", (first, second)
        return None

    def test(self, based_word, factors, budget):
        w, end_whisker = self.canonical(based_word)
        reduced_factors = [self.canonical(factor) for factor in factors]
        cyclic_factors = [cyclic for cyclic, _ in reduced_factors]
        if len(factors) == 0:
            if w:
                return "fail", None
            method, connectors = "zero", ()
        elif len(factors) == 1:
            if w != cyclic_factors[0]:
                return "fail", None
            method, connectors = "one", ((),)
        else:
            if any(len(factor) < 2 for factor in cyclic_factors):
                return "elliptic_factor", None
            answer = self.two_factors(*cyclic_factors, w, budget)
            if answer is None:
                return "fail", None
            method, connectors = answer
        based_whiskers = tuple(self.reduce(end_whisker, connector, self.inv(input_whisker))
                               for connector, (_, input_whisker) in zip(connectors, reduced_factors))
        assert self.reduce(*(self.conjugate(whisker, factor)
                             for whisker, factor in zip(based_whiskers, factors))) == based_word
        return "pass", {"method": method, "whiskers": based_whiskers}


def projections():
    a, b = ((0, 1),), ((1, 1),)
    braid_image = FreeProduct((3, 2), (((0, 2), (1, 1)), ((1, 1), (0, 2))))
    power_image = FreeProduct((3, 4), (a, b))
    assert braid_image.project(TARGET[0]) == power_image.project(TARGET[1]) == ()
    assert braid_image.project("xy") == a and braid_image.project("xyx") == b
    assert len(braid_image.canonical(braid_image.project(TARGET[1]))[0]) > 1
    assert len(power_image.canonical(power_image.project(TARGET[0]))[0]) > 1
    return braid_image, power_image


def controls():
    group = projections()[1]
    p = ((0, 1), (1, 1))
    reverse = group.inv(p)
    disjoint = ((0, 2), (1, 2))
    vertex_only = ((1, 2),)
    budget = Budget()
    results = {}
    for name, factor, placement, expected in (
        ("disjoint_bridge", p, disjoint, "disjoint"),
        ("shared_vertex", p, vertex_only, "intersecting"),
        ("opposite_signs", reverse, (), "intersecting"),
    ):
        w = group.reduce(p, group.conjugate(placement, factor))
        status, witness = group.test(w, (p, factor), budget)
        assert status == "pass" and witness["method"] == expected
        results[name] = {"target": w, **witness}
    assert group.test((), (p, p), budget) == ("fail", None)
    results["altered_sign"] = "fail"
    return results


def source_factors(schedule):
    held = 1 - schedule[-1][0]
    factors = [(), ()]
    factors[1 - held] = (1,)
    for slot, sign in reversed(schedule):
        partner = factors[1 - slot]
        factors[slot] += partner if sign == -1 else tuple(-s for s in reversed(partner))
    assert min(map(len, factors)) <= 2
    return held, tuple(factors)


def align(schedule, signed_target):
    after = product_exponents(exponent_matrix(SOURCE), schedule)
    target_matrix = exponent_matrix(signed_target)
    matrix = matrix_product(matrix_inverse(after), target_matrix)
    assert matrix_product(after, matrix) == target_matrix
    basis, backward, _ = lift_basis(matrix)
    sizes = dict(zip("xyXY", tuple(map(len, basis)) * 2))
    expanded = [sum(sizes[letter] for letter in word) for word in SOURCE]
    if max(expanded) > WORD_CAP:
        raise Exhausted("expanded word")
    aligned = tuple(substitute(word, basis) for word in SOURCE)
    assert product_exponents(exponent_matrix(aligned), schedule) == target_matrix
    return matrix, basis, backward, expanded, aligned


def sweep():
    source_bytes = LEDGER.read_bytes()
    assert sha256(source_bytes).hexdigest() == INPUT_HASHES[LEDGER.name]
    ledger = json.loads(source_bytes)
    assert len(ledger["steps"]) == 66
    assert replay_ledger(ledger) == SOURCE
    replay_ledger(ledger, backwards=True)
    control = controls()
    budget = Budget()
    groups = projections()
    rows, witnesses = [], {}
    max_expanded = 0
    stopped = None
    status_counts = Counter()
    eligible_counts = Counter()
    for schedule_index, schedule in enumerate(product(MOVES, repeat=4)):
        held, sign_lists = source_factors(schedule)
        for order, signs in product(((0, 1), (1, 0)), TARGET_SIGNS):
            index = len(rows)
            group = groups[order[held]]
            target = tuple(TARGET[slot] if sign == 1 else invert_word(TARGET[slot])
                           for slot, sign in zip(order, signs))
            assert not group.project(target[held])
            terminal = group.project(target[1 - held])
            outs = []
            tag_witnesses = []
            try:
                budget.check_time()
                matrix, basis, backward, expanded, aligned = align(schedule, target)
                max_expanded = max(max_expanded, *expanded)
                for slot, (word, factors) in enumerate(zip(aligned, sign_lists)):
                    if len(factors) > 2:
                        outs.append("ineligible")
                        continue
                    eligible_counts[len(factors)] += 1
                    signed_factors = tuple(terminal if sign == 1 else group.inv(terminal)
                                           for sign in factors)
                    projected_word = group.project(word)
                    status, witness = group.test(projected_word, signed_factors, budget)
                    outs.append(status)
                    if witness is not None:
                        tag_witnesses.append({"source_slot": slot, "source_projection": projected_word,
                                              "factor_projections": signed_factors, **witness})
            except Exhausted as cutoff:
                stopped = {"index": index, "reason": str(cutoff), "completed_slots": outs}
                break
            result = ("excluded" if "fail" in outs else
                      "indeterminate" if "elliptic_factor" in outs else "survived")
            status_counts[result] += 1
            rows.append([index, schedule_index, order, signs, order[held], sign_lists, outs, result])
            if result == "survived":
                witnesses[index] = {"matrix": matrix, "basis": basis, "inverse_basis": backward,
                                    "aligned_source": aligned, "target": target, "projection": group.orders,
                                    "checks": tag_witnesses}
        if stopped is not None:
            break
    shortest = min(witnesses, key=lambda index: (
        sum(map(len, witnesses[index]["aligned_source"])), index,
    )) if witnesses else None
    return {
        "task": "SP4-CERT-E37",
        "scope": {"prefix_nodes_by_depth": [1, 4, 16, 64, 256], "tags": 2048},
        "fields": ["index", "schedule_index", "order", "signs", "held_literal_AK_slot",
                   "source_factor_sign_lists", "source_slot_outcomes", "tag_outcome"],
        "counts": status_counts, "eligible_slots_by_factor_count": eligible_counts,
        "placements": budget.counts, "pair_query_cache_sizes": [len(g.cache) for g in groups],
        "maximum_expanded_source_word": max_expanded, "cutoff": stopped, "controls": control,
        "elapsed_seconds": monotonic() - budget.started, "python": platform.python_version(),
        "survivor_indices": list(witnesses), "shortest_literal_survivor_index": shortest,
        "witnesses": witnesses, "rows": rows,
    }


def compare_locked(independent, canonical):
    for row in independent["rows"]:
        index, _, _, _, held, lists, outcomes, result = row
        original = canonical["tags"][index]
        outcomes = ["outside_factor_bound" if item == "ineligible" else item for item in outcomes]
        assert [index, held, lists, result, outcomes] == [*original[:4], [item[0] for item in original[8]]], index

    groups = projections()
    encoding = dict(zip("aAbcB", ((0, 1), (0, 2), (1, 1), (1, 2), (1, 3))))

    def parse(word):
        return tuple(encoding[symbol] for symbol in word)

    controls_group = groups[1]
    for mode, p, q, target, reference, replay in canonical["controls"]:
        p, q = parse(p), parse(q)
        if mode is None:
            assert not target
            assert controls_group.canonical(p)[0] != controls_group.canonical(controls_group.inv(q))[0]
            continue
        for factors in (reference, replay[1:]):
            left, right = map(parse, factors)
            assert controls_group.canonical(left)[0] == controls_group.canonical(p)[0]
            assert controls_group.canonical(right)[0] == controls_group.canonical(q)[0]
            assert controls_group.reduce(left, right) == parse(target)

    patterns = list(product(MOVES, repeat=4))
    further_indices = (1093, 1096, 1536, 2047)
    for index in further_indices:
        _, held, lists, _, matrix, basis, backward, projections_saved, results = canonical["tags"][index]
        schedule = patterns[index // 8]
        signs = TARGET_SIGNS[index % 4]
        order = (0, 1) if index % 8 < 4 else (1, 0)
        target = tuple(TARGET[slot] if sign == 1 else invert_word(TARGET[slot])
                       for slot, sign in zip(order, signs))
        held_position, expected_lists = source_factors(schedule)
        assert order[held_position] == held and tuple(map(tuple, lists)) == expected_lists
        after = product_exponents(exponent_matrix(SOURCE), schedule)
        expected_matrix = matrix_product(matrix_inverse(after), exponent_matrix(target))
        assert exponent_matrix(basis) == sum(map(tuple, matrix), ()) == expected_matrix
        assert tuple(substitute(word, backward) for word in basis) == ("x", "y")
        assert tuple(substitute(word, basis) for word in backward) == ("x", "y")
        group = groups[held]
        aligned = tuple(substitute(word, basis) for word in SOURCE)
        projected = tuple(map(group.project, aligned))
        assert projected == tuple(map(parse, projections_saved))
        terminal = group.project(target[1 - held_position])
        for word, signs, expected in zip(projected, lists, results):
            if len(signs) < 2:
                factors = tuple(terminal if sign == 1 else group.inv(terminal) for sign in signs)
                assert group.test(word, factors, None)[0] == expected[0]
    return {"matched_tags": len(independent["rows"]), "checked_controls": len(canonical["controls"]),
            "checked_further_alignments": further_indices}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path, help="write a compact full receipt")
    parser.add_argument("--compare-receipts", type=Path, nargs=2, metavar=("E37", "E36"),
                        help="compare a locked E37 receipt with E36 without running a new sweep")
    arguments = parser.parse_args()
    if arguments.compare_receipts:
        results = compare_locked(*(json.loads(path.read_bytes()) for path in arguments.compare_receipts))
    else:
        receipt = sweep()
        if arguments.out:
            arguments.out.write_text(json.dumps(receipt, separators=(",", ":")) + "\n")
        results = {key: value for key, value in receipt.items() if key not in {"rows", "witnesses"}}
    print(json.dumps(results, indent=2))
