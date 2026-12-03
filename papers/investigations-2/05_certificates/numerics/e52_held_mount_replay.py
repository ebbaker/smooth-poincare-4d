"""Independent stabilizer and SL2 trace checks for the three E47 held mounts."""

import argparse
from collections import Counter
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
from time import monotonic

from e32_three_product import lift_with_inverse


HERE = Path(__file__).resolve().parent
P1 = ("XyyxYYY", "YxxyXXX")
P4 = ("XyyyxYYYY", "XYxxY")
IDENTITY_BASIS = ("x", "y")
IDENTITY_MATRIX = (1, 0, 0, 1)
PRIMES = (2, 3, 5, 7, 11, 13, 17)
PAIR_CAP = 350_000
TIME_CAP = 600
WORD_CAP = 15_000
PHASE_CAP = 128
FROZEN = {(168, 1), (219, 1), (182, 0)}
E45_DIGEST = "3ef9fee712a9e6437fd42f6c05ed7b35a468061b8493568966b39b6df4f11931"


class Bound(Exception):
    pass


def inverse(word):
    return word[::-1].swapcase()


def reduce(word):
    stack = []
    for c in word:
        if stack and stack[-1].swapcase() == c:
            stack.pop()
        else:
            stack.append(c)
    return "".join(stack)


def apply(word, arrows):
    lookup = dict(zip("xyXY", (*arrows, *map(inverse, arrows))))
    image = [lookup[c] for c in word]
    if sum(map(len, image)) > WORD_CAP:
        raise Bound("word")
    return reduce("".join(image))


def act(wordset, arrows):
    return tuple(apply(word, arrows) for word in wordset)


def cyclic(word):
    start, end = 0, len(word)
    while end - start >= 2 and word[start].swapcase() == word[end - 1]:
        start += 1
        end -= 1
    return word[start:end]


def oriented_class(word):
    word = cyclic(word)
    return min((word[i:] + word[:i] for i in range(len(word))), default="")


def exponents(word):
    return word.count("x") - word.count("X"), word.count("y") - word.count("Y")


def determinant(matrix, p=None):
    a, b, c, d = matrix
    result = a * d - b * c
    return result if p is None else result % p


def triangular(eta, delta, shear):
    atom = "x" if shear >= 0 else "X"
    return ("x" if eta == 1 else "X", atom * abs(shear) + ("y" if delta == 1 else "Y"))


def phase_data(word):
    """Edge traversal sign and intervening a-exponent on the (a,t) tree."""
    positions = tuple(i for i, letter in enumerate(word) if letter in "yY")
    if not positions:
        return ()
    doubled = word + word
    following = (*positions[1:], positions[0] + len(word))
    data = tuple((1 if word[i] == "y" else -1, exponents(doubled[i + 1:j])[0])
                 for i, j in zip(positions, following))
    assert all(q or sigma == data[(k + 1) % len(data)][0] for k, (sigma, q) in enumerate(data))
    return data


def same_sign_index(data):
    return next((k for k, (sigma, _) in enumerate(data)
                 if sigma == data[(k + 1) % len(data)][0]), None)


