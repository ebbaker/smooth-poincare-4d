"""Compare all sign characters of the meridian model with the actual drilled link."""

from hashlib import sha256
from itertools import product
import json
import sys

from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form

from drilled_ranks import E142, ESD, HERE, SLOTS, pin, presentation


def based_form(pres, char):
    owners, crossings, kmark = pres
    assert char[3] == -1
    columns = set(owners) - {kmark}
    rows = []
    for c, prev, over, sign in crossings:
        under_t, over_t = char[owners[c]], char[owners[over]]
        coeffs = (over_t, -1, 1-under_t) if sign == 1 else (1, -over_t, under_t-1)
        row = {}
        for col, a in zip((c, prev, over), coeffs, strict=True):
            if col != kmark:
                row[col] = row.get(col, 0) + a
        rows.append({k: v for k, v in row.items() if v})

    # Substitute only integral unit pivots. Keep empty columns as free summands.
    active = {i: r for i, r in enumerate(rows) if r}
    incidence = {c: set() for c in columns}
    for i, row in active.items():
        for c in row:
            incidence[c].add(i)
    unit_count = 0
    while True:
        # Prefer a short defining equation so its substitution stays sparse.
        pivot = None
        for i, row in active.items():
            for c, v in row.items():
                if abs(v) == 1:
                    cost = (len(row)-1)*(len(incidence[c])-1)
                    if pivot is None or cost < pivot[0]:
                        pivot = (cost, i, c)
                    if cost == 0:
                        break
            if pivot and pivot[0] == 0:
                break
        if pivot is None:
            break
        _, i, c = pivot
        row = active.pop(i)
        d = row[c]
        for k in row:
            incidence[k].remove(i)
        columns.remove(c)
        for j in list(incidence[c]):
            other = active[j]
            multiple = other[c] * d
            for k, v in row.items():
                old_value = other.get(k, 0)
                new_value = old_value - multiple*v
                if new_value:
                    other[k] = new_value
                    if not old_value:
                        incidence[k].add(j)
                elif old_value:
                    del other[k]
                    incidence[k].remove(j)
            if not other:
                del active[j]
        unit_count += 1

    residual_cols = sorted(columns)
    residual = [[r.get(c, 0) for c in residual_cols] for r in active.values()]
    if residual and residual_cols:
        diagonal = smith_normal_form(Matrix(residual), domain=ZZ)
        factors = [abs(int(diagonal[i, i])) for i in range(min(diagonal.shape)) if diagonal[i, i]]
    else:
        factors = []
    assert len(columns) + unit_count == len(owners) - 1
    return dict(free_rank=len(columns)-len(factors), torsion=[v for v in factors if v > 1],
                unit_eliminations=unit_count, residual_size=[len(residual), len(columns)])


def with_meridian(base):
    entries = base["torsion"] + [2]
    diag = smith_normal_form(Matrix.diag(*entries), domain=ZZ)
    return {"free_rank": base["free_rank"],
             "torsion": [abs(int(a)) for a in diag.diagonal() if abs(a) > 1]}


def compare(chart, keep):
    full = presentation(chart, keep)
    sub = presentation(chart, [i for i in keep if i != 1])
    others = tuple(i for i in keep if i != 3)
    tests = []
    for values in product((-1, 1), repeat=len(others)):
        character = dict(zip(others, values, strict=True))
        character[3] = -1
        actual = based_form(full, character)
        base = based_form(sub, character)
        expected = with_meridian(base)
        differs = any(actual[key] != expected[key] for key in expected)
        tests.append(dict(character={SLOTS[i]: character[i] for i in keep},
                          outgoing=actual, deleted=base, local_meridian=expected,
                          separates=differs))
    return dict(slots=keep, tests=tests)


def main():
    source = pin(ESD / "e142_trefoil_gate.json", E142)
    parent, = [e["full_chart"] for e in source["turns"] if e["core_turn"] == 1]
    control = compare(parent, (1, 3))
    assert not any(t["separates"] for t in control["tests"])
    if sys.argv[1:] == ["--control"]:
        print(json.dumps(control, indent=2))
        return
    raw = (HERE / "outgoing_chart.json").read_bytes()
    digest = sha256(raw).hexdigest()
    if sys.argv[1:] != [digest]:
        raise ValueError("pass the frozen outgoing_chart.json SHA-256")
    chart = json.loads(raw)["full_chart"]
    suites = [compare(chart, s) for s in ((1, 3), (0, 1, 3), (1, 2, 3), (0, 1, 2, 3))]
    assert not any(t["separates"] for t in suites[0]["tests"])
    print(json.dumps(dict(source_sha256=digest, parent_pair=control, tests=suites), indent=2))


if __name__ == "__main__":
    main()
