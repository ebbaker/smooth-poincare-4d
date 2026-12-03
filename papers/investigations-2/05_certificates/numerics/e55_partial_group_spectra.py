"""CERT E55: weighted exhaustive trace spectra of the eight mounted quotients."""

import argparse
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import platform
from time import monotonic

from e32_three_product import require_inverse
from e34_terminal_quotient import signed_order
from e40_marked_letter import SOURCE, elementary, exponent, read_pinned, reduce_word
from e51_held_mount import (
    HERE, K3, ONE, PINS as NATIVE_PINS, PRIMES, WORD_CAP, code, inputs as native_inputs,
    mat_inv, mat_trace, matrix_collections, replay_half, substitute, value,
)


NODE_CAP = 200_000
MOUNT_EVALUATION_CAP = 8
TIME_CAP = 600
PREFIX_TARGETS = ((34, "E40 alternating local"), (81, "E40 alternating local"),
                  (876, "E49 four-product global"), (972, "E49 four-product global"),
                  (1567, "E49 four-product global"))
PREFIX_FILE = "e53_prefix_mounts_receipt.json"
PREFIX_PIN = "851fb8d7bc508e51f0138a2737c2f70bafce67f32967feb26e8642df8b54ce81"


def prefix_inputs():
    raw = (HERE / PREFIX_FILE).read_bytes()
    if sha256(raw).hexdigest() != PREFIX_PIN:
        raise ValueError("Unexpected E53 input bytes")
    receipt = json.loads(raw)
    assert tuple(receipt["source"]) == SOURCE and tuple(receipt["target"]) == K3
    assert tuple((item["tag"], item["tag_scope"]) for item in receipt["mounts"]) == PREFIX_TARGETS
    result = []
    for item in receipt["mounts"]:
        slot = item["held_slot"]
        basis, backward = tuple(item["basis"]), tuple(item["inverse_basis"])
        require_inverse(basis, backward)
        aligned = substitute(SOURCE, basis)
        target = signed_order(K3, item["target_swap"], item["target_mask"])
        assert aligned == tuple(item["aligned"]) and target == tuple(item["target"])
        schedule = tuple(map(tuple, item["schedule"]))
        reverse = tuple((i, -eps) for i, eps in reversed(schedule[2:]))
        assert reverse == tuple(map(tuple, item["reverse_schedule"]))
        left = replay_half(aligned, slot, schedule[:2], item["left_mount"])
        right = replay_half(target, slot, reverse, item["right_mount"])
        held, native, control = item["held"], item["native_partner"], item["control_partner"]
        assert left[slot] == right[slot] == held
        assert (left[1 - slot], right[1 - slot]) == (native, control)
        assert tuple(map(exponent, (held, native, control))) == tuple(map(tuple, item["exponent_vectors_H_U_V"]))
        assert len(item["ledgers"]) == 4
        for ledger, start, end in zip(item["ledgers"], (SOURCE, K3, left, right), (left, right, SOURCE, K3)):
            assert tuple(ledger["start"]) == start and tuple(ledger["end"]) == end
        result.append({"tag": item["tag"], "slot": slot, "tag_scope": item["tag_scope"],
                       "source": SOURCE, "target": K3, "held": held, "native_partner": native,
                       "control_partner": control})
    return result


def class_key(matrix, prime):
    a, b, c, d = matrix
    return ("scalar", a) if b == c == 0 and a == d else ("companion", mat_trace(matrix, prime))


def orbit_size(key, prime):
    kind, trace_or_scalar = key
    if kind == "scalar":
        return 1
    roots = sum((e * e - trace_or_scalar * e + 1) % prime == 0 for e in range(prime))
    units = ((prime * prime - 1), prime * (prime - 1), (prime - 1) ** 2)[roots]
    gl_order = (prime * prime - 1) * (prime * prime - prime)
    assert gl_order % units == 0
    return gl_order // units


def weighted_representatives(prime):
    reps, matrices = matrix_collections(prime)
    census = Counter(class_key(matrix, prime) for matrix in matrices)
    assert len(census) == len(reps)
    keys = [class_key(rep, prime) for rep in reps]
    assert len(set(keys)) == len(keys) and set(keys) == set(census)
    weights = [census[key] for key in keys]
    assert weights == [orbit_size(key, prime) for key in keys]
    group_order = prime * (prime * prime - 1)
    assert sum(weights) == len(matrices) == group_order
    assert sum(weight * len(matrices) for weight in weights) == group_order ** 2
    return tuple(zip(reps, weights)), matrices


def fixture():
    """The x=I orbit is a singleton, so this fixture uses a closed slice of the p=2 graph."""
    _, matrices = weighted_representatives(2)
    traces = {word: [0, 0] for word in ("y", "Y", "xYX", "yyy")}
    for y in matrices:
        images = (ONE, ONE, y, mat_inv(y, 2))
        assert value(code("x"), images, 2) == ONE
        for word, histogram in traces.items():
            histogram[mat_trace(value(code(word), images, 2), 2)] += 1
    assert traces == {"y": [4, 2], "Y": [4, 2], "xYX": [4, 2], "yyy": [6, 0]}
    return {"held": "x", "prime": 2, "all_homomorphisms": 6,
            "histograms": traces, "changed_partner": "y^3 instead of a signed conjugate of y"}


