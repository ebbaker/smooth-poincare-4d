"""CERT E40: exact planar equations by cutting at a prescribed letter."""

import argparse
from collections import Counter
from functools import lru_cache
from hashlib import sha256
import json
from pathlib import Path
import platform
from time import monotonic

from e38_five_boundaries import (
    ATTEMPT_CAP, HERE, K3, NATIVE, ROW_NAMES, SOURCE, STATE_CAP, TIME_CAP, WORD_CAP,
    Limit, aligned_tags, boundary_state, canonical_word, elementary, equations,
    inverse, positions, read_pinned, reduce_word, verify_product,
)


@lru_cache(maxsize=32768)
def exponent(word):
    return word.count("x") - word.count("X"), word.count("y") - word.count("Y")


def total_exponent(words):
    vectors = tuple(map(exponent, words))
    return sum(vector[0] for vector in vectors), sum(vector[1] for vector in vectors)


def representative(word):
    return canonical_word(word)[0]


def leaf(state):
    return not state or len(state) == 2 and representative(inverse(state[0])) == state[1]


def rest_with_boundary(state, boundary):
    # A negative index identifies the boundary created by the cut.
    return sorted([*state, (boundary, -1)]) if boundary else sorted(state)


class MarkedGraph:
    def __init__(self, started):
        self.started = started
        self.memo = {}
        self.choices = {}
        self.counts = Counter()
        self.cutoff_details = None
        self.first_literal_failure = None

    def check_time(self):
        if monotonic() - self.started >= TIME_CAP:
            raise Limit("time_cap")

    def attempt(self, category, parent, location):
        self.check_time()
        if self.counts["attempts"] == ATTEMPT_CAP:
            self.cutoff_details = {"parent": parent, "blocked_kind": category, "blocked": location}
            raise Limit("attempt_cap")
        self.counts["attempts"] += 1
        self.counts[category] += 1

    def solve(self, state, balanced=False):
        self.check_time()
        if not balanced and total_exponent(state) != (0, 0):
            self.counts["imbalance_rejections"] += 1
            return False
        if len(state) <= 2:
            self.counts["primitive_leaf_checks"] += 1
            return leaf(state)
        if state in self.memo:
            self.counts["memo_hits"] += 1
            result = self.memo[state]
            assert result is not None
            return result
        if len(self.memo) == STATE_CAP:
            self.cutoff_details = {"blocked_new_nontrivial_state": state}
            raise Limit("state_cap")
        self.memo[state] = None

        slots = [positions(word) for word in state]
        totals = {letter: sum(len(slot[letter]) for slot in slots) for letter in "xXyY"}
        _, _, first, p, i = min((totals[letter.swapcase()], len(word), word, p, i)
                               for i, word in enumerate(state) for p, letter in enumerate(word))
        required = first[p].swapcase()
        for j, second in enumerate(state):
            for q in slots[j][required]:
                endpoint = (i, p, j, q)
                self.attempt("endpoint_attempts", state, endpoint)
                if i == j:
                    choice = self.self_cut(state, endpoint)
                else:
                    choice = self.merge(state, endpoint)
                if choice:
                    self.choices[state] = choice
                    self.memo[state] = True
                    return True
        self.memo[state] = False
        return False

    def merge(self, state, endpoint):
        i, p, j, q = endpoint
        first, second = state[i], state[j]
        left = first[p + 1:] + first[:p + 1]
        right = second[q:] + second[:q]
        joined, tail = canonical_word(left + right)
        rest = [(word, index) for index, word in enumerate(state) if index not in (i, j)]
        indices = rest_with_boundary(rest, joined)
        child = tuple(word for word, _ in indices)
        accepted = self.solve(child, balanced=True)
        if not accepted and len(child) <= 2 and self.first_literal_failure is None:
            self.first_literal_failure = {"parent": state, "endpoint": endpoint, "rotations": (left, right),
                                          "merged": joined, "rejected_leaf": child}
        if accepted:
            return ("merge", endpoint, (left, right), joined, tail, indices)
        return None

    def self_cut(self, state, endpoint):
        i, p, _, q = endpoint
        word = state[i]
        rotated = word[p:] + word[:p]
        offset = (q - p) % len(word)
        left, right = rotated[1:offset], rotated[offset + 1:]
        assert left and right
        left_reduced, right_reduced = representative(left), representative(right)
        assert left_reduced and right_reduced
        rest = [(other, j) for j, other in enumerate(state) if i != j]
        full = (1 << len(rest)) - 1
        x, y = exponent(left)
        desired = -x, -y
        for mask in range(1, full):
            self.attempt("subset_attempts", state, (*endpoint, mask))
            before = [entry for j, entry in enumerate(rest) if mask & (1 << j)]
            if total_exponent(word for word, _ in before) != desired:
                self.counts["subset_imbalance_rejections"] += 1
                continue
            after = [entry for j, entry in enumerate(rest) if not mask & (1 << j)]
            sides = rest_with_boundary(before, left_reduced), rest_with_boundary(after, right_reduced)
            children = [tuple(word for word, _ in side) for side in sides]
            # Test both available annulus leaves before descending into a larger child.
            order = sorted(range(2), key=lambda side: len(children[side]))
            if all(self.solve(children[side], balanced=True) for side in order):
                return ("self", endpoint, rotated, left, right, sides)
        return None

    def witness(self, state):
        if not state:
            return [], []
        if len(state) == 2:
            inverse_rep, whisker = canonical_word(inverse(state[0]))
            assert inverse_rep == state[1]
            return [(0, ""), (1, whisker)], []
        choice = self.choices[state]
        kind, endpoint = choice[:2]
        i, p, j, q = endpoint
        if kind == "merge":
            rotations, joined, tail, indices = choice[2:]
            child = tuple(word for word, _ in indices)
            factors, trace = self.witness(child)
            left, right = inverse(state[i][:p + 1]), inverse(state[j][:q])
            lifted = []
            for index, conjugator in factors:
                original = indices[index][1]
                if original == -1:
                    root = conjugator + inverse(tail)
                    lifted.extend(((i, reduce_word(root + left)), (j, reduce_word(root + right))))
                else:
                    lifted.append((original, conjugator))
            if not joined:
                lifted.extend(((i, left), (j, right)))
            step = {"kind": kind, "parent": state, "endpoint": endpoint, "rotations": rotations,
                    "merged": joined, "child": child}
        else:
            rotated, left, right, sides = choice[2:]
            parts, trace = [], []
            for entries, boundary, prefix in zip(sides, (left, right), (rotated[0], "")):
                child = tuple(word for word, _ in entries)
                factors, child_trace = self.witness(child)
                trace.extend(child_trace)
                distinguished = next(k for k, (index, _) in enumerate(factors) if entries[index][1] == -1)
                _, whisker = factors[distinguished]
                _, tail = canonical_word(boundary)
                root = prefix + tail + inverse(whisker)
                others = factors[distinguished + 1:] + factors[:distinguished]
                parts.append([(entries[index][1], reduce_word(root + by)) for index, by in others])
            lifted = [(i, inverse(state[i][:p])), *parts[1], *parts[0]]
            step = {"kind": kind, "parent": state, "endpoint": endpoint, "rotation": rotated,
                    "pieces": (left, right), "marked_children": sides}
        assert verify_product(state, lifted)
        return lifted, [step, *trace]

    def certificate(self, words, state):
        factors, trace = self.witness(state)
        indexed, empty = [], []
        for original, word in enumerate(words):
            rep, tail = canonical_word(word)
            if rep:
                indexed.append((rep, original, tail))
            else:
                empty.append((original, ""))
        indexed.sort()
        assert tuple(rep for rep, _, _ in indexed) == state
        literal = []
        for index, by in factors:
            _, original, tail = indexed[index]
            literal.append((original, reduce_word(by + inverse(tail))))
        literal.extend(empty)
        assert verify_product(words, literal)
        return {"ordered_boundary_indices_and_whiskers": literal, "cut_trace": trace}

    def statistics(self):
        return {"nontrivial_states": len(self.memo), **self.counts}


