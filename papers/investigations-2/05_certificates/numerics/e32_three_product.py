"""Replay the frozen E31-to-P4 three-product test in two finite representations."""

import argparse
from collections import Counter
from functools import lru_cache
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import platform
from time import monotonic

from e27_ledger_replay import (
    eval_pair, exponent_matrix, free, inverse, replay, require_inverse,
)

HERE = Path(__file__).resolve().parent
STATE_CAP = 100_000
TIME_CAP = 600
MODULUS = 7
ONE = (1, 0, 0, 1)
GENERATORS = (((1, 1, 0, 1), (1, 0, 6, 1)), ((0, 6, 1, 6), (0, 6, 1, 0)))
OPERATIONS = ((0, 1), (0, -1), (1, 1), (1, -1))
E31_HASH = "6423dbf82e12ddd19e338211f95332da531eb030130d07e6f89ae0b2452dd63f"
E23_HASH = "a483dc206afe28f09fdf89d6070b255b611e3e964022f6bd782db1e0acf44e41"
E31_END = ("XXXXXyxxxYxYXYXYxyy", "XXXYxxy")
P4 = ("XyyyxYYYY", "XYxxY")


def read_pinned(name, expected):
    data = (HERE / name).read_bytes()
    if sha256(data).hexdigest() != expected:
        raise ValueError(f"Unexpected input bytes for {name}")
    return json.loads(data)


def matrix_inverse(matrix):
    (a, b), (c, d) = matrix
    determinant = a * d - b * c
    assert abs(determinant) == 1
    return [(determinant * d, -determinant * b), (-determinant * c, determinant * a)]


def matrix_product(left, right):
    return [tuple(sum(v * w for v, w in zip(row, column)) for column in zip(*right))
            for row in left]


def lift_with_inverse(matrix):
    """Port the E19 Euclidean row lift, retaining its elementary inverse."""
    rows = [list(row) for row in matrix]
    moves = []

    def add(multiple):
        if multiple:
            rows[0] = [a + multiple * b for a, b in zip(*rows)]
            moves.append(("add", multiple))

    while rows[1][0]:
        a, b = rows[0][0], rows[1][0]
        quotient = abs(a) // abs(b)
        add(-quotient if a * b >= 0 else quotient)
        rows.reverse()
        moves.append(("swap", 0))
    for slot in range(2):
        if rows[slot][slot] < 0:
            rows[slot] = [-entry for entry in rows[slot]]
            moves.append(("invert", slot))
    add(-rows[0][1])
    assert rows == [[1, 0], [0, 1]]

    def apply(sequence, direction):
        words = ["x", "y"]
        for operation, argument in sequence:
            if operation == "swap":
                words.reverse()
            elif operation == "invert":
                words[argument] = inverse(words[argument])
            else:
                multiple = direction * argument
                factor = words[1] if multiple > 0 else inverse(words[1])
                words[0] = free(words[0] + factor * abs(multiple))
        return tuple(words)

    basis = apply(reversed(moves), -1)
    backwards = apply(moves, 1)
    assert exponent_matrix(basis) == matrix
    assert exponent_matrix(backwards) == matrix_inverse(matrix)
    require_inverse(basis, backwards)
    return basis, backwards


def align(source, pattern, target):
    rows = exponent_matrix(source)
    for slot, sign in pattern:
        rows[slot] = tuple(a + sign * b for a, b in zip(rows[slot], rows[1 - slot]))
        matrix_inverse(rows)
    target_rows = exponent_matrix(target)
    matrix = matrix_product(matrix_inverse(rows), target_rows)
    basis, backwards = lift_with_inverse(matrix)
    assert matrix_product(rows, exponent_matrix(basis)) == target_rows
    return matrix, basis, backwards, eval_pair(source, basis)


def mul(left, right):
    a, b, c, d = left
    e, f, g, h = right
    return ((a * e + b * g) % MODULUS, (a * f + b * h) % MODULUS,
            (c * e + d * g) % MODULUS, (c * f + d * h) % MODULUS)


def inv(element):
    a, b, c, d = element
    return (d, -b % MODULUS, -c % MODULUS, a)


def evaluate(word, generators):
    x, y = generators
    letters = {"x": x, "X": inv(x), "y": y, "Y": inv(y)}
    value = ONE
    for letter in word:
        value = mul(value, letters[letter])
    return value


