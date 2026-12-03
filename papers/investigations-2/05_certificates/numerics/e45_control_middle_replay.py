"""Independent two-ended middle equations with the E41 marked-arc solver."""

from collections import Counter
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import platform
from time import monotonic

from e32_three_product import lift_with_inverse
from e39_five_boundary_replay import fit_matrix, schedule_rows
from e41_marked_arc_replay import Solver, Stop, exponent, inverse, reduce, rotation, state


HERE = Path(__file__).resolve().parent
P1 = ("XyyxYYY", "YxxyXXX")
E31 = ("XXXXXyxxxYxYXYXYxyy", "XXXYxxy")
P4 = ("XyyyxYYYY", "XYxxY")
IDENTITY = ("x", "y")
SHAPES = ((0, 1, 1, 0), (0, 1, 0, 1))
WORD_CAP = 15_000
CANDIDATE_CAP = 350_000
STEP_CAP = 48
E40_DIGEST = "42f1ee18e1234d30ade0c449eed6db2ee9e552fe271ef5cecedca2b962f15e1b"


def signed(word, sign):
    return word if sign == 1 else inverse(word)


def substitute(words, basis):
    lookup = dict(zip("xyXY", (*basis, *map(inverse, basis))))
    expanded = tuple(sum(len(lookup[letter]) for letter in word) for word in words)
    if max(expanded, default=0) > WORD_CAP:
        raise Stop("word")
    return tuple(reduce("".join(lookup[letter] for letter in word)) for word in words), expanded


def image(words, basis):
    return substitute(words, basis)[0]


def verify_inverse(basis, backward):
    assert image(basis, backward) == image(backward, basis) == IDENTITY


def shear(slot, sign, left):
    basis = list(IDENTITY)
    first, other = basis[slot], signed(basis[1 - slot], sign)
    basis[slot] = other + first if left else first + other
    return tuple(basis)


SHEARS = tuple(
    (shear(slot, sign, left), shear(slot, -sign, left), (slot, sign, left))
    for slot, sign, left in product(range(2), (1, -1), (False, True))
)


def expand_lists(schedule):
    lists = [((0, 1),), ((1, 1),)]
    for slot, sign in schedule:
        partner = lists[1 - slot]
        if sign == -1:
            partner = tuple((index, -orientation) for index, orientation in reversed(partner))
        lists[slot] += partner
    return tuple(lists)


def equations(source, terminal, schedule):
    forward = expand_lists(schedule[:2])
    backward = expand_lists(tuple((slot, -sign) for slot, sign in reversed(schedule[2:])))
    rows = []
    for slot, (left, right) in enumerate(zip(forward, backward)):
        boundaries = (*(signed(source[index], sign) for index, sign in left),
                      *(signed(terminal[index], -sign) for index, sign in reversed(right)))
        assert tuple(map(sum, zip(*map(exponent, boundaries)))) == (0, 0)
        rows.append({"slot": slot, "source_factors": left, "target_factors": right,
                     "boundary": boundaries})
    alternating = schedule[0][0] == schedule[2][0]
    assert sorted(len(row["boundary"]) for row in rows) == ([5, 5] if alternating else [4, 6])
    return rows


