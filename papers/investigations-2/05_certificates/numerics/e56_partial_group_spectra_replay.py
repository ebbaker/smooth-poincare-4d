"""Exact independent character histograms for the eight frozen partial groups."""

from collections import Counter, defaultdict
from hashlib import sha256
from itertools import groupby, product
import json
from pathlib import Path
import platform
from time import monotonic


HERE = Path(__file__).resolve().parent
P1 = ("XyyxYYY", "YxxyXXX")
P4 = ("XyyyxYYYY", "XYxxY")
E31 = ("XXXXXyxxxYxYXYXYxyy", "XXXYxxy")
PRIMES = (2, 3, 5, 7, 11, 13, 17)
IDENT = (1, 0, 0, 1)
NODE_CAP = 200_000
MOUNT_CAP = 8
WORD_CAP = 15_000
TIME_CAP = 600
INPUTS = {
    "e47_realized_partners_receipt.json": "969b46b6d7ede64764dff8640c78a951aa507e37a22fc38aeae0a405f13490c6",
    "e53_prefix_mounts_receipt.json": "851fb8d7bc508e51f0138a2737c2f70bafce67f32967feb26e8642df8b54ce81",
    "e31_ordered_classical_ledger.json": "6423dbf82e12ddd19e338211f95332da531eb030130d07e6f89ae0b2452dd63f",
}


class Cutoff(Exception):
    pass


def inverse(word):
    return word[::-1].swapcase()


def reduce(word):
    stack = []
    for letter in word:
        if stack and stack[-1] == letter.swapcase():
            stack.pop()
        else:
            stack.append(letter)
    return "".join(stack)


def cyclic(word):
    start, stop = 0, len(word)
    while stop - start >= 2 and word[start] == word[stop - 1].swapcase():
        start += 1
        stop -= 1
    return word[start:stop]


def apply(words, basis):
    lookup = dict(zip("xyXY", (*basis, *map(inverse, basis))))
    expanded = tuple("".join(lookup[l] for l in word) for word in words)
    assert all(len(word) <= WORD_CAP for word in expanded)
    return tuple(map(reduce, expanded))


def exponents(word):
    return tuple(word.count(c) - word.count(c.upper()) for c in "xy")


def step_fields(step):
    if isinstance(step, list):
        return step
    kind = step["move"]
    if kind == "basis":
        return kind, step["basis"], step["inverse_basis"]
    if kind == "swap":
        return (kind,)
    if kind == "invert":
        return kind, step["relator_index"]
    return kind, step["relator_index"], step["argument"]


def replay(ledger, start, target):
    assert tuple(ledger["start"]) == start and tuple(ledger["end"]) == target
    live = start
    digest = sha256()
    counts = Counter()
    total, individual = sum(map(len, live)), max(map(len, live))
    for record in ledger["steps"]:
        kind, *arguments = step_fields(record)
        counts[kind] += 1
        if kind == "basis":
            basis, backwards = map(tuple, arguments)
            assert apply(basis, backwards) == apply(backwards, basis) == ("x", "y")
            live = apply(live, basis)
        elif kind == "swap":
            assert not arguments
            live = live[::-1]
        else:
            index, *remaining = arguments
            assert index in (0, 1)
            old = live[index]
            if kind == "invert":
                assert not remaining
                replacement = inverse(old)
            elif kind == "conjugate":
                letter, = remaining
                assert len(letter) == 1 and letter in "xyXY"
                replacement = reduce(letter + old + inverse(letter))
            else:
                assert kind == "right_multiply" and remaining == [1-index]
                replacement = reduce(old + live[1-index])
            live = (replacement, live[1]) if index == 0 else (live[0], replacement)
        if isinstance(record, dict):
            assert live == tuple(record["after"])
        else:
            digest.update((json.dumps(live, separators=(",", ":")) + "\n").encode())
        total = max(total, sum(map(len, live)))
        individual = max(individual, *map(len, live))
    if "sha256_after_states_jsonl" in ledger:
        assert digest.hexdigest() == ledger["sha256_after_states_jsonl"]
    assert live == target
    assert dict(counts) == {key: value for key, value in ledger["move_counts"].items() if value}
    assert (total, individual) == (ledger["based_peak_total"], ledger["based_peak_single"])
    assert counts["right_multiply"] == 2
    return sum(counts.values())


def read_input(filename):
    data = (HERE / filename).read_bytes()
    assert sha256(data).hexdigest() == INPUTS[filename]
    return json.loads(data)


