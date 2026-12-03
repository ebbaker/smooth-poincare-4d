"""CERT E38: exact planar gluing tests at the two alternating four-product seams."""

import argparse
from collections import Counter
from functools import lru_cache
from hashlib import sha256
from itertools import combinations, product
import json
from pathlib import Path
import platform
from time import monotonic

from e27_e31_replay import elementary, reduce_word
from e27_ledger_replay import exponent_matrix, inverse
from e34_terminal_quotient import (
    HERE, K3, NATIVE, SOURCE, WORD_CAP, invert_matrix, orient_and_lift, read_pinned, signed_order,
)


STATE_CAP = 100_000
ATTEMPT_CAP = 1_000_000
TIME_CAP = 600
ROW_NAMES = ("K", "H")


def sign(word, orientation):
    return word if orientation == 1 else inverse(word)


def equations(source, target, signs):
    A, B = source
    C, D = target
    a, b, c, d = signs
    return ((B, sign(A, b), sign(B, a * b), inverse(D), sign(C, d)),
            (A, sign(B, a), inverse(C), sign(D, c), sign(C, -d * c)))


@lru_cache(maxsize=32_768)
def canonical_word(word):
    """Return v,g with v oriented cyclic canonical and word = g v g^-1."""
    word = reduce_word(word)
    cut = 0
    while 2 * cut + 1 < len(word) and word[cut] == word[-1 - cut].swapcase():
        cut += 1
    core = word[cut:len(word) - cut]
    if not core:
        return "", ""
    first = min(core)
    representative, shift = min((core[i:] + core[:i], i) for i, char in enumerate(core) if char == first)
    return representative, word[:cut] + core[:shift]


def boundary_state(words):
    return tuple(sorted(rep for word in words if (rep := canonical_word(word)[0])))


@lru_cache(maxsize=16_384)
def positions(word):
    return {letter: tuple(i for i, char in enumerate(word) if char == letter) for letter in "xXyY"}


class Limit(Exception):
    """A frozen resource cap stopped a row before its verdict."""


class GluingGraph:
    def __init__(self, started):
        self.started = started
        self.memo = {}
        self.attempts = 0
        self.cache_calls = 0
        self.choices = {}
        self.cutoff_details = None

    def check_time(self):
        if monotonic() - self.started >= TIME_CAP:
            raise Limit("time_cap")

    def solve(self, state):
        self.check_time()
        if state in self.memo:
            self.cache_calls += 1
            result = self.memo[state]
            assert result is not None  # Each gluing strictly reduces the number of boundaries.
            return result
        if len(self.memo) == STATE_CAP:
            self.cutoff_details = {"blocked_new_state": state}
            raise Limit("state_cap")
        self.memo[state] = None
        count = len(state)
        if count <= 2:
            result = count == 0 or count == 2 and canonical_word(inverse(state[0]))[0] == state[1]
            self.memo[state] = result
            return result

        for i, j in combinations(range(count), 2):
            first, second = state[i], state[j]
            rest = tuple(word for k, word in enumerate(state) if k not in (i, j))
            second_positions = positions(second)
            for p, letter in enumerate(first):
                for q in second_positions[letter.swapcase()]:
                    self.check_time()
                    if self.attempts == ATTEMPT_CAP:
                        self.cutoff_details = {"parent_state": state, "blocked_arc": (i, j, p, q)}
                        raise Limit("attempt_cap")
                    self.attempts += 1
                    # Rotate and concatenate, omitting the designated cancelling pair at the join.
                    merged = first[p + 1:] + first[:p] + second[q + 1:] + second[:q]
                    joined = canonical_word(merged)[0]
                    children = tuple(sorted((*rest, joined))) if joined else rest
                    if self.solve(children):
                        self.choices[state] = (i, j, p, q, children)
                        self.memo[state] = True
                        return True
        self.memo[state] = False
        return False

    def witness(self, state):
        assert self.memo[state] is True
        if not state:
            return [], []
        if len(state) == 2:
            representative, whisker = canonical_word(inverse(state[0]))
            assert representative == state[1]
            return [(0, ""), (1, whisker)], []
        i, j, p, q, child = self.choices[state]
        first, second = state[i], state[j]
        prefix_left, prefix_right = first[:p + 1], second[:q]
        left, right = first[p + 1:] + prefix_left, second[q:] + prefix_right
        merged, base = canonical_word(left + right)
        indices = [(word, k) for k, word in enumerate(state) if k not in (i, j)]
        if merged:
            indices.append((merged, -1))
        indices.sort(key=lambda entry: entry[0])
        assert tuple(word for word, _ in indices) == child
        child_whiskers, child_trace = self.witness(child)
        lifted = []
        for index, conjugator in child_whiskers:
            original = indices[index][1]
            if original == -1:
                rebased = conjugator + inverse(base)
                lifted.append((i, reduce_word(rebased + inverse(prefix_left))))
                lifted.append((j, reduce_word(rebased + inverse(prefix_right))))
            else:
                lifted.append((original, conjugator))
        if not merged:
            lifted.extend(((i, inverse(prefix_left)), (j, inverse(prefix_right))))
        assert verify_product(state, lifted)
        trace = {"parent": state, "positions": (i, j, p, q), "rotations": (left, right),
                 "merged": merged, "child": child}
        return lifted, [trace, *child_trace]

    def certificate(self, words, state):
        whiskers, trace = self.witness(state)
        representatives, empty = [], []
        for index, word in enumerate(words):
            representative, tail = canonical_word(word)
            if representative:
                representatives.append((representative, index, tail))
            else:
                empty.append((index, ""))
        representatives.sort()
        assert tuple(word for word, _, _ in representatives) == state
        literal_whiskers = []
        for index, conjugator in whiskers:
            _, original, tail = representatives[index]
            literal_whiskers.append((original, reduce_word(conjugator + inverse(tail))))
        literal_whiskers.extend(empty)
        assert verify_product(words, literal_whiskers)
        return {"ordered_boundary_indices_and_whiskers": literal_whiskers, "gluing_trace": trace}

    def counts(self):
        return {"attempts": self.attempts, "memoized": len(self.memo), "cache_calls": self.cache_calls}


