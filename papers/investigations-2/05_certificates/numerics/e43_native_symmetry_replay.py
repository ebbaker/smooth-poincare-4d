"""Independent native four-product replay, using E37 for exact axis placements."""

from collections import Counter
from hashlib import sha256
from itertools import groupby, product
import json
from pathlib import Path
import platform
from time import monotonic

from e32_three_product import lift_with_inverse
from e37_factor_replay import Exhausted, projections
from e39_five_boundary_replay import exponents, fit_matrix, opposite, reduce_word, schedule_rows, signed

SOURCE = ("XyyxYYY", "YxxyXXX")
TARGET = ("xyxYXY", "xxxYYYY")
SHAPES = ((0, 1, 1, 0), (0, 1, 0, 1))
WORD_CAP = 15_000
PLACEMENT_CAP = 500_000
TIME_CAP = 600


class Budget:
    def __init__(self):
        self.start = monotonic()
        self.counts = Counter()

    def check_time(self):
        if monotonic() - self.start >= TIME_CAP:
            raise Exhausted("time")

    def placement(self, kind):
        self.check_time()
        if self.counts.total() == PLACEMENT_CAP:
            raise Exhausted("placements")
        self.counts[kind] += 1


def exponent_alignment(source, schedule, target):
    matrix = fit_matrix(schedule_rows(source, schedule), list(map(exponents, target)))
    basis, backwards = lift_with_inverse(matrix)
    table = dict(zip("xyXY", (*basis, *map(opposite, basis))))
    expanded = [sum(len(table[letter]) for letter in word) for word in source]
    if max(expanded) > WORD_CAP:
        raise Exhausted("word")
    words = tuple(reduce_word("".join(map(table.__getitem__, word))) for word in source)
    assert schedule_rows(words, schedule) == list(map(exponents, target))
    return matrix, basis, backwards, expanded, words


def reversed_factors(schedule):
    terminal_slot = schedule[-1][0]
    factors = [(), ()]
    factors[terminal_slot] = (1,)
    for slot, multiplier in reversed(schedule):
        partner = factors[1 - slot]
        if multiplier == 1:
            partner = tuple(-sign for sign in partner[::-1])
        factors[slot] = factors[slot] + partner
    return 1 - terminal_slot, factors


def uniform_shapes():
    remaining = []
    excluded = []
    for shape in product(range(2), repeat=4):
        blocks = [len(list(run)) for _, run in groupby(shape)]
        if len(blocks) <= 2 or len(blocks) == 3 and blocks[1] == 1:
            excluded.append(shape)
        else:
            remaining.append(shape)
    assert len(excluded) == 12
    assert sorted(remaining) == sorted((*SHAPES, *(tuple(1-i for i in s) for s in SHAPES)))
    translation = str.maketrans("xyXY", "yxYX")
    assert tuple(word.translate(translation) for word in SOURCE) == SOURCE[::-1]
    return excluded, remaining


def compare_slots(aligned, target, schedule, order, groups, budget):
    held, factor_signs = reversed_factors(schedule)
    group = groups[order[held]]
    assert group.project(target[held]) == ()
    terminal = group.project(target[1 - held])
    decisions = []
    projected = [group.project(word) for word in aligned]
    signed_factors = []
    for slot, (word, signs) in enumerate(zip(projected, factor_signs)):
        budget.check_time()
        factors = [terminal if sign == 1 else group.inv(terminal) for sign in signs]
        signed_factors.append(factors)
        if len(signs) > 2:
            status, witness = "three_unchecked", None
        else:
            status, witness = group.test(word, factors, budget)
        decisions.append({"slot": slot, "signs": signs, "status": status, "witness": witness})
    return group, order[held], decisions, projected, signed_factors


def controls(budget):
    groups = projections()
    results = []
    for shape, order in product(SHAPES, ((0, 1), (1, 0))):
        schedule = tuple(zip(shape, (1, -1, 1, -1)))
        target = (opposite(TARGET[order[0]]), TARGET[order[1]])
        source = list(target)
        whiskers = ("xY", "y", "XX", "yx")
        for (slot, sign), whisker in reversed(tuple(zip(schedule, whiskers))):
            source[slot] = reduce_word(source[slot] + whisker
                                       + signed(source[1 - slot], -sign) + opposite(whisker))
        pair = source[:]
        for (slot, sign), whisker in zip(schedule, whiskers):
            pair[slot] = reduce_word(pair[slot] + whisker
                                     + signed(pair[1 - slot], sign) + opposite(whisker))
        assert tuple(pair) == target
        group, _, outcomes, _, _ = compare_slots(source, target, schedule, order, groups, budget)
        assert [r["status"] for r in outcomes] == ["three_unchecked", "pass"]
        p = group.project(target[shape[-1]])
        assert group.test((), (), budget)[0] == "pass"
        assert group.test(p, (p,), budget)[0] == "pass"
        assert group.test(p, (group.inv(p),), budget) == ("fail", None)
        assert group.test((), (p, group.inv(p)), budget)[0] == "pass"
        assert group.test((), (p, p), budget) == ("fail", None)
        results.append({"schedule": schedule, "source": source, "target": target,
                        "whiskers": whiskers, "decisions": outcomes})
    return results


