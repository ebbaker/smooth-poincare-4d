"""CERT-E13 bounded, oriented, three-by-three midpoint search for tag 168."""

from collections import Counter
from itertools import product
import json
import resource
import signal
import sys
from time import monotonic

from e01_rows import LABELS, TERMINALS, sign_string
from e02_native_replay import (
    HELD, RECEIPTS, TAG, act, conjugate, inv, load_receipt, rebase, reduce_word,
    signed, undo, verify_ledger,
)
from e06_pants_weights import affine_weights, minimum_cost, row_schedules


class CapReached(RuntimeError):
    pass


def time_cap(_signum, _frame):
    raise CapReached("wall time")


def rss_bytes():
    rss = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    return rss if sys.platform == "darwin" else rss * 1024


class Budget:
    def __init__(self, alphabet_size):
        self.started = monotonic()
        self.row_started = None
        self.row_limit = min(1_000_000, 2 * sum(alphabet_size**i for i in range(4)))
        self.total_visits = self.row_visits = 0

    def check(self):
        now = monotonic()
        if now - self.started >= 300:
            raise CapReached("aggregate wall time")
        if self.row_started is not None and now - self.row_started >= 120:
            raise CapReached("row wall time")
        if rss_bytes() > 256 * 1024**2:
            raise CapReached("working data")

    def begin_row(self):
        self.row_started = monotonic()
        self.row_visits = 0
        self.check()
        signal.setitimer(signal.ITIMER_REAL, min(120, 300 - (monotonic() - self.started)))

    def visit(self):
        if self.total_visits == 2_000_000:
            raise CapReached("aggregate visits")
        if self.row_visits == self.row_limit:
            raise CapReached("row visits")
        self.total_visits += 1
        self.row_visits += 1
        if self.row_visits % 256 == 1:
            self.check()


def e11_rows():
    for order, signs, mask in row_schedules(TERMINALS[1, 1]):
        if order in ("ABAABA", "ABABAB", "BABABA"):
            forms = affine_weights(order, signs, mask)
            if minimum_cost(forms)[0] >= 3:
                yield order, signs, mask


def input_data():
    mount = next(record for record in load_receipt(*RECEIPTS[1])["mounts"] if record["tag"] == TAG)
    h = mount["shared_H"]
    u, v = mount["partners"]
    assert TAG == 168 and mount["slot"] == HELD == 1
    assert mount["left_mount"]["middle"] == [u, h] and mount["right_mount"]["middle"] == [v, h]
    assert mount["target_swap"] == mount["target_mask"] == 0
    short = {"".join(chars) for depth in range(3) for chars in product("XYxy", repeat=depth)
             if reduce_word("".join(chars)) == "".join(chars)}
    assert len(short) == 17
    stored = mount["left_mount"]["factor_whiskers"] + mount["right_mount"]["factor_whiskers"]
    assert all(reduce_word(word) == word for word in stored)
    alphabet = sorted(short.union(stored, map(inv, stored), ("",)), key=lambda word: (len(word), word))
    assert len(alphabet) <= 29
    return mount, (h, u), (h, v), alphabet, stored


def least_rotation(word):
    """Return the earliest index of a lexicographically least cyclic rotation."""
    n = len(word)
    if not n:
        return 0
    doubled = word + word
    i, j, matched = 0, 1, 0
    while i < n and j < n and matched < n:
        a, b = doubled[i + matched], doubled[j + matched]
        if a == b:
            matched += 1
            continue
        if a > b:
            i = max(i + matched + 1, j + 1)
        else:
            j = max(j + matched + 1, i + 1)
        matched = 0
    return min(i, j)


def canonical_data(word):
    """Return the least oriented necklace and basing q with word = q necklace q^-1."""
    word = reduce_word(word)
    lo, hi = 0, len(word)
    while lo + 1 < hi and word[lo] == word[hi - 1].swapcase():
        lo += 1
        hi -= 1
    cyclic = word[lo:hi]
    offset = least_rotation(cyclic)
    return cyclic[offset:] + cyclic[:offset], word[:lo + offset]


