#!/usr/bin/env python3
"""Independent CERT E33 replay of the frozen rank-two, three-product test."""

import argparse
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
from time import monotonic

P = 7
IDENTITY = (1, 0, 0, 1)
REPRESENTATIONS = (
    ((1, 1, 0, 1), (1, 0, -1, 1)),
    ((0, -1, 1, -1), (0, -1, 1, 0)),
)
MOVES = ((0, 1), (0, -1), (1, 1), (1, -1))
TARGET_SIGNS = ((1, 1), (-1, 1), (1, -1), (-1, -1))
STATE_CAP = 100_000
TIME_CAP = 600
INPUT_HASHES = {
    "e06_handles.json": "f898a239259886909d3831361a4fc93c908ac7198e65dd1bf4f3750d26fe5f21",
    "e31_ordered_classical_ledger.json": "6423dbf82e12ddd19e338211f95332da531eb030130d07e6f89ae0b2452dd63f",
    "e23_k3_control_receipt.json": "a483dc206afe28f09fdf89d6070b255b611e3e964022f6bd782db1e0acf44e41",
}


def multiply(left, right, modulus=None):
    a, b, c, d = left
    e, f, g, h = right
    entries = (a * e + b * g, a * f + b * h, c * e + d * g, c * f + d * h)
    return tuple(entry % modulus for entry in entries) if modulus else entries


def det(matrix):
    a, b, c, d = matrix
    return a * d - b * c


def inverse(matrix, modulus=None):
    a, b, c, d = matrix
    scale = pow(det(matrix), -1, modulus) if modulus else det(matrix)
    entries = (scale * d, -scale * b, -scale * c, scale * a)
    return tuple(entry % modulus for entry in entries) if modulus else entries


def invert_word(word):
    return word[::-1].swapcase()


def reduce_word(word):
    stack = []
    for letter in word:
        if stack and stack[-1] == letter.swapcase():
            stack.pop()
        else:
            stack.append(letter)
    return "".join(stack)


def substitute(word, basis):
    x, y = basis
    alphabet = dict(zip("xyXY", (x, y, invert_word(x), invert_word(y))))
    return reduce_word("".join(alphabet[letter] for letter in word))


def exponent_matrix(pair):
    return tuple(word.count(letter) - word.count(letter.upper()) for word in pair for letter in "xy")


def replay_ledger(ledger, *, backwards=False):
    current = list(ledger["end"] if backwards else ledger["start"])
    steps = ledger["steps"]
    positions = range(len(steps) - 1, -1, -1) if backwards else range(len(steps))
    for index in positions:
        step = steps[index]
        slot = step["relator_index"]
        move = step["move"]
        argument = step.get("argument")
        if move == "invert":
            candidate = invert_word(current[slot])
        elif move == "conjugate":
            whisker = invert_word(argument) if backwards else argument
            candidate = whisker + current[slot] + invert_word(whisker)
        elif move == "right_multiply":
            assert argument == 1 - slot
            factor = current[argument]
            candidate = current[slot] + (invert_word(factor) if backwards else factor)
        else:
            raise ValueError(move)
        current[slot] = reduce_word(candidate)
        expected = step["after"]
        if backwards:
            expected = steps[index - 1]["after"] if index else ledger["start"]
        if current != expected:
            raise ValueError(f"ledger differs at step {index + 1}: {current!r} != {expected!r}")
    assert current == ledger["start" if backwards else "end"]
    return tuple(current)


