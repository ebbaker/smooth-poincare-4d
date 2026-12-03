#!/usr/bin/env python3
"""Replay only the frozen ACS-E02 native mount. No search or CERT code imports."""

from collections import Counter
from hashlib import sha256
from itertools import product
import json
from pathlib import Path


CERT = Path(__file__).resolve().parents[3] / "05_certificates" / "numerics"
RECEIPTS = (
    ("e45_control_middle_replay", "3ef9fee712a9e6437fd42f6c05ed7b35a468061b8493568966b39b6df4f11931"),
    ("e47_realized_partners", "969b46b6d7ede64764dff8640c78a951aa507e37a22fc38aeae0a405f13490c6"),
    ("e48_realized_partner_replay", "be2b033b74fe4cb90349942229976095e89095b091dbf182fb19722e7e39155f"),
)
TAG, HELD = 168, 1
P1 = ["XyyxYYY", "YxxyXXX"]
P4 = ["XyyyxYYYY", "XYxxY"]


def inv(word):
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
    images = dict(zip("xyXY", [*basis, *map(inv, basis)]))
    return reduce_word("".join(images[letter] for letter in word))


def conjugate(word, whisker):
    return reduce_word(whisker + word + inv(whisker))


def signed(word, sign):
    assert sign in (1, -1)
    return word if sign == 1 else inv(word)


def core(word):
    while word and word[0] == word[-1].swapcase():
        word = word[1:-1]
    return word


def cycle(word):
    word = core(word)
    return min((word[i:] + word[:i] for i in range(len(word))), default="")


def row(word):
    return [word.count(letter) - word.count(letter.upper()) for letter in "xy"]


def rebase(slot, whisker):
    return [("conjugate", slot, letter) for letter in reversed(whisker)]


def act(pair, operation):
    move, slot, *args = operation
    if move == "basis":
        return [substitute(word, slot) for word in pair]
    result = pair.copy()
    if move == "conjugate":
        result[slot] = conjugate(pair[slot], args[0])
    elif move == "invert":
        result[slot] = inv(pair[slot])
    else:
        assert move == "right_multiply" and args == [1 - slot]
        result[slot] = reduce_word(pair[slot] + pair[args[0]])
    return result


def undo(operations):
    for move, slot, *args in reversed(operations):
        if move == "basis":
            yield (move, args[0], slot)
        elif move == "conjugate":
            yield (move, slot, inv(args[0]))
        elif move == "invert":
            yield (move, slot)
        else:
            assert move == "right_multiply"
            yield ("invert", args[0])
            yield (move, slot, args[0])
            yield ("invert", args[0])


def verify_ledger(name, operations, start, end, receipt):
    assert receipt["start"] == start and receipt["end"] == end, name
    assert len(operations) == len(receipt["steps"]), name
    pair = start
    history = [pair]
    for position, (operation, stored) in enumerate(zip(operations, receipt["steps"])):
        move, slot, *args = operation
        pair = act(pair, operation)
        record = {"move": move, "after": pair}
        if move == "basis":
            record.update(basis=slot, inverse_basis=args[0])
        else:
            record["relator_index"] = slot
            if args:
                record["argument"] = args[0]
        assert record == stored, (name, position, record, stored)
        history.append(pair)
    assert pair == end, name
    counts = Counter(move for move, *_ in operations)
    assert counts == Counter(receipt["move_counts"]), name
    assert receipt["product_replaced_original_relators"] == [
        slot for move, slot, *_ in operations if move == "right_multiply"
    ], name
    assert receipt["based_peak_total"] == max(sum(map(len, pair)) for pair in history), name
    assert receipt["based_peak_single"] == max(len(word) for pair in history for word in pair), name
    return len(operations)


