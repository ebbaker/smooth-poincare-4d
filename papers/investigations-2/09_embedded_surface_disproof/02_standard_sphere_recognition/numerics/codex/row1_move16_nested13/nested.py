"""SSR-E03bv. Four prescribed nested births and eight corner-13 passages."""

import argparse
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import runpy
from time import monotonic


HERE = Path(__file__).resolve().parent
REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE16_NESTED_13_20261130.md"
INPUTS = {REQUEST: "c6e008ca8c774aa7dd4c09e66b922960343da1f718ce2077fd23af8cddabdf71"}
BASE = HERE.parent
for name, digest in INPUTS.items():
    assert sha256((BASE / name).read_bytes()).hexdigest() == digest
SWEEP = runpy.run_path(str(BASE / "row1_move16_corner13/sweep.py"))
P, raw = SWEEP["P"], SWEEP["raw"]
initial = SWEEP["initial"]
neighborhood, fixed_ops, births, advance, transition, encode, decode = (
    SWEEP[key] for key in ("neighborhood", "fixed_ops", "births", "advance", "transition", "encode", "decode")
)
VISITS = (60, 20, 3, 43, 72, 73, 76, 78)
LIMITS = {"trials": 1_500, "seconds": 30, "operations": 13}


def replay(operations):
    word = SWEEP["replay"](operations)
    source = Path(__file__).read_bytes()
    return word | {
        "task": "SSR-E03bv",
        "source_sha256": sha256(source).hexdigest(),
        "input_sha256": word["input_sha256"] | INPUTS | {
            "row1_move16_corner13/sweep.py": sha256((BASE / "row1_move16_corner13/sweep.py").read_bytes()).hexdigest(),
        },
    }


def search():
    started = monotonic()
    counters = Counter()
    cutoffs, rejects = [], []
    best_word, best_level = (), 0
    deepest_trials = {}

    def trial(kind):
        if counters["total"] >= LIMITS["trials"]:
            cutoffs.append("trial charts")
        if monotonic() - started >= LIMITS["seconds"]:
            cutoffs.append("time")
        if cutoffs:
            return False
        counters["total"] += 1
        counters[kind] += 1
        return True

    def candidates(state, area, visit, newborn):
        for operation in fixed_ops(state, area[1]):
            kind, face = operation
            local = {d // 4 for d in face}
            if kind == "III" and {13, visit} <= local and (not newborn or bool(local & newborn)):
                yield operation

    def step(state, path, level):
        nonlocal best_word, best_level
        if level > best_level:
            best_word, best_level = path, level
        area = neighborhood(state[0])
        if level == len(VISITS):
            if not trial("literal"):
                return None
            candidate = path + (("pure", raw.normalize_triangle(P["corner"])),)
            try:
                if P["literal"](state, area):
                    assert len(candidate) == LIMITS["operations"]
                    replay(candidate)
                    return candidate
                reason = "literal support or receiving feet"
            except (AssertionError, ValueError) as error:
                reason = f"{type(error).__name__}: {error}"
            rejects.append({"word": encode(candidate), "reason": reason, "rim": area[0]})
            return None
        visit = VISITS[level]
        twins, arrows = state[0]
        assert twins[P["corner"][0]] // 4 == visit
        local_tally = deepest_trials.setdefault(str(visit), Counter())
        if level < 4:
            short = raw.side(twins, P["corner"][1], P["bases"])[0]
            for birth in births(state, (area[0], area[1], [])):
                over, under, *new = birth[1]
                if abs(arrows[over]) < 3 or under not in short:
                    continue
                if not trial("birth"):
                    break
                local_tally["birth_trials"] += 1
                intermediate = advance(state, birth)
                if intermediate is None:
                    continue
                birth_area = neighborhood(intermediate[0])
                newborn = {d // 4 for d in new}
                for op in candidates(intermediate, birth_area, visit, newborn):
                    if not trial("corner III"):
                        return None
                    local_tally["corner_III_trials"] += 1
                    target = advance(intermediate, op)
                    if target is not None and neighborhood(target[0])[0][0] == area[0][0] - 1:
                        local_tally["legal_advance"] += 1
                        completed = step(target, path + (birth, op), level + 1)
                        if completed is not None or cutoffs:
                            return completed
        else:
            for op in candidates(state, area, visit, set()):
                if not trial("unassisted corner III"):
                    return None
                local_tally["corner_III_trials"] += 1
                target = advance(state, op)
                if target is not None and neighborhood(target[0])[0][0] == area[0][0] - 1:
                    local_tally["legal_advance"] += 1
                    completed = step(target, path + (op,), level + 1)
                    if completed is not None or cutoffs:
                        return completed
        return None

    solution = step(initial, (), 0)
    selected = solution if solution is not None else best_word
    replay(selected)
    return {
        "task": "SSR-E03bv", "success": solution is not None,
        "limits": LIMITS, "elapsed_seconds": round(monotonic() - started, 6),
        "trial_counts": counters, "trial_counts_by_visit": deepest_trials, "cutoffs": cutoffs,
        "visits_in_order": VISITS, "deepest_corner_passage": best_level,
        "first_missing_visit": VISITS[best_level] if best_level < len(VISITS) else None,
        "rejected_literal_completions": rejects, "selected": encode(selected),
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
