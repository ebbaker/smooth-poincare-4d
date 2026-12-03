"""CERT E59: exhaustive weighted trace histograms over first-order dual numbers."""

import argparse
from collections import Counter
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import platform
from time import monotonic

from e40_marked_letter import reduce_word
from e51_held_mount import HERE, ONE, PRIMES, code, mat_inv, mat_trace, value
from e55_partial_group_spectra import weighted_representatives


NODE_CAP = 150_000
COLUMN_CAP = 150_000
WORD_CAP = 15_000
TIME_CAP = 600
ZERO = (0, 0, 0, 0)
DIRECTIONS = ((1, 0, 0, -1), (0, 1, 0, 0), (0, 0, 1, 0))
TARGETS = (182, 81)
PINS = {
    "e51_held_mount_receipt.json": "bafc9887ce31280e3a3584b42629dafc9f10613b4ee6600ee3e9269eea8b363f",
    "e53_prefix_mounts_receipt.json": "851fb8d7bc508e51f0138a2737c2f70bafce67f32967feb26e8642df8b54ce81",
    "e55_partial_group_spectra_receipt.json": "f5ad1b16f621651c8f52cd65cafcedee0a9e9ecf2e343b260abc8682fb84a36f",
    "e56_partial_group_spectra_replay_receipt.json": "95ef0bb00526796cf4e5f9f987b797cecbbb01be623054282eff224506560bf4",
}


class Limit(Exception):
    """A frozen cap reached before the current field was complete."""


class Budget:
    def __init__(self):
        self.started = monotonic()
        self.nodes = Counter()
        self.columns = Counter()
        self.main_mount_checks = 0

    def check_time(self):
        if monotonic() - self.started >= TIME_CAP:
            raise Limit("time_cap")

    def base(self, scope):
        self.check_time()
        if sum(self.nodes.values()) == NODE_CAP:
            raise Limit("base_node_cap")
        self.nodes[scope] += 1

    def derivatives(self, scope, word_count):
        self.check_time()
        needed = 6 * word_count
        if sum(self.columns.values()) + needed > COLUMN_CAP:
            raise Limit("tangent_column_cap")
        self.columns[scope] += needed


def pinned(filename):
    data = (HERE / filename).read_bytes()
    if sha256(data).hexdigest() != PINS[filename]:
        raise ValueError(f"Unexpected source bytes {filename}")
    return json.loads(data)


def inputs():
    native, changed, old, replay = (pinned(name) for name in PINS)
    actual = []
    for tag, receipt in zip(TARGETS, (native, changed)):
        mount, = (m for m in receipt["mounts"] if m["tag"] == tag)
        former, = (m for m in old["mounts"] if m["tag"] == tag)
        independently, = (m for m in replay["mounts"] if m["tag"] == tag)
        words = tuple(mount[name] for name in ("held", "native_partner", "control_partner"))
        assert words == tuple(former[name] for name in ("held", "native_partner", "control_partner"))
        assert words == tuple(independently[name] for name in ("H", "U", "V"))
        assert former["verdict"] == "unresolved" and tuple(row["prime"] for row in former["primes"]) == PRIMES
        assert all(row["result"] == "equal" for row in former["primes"])
        assert all(len(word) <= WORD_CAP and reduce_word(word) == word for word in words)
        stored_witnesses = [candidate["witness"] for candidate in mount["signed_candidates"] if candidate["witness"]]
        actual.append({"tag": tag, "tag_scope": former["tag_scope"], "words": words,
                       "finite_field_receipt": former["primes"], "stored_witnesses": stored_witnesses})
    return actual


def multiply(left, right, p):
    a, b, c, d = left
    e, f, g, h = right
    return ((a*e+b*g) % p, (a*f+b*h) % p, (c*e+d*g) % p, (c*f+d*h) % p)


def add(left, right, p):
    return tuple((a + b) % p for a, b in zip(left, right))


def negate(matrix, p):
    return tuple(-entry % p for entry in matrix)


def generator_directions(images, p):
    """Directions for X,X^-1,Y,Y^-1, each in its three-coordinate block."""
    x, xi, y, yi = images
    return (tuple(multiply(x, A, p) for A in DIRECTIONS),
            tuple(negate(multiply(A, xi, p), p) for A in DIRECTIONS),
            tuple(multiply(y, B, p) for B in DIRECTIONS),
            tuple(negate(multiply(B, yi, p), p) for B in DIRECTIONS))


