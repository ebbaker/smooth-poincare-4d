"""Independent marked-arc recursion for the frozen CERT E41 packet."""

from collections import Counter
from functools import lru_cache
from hashlib import sha256
import json
from pathlib import Path
import platform
from time import monotonic

from e39_five_boundary_replay import SOURCE, TARGET, tags


STATE_LIMIT = 100_000
ATTEMPT_LIMIT = 1_000_000
WORD_LIMIT = 15_000
TIME_LIMIT = 600
PENDING = object()
UNSEEN = object()


class Stop(Exception):
    pass


def inverse(word):
    return word[::-1].swapcase()


def reduce(word):
    stack = []
    for letter in word:
        if stack and stack[-1] == letter.swapcase():
            stack.pop()
        else:
            stack.append(letter)
    return "".join(stack)


@lru_cache(maxsize=65536)
def rotation(word):
    """Least oriented cyclic spelling, after free and cyclic reduction."""
    word = reduce(word)
    first, end = 0, len(word)
    while end - first > 1 and word[first] == word[end - 1].swapcase():
        first += 1
        end -= 1
    word = word[first:end]
    if not word:
        return ""
    first_letter = min(word)
    return min(word[i:] + word[:i] for i, letter in enumerate(word) if letter == first_letter)


def state(words):
    return tuple(sorted(filter(None, map(rotation, words))))


@lru_cache(maxsize=65536)
def exponent(word):
    return word.count("x") - word.count("X"), word.count("y") - word.count("Y")


def sum_exponent(words):
    first, second = 0, 0
    for word in words:
        x, y = exponent(word)
        first += x
        second += y
    return first, second


def marked_dart(words):
    counts = Counter("".join(words))
    choices = []
    for i, word in enumerate(words):
        for letter in "XYxy":
            p = word.find(letter)
            if p >= 0:
                choices.append((counts[letter.swapcase()], len(word), word, p, i))
    _, _, word, p, i = min(choices)
    return i, p, word[p].swapcase()


class Solver:
    def __init__(self, started):
        self.started = started
        self.memo = {}
        self.count = Counter()
        self.max_word = 0
        self.first_failed_join = None

    def check_time(self):
        if monotonic() - self.started >= TIME_LIMIT:
            raise Stop("time")

    def attempt(self, label):
        self.check_time()
        if self.count["endpoints"] + self.count["subsets"] == ATTEMPT_LIMIT:
            raise Stop("attempts")
        self.count[label] += 1

    def solve(self, words, balanced=False, record_failure=True):
        self.check_time()
        if not balanced and sum_exponent(words) != (0, 0):
            self.count["abelian_failures"] += 1
            return False
        if len(words) <= 2:
            self.count[f"primitive_{len(words)}"] += 1
            return not words or (len(words) == 2 and rotation(inverse(words[0])) == words[1])
        prior = self.memo.get(words, UNSEEN)
        if prior is not UNSEEN:
            assert prior is not PENDING
            self.count["memo_hits"] += 1
            return prior is not False
        if len(self.memo) == STATE_LIMIT:
            raise Stop("states")
        self.memo[words] = PENDING
        self.count["nontrivial"] += 1

        i, p, other = marked_dart(words)
        first = words[i]
        # A smaller other circle is tried first. Duplicate circles keep their index.
        for j in sorted(range(len(words)), key=lambda j: (len(words[j]), words[j], j)):
            second = words[j]
            for q, letter in enumerate(second):
                if letter != other:
                    continue
                self.attempt("endpoints")
                if i == j:
                    self.count["self_endpoints"] += 1
                    move = self.self_cut(words, i, p, q, record_failure)
                else:
                    self.count["merge_endpoints"] += 1
                    move = self.merge(words, i, p, j, q, record_failure)
                if move is not None:
                    self.memo[words] = move
                    return True
        self.memo[words] = False
        return False

    def merge(self, words, i, p, j, q, record_failure):
        first, second = words[i], words[j]
        length = len(first) + len(second)
        if length > WORD_LIMIT:
            raise Stop("word")
        self.max_word = max(self.max_word, length)
        # A ends at the marked letter and B starts at its inverse.
        left = first[p + 1:] + first[:p + 1]
        right = second[q:] + second[:q]
        merged = rotation(left + right)
        remaining = tuple(word for k, word in enumerate(words) if k not in (i, j))
        child = tuple(sorted((*remaining, merged))) if merged else remaining
        move = {
            "kind": "merge", "dart": (i, p), "inverse_dart": (j, q),
            "rotations": (left, right), "merged": merged, "children": (child,),
        }
        if self.solve(child, balanced=True, record_failure=record_failure):
            return move
        if record_failure and self.first_failed_join is None:
            self.first_failed_join = {"before": words, **move}
        return None

    def self_cut(self, words, i, p, q, record_failure):
        word = words[i]
        opened = word[p + 1:] + word[:p]
        offset = (q - p - 1) % len(word)
        left_piece, right_piece = opened[:offset], opened[offset + 1:]
        assert left_piece and right_piece
        left_word = rotation(left_piece)
        right_word = rotation(right_piece)
        assert left_word and right_word
        all_indices = tuple(j for j in range(len(words)) if j != i)
        full = (1 << len(all_indices)) - 1
        want_x, want_y = map(lambda v: -v, exponent(left_word))
        for mask in range(full + 1):
            self.attempt("subsets")
            if mask in (0, full):
                self.count["single_boundary_subsets"] += 1
                continue
            left_indices = tuple(j for k, j in enumerate(all_indices) if mask & (1 << k))
            left_others = tuple(words[j] for j in left_indices)
            if sum_exponent(left_others) != (want_x, want_y):
                self.count["unbalanced_subsets"] += 1
                continue
            right_indices = tuple(j for j in all_indices if j not in left_indices)
            left = tuple(sorted((*left_others, left_word)))
            right = tuple(sorted((*(words[j] for j in right_indices), right_word)))
            assert sum_exponent(right) == (0, 0)
            if (self.solve(left, balanced=True, record_failure=record_failure)
                    and self.solve(right, balanced=True, record_failure=record_failure)):
                return {
                    "kind": "self", "dart": (i, p), "inverse_dart": (i, q),
                    "pieces": (left_piece, right_piece),
                    "partition": (left_indices, right_indices), "children": (left, right),
                }
        return None

    def witness(self, words):
        if len(words) <= 2:
            assert not words or (len(words) == 2 and rotation(inverse(words[0])) == words[1])
            return {"boundary": words, "base": "annulus" if words else "sphere"}
        move = self.memo[words]
        assert move and move is not PENDING
        return {"boundary": words, **move,
                "child_witnesses": [self.witness(child) for child in move["children"]]}