def stabilizer(held, native, control):
    h, u, v = map(exponents, (held, native, control))
    det = determinant((*h, *u))
    assert u == v and abs(det) == 1
    basis, normalize = lift_with_inverse([h, u])
    assert act(basis, normalize) == act(normalize, basis) == IDENTITY_BASIS
    normalized = cyclic(apply(held, normalize))
    assert exponents(normalized) == (1, 0)
    assert exponents(apply(native, normalize)) == exponents(apply(control, normalize)) == (0, 1)
    data = phase_data(normalized)
    other = phase_data(inverse(normalized))
    assert len(other) == len(data)
    pivot = same_sign_index(data)
    result = {
        "basis": basis, "normalize": normalize, "normalized_H": normalized,
        "signed_exponents": (h, u, v), "det_HU": det, "phase_data": data,
        "phase_count_per_orientation": len(data), "pivot": pivot, "candidates": [],
    }
    if len(data) > PHASE_CAP:
        result["status"] = "phase_cap"
        return result
    if pivot is None:
        # There is no shear dependence in any turn, or H is conjugate to a.
        result["status"] = "infinite_shear_family"
        return result
    possible = {}
    counts = Counter()
    for orient, target_data in ((1, data), (-1, other)):
        target_word = normalized if orient == 1 else inverse(normalized)
        target_class = oriented_class(target_word)
        for eta, delta in product((1, -1), repeat=2):
            for phase in range(len(data)):
                counts["phases"] += 1
                target = target_data[phase:] + target_data[:phase]
                if eta != orient or any(delta * side != tside for (side, _), (tside, _) in zip(data, target)):
                    continue
                side, turn = data[pivot]
                shear = side * (target[pivot][1] - eta * turn)
                counts["phase_derived"] += 1
                if abs(shear) > 2 * len(normalized):
                    raise ValueError("A spelling-derived shear exceeds the turn bound")
                key = eta, delta, shear
                if key in possible:
                    continue
                lift = triangular(*key)
                img = apply(normalized, lift)
                possible[key] = None
                counts["substitutions"] += 1
                if oriented_class(img) != target_class:
                    continue
                original = act(act(normalize, lift), basis)
                assert oriented_class(apply(held, original)) == oriented_class(
                    held if orient == 1 else inverse(held))
                transported = apply(native, original)
                possible[key] = {
                    "eta_delta_shear": key, "orientation": orient, "phase": phase,
                    "triangular_basis": lift, "original_images": original,
                    "original_exponent_matrix": tuple(map(exponents, original)),
                    "transported_U": transported,
                }
    candidates = sorted((item for item in possible.values() if item), key=lambda item: (
        item["eta_delta_shear"] != (1, 1, 0), item["eta_delta_shear"]
    ))
    assert candidates and candidates[0]["eta_delta_shear"] == (1, 1, 0)
    assert candidates[0]["original_images"] == IDENTITY_BASIS
    result.update(status="finite", counts=dict(counts), candidates=candidates)
    return result


def mul(left, right, mod):
    a, b, c, d = left
    e, f, g, h = right
    return ((a * e + b * g) % mod, (a * f + b * h) % mod,
            (c * e + d * g) % mod, (c * f + d * h) % mod)


def inv(mat, mod):
    a, b, c, d = mat
    return d, (-b) % mod, (-c) % mod, a


def trace(mat, mod):
    return (mat[0] + mat[3]) % mod


def evaluate(word, arrows, mod):
    result = IDENTITY_MATRIX
    for index in word:
        result = mul(result, arrows[index], mod)
    return result


def reps(mod):
    # A nonscalar 2x2 matrix has a cyclic vector and is GL2-conjugate to
    # the displayed determinant-one companion form for its trace.
    scalars = tuple((a, 0, 0, a) for a in range(mod) if a * a % mod == 1)
    companion = tuple((trace_value, mod - 1, 1, 0) for trace_value in range(mod))
    return (*scalars, *companion)


def sl2(mod):
    recips = {a: pow(a, -1, mod) for a in range(1, mod)}
    matrices = []
    for a, c in product(range(mod), repeat=2):
        if a:
            matrices.extend((a, b, c, ((1 + b * c) * recips[a]) % mod) for b in range(mod))
        elif c:
            matrices.extend((0, -recips[c] % mod, c, d) for d in range(mod))
    assert len(set(matrices)) == len(matrices) == mod * (mod * mod - 1)
    return matrices


class Budget:
    def __init__(self):
        self.start = monotonic()
        self.n = 0

    def count(self):
        if self.n >= PAIR_CAP:
            raise Bound("pairs")
        if monotonic() - self.start >= TIME_CAP:
            raise Bound("wall")
        self.n += 1


