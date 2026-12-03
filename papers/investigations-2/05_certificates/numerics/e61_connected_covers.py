"""Census connected finite covers of the frozen native E47 tag 182 mount."""

import argparse
from collections import Counter
from hashlib import sha256
from itertools import permutations
import json
from math import factorial
from pathlib import Path
import platform
from time import monotonic

from e57_residual_permutations import (
    class_size, cycle_type, evaluate, fixes_all, instructions, inverted,
    partitions, representative, table,
)

HERE = Path(__file__).resolve().parent
E47 = HERE / "e47_realized_partners_receipt.json"
E47_HASH = "969b46b6d7ede64764dff8640c78a951aa507e37a22fc38aeae0a405f13490c6"
DEGREES = (2, 3, 4, 5, 6, 7)
PAIR_CAP = 90_000
ORBIT_CAP = 90_000
WORD_CAP = 15_000
SECONDS = 600
STRATA = ("full", "transitive", "transitive_even", "transitive_not_even")


class Cutoff(Exception):
    pass


class Budget:
    def __init__(self):
        self.started = monotonic()
        self.normalized = self.orbits = self.max_raw = 0
        self.direct_control_pairs = 0

    def check_time(self):
        if monotonic() - self.started >= SECONDS:
            raise Cutoff("time")

    def word(self, word):
        self.max_raw = max(self.max_raw, len(word))
        self.check_time()
        if len(word) > WORD_CAP:
            raise Cutoff("word")
        assert set(word) <= set("xXyY")
        return word

    def pair(self, direct=False):
        self.check_time()
        if direct:
            self.direct_control_pairs += 1
        else:
            if self.normalized >= PAIR_CAP:
                raise Cutoff("normalized_pairs")
            self.normalized += 1

    def orbit(self, x, y):
        self.check_time()
        if self.orbits >= ORBIT_CAP:
            raise Cutoff("orbit_traversals")
        self.orbits += 1
        visited = {0}
        traversal = [0]
        for point in traversal:
            for next_point in (x[point], y[point]):
                if next_point not in visited:
                    visited.add(next_point)
                    traversal.append(next_point)
        return tuple(traversal)


def choose_strata(n, orbit, even):
    if len(orbit) < n:
        return ("full",)
    return "full", "transitive", "transitive_even" if even else "transitive_not_even"


def is_even(p):
    return (len(p) - len(cycle_type(p))) % 2 == 0


def add(rows, labels, weight, a_type, b_type):
    for label in labels:
        counts = rows[label]
        counts["normalized_hits"] += 1
        counts["weighted_hits"] += weight
        if a_type != b_type:
            counts["normalized_marked_disagreements"] += 1
            counts["weighted_marked_disagreements"] += weight
        counts["U_histogram"][a_type] += weight
        counts["V_histogram"][b_type] += weight


def fresh_rows():
    return {label: {"normalized_hits": 0, "weighted_hits": 0,
                    "normalized_marked_disagreements": 0, "weighted_marked_disagreements": 0,
                    "U_histogram": Counter(), "V_histogram": Counter()} for label in STRATA}


def verified_tables(rows, complete):
    for label in ("U_histogram", "V_histogram"):
        assert rows["transitive"][label] == (
            rows["transitive_even"][label] + rows["transitive_not_even"][label])
    for value in rows.values():
        u, v = value["U_histogram"], value["V_histogram"]
        assert sum(u.values()) == sum(v.values()) == value["weighted_hits"]
        value["histograms_differ"] = u != v if complete else None
        value["U_histogram"], value["V_histogram"] = table(u), table(v)
    for key in ("normalized_hits", "weighted_hits", "normalized_marked_disagreements",
                "weighted_marked_disagreements"):
        assert rows["transitive"][key] == rows["transitive_even"][key] + rows["transitive_not_even"][key]
        assert rows["full"][key] >= rows["transitive"][key]
    return rows


