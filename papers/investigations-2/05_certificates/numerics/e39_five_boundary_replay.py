"""Independent planar gluing recursion for the frozen CERT E39 comparison."""

from collections import Counter
from functools import lru_cache
from hashlib import sha256
from itertools import combinations, product
import json
from pathlib import Path
import platform
from time import monotonic

from e32_three_product import lift_with_inverse

SOURCE = ("XXXXXyxxxYxYXYXYxyy", "XXXYxxy")
TARGET = ("XyyyxYYYY", "XYxxY")
STATE_CAP = 100_000
GLUE_CAP = 1_000_000
WORD_CAP = 15_000
TIME_CAP = 600
MISSING = object()


class Exhausted(Exception):
    pass


def opposite(word):
    return word.swapcase()[::-1]


def signed(word, sign):
    return word if sign == 1 else opposite(word)


def reduce_word(word):
    # Independent write-head cancellation used for common-basis substitution.
    letters = bytearray(word, "ascii")
    end = 0
    for letter in letters:
        if end and letters[end - 1] == letter ^ 32:
            end -= 1
        else:
            letters[end] = letter
            end += 1
    return letters[:end].decode("ascii")


@lru_cache(maxsize=8192)
def cyclic_class(reduced_word):
    first, last = 0, len(reduced_word)
    while last - first >= 2 and reduced_word[first].swapcase() == reduced_word[last - 1]:
        first += 1
        last -= 1
    word = reduced_word[first:last]
    if not word:
        return ""
    least = min(word)
    return min(word[index:] + word[:index] for index, letter in enumerate(word) if letter == least)


def normal_tuple(words):
    return tuple(sorted(word for word in map(cyclic_class, words) if word))


def joined(left, right, p, q):
    """Rotate to induce left-end/right-start cancellation, then tighten the seam."""
    first = left[p + 1:] + left[:p]
    second = right[q + 1:] + right[:q]
    overlap = 0
    for a, b in zip(reversed(first), second):
        if a.swapcase() != b:
            break
        overlap += 1
    if overlap:
        return cyclic_class(first[:-overlap] + second[overlap:])
    return cyclic_class(first + second)


def options(words):
    positions = []
    for word in words:
        positions.append({letter: tuple(i for i, ch in enumerate(word) if letter == ch)
                          for letter in "xXyY"})
    for i, j in combinations(range(len(words)), 2):
        residual = words[:i] + words[i + 1:j] + words[j + 1:]
        first, second = words[i], words[j]
        for p, letter in enumerate(first):
            for q in positions[j][letter.swapcase()]:
                yield i, j, p, q, residual, first, second


class Planar:
    def __init__(self, started):
        self.start = started
        self.attempts = 0
        self.max_glued = 0
        self.memo = {}
        self.first_failed_join = None

    def check_time(self):
        if monotonic() - self.start >= TIME_CAP:
            raise Exhausted("time")

    def solve(self, words):
        self.check_time()
        prior = self.memo.get(words, MISSING)
        if prior is not MISSING:
            return prior
        if len(self.memo) == STATE_CAP:
            raise Exhausted("states")
        # None designates a newly reached state unresolved when a cap intervenes.
        self.memo[words] = None
        number = len(words)
        if number < 3:
            accepted = number == 0 or (number == 2 and cyclic_class(opposite(words[0])) == words[1])
            answer = accepted, None
            self.memo[words] = answer
            return answer
        for i, j, p, q, residual, first, second in options(words):
            if self.attempts == GLUE_CAP:
                raise Exhausted("attempts")
            self.attempts += 1
            length = len(first) + len(second)
            if length > WORD_CAP:
                raise Exhausted("word")
            self.max_glued = max(self.max_glued, length)
            merged = joined(first, second, p, q)
            child = tuple(sorted((*residual, merged))) if merged else residual
            if self.solve(child)[0]:
                answer = True, (i, j, p, q, child)
                self.memo[words] = answer
                return answer
            if self.first_failed_join is None:
                left = first[p + 1:] + first[:p + 1]
                right = second[q:] + second[:q]
                assert cyclic_class(reduce_word(left + right)) == merged
                self.first_failed_join = {"parents": words, "indices": (i, j, p, q),
                                          "rotations": (left, right), "merged": merged,
                                          "result": child}
        self.memo[words] = False, None
        return self.memo[words]

    def trace(self, words):
        joins = []
        while True:
            accepted, move = self.memo[words]
            assert accepted
            if move is None:
                return {"joins": joins, "base": words}
            i, j, p, q, child = move
            first, second = words[i], words[j]
            left = first[p + 1:] + first[:p + 1]
            right = second[q:] + second[:q]
            after = cyclic_class(reduce_word(left + right))
            residual = (*words[:i], *words[i + 1:j], *words[j + 1:])
            assert normal_tuple((*residual, after)) == child
            joins.append({"before": words, "rotations": (left, right),
                          "concatenated": left + right, "after": after})
            words = child


def exponents(word):
    return tuple(word.count(letter) - word.count(letter.upper()) for letter in "xy")


def schedule_rows(words, schedule):
    rows = list(map(exponents, words))
    for slot, sign in schedule:
        rows[slot] = tuple(value + sign * other for value, other in zip(rows[slot], rows[1 - slot]))
    return rows


def fit_matrix(rows, target):
    (r, s), (t, u) = rows
    det = r * u - s * t
    assert abs(det) == 1
    coefficients = ((u, -s), (-t, r))
    return [tuple(det * (a * c + b * d) for c, d in zip(*target)) for a, b in coefficients]