def witness(p, x, y, held, original_native, control, transported, arrows, h_img):
    assert determinant(x, p) == determinant(y, p) == 1
    u_img = evaluate(transported, arrows, p)
    v_img = evaluate(control, arrows, p)
    if trace(u_img, p) == trace(v_img, p):
        return None
    # Multiply matrices from the other end as a check on word order.
    def check(word):
        result = IDENTITY_MATRIX
        for letter in reversed(word):
            result = mul(arrows[letter], result, p)
        return result
    assert h_img == check(held) == IDENTITY_MATRIX
    assert u_img == check(transported) and v_img == check(control)
    native_img = check(original_native)
    return {"prime": p, "x": x, "y": y, "H": h_img, "U": native_img, "V": v_img,
            "transported_U": u_img, "traces": (trace(u_img, p), trace(v_img, p))}


def scan(mount, p, x_reps, y_all, budget, indices):
    held, native, control = (mount[key] for key in ("H", "U", "V"))
    found = mount["witnesses"]
    targets = [(i, mount["candidates"][i]["transported_U"]) for i in indices if i not in found]
    if not targets:
        return
    counted = {"prime": p, "tested": 0, "H_identity": 0, "exhaustive": False,
               "candidate_indices": [i for i, _ in targets]}
    mount["attempts"].append(counted)
    for x in x_reps:
        xinv = inv(x, p)
        for y in y_all:
            budget.count()
            counted["tested"] += 1
            arrows = {"x": x, "X": xinv, "y": y, "Y": inv(y, p)}
            h_img = evaluate(held, arrows, p)
            if h_img != IDENTITY_MATRIX:
                continue
            counted["H_identity"] += 1
            for i, transported in targets:
                result = witness(p, x, y, held, native, control, transported, arrows, h_img)
                if result is not None:
                    found[i] = result
            targets = [(i, word) for i, word in targets if i not in found]
            if not targets:
                return
    counted["exhaustive"] = True


def reuse_witnesses(mount):
    held, native, control = (mount[key] for key in ("H", "U", "V"))
    for earlier in tuple(mount["witnesses"].values()):
        p, x, y = (earlier[key] for key in ("prime", "x", "y"))
        arrows = {"x": x, "X": inv(x, p), "y": y, "Y": inv(y, p)}
        h_img = evaluate(held, arrows, p)
        assert h_img == IDENTITY_MATRIX
        for i, candidate in enumerate(mount["candidates"]):
            if i not in mount["witnesses"]:
                value = witness(p, x, y, held, native, control,
                                candidate["transported_U"], arrows, h_img)
                if value is not None:
                    mount["witnesses"][i] = value


def run(mounts, budget):
    for mount in mounts:
        stabilizers = stabilizer(mount["H"], mount["U"], mount["V"])
        mount["stabilizer"] = stabilizers
        mount["candidates"] = stabilizers["candidates"] or [
            {"eta_delta_shear": (1, 1, 0), "original_images": IDENTITY_BASIS,
             "transported_U": mount["U"]}]
        mount["witnesses"] = {}
        mount["attempts"] = []
    cutoff = None
    try:
        # Prioritize the fixed-coordinate identity for every mount.
        for p in PRIMES:
            domain = reps(p), sl2(p)
            for mount in mounts:
                scan(mount, p, *domain, budget, (0,))
            if all(0 in mount["witnesses"] for mount in mounts):
                break
        for mount in mounts:
            reuse_witnesses(mount)
        for p in PRIMES:
            if all(all(i in m["witnesses"] for i in range(1, len(m["candidates"]))) for m in mounts):
                break
            domain = reps(p), sl2(p)
            for mount in mounts:
                scan(mount, p, *domain, budget, range(1, len(mount["candidates"])))
    except Bound as error:
        cutoff = str(error)
    return cutoff


def scaled(pair, sign):
    return tuple(sign * v for v in pair)


