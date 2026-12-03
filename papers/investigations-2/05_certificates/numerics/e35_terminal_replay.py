"""Independent exact replay of the frozen CERT E35 terminal quotient test."""

from collections import Counter
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import platform
from time import monotonic


CAP = 15_000
TIME_LIMIT = 600
P1 = ("XyyxYYY", "YxxyXXX")
SOURCE = ("XXXXXyxxxYxYXYXYxyy", "XXXYxxy")
TARGETS = {
    "P4": ("XyyyxYYYY", "XYxxY"),
    "AK": ("xyxYXY", "xxxYYYY"),
}
STEPS = tuple(product(range(2), (1, -1)))
SIGNS = tuple(product((1, -1), repeat=2))
IDENTITY = ((1, 0), (0, 1))
LEDGER = Path(__file__).with_name("e31_ordered_classical_ledger.json")
# The factors are 0 and 1. A syllable is (factor, power modulo its order).
PROJECTIONS = {
    ("P4", 1): ((3, 2), (((0, 1),), ((1, 1), (0, -1)))),
    ("AK", 0): ((3, 2), (((0, -1), (1, 1)), ((1, 1), (0, 2)))),
    ("AK", 1): ((3, 4), (((0, 1),), ((1, 1),))),
}


def inverse(word):
    return word[::-1].swapcase()


def reduce_word(word):
    reduced = []
    for letter in word:
        if reduced and reduced[-1] == letter.swapcase():
            reduced.pop()
        else:
            reduced.append(letter)
    return "".join(reduced)


def word_power(word, exponent):
    return (word if exponent >= 0 else inverse(word)) * abs(exponent)


def substitute(word, basis):
    table = dict(zip("xyXY", (*basis, *map(inverse, basis))))
    expanded = sum(len(table[letter]) for letter in word)
    if expanded > CAP:
        raise OverflowError(expanded)
    return reduce_word(letter for symbol in word for letter in table[symbol]), expanded


def exponent(word):
    return tuple(word.count(letter) - word.count(letter.upper()) for letter in "xy")


def add(row, other, multiple):
    return tuple(a + multiple * b for a, b in zip(row, other))


def det(matrix):
    (a, b), (c, d) = matrix
    return a * d - b * c


def basis_matrix(source_rows, target_rows):
    (a, b), (c, d) = source_rows
    (u, v), (w, z) = target_rows
    sign = det(source_rows)
    assert abs(sign) == abs(det(target_rows)) == 1
    return ((sign * (d * u - b * w), sign * (d * v - b * z)),
            (sign * (a * w - c * u), sign * (a * z - c * v)))


def apply_nielsen(basis, operation, backwards=False):
    kind, slot, multiple = operation
    words = list(basis)
    if kind == "swap":
        words.reverse()
    elif kind == "invert":
        words[slot] = inverse(words[slot])
    else:
        power = -multiple if backwards else multiple
        words[slot] = reduce_word(words[slot] + word_power(words[1 - slot], power))
    return tuple(words)


def basis_lift(matrix):
    """Reduce integer rows to I, then undo via reversible Nielsen moves."""
    upper, lower = matrix
    operations = []
    while lower[0]:
        q = upper[0] // lower[0]
        upper, lower = lower, add(upper, lower, -q)
        operations.extend((("add", 0, -q), ("swap", 0, 0)))
    for slot, row in enumerate((upper, lower)):
        if row[slot] == -1:
            operations.append(("invert", slot, 0))
    upper = tuple(value * upper[0] for value in upper)
    assert upper[0] == 1 and abs(lower[1]) == 1
    operations.append(("add", 0, -upper[1]))

    basis = reverse_basis = ("x", "y")
    for operation in reversed(operations):
        basis = apply_nielsen(basis, operation, backwards=True)
        elementary = apply_nielsen(("x", "y"), operation)
        reverse_basis = tuple(substitute(word, elementary)[0] for word in reverse_basis)
    assert tuple(map(exponent, basis)) == matrix
    for left, right in ((basis, reverse_basis), (reverse_basis, basis)):
        assert tuple(substitute(word, right)[0] for word in left) == ("x", "y")
    return basis


def rotations(items):
    return [items[cut:] + items[:cut] for cut in range(len(items))] or [items]


