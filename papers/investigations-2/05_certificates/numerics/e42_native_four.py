"""CERT E42: signed native four-product tags in the terminal AK free products."""

import argparse
from collections import Counter
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import platform
from time import monotonic

from e27_ledger_replay import exponent_matrix, inverse
from e34_terminal_quotient import (
    AK, HERE, NATIVE, PROJECTIONS, WORD_CAP, eval_pair, evaluate_projection, invert_matrix,
    multiply_relator, orient_and_lift, signed_order,
)
from e36_two_factors import Budget, FreeProduct, Limit, check_slot, compact, controls, reverse_factors


SHAPES = ((0, 1, 1, 0), (0, 1, 0, 1))
TAG_CAP = 256
PLACEMENT_CAP = 500_000
TIME_CAP = 600


class NativeBudget(Budget):
    def placement(self, lane):
        self.check_time()
        if sum(self.placements.values()) == PLACEMENT_CAP:
            raise Limit("placement_cap")
        self.placements[lane] += 1


def normalized_patterns():
    all_classes = Counter()
    remaining = []
    for slots in product(range(2), repeat=4):
        run_lengths = [1]
        for previous, current in zip(slots, slots[1:]):
            if current == previous:
                run_lengths[-1] += 1
            else:
                run_lengths.append(1)
        category = ("one_or_two_blocks" if len(run_lengths) <= 2 else "three_singleton_middle"
                    if len(run_lengths) == 3 and run_lengths[1] == 1 else "requires_factor_test")
        all_classes[category] += 1
        if category == "requires_factor_test":
            remaining.append(slots)
    assert set(remaining) == set(SHAPES) | {tuple(1 - slot for slot in shape) for shape in SHAPES}
    assert eval_pair(NATIVE, ("y", "x"))[::-1] == NATIVE == ("XyyxYYY", "YxxyXXX")
    for swap, mask in product(range(2), range(4)):
        exchanged_mask = (mask >> 1) | ((mask & 1) << 1)
        assert signed_order(AK, swap, mask)[::-1] == signed_order(AK, 1 - swap, exchanged_mask)
    return all_classes


def update_rows(source, pattern):
    rows = exponent_matrix(source)
    for slot, sign in pattern:
        rows[slot] = tuple(x + sign * y for x, y in zip(rows[slot], rows[1 - slot]))
        invert_matrix(rows)
    return rows


def projection_data(groups):
    data = []
    for held in range(2):
        projection = PROJECTIONS["AK", held]
        vanished = [evaluate_projection(word, projection) for word in (AK[held], inverse(AK[held]))]
        assert vanished == [(), ()]
        generators = [evaluate_projection(word, projection) for word in projection[2]]
        assert generators == [((0, 1),), ((1, 1),)]
        group = groups[projection[0]]
        partner = evaluate_projection(AK[1 - held], projection)
        assert len(group.cls(partner)) >= 2
        data.append([held, projection, compact(partner), compact(group.cls(partner))])
    return data


def compare_slot(group, word, partner, signs):
    status, witness = check_slot(group, word, partner, signs)
    if status == "pass" and len(signs) == 1:
        oriented = partner if signs[0] == 1 else group.inv(partner)
        by = group.conjugator(oriented, word)
        assert group.conjugate(by, oriented) == word
        witness = ["singleton_conjugator", compact(by)]
    if status == "pass" and not signs:
        assert not word
        witness = ["identity"]
    return status, witness


def run_control_shapes(groups):
    evidence = []
    for shape, swap in product(SHAPES, range(2)):
        pattern = tuple(zip(shape, (-1, 1, -1, 1)))
        target = signed_order(AK, swap, 3)
        whiskers = ("xy", "Yx", "yx", "xY")
        states = [target]
        for (slot, sign), g in reversed(tuple(zip(pattern, whiskers))):
            states.append(multiply_relator(states[-1], slot, -sign, g))
        states.reverse()
        for current, following, (slot, sign), g in zip(states, states[1:], pattern, whiskers):
            assert multiply_relator(current, slot, sign, g) == following
        scrambled = eval_pair(states[0], ("xy", "y"))
        _, basis, _, _, aligned = orient_and_lift(scrambled, update_rows(scrambled, pattern), target)
        last = shape[-1]
        held = (1 - last) ^ swap
        projection = PROJECTIONS["AK", held]
        group = groups[projection[0]]
        terminal = evaluate_projection(target[last], projection)
        projected = tuple(evaluate_projection(word, projection) for word in aligned)
        factors = reverse_factors(pattern)
        verdicts = [compare_slot(group, word, terminal, signs) for word, signs in zip(projected, factors)]
        assert any(status == "pass" for status, _ in verdicts)
        assert all(status in {"pass", "outside_factor_bound"} for status, _ in verdicts)
        evidence.append([pattern, swap, 3, whiskers, states, scrambled, basis, projected, factors, verdicts])
    return evidence


def tags():
    for (shape_index, shape), (sign_index, signs) in product(
        enumerate(SHAPES), enumerate(product((1, -1), repeat=4))
    ):
        pattern = tuple(zip(shape, signs))
        rows = update_rows(NATIVE, pattern)
        for swap, mask in product(range(2), range(4)):
            yield (8 * (16 * shape_index + sign_index) + 4 * swap + mask, pattern, rows, swap, mask)


