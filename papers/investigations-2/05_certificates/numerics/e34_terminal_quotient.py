"""CERT E34: compare signed terminal conjugacy invariants at fixed three-product depth."""

import argparse
from collections import Counter, deque
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import platform
import runpy
from time import monotonic

from e27_e31_replay import elementary
from e27_ledger_replay import (
    AK, HERE, K3, NATIVE, eval_pair, exponent_matrix, free, inverse,
)
from e32_three_product import lift_with_inverse


SOURCE = ("XXXXXyxxxYxYXYXYxyy", "XXXYxxy")
TARGETS = {"P4": K3, "AK": AK}
OPERATIONS = ((0, 1), (0, -1), (1, 1), (1, -1))
WORD_CAP = 15_000
TIME_CAP = 600
COMPARISON_CAP = 1024
NSV = HERE.parents[1] / "08_last_circle_proof" / "01_named_spheres_and_variants"
HNN_REPLAY = NSV / "numerics" / "e07_k3_prefix.py"
PINS = {
    "e31_ordered_classical_ledger.json": "6423dbf82e12ddd19e338211f95332da531eb030130d07e6f89ae0b2452dd63f",
    "e23_k3_control_receipt.json": "a483dc206afe28f09fdf89d6070b255b611e3e964022f6bd782db1e0acf44e41",
}
PROJECTIONS = {
    ("P4", 1): ((3, 2), (((0, 1),), ((1, 1), (0, 2))), ("x", "yx")),
    ("AK", 0): ((3, 2), (((0, 2), (1, 1)), ((1, 1), (0, 2))), ("xy", "xyx")),
    ("AK", 1): ((3, 4), (((0, 1),), ((1, 1),)), ("x", "y")),
}


def read_pinned(name):
    data = (HERE / name).read_bytes()
    if sha256(data).hexdigest() != PINS[name]:
        raise ValueError(f"Unexpected bytes for {name}")
    return json.loads(data)


def invert_matrix(matrix):
    (a, b), (c, d) = matrix
    determinant = a * d - b * c
    assert abs(determinant) == 1
    return [(determinant * d, -determinant * b), (-determinant * c, determinant * a)]


def multiply_matrices(left, right):
    columns = tuple(zip(*right))
    return [tuple(sum(a * b for a, b in zip(row, column)) for column in columns) for row in left]


def prefix_levels(source):
    levels = [{(): exponent_matrix(source)}]
    for _ in range(3):
        following = {}
        for pattern, rows in levels[-1].items():
            for slot, sign in OPERATIONS:
                updated = list(rows)
                updated[slot] = tuple(a + sign * b for a, b in zip(rows[slot], rows[1 - slot]))
                invert_matrix(updated)
                following[pattern + ((slot, sign),)] = updated
        levels.append(following)
    assert list(map(len, levels)) == [1, 4, 16, 64]
    return levels


def signed_order(pair, swap, mask):
    pair = pair[::-1] if swap else pair
    return tuple(inverse(word) if mask & (1 << slot) else word for slot, word in enumerate(pair))


def quotient_slots(pattern):
    first, middle, last = (slot for slot, _ in pattern)
    alternating = first == last and first != middle
    held = 1 - last
    return held if alternating else last, last, held


def orient_and_lift(source, rows, target):
    matrix = multiply_matrices(invert_matrix(rows), exponent_matrix(target))
    basis, backwards = lift_with_inverse(matrix)
    assert multiply_matrices(rows, exponent_matrix(basis)) == exponent_matrix(target)
    expanded_lengths = [sum(len(basis["xy".index(letter.lower())]) for letter in word) for word in source]
    lifted = eval_pair(source, basis) if max(expanded_lengths) <= WORD_CAP else None
    return matrix, basis, backwards, expanded_lengths, lifted


def invert_syllables(syllables, orders):
    return tuple((factor, -power % orders[factor]) for factor, power in reversed(syllables))


def reduce_syllables(syllables, orders):
    reduced = []
    for factor, power in syllables:
        if reduced and reduced[-1][0] == factor:
            power += reduced.pop()[1]
        power %= orders[factor]
        if power:
            reduced.append((factor, power))
    return tuple(reduced)


def evaluate_projection(word, projection):
    orders, (x, y), _ = projection
    images = {"x": x, "X": invert_syllables(x, orders), "y": y, "Y": invert_syllables(y, orders)}
    return reduce_syllables((syllable for letter in word for syllable in images[letter]), orders)


def signed_cyclic_class(syllables, orders):
    cycle = deque(syllables)
    while len(cycle) > 1 and cycle[0][0] == cycle[-1][0]:
        factor, left = cycle.popleft()
        _, right = cycle.pop()
        if joined := (left + right) % orders[factor]:
            cycle.append((factor, joined))
    if not cycle:
        return ()
    forward = tuple(cycle)
    reverse = invert_syllables(forward, orders)
    return min(word[i:] + word[:i] for word in (forward, reverse) for i in range(len(word)))