def load_mounts():
    raw = read_input("e31_ordered_classical_ledger.json")
    assert tuple(raw["end"]) == E31
    native = read_input("e47_realized_partners_receipt.json")
    prefix = read_input("e53_prefix_mounts_receipt.json")
    mounts = []
    for family, raw, source in (("P1", native, P1), ("E31", prefix, E31)):
        assert tuple(raw["source"]) == source and tuple(raw["target"]) == P4
        for record in raw["mounts"]:
            if family == "P1":
                slot = record["slot"]
                h = record["shared_H"]
                u, v = record["partners"]
                ledgers = tuple(record[name] for name in
                                ("left_ledger", "right_ledger", "left_inverse_ledger", "right_inverse_ledger"))
            else:
                slot = record["held_slot"]
                h, u, v = (record[name] for name in ("held", "native_partner", "control_partner"))
                assert record["ledger_names"] == ["left", "right", "left_inverse", "right_inverse"]
                ledgers = record["ledgers"]
            words = h, u, v
            assert all(0 < len(word) <= WORD_CAP and reduce(word) == word for word in words)
            assert list(map(list, map(exponents, words))) == record["exponent_vectors_H_U_V"]
            left, right = (u, h), (v, h)
            if slot == 0:
                left, right = left[::-1], right[::-1]
            assert tuple(record["left_mount"]["middle"]) == left
            assert tuple(record["right_mount"]["middle"]) == right
            counts = [replay(ledger, start, goal) for ledger, (start, goal) in
                      zip(ledgers, ((source, left), (P4, right), (left, source), (right, P4)))]
            mounts.append({"class": family, "tag": record["tag"], "slot": slot, "H": h, "U": u, "V": v,
                           "ledger_steps": counts, "fields": []})
    assert [(m["class"], m["tag"], m["slot"]) for m in mounts] == [
        ("P1", 168, 1), ("P1", 219, 1), ("P1", 182, 0), ("E31", 34, 1), ("E31", 81, 1),
        ("E31", 876, 0), ("E31", 972, 0), ("E31", 1567, 1)]
    return mounts


def mul(a, b, p):
    a0, a1, a2, a3 = a
    b0, b1, b2, b3 = b
    return ((a0*b0+a1*b2) % p, (a0*b1+a1*b3) % p,
            (a2*b0+a3*b2) % p, (a2*b1+a3*b3) % p)


def det(a, p):
    return (a[0]*a[3]-a[1]*a[2]) % p


def inv(a, p):
    return a[3], -a[1] % p, -a[2] % p, a[0]


def trace(a, p):
    return (a[0]+a[3]) % p


def sl2_and_orbits(p):
    matrices = [m for m in product(range(p), repeat=4) if det(m, p) == 1]
    assert len(matrices) == p*(p*p-1)
    classes = defaultdict(list)
    for a, b, c, d in matrices:
        key = ("scalar", a) if b == c == 0 and a == d else ("nonscalar", (a+d) % p)
        classes[key].append((a, b, c, d))
    expected_scalars = {("scalar", a) for a in range(p) if a*a % p == 1}
    assert set(classes) == expected_scalars | {("nonscalar", tr) for tr in range(p)}
    size_gl = (p*p-1)*(p*p-p)
    reps = []
    for (mode, label), members in sorted(classes.items()):
        # Choose the lexicographically last class member, independently of a companion form.
        rep = members[-1]
        if mode == "scalar":
            assert len(members) == 1
            centralizer = size_gl
        else:
            a, b, c, d = rep
            centralizer = sum(det(((r+s*a) % p, s*b % p, s*c % p, (r+s*d) % p), p) != 0
                              for r, s in product(range(p), repeat=2))
            assert centralizer and size_gl % centralizer == 0
        assert len(members) == size_gl // centralizer
        reps.append({"class": (mode, label), "weight": len(members), "representative": rep,
                     "GL2_centralizer": centralizer})
    assert sum(r["weight"] for r in reps) == len(matrices)
    assert sum(r["weight"]*len(matrices) for r in reps) == len(matrices)**2
    return matrices, reps


def literal(word, p, x, y):
    lookup = {"x": x, "y": y, "X": inv(x, p), "Y": inv(y, p)}
    result = IDENT
    for ch in word:
        result = mul(result, lookup[ch], p)
    return result


def runs(word):
    return tuple(("xy".index(key), sum(1 if letter.islower() else -1 for letter in letters))
                 for key, letters in groupby(cyclic(word), key=str.lower))


def powers(m, p, max_power):
    positive, negative = [IDENT], [IDENT]
    inverse_m = inv(m, p)
    for _ in range(max_power):
        positive.append(mul(positive[-1], m, p))
        negative.append(mul(negative[-1], inverse_m, p))
    return {i: v for i, v in enumerate(positive)} | {-i: v for i, v in enumerate(negative)}


def eval_runs(syllables, lookup, p):
    value = IDENT
    for generator, power in syllables:
        value = mul(value, lookup[generator][power], p)
    return value