class Preparation:
    def __init__(self, solver):
        self.solver = solver
        self.count = Counter()

    def candidate(self, words, basis):
        self.solver.check_time()
        if self.count["candidates"] == CANDIDATE_CAP:
            raise Stop("Nielsen_candidates")
        self.count["candidates"] += 1
        moved, expanded = substitute(words, basis)
        self.count["max_candidate_expanded"] = max(
            self.count["max_candidate_expanded"], *expanded)
        normalized = state(moved)
        return sum(map(len, normalized)), normalized

    def prepare(self, words, source_basis, source_backward):
        current = state(words)
        score = sum(map(len, current))
        initial_score = score
        basis, backward = IDENTITY, IDENTITY
        chosen = []
        for number in range(STEP_CAP + 1):
            # The identity is the literal target basis at the initial step.
            candidates = ([(source_backward, source_basis, "inverse_source_lift")]
                          if number == 0 and source_backward != IDENTITY else [])
            candidates.extend(SHEARS)
            best = None
            for move, undo, label in candidates:
                candidate_score, candidate_row = self.candidate(current, move)
                if candidate_score < score and (best is None or candidate_score < best[0]):
                    best = candidate_score, candidate_row, move, undo, label
            if best is None:
                break
            if number == STEP_CAP:
                self.count["step_ceilings"] += 1
                break
            score, current, move, undo, label = best
            basis = image(basis, move)
            backward = image(undo, backward)
            chosen.append((label, score))
        self.count["applied_steps"] += len(chosen)
        verify_inverse(basis, backward)
        assert state(image(words, basis)) == current
        assert state(image(current, backward)) == state(words)
        return {"cyclic": current, "initial_length": initial_score, "length": score,
                "basis": basis, "inverse_basis": backward, "steps": chosen}


def canonical_conjugator(word):
    reduced = reduce(word)
    first, last = 0, len(reduced)
    while last - first > 1 and reduced[first] == reduced[last - 1].swapcase():
        first += 1
        last -= 1
    core = reduced[first:last]
    representative = rotation(core)
    if not core:
        return "", ""
    cut = (core + core).index(representative)
    prefix = reduced[:first] + core[:cut]
    assert reduce(prefix + representative + inverse(prefix)) == reduced
    return representative, prefix


def lift_terms(terms, originals, ids):
    """Translate a canonical child identity to its parent terms with the same IDs."""
    oriented = [(*canonical_conjugator(word), index) for word, index in zip(originals, ids)]
    present = sorted((word, index, prefix) for word, prefix, index in oriented if word)
    lifted = []
    for index, g in terms:
        word, label, prefix = present[index]
        assert word
        lifted.append((label, reduce(g + inverse(prefix))))
    lifted.extend((index, "") for word, _, index in oriented if not word)
    return lifted


def witness_terms(witness):
    """Return individually based conjugators for the entries in a stored surface."""
    words = witness["boundary"]
    if "base" in witness:
        if not words:
            return []
        other, g = canonical_conjugator(inverse(words[0]))
        assert other == words[1]
        return [(0, ""), (1, g)]
    i, p = witness["dart"]
    j, q = witness["inverse_dart"]
    if witness["kind"] == "merge":
        survivors = [k for k in range(len(words)) if k not in (i, j)]
        child = witness["child_witnesses"][0]
        raw_merge = "".join(witness["rotations"])
        terms = lift_terms(witness_terms(child), [*(words[k] for k in survivors), raw_merge],
                           [*survivors, -1])
        result = []
        for label, g in terms:
            if label == -1:
                result.extend(((i, reduce(g + inverse(words[i][:p + 1]))),
                               (j, reduce(g + inverse(words[j][:q])))))
            else:
                result.append((label, g))
        return result
    pieces = witness["pieces"]
    side_terms = []
    for piece, ids, child in zip(pieces, witness["partition"], witness["child_witnesses"]):
        terms = lift_terms(witness_terms(child), [*(words[k] for k in ids), piece], [*ids, -1])
        pivot = next(k for k, (label, _) in enumerate(terms) if label == -1)
        g = terms[pivot][1]
        side_terms.append([(label, reduce(inverse(g) + h))
                           for label, h in terms[pivot + 1:] + terms[:pivot]])
    letter = words[i][p]
    return [(i, inverse(words[i][:p])), *side_terms[1],
            *((label, reduce(letter + g)) for label, g in side_terms[0])]


