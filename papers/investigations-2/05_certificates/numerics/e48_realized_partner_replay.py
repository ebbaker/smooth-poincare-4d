"""Independently realize and check the three frozen CERT E48 mounts."""

import argparse
from collections import Counter
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
from time import monotonic

from e33_three_product_replay import exponent_matrix, invert_word, product_exponents, reduce_word

HERE = Path(__file__).resolve().parent
E45 = "e45_control_middle_replay_receipt.json"
E45_HASH = "3ef9fee712a9e6437fd42f6c05ed7b35a468061b8493568966b39b6df4f11931"
E47_HASH = "969b46b6d7ede64764dff8640c78a951aa507e37a22fc38aeae0a405f13490c6"
P1 = ("XyyxYYY", "YxxyXXX")
P4 = ("XyyyxYYYY", "XYxxY")
POSITIVE_ROWS = ((168, 1), (219, 1), (182, 0))
OPERATION_CAP = 25_000
STATE_CAP = 100_000
RAW_CAP = 15_000
PLACEMENT_CAP = 300_000
TIME_CAP = 600


class Bounds:
    def __init__(self):
        self.started = monotonic()
        self.operations = 0
        self.max_raw = 0
        self.states = set()

    def reduce(self, raw):
        self.max_raw = max(self.max_raw, len(raw))
        if len(raw) > RAW_CAP or monotonic() - self.started >= TIME_CAP:
            raise ValueError("word or time cap")
        return reduce_word(raw)

    def record(self, pair):
        self.operations += 1
        self.states.add(tuple(pair))
        if self.operations > OPERATION_CAP or len(self.states) > STATE_CAP:
            raise ValueError("operation or state cap")


def signed(word, sign):
    assert sign in (-1, 1)
    return word if sign == 1 else invert_word(word)


def exponent(word):
    return exponent_matrix((word, ""))[:2]


def conjugate(whisker, word):
    return whisker + word + invert_word(whisker)


def image(word, basis, bounds):
    letters = dict(zip("xyXY", (*basis, *map(invert_word, basis))))
    return bounds.reduce("".join(letters[letter] for letter in word))


def acts(pair, step, bounds, *, reverse=False):
    words = list(pair)
    move = step["move"]
    if move == "basis":
        basis, inverse = step["basis"], step["inverse_basis"]
        assert tuple(image(w, basis, bounds) for w in inverse) == ("x", "y")
        assert tuple(image(w, inverse, bounds) for w in basis) == ("x", "y")
        words = [image(w, inverse if reverse else basis, bounds) for w in words]
    elif move == "swap":
        words.reverse()
    else:
        slot = step["relator_index"]
        assert slot in (0, 1)
        if move == "invert":
            words[slot] = invert_word(words[slot])
        elif move == "conjugate":
            letter = step["argument"]
            assert len(letter) == 1 and letter in "xyXY"
            words[slot] = bounds.reduce(conjugate(signed(letter, -1 if reverse else 1), words[slot]))
        elif move == "right_multiply":
            other = step["argument"]
            assert other == 1 - slot
            words[slot] = bounds.reduce(words[slot] + signed(words[other], -1 if reverse else 1))
        else:
            raise ValueError(f"unknown elementary operation: {move!r}")
    result = tuple(words)
    bounds.record(result)
    return result


def step(pair, bounds, move, slot, argument=None):
    data = {"move": move, "relator_index": slot}
    if argument is not None:
        data["argument"] = argument
    return acts(pair, data, bounds)


def rebase(pair, slot, whisker, bounds):
    for letter in reversed(whisker):
        pair = step(pair, bounds, "conjugate", slot, letter)
    return pair


def update(pair, slot, sign, whisker, bounds):
    other = 1 - slot
    multiplier = pair[other]
    if sign == -1:
        pair = step(pair, bounds, "invert", other)
    pair = rebase(pair, other, whisker, bounds)
    pair = step(pair, bounds, "right_multiply", slot, other)
    pair = rebase(pair, other, invert_word(whisker), bounds)
    if sign == -1:
        pair = step(pair, bounds, "invert", other)
    assert pair[other] == multiplier
    return pair


def half_path(pair, schedule, slot, factors, whiskers, bounds):
    first, second = schedule
    i, s = first
    j, t = second
    assert i != j
    first_whisker = whiskers[0]
    pair = rebase(pair, slot, first_whisker, bounds)
    if slot == i:
        assert factors == ((i, 1), (j, s))
        path_whiskers = (whiskers[1], "")
    else:
        assert slot == j
        if t == 1:
            assert factors == ((j, 1), (i, 1), (j, s))
            other_leaf, repeated_leaf = whiskers[1:]
        else:
            assert factors == ((j, 1), (j, -s), (i, -1))
            repeated_leaf, other_leaf = whiskers[1:]
        relative = bounds.reduce(invert_word(other_leaf) + repeated_leaf + invert_word(first_whisker))
        path_whiskers = (relative, other_leaf)

    after_first = update(pair, i, s, path_whiskers[0], bounds)
    after_second = update(after_first, j, t, path_whiskers[1], bounds)
    return {"initial_basing": first_whisker, "relative_whiskers": path_whiskers,
            "before_updates": pair, "after_first": after_first, "after_second": after_second}


