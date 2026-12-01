"""SSR-E03br. A bounded sweep at corner 13 of saved move 16."""

from collections import Counter
from hashlib import sha256
from heapq import heappop, heappush
from itertools import count
import argparse
import json
from pathlib import Path
import runpy
from time import monotonic


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
ENDPOINT = "row1_move16_preparation/word.json"
REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE16_CORNERS_20261130.md"
INPUTS = {
    ENDPOINT: "9a9e7f56f285243fa221401510a77209c2fabb1ca3344a0b9338062e93443a60",
    "row1_move16_prefix_check/receipt.json": "9493dd08b50483c29aa09455e4168f984b3a0853c35ad6290385e4263829abce",
    "row1_move16_rim_audit/receipt.json": "2ce82c5485c55c7d9a78d1c2a55bee6f121ab4fa8126c693cab740f90aac8f97",
    REQUEST: "786fe29a770eb8a080c4de363455d551731e4ddd2236e151660f04386cc5ab9b",
    "row1_move16_preparation/prepare.py": "80917357f0cb997ea49e2457797aa2b4fe5b6b1f11bae881da2616517ef00484",
}
LIMITS = {"births": 12, "operations": 45, "trial_charts": 60_000, "seconds": 180}
CORNER = 13


def checked_input(name):
    data = (BASE / name).read_bytes()
    assert sha256(data).hexdigest() == INPUTS[name], name
    return data


for filename in INPUTS:
    checked_input(filename)
P = runpy.run_path(str(BASE / "row1_move16_preparation/prepare.py"))
raw, M = P["raw"], P["M"]
neighborhood, fixed_ops, births, advance, transition, encode, decode, show, pack = (
    P[key] for key in ("neighborhood", "fixed_ops", "births", "advance", "transition", "encode", "decode", "show", "pack")
)
source = json.loads(checked_input(ENDPOINT))["endpoint"]
initial = M["parse"](source["endpoint_raw"]), tuple(pack(mark["dart_raw"]) for mark in source["marks"])
assert initial[0] == M["parse"](source["endpoint_raw"])
assert P["inventory"](initial) == source["marks"]
assert P["receiving"](initial) and raw.pure_key(*initial[0], P["bases"]) == P["pure_key"]
assert neighborhood(initial[0])[0] == (9, 1, 1)


def replay(ops):
    state = initial
    steps = []
    for op in ops:
        kind, support = op
        area = neighborhood(state[0])
        inside, outside = area[1:]
        in_scope = inside + outside
        if kind == "birth":
            assert op in births(state, area)
            face, = [f for f in in_scope if all(d in f for d in support[:2])]
        else:
            face, = [f for f in in_scope if M["cycle"](support) == f]
            if kind == "pure":
                assert P["literal"](state, area) == op
            else:
                assert op in fixed_ops(state, [face])
        child = advance(state, op)
        assert child is not None
        moved = []
        for name, d, e in zip(P["names"], state[1], child[1], strict=True):
            before = show(d), show(state[0][0][d])
            after = show(e), show(child[0][0][e])
            if before != after:
                moved.append({"name": name, "before": before, "after": after})
        steps.append({
            "move": encode([op])[0], "face": list(map(show, face)),
            "region": "interior" if face in inside else "whole-edge exterior collar",
            "incoming_rim": area[0], "outgoing_rim": None if kind == "pure" else neighborhood(child[0])[0],
            "crossings_after": len(child[0][0]) // 4, "inverse": P["inverse_step"](state, child, op),
            "transported_names": moved,
        })
        state = child
    final = bool(ops and ops[-1][0] == "pure")
    return {
        "task": "SSR-E03br", "date": "2026-11-30", "timezone": "America/New_York",
        "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
        "request_baseline": "fa997b9bb68c", "input_sha256": INPUTS | P["FROZEN"],
        "source_sha256": sha256(Path(__file__).read_bytes()).hexdigest(),
        "steps": steps, "endpoint": P["summary"](state, final),
        "retained_reference": P["origin"]["lower_attaching_intervals"],
        "joint_crossings": len(state[0][0]) // 4, "matched_pure_darts": 48, "matched_pure_arrows": 2,
    }


