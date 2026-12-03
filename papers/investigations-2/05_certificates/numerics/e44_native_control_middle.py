"""CERT E44: canonical two-ended midpoint equations for the P4 control."""

import argparse
from collections import Counter
from functools import lru_cache
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import platform
from time import monotonic

from e27_ledger_replay import require_inverse
from e34_terminal_quotient import multiply_relator, orient_and_lift, signed_order
from e38_five_boundaries import aligned_tags, equations, sign
from e40_marked_letter import (
    ATTEMPT_CAP, HERE, K3, NATIVE, SOURCE, STATE_CAP, TIME_CAP, WORD_CAP,
    Limit, MarkedGraph, boundary_state, elementary, inverse, read_pinned,
    reduce_word, total_exponent, verify_product,
)
from e42_native_four import tags as native_tags


IDENTITY = ("x", "y")
TAG_CAP = 354
CANDIDATE_CAP = 350_000
DESCENT_CAP = 48
RESIDUAL_PIN = "42f1ee18e1234d30ade0c449eed6db2ee9e552fe271ef5cecedca2b962f15e1b"
SHEARS = (
    (("xy", "y"), ("xY", "y")), (("xY", "y"), ("xy", "y")),
    (("yx", "y"), ("Yx", "y")), (("Yx", "y"), ("yx", "y")),
    (("x", "yx"), ("x", "yX")), (("x", "yX"), ("x", "yx")),
    (("x", "xy"), ("x", "Xy")), (("x", "Xy"), ("x", "xy")),
)


@lru_cache(maxsize=32768)
def image(word, basis):
    x, y = basis
    letters = {"x": x, "X": inverse(x), "y": y, "Y": inverse(y)}
    return reduce_word("".join(letters[letter] for letter in word))


def substitute(words, basis):
    return tuple(image(word, basis) for word in words)


def size_before_reduction(word, basis):
    return sum(len(basis["xy".index(letter.lower())]) for letter in word)


def invert_list(words):
    return tuple(inverse(word) for word in reversed(words))


def expand_pair(pair, updates):
    factors = [(word,) for word in pair]
    for slot, orientation in updates:
        partner = factors[1 - slot]
        factors[slot] += partner if orientation == 1 else invert_list(partner)
    return factors


def midpoint(source, target, schedule):
    forward = expand_pair(source, schedule[:2])
    backward = expand_pair(target, ((slot, -eps) for slot, eps in reversed(schedule[2:])))
    return tuple((slot, left, right, left + invert_list(right))
                 for slot, (left, right) in enumerate(zip(forward, backward)))


def inputs():
    p = HERE / "e40_marked_letter_receipt.json"
    if sha256(p.read_bytes()).hexdigest() != RESIDUAL_PIN:
        raise ValueError("Unexpected E40 residual source bytes")
    prior = json.loads(p.read_text())
    partial = [record["tag"] for record in prior["tags"] if record["result"] == "partial"]
    residual = set(partial + prior["unstarted_tags"])
    assert partial == [73] and len(residual) == 98
    tags = []
    for tag, schedule, exponents, swap, mask in native_tags():
        target = signed_order(K3, swap, mask)
        matrix, basis, backwards, expanded, source = orient_and_lift(NATIVE, exponents, target)
        tags.append(dict(kind="P1", tag=tag, schedule=schedule, target_swap=swap,
                         target_inversion_mask=mask, target=target, source=source,
                         matrix=matrix, basis=basis, inverse_basis=backwards, expanded_source_lengths=expanded))
    assert len(tags) == 256
    for _, tag, data in aligned_tags():
        if tag not in residual:
            continue
        slot = data["first_slot"]
        order = slice(None, None, -1 if slot else 1)
        schedule = tuple(zip((slot, 1 - slot, slot, 1 - slot), data["signs"]))
        source_update_order = data.get("source_update_order")
        tags.append(dict(kind="E31", tag=tag, schedule=schedule, target_swap=data["target_swap"],
                         target_inversion_mask=data["target_inversion_mask"],
                         source=None if source_update_order is None else source_update_order[order],
                         target=data["target_update_order"][order], matrix=data["matrix"], basis=data["basis"],
                         inverse_basis=data["inverse_basis"], expanded_source_lengths=data["expanded_source_lengths"]))
    assert len(tags) == TAG_CAP and residual == {data["tag"] for data in tags if data["kind"] == "E31"}
    return tags