def main():
    eliminated, remaining = uniform_shapes()
    budget = Budget()
    control_data = controls(budget)
    control_placements = dict(budget.counts)
    groups = projections()
    tested = []
    max_expanded = 0
    stopped = None
    first_failed = None
    both_slot_survivors = []
    for shape, signs, swap, mask in product(SHAPES, product((1, -1), repeat=4), range(2), range(4)):
        order = (1, 0) if swap else (0, 1)
        target = tuple(signed(TARGET[slot], -1 if (mask >> i) & 1 else 1)
                       for i, slot in enumerate(order))
        schedule = tuple(zip(shape, signs))
        number = len(tested)
        # Independently index the companion tag before taking the P1 involution.
        switched = target[::-1]
        switched_order = order[::-1]
        switched_mask = ((mask >> 1) & 1) + 2 * (mask & 1)
        assert switched == tuple(signed(TARGET[slot], -1 if (switched_mask >> i) & 1 else 1)
                                 for i, slot in enumerate(switched_order))
        try:
            budget.check_time()
            matrix, basis, backwards, expanded, aligned = exponent_alignment(SOURCE, schedule, target)
            switched_schedule = tuple((1-slot, sign) for slot, sign in schedule)
            assert schedule_rows(SOURCE, switched_schedule) == [
                tuple(reversed(row)) for row in schedule_rows(SOURCE, schedule)[::-1]]
            assert schedule_rows(aligned[::-1], switched_schedule) == list(map(exponents, switched))
            max_expanded = max(max_expanded, *expanded)
            before = budget.counts.copy()
            group, held, decisions, projected, factored = compare_slots(
                aligned, target, schedule, order, groups, budget)
        except Exhausted as reason:
            stopped = {"tag": number, "reason": str(reason)}
            break
        outcome = "excluded" if any(r["status"] == "fail" for r in decisions) else "necessary_pass"
        row = {"tag": number, "schedule": schedule, "terminal": target, "swap": swap, "mask": mask,
               "conjugate_companion_mask": switched_mask, "terminal_held_index": held,
               "matrix": matrix, "basis": basis, "inverse_basis": backwards, "expanded": expanded,
               "aligned": aligned, "decisions": decisions, "outcome": outcome,
               "placements": dict(budget.counts - before)}
        tested.append(row)
        if outcome == "excluded" and first_failed is None:
            failed_slot = next(r["slot"] for r in decisions if r["status"] == "fail")
            first_failed = {"tag": number, "slot": failed_slot, "projected_source": projected[failed_slot],
                            "source_cyclic": group.canonical(projected[failed_slot])[0],
                            "projected_factors": factored[failed_slot],
                            "factors_cyclic": [group.canonical(f)[0] for f in factored[failed_slot]],
                            "placements": row["placements"]}
        if outcome == "necessary_pass":
            both_slot_survivors.append({"tag": number, "projected_sources": projected,
                                        "factor_lists": factored, "decisions": decisions})

    result = {
        "task": "SP4-CERT-E43 independent", "source": SOURCE, "target": TARGET,
        "bounds": {"tags": 256, "placements_with_controls": PLACEMENT_CAP,
                   "expanded_word": WORD_CAP, "seconds": TIME_CAP},
        "elapsed_seconds": round(monotonic() - budget.start, 6), "python": platform.python_version(),
        "shared_placements_kernel_sha256": sha256(Path(__file__).with_name("e37_factor_replay.py").read_bytes()).hexdigest(),
        "uniformly_eliminated_shapes": eliminated, "remaining_shapes_before_symmetry": remaining,
        "tested_shapes": SHAPES, "tested": len(tested), "unstarted": list(range(len(tested) + bool(stopped), 256)),
        "stopped": stopped, "tag_outcomes": Counter(r["outcome"] for r in tested),
        "slot_outcomes": Counter(r["status"] for row in tested for r in row["decisions"]),
        "max_expanded_transformed_word": max_expanded,
        "placements": dict(budget.counts), "control_placements": control_placements,
        "controls": control_data, "first_failed_join": first_failed,
        "remaining_both_slot_conditions": both_slot_survivors, "rows": tested,
    }
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
