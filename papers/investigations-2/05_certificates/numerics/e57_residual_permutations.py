"""Census the frozen E40-local tag 81 in symmetric groups of degrees 2 through 7."""

import argparse
from collections import Counter
from hashlib import sha256
from itertools import permutations
import json
from math import factorial, prod
from pathlib import Path
import platform
from time import monotonic

from e41_marked_arc_replay import exponent, inverse, reduce, rotation

HERE = Path(__file__).resolve().parent
E53 = HERE / "e53_prefix_mounts_receipt.json"
E53_HASH = "851fb8d7bc508e51f0138a2737c2f70bafce67f32967feb26e8642df8b54ce81"
DEGREES = (2, 3, 4, 5, 6, 7)
NODE_CAP = 95_000
WORD_CAP = 15_000
SECONDS = 600
POSITIONS = {letter: i for i, letter in enumerate("xXyY")}


class Cutoff(Exception):
    pass


class Budget:
    def __init__(self):
        self.started = monotonic()
        self.visited = 0
        self.max_symbols = 0

    def word(self, word):
        self.max_symbols = max(self.max_symbols, len(word))
        if len(word) > WORD_CAP:
            raise Cutoff("word")
        if not set(word) <= POSITIONS.keys():
            raise ValueError("Unrecognized free-group letter")
        return word

    def visit(self):
        if self.visited >= NODE_CAP:
            raise Cutoff("nodes")
        if monotonic() - self.started >= SECONDS:
            raise Cutoff("time")
        self.visited += 1


def inverted(p):
    backwards = [0] * len(p)
    for i, j in enumerate(p):
        backwards[j] = i
    return tuple(backwards)


def compose(p, q):
    """Apply q and then p."""
    return tuple(p[i] for i in q)


def instructions(word):
    return tuple(POSITIONS[letter] for letter in reversed(word))


def functions(code, images):
    return tuple(images[index] for index in code)


def run_point(operations, point):
    for step in operations:
        point = step[point]
    return point


def evaluate(code, images, identity):
    operations = functions(code, images)
    return tuple(run_point(operations, point) for point in identity)


def fixes_all(code, images, identity):
    operations = functions(code, images)
    return all(run_point(operations, point) == point for point in identity)


def cycle_type(p):
    seen = [False] * len(p)
    lengths = []
    for start in range(len(p)):
        if seen[start]:
            continue
        point = start
        size = 0
        while not seen[point]:
            seen[point] = True
            point = p[point]
            size += 1
        lengths.append(size)
    return tuple(sorted(lengths))


def partitions(total, least=1):
    if total == 0:
        yield ()
    for first in range(least, total + 1):
        for tail in partitions(total - first, first):
            yield (first,) + tail


def representative(partition):
    values = []
    for part in partition:
        start = len(values)
        values.extend(range(start + 1, start + part))
        values.append(start)
    return tuple(values)


def class_size(partition):
    denominator = prod(length ** count * factorial(count)
                       for length, count in Counter(partition).items())
    return factorial(sum(partition)) // denominator


def table(counts):
    return [[kind, count] for kind, count in sorted(counts.items())]