def run_census(degree, words, budget):
    identity = tuple(range(degree))
    y_rows = tuple((y, inverted(y), is_even(y)) for y in permutations(identity))
    h_code, u_code, v_code = map(instructions, map(budget.word, words))
    histograms = fresh_rows()
    first_marked = {}
    first_action = {}
    partition_rows = []
    status = None
    partial_node = None
    for shape in partitions(degree):
        x = representative(shape)
        x_inverse, x_even = inverted(x), is_even(x)
        assert cycle_type(x) == shape
        weight = class_size(shape)
        pairs = hits = 0
        for i, (y, y_inverse, y_even) in enumerate(y_rows):
            try:
                budget.pair()
                pairs += 1
                images = (x, x_inverse, y, y_inverse)
                if not fixes_all(h_code, images, identity):
                    continue
                orbit = budget.orbit(x, y)
            except Cutoff as error:
                status = str(error)
                partial_node = {"x_partition": shape, "y_index": i}
                break
            hits += 1
            even = x_even and y_even
            labels = choose_strata(degree, orbit, even)
            u, v = (evaluate(code, images, identity) for code in (u_code, v_code))
            u_type, v_type = cycle_type(u), cycle_type(v)
            add(histograms, labels, weight, u_type, v_type)
            new_firsts = [label for label in labels if label not in first_action]
            new_mismatches = [label for label in labels if label not in first_marked and u_type != v_type]
            if new_firsts or new_mismatches:
                held_image = evaluate(h_code, images, identity)
                assert held_image == identity
                certificate = {"degree": degree, "x_partition": shape, "y_index": i,
                               "x_class_size": weight, "x": x, "y": y, "orbit_of_0": orbit,
                               "even_image": even, "H": held_image, "U": u, "V": v,
                               "U_type": u_type, "V_type": v_type}
                first_action.update(dict.fromkeys(new_firsts, certificate))
                first_marked.update(dict.fromkeys(new_mismatches, certificate))
        partition_rows.append([shape, x, weight, pairs, hits])
        if status:
            break
    normalized = sum(row[3] for row in partition_rows)
    weighted = sum(row[2] * row[3] for row in partition_rows)
    if status is None:
        assert normalized == len(tuple(partitions(degree))) * factorial(degree)
        assert weighted == factorial(degree)**2
    assert histograms["full"]["normalized_hits"] == sum(row[4] for row in partition_rows)
    assert histograms["full"]["weighted_hits"] == sum(row[2] * row[4] for row in partition_rows)
    histograms = verified_tables(histograms, status is None)
    return {"degree": degree, "normalized_pairs": normalized, "weighted_pairs": weighted,
            "partition_X_weight_pairs_relator_hits": partition_rows,
            "strata": histograms, "first_action_by_stratum": first_action,
            "first_marked_witness_by_stratum": first_marked,
            "separating_strata": [label for label in STRATA if histograms[label]["histograms_differ"]],
            "cutoff": status, "partial_node": partial_node}


def direct_census(degree, words, budget):
    """Use labeled generator pairs for the low-degree weighting control."""
    identity = tuple(range(degree))
    all_permutations = tuple(permutations(identity))
    h_code, u_code, v_code = map(instructions, map(budget.word, words))
    rows = fresh_rows()
    for x in all_permutations:
        for y in all_permutations:
            budget.pair(direct=True)
            images = (x, inverted(x), y, inverted(y))
            if evaluate(h_code, images, identity) != identity:
                continue
            orbit = budget.orbit(x, y)
            labels = choose_strata(degree, orbit, is_even(x) and is_even(y))
            u_type, v_type = (cycle_type(evaluate(code, images, identity)) for code in (u_code, v_code))
            add(rows, labels, 1, u_type, v_type)
    return verified_tables(rows, True)


def compare_weighted(rows, direct_rows):
    for label in STRATA:
        for key in ("weighted_hits", "weighted_marked_disagreements",
                    "U_histogram", "V_histogram", "histograms_differ"):
            assert rows[label][key] == direct_rows[label][key]