def inverse_syllables(syllables):
    return [(factor, -power) for factor, power in reversed(syllables)]


def append_syllable(stack, factor, power, orders):
    if stack and stack[-1][0] == factor:
        power += stack.pop()[1]
    power %= orders[factor]
    if power:
        stack.append((factor, power))


def projected_class(word, orders, basis):
    """Signed conjugacy class in an indicated free product of cyclic groups."""
    table = dict(zip("xyXY", (*basis, *map(inverse_syllables, basis))))
    reduced = []
    for letter in word:
        for factor, power in table[letter]:
            append_syllable(reduced, factor, power, orders)
    while len(reduced) > 1 and reduced[0][0] == reduced[-1][0]:
        factor, power = reduced.pop(0)
        append_syllable(reduced, factor, power, orders)
    opposite = tuple((factor, power % orders[factor])
                     for factor, power in inverse_syllables(reduced))
    return min(rotations(tuple(reduced)) + rotations(opposite))


def hnn_class_invariant(word):
    """Length, orientation and opposite-turn residues in BS(3,4)."""
    oriented = []
    for word in (word, inverse(word)):
        while True:
            word = reduce_word(word)
            stable = [i for i, letter in enumerate(word) if letter in "xX"]
            turns = []
            for current, following in zip(stable, stable[1:] + stable[:1]):
                along = (word[current + 1:following] if current < following
                         else word[current + 1:] + word[:following])
                power = exponent(along)[1]
                sign = 1 if word[current] == "x" else -1
                residue = -1
                if word[current] != word[following]:
                    divisor, multiplier = (4, 3) if sign == 1 else (3, 4)
                    residue = power % divisor
                    if residue == 0:
                        rotated = word[current:] + word[:current]
                        after = (following - current) % len(word) + 1
                        word = word_power("y", power // divisor * multiplier) + rotated[after:]
                        break
                turns.append((sign, residue))
            else:
                oriented.extend(rotations(tuple(turns)))
                break
    return min(oriented)


def cyclic_word(word):
    word = reduce_word(word)
    while len(word) > 1 and word[0] == word[-1].swapcase():
        word = word[1:-1]
    return min(rotations(word))


def replay_ledger():
    data = json.loads(LEDGER.read_bytes())
    assert tuple(data["start"]) == P1
    pair = list(P1)
    counts = Counter()
    step34_rotation = ""
    for index, step in enumerate(data["steps"], start=1):
        slot = step["relator_index"]
        kind = step["move"]
        counts[kind] += 1
        if kind == "conjugate":
            whisker = step["argument"]
            raw = whisker + pair[slot] + inverse(whisker)
        elif kind == "invert":
            raw = inverse(pair[slot])
        elif kind == "right_multiply":
            raw = pair[slot] + pair[1 - slot]
        else:
            raise ValueError(kind)
        pair[slot] = reduce_word(raw)
        assert pair == step["after"], index
        if index == 34:
            step34_rotation = cyclic_word(pair[0])
    assert sum(counts.values()) == 66 and counts == data["move_counts"]
    assert tuple(pair) == tuple(data["end"]) == SOURCE
    assert step34_rotation == cyclic_word(SOURCE[0])
    assert cyclic_word(P1[1]) == cyclic_word(SOURCE[1])
    return dict(sorted(counts.items()))


def projected_invariant(name, held):
    if (name, held) == ("P4", 0):
        return hnn_class_invariant
    orders, basis = PROJECTIONS[name, held]
    return lambda word: projected_class(word, orders, basis)


def compared_slots(schedule):
    slots = tuple(slot for slot, _ in schedule)
    terminal = slots[-1]
    incoming = 1 - terminal if slots == (terminal, 1 - terminal, terminal) else terminal
    return incoming, terminal, 1 - terminal


def updated_rows(start, schedule):
    rows = list(start)
    for slot, sign in schedule:
        rows[slot] = add(rows[slot], rows[1 - slot], sign)
    return tuple(rows)


def controls():
    results = {}
    assert reduce_word(substitute(TARGETS["AK"][0], ("xy", "y"))[0]) == "xyyxYXY"
    for name, target in TARGETS.items():
        for held in range(2):
            invariant = projected_invariant(name, held)
            assert invariant(target[held]) == ()
            terminal = 1 - held
            expected = invariant(target[terminal])
            assert expected != ()
            assert invariant("xyX" + inverse(target[terminal]) + "xYX") == expected
            assert invariant(target[terminal] * 2) != expected
            # Build literal positive controls backwards, then hide the basis.
            for slots in ((terminal,) * 3, (terminal, held, terminal)):
                schedule = tuple(zip(slots, (1, -1, 1)))
                start = list(target)
                for slot, sign in reversed(schedule):
                    start[slot] = reduce_word(
                        start[slot] + word_power(start[1 - slot], -sign))
                start = tuple(substitute(word, ("xy", "y"))[0] for word in start)
                rows = updated_rows(tuple(map(exponent, start)), schedule)
                lift = basis_lift(basis_matrix(rows, tuple(map(exponent, target))))
                incoming, compared, check_held = compared_slots(schedule)
                assert check_held == held
                assert invariant(substitute(start[incoming], lift)[0]) == invariant(target[compared])
            results[f"{name}:{held}"] = expected
    return results


def main():
    started = monotonic()
    ledger_moves = replay_ledger()
    positive_controls = controls()
    digest = sha256()
    survivors = []
    counts = Counter()
    maximum = maximum_both_slots = 0
    source_rows = tuple(map(exponent, SOURCE))
    for name, target in TARGETS.items():
        for schedule in product(STEPS, repeat=3):
            rows = updated_rows(source_rows, schedule)
            incoming, compared, held = compared_slots(schedule)
            for order in ((0, 1), (1, 0)):
                held_label = order[held]
                invariant = projected_invariant(name, held_label)
                for signs in SIGNS:
                    if monotonic() - started > TIME_LIMIT:
                        raise TimeoutError(f"Stopped after {sum(counts.values())} comparisons")
                    signed_target = tuple(word_power(target[slot], sign)
                                          for slot, sign in zip(order, signs))
                    matrix = basis_matrix(rows, tuple(map(exponent, signed_target)))
                    basis = basis_lift(matrix)
                    transformed = tuple(substitute(word, basis) for word in SOURCE)
                    assert updated_rows(tuple(exponent(word) for word, _ in transformed),
                                        schedule) == tuple(map(exponent, signed_target))
                    state, expansion = transformed[incoming]
                    maximum = max(maximum, expansion)
                    maximum_both_slots = max(maximum_both_slots,
                                             *(length for _, length in transformed))
                    source_class = invariant(state)
                    target_class = invariant(signed_target[compared])
                    match = source_class == target_class
                    counts[f"{name}:held{held_label}:source{incoming}"] += 1
                    row = {
                        "target": name, "schedule": schedule, "order": order, "signs": signs,
                        "source_slot": incoming, "target_slot": compared,
                        "held_slot": held, "matrix": matrix, "basis": basis,
                        "expanded_symbols": expansion, "images": [source_class, target_class],
                        "survives": match,
                    }
                    digest.update(json.dumps(row, sort_keys=True, separators=(",", ":")).encode())
                    digest.update(b"\n")
                    if match:
                        survivors.append(row)
    assert sum(counts.values()) == 1024
    report = {
        "task": "SP4-CERT-E35 independent",
        "python": platform.python_version(),
        "ledger_sha256": sha256(LEDGER.read_bytes()).hexdigest(),
        "ledger_move_counts": ledger_moves,
        "source": SOURCE,
        "targets": TARGETS,
        "comparison_counts": dict(sorted(counts.items())),
        "compared": sum(counts.values()),
        "per_target_tagged_prefix_nodes": [1, 4, 16, 64],
        "word_cap_expanded_symbols": CAP,
        "time_limit_seconds": TIME_LIMIT,
        "seconds": round(monotonic() - started, 6),
        "max_compared_word_expanded_symbols": maximum,
        "max_over_both_source_slots_expanded_symbols": maximum_both_slots,
        "exhausted_comparisons": [],
        "controls_signed_invariants": positive_controls,
        "comparison_rows_sha256": digest.hexdigest(),
        "survivors": survivors,
    }
    print(json.dumps(report, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