def lift_basis(matrix):
    """Construct the lift by reducing the first column and reversing that elimination."""
    assert abs(det(matrix)) == 1
    rows = [list(matrix[:2]), list(matrix[2:])]
    elimination = []
    while rows[1][0]:
        quotient = rows[0][0] // rows[1][0]
        elimination.extend((("add", 0, -quotient), ("swap", 0, 0)))
        rows[0] = [left - quotient * right for left, right in zip(*rows)]
        rows.reverse()
    for slot in range(2):
        if rows[slot][slot] == -1:
            rows[slot] = [-entry for entry in rows[slot]]
            elimination.append(("invert", slot, 0))
    if rows[0][1]:
        elimination.append(("add", 0, -rows[0][1]))
        rows[0][1] = 0
    assert rows == [[1, 0], [0, 1]]

    def apply(operations):
        words = ["x", "y"]
        for operation, slot, power in operations:
            if operation == "swap":
                words.reverse()
            elif operation == "invert":
                words[slot] = invert_word(words[slot])
            elif power:
                factor = words[1 - slot] if power > 0 else invert_word(words[1 - slot])
                words[slot] = reduce_word(words[slot] + factor * abs(power))
        return tuple(words)

    construction = [(op, slot, -power) for op, slot, power in reversed(elimination)]
    basis, backward = apply(construction), apply(elimination)
    assert exponent_matrix(basis) == matrix
    assert exponent_matrix(backward) == inverse(matrix)
    assert tuple(substitute(word, backward) for word in basis) == ("x", "y")
    assert tuple(substitute(word, basis) for word in backward) == ("x", "y")
    return basis, backward, [entry for entry in construction if entry[0] != "add" or entry[2]]


class ClassGraph:
    def __init__(self):
        members = tuple(matrix for matrix in product(range(P), repeat=4) if det(matrix) % P == 1)
        inverses = {matrix: inverse(matrix, P) for matrix in members}
        assert len(members) == (P * P - 1) * P
        class_of = {}
        self.orbits = {}
        self.whiskers = {}
        for matrix in members:
            if matrix in class_of:
                continue
            witnesses = {}
            for whisker, back in inverses.items():
                conjugate = multiply(multiply(whisker, matrix, P), back, P)
                witnesses.setdefault(conjugate, whisker)
            assert matrix == min(witnesses)
            assert class_of.keys().isdisjoint(witnesses)
            class_of.update(dict.fromkeys(witnesses, matrix))
            self.orbits[matrix] = tuple(sorted(witnesses))
            self.whiskers[matrix] = witnesses
        assert class_of.keys() == inverses.keys()
        self.class_of = class_of
        self.inverses = inverses
        self.order = len(members)
        self.cache = {}

    def evaluate(self, pair, generators):
        x, y = (tuple(entry % P for entry in matrix) for matrix in generators)
        letters = dict(zip("xyXY", (x, y, inverse(x, P), inverse(y, P))))
        result = []
        for word in pair:
            value = IDENTITY
            for letter in word:
                value = multiply(value, letters[letter], P)
            result.append(self.class_of[value])
        return tuple(result)

    def neighbors(self, state, move):
        slot, sign = move
        left, right = state[slot], state[1 - slot]
        signed_factor = right if sign == 1 else inverse(right, P)
        signed_class = self.class_of[signed_factor]
        key = (left, signed_class)
        if key not in self.cache:
            products = {}
            centralizer_size = self.order // len(self.orbits[signed_class])
            for conjugate in self.orbits[signed_class]:
                image = self.class_of[multiply(left, conjugate, P)]
                witness, count = products.get(image, (self.whiskers[signed_class][conjugate], 0))
                products[image] = (witness, count + centralizer_size)
            self.cache[key] = products
        bring_to_rep = inverse(self.whiskers[signed_class][signed_factor], P)
        for target, (whisker, count) in self.cache[key].items():
            child = (target, state[1]) if slot == 0 else (state[0], target)
            yield child, multiply(whisker, bring_to_rep, P), count

    def literal_neighbors(self, state, move):
        slot, sign = move
        left, right = state[slot], state[1 - slot]
        factor = right if sign == 1 else self.inverses[right]
        for whisker, back in self.inverses.items():
            relative = multiply(multiply(whisker, factor, P), back, P)
            target = self.class_of[multiply(left, relative, P)]
            child = (target, right) if slot == 0 else (right, target)
            yield child, whisker, 1

    def check_class_table(self):
        """Check compression against all raw products and verify edge reversal."""
        for left, right in product(self.orbits, repeat=2):
            expected = {}
            for whisker, back in self.inverses.items():
                relative = multiply(multiply(whisker, right, P), back, P)
                child = self.class_of[multiply(left, relative, P)]
                expected[child] = expected.get(child, 0) + 1
            actual = {}
            for (child, held), whisker, count in self.neighbors((left, right), (0, 1)):
                assert held == right
                relative = multiply(multiply(whisker, right, P), self.inverses[whisker], P)
                assert self.class_of[multiply(left, relative, P)] == child
                assert any(previous == (left, right)
                           for previous, _, _ in self.neighbors((child, held), (0, -1)))
                actual[child] = count
            assert actual == expected