def search():
    started = monotonic()
    counters, cutoffs, rejected = Counter(), set(), []
    serial = count()
    queue, reached = [], {}
    best = None
    completion = None

    def enqueue(state, word, used_births, area):
        nonlocal best
        rim = area[0]
        score = (rim[0], sum(rim), used_births, len(word))
        key = P["state_key"](state)
        cost = (used_births, len(word))
        costs = reached.setdefault(key, [])
        if any(a <= cost[0] and b <= cost[1] for a, b in costs):
            counters["dominated_states"] += 1
            return
        costs[:] = [(a, b) for a, b in costs if a < cost[0] or b < cost[1]]
        costs.append(cost)
        if best is None or score < best[0]:
            best = (score, word, rim)
        heappush(queue, (score, next(serial), state, word, area))

    def trial():
        if counters["trial_charts"] >= LIMITS["trial_charts"]:
            cutoffs.add("trial charts")
        if monotonic() - started >= LIMITS["seconds"]:
            cutoffs.add("time")
        if cutoffs:
            return False
        counters["trial_charts"] += 1
        return True

    enqueue(initial, (), 0, neighborhood(initial[0]))
    while queue and not cutoffs:
        (_, _, used_births, _), _, chart, word, area = heappop(queue)
        counters["expanded_states"] += 1
        rim, inside, outside = area
        if rim == (1, 1, 1) and M["cycle"](P["corner"]) in inside:
            if not trial():
                break
            op = ("pure", raw.normalize_triangle(P["corner"]))
            candidate = word + (op,)
            try:
                if len(candidate) <= LIMITS["operations"] and P["literal"](chart, area):
                    replay(candidate)
                    completion = candidate
                    break
                failure = "saved receiving-edge or operation-count check"
            except (AssertionError, ValueError) as error:
                failure = f"literal or inverse replay check: {type(error).__name__}: {error}"
            rejected.append({"reason": failure, "word": encode(candidate)})
        if len(word) >= LIMITS["operations"] - 1:
            counters["operation_limit_states"] += 1
            continue
        for op in fixed_ops(chart, inside + outside):
            if not trial():
                break
            counters["existing_moves"] += 1
            child = advance(chart, op)
            if child is not None:
                enqueue(child, word + (op,), used_births, neighborhood(child[0]))
        if used_births == LIMITS["births"] or len(word) >= LIMITS["operations"] - 2:
            counters["birth_limit_or_insufficient_operations"] += 1
            continue
        for birth in births(chart, area):
            if not trial():
                break
            counters["birth_trials"] += 1
            child = transition(chart, birth)
            birth_area = neighborhood(child[0])
            fresh = {d // 4 for d in birth[1][2:]}
            for op in fixed_ops(child, birth_area[1] + birth_area[2]):
                local = {d // 4 for d in op[1]}
                if op[0] != "III" or CORNER not in local or not (fresh & local):
                    continue
                if not trial():
                    break
                counters["immediate_corner_trials"] += 1
                swept = transition(child, op)
                target_area = neighborhood(swept[0])
                if target_area[0][0] >= rim[0]:
                    continue
                assert raw.pure_key(*child[0], P["bases"]) == P["pure_key"]
                if not P["receiving"](child) or not P["receiving"](swept):
                    counters["marked_receiving_rejections"] += 1
                    continue
                P["inventory"](child)
                P["inventory"](swept)
                counters["accepted_sweep_transitions"] += 1
                enqueue(swept, word + (birth, op), used_births + 1, target_area)
    selected = completion if completion is not None else best[1]
    word = replay(selected)
    return {
        "task": "SSR-E03br", "success": completion is not None, "limits": LIMITS,
        "ordering": "shortest original long side, smallest total rim, fewest births, fewest moves, offer order",
        "scope": "all supported existing mixed moves; births followed immediately by a corner-13 III decreasing the original long side",
        "elapsed_seconds": round(monotonic() - started, 6),
        "counters": counters, "cutoffs": sorted(cutoffs), "unprocessed_states": len(queue),
        "best_rim": [1, 1, 1] if completion is not None else best[2],
        "rejected_literals": rejected, "selected": encode(selected),
        "endpoint_stage_index": word["endpoint"]["stage_index"],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--replay", type=Path)
    args = parser.parse_args()
    if args.replay:
        ops = decode(json.loads(args.replay.read_bytes())["selected"])
        print(json.dumps(replay(ops), indent=2))
    else:
        print(json.dumps(search(), indent=2))