class Shortening:
    def __init__(self, graph):
        self.graph = graph
        self.counts = Counter()
        self.max_expanded = 0

    def candidate(self, words, basis):
        self.graph.check_time()
        if self.counts["candidates"] == CANDIDATE_CAP:
            raise Limit("nielsen_candidate_cap")
        self.counts["candidates"] += 1
        maximum = max(size_before_reduction(word, basis) for word in words)
        if maximum > WORD_CAP:
            self.counts["word_cap_skips"] += 1
            return None
        self.max_expanded = max(self.max_expanded, maximum)
        transformed = substitute(words, basis)
        return transformed, sum(map(len, boundary_state(transformed)))

    def shortest(self, words, source_lift, source_inverse):
        start = self.candidate(words, IDENTITY)
        if start is None:
            raise Limit("word_cap")
        current, length = start
        total, backwards = IDENTITY, IDENTITY
        moves = []
        # The input is already in target coordinates. Try the inverse source lift once as a whole.
        start_options = () if source_inverse == IDENTITY else ((source_inverse, source_lift),)
        for forward, reverse in start_options:
            alternative = self.candidate(current, forward)
            if alternative and alternative[1] < length:
                current, length = alternative
                total, backwards = forward, reverse
                moves.append(("source_inverse", length))
        while len(moves) < DESCENT_CAP:
            options = []
            for index, (forward, reverse) in enumerate(SHEARS):
                alternative = self.candidate(current, forward)
                if alternative and alternative[1] < length:
                    options.append((alternative[1], index, alternative[0], forward, reverse))
            if not options:
                break
            length, index, current, forward, reverse = min(options)
            total = substitute(total, forward)
            backwards = substitute(reverse, backwards)
            moves.append((index, length))
        else:
            self.counts["descent_cap_rows"] += 1
        require_inverse(total, backwards)
        assert current == substitute(words, total)
        assert words == substitute(current, backwards)
        assert total_exponent(current) == (0, 0)
        assert all(size_before_reduction(word, total) <= WORD_CAP for word in words)
        self.counts["strict_steps"] += len(moves)
        return dict(transformed_words=current, state=boundary_state(current), original_words=words,
                    cyclic_length_before=start[1], cyclic_length_after=length, shortening=total,
                    undo_shortening=backwards, steps=moves)


def prepare(data, shortening):
    if data["source"] is None:
        return {**data, "row_plans": (), "priority": (True, 0, 0, data["tag"])}
    raw = midpoint(data["source"], data["target"], data["schedule"])
    shapes = [(len(left), len(right)) for _, left, right, _ in raw]
    if tuple(slot for slot, _ in data["schedule"]) == (0, 1, 1, 0):
        assert sorted(shapes) == [(2, 2), (3, 3)]
    else:
        assert sorted(tuple(sorted(shape)) for shape in shapes) == [(2, 3), (2, 3)]
        first = data["schedule"][0][0]
        order = slice(None, None, -1 if first else 1)
        old = equations(data["source"][order], data["target"][order], tuple(eps for _, eps in data["schedule"]))
        assert old and sorted(map(boundary_state, old)) == sorted(boundary_state(row[-1]) for row in raw)
    plans = []
    for slot, left, right, words in raw:
        assert total_exponent(words) == (0, 0)
        prepared = shortening.shortest(words, data["basis"], data["inverse_basis"])
        plans.append({**prepared, "slot": slot, "forward_factors": left, "backward_factors": right})
    plans.sort(key=lambda row: (row["cyclic_length_after"], len(row["state"]), row["slot"]))
    key = (False, sum(row["cyclic_length_after"] for row in plans), plans[0]["cyclic_length_after"], data["tag"])
    return {**data, "row_plans": plans, "priority": key}


