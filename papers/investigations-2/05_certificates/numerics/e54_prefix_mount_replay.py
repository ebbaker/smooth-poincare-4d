"""Independent replay of the five stored E31 positive surface mounts."""

from collections import Counter
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import platform
from time import monotonic

from e39_five_boundary_replay import reduce_word
from e45_control_middle_replay import expand_lists
from e52_held_mount_replay import (
    PRIMES, Bound, cyclic, determinant, evaluate, exponents, inv, oriented_class,
    phase_data, reps, sl2, stabilizer, trace,
)

HERE = Path(__file__).parent
E31 = ("XXXXXyxxxYxYXYXYxyy", "XXXYxxy")
P4 = ("XyyyxYYYY", "XYxxY")
E40_TAGS = (34, 81)
E49_TAGS = (876, 972, 1567)
PAIR_CAP = 300_000
OPERATION_CAP = 50_000
PHASE_CAP = 128
WORD_CAP = 15_000
TIME_CAP = 600
GENERATORS = ("x", "y")
I = (1, 0, 0, 1)


def opposite(word):
    return word[::-1].swapcase()


def sign(word, orientation):
    return word if orientation == 1 else opposite(word)


class Budget:
    def __init__(self):
        self.start = monotonic()
        self.max_word = 0
        self.ops = 0
        self.pairs = 0
        self.reuses = 0

    def check(self):
        if monotonic() - self.start >= TIME_CAP:
            raise Bound("time")

    def raw(self, *parts):
        self.check()
        length = sum(map(len, parts))
        if length > WORD_CAP:
            raise Bound("expanded word")
        self.max_word = max(length, self.max_word)
        return reduce_word("".join(parts))

    def elementary(self):
        self.check()
        if self.ops >= OPERATION_CAP:
            raise Bound("ledger operations")
        self.ops += 1

    def matrix(self, reuse):
        self.check()
        if self.pairs >= PAIR_CAP:
            raise Bound("matrix pairs")
        self.pairs += 1
        self.reuses += int(reuse)


def image(word, arrows, budget):
    lookup = dict(zip("xyXY", (*arrows, *map(opposite, arrows))))
    return budget.raw(*(lookup[c] for c in word))


def pair_image(words, arrows, budget):
    return tuple(image(w, arrows, budget) for w in words)


def check_inverse(basis, backwards, budget):
    assert pair_image(basis, backwards, budget) == pair_image(backwards, basis, budget) == GENERATORS


def conjugate(g, w, budget):
    return budget.raw(g, w, opposite(g))


def apply(pair, operation, budget):
    kind, *args = operation
    budget.elementary()
    if kind == "basis":
        forward, backward = args
        check_inverse(forward, backward, budget)
        return pair_image(pair, forward, budget)
    if kind == "swap":
        return pair[::-1]
    words = list(pair)
    slot, *remaining = args
    if kind == "invert":
        words[slot] = opposite(words[slot])
    elif kind == "conjugate":
        letter, = remaining
        assert len(letter) == 1
        words[slot] = conjugate(letter, words[slot], budget)
    elif kind == "product":
        words[slot] = budget.raw(words[slot], words[1 - slot])
    else:
        raise ValueError(operation)
    return tuple(words)


def inverse_operations(operations):
    for operation in reversed(operations):
        kind, *args = operation
        if kind == "basis":
            yield kind, args[1], args[0]
        elif kind == "conjugate":
            yield kind, args[0], opposite(args[1])
        elif kind == "product":
            yield "invert", 1 - args[0]
            yield tuple(operation)
            yield "invert", 1 - args[0]
        else:
            yield tuple(operation)


class Ledger:
    def __init__(self, start, budget):
        self.start = self.pair = tuple(start)
        self.ops = []
        self.hash = sha256()
        self.budget = budget

    def record(self, *op):
        self.pair = apply(self.pair, op, self.budget)
        self.ops.append(op)
        self.hash.update((",".join(self.pair) + "\n").encode())

    def rebase(self, slot, whisker):
        for letter in reversed(whisker):
            self.record("conjugate", slot, letter)

    def update(self, slot, orientation, whisker):
        other = 1 - slot
        original = self.pair
        expected_factor = conjugate(whisker, sign(original[other], orientation), self.budget)
        if orientation < 0:
            self.record("invert", other)
        self.rebase(other, whisker)
        assert self.pair[other] == expected_factor
        self.record("product", slot)
        self.rebase(other, opposite(whisker))
        if orientation < 0:
            self.record("invert", other)
        assert self.pair[other] == original[other]
        assert self.pair[slot] == self.budget.raw(original[slot], expected_factor)
        return {"slot": slot, "sign": orientation, "whisker": whisker,
                "before": original, "after": self.pair, "factor": expected_factor}

    def finish(self):
        backward = Ledger(self.pair, self.budget)
        for operation in inverse_operations(self.ops):
            backward.record(*operation)
        assert backward.pair == self.start
        return {"start": self.start, "end": self.pair, "steps": self.ops,
                "inverse_steps": backward.ops, "forward_states_sha256": self.hash.hexdigest(),
                "inverse_states_sha256": backward.hash.hexdigest()}


