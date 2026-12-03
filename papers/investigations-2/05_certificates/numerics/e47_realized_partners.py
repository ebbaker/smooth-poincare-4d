"""Mount the three literal E45 surfaces and test their realized partners."""

import argparse
from collections import Counter
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import platform
from time import monotonic

from e25_interleaved import ExactLedger, result
from e27_ledger_replay import eval_pair, replay, require_inverse
from e41_marked_arc_replay import Solver, Stop, exponent, inverse, reduce, rotation, state
from e45_control_middle_replay import based_surface, canonical_conjugator, expand_lists

HERE = Path(__file__).resolve().parent
E45 = HERE / "e45_control_middle_replay_receipt.json"
E45_SHA = "3ef9fee712a9e6437fd42f6c05ed7b35a468061b8493568966b39b6df4f11931"
SELECTED = ((168, 1), (219, 1), (182, 0))
P1 = ("XyyxYYY", "YxxyXXX")
P4 = ("XyyyxYYYY", "XYxxY")
SIGNS = (1, -1)
WORD_LIMIT = 15_000
LEDGER_LIMIT = 25_000
ATTEMPT_LIMIT = 300_000
STATE_LIMIT = 100_000
SECONDS = 600


class Budget:
    def __init__(self):
        self.started = monotonic()
        self.ledger_ops = 0
        self.max_raw_word = 0

    def check(self, *sizes):
        if monotonic() - self.started >= SECONDS:
            raise Stop("time")
        if sizes:
            self.max_raw_word = max(self.max_raw_word, *sizes)
            if max(sizes) > WORD_LIMIT:
                raise Stop("word")

    def ledger(self, *sizes):
        self.check(*sizes)
        if self.ledger_ops >= LEDGER_LIMIT:
            raise Stop("ledger")
        self.ledger_ops += 1


class BoundedSolver(Solver):
    def attempt(self, label):
        self.check_time()
        if self.count["endpoints"] + self.count["subsets"] >= ATTEMPT_LIMIT:
            raise Stop("attempts")
        self.count[label] += 1


class Ledger(ExactLedger):
    def __init__(self, words, budget):
        super().__init__(words)
        self.start = tuple(words)
        self.budget = budget

    def record(self, move, index=None, argument=None):
        sizes = ()
        if move == "right_multiply":
            sizes = (len(self.pair[index]) + len(self.pair[argument]),)
        if move == "conjugate":
            sizes = (len(self.pair[index]) + 2,)
        self.budget.ledger(*sizes)
        super().record(move, index, argument)

    def basis(self, basis, inverse_basis):
        sizes = tuple(sum(len(basis["xy".index(c.lower())]) for c in word)
                      for word in self.pair)
        compositions = tuple(sum(len(substitution["xy".index(c.lower())]) for c in word)
                             for words, substitution in ((basis, inverse_basis),
                                                         (inverse_basis, basis)) for word in words)
        self.budget.ledger(*sizes, *compositions)
        super().basis(basis, inverse_basis)

    def certificate(self):
        checked = result(self.start, self)
        # Keep the saved half-ledger fixed if a passing splice extends this ledger.
        for key in ("end", "steps", "product_replaced_original_relators"):
            checked[key] = list(checked[key])
        assert replay(self.start, checked)[0] == tuple(self.pair)
        return checked


def signed(word, sign):
    assert sign in SIGNS
    return word if sign == 1 else inverse(word)


def checked_reduce(budget, *pieces):
    joined = "".join(pieces)
    budget.check(len(joined))
    return reduce(joined)


def conjugated(word, by, budget):
    return checked_reduce(budget, by, word, inverse(by))


def conjugate_slot(ledger, slot, by):
    by = reduce(by)
    want = conjugated(ledger.pair[slot], by, ledger.budget)
    for letter in reversed(by):
        ledger.record("conjugate", slot, letter)
    assert ledger.pair[slot] == want


def apply_product(ledger, slot, sign, whisker):
    partner = 1 - slot
    start = tuple(ledger.pair)
    whisker = reduce(whisker)
    expected_factor = conjugated(signed(start[partner], sign), whisker, ledger.budget)
    expected_changed = checked_reduce(ledger.budget, start[slot], expected_factor)
    begin = len(ledger.steps)
    if sign == -1:
        ledger.record("invert", partner)
    conjugate_slot(ledger, partner, whisker)
    assert ledger.pair[partner] == expected_factor
    multiplication = len(ledger.steps)
    ledger.record("right_multiply", slot, partner)
    conjugate_slot(ledger, partner, inverse(whisker))
    if sign == -1:
        ledger.record("invert", partner)
    assert ledger.pair[slot] == expected_changed
    assert ledger.pair[partner] == start[partner]
    return {"slot": slot, "sign": sign, "whisker": whisker, "before": start,
            "after": tuple(ledger.pair), "based_factor": expected_factor,
            "steps_half_open": [begin, len(ledger.steps)],
            "right_multiply_step": multiplication}