def normalized_product(pair, slot, sign, whisker):
    donor = signed(pair[1 - slot], sign)
    value, rebase_word = canonical_data(pair[slot] + whisker + donor + inv(whisker))
    updated = (value, pair[1]) if slot == 0 else (pair[0], value)
    return updated, rebase_word


def half(root, moves, alphabet, budget, stats, targets=()):
    budget.visit()
    stats.update(visits=1, sizes=[1], complete=False)
    layers = [{root: None}]
    for depth, (slot, sign) in enumerate(moves, 1):
        previous = layers[-1]
        children = {}
        layers.append(children)
        for pair in previous:
            for whisker in alphabet:
                budget.visit()
                stats["visits"] += 1
                updated, _ = normalized_product(pair, slot, sign, whisker)
                if updated in children:
                    continue
                children[updated] = pair, whisker
                if depth == 3 and updated in targets:
                    stats["partial"] = len(children)
                    return layers, updated
        stats["sizes"].append(len(children))
    stats["complete"] = True
    return layers, None


def trace(layers, moves, end):
    """Recover full canonical edges and their cyclic normalization witnesses."""
    route = []
    for level in range(3, 0, -1):
        before, whisker = layers[level][end]
        slot, sign = moves[level - 1]
        after, q = normalized_product(before, slot, sign, whisker)
        assert after == end
        route.append((before, after, slot, sign, whisker, q))
        end = before
    return route[::-1]


def forward_edge(backward):
    before, after, slot, sign, whisker, q = backward
    return after, before, slot, -sign, reduce_word(inv(q) + whisker), inv(q)


def stored_operations(ledger):
    result = []
    for step in ledger["steps"]:
        move = step["move"]
        if move == "basis":
            result.append((move, step["basis"], step["inverse_basis"]))
        elif move == "invert":
            result.append((move, step["relator_index"]))
        else:
            result.append((move, step["relator_index"], step["argument"]))
    verify_ledger("E47 original arm", result, ledger["start"], ledger["end"], ledger)
    return result


def replay(start, operations):
    pair = list(start)
    for operation in operations:
        pair = act(pair, operation)
    return pair


def based_hit(mount, source, target, mask, edges):
    live = tuple(source)
    basing = [canonical_data(word)[1] for word in source]
    middle = []
    ledger = []
    for before, after, slot, sign, relative, q in edges:
        donor = 1 - slot
        assert tuple(conjugate(word, a) for word, a in zip(before, basing)) == live
        raw = reduce_word(before[slot] + conjugate(signed(before[donor], sign), relative))
        assert raw == conjugate(after[slot], q)
        whisker = reduce_word(basing[slot] + relative + inv(basing[donor]))
        updated = list(live)
        updated[slot] = reduce_word(live[slot] + conjugate(signed(live[donor], sign), whisker))
        native_slot = HELD if slot == 0 else 1 - HELD
        native_donor = 1 - native_slot
        middle.append(dict(slot=native_slot, sign=sign, relative=relative, normalization=q,
                           whisker=whisker, before=live[::-1], after=updated[::-1]))
        orientation = [("invert", native_donor)] if sign == -1 else []
        ledger.extend(orientation + rebase(native_donor, whisker)
                      + [("right_multiply", native_slot, native_donor)]
                      + rebase(native_donor, inv(whisker)) + orientation)
        assert replay(live[::-1], ledger[-(2 * len(whisker) + 2 * len(orientation) + 1):]) == updated[::-1]
        basing[slot] = reduce_word(basing[slot] + q)
        live = tuple(updated)
        assert tuple(conjugate(word, a) for word, a in zip(after, basing)) == live
    alignment = []
    for logical_slot, (word, sign) in enumerate(zip(target, mask)):
        signed_word = signed(word, sign)
        canon, q = canonical_data(signed_word)
        assert canon == edges[-1][1][logical_slot]
        terminal = reduce_word(basing[logical_slot] + inv(q))
        assert live[logical_slot] == conjugate(signed_word, terminal)
        native_slot = HELD if logical_slot == 0 else 1 - HELD
        alignment.append(dict(slot=native_slot, sign=sign, terminal_conjugator=terminal))
        ledger.extend(rebase(native_slot, inv(terminal)))
        if sign == -1:
            ledger.append(("invert", native_slot))
    assert replay(source[::-1], ledger) == list(target[::-1])
    reverse_middle = list(undo(ledger))
    assert replay(target[::-1], reverse_middle) == list(source[::-1])

    left, right, left_inverse, right_inverse = (
        stored_operations(mount[name]) for name in
        ("left_ledger", "right_ledger", "left_inverse_ledger", "right_inverse_ledger")
    )
    p1 = mount["left_ledger"]["start"]
    p4 = mount["right_ledger"]["start"]
    full_forward = left + ledger + right_inverse
    full_reverse = right + reverse_middle + left_inverse
    assert replay(p1, full_forward) == p4 and replay(p4, full_reverse) == p1
    for sequence in (full_forward, full_reverse):
        assert sum(move == "right_multiply" for move, *_ in sequence) == 10
    return dict(middle=middle, terminal_alignment=alignment, exact_source=p1, exact_target=p4,
                forward_ledger_length=len(full_forward), reverse_ledger_length=len(full_reverse),
                full_replay_products=10)