def replay(ledger, start, end, guide=None):
    """Read every elementary step using the E52 reducer and signed exponent guide."""
    assert tuple(ledger["start"]) == start and tuple(ledger["end"]) == end
    words = start
    labels = [0, 1]
    move_counts = Counter()
    products = []
    original_labels = []
    peak_total = sum(map(len, start))
    peak_single = max(map(len, start))
    basis_trace = []
    if guide:
        oriented, schedule = guide
        expected = list(map(exponents, oriented))
    for step in ledger["steps"]:
        kind = step["move"]
        move_counts[kind] += 1
        if kind == "basis":
            basis, back = tuple(step["basis"]), tuple(step["inverse_basis"])
            assert act(basis, back) == act(back, basis) == IDENTITY_BASIS
            basis_trace.append((basis, back))
            words = act(words, basis)
        elif kind == "swap":
            labels.reverse()
            words = words[::-1]
        else:
            i = step["relator_index"]
            assert i in (0, 1)
            word = words[i]
            if kind == "invert":
                updated = inverse(word)
            elif kind == "conjugate":
                letter = step["argument"]
                assert len(letter) == 1 and letter in "xyXY"
                updated = reduce(letter + word + inverse(letter))
            else:
                assert kind == "right_multiply" and step["argument"] == 1 - i
                if guide:
                    slot, sign = schedule[len(products)]
                    assert slot == i
                    gauge = tuple(next(k for k in (1, -1) if scaled(e, k) == exponents(w))
                                  for e, w in zip(expected, words))
                    assert gauge[i] * gauge[1-i] == sign
                    expected[i] = tuple(u + sign * v for u, v in zip(expected[i], expected[1-i]))
                products.append(i)
                original_labels.append(labels[i])
                updated = reduce(word + words[1-i])
                if guide:
                    assert exponents(updated) == scaled(expected[i], gauge[i])
            words = (updated, words[1]) if i == 0 else (words[0], updated)
        assert words == tuple(step["after"])
        peak_total = max(peak_total, sum(map(len, words)))
        peak_single = max(peak_single, *map(len, words))
    assert words == end and len(products) == 2
    assert original_labels == ledger["product_replaced_original_relators"]
    assert (peak_total, peak_single) == (ledger["based_peak_total"], ledger["based_peak_single"])
    assert dict(move_counts) == {k: v for k, v in ledger["move_counts"].items() if v}
    if guide:
        assert expected == list(map(exponents, end))
    return {"steps": sum(move_counts.values()), "product_slots": products, "basis_trace": basis_trace,
            "start": start, "end": end, "peak_total": peak_total, "peak_single": peak_single}


def check_based_products(leg, ledger, normalized_start, end, slot, schedule):
    assert tuple(leg["literal_start"]) == normalized_start
    assert tuple(leg["middle"]) == end
    states = [ledger["start"], *(step["after"] for step in ledger["steps"])]
    start, stop = leg["initial_basing_steps_half_open"]
    assert tuple(states[start]) == normalized_start
    words = list(normalized_start)
    g = leg["initial_named_slot_whisker"]
    words[slot] = reduce(g + words[slot] + inverse(g))
    assert words == states[stop] and len(leg["products"]) == 2
    for product_step, (i, sign) in zip(leg["products"], schedule):
        assert (product_step["slot"], product_step["sign"]) == (i, sign)
        begin, finish = product_step["steps_half_open"]
        assert begin == stop and words == states[begin] == product_step["before"]
        g = product_step["whisker"]
        partner = words[1-i] if sign == 1 else inverse(words[1-i])
        factor = reduce(g + partner + inverse(g))
        assert factor == product_step["based_factor"]
        words[i] = reduce(words[i] + factor)
        assert words == states[finish] == product_step["after"]
        stop = finish
    assert tuple(words) == end and stop == len(ledger["steps"])