def enumerate_layers(graph, pattern, source, budget=None):
    layers = [{source: None}]
    counts = {key: [0] * len(pattern) for key in ("expanded", "class_edges", "raw_whisker_emissions")}
    for depth, move in enumerate(pattern):
        reached = {}
        parents = sorted(layers[-1])
        for index, state in enumerate(parents):
            outputs = set()
            try:
                if budget is not None:
                    budget.check_time()
                # Only a partly expanded parent requires the exact order of its whiskers.
                literal = budget is not None and STATE_CAP - budget.discovered < len(graph.orbits)
                successors = graph.literal_neighbors if literal else graph.neighbors
                for child, whisker, count in successors(state, move):
                    counts["raw_whisker_emissions"][depth] += count
                    outputs.add(child)
                    if child not in reached:
                        if budget is not None:
                            budget.discover()
                        reached[child] = (state, whisker)
            except CapReached as stopped:
                partial = {
                    "depth": depth,
                    "classes": state,
                    "blocked_discovery": child,
                    "last_emitted_whisker": whisker,
                    "whiskers_emitted_from_partial_source": (
                        counts["raw_whisker_emissions"][depth] - index * graph.order
                    ),
                } if outputs else None
                counts["class_edges"][depth] += len(outputs)
                counts.update({"cap": str(stopped), "incomplete_depth": depth,
                               "unexpanded_parents": len(parents) - index,
                               "partial_expansion": partial})
                layers.append(reached)
                return layers, counts
            counts["class_edges"][depth] += len(outputs)
            counts["expanded"][depth] += 1
        layers.append(reached)
    return layers, counts


class CapReached(Exception):
    pass


class Budget:
    def __init__(self):
        self.started = monotonic()
        self.discovered = 0

    def check_time(self):
        if monotonic() - self.started >= TIME_CAP:
            raise CapReached("time")

    def discover(self):
        self.check_time()
        if self.discovered >= STATE_CAP:
            raise CapReached("state")
        self.discovered += 1


def partition_control(graph, source, ledger, representations):
    # Actual E23 moves 5, 18, 22. Push the two intervening inversions to the end.
    pattern = ((1, -1), (0, 1), (0, 1))
    target = tuple(invert_word(word) for word in ledger["steps"][21]["after"])
    changed_target = (target[0], target[1] + "YxyX")
    assert exponent_matrix(changed_target) == exponent_matrix(target)
    assert product_exponents(exponent_matrix(source), pattern) == exponent_matrix(target)
    controls = []
    for generators in representations:
        start = graph.evaluate(source, generators)
        end = graph.evaluate(target, generators)
        altered = graph.evaluate(changed_target, generators)
        paths, _ = enumerate_layers(graph, pattern, start)
        assert end in paths[-1]
        reverse_pattern = tuple((slot, -sign) for slot, sign in reversed(pattern))
        reverse_paths, _ = enumerate_layers(graph, reverse_pattern, end)
        assert start in reverse_paths[-1]
        controls.append({"altered_classes": altered, "altered_pass": altered in paths[-1],
                         "layer_sizes": [len(layer) for layer in paths],
                         "source_classes": start, "target_classes": end})
    assert any(not item["altered_pass"] for item in controls)
    return {"pattern": pattern, "target": target, "altered_target": changed_target, "quotients": controls}


def product_exponents(matrix, pattern):
    rows = [matrix[:2], matrix[2:]]
    for slot, sign in pattern:
        rows[slot] = tuple(value + sign * extra for value, extra in zip(rows[slot], rows[1 - slot]))
    return rows[0] + rows[1]


