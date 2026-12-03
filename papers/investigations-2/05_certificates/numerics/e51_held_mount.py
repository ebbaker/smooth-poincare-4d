"""CERT E51: exact held-relator trace tests and signed outer stabilizers."""

import argparse
from collections import Counter
from functools import lru_cache
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import platform
from time import monotonic

from e27_ledger_replay import require_inverse
from e32_three_product import lift_with_inverse
from e34_terminal_quotient import signed_order
from e40_marked_letter import HERE, K3, NATIVE, canonical_word, exponent, inverse, reduce_word
from e44_native_control_middle import size_before_reduction, substitute


PRIMES = (2, 3, 5, 7, 11, 13, 17)
PAIR_CAP = 350_000
WORD_CAP = 15_000
PHASE_CAP = 128
TIME_CAP = 600
TARGETS = ((168, 1), (219, 1), (182, 0))
ONE = (1, 0, 0, 1)
GENERATORS = ("x", "y")
IDENTITY_LIFT = (1, 1, 0)
PINS = {
    "e47_realized_partners_receipt.json": "969b46b6d7ede64764dff8640c78a951aa507e37a22fc38aeae0a405f13490c6",
    "e48_realized_partner_replay_receipt.json": "be2b033b74fe4cb90349942229976095e89095b091dbf182fb19722e7e39155f",
}


def read_pinned(name):
    data = (HERE / name).read_bytes()
    if sha256(data).hexdigest() != PINS[name]:
        raise ValueError(f"Unexpected input bytes: {name}")
    return json.loads(data)


def compose_conjugate(word, by):
    return reduce_word(by + word + inverse(by))


def replay_half(start, slot, schedule, record):
    assert tuple(record["literal_start"]) == start
    live = list(start)
    live[slot] = compose_conjugate(live[slot], record["initial_named_slot_whisker"])
    for (updated, eps), operation in zip(schedule, record["products"], strict=True):
        assert (operation["slot"], operation["sign"]) == (updated, eps)
        assert tuple(live) == tuple(operation["before"])
        multiplier = live[1 - updated]
        if eps == -1:
            multiplier = inverse(multiplier)
        factor = compose_conjugate(multiplier, operation["whisker"])
        assert operation["based_factor"] == factor
        live[updated] = reduce_word(live[updated] + factor)
        assert tuple(live) == tuple(operation["after"])
    assert tuple(live) == tuple(record["middle"])
    return tuple(live)


def inputs():
    canonical = read_pinned("e47_realized_partners_receipt.json")
    replay = read_pinned("e48_realized_partner_replay_receipt.json")
    assert tuple(canonical["source"]) == NATIVE and tuple(canonical["target"]) == K3
    assert tuple((mount["tag"], mount["slot"]) for mount in canonical["mounts"]) == TARGETS
    assert tuple((mount["tag"], mount["slot"]) for mount in replay["mounts"]) == TARGETS
    results = []
    for mount, check in zip(canonical["mounts"], replay["mounts"], strict=True):
        tag, slot = mount["tag"], mount["slot"]
        basis, backwards = tuple(mount["basis"]), tuple(mount["inverse_basis"])
        require_inverse(basis, backwards)
        aligned = substitute(NATIVE, basis)
        ordered_target = signed_order(K3, mount["target_swap"], mount["target_mask"])
        assert aligned == tuple(check["aligned_source"]) and ordered_target == tuple(check["target"])
        assert tuple(mount["left_ledger"]["start"]) == NATIVE and tuple(mount["right_ledger"]["start"]) == K3
        schedule = tuple(map(tuple, mount["schedule"]))
        reverse = tuple((slot, -eps) for slot, eps in reversed(schedule[2:]))
        assert reverse == tuple(map(tuple, mount["reverse_schedule"]))
        left = replay_half(aligned, slot, schedule[:2], mount["left_mount"])
        right = replay_half(ordered_target, slot, reverse, mount["right_mount"])
        assert left == tuple(mount["left_ledger"]["end"]) == tuple(check["left"]["after_second"])
        assert right == tuple(mount["right_ledger"]["end"]) == tuple(check["right"]["after_second"])
        held = mount["shared_H"]
        native, control = mount["partners"]
        assert left[slot] == right[slot] == held == check["shared_H"]
        assert (left[1 - slot], right[1 - slot]) == (native, control) == tuple(check["partners"])
        assert tuple(map(exponent, (held, native, control))) == tuple(map(tuple, mount["exponent_vectors_H_U_V"]))
        results.append({"tag": tag, "slot": slot, "held": held, "native_partner": native,
                        "control_partner": control, "basis": basis, "inverse_basis": backwards,
                        "literal_source": NATIVE, "literal_target": K3, "aligned_source": aligned,
                        "signed_ordered_target": ordered_target, "schedule": schedule})
    return results


