"""Independent exact permutation census for the mounted E40 tag 81."""

import argparse
from collections import Counter
from hashlib import sha256
from itertools import permutations
import json
from math import factorial
from pathlib import Path
from time import monotonic

from e33_three_product_replay import invert_word, reduce_word

MOUNT_FILE = Path(__file__).with_name("e53_prefix_mounts_receipt.json")
MOUNT_HASH = "851fb8d7bc508e51f0138a2737c2f70bafce67f32967feb26e8642df8b54ce81"
DEGREES = (2, 3, 4, 5, 6, 7)
NODE_CAP = 95_000
TIME_CAP = 600
WORD_CAP = 15_000


def conjugate(g, word):
    return g + word + invert_word(g)


def intake():
    raw = MOUNT_FILE.read_bytes()
    assert sha256(raw).hexdigest() == MOUNT_HASH
    source = json.loads(raw)
    assert source["source"] == ["XXXXXyxxxYxYXYXYxyy", "XXXYxxy"]
    assert source["target"] == ["XyyyxYYYY", "XYxxY"]
    mount = next(m for m in source["mounts"] if m["tag"] == 81 and m["tag_scope"] == "E40 alternating local")
    assert mount["held_slot"] == 1
    assert mount["schedule"] == [[0, -1], [1, 1], [0, -1], [1, 1]]
    assert mount["reverse_schedule"] == [[1, -1], [0, 1]]
    assert mount["basis"] == ["y", "yX"] and mount["inverse_basis"] == ["Yx", "x"]
    held, native, control = (mount[key] for key in ("held", "native_partner", "control_partner"))
    assert mount["left_mount"]["middle"] == [native, held]
    assert mount["right_mount"]["middle"] == [control, held]
    left_first, left_second = mount["left_mount"]["products"]
    right_first, right_second = mount["right_mount"]["products"]
    assert (left_first["slot"], left_first["sign"], left_second["slot"], left_second["sign"]) == (0, -1, 1, 1)
    assert (right_first["slot"], right_first["sign"], right_second["slot"], right_second["sign"]) == (1, -1, 0, 1)
    q = left_second["whisker"]
    b = mount["left_mount"]["initial_named_slot_whisker"]
    b_prime = reduce_word(conjugate(b, mount["aligned"][1]))
    assert left_second["before"] == [native, b_prime]
    assert reduce_word(b_prime + conjugate(q, native)) == held
    assert right_second["before"] == [mount["target"][0], held] and right_second["whisker"] == ""

    u, v = invert_word(mount["aligned"][1]), mount["target"][0]
    assert (u, v) == ("xYYXyyy", "yyyyXYYYx")
    c = reduce_word(invert_word(q) + b)
    raw_u = conjugate(c, u) + conjugate(invert_word(q), held)
    raw_v = v + held
    assert max(len(raw_u), len(raw_v)) <= WORD_CAP
    assert reduce_word(raw_u) == native and reduce_word(raw_v) == control
    return {"H": held, "U": native, "V": control, "u": u, "v": v, "c": c, "q": q, "b": b,
            "raw_factor_check_sizes": [len(raw_u), len(raw_v)]}


def partitions(total, minimum=1):
    if total == 0:
        yield ()
    for length in range(minimum, total + 1):
        for tail in partitions(total - length, length):
            yield (length,) + tail


def cycle_type(action):
    unseen = set(range(len(action)))
    cycles = []
    while unseen:
        start = min(unseen)
        point = action[start]
        unseen.remove(start)
        size = 1
        while point != start:
            unseen.remove(point)
            size += 1
            point = action[point]
        cycles.append(size)
    return tuple(sorted(cycles))


def cycle_representative(kind):
    action = []
    for length in kind:
        offset = len(action)
        action.extend(range(offset + 1, offset + length))
        action.append(offset)
    return tuple(action)


def weight(kind):
    factor = 1
    for size, repeat in Counter(kind).items():
        factor *= size**repeat * factorial(repeat)
    return factorial(sum(kind)) // factor


def invert(action):
    inverse = [0] * len(action)
    for index, target in enumerate(action):
        inverse[target] = index
    return tuple(inverse)


def action_letters(x, y):
    return dict(zip("xyXY", (x, y, invert(x), invert(y))))


def point_image(point, reversed_factors):
    for factor in reversed_factors:
        point = factor[point]
    return point


