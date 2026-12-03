"""Realize and test the five stored changed-source positive midpoint surfaces."""

import argparse
from collections import Counter
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import platform
from time import monotonic

from e27_ledger_replay import eval_pair, require_inverse
from e34_terminal_quotient import HERE, K3, SOURCE, signed_order
from e45_control_middle_replay import expand_lists
from e47_realized_partners import (
    Budget, Ledger, Stop, checked_reduce, conjugated, exponent, inverse, realize, reduce, reverse_certificate, signed,
)
from e51_held_mount import (
    IDENTITY_LIFT, PHASE_CAP, PRIMES, WORD_CAP, Mount, code, determinant, mat_det, mat_inv, mat_trace,
    matrix_collections, replay_half, value,
)


PAIR_CAP = 300_000
LEDGER_CAP = 50_000
TIME_CAP = 600
SELECTED = (("E40", 34), ("E40", 81), ("E49", 876), ("E49", 972), ("E49", 1567))
PINS = {
    "e40_marked_letter_receipt.json": "42f1ee18e1234d30ade0c449eed6db2ee9e552fe271ef5cecedca2b962f15e1b",
    "e49_prefix_control_four_receipt.json": "40d8a28aae25fce2a958a1f5e85ef06bc5229abdfdd7c66a04c8d0d68ec6c3af",
    "e51_held_mount_receipt.json": "bafc9887ce31280e3a3584b42629dafc9f10613b4ee6600ee3e9269eea8b363f",
    "e52_held_mount_replay_receipt.json": "02e19950f063ab6884e3e4a38b50014d6754079b404a34bb86ca33af05f1bb34",
}


class PrefixBudget(Budget):
    def ledger(self, *sizes):
        self.check(*sizes)
        if self.ledger_ops >= LEDGER_CAP:
            raise Stop("ledger")
        self.ledger_ops += 1


def pinned(name):
    data = (HERE / name).read_bytes()
    if sha256(data).hexdigest() != PINS[name]:
        raise ValueError(f"Unexpected source bytes for {name}")
    return json.loads(data)


def inputs():
    e40 = pinned("e40_marked_letter_receipt.json")
    e49 = pinned("e49_prefix_control_four_receipt.json")
    assert tuple(e40["source"]) == tuple(e49["source"]) == SOURCE
    assert tuple(e40["target"]) == tuple(e49["target"]) == K3
    results = {}
    for entry in e40["tags"]:
        first = entry["first_slot"]
        order = slice(None, None, -1 if first else 1)
        slots = (first, 1 - first, first, 1 - first)
        schedule = tuple(zip(slots, entry["signs"]))
        for row in entry["rows"]:
            if row["result"] != "pass":
                continue
            assert row["equation"] == "K"
            reorder = (0, 1, 2, 4, 3) if entry["signs"][1] == 1 else (0, 2, 1, 4, 3)
            results["E40", entry["tag"]] = {
                "tag": entry["tag"], "tag_scope": "E40 alternating local", "held_slot": 1 - first,
                "basis": tuple(entry["basis"]), "inverse_basis": tuple(entry["inverse_basis"]),
                "schedule": schedule, "target_swap": entry["target_swap"], "target_mask": entry["target_inversion_mask"],
                "aligned": tuple(entry["source_update_order"][order]), "target": tuple(entry["target_update_order"][order]),
                "stored_boundary": tuple(row["boundary_words"]), "desired_stored_ids": reorder,
                "stored_whiskers": row["certificate"]["ordered_boundary_indices_and_whiskers"],
            }
    for entry in e49["surfaces"]:
        assert entry["kind"] in {"E40", "E45", "new_double"}
        data = entry["data"]
        for row in entry["rows"]:
            if row["result"] != "pass":
                continue
            assert entry["kind"] == "new_double" and row["boundaries"] == 4
            plan, = (p for p in entry["plans"] if p["slot"] == row["slot"])
            results["E49", data["tag"]] = {
                "tag": data["tag"], "tag_scope": "E49 four-product global", "held_slot": row["slot"],
                "basis": tuple(data["basis"]), "inverse_basis": tuple(data["inverse_basis"]),
                "schedule": tuple(map(tuple, data["schedule"])), "target_swap": data["target_swap"],
                "target_mask": data["target_inversion_mask"], "aligned": tuple(data["source"]),
                "target": tuple(data["target"]), "stored_boundary": tuple(plan["original_words"]),
                "desired_stored_ids": tuple(range(4)),
                "stored_whiskers": row["certificate"]["original_boundary_indices_and_whiskers"],
                "stored_nielsen": (plan["shortening"], plan["undo_shortening"]),
                "stored_midpoint": row["mounts"]["midpoint"],
            }
    assert set(results) == set(SELECTED)
    return [results[key] for key in SELECTED]


