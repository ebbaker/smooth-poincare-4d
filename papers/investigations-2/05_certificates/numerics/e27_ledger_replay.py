"""Independently interpret the E25 and E26 receipts without their search or ledger code."""

import argparse
from collections import Counter, defaultdict
import hashlib
from itertools import permutations, product
import json
from pathlib import Path
import re


HERE = Path(__file__).resolve().parent
NATIVE = ("XyyxYYY", "YxxyXXX")
AK = ("xyxYXY", "xxxYYYY")
K3 = ("XyyyxYYYY", "XYxxY")
IDENTITY = ("x", "y")
TWISTS = (("xy", "y"), ("xY", "y"), ("x", "yx"), ("x", "yX"))
SAMPLES = ("first_outside_baseline", "first_interleaved", "first_interleaved_both",
           "first_plateau_exit", "first_at_max_depth")
PROMOTED = {
    "two_changed_native_relators": ("ak", 24, 4838, 67557),
    "ak_degree_eight_separation": ("ak", 28, 5656, 51210),
    "k3_degree_nine_survivor": ("k3", 24, 1961, 34509),
}
LAST = ("XXXYxxxYXXyxxxyyyXY", "XXXYxxy", "XXyxy")


def inverse(word):
    return word[::-1].swapcase()


def free(word):
    assert set(word) <= set("xXyY"), word
    while match := re.search("xX|Xx|yY|Yy", word):
        word = word[:match.start()] + word[match.end():]
    return word


def cyclic(word):
    word = free(word)
    while len(word) > 1 and word[0] == word[-1].swapcase():
        word = word[1:-1]
    return word


def oriented_rotation(word):
    word = cyclic(word)
    return min((word[i:] + word[:i] for i in range(len(word))), default="")


def cls(word):
    return min(oriented_rotation(word), oriented_rotation(inverse(word)))


def canon(pair):
    return tuple(sorted(map(cls, pair)))


def height(pair):
    return sum(len(cyclic(word)) for word in pair)


def signed_orders(pair):
    for ordering in permutations(pair):
        for signs in product((False, True), repeat=2):
            yield tuple(inverse(word) if sign else word for word, sign in zip(ordering, signs))


SIGNED = tuple(signed_orders(IDENTITY))
# The receipt increments the sign of x's image before the sign of y's image.
SIGNED = tuple(SIGNED[4 * branch + bit] for branch in range(2) for bit in (0, 2, 1, 3))


def eval_word(word, basis):
    image = dict(zip("xy", basis))
    result = [image[c.lower()].swapcase()[::-1] if c.isupper() else image[c] for c in word]
    return free("".join(result))


def eval_pair(pair, basis):
    return tuple(eval_word(word, basis) for word in pair)


def require_inverse(basis, backwards):
    assert eval_pair(basis, backwards) == eval_pair(backwards, basis) == IDENTITY


def exponent_matrix(pair):
    return [(word.count("x") - word.count("X"), word.count("y") - word.count("Y"))
            for word in pair]


