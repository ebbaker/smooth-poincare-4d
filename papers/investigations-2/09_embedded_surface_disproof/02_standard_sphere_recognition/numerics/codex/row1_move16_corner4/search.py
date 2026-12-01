"""SSR-E03bs fixed corner-4 preparation of the signed #75 row-1 diagram."""

import argparse
from collections import Counter
from hashlib import sha256
from heapq import heappop, heappush
from itertools import count
import json
from pathlib import Path
import runpy
from sys import stderr
from time import monotonic


BASE = Path(__file__).resolve().parent.parent
INPUT_SHA256 = {
    "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE16_CORNERS_20261130.md":
        "786fe29a770eb8a080c4de363455d551731e4ddd2236e151660f04386cc5ab9b",
    "row1_move16_preparation/prepare.py":
        "80917357f0cb997ea49e2457797aa2b4fe5b6b1f11bae881da2616517ef00484",
    "row1_move16_preparation/word.json":
        "9a9e7f56f285243fa221401510a77209c2fabb1ca3344a0b9338062e93443a60",
    "row1_move16_prefix_check/receipt.json":
        "9493dd08b50483c29aa09455e4168f984b3a0853c35ad6290385e4263829abce",
    "row1_move16_rim_audit/receipt.json":
        "2ce82c5485c55c7d9a78d1c2a55bee6f121ab4fa8126c693cab740f90aac8f97",
}
for path, digest in INPUT_SHA256.items():
    assert sha256((BASE / path).read_bytes()).hexdigest() == digest
P = runpy.run_path(str(BASE / "row1_move16_preparation/prepare.py"))
M, raw = P["M"], P["raw"]
encode, decode, pack, show = (P[key] for key in ("encode", "decode", "pack", "show"))
neighborhood, fixed_ops, birth_ops = (P[key] for key in ("neighborhood", "fixed_ops", "births"))
advance, transition, receiving = (P[key] for key in ("advance", "transition", "receiving"))
SOURCE = json.loads((BASE / "row1_move16_preparation/word.json").read_bytes())
ENDPOINT = SOURCE["endpoint"]
CAPS = {"births": 12, "operations": 45, "trial_charts": 60_000, "seconds": 180}
START = (M["parse"](ENDPOINT["endpoint_raw"]), tuple(pack(row["dart_raw"]) for row in ENDPOINT["marks"]))


def vertices(op):
    return {d // 4 for d in op[1]}


def spectator_below_short(chart, op):
    assert 4 in vertices(op)
    arrows = chart[1]
    (base,) = [4 * c for c in vertices(op) - {4} if 1 in (abs(arrows[4 * c]), abs(arrows[4 * c + 1]))]
    assert max(abs(arrows[base]), abs(arrows[base + 1])) > 2
    return abs(arrows[base]) > 2


def chart_key(state):
    (twins, arrows), darts = state
    return (tuple((twins[d], arrows[d]) for d in sorted(twins)), darts)


def origin_check():
    assert receiving(START)
    assert P["summary"](START) == {k: ENDPOINT[k] for k in P["summary"](START)}
    assert neighborhood(START[0])[0] == (9, 1, 1)
    assert P["inventory"](START) == ENDPOINT["marks"]


def search(fast_sweep=False):
    started = monotonic()
    stats = Counter()
    frontier = []
    serial = count()
    visited = set()
    best = None
    rejected = []
    limits = set()

    def paused():
        if stats["trial_charts"] >= CAPS["trial_charts"]:
            limits.add("trial_charts")
        if monotonic() - started > CAPS["seconds"]:
            limits.add("seconds")
        return bool(limits)

    def offer(state, ops, births, rim):
        score = (rim[0], sum(rim), births, len(ops))
        heappush(frontier, (*score, next(serial), state, ops, rim))

    def launch(state, op):
        if paused():
            return None
        stats["trial_charts"] += 1
        stats["trial_" + op[0]] += 1
        return advance(state, op)

    offer(START, (), 0, (9, 1, 1))
    while frontier and not paused():
        long, rim_sum, births, length, _, state, ops, rim = heappop(frontier)
        signature = chart_key(state)
        if signature in visited:
            continue
        visited.add(signature)
        stats["expanded_charts"] += 1
        if best is None or (long, rim_sum, births, length) < best[0]:
            best = ((long, rim_sum, births, length), ops, rim)
            print(f"best {rim}, {births} births, {length} operations, {stats['trial_charts']} trials",
                  file=stderr, flush=True)
        area = neighborhood(state[0])
        if rim == (1, 1, 1):
            pure_op = ("pure", raw.normalize_triangle(P["corner"]))
            assert M["cycle"](P["corner"]) in area[1]
            if length < CAPS["operations"]:
                final = launch(state, pure_op)
                if final is not None:
                    return dict(success=True, cutoffs=[], counters=stats, best_rim=rim, selected=encode(ops+(pure_op,)),
                                elapsed_seconds=round(monotonic()-started, 3), fast_sweep=fast_sweep,
                                rejected_literal_completions=rejected, frontier_remaining=len(frontier))
                rejected.append({"selected": encode(ops), "reason": "final receiving edge rejected"})
        if length >= CAPS["operations"]:
            stats["operation_cap"] += 1
            continue

        for op in fixed_ops(state, area[1]+area[2]):
            if op[0] == "III" and 13 in vertices(op):
                continue
            if child := launch(state, op):
                expect = neighborhood(child[0])[0]
                if fast_sweep and op[0] == "III" and expect[0] > long:
                    continue
                offer(child, ops+(op,), births, expect)
        if births >= CAPS["births"] or length + 2 > CAPS["operations"]:
            continue
        for birth in birth_ops(state, area):
            if paused():
                break
            stats["trial_charts"] += 1
            stats["trial_birth"] += 1
            born = transition(state, birth)
            exposed = neighborhood(born[0])
            fresh = {d // 4 for d in birth[1][2:]}
            exposed_ops = [op for op in fixed_ops(born, exposed[1]+exposed[2])
                           if op[0] == "III" and vertices(op) & fresh and 13 not in vertices(op)]
            if long > 1 or fast_sweep:
                exposed_ops = [op for op in exposed_ops if 4 in vertices(op) and spectator_below_short(born[0], op)]
            if not exposed_ops:
                continue
            assert receiving(born) and raw.pure_key(*born[0], P["bases"]) == P["pure_key"]
            P["inventory"](born)
            for op in exposed_ops:
                child = launch(born, op)
                if child is None:
                    continue
                expect = neighborhood(child[0])[0]
                if long > 1 and expect[0] >= long:
                    continue
                if long == 1 and (expect[0] > long or fast_sweep and sum(expect) >= rim_sum):
                    continue
                offer(child, ops+(birth,op), births+1, expect)
    return dict(success=False, cutoffs=sorted(limits), counters=stats, best_rim=best[2], selected=encode(best[1]),
                elapsed_seconds=round(monotonic()-started, 3), fast_sweep=fast_sweep,
                rejected_literal_completions=rejected, frontier_remaining=len(frontier))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--fast-sweep", action="store_true")
    args = parser.parse_args()
    origin_check()
    result = search(args.fast_sweep)
    print(json.dumps(dict(packet="SSR-E03bs", input_sha256=INPUT_SHA256, limits=CAPS, **result), indent=2))