def bezout(left, right):
    first, second = (1, 0), (0, 1)
    while right:
        quotient, remainder = divmod(left, right)
        first, second = second, tuple(a - quotient * b for a, b in zip(first, second))
        left, right = right, remainder
    assert abs(left) == 1
    return tuple(left * entry for entry in first)


def determinant(left, right):
    return left[0] * right[1] - left[1] * right[0]


def power(char, amount):
    return (char if amount >= 0 else char.swapcase()) * abs(amount)


def signed_cyclic(word):
    return min(canonical_word(word)[0], canonical_word(inverse(word))[0])


def phases(word):
    """The stable-letter signs and following exponents in one cyclic period."""
    core = canonical_word(word)[0]
    indices = [index for index, char in enumerate(core) if char in "yY"]
    if not indices:
        return ()
    doubled = core + core
    return tuple((1 if core[index] == "y" else -1, exponent(doubled[index + 1:following])[0])
                 for index, following in zip(indices, indices[1:] + [indices[0] + len(core)]))


def triangular(eta, delta, shear):
    forward = (power("x", eta), power("x", shear) + power("y", delta))
    if delta == 1:
        backward = (power("x", eta), power("x", -eta * shear) + "y")
    else:
        backward = (power("x", eta), "Y" + power("x", eta * shear))
    return forward, backward


def stabilizer(held):
    hx, hy = exponent(held)
    u, v = bezout(hx, hy)
    matrix = [(u, -hy), (v, hx)]
    normalization, undo = lift_with_inverse(matrix)
    if size_before_reduction(held, normalization) > WORD_CAP:
        return {"status": "normalization_word_cap", "normalization": normalization,
                "inverse_normalization": undo, "qualifying": {IDENTITY_LIFT: GENERATORS}}
    normal = substitute((held,), normalization)[0]
    assert exponent(normal) == (1, 0)
    source = phases(normal)
    sameness = next((i for i, (sigma, _) in enumerate(source) if sigma == source[(i + 1) % len(source)][0]), None)
    receipt = {"normalization": normalization, "inverse_normalization": undo, "normal_held": normal,
               "cyclic_phase_count": len(source), "anchor": sameness, "phase_tests": 0,
               "compatible_sign_phases": 0, "word_cap_candidates": []}
    qualifying = {IDENTITY_LIFT: GENERATORS}
    if sameness is None:
        return {**receipt, "status": "infinite_pure_shears", "qualifying": qualifying}
    matching = {}
    for eta, delta in product((1, -1), repeat=2):
        for orientation in (1, -1):
            target = phases(normal if orientation == 1 else inverse(normal))
            assert len(target) == len(source)
            for shift in range(min(len(target), PHASE_CAP)):
                receipt["phase_tests"] += 1
                aligned = target[shift:] + target[:shift]
                if any(delta * sigma != tau for (sigma, _), (tau, _) in zip(source, aligned)):
                    continue
                receipt["compatible_sign_phases"] += 1
                sigma, turn = source[sameness]
                shear = sigma * (aligned[sameness][1] - eta * turn)
                entry = (eta, delta, shear)
                matching.setdefault(entry, []).append((orientation, shift))
    receipt["candidates"] = [[entry, matches] for entry, matches in sorted(matching.items())]
    for entry in matching:
        forward, backward = triangular(*entry)
        if size_before_reduction(normal, forward) > WORD_CAP:
            receipt["word_cap_candidates"].append(entry)
            continue
        require_inverse(forward, backward)
        transformed = substitute((normal,), forward)[0]
        if signed_cyclic(transformed) != signed_cyclic(normal):
            continue
        original_forward = substitute(substitute(normalization, forward), undo)
        original_backward = substitute(substitute(normalization, backward), undo)
        if size_before_reduction(held, original_forward) > WORD_CAP:
            receipt["word_cap_candidates"].append(entry)
            continue
        require_inverse(original_forward, original_backward)
        assert signed_cyclic(substitute((held,), original_forward)[0]) == signed_cyclic(held)
        qualifying[entry] = original_forward
    assert IDENTITY_LIFT in matching and qualifying[IDENTITY_LIFT] == GENERATORS
    status = "complete" if len(source) <= PHASE_CAP and not receipt["word_cap_candidates"] else "partial"
    return {**receipt, "status": status, "qualifying": qualifying}