def hnn_fingerprint(word, hnn):
    degree = word.count("x") - word.count("X")
    assert abs(degree) == 1
    if degree < 0:
        word = inverse(word)
    form = hnn["cyclic_hnn_form"](word)
    assert sum(sign for sign, _ in form) == 1
    if len(form) != 3:
        return len(form), None
    turns = hnn["opposite_residues"](form)
    return len(form), (turns[-1, 1], turns[1, -1])


def quotient_fingerprint(word, name, held, hnn):
    if (name, held) == ("P4", 0):
        return hnn_fingerprint(word, hnn)
    projection = PROJECTIONS[name, held]
    return signed_cyclic_class(evaluate_projection(word, projection), projection[0])


def multiply_relator(pair, slot, sign, whisker):
    multiplier = pair[1 - slot] if sign == 1 else inverse(pair[1 - slot])
    updated = list(pair)
    updated[slot] = free(pair[slot] + whisker + multiplier + inverse(whisker))
    return tuple(updated)


def controls(hnn):
    endpoints = []
    positive = []
    negative = []
    for name, exact in TARGETS.items():
        for canonical_held in range(2):
            if (name, canonical_held) in PROJECTIONS:
                projection = PROJECTIONS[name, canonical_held]
                held_images = [evaluate_projection(word, projection)
                               for word in (exact[canonical_held], inverse(exact[canonical_held]))]
                generator_images = [evaluate_projection(word, projection) for word in projection[2]]
                assert held_images == [(), ()] and generator_images == [((0, 1),), ((1, 1),)]
                endpoints.append([name, canonical_held, held_images, projection[2], generator_images])
                different_word = ""
            else:
                assert exact[canonical_held] == "XyyyxYYYY"
                assert hnn_fingerprint(exact[1], hnn) == (3, (2, 3))
                different_word = "x"
            wanted = quotient_fingerprint(exact[1 - canonical_held], name, canonical_held, hnn)
            different = quotient_fingerprint(different_word, name, canonical_held, hnn)
            assert wanted != different
            negative.append([name, canonical_held, different_word, different, wanted])

            target = signed_order(exact, swap=1, mask=3)
            held, last = 1 - canonical_held, canonical_held
            whiskers = ("xy", "Yx", "yx")
            for schedule in ((last, held, last), (held, last, last)):
                pattern = tuple(zip(schedule, (-1, 1, 1)))
                pairs = [target]
                for (slot, sign), whisker in reversed(tuple(zip(pattern, whiskers))):
                    pairs.append(multiply_relator(pairs[-1], slot, -sign, whisker))
                pairs.reverse()
                for before, after, (slot, sign), whisker in zip(pairs, pairs[1:], pattern, whiskers):
                    assert multiply_relator(before, slot, sign, whisker) == after
                source = eval_pair(pairs[0], ("xy", "y"))
                _, basis, _, _, aligned = orient_and_lift(source, prefix_levels(source)[-1][pattern], target)
                original, changed, quotient_slot = quotient_slots(pattern)
                assert quotient_slot == held
                left = quotient_fingerprint(aligned[original], name, canonical_held, hnn)
                right = quotient_fingerprint(target[changed], name, canonical_held, hnn)
                assert left == right == wanted
                positive.append([name, canonical_held, pattern, whiskers, source, target, basis, left])
    return {"projection_relations_and_generators": endpoints, "positive": positive, "negative": negative}