def verify_inverse_witness(graph, row):
    shortened = graph.certificate(row["transformed_words"], row["state"])
    inverse_basis = row["undo_shortening"]
    restored = [(index, image(by, inverse_basis))
                for index, by in shortened["ordered_boundary_indices_and_whiskers"]]
    assert verify_product(row["original_words"], restored)
    return {"shortened": shortened, "original_boundary_indices_and_whiskers": restored}


def controls(graph, shortening):
    rows = []
    scramble, unscramble = ("xyyy", "y"), ("xYYY", "y")
    require_inverse(scramble, unscramble)
    # These are native starting relators with exact terminal fixtures from each update shape.
    for shape in ((0, 1, 1, 0), (0, 1, 0, 1)):
        schedule = tuple(zip(shape, (-1, 1, -1, 1)))
        whiskers = ("xy", "Yx", "yx", "xY")
        live = [NATIVE]
        for (slot, eps), whisker in zip(schedule, whiskers):
            live.append(multiply_relator(live[-1], slot, eps, whisker))
        # Exact route supplies the fixture; the row engine verifies the oriented identities independently.
        for slot, left, right, words in midpoint(live[0], live[-1], schedule):
            row = shortening.shortest(substitute(words, scramble), scramble, unscramble)
            assert graph.solve(row["state"])
            witness = verify_inverse_witness(graph, row)
            native_whiskers = [(index, image(by, unscramble))
                               for index, by in witness["original_boundary_indices_and_whiskers"]]
            assert verify_product(words, native_whiskers)
            row.update(slot=slot, forward_factors=left, backward_factors=right,
                       witness=witness, native_row=words, native_whiskers=native_whiskers)
            rows.append(row)
    assert any(row["steps"] for row in rows)
    u = "xyXY"
    negative = substitute(("xxyXXY", inverse(u), u), scramble)
    rejected = shortening.shortest(negative, IDENTITY, IDENTITY)
    assert rejected["steps"] and not graph.solve(rejected["state"])
    return {"accepted_rows": rows, "negative_row_after_substitution": rejected,
            "graph_counts": graph.statistics(), "shortening_counts": dict(shortening.counts)}