def verify_product(words, whiskers):
    factors = [by + words[index] + inverse(by) for index, by in whiskers]
    return sorted(index for index, _ in whiskers) == list(range(len(words))) and not reduce_word("".join(factors))


def aligned_tags():
    tags = []
    for first, (sign_index, signs) in product(range(2), enumerate(product((1, -1), repeat=4))):
        slots = (first, 1 - first, first, 1 - first)
        rows = exponent_matrix(SOURCE)
        for slot, multiplier in zip(slots, signs):
            rows[slot] = tuple(a + multiplier * b for a, b in zip(rows[slot], rows[1 - slot]))
            invert_matrix(rows)
        for swap, mask in product(range(2), range(4)):
            tag = 8 * (16 * first + sign_index) + 4 * swap + mask
            target = signed_order(K3, swap, mask)
            matrix, basis, backwards, raw, source = orient_and_lift(SOURCE, rows, target)
            data = {"tag": tag, "first_slot": first, "signs": signs, "target_swap": swap,
                    "target_inversion_mask": mask, "matrix": matrix, "basis": basis,
                    "inverse_basis": backwards, "expanded_source_lengths": raw,
                    "target_update_order": target[::-1] if first else target}
            if source is None:
                tags.append((None, tag, data))
                continue
            data["source_update_order"] = source[::-1] if first else source
            tags.append((sum(map(len, source)), tag, data))
    assert len(tags) == 256
    return sorted(tags, key=lambda entry: (entry[0] is None, entry[0], entry[1]))


def controls(started):
    graph = GluingGraph(started)
    rows = []
    for signs in ((1, 1, 1, 1), (-1, -1, -1, -1)):
        initial = ("x", "y")
        states = [initial]
        for slot, orientation, whisker in zip((0, 1, 0, 1), signs, ("x", "xy", "Y", "yx")):
            live = list(states[-1])
            live[slot] = reduce_word(live[slot] + whisker + sign(live[1 - slot], orientation) + inverse(whisker))
            states.append(tuple(live))
        proofs = []
        for words in equations(initial, states[-1], signs):
            state = boundary_state(words)
            assert graph.solve(state)
            proofs.append([words, graph.certificate(words, state)])
        rows.append({"four_updates": states, "signs": signs, "equation_certificates": proofs})
    # Balanced letter counts cannot detect these five conjugate commutators.
    negative = ("xyXY",) * 5
    assert not graph.solve(boundary_state(negative))
    empty = ("x", "X", "y", "Y", "")
    assert graph.solve(boundary_state(empty))
    return {"positive": rows, "balanced_negative": negative, "with_empty_and_disconnected": empty,
            "empty_and_disconnected_certificate": graph.certificate(empty, boundary_state(empty)),
            "control_graph_counts": graph.counts()}