class ClassGraph:
    def __init__(self):
        elements = tuple(g for g in product(range(MODULUS), repeat=4)
                         if (g[0] * g[3] - g[1] * g[2]) % MODULUS == 1)
        assert len(elements) == 336
        self.conjugators = tuple((g, inv(g)) for g in elements)
        self.classes = {}
        self.sizes = {}
        for representative in elements:
            if representative in self.classes:
                continue
            members = {mul(mul(g, representative), backwards)
                       for g, backwards in self.conjugators}
            assert representative == min(members)
            assert self.classes.keys().isdisjoint(members)
            self.classes.update(dict.fromkeys(members, representative))
            self.sizes[representative] = len(members)
        assert set(self.classes) == set(elements) and len(self.sizes) == 11

    def image(self, pair, generators):
        return tuple(self.classes[evaluate(word, generators)] for word in pair)

    @lru_cache(maxsize=None)
    def successors(self, changed, multiplier, sign):
        if sign == -1:
            multiplier = inv(multiplier)
        return tuple((self.classes[mul(changed, mul(mul(g, multiplier), backwards))], g)
                     for g, backwards in self.conjugators)


class Budget:
    def __init__(self):
        self.deadline = monotonic() + TIME_CAP
        self.discovered = 0
        self.cutoff = None

    def available(self):
        if self.cutoff is None and monotonic() >= self.deadline:
            self.cutoff = "time_cap"
        return self.cutoff is None

    def discover(self):
        if not self.available():
            return False
        if self.discovered == STATE_CAP:
            self.cutoff = "state_cap"
            return False
        self.discovered += 1
        return True


def traverse(graph, start, target, pattern, budget):
    layers = [{}, {}, {}, {}]
    expanded = [0, 0, 0]
    emitted = [0, 0, 0]
    distinct_edges = [0, 0, 0]
    partial_source = None
    if budget.discover():
        layers[0][start] = None
    for depth, (slot, sign) in enumerate(pattern):
        if not budget.available():
            break
        for state in sorted(layers[depth]):
            if not budget.available():
                break
            outputs = set()
            for out, g in graph.successors(state[slot], state[1 - slot], sign):
                emitted[depth] += 1
                outputs.add(out)
                following = (out, state[1]) if slot == 0 else (state[0], out)
                if following not in layers[depth + 1]:
                    if not budget.discover():
                        partial_source = {
                            "depth": depth, "classes": state, "blocked_discovery": following,
                            "last_emitted_whisker": g,
                            "whiskers_emitted_from_partial_source": (
                                emitted[depth] - expanded[depth] * len(graph.conjugators)
                            ),
                        }
                        break
                    layers[depth + 1][following] = (state, g)
            distinct_edges[depth] += len(outputs)
            if partial_source is not None:
                break
            expanded[depth] += 1
    # A completed run can record a miss. A partial run can only record a hit.
    hit = target in layers[3]
    status = budget.cutoff or "complete"
    result = [status, hit if hit or status == "complete" else None,
              list(map(len, layers)), expanded, emitted, distinct_edges]
    witness = None
    if hit:
        state = target
        states = [state]
        whiskers = []
        for depth in range(3, 0, -1):
            state, g = layers[depth][state]
            states.append(state)
            whiskers.append(g)
        witness = {"class_states": states[::-1], "finite_whiskers": whiskers[::-1]}
        assert verify_finite_route(graph, pattern, witness)
    return result, witness, partial_source


def verify_finite_route(graph, pattern, witness):
    states = witness["class_states"]
    for i, (slot, sign) in enumerate(pattern):
        before, after = states[i:i + 2]
        multiplier = before[1 - slot]
        g = witness["finite_whiskers"][i]
        if sign == -1:
            multiplier = inv(multiplier)
        changed = mul(before[slot], mul(mul(g, multiplier), inv(g)))
        if graph.classes[changed] != after[slot] or before[1 - slot] != after[1 - slot]:
            return False
    return True


def orient_target(pair, swap, mask):
    ordered = pair[::-1] if swap else pair
    return tuple(inverse(word) if mask & (1 << slot) else word
                 for slot, word in enumerate(ordered))


def apply_product(pair, slot, sign, whisker):
    multiplier = pair[1 - slot]
    if sign == -1:
        multiplier = inverse(multiplier)
    next_pair = list(pair)
    next_pair[slot] = free(pair[slot] + whisker + multiplier + inverse(whisker))
    return tuple(next_pair)