def order_whiskers(record, budget):
    words = record["stored_boundary"]
    terms = list(map(tuple, record["stored_whiskers"]))
    assert sorted(label for label, _ in terms) == list(range(len(words)))
    assert not checked_reduce(budget, *(conjugated(words[index], by, budget) for index, by in terms))
    steps = []
    for i, label in enumerate(record["desired_stored_ids"]):
        position = next(j for j, (index, _) in enumerate(terms) if index == label)
        while position > i:
            left_id, left_by = terms[position - 1]
            right_id, right_by = terms[position]
            right_factor = conjugated(words[right_id], right_by, budget)
            replacement = checked_reduce(budget, inverse(right_factor), left_by)
            left_factor = conjugated(words[left_id], left_by, budget)
            moved_left = conjugated(words[left_id], replacement, budget)
            assert checked_reduce(budget, left_factor, right_factor) == checked_reduce(budget, right_factor, moved_left)
            terms[position - 1:position + 1] = ((right_id, right_by), (left_id, replacement))
            steps.append([position - 1, left_id, right_id, left_by, right_by, replacement])
            position -= 1
    ordered = tuple(words[index] for index, _ in terms)
    whiskers = tuple(by for _, by in terms)
    assert not checked_reduce(budget, *(by + word + inverse(by) for word, by in zip(ordered, whiskers)))
    return ordered, whiskers, steps


def compact_ledger(record):
    steps = []
    states = sha256()
    for move in record["steps"]:
        kind = move["move"]
        if kind == "basis":
            steps.append([kind, move["basis"], move["inverse_basis"]])
        elif kind == "swap":
            steps.append([kind])
        elif kind == "invert":
            steps.append([kind, move["relator_index"]])
        else:
            assert kind in {"right_multiply", "conjugate"}
            steps.append([kind, move["relator_index"], move["argument"]])
        states.update((json.dumps(move["after"], separators=(",", ":")) + "\n").encode())
    return {**record, "steps": steps, "sha256_after_states_jsonl": states.hexdigest()}


def mount(record, budget):
    held = record["held_slot"]
    schedule = record["schedule"]
    reverse = tuple((slot, -orientation) for slot, orientation in reversed(schedule[2:]))
    ordered, whiskers, swaps = order_whiskers(record, budget)
    f_labels, r_labels = expand_lists(schedule[:2])[held], expand_lists(reverse)[held]
    assert len(f_labels) + len(r_labels) == len(ordered)
    require_inverse(record["basis"], record["inverse_basis"])

    forward, backward = Ledger(SOURCE, budget), Ledger(K3, budget)
    forward.basis(record["basis"], record["inverse_basis"])
    if record["target_swap"]:
        backward.record("swap")
    for slot in range(2):
        if record["target_mask"] & (1 << slot):
            backward.record("invert", slot)
    assert tuple(forward.pair) == record["aligned"] and eval_pair(forward.pair, record["inverse_basis"]) == SOURCE
    assert tuple(backward.pair) == record["target"] == signed_order(K3, record["target_swap"], record["target_mask"])
    assert ordered == (*(signed(forward.pair[index], eps) for index, eps in f_labels),
                       *(signed(backward.pair[index], -eps) for index, eps in reversed(r_labels)))
    left = realize(forward, held, schedule[:2], f_labels, whiskers[:len(f_labels)])
    right = realize(backward, held, reverse, r_labels, whiskers[len(f_labels):][::-1])
    assert replay_half(record["aligned"], held, schedule[:2], left) == tuple(forward.pair)
    assert replay_half(record["target"], held, reverse, right) == tuple(backward.pair)
    H, U, V = forward.pair[held], forward.pair[1 - held], backward.pair[1 - held]
    assert H == backward.pair[held]
    if "stored_midpoint" in record:
        assert H == record["stored_midpoint"]
    vector_H, vector_U, vector_V = map(exponent, (H, U, V))
    assert vector_U == vector_V and abs(determinant(vector_H, vector_U)) == 1
    # The coefficient of H cannot be nonzero in any signed partner match.
    assert all(tuple(delta*u + eps*h - eta*v for h, u, v in zip(vector_H, vector_U, vector_V)) != (0, 0)
               for delta, eps, eta in product((1, -1), repeat=3))
    ledgers = [forward.certificate(), backward.certificate(), reverse_certificate(forward), reverse_certificate(backward)]
    assert sum(ledger["move_counts"]["right_multiply"] for ledger in ledgers) == 8
    return {**record, "ordered_boundary": ordered, "literal_whiskers": whiskers, "hurwitz_steps": swaps,
            "reverse_schedule": reverse, "left_mount": left, "right_mount": right, "held": H,
            "native_partner": U, "control_partner": V, "exponent_vectors_H_U_V": (vector_H, vector_U, vector_V),
            "ledger_names": ("left", "right", "left_inverse", "right_inverse"),
            "ledgers": [compact_ledger(ledger) for ledger in ledgers]}