def word_derivative(codes, images, directions, p):
    prefixes = [ONE]
    for generator in codes:
        prefixes.append(multiply(prefixes[-1], images[generator], p))
    suffix = ONE
    columns = [ZERO] * 6
    for i, generator in reversed(tuple(enumerate(codes))):
        for index, delta in enumerate(directions[generator]):
            column = 3 * (generator // 2) + index
            insertion = multiply(multiply(prefixes[i], delta, p), suffix, p)
            columns[column] = add(columns[column], insertion, p)
        suffix = multiply(images[generator], suffix, p)
    assert suffix == prefixes[-1]
    return prefixes[-1], columns


def kernel(columns, p):
    """A deterministic nullspace basis in increasing free-column order."""
    rows = [list(row) for row in zip(*columns)]
    pivot_columns = []
    rank = 0
    for column in range(len(columns)):
        pivot = next((i for i in range(rank, len(rows)) if rows[i][column]), None)
        if pivot is None:
            continue
        rows[rank], rows[pivot] = rows[pivot], rows[rank]
        scale = pow(rows[rank][column], -1, p)
        rows[rank] = [entry * scale % p for entry in rows[rank]]
        for i, row in enumerate(rows):
            if i != rank and row[column]:
                rows[i] = [(a - row[column] * b) % p for a, b in zip(row, rows[rank])]
        pivot_columns.append(column)
        rank += 1
    vectors = []
    for free in range(len(columns)):
        if free in pivot_columns:
            continue
        direction = [0] * len(columns)
        direction[free] = 1
        for i, pivot in enumerate(pivot_columns):
            direction[pivot] = -rows[i][free] % p
        vector = tuple(direction)
        assert all(dot(vector, row, p) == 0 for row in zip(*columns))
        vectors.append(vector)
    assert rank + len(vectors) == len(columns)
    return vectors


def dot(left, right, p):
    return sum(a * b for a, b in zip(left, right)) % p


def tangent_matrix(coordinates, p):
    a, b, c = coordinates
    return a % p, b % p, c % p, -a % p


def dual_multiply(left, right, p):
    a, da = left
    b, db = right
    return multiply(a, b, p), add(multiply(da, b, p), multiply(a, db, p), p)


def dual_determinant(matrix, p):
    (a, b, c, d), (da, db, dc, dd) = matrix
    return (a*d-b*c) % p, (da*d+a*dd-db*c-b*dc) % p


def dual_inverse(matrix, p):
    assert dual_determinant(matrix, p) == (1, 0)
    return tuple(mat_inv(part, p) for part in matrix)


def dual_value(codes, images, p):
    result = (ONE, ZERO)
    for generator in codes:
        result = dual_multiply(result, images[generator], p)
    return result


def dual_trace(matrix, p):
    return tuple(mat_trace(part, p) for part in matrix)


def exact_lift(codes, prime, x, y, vector):
    A, B = tangent_matrix(vector[:3], prime), tangent_matrix(vector[3:], prime)
    dx, dy = multiply(x, A, prime), multiply(y, B, prime)
    X, Y = (x, dx), (y, dy)
    images = X, dual_inverse(X, prime), Y, dual_inverse(Y, prime)
    values = tuple(dual_value(word, images, prime) for word in codes)
    assert values[0] == (ONE, ZERO)
    assert all(dual_determinant(matrix, prime) == (1, 0) for matrix in (X, Y, *values))
    traces = tuple(dual_trace(matrix, prime) for matrix in values[1:])
    assert traces[0] != traces[1]
    return {"prime": prime, "direction": vector, "A": A, "B": B, "X": X, "Y": Y,
            "H_U_V": values, "partner_traces": traces}


def trace_bins(histogram, base_value, functional, nullspace, p, weight):
    trace = mat_trace(base_value, p)
    tangent_values = tuple(dot(functional, vector, p) for vector in nullspace)
    dimension = len(nullspace)
    if any(tangent_values):
        for coefficient in range(p):
            histogram[trace][coefficient] += weight * p**(dimension - 1)
    else:
        histogram[trace][0] += weight * p**dimension
    return trace, tangent_values


class Spectrum:
    def __init__(self, record):
        self.record = record
        self.codes = tuple(map(code, record["words"]))
        self.fields = []
        self.witnesses = {}
        self.first_mismatch = None

    def start(self, p):
        self.histograms = [[[0] * p for _ in range(p)] for _ in self.codes[1:]]
        self.base = [[0] * p for _ in self.codes[1:]]
        self.nodes = 0
        self.lifts = 0
        self.base_homs = 0
        self.ranks = Counter()
        self.pointwise = Counter()

    def evaluate(self, images, p, weight, scope, budget):
        if value(self.codes[0], images, p) != ONE:
            return
        budget.derivatives(scope, len(self.codes))
        directions = generator_directions(images, p)
        (relator, h_columns), *partners = [word_derivative(word, images, directions, p) for word in self.codes]
        assert relator == ONE
        nullspace = kernel(h_columns, p)
        dimension = len(nullspace)
        self.nodes += 1
        self.base_homs += weight
        self.lifts += weight * p**dimension
        self.ranks[6 - dimension] += 1
        traces = []
        for (base_matrix, columns), histogram, base in zip(partners, self.histograms, self.base):
            trace, functional_values = trace_bins(histogram, base_matrix, [mat_trace(d, p) for d in columns], nullspace, p, weight)
            traces.append((trace, functional_values))
            base[trace] += weight
        left, right = traces[:2]
        x, _, y, _ = images
        if left[0] != right[0]:
            self.pointwise["unequal_base_pairs_weighted"] += weight
            self.pointwise["unequal_lifts_weighted"] += weight * p**dimension
            if "unequal_base" not in self.witnesses:
                self.witnesses["unequal_base"] = exact_lift(self.codes, p, x, y, (0,) * 6)
        else:
            direction = next((j for j, (a, b) in enumerate(zip(left[1], right[1])) if a != b), None)
            if direction is not None:
                self.pointwise["equal_base_unequal_derivative_pairs_weighted"] += weight
                self.pointwise["unequal_lifts_weighted"] += weight * (p - 1) * p**(dimension - 1)
                if "equal_base_unequal_tangent" not in self.witnesses:
                    seed = exact_lift(self.codes, p, x, y, nullspace[direction])
                    assert seed["partner_traces"] == ((left[0], left[1][direction]), (right[0], right[1][direction]))
                    self.witnesses["equal_base_unequal_tangent"] = seed

    def finish(self, p, complete):
        assert all(sum(map(sum, histogram)) == self.lifts for histogram in self.histograms)
        assert all(sum(histogram) == self.base_homs for histogram in self.base)
        unequal = next(((i, j) for i, j in product(range(p), repeat=2)
                        if self.histograms[0][i][j] != self.histograms[1][i][j]), None)
        record = {"prime": p, "result": "partial" if not complete else "equal" if unequal is None else "separated",
                  "normalized_H_identity_nodes": self.nodes, "base_homomorphisms": self.base_homs,
                  "dual_homomorphisms": self.lifts, "histograms": self.histograms,
                  "H_differential_ranks_unweighted": sorted(self.ranks.items()),
                  "pointwise": {key: self.pointwise[key] for key in (
                      "unequal_base_pairs_weighted", "equal_base_unequal_derivative_pairs_weighted", "unequal_lifts_weighted")}}
        if complete and unequal is not None:
            i, j = unequal
            record["first_mismatch"] = [i, j, self.histograms[0][i][j], self.histograms[1][i][j]]
            self.first_mismatch = p
        self.fields.append(record)
        if complete and "finite_field_receipt" in self.record:
            old, = (row for row in self.record["finite_field_receipt"] if row["prime"] == p)
            assert old["representative_relator_hits"] == self.nodes and old["homomorphisms"] == self.base_homs
            assert [old["native_histogram"], old["control_histogram"]] == self.base


def scan_prime(p, spectra, scope, budget):
    weighted, y_values = weighted_representatives(p)
    start = budget.nodes[scope]
    position = None
    cutoff = None
    for spectrum in spectra:
        spectrum.start(p)
    try:
        for x_index, (x, weight) in enumerate(weighted):
            xi = mat_inv(x, p)
            for y_index, y in enumerate(y_values):
                position = [x_index, y_index, None]
                budget.base(scope)
                images = (x, xi, y, mat_inv(y, p))
                for spectrum in spectra:
                    position[2] = spectrum.record["tag"]
                    spectrum.evaluate(images, p, weight, scope, budget)
                    if scope == "actual":
                        budget.main_mount_checks += 1
    except Limit as error:
        cutoff = {"reason": str(error), "position_x_y_mount": position}
    for spectrum in spectra:
        spectrum.finish(p, cutoff is None)
    return {"prime": p, "all_group_order": len(y_values), "orbit_weights": weighted,
            "weighted_base_pairs": sum(weight for _, weight in weighted) * len(y_values),
            "eligible_normalized_nodes": len(weighted) * len(y_values),
            "admitted_normalized_nodes": budget.nodes[scope] - start, "active_tags": [s.record["tag"] for s in spectra],
            "cutoff": cutoff}


def control(budget):
    p = 2
    for prime in PRIMES:
        tangents = {tangent_matrix(coords, prime) for coords in product(range(prime), repeat=3)}
        assert len(tangents) == prime**3 and all(mat_trace(tangent, prime) == 0 for tangent in tangents)
    words = ("x", "y", "xYX", "yyy")
    spectrum = Spectrum({"tag": "control", "words": words})
    census = scan_prime(p, [spectrum], "control", budget)
    field, = spectrum.fields
    _, matrices = weighted_representatives(p)
    dual_group = [(matrix, multiply(matrix, tangent_matrix(coords, p), p))
                  for matrix in matrices for coords in product(range(p), repeat=3)]
    assert len(dual_group) == len(set(dual_group)) == 48
    assert all(dual_determinant(matrix, p) == (1, 0) for matrix in dual_group)
    brute = [[[0] * p for _ in range(p)] for _ in words[1:]]
    for X, Y in product(dual_group, repeat=2):
        images = X, dual_inverse(X, p), Y, dual_inverse(Y, p)
        if dual_value(spectrum.codes[0], images, p) != (ONE, ZERO):
            continue
        for histogram, word in zip(brute, spectrum.codes[1:]):
            a, b = dual_trace(dual_value(word, images, p), p)
            histogram[a][b] += 1
    assert field["histograms"] == brute and brute[0] == brute[1] and brute[0] != brute[2]
    return {"words_H_U_signed_conjugate_changed": words, "normalized": census, "field": field,
            "direct_dual_matrix_pairs": len(dual_group)**2, "direct_histograms": brute}


def run(progress):
    budget = Budget()
    spectra = [Spectrum(record) for record in inputs()]
    control_data = control(budget)
    old_witness_checks = []
    for spectrum in spectra:
        for old_witness in spectrum.record["stored_witnesses"]:
            seed = exact_lift(spectrum.codes, old_witness["prime"], tuple(old_witness["x"]), tuple(old_witness["y"]), (0,) * 6)
            assert tuple(coefficients[0] for coefficients in seed["partner_traces"]) == tuple(old_witness["traces"])
            old_witness_checks.append([spectrum.record["tag"], seed])
    fields = []
    for prime in PRIMES:
        active = [spectrum for spectrum in spectra if spectrum.first_mismatch is None]
        if not active:
            break
        field = scan_prime(prime, active, "actual", budget)
        fields.append(field)
        if progress:
            print(json.dumps({"prime": prime, "nodes": budget.nodes["actual"], "columns": budget.columns["actual"],
                              "latest": [[s.record["tag"], s.fields[-1]["result"], s.fields[-1].get("first_mismatch"),
                                          list(s.witnesses)] for s in active]}), flush=True)
        if field["cutoff"] is not None:
            break
    files = (Path(__file__), HERE / "e51_held_mount.py", HERE / "e55_partial_group_spectra.py")
    return {"task": "SP4-CERT-E59", "revision": "cf64966eb4d2a835fc98a1dacf6ff0387a61a717 plus signed bridge freeze",
            "bounds": {"normalized_base_nodes": NODE_CAP, "mount_evaluations_per_node": 2,
                       "tangent_word_columns": COLUMN_CAP, "expanded_letters": WORD_CAP, "seconds": TIME_CAP,
                       "primes": PRIMES},
            "basis": DIRECTIONS, "histogram_axes": ["constant trace", "epsilon trace coefficient"],
            "ordering": "increasing prime, companions by trace then scalars, all second matrices lexicographically",
            "counts": {"base_nodes": dict(budget.nodes), "tangent_word_columns": dict(budget.columns),
                       "actual_mount_evaluations": budget.main_mount_checks},
            "fields": fields, "cutoff": fields[-1]["cutoff"], "controls": control_data,
            "prior_base_witness_exact_dual_checks": old_witness_checks,
            "mounts": [{"tag": s.record["tag"], "tag_scope": s.record["tag_scope"], "words_H_U_V": s.record["words"],
                        "first_separating_prime": s.first_mismatch, "fields": s.fields,
                        "pointwise_witnesses": s.witnesses} for s in spectra],
            "source_hashes": {**PINS, **{path.name: sha256(path.read_bytes()).hexdigest() for path in files}},
            "execution": {"seconds": round(monotonic() - budget.started, 6), "python": platform.python_version(),
                          "platform": platform.platform()}}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=HERE / "e59_dual_trace_counts_receipt.json")
    parser.add_argument("--progress", action="store_true")
    args = parser.parse_args()
    receipt = run(args.progress)
    data = json.dumps(receipt, separators=(",", ":")) + "\n"
    assert len(data.encode()) < 1024**2
    args.output.write_text(data)
    print(json.dumps({"counts": receipt["counts"], "cutoff": receipt["cutoff"], "mounts": [
        [m["tag"], m["first_separating_prime"], list(m["pointwise_witnesses"])] for m in receipt["mounts"]],
        "execution": receipt["execution"]}))


if __name__ == "__main__":
    main()