def row_lift(matrix):
    """Build the lift by reducing the wanted matrix with Euclidean row operations."""
    rows = [list(row) for row in matrix]
    ans = IDENTITY

    def subtract(multiple):
        nonlocal ans
        rows[0] = [a - multiple * b for a, b in zip(*rows)]
        tail = ("y" if multiple >= 0 else "Y") * abs(multiple)
        ans = eval_pair(ans, ("x" + tail, "y"))

    while rows[1][0] != 0:
        subtract(rows[0][0] // rows[1][0])
        rows.reverse()
        ans = eval_pair(ans, ("y", "x"))
    for i in range(2):
        if rows[i][i] < 0:
            rows[i] = [-v for v in rows[i]]
            ans = eval_pair(ans, ("X", "y") if i == 0 else ("x", "Y"))
    subtract(rows[0][1])
    assert rows == [[1, 0], [0, 1]] and exponent_matrix(ans) == matrix
    return ans


def key(pair):
    keys = []
    for alternative in signed_orders(pair):
        (a, b), (c, d) = exponent_matrix(alternative)
        det = a * d - b * c
        assert abs(det) == 1
        lift = row_lift([(d * det, -b * det), (-c * det, a * det)])
        result = tuple(map(oriented_rotation, eval_pair(alternative, lift)))
        assert exponent_matrix(result) == [(1, 0), (0, 1)]
        keys.append(result)
    return min(keys)


def replay(start, ledger):
    assert tuple(ledger["start"]) == start
    assert all(free(word) == word for word in start)
    current = start
    based_total = sum(map(len, current))
    based_single = max(map(len, current))
    counts = Counter()
    labels = [0, 1]
    product_labels = []
    factors = []
    basis_trace = []
    for number, step in enumerate(ledger["steps"], 1):
        kind = step["move"]
        before = current
        counts[kind] += 1
        if kind == "basis":
            basis, backwards = tuple(step["basis"]), tuple(step["inverse_basis"])
            require_inverse(basis, backwards)
            basis_trace.append(basis)
            current = eval_pair(before, basis)
        elif kind == "swap":
            labels.reverse()
            current = before[::-1]
        else:
            i = step["relator_index"]
            assert i in (0, 1)
            word = before[i]
            if kind == "invert":
                word = inverse(word)
            elif kind == "conjugate":
                a = step["argument"]
                assert len(a) == 1 and a in "xXyY"
                word = free(a + word + inverse(a))
            elif kind == "right_multiply":
                assert step["argument"] == 1 - i
                product_labels.append(labels[i])
                factors.append((before[i], before[1 - i]))
                word = free(word + before[1 - i])
            else:
                raise ValueError(kind)
            current = (word, before[1]) if i == 0 else (before[0], word)
        assert current == tuple(step["after"]), (number, kind, current, step["after"])
        based_total = max(based_total, sum(map(len, current)))
        based_single = max(based_single, *map(len, current))
    assert current == tuple(ledger["end"])
    assert based_total == ledger["based_peak_total"]
    assert based_single == ledger["based_peak_single"]
    assert dict(counts) == {name: n for name, n in ledger["move_counts"].items() if n}
    for label_key in ("product_replaced_original_relators", "changed_relator_indices_zero_based_in_product_order"):
        if label_key in ledger:
            assert product_labels == ledger[label_key]
    return current, product_labels, factors, basis_trace


def product_step(state, edge, bridge):
    fixed = edge["unchanged_index"]
    assert fixed in (0, 1)
    r, s = edge["R"], edge["S"]
    assert free(bridge) == bridge
    assert cyclic(r) == r and cyclic(s) == s
    assert cls(r) == state[1 - fixed] and cls(s) == state[fixed]
    partner = free(bridge + s + inverse(bridge))
    assert cyclic(r + partner) == edge["cyclic_product"]
    return canon((edge["cyclic_product"], state[fixed])), (r, partner)


def nik_basis(pair, i, basis_trace):
    basis = SIGNED[i]
    if basis != IDENTITY:
        basis_trace.append(basis)
    goal = canon(eval_pair(pair, basis))
    assert goal == min(canon(eval_pair(pair, candidate)) for candidate in SIGNED)
    assert height(pair) == height(goal)
    return goal


def nielsen(pair, trace, basis_trace):
    lengths = [height(pair)]
    for step in trace:
        twist = TWISTS[step["twist"]]
        basis_trace.append(twist)
        image = canon(eval_pair(pair, twist))
        pair = nik_basis(image, step["signed_basis"], basis_trace)
        assert pair == tuple(step["to"])
        lengths.append(height(pair))
        assert lengths[-1] <= lengths[-2]
    return pair, lengths


def reduction(pair, route, basis_trace):
    pair = nik_basis(pair, route["initial_signed_basis"], basis_trace)
    pair, lengths = nielsen(pair, route["steps"], basis_trace)
    assert pair == tuple(route["to"])
    return pair, lengths


def e25_route(start, route, ledger, bound):
    end, labels, factors, recorded_bases = replay(start, ledger)
    basis_trace = []
    state, root_heights = reduction(canon(start), route["root_reduction"], basis_trace)
    profiles, products = [], []
    equal_exits = 0
    for edge in route["products"]:
        state, exit_heights = nielsen(state, edge["exit_steps"], basis_trace)
        assert state == tuple(edge["exit"]) and len(set(exit_heights)) == 1
        equal_exits += len(exit_heights) > 1
        raw, factors_at_step = product_step(state, edge, edge["bridge"])
        products.append(factors_at_step)
        state, lengths = reduction(raw, edge["reduction"], basis_trace)
        profiles.append(lengths)
    assert basis_trace == recorded_bases and products == factors
    assert root_heights == ledger["root_cyclic_lengths"]
    assert profiles == ledger["cyclic_lengths_after_product_then_during_reduction"]
    assert canon(end) == state and tuple(route["key"]) == key(end)
    peak = max(max(profile) for profile in (root_heights, *profiles))
    assert peak == ledger["canonical_peak"] and peak <= bound
    return {"index": route["index"], "moves": len(ledger["steps"]), "product_labels": labels,
            "equal_exit_blocks": equal_exits, "canonical_peak": peak,
            "strict_between_product_blocks": [lengths for lengths in profiles[:-1]
                                               if lengths[0] > lengths[-1]]}


def check_e25(data, baseline):
    assert data["meeting"] is None and data["baseline_keys"] == len(baseline) == 407
    report = {}
    for side, start in (("native", NATIVE), ("ak", AK)):
        assert tuple(data[side + "_input"]) == start
        report[side] = {}
        for name in SAMPLES:
            route, ledger = data[side][name], data["based_replay"][side][name]
            checked = e25_route(start, route, ledger, data[side]["height"])
            checked["in_old_407"] = tuple(route["key"]) in baseline
            if name == "first_outside_baseline":
                assert not checked["in_old_407"]
            if name == "first_interleaved_both":
                assert sorted(set(checked["product_labels"])) == [0, 1]
                assert checked["strict_between_product_blocks"]
            if name == "first_plateau_exit":
                assert checked["equal_exit_blocks"] > 0
            report[side][name] = checked
    return report


def e26_path(start, vertex, ledger, bound):
    end, labels, factors, bases = replay(start, ledger)
    assert not bases
    state = canon(start)
    products = []
    for edge in vertex["path"]:
        assert state == tuple(edge["from"])
        assert height(state) <= bound
        state, factors_at_step = product_step(state, edge, edge["g"])
        products.append(factors_at_step)
        assert state == tuple(edge["to"])
    assert products == factors
    assert canon(end) == state == tuple(vertex["state"]) and height(state) <= bound
    return {"based_moves": len(ledger["steps"]), "products": len(products),
            "product_labels": labels, "based_peak": ledger["based_peak_total"], "end": end}


def invert_perm(p):
    return tuple(p.index(i) for i in range(len(p)))


def mul_perm(left, right):
    return tuple(left[i] for i in right)


def perm_eval(word, x, y):
    images = {"x": x, "X": invert_perm(x), "y": y, "Y": invert_perm(y)}
    current = tuple(range(len(x)))
    for letter in word:
        current = mul_perm(current, images[letter])
    return current


def cycle_lengths(p):
    unseen = set(range(len(p)))
    lengths = []
    while unseen:
        point = min(unseen)
        length = 0
        while point in unseen:
            unseen.remove(point)
            point = p[point]
            length += 1
        lengths.append(length)
    return tuple(sorted(lengths))


def check_witness(triple, witness):
    x, y = (tuple(witness[name]) for name in ("x_image", "y_image"))
    identity = tuple(range(witness["degree"]))
    assert tuple(sorted(x)) == tuple(sorted(y)) == identity
    held, left, right = [perm_eval(word, x, y) for word in triple]
    assert held == tuple(witness["held_image"]) == identity
    assert left == tuple(witness["native_partner_image"])
    assert right == tuple(witness["target_partner_image"])
    left_cycles, right_cycles = cycle_lengths(left), cycle_lengths(right)
    assert left_cycles == tuple(witness["native_partner_cycle_type"])
    assert right_cycles == tuple(witness["target_partner_cycle_type"])
    assert witness["method"] == "cycle_type" and left_cycles != right_cycles
    return witness["degree"]


def check_e26(data, e20):
    assert tuple(data["native"]["native_root"]) == NATIVE
    locations = {}
    phase_one = Counter()
    pending = set()
    for held, group in data["quotient_tests_through_degree_seven"].items():
        for comparison in group["comparisons"]:
            triple = (held, *comparison["partners"])
            assert triple not in locations and all(cls(word) == word for word in triple)
            locations[triple] = {tuple(location) for location in comparison["locations"]}
            witness = comparison["first_witness"]
            if witness is not None:
                phase_one[check_witness(triple, witness)] += 1
            else:
                pending.add(triple)
    assert phase_one == {4: 12, 5: 288, 6: 3, 7: 14}
    survivors = {}
    extra = Counter()
    for item in data["follow_up_for_degree_seven_survivors"]:
        triple = tuple(item["comparison"])
        pending.remove(triple)
        assert {tuple(location) for location in item["locations"]} == locations[triple]
        witness = item["first_witness"]
        if witness is not None:
            extra[check_witness(triple, witness)] += 1
        else:
            survivors[triple] = item["locations"]
    assert not pending and extra == {8: 1}
    assert survivors == {LAST: [["k3", 24, 1961, 34509]]}
    assert len(locations) == data["distinct_partner_comparisons"] == 319
    assert len({t[0] for t in locations}) == data["distinct_held_classes"] == 31
    different_native = sum(not set(triple[:2]).intersection(canon(NATIVE)) for triple in locations)
    old_held = e20["one_near_held_class"]
    old_partner = next(word for word in e20["P1_near_step"]["to"] if word != old_held)
    old = {(old_held, old_partner, case["partner"]) for case in e20["near_matches"]}
    repeated = len(old.intersection(locations))
    assert different_native == data["comparisons_with_both_native_relators_changed"] == 276
    assert repeated == data["comparisons_repeated_from_e20"] == 3
    assert set(data["promoted_endpoints"]) == set(PROMOTED)
    checked = {}
    for name, location in PROMOTED.items():
        entry = data["promoted_endpoints"][name]
        root, bound, n, m = location
        triple = tuple(entry["comparison"])
        assert tuple(entry["location"]) == location and location in locations[triple]
        assert entry["native"]["index"] == n and entry["target"]["index"] == m
        native = e26_path(NATIVE, entry["native"], entry["native_ledger"], 26)
        target = e26_path(AK if root == "ak" else K3, entry["target"], entry["target_ledger"], bound)
        held, left, right = triple
        assert canon(native["end"]) == canon((held, left))
        assert canon(target["end"]) == canon((held, right))
        checked[name] = {"location": location, "comparison": triple, "native": native, "target": target}
    return {"witness_by_degree": dict(phase_one + extra), "promoted": checked,
            "both_native_classes_different": different_native, "repeated_from_e20": repeated,
            "last_comparison": LAST}, locations


def read_graph_line(line):
    tag, total, expanded, emissions, digest = line.split()
    return tag, (int(total), int(expanded), int(emissions), digest.zfill(16))


def graph_values(row, digest_field):
    return (row["discovered"], row["expanded"], row["emissions"], row[digest_field])


def e26_search(data, locations, graph_output):
    reported = {}
    matches = defaultdict(set)
    depths = None
    for line in graph_output.splitlines():
        fields = line.split()
        if fields[0] == "native_depths":
            depths = list(map(int, fields[1:]))
        elif len(fields) == 5:
            tag, result = read_graph_line(line)
            reported[tag] = result
        else:
            tag, i, j, *triple = fields
            matches[tuple(triple)].add((tag[:2], int(tag[2:]), int(i), int(j)))
    meta = data["native"]
    assert depths == meta["native_depth_counts"] + [meta["native_held_count"]]
    assert reported["P1"] == graph_values(meta["native_search"], "discovered_state_fnv1a64")
    for target in data["target_searches"]:
        search = target["search"]
        tag = target["target"] + str(search["height"])
        assert reported[tag] == graph_values(search, "discovered_state_fnv1a64")
        hit = [(triple, location) for triple, sites in matches.items() for location in sites
               if location[:2] == (target["target"], search["height"])]
        assert len(hit) == target["incidences"]
        assert len({triple[0] for triple, _ in hit}) == target["shared_classes"]
    assert dict(matches) == locations
    return {name: list(stats) for name, stats in reported.items()}


def e25_search(data, output):
    lines = iter(output.splitlines())
    _, baseline = read_graph_line(next(lines))
    assert baseline[0] == data["baseline_keys"]
    checked = {"baseline_keys_fnv1a64": baseline[-1]}
    for side, tag in (("ak", "AK"), ("native", "P1")):
        assert data[side]["status"] == "exhausted"
        label, graph = read_graph_line(next(lines))
        assert label == tag and graph == graph_values(data[side], "representative_fnv1a64")
        label, keys = read_graph_line(next(lines))
        assert label == "exact_keys"
        assert keys[0] == data[side]["distinct_exact_keys"] and keys[-1] == data[side]["key_fnv1a64"]
        label, *exits = next(lines).split()
        assert label == "exit_statistics"
        assert list(map(int, exits)) == [
            data[side][k] for k in ("exit_attempts", "unique_raw_per_exit_summed", "max_exit_plateau",
                                     "keys_in_baseline")
        ]
        checked[side] = {"component": graph, "keys": keys[0], "key_fnv1a64": keys[-1],
                         "exit_statistics": list(map(int, exits))}
    assert next(lines) == "intersection 0"
    return checked | {"intersection": 0}


def e26_fixed(data, output):
    lines = iter(output.splitlines())
    checked = {}
    for target, follow_up in zip(("ak", "k3"), data["follow_up_for_degree_seven_survivors"]):
        checked[target] = {}
        for run in follow_up["held_rewrite_searches"]:
            search = run["search"]
            height = search["height"]
            assert next(lines) == f"{target} {height}"
            tag, values = read_graph_line(next(lines))
            assert tag == "fixed" and values == graph_values(search, "discovered_state_fnv1a64")
            assert search["status"] == "exhausted" and run["path"] is None
            assert next(lines) == "goal_present 0"
            checked[target][height] = values
    assert next(lines, None) is None
    return checked


def e30_portal():
    current = list(NATIVE)
    history = []
    for move in "C1x C2y C2X P1 C2x C1x C1Y C1X P1 C1Y C1X P1".split():
        index = int(move[1]) - 1
        if move[0] == "C":
            letter = move[2]
            current[index] = free(letter + current[index] + inverse(letter))
        else:
            current[index] = free(current[index] + current[1 - index])
        history.append({"move": move, "after": list(current)})
    assert current == ["XYXYxyyXXY", "xxyXXXY"]
    return {"start": NATIVE, "raw_end": current, "canonical_end": canon(current),
            "based_history": history}


def e30_search(data, output, side):
    lines = iter(output.splitlines())
    tag, actual = read_graph_line(next(lines))
    assert tag == ("AK" if side == "ak" else "P1")
    target = data[side]
    assert actual == graph_values(target, "representative_fnv1a64")
    tag, keys = read_graph_line(next(lines))
    assert tag == "exact_keys" and keys[0] == target["distinct_exact_keys"]
    assert keys[-1] == target["key_fnv1a64"]
    assert next(lines).startswith("exit_statistics ")
    report = {"comparison_component_keys": keys[0], "comparison_key_digest": keys[-1]}
    for expected in ("first", "elevated", "returned"):
        tag, graph = read_graph_line(next(lines))
        assert tag == expected
        report[tag] = graph
    for expected in ("first_keys", "returned_keys"):
        tag, stats = read_graph_line(next(lines))
        assert tag == expected
        relation, count = next(lines).split()
        assert relation == "intersection"
        report[tag] = {"size": stats[0], "digest": stats[3], "intersection": int(count),
                       "outside": stats[0] - int(count)}
    assert next(lines, None) is None
    return report


def e31_search(data, output):
    lines = iter(output.splitlines())
    for side, expected in (("ak", "AK"), ("native", "P1")):
        tag, states = read_graph_line(next(lines))
        assert tag == expected and states == graph_values(data[side], "representative_fnv1a64")
        tag, keys = read_graph_line(next(lines))
        assert tag == "exact_keys" and keys[0] == data[side]["distinct_exact_keys"]
        assert keys[-1] == data[side]["key_fnv1a64"]
        assert next(lines).startswith("exit_statistics ")
    before_growth = {}
    for expected in ("first", "elevated", "returned", "seeds"):
        tag, graph = read_graph_line(next(lines))
        assert tag == expected
        before_growth[tag] = graph
    seed_count = before_growth["seeds"][0]
    seeds = []
    for _ in range(seed_count):
        tag, *state = next(lines).split(",")
        assert tag == "seed" and tuple(state) == canon(state) and height(state) <= 26
        seeds.append(tuple(state))
    assert seed_count == 56 and seeds == sorted(set(seeds))
    tag, states = read_graph_line(next(lines))
    assert tag == "return_ball"
    report = before_growth | {"exact_seeds": seeds, "return_ball": states}
    for expected in ("status", "discoveries_by_depth", "emissions_by_source_depth",
                     "target_matching_states", "native_miss_states"):
        tag, *fields = next(lines).split()
        assert tag == expected
        report[tag] = fields[0] if tag == "status" else list(map(int, fields))
    tag, keys = read_graph_line(next(lines))
    assert tag == "return_ball_keys"
    report[tag] = keys
    for expected in ("target_matching_keys", "native_miss_keys"):
        tag, count = next(lines).split()
        assert tag == expected
        report[tag] = int(count)
    assert sum(report["discoveries_by_depth"]) == states[0]
    assert sum(report["emissions_by_source_depth"]) == states[2]
    assert next(lines, None) is None
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--e25", type=Path, default=HERE / "e25_interleaved_receipt.json")
    parser.add_argument("--e26", type=Path, default=HERE / "e26_held_join_receipt.json")
    parser.add_argument("--baseline", type=Path, required=True)
    parser.add_argument("--reduced", type=Path)
    parser.add_argument("--held", type=Path)
    parser.add_argument("--fixed", type=Path)
    parser.add_argument("--portal", type=Path)
    parser.add_argument("--portal-native", type=Path)
    parser.add_argument("--return-ball", type=Path)
    args = parser.parse_args()
    a, b = json.loads(args.e25.read_text()), json.loads(args.e26.read_text())
    e20_path = HERE / "e20_ak_join_receipt.json"
    baseline = {tuple(line.split(",")[1:]) for line in args.baseline.read_text().splitlines()}
    inputs = {"E25": args.e25, "E26": args.e26, "E20": e20_path,
              "E15 source": HERE / "e15_n2_replay.cpp", "E21 source": HERE / "e21_join_replay.cpp"}
    result = {"inputs_sha256": {name: hashlib.sha256(path.read_bytes()).hexdigest()
                               for name, path in inputs.items()},
              "e25_ledgers": check_e25(a, baseline)}
    e20 = json.loads(e20_path.read_text())
    result["e26_ledgers_and_witnesses"], locations = check_e26(b, e20)
    if args.reduced:
        result["e25_independent_graph"] = e25_search(a, args.reduced.read_text())
    if args.held:
        result["e26_independent_graph"] = e26_search(b, locations, args.held.read_text())
    if args.fixed:
        result["e26_independent_held_rewrites"] = e26_fixed(b, args.fixed.read_text())
    if args.portal or args.portal_native:
        portal = {"exact_portal": e30_portal()}
        for side, path in (("ak", args.portal), ("native", args.portal_native)):
            if path:
                portal[side] = e30_search(a, path.read_text(), side)
        if "ak" in portal:
            for name in ("first_keys", "returned_keys"):
                assert portal["ak"][name]["intersection"] == 0
        if "ak" in portal and "native" in portal:
            for name in ("first", "elevated", "returned"):
                assert portal["ak"][name] == portal["native"][name]
            for name in ("first_keys", "returned_keys"):
                for field in ("size", "digest"):
                    assert portal["ak"][name][field] == portal["native"][name][field]
        result["e30_addendum"] = portal
    if args.return_ball:
        result["e31_addendum"] = e31_search(a, args.return_ball.read_text())
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