def build_arm(initial_ops, aligned, labels, whiskers, schedule):
    operations = initial_ops.copy()
    raw_factors = [signed(aligned[slot], sign) for slot, sign in labels]
    factors = [conjugate(word, whisker) for word, whisker in zip(raw_factors, whiskers)]
    g0 = whiskers[0]
    if schedule[0][0] == HELD:
        assert labels == [[HELD, 1], [1 - HELD, schedule[0][1]]]
        product_whiskers = [whiskers[1], ""]
    else:
        assert labels == [[HELD, 1], [HELD, -1], [1 - HELD, -1]]
        g_b, g_a = whiskers[1:]
        product_whiskers = [reduce_word(inv(g_a) + g_b + inv(g0)), g_a]
    basing_steps = [len(operations), len(operations) + len(g0)]
    operations.extend(rebase(HELD, g0))
    pair = aligned.copy()
    pair[HELD] = factors[0]
    products = []
    for (slot, sign), whisker in zip(schedule, product_whiskers):
        other = 1 - slot
        factor = conjugate(signed(pair[other], sign), whisker)
        after = pair.copy()
        after[slot] = reduce_word(pair[slot] + factor)
        assert row(after[slot]) == [x + sign * y for x, y in zip(row(pair[slot]), row(pair[other]))]
        begin = len(operations)
        orientation = [("invert", other)] if sign == -1 else []
        operations.extend(orientation + rebase(other, whisker))
        multiplication = len(operations)
        operations.append(("right_multiply", slot, other))
        operations.extend(rebase(other, inv(whisker)) + orientation)
        products.append(dict(slot=slot, sign=sign, whisker=whisker, before=pair,
                             after=after, based_factor=factor,
                             steps_half_open=[begin, len(operations)],
                             right_multiply_step=multiplication))
        pair = after
    assert reduce_word("".join(factors)) == pair[HELD]
    return operations, dict(literal_start=aligned, factor_labels=labels,
                            factor_whiskers=whiskers, oriented_based_factors=factors,
                            initial_named_slot_whisker=g0, initial_basing_steps_half_open=basing_steps,
                            products=products, middle=pair)


def verify_splices(held, u, v, primary, peer):
    assert len(primary) == len(peer) == 12
    decisions = {(d["source_sign"], d["held_sign"], d["target_sign"]): d for d in peer}
    counts = Counter()
    for delta, epsilon, eta in product((1, -1), (0, 1, -1), (1, -1)):
        a, b = signed(u, delta), signed(v, eta)
        terms = [a, signed(held, epsilon), inv(b)] if epsilon else [a, inv(b)]
        difference = list(map(sum, zip(*map(row, terms))))
        abelian = difference != [0, 0]
        outcome = "abelian_mismatch" if abelian else "oriented_class_mismatch"
        signs = [delta, epsilon, eta]
        expected = dict(signs=signs, oriented_input=terms, exponent_sum=difference, outcome=outcome)
        if not abelian:
            assert epsilon == 0
            expected["classes"] = [cycle(a), cycle(b)]
            assert expected["classes"][0] != expected["classes"][1]
        assert expected == next(d for d in primary if d["signs"] == signs), signs
        assert decisions[tuple(signs)] == dict(source_sign=delta, held_sign=epsilon, target_sign=eta,
                                               source_exponents=list(map(sum, zip(*map(row, terms[:-1])))),
                                               target_exponents=row(b),
                                               verdict="abelian_miss" if abelian else "cyclic_miss"), signs
        counts[(epsilon != 0, outcome)] += 1
    return counts


def held_witness(words):
    identity = (1, 0, 0, 1)
    generators = {"x": (0, 10, 1, 2), "y": (1, 0, 8, 1)}
    for letter, (a, b, c, d) in tuple(generators.items()):
        assert (a * d - b * c) % 11 == 1
        generators[letter.upper()] = (d, -b % 11, -c % 11, a)
    images = []
    for word in words:
        a, b, c, d = identity
        for letter in word:
            e, f, g, h = generators[letter]
            a, b, c, d = ((a * e + b * g) % 11, (a * f + b * h) % 11,
                          (c * e + d * g) % 11, (c * f + d * h) % 11)
        images.append((a, b, c, d))
    traces = [(a + d) % 11 for a, _, _, d in images]
    assert images[0] == identity and traces[1:] == [1, 0]
    return images, traces


def load_receipt(name, digest):
    data = (CERT / f"{name}_receipt.json").read_bytes()
    assert sha256(data).hexdigest() == digest, name
    return json.loads(data)