def based_surface(solver, row):
    words = row["boundary"]
    adjusted = image(words, row["coordinates"]["basis"])
    witness = solver.witness(row["coordinates"]["cyclic"])
    terms = lift_terms(witness_terms(witness), adjusted, range(len(words)))
    terms = [(label, image((g,), row["coordinates"]["inverse_basis"])[0]) for label, g in terms]
    # Adjacent Hurwitz interchanges restore the literal boundary order.
    for want in range(len(words)):
        at = next(i for i, term in enumerate(terms) if term[0] == want)
        while at > want:
            left, left_g = terms[at - 1]
            right, right_g = terms[at]
            right_factor = reduce(right_g + words[right] + inverse(right_g))
            terms[at - 1] = right, right_g
            terms[at] = left, reduce(inverse(right_factor) + left_g)
            at -= 1
    whiskers = tuple(g for _, g in terms)
    product_word = "".join(g + word + inverse(g) for g, word in zip(whiskers, words))
    if len(product_word) > WORD_CAP:
        raise Stop("word")
    assert not reduce(product_word)
    return {"surface": witness, "literal_whiskers": whiskers,
            "literal_identity": product_word}


def signed_target(swap, mask):
    ordered = P4[::-1] if swap else P4
    return tuple(signed(word, -1 if mask & (1 << i) else 1) for i, word in enumerate(ordered))


def align(source, target, schedule):
    matrix = fit_matrix(schedule_rows(source, schedule), list(map(exponent, target)))
    basis, backward = lift_with_inverse(matrix)
    verify_inverse(basis, backward)
    aligned, expanded = substitute(source, basis)
    assert image(aligned, backward) == source
    assert schedule_rows(aligned, schedule) == list(map(exponent, target))
    return matrix, basis, backward, aligned, expanded


def tag_inputs():
    data = (HERE / "e40_marked_letter_receipt.json").read_bytes()
    assert sha256(data).hexdigest() == E40_DIGEST
    receipt = json.loads(data)
    remaining = {tag["tag"] for tag in receipt["tags"] if tag["result"] == "partial"}
    remaining.update(receipt["unstarted_tags"])
    assert len(remaining) == 98 and 73 in remaining
    assert image(P1, ("y", "x")) == P1[::-1]
    for family, source, shapes in (
        ("P1", P1, SHAPES), ("E31", E31, ((0, 1, 0, 1), (1, 0, 1, 0)))
    ):
        for pattern_index, shape in enumerate(shapes):
            for index, signs in enumerate(product((1, -1), repeat=4)):
                for swap, mask in product(range(2), range(4)):
                    tag = 8 * (16 * pattern_index + index) + 4 * swap + mask
                    if family == "E31" and tag not in remaining:
                        continue
                    yield family, tag, source, signed_target(swap, mask), tuple(zip(shape, signs)), swap, mask


def prepared_tags(preparation):
    for family, tag, source, terminal, schedule, swap, mask in tag_inputs():
        matrix, basis, backward, aligned, expanded = align(source, terminal, schedule)
        rows = equations(aligned, terminal, schedule)
        for row in rows:
            row["coordinates"] = preparation.prepare(row["boundary"], basis, backward)
        rows.sort(key=lambda row: (row["coordinates"]["length"], len(row["coordinates"]["cyclic"]),
                                   row["slot"]))
        yield {"class": family, "tag": tag, "schedule": schedule, "target_swap": swap,
               "target_mask": mask, "aligned": aligned, "target": terminal, "matrix": matrix,
               "basis": basis, "inverse_basis": backward, "expanded": expanded, "rows": rows}


def controls(solver, preparation):
    positive = []
    for shape in SHAPES:
        schedule = tuple(zip(shape, (1, -1, 1, -1)))
        states = [P1]
        whiskers = ("x", "Y", "X", "yx")
        for (slot, sign), g in zip(schedule, whiskers):
            following = list(states[-1])
            following[slot] = reduce(following[slot] + g + signed(following[1-slot], sign) + inverse(g))
            states.append(tuple(following))
        for (slot, sign), g, earlier, following in zip(schedule, whiskers, states, states[1:]):
            assert earlier[slot] == reduce(following[slot] + g
                                           + signed(following[1-slot], -sign) + inverse(g))
        rows = equations(P1, states[-1], schedule)
        for row in rows:
            row["coordinates"] = preparation.prepare(row["boundary"], IDENTITY, IDENTITY)
            assert solver.solve(row["coordinates"]["cyclic"], record_failure=False)
            row["witness"] = based_surface(solver, row)
        positive.append({"schedule": schedule, "whiskers": whiskers, "states": states, "rows": rows})
    negative = ("xxyXXY", "xyXY", "yxYX")
    transform, backward = ("yx", "y"), ("Yx", "y")
    verify_inverse(transform, backward)
    transformed = image(negative, transform)
    assert image(transformed, backward) == negative
    assert not solver.solve(state(transformed), record_failure=False)
    return {"positive_native_source": positive,
            "negative": {"boundary": negative, "basis": transform, "inverse": backward,
                         "transformed": transformed}}