def cyclic(word):
    lower, upper = 0, len(word)
    while upper - lower > 1 and word[lower] == word[upper - 1].swapcase():
        lower += 1
        upper -= 1
    return word[lower:upper]


def same_oriented_class(left, right):
    return len(left) == len(right) and right in left + left


def splice_decisions(held, source, target):
    """Decide the twelve frozen orientations; independence obviates a pants search."""
    hu, uu, vu = map(exponent, (held, source, target))
    assert uu == vu
    assert abs(hu[0] * uu[1] - hu[1] * uu[0]) == 1
    result = []
    for delta, eta, epsilon in product((1, -1), (1, -1), (0, 1, -1)):
        lhs = tuple(delta * entry + epsilon * other for entry, other in zip(uu, hu))
        rhs = tuple(eta * entry for entry in vu)
        if lhs != rhs:
            verdict = "abelian_miss"
        else:
            assert epsilon == 0 and delta == eta
            u = cyclic(signed(source, delta))
            v = cyclic(signed(target, eta))
            verdict = "pass" if same_oriented_class(u, v) else "cyclic_miss"
        result.append({"source_sign": delta, "target_sign": eta, "held_sign": epsilon,
                       "source_exponents": lhs, "target_exponents": rhs, "verdict": verdict})
    return result


def surface_mount(entry, slot, bounds):
    row = next(row for row in entry["rows"] if row["slot"] == slot)
    assert row["result"] == "pass" and entry["class"] == "P1"
    basis, inverse = entry["basis"], entry["inverse_basis"]
    aligned, target = tuple(entry["aligned"]), tuple(entry["target"])
    assert tuple(image(w, basis, bounds) for w in P1) == aligned
    assert tuple(image(w, inverse, bounds) for w in aligned) == P1
    assert tuple(image(w, basis, bounds) for w in inverse) == ("x", "y")
    assert tuple(image(w, inverse, bounds) for w in basis) == ("x", "y")
    assert tuple(map(tuple, entry["matrix"])) == (exponent(basis[0]), exponent(basis[1]))
    targets = P4[::-1] if entry["target_swap"] else P4
    assert target == tuple(signed(w, -1 if entry["target_mask"] & (1 << i) else 1)
                           for i, w in enumerate(targets))

    left_factors = tuple(map(tuple, row["source_factors"]))
    right_factors = tuple(map(tuple, row["target_factors"]))
    left_words = tuple(signed(aligned[i], sign) for i, sign in left_factors)
    right_words = tuple(signed(target[i], sign) for i, sign in right_factors)
    boundary = left_words + tuple(invert_word(w) for w in reversed(right_words))
    assert boundary == tuple(row["boundary"])
    whiskers = tuple(row["witness"]["literal_whiskers"])
    assert len(whiskers) == len(boundary)
    literal = "".join(conjugate(g, w) for g, w in zip(whiskers, boundary))
    assert literal == row["witness"]["literal_identity"] and bounds.reduce(literal) == ""
    left_whiskers = whiskers[:len(left_words)]
    right_whiskers = tuple(reversed(whiskers[len(left_words):]))
    left_h = bounds.reduce("".join(conjugate(g, w) for g, w in zip(left_whiskers, left_words)))
    right_h = bounds.reduce("".join(conjugate(g, w) for g, w in zip(right_whiskers, right_words)))
    assert left_h == right_h

    schedule = tuple(map(tuple, entry["schedule"]))
    assert product_exponents(exponent_matrix(aligned), schedule) == exponent_matrix(target)
    reverse_schedule = tuple((i, -s) for i, s in reversed(schedule[2:]))
    left = half_path(aligned, schedule[:2], slot, left_factors, left_whiskers, bounds)
    right = half_path(target, reverse_schedule, slot, right_factors, right_whiskers, bounds)
    assert left["after_second"][slot] == right["after_second"][slot] == left_h
    u, v = left["after_second"][1 - slot], right["after_second"][1 - slot]
    return {"tag": entry["tag"], "slot": slot, "basis": basis, "inverse_basis": inverse,
            "schedule": schedule, "reverse_schedule": reverse_schedule,
            "literal_boundary": boundary, "literal_surface_whiskers": whiskers,
            "fully_based_surface_identity": literal,
            "aligned_source": aligned, "target": target, "shared_H": left_h, "partners": (u, v),
            "partner_cyclic_cores": (cyclic(u), cyclic(v)), "left": left, "right": right,
            "decisions": splice_decisions(left_h, u, v)}


