"""Test the local meridian group extension on a pinned #75 outgoing rotation."""

from collections import Counter
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import sys

from build_charts import E142, ESD, pin


HERE = Path(__file__).resolve().parent
SLOTS = {0: "U0", 1: "U1", 2: "R", 3: "K"}


def presentation(chart, keep):
    """Each named arc starts immediately after its retained undercrossing."""
    words = chart["component_entries_by_live_slot"]
    counts = Counter(label for i in keep for label, _ in words[i])
    signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    owners, over, before = {}, {}, {}
    kmark = None
    for i in keep:
        under = [c for c, s in words[i] if counts[c] == 2 and s % 2 == 0]
        current = under[-1] if under else -(i + 1)
        owners[current] = i
        for c, s in words[i]:
            if counts[c] == 2:
                if s % 2:
                    over[c] = current
                else:
                    before[c], current = current, c
                    owners[c] = i
            if i == 3 and [c, s] == [10, 0]:
                kmark = current
    assert kmark in owners and owners[kmark] == 3
    assert before.keys() == over.keys()
    return owners, [(c, before[c], over[c], signs[c]) for c in sorted(before)], kmark


def add(row, x, a, p):
    coeff = (row.get(x, 0) + a) % p
    if coeff:
        row[x] = coeff
    else:
        row.pop(x, None)


def rank(rows, p):
    """Exact sparse elimination, with short rows and freshest arcs first."""
    pivots = {}
    for row in sorted(rows, key=len):
        while row:
            c = max(row)
            normalized = pivots.get(c)
            if normalized is None:
                scale = pow(row[c], -1, p)
                pivots[c] = {k: v * scale % p for k, v in row.items()}
                break
            scale = row[c]
            for k, v in normalized.items():
                add(row, k, -scale * v, p)
    return len(pivots)


def dimensions(pres, char, p, local_model=False):
    owners, crossings, kmark = pres
    rows = []
    for c, prev, over, sign in crossings:
        a, t = char[owners[c]], char[owners[over]]
        row = {}
        if sign == 1:
            coeffs = (t, -1, 1 - a)
        else:
            coeffs = (1, -t, a - 1)
        for var, coeff in zip((c, prev, over), coeffs, strict=True):
            add(row, var, coeff, p)
        rows.append(row)
    if local_model:
        row = {}
        add(row, kmark, 1 - char[1], p)
        add(row, -100, char[3] - 1, p)
        rows.append(row)
    n = len(owners) + int(local_model)
    r = rank(rows, p)
    return {"generators": n, "relations": len(rows), "rank": r, "dimension": n-r}


def compare(chart, keep):
    drilled = presentation(chart, keep)
    base = presentation(chart, tuple(i for i in keep if i != 1))
    trials = 0
    for p in (3, 5, 7):
        for values in product(range(1, p), repeat=len(keep)):
            char = dict(zip(keep, values, strict=True))
            actual = dimensions(drilled, char, p)
            model = dimensions(base, char, p, local_model=True)
            trials += 1
            if actual["dimension"] != model["dimension"]:
                return dict(slots=keep, trials=trials, separator=dict(prime=p,
                            character={SLOTS[i]: char[i] for i in keep}, outgoing=actual,
                            local_meridian=model))
    return dict(slots=keep, trials=trials, separator=None)


def marked_word(chart, band):
    """Read K from its actual outgoing underpasses after filling the framed cores."""
    from three_dots import BASIS, read_chart, readings
    from dotted_words import inverse, reduce_word

    basis_pin = "35c2c0e3a0d2238d978b42f91b40c97e42fa55def746e7029c3a1c93d27cd0dd"
    source_bytes = (HERE / "three_dots.json").read_bytes()
    assert sha256(source_bytes).hexdigest() == basis_pin
    old = json.loads(source_bytes)["words"]
    m, lower = tuple(old["M"]), tuple(old["L"])
    _, group, (k, stationary) = readings(read_chart(chart), (0, 1, 2), tuple(BASIS))
    conjugator = m[:32]
    assert stationary["word"] == lower
    assert k["word"] == reduce_word(m + band + lower + inverse(band))
    assert k["word"] == conjugator + (1,) + inverse(conjugator)
    return dict(relations=len(group["relations"]), based_K_word=k["word"],
                conjugator=conjugator, unchanged_stationary_lower=stationary["word"])


def main():
    parent = pin(ESD / 'e142_trefoil_gate.json', E142)
    old, = [entry["full_chart"] for entry in parent["turns"] if entry["core_turn"] == 1]
    control = compare(old, (1, 3))
    assert control["separator"] is None
    if len(sys.argv) == 2 and sys.argv[1] == "--control":
        print(json.dumps(control, indent=2))
        return
    data = (HERE / "outgoing_chart.json").read_bytes()
    if len(sys.argv) != 2 or sys.argv[1] != sha256(data).hexdigest():
        raise ValueError("pass the frozen outgoing_chart.json file SHA-256")
    frozen = json.loads(data)
    chart = frozen["full_chart"]
    dotted = marked_word(chart, tuple(frozen["reduced_two_detour_word"]))
    results = [compare(chart, subset) for subset in ((1, 3), (0, 1, 3), (1, 2, 3), (0, 1, 2, 3))]
    assert results[0]["separator"] is None
    print(json.dumps(dict(source_sha256=sha256(data).hexdigest(), parent_pair=control,
                          dotted_word_check=dotted, tests=results), indent=2))


if __name__ == "__main__":
    main()