def realize(ledger, held, updates, labels, whiskers):
    """Use the literal factor order of the frozen surface in the live basis."""
    start = tuple(ledger.pair)
    assert len(updates) == 2 and updates[0][0] != updates[1][0]
    assert labels == expand_lists(updates)[held]
    assert labels[0] == (held, 1)
    assert len(labels) == len(whiskers)
    factors = tuple(conjugated(signed(start[index], sign), by, ledger.budget)
                    for (index, sign), by in zip(labels, whiskers))
    common = checked_reduce(ledger.budget, *factors)
    base = len(ledger.steps)
    first_basing = whiskers[0]
    conjugate_slot(ledger, held, first_basing)
    assert ledger.pair[held] == factors[0]
    if updates[0][0] == held:
        assert len(whiskers) == 2
        r, s = whiskers[1], ""
    else:
        assert len(whiskers) == 3
        # B names the selected slot and A the other. Identify the trailing leaves by slot.
        leaf = {index: by for (index, _), by in zip(labels[1:], whiskers[1:])}
        s = leaf[1 - held]
        r = checked_reduce(ledger.budget, inverse(s), leaf[held], inverse(first_basing))
    paths = [apply_product(ledger, slot, sign, by)
             for (slot, sign), by in zip(updates, (r, s))]
    assert ledger.pair[held] == common
    return {"literal_start": start, "factor_labels": labels, "factor_whiskers": whiskers,
            "oriented_based_factors": factors, "initial_named_slot_whisker": first_basing,
            "initial_basing_steps_half_open": [base, paths[0]["steps_half_open"][0]],
            "products": paths, "middle": tuple(ledger.pair)}


def reverse_certificate(ledger):
    reverse = Ledger(ledger.pair, ledger.budget)
    reverse.reverse_moves(ledger)
    assert tuple(reverse.pair) == ledger.start
    return reverse.certificate()


def splice_tests(held_word, u, v, solver, budget):
    trials = []
    for extra in (False, True):
        for delta, eta, epsilon in product(SIGNS, SIGNS, SIGNS if extra else (0,)):
            u_signed, v_signed = signed(u, delta), signed(v, eta)
            words = ((u_signed, signed(held_word, epsilon), inverse(v_signed))
                     if extra else (u_signed, inverse(v_signed)))
            budget.check(*map(len, words))
            exponent_sum = tuple(map(sum, zip(*map(exponent, words))))
            case = {"signs": [delta, epsilon, eta], "oriented_input": words,
                    "exponent_sum": exponent_sum}
            if exponent_sum != (0, 0):
                case["outcome"] = "abelian_mismatch"
            elif not extra:
                classes = tuple(map(rotation, (u_signed, v_signed)))
                case["classes"] = classes
                case["outcome"] = "pass" if classes[0] == classes[1] else "oriented_class_mismatch"
            else:
                classes = state(words)
                before = solver.count.copy()
                accepted = solver.solve(classes)
                case["counts"] = dict(solver.count - before)
                case["classes"] = classes
                case["outcome"] = "pass" if accepted else "oriented_pants_obstruction"
                if accepted:
                    case["witness"] = based_surface(solver, {
                        "boundary": words,
                        "coordinates": {"basis": ("x", "y"), "inverse_basis": ("x", "y"),
                                        "cyclic": classes},
                    })
            trials.append(case)
    assert len(trials) == 12
    return trials


def extend_if_passes(left, right, held, trial):
    other = 1 - held
    delta, epsilon, eta = trial["signs"]
    if delta == -1:
        left.record("invert", other)
    if epsilon:
        first, fixed, terminal = trial["witness"]["literal_whiskers"]
        conjugate_slot(left, other, first)
        apply_product(left, other, epsilon, fixed)
        conjugate_slot(left, other, inverse(terminal))
    else:
        u, first = canonical_conjugator(left.pair[other])
        v, second = canonical_conjugator(signed(right.pair[other], eta))
        assert u == v
        conjugate_slot(left, other, reduce(second + inverse(first)))
    if eta == -1:
        left.record("invert", other)
    assert left.pair == right.pair
    left.reverse_moves(right)
    assert tuple(left.pair) == P4
    return left.certificate()