class MountedSpectrum:
    def __init__(self, inputs):
        self.inputs = inputs
        words = [inputs[key] for key in ("held", "native_partner", "control_partner")]
        for word in words:
            assert len(word) <= WORD_CAP and reduce_word(word) == word
        self.held, self.native, self.control = map(code, words)
        self.tests = []
        self.first_mismatch = None

    def start_prime(self, prime):
        self.left = [0] * prime
        self.right = [0] * prime
        self.representative_hits = 0
        self.homomorphisms = 0

    def evaluate(self, images, prime, weight):
        if value(self.held, images, prime) != ONE:
            return
        self.representative_hits += 1
        self.homomorphisms += weight
        u = value(self.native, images, prime)
        v = value(self.control, images, prime)
        self.left[mat_trace(u, prime)] += weight
        self.right[mat_trace(v, prime)] += weight

    def finish_prime(self, prime, full):
        assert sum(self.left) == sum(self.right) == self.homomorphisms
        different = next((trace for trace in range(prime) if self.left[trace] != self.right[trace]), None)
        record = {"prime": prime, "homomorphisms": self.homomorphisms, "representative_relator_hits": self.representative_hits,
                  "native_histogram": self.left, "control_histogram": self.right,
                  "result": "partial" if not full else "equal" if different is None else "separated"}
        if full and different is not None:
            record["first_mismatched_trace"] = different
            record["native_multiplicity"] = self.left[different]
            record["control_multiplicity"] = self.right[different]
            self.first_mismatch = record
        self.tests.append(record)

    def result(self):
        return {**self.inputs, "verdict": "excluded" if self.first_mismatch is not None else "unresolved",
                "first_separating_prime": None if self.first_mismatch is None else self.first_mismatch["prime"],
                "primes": self.tests}


def scan_prime(prime, mounts, starting_nodes, started):
    weighted, ys = weighted_representatives(prime)
    field_nodes = 0
    cutoff = None
    for mount in mounts:
        mount.start_prime(prime)
    for x, weight in weighted:
        inv_x = mat_inv(x, prime)
        for y in ys:
            if starting_nodes + field_nodes == NODE_CAP:
                cutoff = "pair_cap"
                break
            if monotonic() - started >= TIME_CAP:
                cutoff = "time_cap"
                break
            images = (x, inv_x, y, mat_inv(y, prime))
            for mount in mounts:
                mount.evaluate(images, prime, weight)
            field_nodes += 1
        if cutoff:
            break
    for mount in mounts:
        mount.finish_prime(prime, cutoff is None)
    group_order = len(ys)
    record = {"prime": prime, "group_order": group_order, "orbit_representatives": weighted,
              "all_ordered_pairs": group_order ** 2, "weighted_ordered_pairs": sum(w for _, w in weighted) * group_order,
              "eligible_graph_nodes": len(weighted) * group_order, "visited_graph_nodes": field_nodes,
              "mount_count": len(mounts), "evaluations": field_nodes * len(mounts), "cutoff": cutoff}
    return record


def run(progress):
    started = monotonic()
    native_records = [{**item, "tag_scope": "E47 native"} for item in native_inputs()]
    native, _ = elementary(read_pinned("e31_ordered_classical_ledger.json"), tuple(native_records[0]["literal_source"]))
    assert len(native) == 67 and native[-1] == SOURCE
    prefix_records = prefix_inputs()
    mounts = [MountedSpectrum(record) for record in native_records + prefix_records]
    controls = fixture()
    assert len(mounts) == MOUNT_EVALUATION_CAP
    fields = []
    spent = 0
    for prime in PRIMES:
        active = [mount for mount in mounts if mount.first_mismatch is None]
        if not active:
            break
        field = scan_prime(prime, active, spent, started)
        fields.append(field)
        spent += field["visited_graph_nodes"]
        if progress:
            print(json.dumps({"prime": prime, "nodes": spent, "results": [
                [mount.inputs["tag"], mount.tests[-1]["result"], mount.tests[-1].get("first_mismatched_trace"),
                 mount.tests[-1]["homomorphisms"]] for mount in active]}), flush=True)
        if field["cutoff"]:
            break
    receipts = [mount.result() for mount in mounts]
    files = [Path(__file__), HERE / "e51_held_mount.py", HERE / "e27_ledger_replay.py", HERE / "e27_e31_replay.py",
             HERE / "e40_marked_letter.py", HERE / "e31_ordered_classical_ledger.json",
             HERE.parent / "research-progress/handoffs/REQUEST_CERT_E55_PARTIAL_GROUP_SPECTRA_20261202.md"]
    return {"task": "SP4-CERT-E55", "revision": "cf64966eb4d2a835fc98a1dacf6ff0387a61a717 plus signed-bridge returns",
            "caps": {"primes": PRIMES, "graph_nodes": NODE_CAP, "mount_evaluations_per_node": MOUNT_EVALUATION_CAP,
                     "letters_per_input": WORD_CAP, "seconds": TIME_CAP},
            "ordering": "increasing prime; x companions by trace then scalars; all y in matrix lexicographic order",
            "fields": fields, "graph_nodes": spent, "mount_evaluations": sum(field["evaluations"] for field in fields),
            "cutoff": fields[-1]["cutoff"], "mounts": receipts, "controls": controls,
            "counts": Counter(mount["verdict"] for mount in receipts),
            "source_hashes": {**NATIVE_PINS, PREFIX_FILE: PREFIX_PIN,
                              **{path.name: sha256(path.read_bytes()).hexdigest() for path in files}},
            "execution": {"seconds": round(monotonic() - started, 6), "python": platform.python_version(),
                          "system": platform.system(), "machine": platform.machine()}}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=HERE / "e55_partial_group_spectra_receipt.json")
    parser.add_argument("--progress", action="store_true")
    args = parser.parse_args()
    result = run(args.progress)
    contents = json.dumps(result, separators=(",", ":")) + "\n"
    assert len(contents.encode()) < 1_048_576
    args.output.write_text(contents)
    print(json.dumps({key: result[key] for key in ("counts", "cutoff", "graph_nodes", "mount_evaluations", "execution")}))


if __name__ == "__main__":
    main()