def restore_order(words, terms, wanted, budget):
    """Restore ordered leaves through adjacent oriented Hurwitz moves."""
    terms = [tuple(pair) for pair in terms]
    def identity():
        return budget.raw(*(conjugate(g, words[i], budget) for i, g in terms))
    assert identity() == ""
    swaps = []
    for index, label in enumerate(wanted):
        position = next(k for k, (i, _) in enumerate(terms) if i == label)
        while position > index:
            old_left, old_right = terms[position - 1:position + 1]
            right_factor = conjugate(old_right[1], words[old_right[0]], budget)
            changed = budget.raw(opposite(right_factor), old_left[1])
            terms[position - 1:position + 1] = [old_right, (old_left[0], changed)]
            position -= 1
            swaps.append((old_left[0], old_right[0], changed))
            assert identity() == ""
    assert tuple(i for i, _ in terms) == wanted
    return terms, swaps


def half(ledger, slot, updates, leaf_labels, whiskers):
    original = ledger.pair
    assert leaf_labels == expand_lists(updates)[slot]
    pieces = [conjugate(g, sign(original[i], e), ledger.budget)
              for (i, e), g in zip(leaf_labels, whiskers)]
    intended = ledger.budget.raw(*pieces)
    ledger.rebase(slot, whiskers[0])
    if updates[0][0] == slot:
        assert len(leaf_labels) == 2
        first, second = whiskers[1], ""
    else:
        assert len(leaf_labels) == 3
        g = {i: by for (i, _), by in zip(leaf_labels[1:], whiskers[1:])}
        first = ledger.budget.raw(opposite(g[1-slot]), g[slot], opposite(whiskers[0]))
        second = g[1-slot]
    paths = [ledger.update(i, orientation, by)
             for (i, orientation), by in zip(updates, (first, second))]
    assert ledger.pair[slot] == intended
    return paths


def equation(right_pair, left_pair, schedule, slot):
    reverse = tuple((i, -s) for i, s in reversed(schedule[2:]))
    left_labels = expand_lists(schedule[:2])[slot]
    right_labels = expand_lists(reverse)[slot]
    left = tuple(sign(left_pair[i], s) for i, s in left_labels)
    right = tuple(sign(right_pair[i], s) for i, s in right_labels)
    return reverse, left_labels, right_labels, (*left, *map(opposite, right[::-1]))


def assemble(raw, selected, budget):
    tag, label, slot, schedule, swap, mask, basis, undo, aligned, target, boundary, terms, order = raw
    check_inverse(basis, undo, budget)
    assert pair_image(E31, basis, budget) == aligned
    assert pair_image(aligned, undo, budget) == E31
    literal = P4[::-1] if swap else P4
    assert target == tuple(sign(word, -1 if (mask >> i) & 1 else 1) for i, word in enumerate(literal))
    if selected is not None:
        plan, certificate = selected
        short, back = plan["shortening"], plan["undo_shortening"]
        check_inverse(short, back, budget)
        transformed = pair_image(boundary, short, budget)
        assert pair_image(transformed, back, budget) == boundary
        reduced_terms = tuple((i, image(g, back, budget)) for i, g in
                              certificate["shortened"]["ordered_boundary_indices_and_whiskers"])
        assert terms == reduced_terms
        assert not budget.raw(*(conjugate(g, transformed[i], budget) for i, g in
                                certificate["shortened"]["ordered_boundary_indices_and_whiskers"]))
    reverse, left_label, right_label, expected = equation(target, aligned, schedule, slot)
    assert tuple(boundary[i] for i in order) == expected
    reordered, swaps = restore_order(boundary, terms, order, budget)
    n = len(left_label)
    left_whiskers = tuple(g for _, g in reordered[:n])
    right_whiskers = tuple(g for _, g in reversed(reordered[n:]))
    left = Ledger(E31, budget)
    left.record("basis", basis, undo)
    assert left.pair == aligned
    left_products = half(left, slot, schedule[:2], left_label, left_whiskers)
    right = Ledger(P4, budget)
    if swap:
        right.record("swap")
    for i in range(2):
        if (mask >> i) & 1:
            right.record("invert", i)
    assert right.pair == target
    right_products = half(right, slot, reverse, right_label, right_whiskers)
    H, U, V = left.pair[slot], left.pair[1-slot], right.pair[1-slot]
    assert H == right.pair[slot]
    h, u, v = map(exponents, (H, U, V))
    assert u == v and abs(determinant((*h, *u))) == 1
    returns = {"name": label, "tag": tag, "slot": slot, "schedule": schedule, "target_swap": swap,
               "target_mask": mask, "basis": basis, "inverse_basis": undo, "aligned": aligned,
               "target": target, "ordered_boundary": boundary, "prior_terms": terms,
               "hurwitz_order": order, "hurwitz_steps": swaps,
               "left_whiskers": left_whiskers, "right_whiskers": right_whiskers,
               "left_products": left_products, "right_products": right_products,
               "left": left.finish(), "right": right.finish(), "H": H, "U": U, "V": V,
               "exponents": (h, u, v), "determinant": determinant((*h, *u))}
    return returns