def main():
    started = monotonic()
    solver = Solver(started)
    preparation = Preparation(solver)
    control = controls(solver, preparation)
    control_counts = dict(solver.count)
    cutoff = None
    prepared = []
    try:
        for item in prepared_tags(preparation):
            prepared.append(item)
    except Stop as error:
        cutoff = {"stage": "preparation", "reason": str(error)}
    prepared.sort(key=lambda item: (
        item["class"] != "P1", sum(row["coordinates"]["length"] for row in item["rows"]),
        item["rows"][0]["coordinates"]["length"], item["tag"]))
    assert len(prepared) == 354 or cutoff
    results = []
    if cutoff is None:
        for item in prepared:
            record = {key: value for key, value in item.items() if key != "rows"}
            record["rows"] = []
            results.append(record)
            for row in item["rows"]:
                record["rows"].append(row)
                before = solver.count.copy()
                try:
                    passed = solver.solve(row["coordinates"]["cyclic"])
                    if passed:
                        row["witness"] = based_surface(solver, row)
                except Stop as error:
                    cutoff = {"stage": "surfaces", "reason": str(error), "class": item["class"],
                              "tag": item["tag"], "slot": row["slot"]}
                    row["result"] = record["result"] = "partial"
                    row["counts"] = dict(solver.count - before)
                    break
                row["counts"] = dict(solver.count - before)
                row["result"] = "pass" if passed else "fail"
                if not passed:
                    record["result"] = "excluded"
                    break
            else:
                record["result"] = "both_pass"
            if cutoff:
                break
    started_keys = {(tag["class"], tag["tag"]) for tag in results}
    expected = [(family, tag) for family, tag, *_ in tag_inputs()]
    unused_order = [(tag["class"], tag["tag"]) for tag in prepared
                    if (tag["class"], tag["tag"]) not in started_keys]
    unprepared = sorted(set(expected) - started_keys - set(unused_order))
    receipt = {
        "task": "SP4-CERT-E45", "source_native": P1, "source_E31": E31, "target": P4,
        "inputs": {name: sha256((HERE / name).read_bytes()).hexdigest()
                   for name in ("e40_marked_letter_receipt.json", "e41_marked_arc_replay.py",
                                "e39_five_boundary_replay.py", "e32_three_product.py",
                                "e31_ordered_classical_ledger.json")},
        "caps": {"tags": 354, "nontrivial": 100_000, "attempts": 1_000_000, "word": WORD_CAP,
                 "wall": 600, "candidates": CANDIDATE_CAP, "steps_per_row": STEP_CAP,
                 "optional_projected_placements": 300_000},
        "optional_projected_placements_used": 0,
        "cutoff": cutoff, "elapsed": round(monotonic() - started, 6), "python": platform.python_version(),
        "prepared": len(prepared), "preparation_counts": dict(preparation.count),
        "max_expanded_source": max((max(tag["expanded"]) for tag in prepared), default=0),
        "counts": dict(solver.count), "control_counts": control_counts, "controls": control,
        "pending": [words for words, value in solver.memo.items()
                    if value is not False and not isinstance(value, dict)],
        "first_failed_join": solver.first_failed_join, "max_expanded_merge": solver.max_word,
        "unstarted": unused_order + unprepared,
        "totals": {family: Counter(tag["result"] for tag in results if tag["class"] == family)
                   for family in ("P1", "E31")},
        "rows": results,
    }
    print(json.dumps(receipt, separators=(",", ":"), sort_keys=True))


if __name__ == "__main__":
    main()