def find_path(graph, layers, terminal, pattern):
    path = []
    for layer, (slot, sign) in zip(reversed(layers[1:]), reversed(pattern)):
        parent, whisker = layer[terminal]
        factor = parent[1 - slot]
        if sign == -1:
            factor = graph.inverses[factor]
        relative = multiply(multiply(whisker, factor, P), graph.inverses[whisker], P)
        assert graph.class_of[multiply(parent[slot], relative, P)] == terminal[slot]
        assert parent[1 - slot] == terminal[1 - slot]
        assert any(previous == parent
                   for previous, _, _ in graph.neighbors(terminal, (slot, -sign)))
        path.append({"from": parent, "to": terminal, "whisker": whisker})
        terminal = parent
    return list(reversed(path))


def run():
    budget = Budget()
    inputs = {}
    for name, expected_hash in INPUT_HASHES.items():
        data = Path(__file__).with_name(name).read_bytes()
        assert sha256(data).hexdigest() == expected_hash, name
        inputs[name] = json.loads(data)
    source_ledger = inputs["e31_ordered_classical_ledger.json"]
    native = tuple("".join(letter if sign == 1 else letter.upper()
                           for letter, sign, _, _ in handle["slots"])
                   for handle in inputs["e06_handles.json"]["two_handles"])
    assert native == ("XyyxYYY", "XyxxYXX")
    source = replay_ledger(source_ledger)
    assert replay_ledger(source_ledger, backwards=True) == tuple(source_ledger["start"])
    assert len(source_ledger["steps"]) == 66
    control_ledger = inputs["e23_k3_control_receipt.json"]["elementary_k3_to_ak"]
    p4 = tuple(control_ledger["start"])
    assert len(control_ledger["steps"]) == 47
    replay_ledger(control_ledger)
    replay_ledger(control_ledger, backwards=True)
    assert source == ("XXXXXyxxxYxYXYXYxyy", "XXXYxxy")
    assert p4 == ("XyyyxYYYY", "XYxxY")
    graph = ClassGraph()
    graph.check_class_table()
    control = partition_control(graph, p4, control_ledger, REPRESENTATIONS)

    records = []
    comparison = None
    cap = None
    try:
        for pattern in product(MOVES, repeat=3):
            after = product_exponents(exponent_matrix(source), pattern)
            for order in ((0, 1), (1, 0)):
                for signs in TARGET_SIGNS:
                    target = tuple(p4[slot] if sign == 1 else invert_word(p4[slot])
                                   for slot, sign in zip(order, signs))
                    target_exponents = exponent_matrix(target)
                    matrix = multiply(inverse(after), target_exponents)
                    assert multiply(after, matrix) == target_exponents
                    basis, inverse_basis, operations = lift_basis(matrix)
                    lifted = tuple(substitute(word, basis) for word in source)
                    assert product_exponents(exponent_matrix(lifted), pattern) == target_exponents
                    comparison = {"pattern": pattern, "order": order, "signs": signs,
                                  "matrix": matrix, "basis": basis, "inverse_basis": inverse_basis,
                                  "basis_operations": operations, "lifted_source": lifted,
                                  "target_words": target, "representations": []}
                    for generators in REPRESENTATIONS:
                        budget.check_time()
                        budget.discover()
                        start = graph.evaluate(lifted, generators)
                        end = graph.evaluate(target, generators)
                        layers, counts = enumerate_layers(graph, pattern, start, budget)
                        hit = len(layers) == len(pattern) + 1 and end in layers[-1]
                        record = {"start": start, "end": end, "layer_sizes": [len(layer) for layer in layers],
                                  "pass": hit if hit or "cap" not in counts else None, **counts}
                        comparison["representations"].append(record)
                        if record["pass"]:
                            record["path"] = find_path(graph, layers, end, pattern)
                        if "cap" in counts:
                            raise CapReached(counts["cap"])
                    records.append(comparison)
                    comparison = None
    except CapReached as stopped:
        cap = str(stopped)

    return {"order": graph.order, "class_sizes": sorted(map(len, graph.orbits.values())),
            "control": control, "cap": cap, "forward_discovered": budget.discovered,
            "total_seconds": monotonic() - budget.started, "comparisons": records,
            "stopped_comparison": comparison}