def mat_inv(matrix, prime):
    a, b, c, d = matrix
    return d, -b % prime, -c % prime, a


def mat_det(matrix, prime):
    a, b, c, d = matrix
    return (a * d - b * c) % prime


def mat_trace(matrix, prime):
    return (matrix[0] + matrix[3]) % prime


def value(codes, images, prime):
    a, b, c, d = ONE
    for code in codes:
        e, f, g, h = images[code]
        a, b, c, d = (a * e + b * g) % prime, (a * f + b * h) % prime, (c * e + d * g) % prime, (c * f + d * h) % prime
    return a, b, c, d


def code(word):
    return tuple("xXyY".index(letter) for letter in word)


@lru_cache(maxsize=None)
def matrix_collections(prime):
    companion = [(0, prime - 1, 1, trace) for trace in range(prime)]
    scalars = [(1, 0, 0, 1)] + ([(prime - 1, 0, 0, prime - 1)] if prime != 2 else [])
    full = []
    for a, b in product(range(prime), repeat=2):
        if a:
            inv_a = pow(a, -1, prime)
            full.extend((a, b, c, inv_a * (1 + b * c) % prime) for c in range(prime))
        elif b:
            c = -pow(b, -1, prime) % prime
            full.extend((a, b, c, d) for d in range(prime))
    assert len(full) == len(set(full)) == prime * (prime * prime - 1)
    assert all(mat_det(matrix, prime) == 1 for matrix in full)
    return companion + scalars, full


class Mount:
    def __init__(self, raw):
        self.raw = raw
        self.held, self.native, self.target = raw["held"], raw["native_partner"], raw["control_partner"]
        for word in (self.held, self.native, self.target):
            assert reduce_word(word) == word and len(word) <= WORD_CAP
        self.determinant = determinant(exponent(self.held), exponent(self.native))
        assert exponent(self.native) == exponent(self.target) and abs(self.determinant) == 1
        self.stabilizer = stabilizer(self.held)
        self.qualifying = self.stabilizer.pop("qualifying")
        self.skipped_transports = []
        self.transported = {}
        for entry, basis in self.qualifying.items():
            if size_before_reduction(self.native, basis) > WORD_CAP:
                self.skipped_transports.append(entry)
            else:
                self.transported[entry] = substitute((self.native,), basis)[0]
        self.held_core = code(canonical_word(self.held)[0])
        self.control_core = code(canonical_word(self.target)[0])
        self.native_cores = {entry: code(canonical_word(word)[0]) for entry, word in self.transported.items()}
        self.witnesses = {}
        self.coverage = {}

    def search_remaining(self):
        return bool(self.native_cores.keys() - self.witnesses.keys())

    def compare(self, prime, x, y, images):
        if value(self.held_core, images, prime) != ONE:
            return False
        control_trace = mat_trace(value(self.control_core, images, prime), prime)
        for entry, core in self.native_cores.items():
            if entry in self.witnesses:
                continue
            if mat_trace(value(core, images, prime), prime) == control_trace:
                continue
            assert mat_det(x, prime) == mat_det(y, prime) == 1
            held = value(code(self.held), images, prime)
            native = value(code(self.transported[entry]), images, prime)
            control = value(code(self.target), images, prime)
            assert held == ONE and mat_trace(native, prime) != mat_trace(control, prime)
            self.witnesses[entry] = {"prime": prime, "x": x, "y": y, "held_image": held,
                                     "native_image": native, "control_image": control,
                                     "traces": (mat_trace(native, prime), mat_trace(control, prime))}
        return True

    def result(self):
        return {**self.raw, "held_exponent": exponent(self.held), "partner_exponent": exponent(self.native),
                "det_held_native": self.determinant, "stabilizer": self.stabilizer,
                "signed_candidates": [{"triangular": entry, "basis": basis,
                                       "transported_native": self.transported.get(entry),
                                       "witness": self.witnesses.get(entry)} for entry, basis in self.qualifying.items()],
                "transport_word_cap": self.skipped_transports, "field_coverage": self.coverage,
                "fixed_basis": "excluded" if IDENTITY_LIFT in self.witnesses else "unresolved",
                "signed_stabilizer_scope": "excluded" if (self.stabilizer["status"] == "complete"
                                                            and self.qualifying.keys() == self.witnesses.keys()) else "unresolved"}


