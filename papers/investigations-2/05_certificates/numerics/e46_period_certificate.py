"""Independent bounded E36 replay with an interior oriented period filter."""

from collections import Counter
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import platform
from time import monotonic

from e37_factor_replay import (
    Exhausted, FreeProduct, INPUT_HASHES, LEDGER, MOVES, SOURCE, TARGET, TARGET_SIGNS,
    align, invert_word, replay_ledger,
)
from e43_native_symmetry_replay import reversed_factors

PLACEMENT_CAP = 2_000_000
SUBSTRING_CAP = 5_000_000
WORD_CAP = 15_000
TIME_CAP = 600


class Budget:
    def __init__(self):
        self.start = monotonic()
        self.checks = Counter()
        self.placements = Counter()

    def check_time(self):
        if monotonic() - self.start >= TIME_CAP:
            raise Exhausted("time")

    def placement(self, kind):
        self.check_time()
        if self.placements.total() == PLACEMENT_CAP:
            raise Exhausted("phase placements")
        self.placements[kind] += 1

    def substring(self, kind):
        self.check_time()
        if self.checks.total() == SUBSTRING_CAP:
            raise Exhausted("substring checks")
        self.checks[kind] += 1


class PeriodProduct(FreeProduct):
    def __init__(self, orders, images):
        super().__init__(orders, images)
        self.short_tables = {}
        self.period_tables = {}
        self.evidence = {}

    def shared_vertex_table(self, p, q, budget):
        """Tabulate every oriented relative position with axes sharing a vertex."""
        if (p, q) in self.short_tables:
            return self.short_tables[p, q]
        entries, seen = {}, set()
        for pp, qp, shift in product(range(len(p)), range(len(q)), self.shifts):
            connector = self.reduce(p[:pp], shift, self.inv(q[:qp]))
            if connector in seen:
                continue
            seen.add(connector)
            budget.placement("intersecting_table")
            word = self.reduce(p, self.conjugate(connector, q))
            cyclic, whisker = self.canonical(word)
            start = self.inv(whisker)
            entries.setdefault(cyclic, (start, self.reduce(start, connector)))
        self.short_tables[p, q] = entries
        return entries

    def interior_phases(self, p, budget):
        if p in self.period_tables:
            return self.period_tables[p]
        size = len(p) - 1
        doubled = p + p
        phases = {}
        for start in range(len(p)):
            budget.substring("factor_window")
            window = doubled[start:start + size]
            phases.setdefault(window, []).append(start)
        self.period_tables[p] = phases
        return phases

    def find_placements(self, p, q, w, budget):
        lengths = len(p), len(q), len(w)
        if len(w) <= len(p) + len(q):
            self.evidence[p, q, w] = ("intersecting_table", lengths, None, None)
            answer = self.shared_vertex_table(p, q, budget).get(w)
            return None if answer is None else ("intersecting", answer)

        # There are len(p) edge midpoints in a complete shared p-translation
        # segment. Only len(p)-1 consecutive full syllables between them are
        # required, irrespective of the incident edges at the two vertices.
        size = len(p) - 1
        doubled = w + w
        phases = self.interior_phases(p, budget)
        matches = []
        for ww in range(len(w)):
            budget.substring("source_window")
            window = doubled[ww:ww + size]
            matches.extend((ww, pp) for pp in phases.get(window, ()))
        reason = "matched_phases" if matches else "no_period_window"
        self.evidence[p, q, w] = (reason, lengths, size, len(matches))
        seen = set()
        for ww, pp in matches:
            first = self.reduce(w[:ww], self.inv(p[:pp]))
            if first in seen:
                continue
            seen.add(first)
            budget.placement("disjoint_matched_phase")
            remainder = self.reduce(self.inv(self.conjugate(first, p)), w)
            cyclic, second = self.canonical(remainder)
            if cyclic == q:
                return "disjoint", (first, second)
        return None


def groups():
    a, b = ((0, 1),), ((1, 1),)
    braid = PeriodProduct((3, 2), (((0, 2), (1, 1)), ((1, 1), (0, 2))))
    power = PeriodProduct((3, 4), (a, b))
    assert braid.project("xy") == a and braid.project("xyx") == b
    for held, group in enumerate((braid, power)):
        relator = TARGET[held]
        assert group.project(relator) == group.project(invert_word(relator)) == ()
        assert len(group.canonical(group.project(TARGET[1 - held]))[0]) == (14, 6)[held]
    return braid, power


def controls(budget):
    group = groups()[1]
    p = ((0, 1), (1, 1))
    inv = group.inv(p)
    results = []
    for label, connector, expected in (
        ("disjoint", ((0, 2), (1, 2)), "disjoint"),
        ("overlap", ((1, 2),), "intersecting"),
    ):
        word = group.reduce(p, group.conjugate(connector, p))
        status, witness = group.test(word, (p, p), budget)
        assert status == "pass" and witness["method"] == expected
        signed_status, signed_witness = group.test(group.inv(word), (inv, inv), budget)
        assert signed_status == "pass" and signed_witness["method"] == expected
        results.append((label, word, connector, witness, signed_witness))
    for name, word, reason in (
        ("no_period", ((0, 2), (1, 2)) * 3, "no_period_window"),
        ("phases_without_match", ((0, 1), (1, 2)) * 3, "matched_phases"),
    ):
        result = group.test(word, (p, p), budget)
        assert result == ("fail", None)
        assert group.evidence[p, p, word][0] == reason
        results.append((name, word, group.evidence[p, p, word]))
    assert group.test((), (), budget)[0] == "pass"
    assert group.test(p, (p,), budget)[0] == "pass"
    assert group.test(p, (inv,), budget) == ("fail", None)
    assert group.test((), (p, inv), budget)[0] == "pass"
    assert group.test((), (p, p), budget) == ("fail", None)
    return results