def old_matrices():
    result = {}
    for source in ("E51", "E52"):
        filename = "e51_held_mount_receipt.json" if source == "E51" else "e52_held_mount_replay_receipt.json"
        receipt = pinned(filename)
        for mount in receipt["mounts"]:
            witnesses = ([candidate["witness"] for candidate in mount["signed_candidates"]] if source == "E51"
                         else list(mount["witnesses"].values()))
            for witness in witnesses:
                if witness:
                    entry = (witness["prime"], tuple(witness["x"]), tuple(witness["y"]))
                    result.setdefault(entry, []).append([source, mount["tag"]])
    return result


def exact_seed(mount, prime, x, y, images):
    assert mat_det(x, prime) == mat_det(y, prime) == 1
    values = [value(code(word), images, prime) for word in (mount.held, mount.native, mount.target)]
    return [*values, [mat_trace(matrix, prime) for matrix in values[1:]]]


def matrix_search(mounts, started, progress):
    spent = Counter()
    checked = {mount.raw["tag"]: set() for mount in mounts}
    pool = old_matrices()
    cross_checks = []

    def evaluate(mount, assignment, mode):
        used = checked[mount.raw["tag"]]
        if assignment in used:
            return False, False, []
        if sum(spent.values()) == PAIR_CAP:
            raise Stop("matrix_pair_cap")
        if monotonic() - started >= TIME_CAP:
            raise Stop("time_cap")
        used.add(assignment)
        spent[mode] += 1
        prime, x, y = assignment
        images = x, mat_inv(x, prime), y, mat_inv(y, prime)
        previous = len(mount.witnesses)
        hit = mount.compare(prime, x, y, images)
        gained = len(mount.witnesses) != previous
        raw_images = exact_seed(mount, prime, x, y, images) if mode != "enumeration" else []
        if gained and progress:
            print(json.dumps({"mount": mount.raw["tag"], "prime": prime, "mode": mode,
                              "matrix_pairs": sum(spent.values()), "witnesses": list(mount.witnesses.values())}), flush=True)
        return hit, gained, raw_images

    def test_pool(assignment, provenance, mode):
        for mount in mounts:
            hit, gained, raw = evaluate(mount, assignment, mode)
            if raw:
                cross_checks.append({"provenance": provenance, "assignment": assignment, "mount": mount.raw["tag"],
                                     "held_identity": hit, "new_witness": gained, "raw_H_U_V_and_traces": raw})

    cutoff = None
    position = {"phase": "source_seed_pool"}
    try:
        for assignment, provenance in pool.items():
            test_pool(assignment, provenance, "prior_seed")
        for phase in ("identity", "remaining_stabilizers"):
            for prime in PRIMES:
                x_reps, y_values = matrix_collections(prime)
                total = len(x_reps) * len(y_values)
                for mount in mounts:
                    if not mount.search_remaining() or phase == "identity" and IDENTITY_LIFT in mount.witnesses:
                        continue
                    field = mount.coverage.setdefault(prime, {"total": total, "scanned": 0, "tested": 0,
                                                              "already_cross_tested": 0, "relator_hits": 0})
                    for index in range(field["scanned"], total):
                        position = {"phase": phase, "prime": prime, "tag": mount.raw["tag"], "index": index}
                        x, y = x_reps[index // len(y_values)], y_values[index % len(y_values)]
                        assignment = (prime, x, y)
                        duplicate = assignment in checked[mount.raw["tag"]]
                        hit, gained, _ = evaluate(mount, assignment, "enumeration")
                        field["scanned"] += 1
                        field["relator_hits"] += hit
                        field["already_cross_tested"] += int(duplicate)
                        field["tested"] += int(not duplicate)
                        if gained:
                            test_pool(assignment, [["E53", mount.raw["tag"]]], "new_witness_cross_check")
                        if not mount.search_remaining() or phase == "identity" and IDENTITY_LIFT in mount.witnesses:
                            break
    except Stop as error:
        cutoff = {**position, "reason": str(error)}
    assert sum(spent.values()) == sum(map(len, checked.values()))
    return {"counts": dict(spent), "prior_pool": [[assignment, provenance] for assignment, provenance in pool.items()],
            "cross_checks": cross_checks, "cutoff": cutoff}


def run(progress=False):
    budget = PrefixBudget()
    raw, cutoff = [], None
    for record in inputs():
        try:
            raw.append(mount(record, budget))
        except Stop as error:
            cutoff = {"phase": "mount", "tag": record["tag"], "reason": str(error)}
            break
    mounts = [Mount(record) for record in raw]
    matrix = matrix_search(mounts, budget.started, progress) if cutoff is None else {"cutoff": cutoff}
    results = [item.result() for item in mounts]
    first_unresolved = next((item["tag"] for item in results if item["signed_stabilizer_scope"] == "unresolved"), None)
    files = [Path(__file__)] + [HERE / name for name in (
        "e27_ledger_replay.py", "e45_control_middle_replay.py", "e47_realized_partners.py", "e51_held_mount.py")]
    return {"task": "SP4-CERT-E53", "source": SOURCE, "target": K3, "surface_scope": SELECTED,
            "bounds": {"surfaces": 5, "ledger_operations": LEDGER_CAP, "matrix_pairs": PAIR_CAP,
                       "stable_phases_per_orientation": PHASE_CAP, "expanded_letters": WORD_CAP,
                       "seconds": TIME_CAP, "primes": PRIMES},
            "ledger_step_encoding": "basis: [name,basis,inverse]; swap: [name]; invert: [name,slot]; conjugate/right_multiply: [name,slot,arg]",
            "ledger_operations_charged": budget.ledger_ops,
            "max_raw_mount_word": budget.max_raw_word,
            "matrix": matrix, "mounts": results,
            "counts": {"fixed": Counter(item["fixed_basis"] for item in results),
                       "stabilizer": Counter(item["signed_stabilizer_scope"] for item in results)},
            "first_unresolved": first_unresolved,
            "hashes": {**PINS, **{file.name: sha256(file.read_bytes()).hexdigest() for file in files}},
            "execution": {"seconds": round(monotonic() - budget.started, 6), "python": platform.python_version(),
                          "platform": platform.platform()}}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=HERE / "e53_prefix_mounts_receipt.json")
    parser.add_argument("--progress", action="store_true")
    args = parser.parse_args()
    result = run(args.progress)
    payload = json.dumps(result, separators=(",", ":")) + "\n"
    if len(payload.encode()) >= 1024**2:
        raise ValueError("Receipt exceeds the tracked-source size bound")
    args.output.write_text(payload)
    print(json.dumps({"counts": result["counts"], "matrix_count": result["matrix"].get("counts"),
                      "cutoff": result["matrix"]["cutoff"], "first_unresolved": result["first_unresolved"],
                      "ledger_operations": result["ledger_operations_charged"], "execution": result["execution"]}))


if __name__ == "__main__":
    main()