def control(graph):
    target = orient_target(P4, 1, 1)
    pattern = ((0, -1), (1, 1), (0, 1))
    whiskers = ("xy", "Yx", "yx")
    pairs = [target]
    for (slot, sign), whisker in zip(reversed(pattern), reversed(whiskers)):
        pairs.append(apply_product(pairs[-1], slot, -sign, whisker))
    pairs.reverse()
    assert all(apply_product(before, slot, sign, whisker) == after
               for before, after, (slot, sign), whisker
               in zip(pairs, pairs[1:], pattern, whiskers))
    scramble = ("xy", "y")
    source = eval_pair(pairs[0], scramble)
    matrix, basis, backwards, aligned = align(source, pattern, target)
    assert aligned == pairs[0] and backwards == scramble
    budget = Budget()
    runs = []
    for generators in GENERATORS:
        start_image = graph.image(aligned, generators)
        target_image = graph.image(target, generators)
        result, path, _ = traverse(graph, start_image, target_image, pattern, budget)
        assert result[:2] == ["complete", True]
        runs.append([start_image, target_image, result, path])
    return {"source": source, "target": target, "target_swap_and_mask": [1, 1],
            "pattern": pattern, "free_whiskers": whiskers, "exact_pairs": pairs,
            "matrix": matrix, "basis": basis, "inverse_basis": backwards, "runs": runs}