def main():
    surface, canonical, peer = [load_receipt(*entry) for entry in RECEIPTS]
    fit = next(d for d in surface["rows"] if d["tag"] == TAG and d["class"] == "P1")
    witness = next(d for d in fit["rows"] if d["slot"] == HELD)
    record = next(d for d in canonical["mounts"] if d["tag"] == TAG)
    check = next(d for d in peer["mounts"] if d["tag"] == TAG)
    assert peer["E45_sha256"] == RECEIPTS[0][1]
    assert peer["peer_replay"]["E47_sha256"] == RECEIPTS[1][1]
    peer_counts = next(d for d in peer["peer_replay"]["mounts"] if d["tag"] == TAG)
    basis, inverse = fit["basis"], fit["inverse_basis"]
    schedule = fit["schedule"]
    reverse_schedule = [[slot, -sign] for slot, sign in reversed(schedule[2:])]
    assert canonical["source"] == P1 and canonical["target"] == P4
    assert basis == ["y", "xYYY"] and inverse == ["yxxx", "x"]
    assert schedule == [[0, 1], [1, -1], [0, 1], [1, -1]]
    assert fit["target_swap"] == fit["target_mask"] == 0 and fit["target"] == P4
    for first, second in ((basis, inverse), (inverse, basis)):
        assert [substitute(word, second) for word in first] == ["x", "y"]
    aligned = [substitute(word, basis) for word in P1]
    assert aligned == fit["aligned"] == check["aligned_source"]
    assert [substitute(word, inverse) for word in aligned] == P1
    assert check["target"] == P4

    left_labels, right_labels = witness["source_factors"], witness["target_factors"]
    whiskers = witness["witness"]["literal_whiskers"]
    boundary = [signed(aligned[i], s) for i, s in left_labels] + [
        signed(P4[i], -s) for i, s in reversed(right_labels)
    ]
    identity = "".join(g + w + inv(g) for w, g in zip(boundary, whiskers))
    assert len(boundary) == len(whiskers) == 5
    assert boundary == witness["boundary"]
    assert identity == witness["witness"]["literal_identity"] and reduce_word(identity) == ""
    common = dict(tag=TAG, slot=HELD, basis=basis, inverse_basis=inverse, schedule=schedule,
                  reverse_schedule=reverse_schedule, literal_boundary=boundary,
                  literal_surface_whiskers=whiskers, fully_based_surface_identity=identity)
    assert all(record[k] == check[k] == v for k, v in common.items())
    assert record["target_swap"] == record["target_mask"] == 0

    left_ops, left = build_arm([("basis", basis, inverse)], aligned,
                              left_labels, whiskers[:3], schedule[:2])
    right_ops, right = build_arm([], P4, right_labels, whiskers[3:][::-1], reverse_schedule)
    lengths = []
    for name, ops, start, mount in (("left", left_ops, P1, left), ("right", right_ops, P4, right)):
        assert record[f"{name}_mount"] == mount
        first, second = mount["products"]
        forward = record[f"{name}_ledger"]
        for update in (first, second):
            lo, hi = update["steps_half_open"]
            multiplication = update["right_multiply_step"]
            assert lo <= multiplication < hi
            assert forward["steps"][multiplication - 1]["after"][1 - update["slot"]] == update["based_factor"]
            assert forward["steps"][hi - 1]["after"] == update["after"]
        assert check[name] == dict(initial_basing=mount["initial_named_slot_whisker"],
                                   relative_whiskers=[first["whisker"], second["whisker"]],
                                   before_updates=first["before"], after_first=first["after"],
                                   after_second=second["after"])
        end = mount["middle"]
        lengths.append(verify_ledger(name, ops, start, end, forward))
        lengths.append(verify_ledger(name + " inverse", list(undo(ops)), end, start,
                                     record[f"{name}_inverse_ledger"]))
        counts = peer_counts["ledgers"][name]
        assert counts["forward_ledger"]["forward_steps"] == lengths[-2]
        assert counts["inverse_ledger"]["forward_steps"] == lengths[-1]
        assert counts["saved_elementary_states"] == sum(lengths[-2:])

    u, held = left["middle"]
    v, other_held = right["middle"]
    assert held == other_held == record["shared_H"] == check["shared_H"]
    assert [u, v] == record["partners"] == check["partners"]
    words = [held, u, v]
    rows = list(map(row, words))
    assert rows == record["exponent_vectors_H_U_V"] == [[1, -3], [-1, 2], [-1, 2]]
    assert rows[0][0] * rows[1][1] - rows[1][0] * rows[0][1] == -1
    cores = list(map(core, words))
    assert cores[1:] == check["partner_cyclic_cores"]
    assert [len(word) for word in cores] == [26, 21, 45]
    counts = verify_splices(held, u, v, record["splice_rows"], check["decisions"])
    assert peer_counts["matched_decisions"] == sum(counts.values())
    assert record["full_bridge"] is None
    for name, word, cyclic, exponents in zip("HUV", words, cores, rows):
        print(f"{name} = {word}   length {len(word)}, cyclic length {len(cyclic)}, row {exponents}")
    images, traces = held_witness(words)
    print(f"states (left, left inverse, right, right inverse) = {lengths}, total = {sum(lengths)}")
    print(f"splice misses (one product, verdict) = {dict(counts)}")
    print(f"F11 images (H,U,V) = {images}, traces = {traces}")


if __name__ == "__main__":
    main()