def inputs(budget, sources):
    mounts = []
    for tag in E40_TAGS:
        t = next(t for t in sources["E40"]["tags"] if t["tag"] == tag)
        assert t["first_slot"] == 0
        r = next(r for r in t["rows"] if r["equation"] == "K" and r["result"] == "pass")
        schedule = tuple(zip((0, 1, 0, 1), t["signs"]))
        order = (0, 1, 2, 4, 3) if t["signs"][1] == 1 else (0, 2, 1, 4, 3)
        raw = (tag, "E40 alternating-local", 1, schedule, t["target_swap"],
               t["target_inversion_mask"], tuple(t["basis"]), tuple(t["inverse_basis"]),
               tuple(t["source_update_order"]), tuple(t["target_update_order"]),
               tuple(r["boundary_words"]), tuple(map(tuple, r["certificate"]["ordered_boundary_indices_and_whiskers"])), order)
        mounts.append(assemble(raw, None, budget))
    for tag in E49_TAGS:
        x = next(x for x in sources["E49"]["surfaces"] if x["data"]["tag"] == tag)
        t = x["data"]
        r = next(r for r in x["rows"] if r["result"] == "pass")
        plan = next(p for p in x["plans"] if p["slot"] == r["slot"])
        certificate = r["certificate"]
        raw = (tag, "E49 global", r["slot"], tuple(map(tuple, t["schedule"])), t["target_swap"],
               t["target_inversion_mask"], tuple(t["basis"]), tuple(t["inverse_basis"]),
               tuple(t["source"]), tuple(t["target"]), tuple(plan["original_words"]),
               tuple(map(tuple, certificate["original_boundary_indices_and_whiskers"])), (0, 1, 2, 3))
        mounts.append(assemble(raw, (plan, certificate), budget))
        assert mounts[-1]["H"] == r["mounts"]["midpoint"]
    return mounts


def old_matrices(data):
    witnesses = []
    for mount in data["E51"]["mounts"]:
        witnesses.extend(candidate["witness"] for candidate in mount["signed_candidates"]
                         if candidate.get("witness"))
    for mount in data["E52"]["mounts"]:
        witnesses.extend(mount["witnesses"].values())
    return list(dict.fromkeys((w["prime"], tuple(w["x"]), tuple(w["y"])) for w in witnesses))


def matrix_arrows(x, y, p):
    assert determinant(x, p) == determinant(y, p) == 1
    return {"x": x, "y": y, "X": inv(x, p), "Y": inv(y, p)}


def assess(mount, index, matrix, arrows, h_result):
    p, x, y = matrix
    assert h_result == I
    candidate = mount["cases"][index]["transported_U"]
    UU, VV = (evaluate(w, arrows, p) for w in (cyclic(candidate), cyclic(mount["V"])))
    traces = trace(UU, p), trace(VV, p)
    if traces[0] == traces[1]:
        return None
    H_img, U_img, V_img, transported = (evaluate(w, arrows, p)
                          for w in (mount["H"], mount["U"], mount["V"], candidate))
    assert H_img == I and (trace(transported, p),trace(V_img, p)) == traces
    return {"prime": p, "x": x, "y": y, "H": H_img, "U": U_img, "V": V_img,
            "transported_U": transported, "traces": traces}