def main():
    rows = sorted(e11_rows())
    assert len(set(rows)) == 22
    assert Counter(order for order, _, _ in rows) == {"ABAABA": 6, "ABABAB": 8, "BABABA": 8}
    mount, source, target, alphabet, stored = input_data()
    root = tuple(canonical_data(word)[0] for word in source)
    budget = Budget(len(alphabet))
    report = dict(tag=TAG, alphabet=alphabet, stored_factor_whiskers=stored,
                  per_row_prefix_limit=budget.row_limit, rows=[])
    hit = None
    try:
        for order, signs, mask in rows:
            budget.begin_row()
            row_report = dict(order=order, signs=sign_string(signs), mask=sign_string(mask),
                              forward={}, backward={})
            report["rows"].append(row_report)
            signed_target = tuple(signed(word, sign) for word, sign in zip(target, mask))
            end = tuple(canonical_data(word)[0] for word in signed_target)
            moves = list(zip(map(LABELS.index, order), signs))
            backward = [(slot, -sign) for slot, sign in moves[3:][::-1]]
            left, _ = half(root, moves[:3], alphabet, budget, row_report["forward"])
            right, common = half(end, backward, alphabet, budget, row_report["backward"], left[-1])
            budget.check()
            if common is not None:
                prefix = trace(left, moves[:3], common)
                suffix = [forward_edge(edge) for edge in reversed(trace(right, backward, common))]
                hit = dict(midpoint=common, **based_hit(mount, source, target, mask, prefix + suffix))
                budget.check()
                row_report["result"] = "hit"
                break
            row_report["result"] = "disjoint"
            del left, right
    except CapReached as cap:
        report["cap"] = str(cap)
    finally:
        signal.setitimer(signal.ITIMER_REAL, 0)
    report.update(total_visits=budget.total_visits,
                  completed_halves=sum(entry.get(direction, {}).get("complete", False)
                                       for entry in report["rows"] for direction in ("forward", "backward")),
                  elapsed_s=round(monotonic() - budget.started, 5), peak_rss_bytes=rss_bytes())
    if hit is not None:
        report["hit"] = hit
    output = json.dumps(report, separators=(",", ":"), ensure_ascii=True)
    if len(output.encode()) + 1 > 1024**2:
        raise CapReached("saved output")
    print(output)


if __name__ == "__main__":
    signal.signal(signal.SIGALRM, time_cap)
    main()