def mount(entry, row, solver, budget):
    held = row["slot"]
    updates = tuple(map(tuple, entry["schedule"]))
    backwards = tuple((slot, -sign) for slot, sign in reversed(updates[2:]))
    left_labels = tuple(map(tuple, row["source_factors"]))
    right_labels = tuple(map(tuple, row["target_factors"]))
    words = tuple(row["boundary"])
    whiskers = tuple(row["witness"]["literal_whiskers"])
    identity = tuple(conjugated(word, by, budget) for word, by in zip(words, whiskers))
    raw_identity = "".join(by + word + inverse(by) for word, by in zip(words, whiskers))
    budget.check(len(raw_identity))
    assert raw_identity == row["witness"]["literal_identity"]
    assert checked_reduce(budget, *identity) == ""
    first = len(left_labels)
    assert first + len(right_labels) == len(words) == len(whiskers)
    forward = Ledger(P1, budget)
    basis, inverse_basis = tuple(entry["basis"]), tuple(entry["inverse_basis"])
    require_inverse(basis, inverse_basis)
    forward.basis(basis, inverse_basis)
    assert forward.pair == entry["aligned"] and eval_pair(forward.pair, inverse_basis) == P1
    reverse = Ledger(P4, budget)
    if entry["target_swap"]:
        reverse.record("swap")
    for slot in range(2):
        if entry["target_mask"] & (1 << slot):
            reverse.record("invert", slot)
    assert reverse.pair == entry["target"]
    assert words == (
        *(signed(forward.pair[index], sign) for index, sign in left_labels),
        *(signed(reverse.pair[index], -sign) for index, sign in reversed(right_labels)),
    )
    left_mount = realize(forward, held, updates[:2], left_labels, whiskers[:first])
    right_mount = realize(reverse, held, backwards, right_labels, whiskers[first:][::-1])
    shared = forward.pair[held]
    assert shared == reverse.pair[held]
    u, v = forward.pair[1 - held], reverse.pair[1 - held]
    h_vector, u_vector, v_vector = map(exponent, (shared, u, v))
    assert u_vector == v_vector
    assert abs(h_vector[0] * u_vector[1] - h_vector[1] * u_vector[0]) == 1
    trials = splice_tests(shared, u, v, solver, budget)
    passing = next((trial for trial in trials if trial["outcome"] == "pass"), None)
    assert all(trial["outcome"] == "abelian_mismatch" for trial in trials if trial["signs"][1])
    record = {"tag": entry["tag"], "slot": held, "schedule": updates, "reverse_schedule": backwards,
              "basis": basis, "inverse_basis": inverse_basis, "target_swap": entry["target_swap"],
              "target_mask": entry["target_mask"], "literal_boundary": words,
              "literal_surface_whiskers": whiskers, "fully_based_surface_identity": raw_identity,
              "shared_H": shared, "partners": [u, v], "exponent_vectors_H_U_V": [
                  h_vector, u_vector, v_vector],
              "left_mount": left_mount, "right_mount": right_mount,
              "left_ledger": forward.certificate(), "right_ledger": reverse.certificate(),
              "left_inverse_ledger": reverse_certificate(forward),
              "right_inverse_ledger": reverse_certificate(reverse), "splice_rows": trials}
    record["full_bridge"] = extend_if_passes(forward, reverse, held, passing) if passing else None
    return record


def execute():
    budget = Budget()
    solver = BoundedSolver(budget.started)
    raw = E45.read_bytes()
    assert sha256(raw).hexdigest() == E45_SHA
    data = json.loads(raw)
    assert tuple(data["source_native"]) == P1 and tuple(data["target"]) == P4
    wanted = {(entry["tag"], row["slot"]): (entry, row) for entry in data["rows"]
              if entry["class"] == "P1" for row in entry["rows"] if row["result"] == "pass"}
    assert set(wanted) == set(SELECTED)
    records = []
    cutoff = None
    for key in SELECTED:
        try:
            records.append(mount(*wanted[key], solver, budget))
        except Stop as error:
            cutoff = {"tag_and_slot": key, "reason": str(error)}
            break
    counts = Counter(row["outcome"] for record in records for row in record["splice_rows"])
    files = [Path(__file__), E45, *(HERE / filename for filename in (
        "e25_interleaved.py", "e23_k3_control.py", "e18_ak_orbit_replay.py",
        "e27_ledger_replay.py", "e41_marked_arc_replay.py", "e45_control_middle_replay.py"))]
    return {"task": "SP4-CERT-E47",
            "input_revision": "cf64966eb4d2a835fc98a1dacf6ff0387a61a717 plus E45 receipt",
            "source": P1, "target": P4, "selected_tag_and_slots": SELECTED,
            "mount_convention": "Keep the original other slot literally based. When the selected "
                                "slot is updated first, take the unconstrained second whisker empty.",
            "splice_sign_order": ["U", "H", "V"],
            "caps": {"ledger_operations": LEDGER_LIMIT, "raw_symbols": WORD_LIMIT,
                     "cut_attempts": ATTEMPT_LIMIT, "nontrivial_states": STATE_LIMIT,
                     "seconds": SECONDS, "splice_comparisons": 36},
            "status": "exhausted" if cutoff is None else "cutoff", "cutoff": cutoff,
            "ledger_operations_including_inverse_replays": budget.ledger_ops,
            "max_raw_symbols": max(budget.max_raw_word, solver.max_word),
            "search_counts": dict(solver.count), "splice_counts": counts,
            "mounts": records,
            "execution": {"python": platform.python_version(), "platform": platform.platform(),
                          "seconds": monotonic() - budget.started,
                          "sha256_by_filename": {file.name: sha256(file.read_bytes()).hexdigest()
                                                  for file in files}}}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=HERE / "e47_realized_partners_receipt.json")
    args = parser.parse_args()
    receipt = execute()
    output = json.dumps(receipt, separators=(",", ":")) + "\n"
    if len(output.encode()) >= 1024**2:
        raise ValueError("Receipt exceeds repository size limit")
    args.output.write_text(output)
    print(json.dumps({key: receipt[key] for key in ("status", "splice_counts", "max_raw_symbols")}))


if __name__ == "__main__":
    main()