def action(word, table, *, identity_only=False):
    """For left actions, traverse each point from the rightmost letter to the left."""
    factors = [table[letter] for letter in reversed(word)]
    degree = len(table["x"])
    if identity_only:
        return all(point_image(point, factors) == point for point in range(degree))
    return tuple(point_image(point, factors) for point in range(degree))


def histogram(counter):
    return [[list(kind), count] for kind, count in sorted(counter.items())]


def control_checks():
    # Directly visit all degree-three actions. A signed conjugate must retain cycle type.
    group = tuple(permutations(range(3)))
    h, u, positive, negative = "xx", "xyXY", "y" + invert_word("xyXY") + "Y", "xxXX"
    totals = [Counter(), Counter(), Counter()]
    first_miss = None
    for x in group:
        for y in group:
            table = action_letters(x, y)
            if not action(h, table, identity_only=True):
                continue
            values = [cycle_type(action(word, table)) for word in (u, positive, negative)]
            assert values[0] == values[1]
            for counter, kind in zip(totals, values):
                counter[kind] += 1
            if first_miss is None and values[0] != values[2]:
                first_miss = {"x": x, "y": y, "cycle_types": values}
    assert totals[0] == totals[1] != totals[2] and first_miss is not None
    # Removing all relations lets the generator swap permute the action set.
    gen_x = Counter(cycle_type(x) for x in group for y in group)
    gen_y = Counter(cycle_type(y) for x in group for y in group)
    identity, transposition = group[:2]
    assert cycle_type(identity) != cycle_type(transposition) and gen_x == gen_y
    return {"degree": 3, "words": [h, u, positive, negative],
            "histograms": [histogram(counter) for counter in totals], "negative_witness": first_miss,
            "raw_pairs": len(group)**2, "marked_only_control": {
                "words": ["", "x", "y"], "x": identity, "y": transposition,
                "equal_histogram": histogram(gen_x),
            }}


def census(degree, words, started, previous_nodes):
    group = tuple(permutations(range(degree)))
    kinds = tuple(partitions(degree))
    counted_types = Counter(map(cycle_type, group))
    assert counted_types == {kind: weight(kind) for kind in kinds}
    assert sum(counted_types.values()) == factorial(degree)

    left, right = Counter(), Counter()
    mismatches = 0
    weighted_nodes = 0
    normal_nodes = 0
    hom_nodes = 0
    hom_weight = 0
    first_miss = None
    observers = []
    cutoff = None
    for kind in kinds:
        x = cycle_representative(kind)
        assert cycle_type(x) == kind
        wgt = weight(kind)
        start_counts = (normal_nodes, hom_nodes, mismatches)
        for y in group:
            if previous_nodes + normal_nodes >= NODE_CAP or monotonic() - started >= TIME_CAP:
                cutoff = {"x_kind": kind, "x": x, "y": y, "reason":
                          "nodes" if previous_nodes + normal_nodes >= NODE_CAP else "time"}
                break
            normal_nodes += 1
            weighted_nodes += wgt
            table = action_letters(x, y)
            if not action(words["H"], table, identity_only=True):
                continue
            hom_nodes += 1
            hom_weight += wgt
            u, v, native, control = [action(words[key], table) for key in ("u", "v", "U", "V")]
            assert native == action(conjugate(words["c"], words["u"]), table)
            assert control == v
            a, b = cycle_type(u), cycle_type(v)
            assert cycle_type(native) == a and cycle_type(control) == b
            left[a] += wgt
            right[b] += wgt
            if a != b:
                mismatches += 1
                if first_miss is None:
                    first_miss = {"x": x, "y": y, "H": action(words["H"], table),
                                  "u": u, "v": v, "U": native, "V": control, "cycle_types": [a, b]}
        observers.append({
            "cycle_type": kind, "x": x, "weight": wgt,
            "normalized_pairs": normal_nodes - start_counts[0],
            "normalized_H_trivial": hom_nodes - start_counts[1],
            "normalized_mismatches": mismatches - start_counts[2],
        })
        if cutoff:
            break
    assert sum(left.values()) == sum(right.values()) == hom_weight
    if not cutoff:
        assert normal_nodes == len(group) * len(kinds)
        assert weighted_nodes == len(group)**2
    return {"degree": degree, "normalized_pairs": normal_nodes, "weighted_pairs": weighted_nodes,
            "classes": observers, "normalized_H_trivial": hom_nodes, "weighted_H_trivial": hom_weight,
            "normalized_mismatches": mismatches, "fixed_basis_witness": first_miss,
            "u_histogram": histogram(left), "v_histogram": histogram(right),
            "histograms_differ": left != right if not cutoff else None, "cutoff": cutoff}