def load_mounts(value):
    assert tuple(value["source"]) == P1 and tuple(value["target"]) == P4
    prior_bytes = (HERE / "e45_control_middle_replay_receipt.json").read_bytes()
    assert sha256(prior_bytes).hexdigest() == E45_DIGEST
    prior = {t["tag"]: t for t in json.loads(prior_bytes)["rows"] if t["class"] == "P1"}
    mounts = []
    for row in value["mounts"]:
        tag, slot = row["tag"], row["slot"]
        assert (tag, slot) in FROZEN
        reference = prior[tag]
        surface = next(s for s in reference["rows"] if s["slot"] == slot and s["result"] == "pass")
        assert row["literal_boundary"] == surface["boundary"]
        assert row["literal_surface_whiskers"] == surface["witness"]["literal_whiskers"]
        identity = "".join(g + w + inverse(g) for g, w in
                           zip(row["literal_surface_whiskers"], row["literal_boundary"]))
        assert row["fully_based_surface_identity"] == identity and not reduce(identity)
        basis, back = tuple(row["basis"]), tuple(row["inverse_basis"])
        assert act(basis, back) == act(back, basis) == IDENTITY_BASIS
        assert reference["basis"] == list(basis) and reference["inverse_basis"] == list(back)
        source, goal = tuple(reference["aligned"]), tuple(reference["target"])
        assert act(P1, basis) == source and act(source, back) == P1
        goal_from_p4 = P4[::-1] if row["target_swap"] else P4
        goal_from_p4 = tuple(inverse(w) if row["target_mask"] & (1 << i) else w
                             for i, w in enumerate(goal_from_p4))
        assert goal == goal_from_p4 and row["schedule"] == reference["schedule"]
        forward = row["schedule"][:2]
        backward = [(i, -s) for i, s in reversed(row["schedule"][2:])]
        assert backward == list(map(tuple, row["reverse_schedule"]))
        H = row["shared_H"]
        U, V = row["partners"]
        left, right = tuple(row["left_mount"]["middle"]), tuple(row["right_mount"]["middle"])
        assert left[slot] == right[slot] == H and left[1-slot] == U and right[1-slot] == V
        for word in (H, U, V):
            assert 0 < len(word) <= WORD_CAP and reduce(word) == word
        assert list(map(list, map(exponents, (H, U, V)))) == row["exponent_vectors_H_U_V"]
        forward_data = replay(row["left_ledger"], P1, left, (source, forward))
        backward_data = replay(row["right_ledger"], P4, right, (goal, backward))
        check_based_products(row["left_mount"], row["left_ledger"], source, left, slot, forward)
        check_based_products(row["right_mount"], row["right_ledger"], goal, right, slot, backward)
        assert forward_data["basis_trace"] == [(basis, back)] and not backward_data["basis_trace"]
        forward_inverse = replay(row["left_inverse_ledger"], left, P1)
        backward_inverse = replay(row["right_inverse_ledger"], right, P4)
        assert forward_inverse["basis_trace"] == [(back, basis)] and not backward_inverse["basis_trace"]
        mounts.append({
            "tag": tag, "slot": slot, "H": H, "U": U, "V": V, "source_basis": basis,
            "inverse_source_basis": back, "aligned_source": source, "signed_target": goal,
            "schedule": row["schedule"], "reverse_schedule": row["reverse_schedule"],
            "ledgers": (forward_data, backward_data, forward_inverse, backward_inverse),
        })
    return mounts


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--mounts", type=Path, required=True)
    args = parser.parse_args()
    data = args.mounts.read_bytes()
    budget = Budget()
    mounts = load_mounts(json.loads(data))
    assert {(m["tag"], m["slot"]) for m in mounts} == FROZEN
    cutoff = run(mounts, budget)
    print(json.dumps({
        "task": "SP4-CERT-E52", "primes": PRIMES,
        "caps": {"pairs": PAIR_CAP, "seconds": TIME_CAP, "word": WORD_CAP, "phases": PHASE_CAP},
        "input": args.mounts.name, "input_sha256": sha256(data).hexdigest(),
        "pair_count": budget.n, "seconds": round(monotonic() - budget.start, 6), "cutoff": cutoff,
        "mounts": mounts,
    }, sort_keys=True, indent=2))


if __name__ == "__main__":
    main()