def controls(started):
    fixtures = (
        ("separating_self_cut", ("xyXY", "Y", "y"), True),
        ("changed_orientation", ("xyXY", "y", "y"), False),
        ("merge_and_empty", ("x", "y", "YX", ""), True),
        ("balanced_negative", ("xyXY",) * 5, False),
    )
    graph = MarkedGraph(started)
    records = []
    for name, words, expected in fixtures:
        state = boundary_state(words)
        result = graph.solve(state)
        assert result == expected
        record = {"fixture": name, "words": words, "state": state, "accepted": result}
        if result:
            record["certificate"] = graph.certificate(words, state)
        if name == "separating_self_cut":
            step, = record["certificate"]["cut_trace"]
            assert step["kind"] == "self" and all(len(side) == 2 for side in step["marked_children"])
        records.append(record)
    return {"rows": records, "counts": graph.statistics()}


def run(progress=False):
    started = monotonic()
    native, _ = elementary(read_pinned("e31_ordered_classical_ledger.json"), NATIVE)
    seed = read_pinned("e23_k3_control_receipt.json")
    assert len(native) == 67 and native[-1] == SOURCE and tuple(seed["seed_input"]) == K3
    control_data = controls(started)
    tags = aligned_tags()
    graph = MarkedGraph(started)
    records, passed = [], []
    cutoff = None
    for length, tag, data in tags:
        if monotonic() - started >= TIME_CAP:
            cutoff = "time_cap"
            break
        data.update(source_total_reduced_length=length, rows=[])
        records.append(data)
        if length is None:
            data["result"] = "word_cap"
            continue
        words_by_row = equations(data["source_update_order"], data["target_update_order"], data["signs"])
        for name, words in zip(ROW_NAMES, words_by_row):
            assert total_exponent(words) == (0, 0)
            state = boundary_state(words)
            row = {"equation": name, "boundary_words": words, "state": state, "before": graph.statistics()}
            data["rows"].append(row)
            try:
                result = graph.solve(state, balanced=True)
            except Limit as error:
                cutoff = str(error)
                data["result"] = row["result"] = "partial"
            else:
                row["result"] = "pass" if result else "fail"
                if result:
                    row["certificate"] = graph.certificate(words, state)
                    passed.append((tag, name))
                else:
                    data["result"] = f"excluded_{name}"
            row["after"] = graph.statistics()
            if progress:
                print(json.dumps({"tag": tag, "row": name, "result": row["result"],
                                  "counts": graph.statistics()}), flush=True)
            if "result" in data:
                break
        if cutoff:
            break
        data.setdefault("result", "both_pass")

    files = [Path(__file__), HERE / "e38_five_boundaries.py", HERE / "e27_e31_replay.py",
             HERE / "e27_ledger_replay.py", HERE / "e32_three_product.py", HERE / "e34_terminal_quotient.py",
             HERE / "e31_ordered_classical_ledger.json", HERE / "e23_k3_control_receipt.json",
             HERE.parent / "research-progress/handoffs/REQUEST_CERT_E40_MARKED_LETTER_20261202.md"]
    return {
        "task": "SP4-CERT-E40", "source": SOURCE, "target": K3,
        "revision": "cf64966eb4d2a835fc98a1dacf6ff0387a61a717 plus signed bridge freeze",
        "bounds": {"nontrivial_states": STATE_CAP, "endpoint_and_subset_attempts": ATTEMPT_CAP,
                   "expanded_word": WORD_CAP, "seconds": TIME_CAP, "tags": 256},
        "ordering": {"tags": "E38 aligned length, then tag", "rows": ROW_NAMES,
                     "letter": "inverse count, circle length, circle word, position, duplicate index",
                     "endpoints": "circle and position order", "subsets": "increasing nonconstant masks"},
        "cutoff": cutoff, "cutoff_details": graph.cutoff_details, "graph_counts": graph.statistics(),
        "results": dict(Counter(record["result"] for record in records)),
        "row_results": dict(Counter(row["result"] for record in records for row in record["rows"])),
        "state_results": dict(Counter("pending" if r is None else "pass" if r else "fail"
                                      for r in graph.memo.values())),
        "unstarted_tags": [entry[1] for entry in tags[len(records):]],
        "pending_states": [state for state, result in graph.memo.items() if result is None],
        "tags_with_passing_equations": passed,
        "tags_with_both_passing_equations": [record["tag"] for record in records if record["result"] == "both_pass"],
        "max_expanded_word_all_alignments": max(max(data["expanded_source_lengths"]) for _, _, data in tags),
        "first_literal_failure": graph.first_literal_failure,
        "controls_separate_graph": control_data,
        "source_hashes": {path.name: sha256(path.read_bytes()).hexdigest() for path in files},
        "execution": {"seconds": round(monotonic() - started, 6), "python": platform.python_version(),
                      "system": platform.system(), "machine": platform.machine()},
        "tags": records,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=HERE / "e40_marked_letter_receipt.json")
    parser.add_argument("--progress", action="store_true")
    args = parser.parse_args()
    receipt = run(args.progress)
    serialized = json.dumps(receipt, separators=(",", ":")) + "\n"
    if len(serialized.encode()) >= 1_048_576 and args.output.resolve().is_relative_to(HERE.parents[2]):
        raise ValueError("Receipt exceeds the trackable size. Use --output with a scratch path.")
    args.output.write_text(serialized)
    print(json.dumps({key: receipt[key] for key in (
        "cutoff", "graph_counts", "results", "row_results", "tags_with_passing_equations",
        "tags_with_both_passing_equations", "execution")}))


if __name__ == "__main__":
    main()