def run():
    budget = NativeBudget()
    structural = normalized_patterns()
    groups = {orders: FreeProduct(orders, budget) for orders in ((3, 2), (3, 4))}
    terminal_data = projection_data(groups)
    control_groups = {orders: FreeProduct(orders, budget) for orders in groups}
    control_data = {"local_factor_cases": controls(control_groups), "exact_signed_routes": run_control_shapes(control_groups),
                    "placements": dict(budget.placements)}
    records, survivors = [], []
    counts, slot_counts = Counter(), Counter()
    cutoff = None
    first_failure = None
    maxima = [0, 0, 0, 0]
    for index, pattern, rows, swap, mask in tags():
        target = signed_order(AK, swap, mask)
        last = pattern[-1][0]
        held = (1 - last) ^ swap
        projection = PROJECTIONS["AK", held]
        group = groups[projection[0]]
        factors = reverse_factors(pattern)
        terminal = evaluate_projection(target[last], projection)
        matrix = basis = backwards = projected = lifted = None
        expanded = None
        tests = []
        row_cutoff = None
        try:
            budget.check_time()
            matrix, basis, backwards, expanded, lifted = orient_and_lift(NATIVE, rows, target)
            maxima[0] = max(maxima[0], *expanded)
            if lifted is None:
                raise Limit("word_cap")
            maxima[1] = max(maxima[1], *map(len, lifted))
            projection_sizes = [sum(len(projection[1]["xy".index(letter.lower())]) for letter in word)
                                for word in (*lifted, target[last])]
            maxima[2] = max(maxima[2], *projection_sizes)
            if max(projection_sizes) > WORD_CAP:
                raise Limit("word_cap")
            projected = tuple(evaluate_projection(word, projection) for word in lifted)
            maxima[3] = max(maxima[3], *map(len, projected), len(terminal))
            for slot in range(2):
                budget.check_time()
                tests.append(compare_slot(group, projected[slot], terminal, factors[slot]))
        except Limit as error:
            row_cutoff = str(error)
            if row_cutoff != "word_cap":
                cutoff = row_cutoff
        statuses = [status for status, _ in tests]
        if "fail" in statuses:
            result = "excluded"
        elif row_cutoff or "untested_elliptic_factor" in statuses:
            result = "untested"
        else:
            result = "survives"
            survivors.append([index, result, tests, list(map(compact, projected)), compact(terminal)])
        counts[held, result] += 1
        for signs, (status, _) in zip(factors, tests):
            slot_counts[held, len(signs), status] += 1
        if result == "excluded" and first_failure is None:
            slot = statuses.index("fail")
            first_failure = {"tag": index, "pattern": pattern, "target_swap": swap, "target_inversion_mask": mask,
                             "held": held, "slot": slot, "basis": basis, "signed_target": target,
                             "lifted_source": lifted, "projected_source": compact(projected[slot]),
                             "projected_source_class": compact(group.cls(projected[slot])),
                             "terminal_partner": compact(terminal), "factor_signs": factors[slot],
                             "factor_classes": [compact(group.cls(terminal if sign == 1 else group.inv(terminal)))
                                                for sign in factors[slot]]}
        records.append([index, held, factors, result, matrix, basis, backwards, lifted,
                        None if projected is None else list(map(compact, projected)), compact(terminal), tests, row_cutoff])
        if cutoff:
            break
    assert len(records) <= TAG_CAP
    files = [Path(__file__), HERE / "e36_two_factors.py", HERE / "e34_terminal_quotient.py",
             HERE / "e32_three_product.py", HERE / "e27_ledger_replay.py", HERE / "e27_e31_replay.py"]
    return {"task": "SP4-CERT-E42", "revision": "cf64966eb4d2a835fc98a1dacf6ff0387a61a717 plus signed bridge freeze",
            "source": NATIVE, "target": AK, "unsigned_shape_counts": structural,
            "normalized_shapes": SHAPES, "source_involution_generators": ("y", "x"),
            "source_involution_exchanges_relator_slots": True,
            "terminal_projection_data": terminal_data,
            "ordering": "0110 then 0101, signs lexicographic in (+,-), then swap and inversion mask",
            "bounds": {"tags": TAG_CAP, "relative_placements_including_controls": PLACEMENT_CAP,
                       "expanded_word": WORD_CAP, "seconds": TIME_CAP},
            "status": cutoff or "exhausted", "unstarted_tags": TAG_CAP - len(records),
            "max_expanded_reduced_source_and_projection": maxima,
            "placement_counts": dict(budget.placements), "controls": control_data,
            "tag_counts": [(*key, value) for key, value in sorted(counts.items())],
            "slot_counts": [(*key, value) for key, value in sorted(slot_counts.items())],
            "first_failed_join": first_failure, "surviving_tags": survivors,
            "encoding": "a/A are powers 1/2 in C3; b/c/B are powers 1/2/3 in the other factor",
            "tag_fields": ["index", "canonical_held", "factor_signs_by_slot", "result", "matrix", "basis",
                           "inverse_basis", "lifted_source", "projected_source", "terminal_partner", "slot_tests", "cutoff"],
            "tags": records, "execution": {"seconds": round(monotonic() - budget.started, 6),
                     "python": platform.python_version(), "platform": platform.platform(),
                     "sha256_by_filename": {file.name: sha256(file.read_bytes()).hexdigest() for file in files}}}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=HERE / "e42_native_four_receipt.json")
    args = parser.parse_args()
    result = run()
    rows = result.pop("tags")
    tagged = ",\n".join("    " + json.dumps(row, separators=(",", ":")) for row in rows)
    args.output.write_text(json.dumps(result, indent=2)[:-2] + ',\n  "tags": [\n' + tagged + "\n  ]\n}\n")
    print(json.dumps({key: result[key] for key in ("status", "unstarted_tags", "tag_counts", "slot_counts",
                                                   "placement_counts", "first_failed_join", "surviving_tags", "execution")}))


if __name__ == "__main__":
    main()