def boundary_equations(source, target, signs):
    A, B = source
    C, D = target
    a, b, c, d = signs
    return (
        (B, signed(A, b), signed(B, a * b), opposite(D), signed(C, d)),
        (A, signed(B, a), opposite(C), signed(D, c), signed(C, -d * c)),
    )


def source_alignment(basis):
    letters = dict(zip("xyXY", (*basis, *map(opposite, basis))))
    lengths = tuple(sum(len(letters[letter]) for letter in word) for word in SOURCE)
    if max(lengths) > WORD_CAP:
        raise Exhausted("word")
    return tuple(reduce_word("".join(map(letters.__getitem__, word))) for word in SOURCE), lengths


def tags():
    for first in range(2):
        for number, signs in enumerate(product((1, -1), repeat=4)):
            schedule = tuple(zip((first, 1-first, first, 1-first), signs))
            rows = schedule_rows(SOURCE, schedule)
            for swap in range(2):
                order = TARGET[::-1] if swap else TARGET
                for mask in range(4):
                    target = tuple(signed(word, -1 if (mask >> i) & 1 else 1)
                                   for i, word in enumerate(order))
                    matrix = fit_matrix(rows, list(map(exponents, target)))
                    basis, inverse = lift_with_inverse(matrix)
                    transformed, expanded = source_alignment(basis)
                    assert schedule_rows(transformed, schedule) == list(map(exponents, target))
                    source_ordered = transformed[::-1] if first else transformed
                    target_ordered = target[::-1] if first else target
                    index = 8 * (16 * first + number) + 4 * swap + mask
                    equations = boundary_equations(source_ordered, target_ordered, signs)
                    for eq in equations:
                        assert tuple(map(sum, zip(*map(exponents, eq)))) == (0, 0)
                    yield (sum(map(len, transformed)), index, equations, {
                        "first": first, "signs": signs, "target_swap": swap, "target_mask": mask,
                        "lift_matrix": matrix, "basis": basis, "inverse_basis": inverse,
                        "source_in_update_order": source_ordered, "target_in_update_order": target_ordered,
                        "source_expanded": expanded,
                    })


def controls():
    plane = Planar(monotonic())
    source = ("x", "y")
    signs = (1, -1, 1, -1)
    pair = list(source)
    for slot, sign in zip((0, 1, 0, 1), signs):
        pair[slot] = reduce_word(pair[slot] + signed(pair[1 - slot], sign))
    assert tuple(pair) == ("xyX", "YX")
    controls = []
    for eq in boundary_equations(source, pair, signs):
        canonical = normal_tuple(eq)
        assert len(canonical) == 5 and plane.solve(canonical)[0]
        controls.append({"boundary": eq, **plane.trace(canonical)})
    # In the x-normal closure, [x,y]^2 has exponent coordinates (+2, -2)
    # in the conjugates of x by powers of y; C_x C_X cannot have these coordinates.
    negative = normal_tuple(("xyXYxyXY", "x", "X"))
    assert not plane.solve(negative)[0]
    assert plane.solve(normal_tuple(("", "x", "X")))[0]
    assert not plane.solve(normal_tuple(("xyXY", "")))[0]
    return {"positive": controls, "negative": negative,
            "attempts": plane.attempts, "states": len(plane.memo)}


def main():
    started = monotonic()
    verified_controls = controls()
    plane = Planar(started)
    ordered = sorted(tags(), key=lambda item: item[:2])
    assert len(ordered) == 256
    rows = []
    reason = None
    for length, index, equations, fit in ordered:
        if monotonic() - started >= TIME_CAP:
            reason = "time"
            break
        row = {"tag": index, "length": length, "rows": [], **fit}
        rows.append(row)
        for label, equation in zip(("K", "H"), equations):
            canonical = normal_tuple(equation)
            summary = {"equation": label, "boundary": canonical}
            row["rows"].append(summary)
            try:
                accepted = plane.solve(canonical)[0]
            except Exhausted as stopped:
                reason = str(stopped)
                row["outcome"] = summary["outcome"] = "partial"
                break
            summary["outcome"] = "accepted" if accepted else "rejected"
            if not accepted:
                row["outcome"] = "excluded"
                break
            summary["witness"] = plane.trace(canonical)
        else:
            row["outcome"] = "both_accepted"
        if reason:
            break

    led = Path(__file__).with_name("e31_ordered_classical_ledger.json")
    assert tuple(json.loads(led.read_bytes())["end"]) == SOURCE
    result = {
        "task": "SP4-CERT-E39 independent", "python": platform.python_version(),
        "source": SOURCE, "target": TARGET, "e31_ledger_sha256": sha256(led.read_bytes()).hexdigest(),
        "caps": {"states": STATE_CAP, "attempts": GLUE_CAP, "wall_seconds": TIME_CAP, "word": WORD_CAP},
        "elapsed_seconds": round(monotonic() - started, 6),
        "reason": reason, "states": len(plane.memo),
        "resolved_states": sum(result is not None for result in plane.memo.values()),
        "unresolved_states": [state for state, result in plane.memo.items() if result is None],
        "attempts": plane.attempts, "max_glued_before_reduction": plane.max_glued,
        "max_raw_basis_expansion_all_tags": max(max(row[3]["source_expanded"]) for row in ordered),
        "row_totals": Counter(eq["outcome"] for row in rows for eq in row["rows"]),
        "tag_totals": Counter(row["outcome"] for row in rows),
        "unstarted": [item[1] for item in ordered[len(rows):]],
        "first_failed_join": plane.first_failed_join,
        "controls": verified_controls, "rows": rows,
    }
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