def run(progress=False):
    started = monotonic()
    native, _ = elementary(read_pinned("e31_ordered_classical_ledger.json"), NATIVE)
    seed = read_pinned("e23_k3_control_receipt.json")
    assert native[-1] == SOURCE and len(native) == 67 and tuple(seed["seed_input"]) == K3
    graph = MarkedGraph(started)
    shortening = Shortening(graph)
    control_data = controls(graph, shortening)
    control_data["first_literal_failure"] = graph.first_literal_failure
    graph.first_literal_failure = None
    raw = inputs()
    prepared, preparation_cutoff = [], None
    for data in raw:
        try:
            prepared.append(prepare(data, shortening))
        except Limit as error:
            preparation_cutoff = str(error)
            break
    prepared.sort(key=lambda data: (data["kind"] != "P1", data["priority"]))
    records, passes = [], []
    cutoff = preparation_cutoff
    for data in (() if preparation_cutoff else prepared):
        try:
            graph.check_time()
        except Limit as error:
            cutoff = str(error)
            break
        data["rows"] = []
        records.append(data)
        if not data["row_plans"]:
            data["result"] = "word_cap"
            continue
        for plan in data["row_plans"]:
            row = {"slot": plan["slot"], "before": graph.statistics()}
            data["rows"].append(row)
            try:
                accepted = graph.solve(plan["state"], balanced=True)
            except Limit as error:
                cutoff = str(error)
                data["result"] = row["result"] = "partial"
            else:
                row["result"] = "pass" if accepted else "fail"
                if accepted:
                    row["certificate"] = verify_inverse_witness(graph, plan)
                    passes.append((data["kind"], data["tag"], plan["slot"]))
                else:
                    data["result"] = "excluded"
            row["after"] = graph.statistics()
            if progress:
                print(json.dumps({"kind": data["kind"], "tag": data["tag"], "slot": row["slot"],
                                  "result": row["result"], "counts": graph.statistics()}), flush=True)
            if "result" in data:
                break
        if cutoff:
            break
        data.setdefault("result", "both_pass")
    visited = {(data["kind"], data["tag"]) for data in records}
    ordered = prepared if not preparation_cutoff else raw
    counts = {kind: dict(Counter(data["result"] for data in records if data["kind"] == kind))
              for kind in ("P1", "E31")}
    files = [Path(__file__), HERE / "e40_marked_letter.py", HERE / "e40_marked_letter_receipt.json",
             HERE / "e38_five_boundaries.py", HERE / "e42_native_four.py", HERE / "e27_ledger_replay.py",
             HERE / "e27_e31_replay.py", HERE / "e32_three_product.py", HERE / "e34_terminal_quotient.py",
             HERE / "e31_ordered_classical_ledger.json", HERE / "e23_k3_control_receipt.json",
             HERE.parent / "research-progress/handoffs/REQUEST_CERT_E44_NATIVE_CONTROL_MIDDLE_20261202.md"]
    return {"task": "SP4-CERT-E44", "source_revision": "cf64966eb4d2a835fc98a1dacf6ff0387a61a717 plus signed-bridge returns",
            "sources": {"P1": NATIVE, "E31": SOURCE}, "target": K3,
            "bounds": {"tags": TAG_CAP, "nontrivial_states": STATE_CAP, "endpoint_and_subset_attempts": ATTEMPT_CAP,
                       "expanded_word": WORD_CAP, "seconds": TIME_CAP, "root_nielsen_candidates": CANDIDATE_CAP,
                       "strict_steps_per_row": DESCENT_CAP, "optional_quotient_placements": 300_000},
            "optional_quotient": {"used": False, "placements": 0},
            "ordering": {"tags": "class, total shortened cyclic length, cheapest shortened row length, tag",
                         "rows": "shortened cyclic length, nonempty boundary count, slot",
                         "descent": "identity, inverse source lift, then best strict standard shear with fixed-index tie"},
            "cutoff": cutoff, "cutoff_details": graph.cutoff_details, "preparation_cutoff": preparation_cutoff,
            "prepared_count": len(prepared), "results_by_class": counts,
            "row_results": dict(Counter(row["result"] for data in records for row in data["rows"])),
            "state_results": dict(Counter("pending" if r is None else "pass" if r else "fail"
                                          for r in graph.memo.values())),
            "graph_counts_including_controls": graph.statistics(), "shortening_counts_including_controls": dict(shortening.counts),
            "max_expanded_nielsen_word": shortening.max_expanded,
            "max_expanded_source_fit": max(max(data["expanded_source_lengths"]) for data in raw),
            "first_literal_failure": graph.first_literal_failure,
            "pending_states": [state for state, result in graph.memo.items() if result is None],
            "single_row_passes": passes, "both_pass": [(data["kind"], data["tag"])
                                                       for data in records if data["result"] == "both_pass"],
            "unstarted_tags": [(data["kind"], data["tag"]) for data in ordered if (data["kind"], data["tag"]) not in visited],
            "controls": control_data, "tags": records,
            "source_hashes": {path.name: sha256(path.read_bytes()).hexdigest() for path in files},
            "execution": {"seconds": round(monotonic() - started, 6), "python": platform.python_version(),
                          "system": platform.system(), "machine": platform.machine()}}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=HERE / "e44_native_control_middle_receipt.json")
    parser.add_argument("--progress", action="store_true")
    args = parser.parse_args()
    receipt = run(args.progress)
    serialized = json.dumps(receipt, separators=(",", ":")) + "\n"
    if len(serialized.encode()) >= 1_048_576 and args.output.resolve().is_relative_to(HERE.parents[2]):
        raise ValueError("Receipt exceeds the trackable size. Use --output with a scratch path.")
    args.output.write_text(serialized)
    print(json.dumps({key: receipt[key] for key in (
        "cutoff", "results_by_class", "row_results", "graph_counts_including_controls",
        "shortening_counts_including_controls", "single_row_passes", "both_pass", "execution")}))


if __name__ == "__main__":
    main()