def own_replay(bounds):
    raw = (HERE / E45).read_bytes()
    assert sha256(raw).hexdigest() == E45_HASH
    data = json.loads(raw)
    mounts = []
    for tag, slot in POSITIVE_ROWS:
        entry = next(row for row in data["rows"] if row["class"] == "P1" and row["tag"] == tag)
        mounts.append(surface_mount(entry, slot, bounds))
    return mounts


def verify_ledger(ledger, bounds):
    pair = tuple(ledger["start"])
    assert all(word == bounds.reduce(word) for word in pair)
    history = [pair]
    counts = Counter()
    product_labels = []
    labels = [0, 1]
    for index, record in enumerate(ledger["steps"], 1):
        move = record["move"]
        if move == "swap":
            labels.reverse()
        elif move == "right_multiply":
            product_labels.append(labels[record["relator_index"]])
        counts[move] += 1
        pair = acts(pair, record, bounds)
        assert pair == tuple(record["after"]), (index, record)
        history.append(pair)
    assert pair == tuple(ledger["end"])
    assert max(sum(map(len, row)) for row in history) == ledger["based_peak_total"]
    assert max(len(word) for row in history for word in row) == ledger["based_peak_single"]
    assert product_labels == ledger["product_replaced_original_relators"]
    assert all(counts[move] == count for move, count in ledger["move_counts"].items())
    assert set(counts) <= set(ledger["move_counts"])
    for record, prior in zip(reversed(ledger["steps"]), reversed(history[:-1])):
        pair = acts(pair, record, bounds, reverse=True)
        assert pair == prior
    return {"forward_steps": len(ledger["steps"]), "backward_steps": len(ledger["steps"]),
            "product_labels": product_labels}


def inverse_operation_sequence(forward):
    for record in reversed(forward["steps"]):
        move = record["move"]
        if move == "basis":
            yield move, record["inverse_basis"], record["basis"]
        elif move == "swap":
            yield (move,)
        elif move == "right_multiply":
            slot, other = record["relator_index"], record["argument"]
            yield "invert", other
            yield "right_multiply", slot, other
            yield "invert", other
        elif move == "conjugate":
            yield move, record["relator_index"], invert_word(record["argument"])
        else:
            assert move == "invert"
            yield move, record["relator_index"]


def operation_sequence(ledger):
    for record in ledger["steps"]:
        move = record["move"]
        if move == "basis":
            yield move, record["basis"], record["inverse_basis"]
        elif move == "swap":
            yield (move,)
        elif "argument" in record:
            yield move, record["relator_index"], record["argument"]
        else:
            yield move, record["relator_index"]


def verify_pair_of_ledgers(forward, backward, expected_end, bounds):
    assert tuple(forward["end"]) == tuple(backward["start"]) == tuple(expected_end)
    assert tuple(forward["start"]) == tuple(backward["end"])
    assert list(inverse_operation_sequence(forward)) == list(operation_sequence(backward))
    f_result = verify_ledger(forward, bounds)
    b_result = verify_ledger(backward, bounds)
    assert len(f_result["product_labels"]) == len(b_result["product_labels"]) == 2
    return {"forward_ledger": f_result, "inverse_ledger": b_result,
            "saved_elementary_states": f_result["forward_steps"] + b_result["forward_steps"]}


def verify_mount_metadata(mounted, saved, ledger, slot, expected_start, schedule, bounds):
    assert tuple(saved["literal_start"]) == tuple(expected_start)
    assert tuple(saved["middle"]) == mounted["after_second"]
    assert saved["initial_named_slot_whisker"] == mounted["initial_basing"]
    history = [tuple(ledger["start"])] + [tuple(record["after"]) for record in ledger["steps"]]
    initial, rebased = saved["initial_basing_steps_half_open"]
    assert history[initial] == tuple(expected_start)
    assert history[rebased] == mounted["before_updates"]
    assert [record["argument"] for record in ledger["steps"][initial:rebased]] == list(
        reversed(mounted["initial_basing"])
    )
    assert all(record["move"] == "conjugate" and record["relator_index"] == slot
               for record in ledger["steps"][initial:rebased])
    stages = (mounted["before_updates"], mounted["after_first"], mounted["after_second"])
    products = saved["products"]
    assert len(products) == len(schedule) == 2
    for k, (record, (changed, sign)) in enumerate(zip(products, schedule)):
        expected_before, expected_after = stages[k:k + 2]
        assert (record["slot"], record["sign"]) == (changed, sign)
        assert tuple(record["before"]) == expected_before
        assert tuple(record["after"]) == expected_after
        g = mounted["relative_whiskers"][k]
        assert record["whisker"] == g
        other = 1 - changed
        factor = bounds.reduce(conjugate(g, signed(expected_before[other], sign)))
        assert record["based_factor"] == factor
        lo, hi = record["steps_half_open"]
        right = record["right_multiply_step"]
        assert lo == rebased and lo <= right < hi
        assert history[lo] == expected_before and history[hi] == expected_after
        assert history[right][other] == factor and history[right][changed] == expected_before[changed]
        assert ledger["steps"][right]["move"] == "right_multiply"
        assert ledger["steps"][right]["relator_index"] == changed
        rebased = hi
    assert rebased == len(ledger["steps"])