def summary(receipt):
    records = receipt["comparisons"]
    quotient_records = [run for record in records for run in record["representations"]]
    result = {key: value for key, value in receipt.items() if key != "comparisons"}
    result["tags_completed"] = len(records)
    result["quotient_runs_completed"] = len(quotient_records)
    partial = receipt["stopped_comparison"]
    if partial:
        quotient_records += partial["representations"]
        result["quotient_runs_completed"] += sum("cap" not in run for run in partial["representations"])
    result["forward_by_depth"] = [sum(run["layer_sizes"][depth]
                                     for run in quotient_records if len(run["layer_sizes"]) > depth)
                                  for depth in range(4)]
    assert sum(result["forward_by_depth"]) == receipt["forward_discovered"]
    for field in ("expanded", "class_edges", "raw_whisker_emissions"):
        result[field] = [sum(run[field][depth] for run in quotient_records) for depth in range(3)]
    counted = records + ([partial] if partial else [])
    result["passes"] = [sum(record["representations"][index]["pass"] is True for record in counted
                            if len(record["representations"]) > index)
                         for index in range(len(REPRESENTATIONS))]
    survivors = [record for record in counted if len(record["representations"]) == len(REPRESENTATIONS)
                 and all(run["pass"] for run in record["representations"])]
    result["joint_survivor_count"] = len(survivors)
    result["first_joint_survivor"] = survivors[0] if survivors else None
    return result


def compare_canonical(receipt, canonical):
    """Check tagged matrices, endpoint classes, membership and each layer's counts."""
    def compare(label, replayed, original):
        if replayed != original:
            raise ValueError(f"{label}: replay {replayed!r}; canonical {original!r}")

    receipt = json.loads(json.dumps(receipt))
    comparisons = receipt["comparisons"]
    if receipt["stopped_comparison"]:
        comparisons.append(receipt["stopped_comparison"])
    compare("discovered", receipt["forward_discovered"], canonical["total_discovered"])
    compare("started tags", len(comparisons),
            sum(row[1] is not None for row in canonical["comparisons"]))
    matched_runs = 0
    survivors = []
    for index, record in enumerate(comparisons):
        _, matrix, _, _, *runs = canonical["comparisons"][index]
        compare((index, "basis matrix"), record["matrix"], matrix[0] + matrix[1])
        for representation, (replayed, original) in enumerate(zip(record["representations"], runs)):
            fields = ["start", "end", "status", "pass", "layer_sizes",
                      "expanded", "raw_whisker_emissions", "class_edges"]
            replayed["status"] = replayed["cap"] + "_cap" if "cap" in replayed else "complete"
            for field, expected in zip(fields, original):
                compare((index, representation, field), replayed[field], expected)
            if "cap" in replayed:
                compare((index, representation, "partial expansion"), replayed["partial_expansion"],
                        canonical["partial_run"]["partial_expansion"])
            matched_runs += 1
        if len(record["representations"]) == len(REPRESENTATIONS) and all(
            run["pass"] for run in record["representations"]
        ):
            survivors.append(index)
    compare("started tagged quotient runs", matched_runs, canonical["started_tagged_runs"])
    compare("joint survivor indices", survivors, canonical["two_evaluation_survivor_indices"])
    return {"matched_tags": len(comparisons), "matched_runs": matched_runs,
            "matched_survivor_count": len(survivors)}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--full", action="store_true", help="include every tagged comparison")
    parser.add_argument("--compare", type=Path, help="compare results with the given E32 canonical receipt")
    args = parser.parse_args()
    receipt = run()
    output = receipt if args.full else summary(receipt)
    if args.compare:
        output["e32_comparison"] = compare_canonical(receipt, json.loads(args.compare.read_bytes()))
    print(json.dumps(output, indent=2))