def compare(group, word, signed_factors, budget):
    factors = tuple(group.canonical(factor)[0] for factor in signed_factors)
    cyclic = group.canonical(word)[0]
    status, witness = group.test(word, signed_factors, budget)
    assert status in ("pass", "fail")
    if len(factors) == 2:
        proof = group.evidence[(*factors, cyclic)]
    else:
        proof = ("zero" if not factors else "one", (len(cyclic), *map(len, factors)))
    return status, proof, witness


def main():
    budget = Budget()
    raw = LEDGER.read_bytes()
    assert sha256(raw).hexdigest() == INPUT_HASHES[LEDGER.name]
    ledger = json.loads(raw)
    assert len(ledger["steps"]) == 66 and replay_ledger(ledger) == SOURCE
    replay_ledger(ledger, backwards=True)

    positive_and_negative_controls = controls(budget)
    check_before = budget.checks.copy()
    placement_before = budget.placements.copy()
    projections = groups()
    rows = []
    stopped = None
    first_failed = None
    survivors = []
    max_expanded = 0
    for schedule, order, target_signs in product(product(MOVES, repeat=4), ((0, 1), (1, 0)), TARGET_SIGNS):
        tag = len(rows)
        held, signs = reversed_factors(schedule)
        assert min(map(len, signs)) <= 2
        target = tuple(TARGET[i] if sign == 1 else invert_word(TARGET[i])
                       for i, sign in zip(order, target_signs))
        group = projections[order[held]]
        assert group.project(target[held]) == ()
        W = group.project(target[1 - held])
        signed = [tuple(W if s == 1 else group.inv(W) for s in signs[slot]) for slot in range(2)]
        tests = [None, None]
        try:
            budget.check_time()
            matrix, basis, backwards, expanded, source = align(schedule, target)
            if max(expanded) > WORD_CAP:
                raise Exhausted("word")
            max_expanded = max(max_expanded, *expanded)
            projected = tuple(group.project(word) for word in source)
            for slot in sorted(range(2), key=lambda i: len(signs[i])):
                size = len(signs[slot])
                tests[slot] = (("ineligible", (size,), None) if size > 2
                               else compare(group, projected[slot], signed[slot], budget))
        except Exhausted as reason:
            stopped = {"tag": tag, "reason": str(reason), "partial_tests": tests}
            break
        outcome = "excluded" if any(result[0] == "fail" for result in tests) else "necessary_pass"
        row = (tag, order[held], signs, matrix, expanded, tests, outcome)
        rows.append(row)
        if outcome == "excluded" and first_failed is None:
            failed = next(i for i, result in enumerate(tests) if result[0] == "fail")
            first_failed = {"tag": tag, "slot": failed, "schedule": schedule, "exact_target": target,
                            "basis": basis, "inverse_basis": backwards, "aligned": source,
                            "projected": projected, "signed_factors": signed, "tests": tests}
        if outcome == "necessary_pass":
            survivors.append({"tag": tag, "schedule": schedule, "terminal": target,
                              "basis": basis, "inverse_basis": backwards, "projected": projected,
                              "signed_factors": signed, "tests": tests})

    result = {
        "task": "SP4-CERT-E46", "source": SOURCE, "target": TARGET,
        "python": platform.python_version(), "seconds": round(monotonic() - budget.start, 6),
        "caps": {"tags": 2048, "phase_placements": PLACEMENT_CAP, "substring_checks": SUBSTRING_CAP,
                 "raw_letters_per_source_word": WORD_CAP, "seconds": TIME_CAP},
        "ledger_hash": sha256(raw).hexdigest(),
        "phase_placements": dict(budget.placements), "substring_checks": dict(budget.checks),
        "controls_phase_placements": dict(placement_before),
        "controls_substring_checks": dict(check_before), "controls": positive_and_negative_controls,
        "max_expanded": max_expanded,
        "tag_outcomes": dict(Counter(row[-1] for row in rows)),
        "slot_outcomes": dict(Counter(test[0] for row in rows for test in row[-2])),
        "certificate_modes": dict(Counter(test[1][0] if test[0] != "ineligible" else "ineligible"
                                          for row in rows for test in row[-2])),
        "compared": len(rows), "cutoff": stopped, "unreplayed_tags": list(range(len(rows), 2048)),
        "first_failed_join": first_failed, "surviving_conditions": survivors,
        "row_fields": ("tag", "canonical_held", "signs_by_slot", "basis_matrix", "expanded_lengths",
                       "tests", "outcome"),
        "rows": rows,
    }
    print(json.dumps(result, sort_keys=True, separators=(",", ":")))


if __name__ == "__main__":
    main()