def controls(solver):
    self_words = state(("xyXY", "Y", "y"))
    assert solver.solve(self_words, record_failure=False)
    marked = solver.witness(self_words)
    assert marked["kind"] == "self"
    assert all(len(child["boundary"]) == 2 for child in marked["child_witnesses"])

    w = "xxyXXY"
    positive = state((w, "yxYX", "yxYX"))
    changed = state((w, "xyXY", "yxYX"))
    assert sum_exponent(positive) == sum_exponent(changed) == (0, 0)
    assert solver.solve(positive, record_failure=False)
    assert not solver.solve(changed, record_failure=False)

    assert solver.solve(state(("", "x", "X")), record_failure=False)
    assert not solver.solve(state(("xyXY", "")), record_failure=False)
    return {"self_cut": marked, "orientation_positive": solver.witness(positive),
            "orientation_changed_rejected": changed}


def main():
    started = monotonic()
    solver = Solver(started)
    control_receipt = controls(solver)
    control_counts = dict(solver.count)
    ordered = sorted(tags(), key=lambda item: item[:2])
    assert len(ordered) == 256
    assert len({row[1] for row in ordered}) == 256
    max_expanded = max(max(row[3]["source_expanded"]) for row in ordered)
    assert max_expanded <= WORD_LIMIT
    tested = []
    reason = None
    for length, index, equations, fit in ordered:
        if monotonic() - started >= TIME_LIMIT:
            reason = "time"
            break
        tag = {"tag": index, "length": length, "rows": [], **fit}
        tested.append(tag)
        for label, equation in zip(("K", "H"), equations):
            boundary = state(equation)
            row = {"equation": label, "oriented_input": equation, "boundary": boundary}
            tag["rows"].append(row)
            before = solver.count.copy()
            try:
                accepted = solver.solve(boundary)
            except Stop as stop:
                reason = str(stop)
                tag["outcome"] = row["outcome"] = "partial"
                row["counts"] = dict(solver.count - before)
                break
            row["counts"] = dict(solver.count - before)
            row["outcome"] = "accepted" if accepted else "rejected"
            if not accepted:
                tag["outcome"] = "excluded"
                break
            row["witness"] = solver.witness(boundary)
        else:
            tag["outcome"] = "both_accepted"
        if reason:
            break

    ledger = Path(__file__).with_name("e31_ordered_classical_ledger.json").read_bytes()
    assert tuple(json.loads(ledger)["end"]) == SOURCE
    receipt = {
        "task": "SP4-CERT-E41", "python": platform.python_version(),
        "source": SOURCE, "target": TARGET, "e31_ledger_sha256": sha256(ledger).hexdigest(),
        "caps": {"nontrivial_states": STATE_LIMIT, "endpoint_plus_subset_attempts": ATTEMPT_LIMIT,
                 "expanded_word": WORD_LIMIT, "wall_seconds": TIME_LIMIT, "tags": 256},
        "reason": reason, "elapsed_seconds": round(monotonic() - started, 6),
        "global_counts": dict(solver.count), "control_counts": control_counts,
        "max_expanded_alignment_word": max_expanded, "max_expanded_merge": solver.max_word,
        "unresolved_states": [words for words, value in solver.memo.items() if value is PENDING],
        "unstarted": [item[1] for item in ordered[len(tested):]],
        "row_totals": Counter(row["outcome"] for tag in tested for row in tag["rows"]),
        "tag_totals": Counter(tag["outcome"] for tag in tested),
        "rows": tested, "controls": control_receipt,
        "first_failed_join": solver.first_failed_join,
    }
    print(json.dumps(receipt, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