def mount(budget):
    data = E53.read_bytes()
    assert sha256(data).hexdigest() == E53_HASH
    entries = [item for item in json.loads(data)["mounts"]
               if item["tag"] == 81 and item["tag_scope"] == "E40 alternating local"]
    assert len(entries) == 1
    row = entries[0]
    assert row["held_slot"] == 1 and row["basis"] == ["y", "yX"]
    raw_h, raw_u, raw_v = (budget.word(row[key])
                           for key in ("held", "native_partner", "control_partner"))
    start = budget.word(row["aligned"][1])
    g0 = budget.word(row["left_mount"]["initial_named_slot_whisker"])
    s = budget.word(row["left_mount"]["products"][1]["whisker"])
    v = budget.word(row["target"][0])
    u = inverse(start)
    assert (u, v) == ("xYYXyyy", "yyyyXYYYx")
    original_h_basing = reduce(budget.word(g0 + start + inverse(g0)))
    conjugator = reduce(budget.word(inverse(s) + g0))
    assert reduce(budget.word(original_h_basing + s + raw_u + inverse(s))) == raw_h
    assert reduce(budget.word(conjugator + u + inverse(conjugator)
                              + inverse(s) + raw_h + s)) == raw_u
    assert reduce(budget.word(v + raw_h)) == raw_v
    assert exponent(raw_h) == (1, -3) and exponent(u) == exponent(v) == (0, 1)
    assert rotation(u) != rotation(v) and rotation(u) != rotation(inverse(v))
    return {"tag_scope": row["tag_scope"], "tag": row["tag"], "held_slot": row["held_slot"],
            "basis": row["basis"], "inverse_basis": row["inverse_basis"],
            "raw_H": raw_h, "raw_U": raw_u, "raw_V": raw_v, "u": u, "v": v,
            "original_named_word": start, "g0": g0, "s": s, "left_conjugator": conjugator,
            "based_named_word_B0": original_h_basing,
            "free_group_oriented_cyclic_words": [rotation(u), rotation(v)],
            "residual": "Exists g in F(x,y) with g u g^-1 v^-1 in the normal closure of H"}


def census(degree, held, left, right, budget, raw_left=None, raw_right=None, by=""):
    identity = tuple(range(degree))
    ys = tuple((y, inverted(y)) for y in permutations(identity))
    h_code, u_code, v_code = map(instructions, (held, left, right))
    extra = None
    if raw_left is not None:
        extra = tuple(map(instructions, (raw_left, raw_right, by)))
    partitions_tried = []
    u_hist, v_hist = Counter(), Counter()
    normalized = weighted = normalized_homs = weighted_homs = mismatches = 0
    first = None
    reason = None
    for shape in partitions(degree):
        x = representative(shape)
        assert cycle_type(x) == shape
        x_inverse = inverted(x)
        weight = class_size(shape)
        done = hits = disagree = 0
        for y_index, (y, y_inverse) in enumerate(ys):
            try:
                budget.visit()
            except Cutoff as exc:
                reason = str(exc)
                break
            done += 1
            images = (x, x_inverse, y, y_inverse)
            if not fixes_all(h_code, images, identity):
                continue
            hits += 1
            u, v = (evaluate(code, images, identity) for code in (u_code, v_code))
            if extra is not None:
                raw_u, raw_v, conjugator = (evaluate(code, images, identity) for code in extra)
                assert raw_u == compose(compose(conjugator, u), inverted(conjugator))
                assert raw_v == v
                assert cycle_type(raw_u) == cycle_type(u) and cycle_type(raw_v) == cycle_type(v)
            u_type, v_type = cycle_type(u), cycle_type(v)
            u_hist[u_type] += weight
            v_hist[v_type] += weight
            if u_type != v_type:
                disagree += 1
                if first is None:
                    first = {"degree": degree, "x_partition": shape, "x": x, "y": y,
                             "y_index": y_index, "x_class_size": weight,
                             "H_image": evaluate(h_code, images, identity),
                             "u_image": u, "v_image": v, "u_cycles": u_type, "v_cycles": v_type}
                    assert first["H_image"] == identity
                    if extra is not None:
                        first.update(raw_U_image=raw_u, raw_V_image=raw_v,
                                     raw_U_cycles=cycle_type(raw_u), raw_V_cycles=cycle_type(raw_v))
        normalized += done
        weighted += done * weight
        normalized_homs += hits
        weighted_homs += hits * weight
        mismatches += disagree
        partitions_tried.append([shape, x, weight, done, hits, disagree])
        if reason:
            break
    assert sum(u_hist.values()) == sum(v_hist.values()) == weighted_homs
    if reason is None:
        assert weighted == factorial(degree) ** 2
        assert normalized == len(partitions_tried) * factorial(degree)
        assert len(partitions_tried) == len(tuple(partitions(degree)))
    return {"degree": degree, "expected_weighted_generator_pairs": factorial(degree)**2,
            "partitions_partition_X_weight_normalized_pairs_relator_hits_marked_mismatches": partitions_tried,
            "normalized_pairs": normalized, "weighted_pairs": weighted,
            "normalized_relator_hits": normalized_homs, "weighted_homomorphisms": weighted_homs,
            "normalized_marked_mismatches": mismatches,
            "u_histogram": table(u_hist), "v_histogram": table(v_hist),
            "histograms_differ": u_hist != v_hist if reason is None else None,
            "first_marked_witness": first, "cutoff": reason}