def exact_mount():
    data = E47.read_bytes()
    assert sha256(data).hexdigest() == E47_HASH
    pool = [item for item in json.loads(data)["mounts"]
            if item["tag"] == 182 and item["slot"] == 0]
    assert len(pool) == 1
    mounted = pool[0]
    held, (u, v) = mounted["shared_H"], mounted["partners"]
    assert mounted["left_ledger"]["end"] == [held, u]
    assert mounted["right_ledger"]["end"] == [held, v]
    assert mounted["left_ledger"]["start"] == ["XyyxYYY", "YxxyXXX"]
    assert mounted["right_ledger"]["start"] == ["XyyyxYYYY", "XYxxY"]
    assert mounted["basis"] == ["YxYYY", "yyyX"] and mounted["inverse_basis"] == ["YYXYXYX", "YX"]
    return {"class": "E47 native", "tag": mounted["tag"], "slot": mounted["slot"],
            "H": held, "U": u, "V": v, "basis": mounted["basis"],
            "inverse_basis": mounted["inverse_basis"], "schedule": mounted["schedule"],
            "target_swap": mounted["target_swap"], "target_mask": mounted["target_mask"],
            "source_ledger_sha256": E47_HASH}


def execute():
    mounted = exact_mount()
    budget = Budget()
    control_words = ("xx", "x", "y")
    control = run_census(3, control_words, budget)
    assert control["cutoff"] is None
    control_direct = direct_census(3, control_words, budget)
    compare_weighted(control["strata"], control_direct)
    assert control["strata"]["transitive_even"]["histograms_differ"]
    assert control["strata"]["transitive_not_even"]["weighted_hits"] > 0
    control_orbits, control_states = budget.orbits, budget.normalized
    rows = []
    first_exclusion = None
    first_marked = {}
    literal_control = None
    for degree in DEGREES:
        words = tuple(mounted[key] for key in ("H", "U", "V"))
        current = run_census(degree, words, budget)
        rows.append(current)
        if degree == 2 and current["cutoff"] is None:
            literal_control = direct_census(degree, words, budget)
            compare_weighted(current["strata"], literal_control)
        for label, witness in current["first_marked_witness_by_stratum"].items():
            first_marked.setdefault(label, witness)
        if current["separating_strata"]:
            first_exclusion = {"degree": degree, "strata": current["separating_strata"]}
            break
        if current["cutoff"]:
            break
    files = (Path(__file__), E47, HERE / "e57_residual_permutations.py")
    return {"task": "SP4-CERT-E61", "input_revision": "cf64966 plus frozen E47 receipt",
            "mount": mounted, "degrees_allowed": DEGREES, "strata": STRATA,
            "bounds": {"normalized_pairs": PAIR_CAP, "orbit_traversals": ORBIT_CAP,
                       "word_symbols": WORD_CAP, "seconds": SECONDS},
            "synthetic_control_H_U_V": control_words, "synthetic_control_census": control,
            "synthetic_control_direct_labeled": control_direct,
            "synthetic_control_normalized": control_states, "synthetic_control_orbits": control_orbits,
            "literal_degree_two_direct_control": literal_control,
            "normalized_pairs_charged": budget.normalized, "orbit_traversals_charged": budget.orbits,
            "direct_control_pairs": budget.direct_control_pairs, "max_raw_symbols": budget.max_raw,
            "first_histogram_exclusion": first_exclusion, "first_marked_witness_by_stratum": first_marked,
            "results": rows, "cutoff": rows[-1]["cutoff"],
            "execution": {"seconds": monotonic() - budget.started, "python": platform.python_version(),
                          "platform": platform.platform(), "sha256_by_filename": {
                              file.name: sha256(file.read_bytes()).hexdigest() for file in files}}}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=HERE / "e61_connected_covers_receipt.json")
    args = parser.parse_args()
    receipt = execute()
    output = json.dumps(receipt, indent=2) + "\n"
    if len(output.encode()) >= 1024**2:
        raise ValueError("Receipt exceeds repository size limit")
    args.output.write_text(output)
    print(json.dumps({field: receipt[field] for field in (
        "first_histogram_exclusion", "first_marked_witness_by_stratum", "normalized_pairs_charged",
        "orbit_traversals_charged", "cutoff")}))


if __name__ == "__main__":
    main()