def search(mounts, started, progress):
    spent = 0
    for priority in ("identity", "remaining_stabilizers"):
        for prime in PRIMES:
            x_reps, y_values = matrix_collections(prime)
            total = len(x_reps) * len(y_values)
            for mount in mounts:
                if not mount.search_remaining() or priority == "identity" and IDENTITY_LIFT in mount.witnesses:
                    continue
                field = mount.coverage.setdefault(prime, {"total": total, "tested": 0, "relator_hits": 0})
                for index in range(field["tested"], total):
                    if spent == PAIR_CAP:
                        return spent, {"reason": "pair_cap", "mount": mount.raw["tag"], "prime": prime,
                                       "pair_index_zero_based": index, "phase": priority}
                    if monotonic() - started >= TIME_CAP:
                        return spent, {"reason": "time_cap", "mount": mount.raw["tag"], "prime": prime,
                                       "pair_index_zero_based": index, "phase": priority}
                    x = x_reps[index // len(y_values)]
                    y = y_values[index % len(y_values)]
                    images = (x, mat_inv(x, prime), y, mat_inv(y, prime))
                    known = len(mount.witnesses)
                    field["relator_hits"] += mount.compare(prime, x, y, images)
                    field["tested"] += 1
                    spent += 1
                    if progress and len(mount.witnesses) > known:
                        print(json.dumps({"tag": mount.raw["tag"], "prime": prime, "spent": spent,
                                          "witnesses": [[entry, proof] for entry, proof in mount.witnesses.items()]}), flush=True)
                    if not mount.search_remaining() or priority == "identity" and IDENTITY_LIFT in mount.witnesses:
                        break
    return spent, None


def run(progress):
    started = monotonic()
    mounts = [Mount(raw) for raw in inputs()]
    spent, cutoff = search(mounts, started, progress)
    results = [mount.result() for mount in mounts]
    assert sum(field["tested"] for mount in mounts for field in mount.coverage.values()) == spent
    files = [Path(__file__), HERE / "e32_three_product.py", HERE / "e34_terminal_quotient.py",
             HERE / "e27_ledger_replay.py", HERE / "e40_marked_letter.py", HERE / "e44_native_control_middle.py",
             HERE.parent / "research-progress/handoffs/REQUEST_CERT_E51_HELD_MOUNT_20261202.md"]
    return {"task": "SP4-CERT-E51", "revision": "cf64966eb4d2a835fc98a1dacf6ff0387a61a717 plus signed-bridge returns",
            "bounds": {"primes": PRIMES, "matrix_pairs": PAIR_CAP, "input_letters": WORD_CAP,
                       "phases_per_orientation_per_sign_pair": PHASE_CAP, "seconds": TIME_CAP},
            "ordering": {"fields": "increasing primes, then frozen mount order in each phase",
                         "phases": "identity searches first, then remaining finite stabilizer searches; each new H=I assignment is reused for all candidates",
                         "x": "companions in increasing trace, then scalar I and scalar -I when distinct",
                         "y": "lexicographic matrix entries, determinant one"},
            "mounts": results, "matrix_pairs": spent, "cutoff": cutoff,
            "counts": {"fixed": Counter(mount["fixed_basis"] for mount in results),
                       "signed_stabilizer": Counter(mount["signed_stabilizer_scope"] for mount in results)},
            "source_hashes": {**PINS, **{path.name: sha256(path.read_bytes()).hexdigest() for path in files}},
            "execution": {"seconds": round(monotonic() - started, 6), "python": platform.python_version(),
                          "system": platform.system(), "machine": platform.machine()}}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=HERE / "e51_held_mount_receipt.json")
    parser.add_argument("--progress", action="store_true")
    args = parser.parse_args()
    receipt = run(args.progress)
    rendered = json.dumps(receipt, indent=2) + "\n"
    assert len(rendered.encode()) < 1_048_576
    args.output.write_text(rendered)
    print(json.dumps({key: receipt[key] for key in ("matrix_pairs", "cutoff", "counts", "execution")}))


if __name__ == "__main__":
    main()