def direct_census(degree, h, u, v):
    identity = tuple(range(degree))
    all_permutations = tuple(permutations(identity))
    h_code, u_code, v_code = map(instructions, (h, u, v))
    u_hist, v_hist = Counter(), Counter()
    for x in all_permutations:
        for y in all_permutations:
            images = (x, inverted(x), y, inverted(y))
            if evaluate(h_code, images, identity) == identity:
                u_hist[cycle_type(evaluate(u_code, images, identity))] += 1
                v_hist[cycle_type(evaluate(v_code, images, identity))] += 1
    return table(u_hist), table(v_hist)


def controls(budget):
    controls = []
    cases = (("signed_conjugacy_positive", "xyXY", "x", "yXY", False, False),
             ("marked_only_separation", "", "x", "y", True, False),
             ("full_histogram_separation", "xx", "x", "y", True, True))
    for label, h, u, v, marked, unmarked in cases:
        result = census(3, h, u, v, budget)
        assert result["cutoff"] is None
        assert (result["first_marked_witness"] is not None) == marked
        assert result["histograms_differ"] == unmarked
        assert (result["u_histogram"], result["v_histogram"]) == direct_census(3, h, u, v)
        controls.append({"label": label, "words_H_u_v": [h, u, v], "census": result})
    return controls


def execute():
    budget = Budget()
    mounted = mount(budget)
    positive_and_negative = controls(budget)
    control_count = budget.visited
    results = []
    first_marked = None
    first_unmarked = None
    for degree in DEGREES:
        row = census(degree, mounted["raw_H"], mounted["u"], mounted["v"], budget,
                     mounted["raw_U"], mounted["raw_V"], mounted["left_conjugator"])
        results.append(row)
        if first_marked is None and row["first_marked_witness"] is not None:
            first_marked = row["first_marked_witness"]
        if row["histograms_differ"]:
            first_unmarked = degree
            break
        if row["cutoff"]:
            break
    files = (Path(__file__), E53, HERE / "e41_marked_arc_replay.py")
    return {"task": "SP4-CERT-E57", "input_revision": "cf64966 plus exact E53 receipt",
            "mount": mounted, "degrees_allowed": DEGREES, "controls": positive_and_negative,
            "bounds": {"normalized_pairs": NODE_CAP, "word_symbols": WORD_CAP, "seconds": SECONDS},
            "control_normalized_pairs_charged": control_count,
            "normalized_pairs_charged": budget.visited, "max_raw_symbols": budget.max_symbols,
            "first_marked_witness": first_marked, "first_unmarked_exclusion_degree": first_unmarked,
            "results": results, "cutoff": results[-1]["cutoff"],
            "execution": {"seconds": monotonic() - budget.started, "python": platform.python_version(),
                          "platform": platform.platform(), "sha256_by_filename": {
                              file.name: sha256(file.read_bytes()).hexdigest() for file in files}}}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=HERE / "e57_residual_permutations_receipt.json")
    args = parser.parse_args()
    receipt = execute()
    output = json.dumps(receipt, indent=2) + "\n"
    if len(output.encode()) >= 1024**2:
        raise ValueError("Receipt exceeds repository size limit")
    args.output.write_text(output)
    print(json.dumps({field: receipt[field] for field in (
        "first_marked_witness", "first_unmarked_exclusion_degree", "normalized_pairs_charged", "cutoff")}))


if __name__ == "__main__":
    main()