def execute():
    started = monotonic()
    budget = Budget()
    ordered = read_pinned("e31_ordered_classical_ledger.json", E31_HASH)
    e23_data = read_pinned("e23_k3_control_receipt.json", E23_HASH)
    e23 = e23_data["elementary_k3_to_ak"]
    assert len(ordered["steps"]) == 66 and len(e23["steps"]) == 47
    assert replay(("XyyxYYY", "YxxyXXX"), ordered)[0] == E31_END
    assert tuple(e23_data["seed_input"]) == P4
    assert replay(P4, e23)[0] == ("xyxYXY", "xxxYYYY")
    graph = ClassGraph()
    positive = control(graph)
    comparisons = []
    survivors = []
    partial = None
    for pattern_index, pattern in enumerate(product(OPERATIONS, repeat=3)):
        if not budget.available():
            break
        for order, mask in product(range(2), range(4)):
            if not budget.available():
                break
            target = orient_target(P4, order, mask)
            matrix, basis, backwards, aligned = align(E31_END, pattern, target)
            index = 8 * pattern_index + 4 * order + mask
            runs = [None, None]
            witnesses = []
            for rep_index, generators in enumerate(GENERATORS):
                if not budget.available():
                    break
                start_image = graph.image(aligned, generators)
                end_image = graph.image(target, generators)
                result, witness, source = traverse(
                    graph, start_image, end_image, pattern, budget)
                runs[rep_index] = [start_image, end_image, *result]
                witnesses.append(witness)
                if result[0] != "complete":
                    partial = {"comparison": index, "evaluation": rep_index,
                               "partial_expansion": source,
                               "exhibited_hit": witness,
                               "unexpanded_by_expandable_depth": [
                                   result[2][depth] - result[3][depth] for depth in range(3)
                               ]}
                    break
            # Record a basis for each comparison without storing its duplicate word images.
            comparisons.append([index, matrix, basis, backwards, *runs])
            if all(run is not None and run[3] is True for run in runs):
                survivors.append({"comparison": index, "pattern": pattern,
                                  "target_order": order, "target_inversion_mask": mask,
                                  "target": target, "matrix": matrix, "basis": basis,
                                  "inverse_basis": backwards, "lifted_source": aligned,
                                  "lifted_source_total_based_length": sum(map(len, aligned)),
                                  "witnesses": witnesses})

    per_rep = []
    for rep_index in range(2):
        runs = [row[4 + rep_index] for row in comparisons if row[4 + rep_index] is not None]
        totals = {"pass": sum(run[3] is True for run in runs),
                  "fail": sum(run[3] is False for run in runs),
                  "complete_graphs": sum(run[2] == "complete" for run in runs),
                  "started_graphs": len(runs)}
        totals["untested_or_inconclusive"] = 512 - totals["pass"] - totals["fail"]
        for key, offset, depth_count in (("discovered", 4, 4), ("expanded", 5, 3),
                                         ("emitted", 6, 3), ("distinct_edges", 7, 3)):
            totals[key] = [sum(run[offset][depth] for run in runs) for depth in range(depth_count)]
        per_rep.append(totals)
    assert budget.discovered == sum(sum(rep["discovered"]) for rep in per_rep)
    complete = sum(all(row[i] is not None and row[i][2] == "complete" for i in (4, 5))
                   for row in comparisons)
    pair_results = Counter(tuple(row[i][3] for i in (4, 5)) for row in comparisons
                           if all(row[i] is not None and row[i][3] is not None for i in (4, 5)))
    completed_runs = sum(rep["complete_graphs"] for rep in per_rep)
    started_runs = sum(rep["started_graphs"] for rep in per_rep)
    comparisons.extend([index, None, None, None, None, None]
                       for index in range(len(comparisons), 512))
    shortest = min(survivors,
                   key=lambda hit: (hit["lifted_source_total_based_length"], hit["comparison"]),
                   default=None)
    files = ("e31_ordered_classical_ledger.json", "e23_k3_control_receipt.json",
             "e27_ledger_replay.py", Path(__file__).name)
    return {
        "task": "SP4-CERT-E32",
        "input_revision": "cf64966eb4d2a835fc98a1dacf6ff0387a61a717 plus SPB frozen handoffs",
        "status": budget.cutoff or "exhausted",
        "source": E31_END, "target": P4, "endpoint_ledger_replays": [66, 47],
        "generators": GENERATORS, "group_order": len(graph.conjugators),
        "class_representatives_and_sizes": list(graph.sizes.items()),
        "bounds": {"state_cap": STATE_CAP, "seconds_cap": TIME_CAP, "depth": 3},
        "ordering": {
            "product_alphabet_slot_and_multiplier_sign": OPERATIONS,
            "pattern": "Lexicographic in the displayed operation alphabet",
            "target": "Original then swapped order, each with inversion masks 0,1,2,3",
            "inversion_mask": "Bit zero inverts the first ordered target relator",
            "finite_states": "Lexicographic tuples of least row-major class representatives",
            "finite_whiskers": "Lexicographic order on all 336 row-major matrices",
        },
        "comparison_row_fields": ["comparison", "basis_matrix", "basis", "inverse_basis",
                                  "evaluation_0", "evaluation_1"],
        "evaluation_row_fields": ["source_classes", "target_classes", "graph_status", "pass",
                                  "depths_0_to_3_discovered", "depths_0_to_2_expanded",
                                  "depths_0_to_2_whisker_emissions",
                                  "depths_0_to_2_distinct_class_edges"],
        "per_evaluation": per_rep, "total_discovered": budget.discovered,
        "complete_comparisons": complete, "complete_tagged_runs": completed_runs,
        "started_tagged_runs": started_runs,
        "paired_results_pass_pass_pass_fail_fail_pass_fail_fail": [
            pair_results[pair] for pair in ((True, True), (True, False), (False, True), (False, False))
        ],
        "partial_run": partial,
        "unstarted_tagged_runs": 1024 - started_runs,
        "unexhausted_tagged_runs": 1024 - completed_runs,
        "comparisons_with_undetermined_combined_result": 512 - sum(pair_results.values()),
        "comparisons": comparisons,
        "two_evaluation_survivor_indices": [hit["comparison"] for hit in survivors],
        "shortest_literal_survivor_order": "Least total freely reduced based length of the two lifted source words, then comparison index",
        "shortest_literal_survivor": shortest,
        "positive_control": positive,
        "execution": {"elapsed_seconds": monotonic() - started,
                      "python": platform.python_version(), "platform": platform.platform(),
                      "sha256": {name: sha256((HERE / name).read_bytes()).hexdigest() for name in files}},
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    data = execute()
    # Keep each comparison on one line while leaving the counters and witness readable.
    rows = data.pop("comparisons")
    encoded_rows = ",\n".join("    " + json.dumps(row, separators=(",", ":")) for row in rows)
    receipt = json.dumps(data, indent=2)
    output = receipt[:-2] + ',\n  "comparisons": [\n' + encoded_rows + "\n  ]\n}\n"
    if len(output.encode()) >= 1024**2:
        raise ValueError("Receipt exceeds the repository size limit")
    if args.output:
        args.output.write_text(output)
    else:
        print(output, end="")


if __name__ == "__main__":
    main()