def run():
    started = monotonic()
    native, _ = elementary(read_pinned("e31_ordered_classical_ledger.json"), NATIVE)
    seed = read_pinned("e23_k3_control_receipt.json")
    assert len(native) == 67 and native[-1] == SOURCE and tuple(seed["seed_input"]) == K3
    control_data = controls(started)
    graph = GluingGraph(started)
    tags = aligned_tags()
    results, equation_passes = [], []
    cutoff = None
    for length, tag, data in tags:
        if monotonic() - started >= TIME_CAP:
            cutoff = "time_cap"
            break
        data["source_total_reduced_length"] = length
        results.append(data)
        data["rows"] = []
        if length is None:
            data["result"] = "word_cap"
            continue
        words_by_row = equations(data["source_update_order"], data["target_update_order"], data["signs"])
        for name, words in zip(ROW_NAMES, words_by_row):
            assert tuple(map(sum, zip(*exponent_matrix(words)))) == (0, 0)
            state = boundary_state(words)
            row = {"equation": name, "boundary_words": words, "state": state, "before": graph.counts()}
            data["rows"].append(row)
            try:
                accepted = graph.solve(state)
            except Limit as error:
                cutoff = str(error)
                data["result"] = row["result"] = "partial"
            else:
                row["result"] = "pass" if accepted else "fail"
                if accepted:
                    row["certificate"] = graph.certificate(words, state)
                    equation_passes.append((tag, name))
                else:
                    data["result"] = f"excluded_{name}"
            row["after"] = graph.counts()
            if "result" in data:
                break
        if cutoff:
            break
        data.setdefault("result", "both_pass")
    counters = Counter(result["result"] for result in results)
    source_files = [Path(__file__), HERE / "e27_e31_replay.py", HERE / "e27_ledger_replay.py",
                    HERE / "e32_three_product.py", HERE / "e34_terminal_quotient.py",
                    HERE / "e31_ordered_classical_ledger.json", HERE / "e23_k3_control_receipt.json"]
    return {
        "task": "SP4-CERT-E38", "source": SOURCE, "target": K3,
        "revision": "cf64966eb4d2a835fc98a1dacf6ff0387a61a717 plus signed bridge freeze",
        "bounds": {"states": STATE_CAP, "candidate_attempts": ATTEMPT_CAP, "expanded_word": WORD_CAP,
                   "seconds": TIME_CAP, "tags": 256},
        "ordering": {"tag": "8 * (16 * first_slot + sign_index) + 4 * swap + mask",
                     "signs": "cartesian lexicographic order in (+1,-1); fourth multiplier changes fastest",
                     "sort": "increasing total reduced source length, then tag number",
                     "state": "sorted least oriented rotations, empties discarded",
                     "gluing": "increasing boundary-index pair i<j, then increasing positions on i and j",
                     "rows": ROW_NAMES},
        "cutoff": cutoff, "cutoff_details": graph.cutoff_details, "result_counts": counters,
        "graph_counts": graph.counts(), "completed_and_pending_states": dict(Counter(
            "pending" if result is None else "pass" if result else "fail" for result in graph.memo.values())),
        "unstarted_tags": [entry[1] for entry in tags[len(results):]],
        "pending_states": [state for state, result in graph.memo.items() if result is None],
        "tags_with_passing_equations": equation_passes,
        "tags_with_both_passing_equations": [result["tag"] for result in results if result["result"] == "both_pass"],
        "max_expanded_word_all_alignments": max(max(data["expanded_source_lengths"]) for _, _, data in tags),
        "first_rejected_tag": next((row["tag"] for row in results if row["result"].startswith("excluded")), None),
        "controls_separate_graph": control_data,
        "source_hashes": {path.name: sha256(path.read_bytes()).hexdigest() for path in source_files},
        "execution": {"seconds": round(monotonic() - started, 6), "python": platform.python_version(),
                      "system": platform.system(), "machine": platform.machine()},
        "tags": results,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=HERE / "e38_five_boundaries_receipt.json")
    args = parser.parse_args()
    receipt = run()
    args.output.write_text(json.dumps(receipt, indent=2) + "\n")
    print(json.dumps({name: receipt[name] for name in (
        "cutoff", "result_counts", "graph_counts", "tags_with_passing_equations",
        "tags_with_both_passing_equations", "first_rejected_tag", "execution")}))


if __name__ == "__main__":
    main()