def verify_peer(path, mounts, bounds):
    source = path.read_bytes()
    assert sha256(source).hexdigest() == E47_HASH
    peer = json.loads(source)
    assert peer["task"] == "SP4-CERT-E47"
    assert tuple(peer["source"]) == P1 and tuple(peer["target"]) == P4
    assert len(peer["mounts"]) == len(mounts) == 3
    replies = []
    total = 0
    for saved, mounted in zip(peer["mounts"], mounts):
        for key in ("tag", "slot", "basis", "inverse_basis", "schedule", "reverse_schedule",
                    "shared_H", "partners", "literal_boundary", "literal_surface_whiskers",
                    "fully_based_surface_identity"):
            assert json.dumps(mounted[key]) == json.dumps(saved[key]), (mounted["tag"], key)
        assert saved["full_bridge"] is None
        results = {}
        schedules = (mounted["schedule"][:2], mounted["reverse_schedule"])
        for side, literal_start, aligned_start, schedule in zip(
            ("left", "right"), (P1, P4), (mounted["aligned_source"], mounted["target"]), schedules
        ):
            forward, backward = saved[f"{side}_ledger"], saved[f"{side}_inverse_ledger"]
            assert tuple(forward["start"]) == literal_start
            independent = mounted[side]
            results[side] = verify_pair_of_ledgers(forward, backward, independent["after_second"], bounds)
            verify_mount_metadata(independent, saved[f"{side}_mount"], forward,
                                  mounted["slot"], aligned_start, schedule, bounds)
            total += results[side]["saved_elementary_states"]
        h, (u, v) = saved["shared_H"], saved["partners"]
        assert [list(exponent(w)) for w in (h, u, v)] == saved["exponent_vectors_H_U_V"]
        own = {(row["source_sign"], row["held_sign"], row["target_sign"]): row
               for row in mounted["decisions"]}
        verdicts = {"abelian_miss": "abelian_mismatch", "cyclic_miss": "oriented_class_mismatch"}
        assert len(saved["splice_rows"]) == len(own) == 12
        seen = set()
        for row in saved["splice_rows"]:
            delta, epsilon, eta = signs = tuple(row["signs"])
            assert signs not in seen
            seen.add(signs)
            operands = [signed(u, delta), *([signed(h, epsilon)] if epsilon else []), signed(v, -eta)]
            assert operands == row["oriented_input"]
            record = own[signs]
            assert [lhs - rhs for lhs, rhs in zip(record["source_exponents"], record["target_exponents"])] == row[
                "exponent_sum"
            ]
            assert verdicts[record["verdict"]] == row["outcome"]
        replies.append({"tag": mounted["tag"], "ledgers": results, "matched_decisions": len(seen)})
    assert total == peer["ledger_operations_including_inverse_replays"]
    return {"E47_sha256": E47_HASH, "checked_saved_elementary_states": total, "mounts": replies}


def stats(bounds, mounts):
    return {"time_seconds": monotonic() - bounds.started, "operations": bounds.operations,
            "distinct_ordered_states": len(bounds.states), "maximum_raw_length": bounds.max_raw,
            "placement_attempts": 0,
            "outcome_counts": dict(Counter(row["verdict"] for mount in mounts for row in mount["decisions"]))}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path)
    parser.add_argument("--peer", type=Path, help="the locked E47 receipt")
    args = parser.parse_args()
    bounds = Bounds()
    mounts = own_replay(bounds)
    peer = verify_peer(args.peer, mounts, bounds) if args.peer else None
    receipt = {"task": "SP4-CERT-E48", "E45_sha256": E45_HASH, "mounts": mounts,
               "peer_replay": peer, "counts": stats(bounds, mounts)}
    if args.out:
        encoded = json.dumps(receipt, separators=(",", ":")) + "\n"
        assert len(encoded.encode()) < 1024**2
        args.out.write_text(encoded)
    print(json.dumps({"counts": receipt["counts"], "peer_replay": peer}, indent=2))


if __name__ == "__main__":
    main()