def fixture_control(p, native):
    matrices, reps = sl2_and_orbits(p)
    weights = {entry["representative"]: entry["weight"] for entry in reps}
    cases = (
        ("coset_inverse", "y", "x", "yX"),
        ("signed_conjugate", "y", "x", "yXY"),
        ("abstract_swap", "xyXY", "x", "y"),
        ("altered_exponent", "y", "x", "xx"),
        ("native_direct", native["H"], native["U"], native["V"]),
    )
    raw = {name: ([0]*p, [0]*p) for name, *_ in cases}
    compressed = {name: ([0]*p, [0]*p) for name, *_ in cases}
    for x, y in product(matrices, repeat=2):
        w = weights.get(x, 0)
        for name, h, u, v in cases:
            if literal(h, p, x, y) != IDENT:
                continue
            ut, vt = trace(literal(u, p, x, y), p), trace(literal(v, p, x, y), p)
            raw[name][0][ut] += 1
            raw[name][1][vt] += 1
            compressed[name][0][ut] += w
            compressed[name][1][vt] += w
    assert raw == compressed
    assert all(raw[name][0] == raw[name][1] for name in ("coset_inverse", "signed_conjugate", "abstract_swap"))
    assert (raw["altered_exponent"][0] != raw["altered_exponent"][1]) == (p == 3)
    return {"prime": p, "direct_pairs": len(matrices)**2, "controls": raw}


def distributions(p, active, elapsed, budget):
    matrices, reps = sl2_and_orbits(p)
    plan = [(m, tuple(runs(m[k]) for k in ("H", "U", "V"))) for m in active]
    max_power = max(abs(e) for _, ws in plan for seq in ws for _, e in seq)
    cache = {matrix: powers(matrix, p, max_power) for matrix in matrices}
    bins = [([0]*p, [0]*p) for _ in plan]
    h_hom = [0] * len(plan)
    h_unweighted = [0] * len(plan)
    verified = set()
    checked = 0
    cutoff = None
    try:
        for orbit in reps:
            x, w = orbit["representative"], orbit["weight"]
            for y in matrices:
                if budget["nodes"] >= NODE_CAP:
                    raise Cutoff("nodes")
                if elapsed() >= TIME_CAP:
                    raise Cutoff("time")
                budget["nodes"] += 1
                budget["mount_evaluations"] += len(plan)
                checked += 1
                lookup = cache[x], cache[y]
                tested_held = {}
                for n, (mount, (h, u, v)) in enumerate(plan):
                    h_passes = tested_held.get(h)
                    if h_passes is None:
                        h_passes = eval_runs(h, lookup, p) == IDENT
                        tested_held[h] = h_passes
                    if not h_passes:
                        continue
                    h_hom[n] += w
                    h_unweighted[n] += 1
                    ut, vt = trace(eval_runs(u, lookup, p), p), trace(eval_runs(v, lookup, p), p)
                    if n not in verified:
                        assert literal(mount["H"], p, x, y) == IDENT
                        assert ut == trace(literal(mount["U"], p, x, y), p)
                        assert vt == trace(literal(mount["V"], p, x, y), p)
                        verified.add(n)
                    bins[n][0][ut] += w
                    bins[n][1][vt] += w
    except Cutoff as stop:
        cutoff = str(stop)
    expected = len(matrices)*len(reps)
    assert checked <= expected and bool(cutoff) == (checked < expected)
    field = {"prime": p, "orbits": reps, "group_order": len(matrices),
             "weighted_pairs": len(matrices)**2, "expected_nodes": expected,
             "checked_nodes": checked, "active_mounts": len(active), "cutoff": cutoff}
    for n, (mount, _) in enumerate(plan):
        counts_u, counts_v = bins[n]
        assert sum(counts_u) == sum(counts_v) == h_hom[n]
        field_row = {"prime": p, "nodes": checked, "homomorphisms": h_hom[n],
                     "unweighted_H_identity_nodes": h_unweighted[n], "complete": cutoff is None}
        if cutoff is None:
            assert h_hom[n] >= 1
            mismatch = next((a for a in range(p) if counts_u[a] != counts_v[a]), None)
            field_row.update(histogram_U=counts_u, histogram_V=counts_v, first_mismatch=mismatch)
            if mismatch is not None:
                mount["separating_prime"] = p
        mount["fields"].append(field_row)
    return field


def main():
    start = monotonic()
    elapsed = lambda: monotonic() - start
    mounts = load_mounts()
    controls = [fixture_control(p, mounts[0]) for p in (2, 3)]
    budget = Counter()
    fields = []
    for p in PRIMES:
        active = [m for m in mounts if "separating_prime" not in m]
        if not active:
            break
        assert len(active) <= MOUNT_CAP
        result = distributions(p, active, elapsed, budget)
        fields.append(result)
        if result["cutoff"] is not None:
            break
    for control in controls:
        match = next((r for r in mounts[0]["fields"] if r["prime"] == control["prime"]), None)
        if match and match["complete"]:
            assert control["controls"]["native_direct"] == (match["histogram_U"], match["histogram_V"])
    receipt = {"task": "SP4-CERT-E56", "python": platform.python_version(), "seconds": elapsed(),
               "pinned_input_sha256": INPUTS, "field_sweep": fields, "mounts": mounts,
               "controls": controls, "counts": dict(budget),
               "caps": {"distinct_nodes": NODE_CAP, "mounts_per_node": MOUNT_CAP,
                        "word": WORD_CAP, "seconds": TIME_CAP, "primes": PRIMES}}
    print(json.dumps(receipt, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