def run():
    started = monotonic()
    nsv_hnn = runpy.run_path(str(HNN_REPLAY))
    native, _ = elementary(read_pinned("e31_ordered_classical_ledger.json"), NATIVE)
    seed = read_pinned("e23_k3_control_receipt.json")
    suffix, _ = elementary(seed["elementary_k3_to_ak"], K3)
    assert len(native) == 67 and native[-1] == SOURCE
    assert len(suffix) == 48 and tuple(seed["seed_input"]) == K3 and suffix[-1] == AK
    assert len(native[34][0]) == len(SOURCE[0]) and SOURCE[0] in native[34][0] * 2
    assert exponent_matrix((SOURCE[0],)) == [(-2, -1)]
    assert len(NATIVE[1]) == len(SOURCE[1]) and SOURCE[1] in NATIVE[1] * 2
    assert NATIVE[1] == NATIVE[0].translate(str.maketrans("xXyY", "yYxX"))
    positive_and_negative = controls(nsv_hnn)
    totals = Counter()
    maxima = {"P4": [0, 0], "AK": [0, 0]}
    rows, survivors, levels_seen = [], [], {}
    for name, exact in TARGETS.items():
        levels = prefix_levels(SOURCE)
        levels_seen[name] = list(map(len, levels))
        for (pattern_index, (pattern, exponent_rows)), swap, mask in product(
            enumerate(levels[-1].items()), range(2), range(4)
        ):
            if monotonic() - started >= TIME_CAP:
                break
            assert len(rows) < COMPARISON_CAP
            index = 8 * pattern_index + 4 * swap + mask
            target = signed_order(exact, swap, mask)
            original, last, held = quotient_slots(pattern)
            canonical_held = held ^ swap
            matrix, basis, backwards, raw_lengths, lifted = orient_and_lift(SOURCE, exponent_rows, target)
            maxima[name][0] = max(maxima[name][0], *raw_lengths)
            if lifted is None:
                outcome, left, right, reduced_lengths = "word_cap", None, None, None
            else:
                reduced_lengths = list(map(len, lifted))
                maxima[name][1] = max(maxima[name][1], *reduced_lengths)
                left = quotient_fingerprint(lifted[original], name, canonical_held, nsv_hnn)
                right = quotient_fingerprint(target[last], name, canonical_held, nsv_hnn)
                outcome = "survives" if left == right else "excluded"
                if (name, canonical_held) == ("P4", 0):
                    assert outcome == "excluded"  # The checked NSV all-basis obstructions cover both slots.
                    if original == 1:
                        assert left[0] == 5
            if outcome == "survives":
                survivors.append({"target": name, "index": index, "pattern": pattern, "swap": swap,
                                  "mask": mask, "original_slot": original, "target_slot": last,
                                  "held_slot": held, "ordered_words": target, "transported_source": lifted,
                                  "signed_quotient_class": left})
            totals[name, canonical_held, outcome] += 1
            rows.append([name, index, original, last, held, canonical_held, matrix, basis, backwards,
                         raw_lengths, reduced_lengths, outcome, left, right])

    files = [HERE / name for name in PINS] + [Path(__file__), HNN_REPLAY]
    files += [HERE / "e27_e31_replay.py", HERE / "e27_ledger_replay.py", HERE / "e32_three_product.py"]
    return {
        "task": "SP4-CERT-E34",
        "input_revision": "cf64966eb4d2a835fc98a1dacf6ff0387a61a717 plus signed-bridge freeze",
        "source": SOURCE, "targets": TARGETS, "data_replays": {"E31": 66, "E23": 47},
        "e31_slot_coverage": [["NSV E07/E10", 34, native[34][0]], ["NSV E04/E05", NATIVE[1]]],
        "projection_data_order_factors_generator_images_factor_generators": [
            [name, held, *datum] for (name, held), datum in PROJECTIONS.items()],
        "bounds": {"products": 3, "seconds": TIME_CAP, "comparisons": COMPARISON_CAP, "word": WORD_CAP},
        "limits": {"timed_out": len(rows) != COMPARISON_CAP,
                   "unstarted": COMPARISON_CAP - len(rows),
                   "word_cap_rows": sum(row[11] == "word_cap" for row in rows)},
        "max_expanded_and_reduced_transformed_source_word": maxima,
        "ordering": {"terminal_index": "8 * pattern_index + 4 * swap + mask (per target)",
                     "operation_slot_and_sign": OPERATIONS, "pattern": "lexicographic in operation order",
                     "swap": "0 then 1", "mask": "0 to 3, bit 0 inverts first ordered relator"},
        "prefix_level_counts": levels_seen,
        "counts_target_canonical_held_outcome_count": sorted([*key, n] for key, n in totals.items()),
        "survivors": survivors, "controls": positive_and_negative,
        "row_fields": ["target", "index", "source_slot", "target_slot", "held_slot", "canonical_held_slot",
                       "basis_matrix", "basis", "inverse_basis", "expanded_lengths", "reduced_lengths",
                       "result", "source_fingerprint", "target_fingerprint"],
        "rows": rows,
        "execution": {"python": platform.python_version(), "system": platform.system(),
                      "machine": platform.machine(), "seconds": round(monotonic() - started, 6)},
        "sha256_by_filename": {path.name: sha256(path.read_bytes()).hexdigest() for path in files},
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=HERE / "e34_terminal_quotient_receipt.json")
    args = parser.parse_args()
    receipt = run()
    rows = receipt.pop("rows")
    # Keep each complete comparison on one line so the receipt is easy to inspect and diff.
    header = json.dumps(receipt, indent=2)
    with args.output.open("w", encoding="utf-8") as stream:
        stream.write(header[:-2] + ',\n  "rows": [\n')
        stream.write(",\n".join("    " + json.dumps(row, separators=(",", ":")) for row in rows))
        stream.write("\n  ]\n}\n")
    print(json.dumps({key: receipt[key] for key in ("limits", "max_expanded_and_reduced_transformed_source_word",
                                                  "counts_target_canonical_held_outcome_count", "survivors")}))


if __name__ == "__main__":
    main()