def run():
    started = monotonic()
    words = intake()
    assert all(len(word) <= WORD_CAP for word in words.values() if isinstance(word, str))
    control = control_checks()
    by_degree = []
    total = 0
    for degree in DEGREES:
        record = census(degree, words, started, total)
        total += record["normalized_pairs"]
        by_degree.append(record)
        if record["cutoff"] or record["histograms_differ"]:
            break
    return {"task": "SP4-CERT-E58", "tag": 81, "source_receipt_sha256": MOUNT_HASH,
            "convention": "zero-based left action; table[i] is the image of i",
            "words": words, "control": control, "normalized_pairs": total,
            "elapsed_seconds": monotonic() - started,
            "fixed_basis_witness_degree": next((r["degree"] for r in by_degree if r["fixed_basis_witness"]), None),
            "unmarked_exclusion_degree": next((r["degree"] for r in by_degree if r["histograms_differ"]), None),
            "degrees": by_degree}


def compare_report(own, peer):
    assert peer["task"] == "SP4-CERT-E57" and peer["mount"]["tag"] == own["tag"]
    assert own["source_receipt_sha256"] == peer["execution"]["sha256_by_filename"][MOUNT_FILE.name]
    for word in ("H", "U", "V", "u", "v"):
        key = f"raw_{word}" if word.isupper() else word
        assert own["words"][word] == peer["mount"][key]
    assert own["unmarked_exclusion_degree"] == peer["first_unmarked_exclusion_degree"]
    assert len(own["degrees"]) == len(peer["results"])
    matching_fields = (
        ("degree", "degree"), ("normalized_pairs", "normalized_pairs"), ("weighted_pairs", "weighted_pairs"),
        ("normalized_H_trivial", "normalized_relator_hits"), ("weighted_H_trivial", "weighted_homomorphisms"),
        ("normalized_mismatches", "normalized_marked_mismatches"), ("u_histogram", "u_histogram"),
        ("v_histogram", "v_histogram"), ("histograms_differ", "histograms_differ"), ("cutoff", "cutoff"),
    )
    compared_partitions = 0
    for report, canonical in zip(own["degrees"], peer["results"]):
        for field, peer_field in matching_fields:
            assert report[field] == canonical[peer_field], (report["degree"], field)
        counts = {tuple(kind): (wgt, nodes, hits, misses) for kind, _, wgt, nodes, hits, misses
                  in canonical["partitions_partition_X_weight_normalized_pairs_relator_hits_marked_mismatches"]}
        for row in report["classes"]:
            assert counts[tuple(row["cycle_type"])] == (
                row["weight"], row["normalized_pairs"], row["normalized_H_trivial"], row["normalized_mismatches"]
            )
            compared_partitions += 1
    witness = peer["first_marked_witness"]
    assert own["fixed_basis_witness_degree"] == witness["degree"]
    table = action_letters(witness["x"], witness["y"])
    for literal, recorded in (("H", "H_image"), ("U", "raw_U_image"), ("V", "raw_V_image"),
                              ("u", "u_image"), ("v", "v_image")):
        perm = action(own["words"][literal], table)
        assert list(perm) == witness[recorded]
    assert list(cycle_type(witness["u_image"])) == witness["u_cycles"]
    assert list(cycle_type(witness["v_image"])) == witness["v_cycles"]
    return {"matching_degrees": len(own["degrees"]), "matching_partitions": compared_partitions,
            "verified_E57_marked_witness": witness}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path)
    parser.add_argument("--compare", type=Path, help="verify the canonical E57 receipt")
    args = parser.parse_args()
    report = run()
    if args.compare:
        raw = args.compare.read_bytes()
        report["E57_comparison"] = compare_report(report, json.loads(raw))
        report["E57_sha256"] = sha256(raw).hexdigest()
    if args.out:
        data = json.dumps(report, separators=(",", ":")) + "\n"
        assert len(data.encode()) < 1024**2
        args.out.write_text(data)
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