def hit(mount, matrix, budget, reuse=False):
    budget.matrix(reuse)
    p, x, y = matrix
    arrows = matrix_arrows(x, y, p)
    h = evaluate(mount["cyclic_held"], arrows, p)
    if h != I:
        return False, []
    found = []
    for i in range(len(mount["cases"])):
        if str(i) in mount["witnesses"]:
            continue
        witness = assess(mount, i, matrix, arrows, h)
        if witness:
            mount["witnesses"][str(i)] = witness
            found.append(i)
    return True, found


def seed_checks(mounts, seeds, budget):
    for mount in mounts:
        for i, matrix in enumerate(seeds):
            is_relator, new = hit(mount, matrix, budget, reuse=True)
            mount["seed_checks"].append((i, is_relator, new))


def cross_check(mounts, origin, matrix, budget):
    for next_mount in mounts:
        if next_mount is origin:
            continue
        is_relator, new = hit(next_mount, matrix, budget, reuse=True)
        next_mount["cross_checks"].append((origin["tag"], matrix, is_relator, new))


def field_sweep(mounts, budget):
    cutoff = None
    try:
        for mode in ("fixed", "relative"):
            for prime in PRIMES:
                X, Y = reps(prime), sl2(prime)
                for mount in mounts:
                    wanted = [str(i) for i in range(len(mount["cases"]))
                              if (i == 0) == (mode == "fixed")]
                    if all(i in mount["witnesses"] for i in wanted):
                        continue
                    attempt = {"stage": mode, "prime": prime, "tested": 0,
                               "H_identity": 0, "domain": len(X)*len(Y), "exhausted": False}
                    mount["search"].append(attempt)
                    for x, y in product(X, Y):
                        probe = (prime, x, y)
                        is_relator, new = hit(mount, probe, budget)
                        attempt["tested"] += 1
                        attempt["H_identity"] += int(is_relator)
                        if new:
                            cross_check(mounts, mount, probe, budget)
                        if all(i in mount["witnesses"] for i in wanted):
                            break
                    attempt["exhausted"] = attempt["tested"] == attempt["domain"]
    except Bound as error:
        cutoff = str(error)
    return cutoff


def main():
    budget = Budget()
    sources, hashes = {}, {}
    for key, filename in (
        ("E40", "e40_marked_letter_receipt.json"), ("E49", "e49_prefix_control_four_receipt.json"),
        ("E51", "e51_held_mount_receipt.json"), ("E52", "e52_held_mount_replay_receipt.json"),
    ):
        raw = (HERE / filename).read_bytes()
        sources[key], hashes[key] = json.loads(raw), sha256(raw).hexdigest()
    mounts = inputs(budget, sources)
    assert len(mounts) == 5
    for mount in mounts:
        H, U, V = (mount[key] for key in ("H", "U", "V"))
        mount["stabilizer"] = stabilizer(H, U, V)
        mount["cases"] = mount["stabilizer"]["candidates"] or [
            {"eta_delta_shear": (1, 1, 0), "original_images": GENERATORS, "transported_U": U}]
        for candidate in mount["cases"]:
            lift = candidate["original_images"]
            before = image(H, lift, budget)
            assert oriented_class(before) in (oriented_class(H), oriented_class(opposite(H)))
            assert image(U, lift, budget) == candidate["transported_U"]
        mount["cyclic_held"] = cyclic(H)
        mount["witnesses"] = {}
        mount["seed_checks"] = []
        mount["cross_checks"] = []
        mount["search"] = []
    seeds = old_matrices(sources)
    assert len(seeds) == 6
    seed_checks(mounts, seeds, budget)
    cutoff = field_sweep(mounts, budget)
    results = {
        "task": "SP4-CERT-E54 independent", "prior_hashes": hashes,
        "seed_matrices": seeds, "primes": PRIMES, "elapsed_seconds": round(monotonic() - budget.start, 6),
        "python": platform.python_version(), "matrix_pairs": budget.pairs,
        "seed_or_cross_matrix_pairs": budget.reuses, "elementary_applications": budget.ops,
        "max_observed_raw_word": budget.max_word,
        "caps": {"mounts": 5, "operations": OPERATION_CAP, "matrix_pairs": PAIR_CAP,
                 "stable_phases_per_orientation": PHASE_CAP, "word": WORD_CAP, "seconds": TIME_CAP},
        "cutoff": cutoff, "mounts": mounts,
    }
    print(json.dumps(results, sort_keys=True, separators=(",", ":")))


if __name__ == "__main__":
    main()
