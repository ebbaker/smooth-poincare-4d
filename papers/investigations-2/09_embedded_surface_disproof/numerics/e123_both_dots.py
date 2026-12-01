"""Exact sign-character H1 comparison for the signed #75 E123 quartet."""

from collections import Counter
from hashlib import sha256
import json
from pathlib import Path

BASE = Path(__file__).resolve().parents[1]
SOURCE = BASE / "02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json"
DIGEST = "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd"
QUARTET = ("U0", "U1", "U2", "gamma_u")
BASE_COMPONENTS = ("U0", "U1", "gamma_u")
CHARACTER = {"U0": -1, "U1": 1, "U2": -1, "gamma_u": 1}
PRIME = 3


def input_chart():
    data = SOURCE.read_bytes()
    assert sha256(data).hexdigest() == DIGEST
    chart = json.loads(data)
    raw = chart["chart_in_raw_slots_and_inherited_printed_arrows"]
    crossing_signs = dict(zip(raw["crossing_labels"], raw["crossing_signs"], strict=True))
    edges = dict(zip(raw["crossing_labels"], raw["pd"], strict=True))
    cycles = {name: [tuple(dart) for dart in word] for name, word in zip(
        chart["ordered_components"], raw["component_entries_by_live_slot"], strict=True)}
    assert list(cycles) == ["U0", "U1", "U2", "m", "gamma_u", "gamma_l"]
    assert len(crossing_signs) == 128
    arrows = {d for word in cycles.values() for d in word}
    assert len(arrows) == 256
    for word in cycles.values():
        for (label, slot), (next_label, next_slot) in zip(word, word[1:] + word[:1]):
            assert edges[label][(slot + 2) % 4] == edges[next_label][next_slot]
    for label, sign in crossing_signs.items():
        under, = [slot for slot in (0, 2) if (label, slot) in arrows]
        over, = [slot for slot in (1, 3) if (label, slot) in arrows]
        assert sign == (1 if (over - under) % 4 == 3 else -1)
    return cycles, crossing_signs


def wirtinger(cycles, signs, keep):
    totals = Counter(label for name in keep for label, _ in cycles[name])
    over_arc, incoming_arc, owner = {}, {}, {}
    for name in keep:
        retained = [d for d in cycles[name] if totals[d[0]] == 2]
        first = next(i for i, (_, slot) in enumerate(retained) if slot % 2 == 0)
        retained = retained[first:] + retained[:first]
        previous = retained[0][0]
        for label, slot in retained[1:] + retained[:1]:
            if slot % 2:
                over_arc[label] = previous
            else:
                incoming_arc[label] = previous
                owner[label] = name
                previous = label
    assert set(incoming_arc) == set(over_arc) == set(owner)
    relators = [((over_arc[x], -signs[x]), (incoming_arc[x], 1),
                 (over_arc[x], signs[x]), (x, -1)) for x in sorted(owner)]
    return owner, relators


def rref(matrix, prime):
    rows = [[x % prime for x in row] for row in matrix]
    pivot_columns = []
    for i in range(len(rows[0])):
        top = len(pivot_columns)
        bottom = next((j for j in range(top, len(rows)) if rows[j][i]), None)
        if bottom is None:
            continue
        rows[top], rows[bottom] = rows[bottom], rows[top]
        inv = pow(rows[top][i], -1, prime)
        rows[top] = [(x * inv) % prime for x in rows[top]]
        for j, row in enumerate(rows):
            if j != top and row[i]:
                rows[j] = [(x - row[i] * y) % prime for x, y in zip(row, rows[top], strict=True)]
        pivot_columns.append(i)
    return rows, pivot_columns


def twisted_h1(owner, relators, character=CHARACTER, prime=PRIME):
    variables = list(owner)
    index = {g: i for i, g in enumerate(variables)}
    values = {g: character[c] % prime for g, c in owner.items()}
    boundary_1 = [(values[g] - 1) % prime for g in variables]
    matrix = []
    for word in relators:
        column = [0] * len(owner)
        prefix = 1
        for g, exponent in word:
            if exponent < 0:
                prefix = (prefix * pow(values[g], -1, prime)) % prime
            column[index[g]] = (column[index[g]] + exponent * prefix) % prime
            if exponent > 0:
                prefix = (prefix * values[g]) % prime
        assert prefix == 1
        assert sum(x * y for x, y in zip(column, boundary_1, strict=True)) % prime == 0
        matrix.append(column)
    _, pivots = rref(matrix, prime)
    return {"ordered_arcs": variables, "relators": relators, "boundary_1": boundary_1,
            "boundary_2_transposed": matrix, "pivot_arcs": [variables[i] for i in pivots],
            "h1_dimension": len(variables) - bool(any(boundary_1)) - len(pivots)}


def main():
    cycles, signs = input_chart()
    actual_arcs, actual_relators = wirtinger(cycles, signs, QUARTET)
    base_arcs, base_relators = wirtinger(cycles, signs, BASE_COMPONENTS)
    assert len(actual_arcs) == len(actual_relators) == 37
    assert len(base_arcs) == len(base_relators) == 23
    assert base_arcs[39] == "gamma_u"
    control_arcs = {**base_arcs, "e_R": "U2"}
    control_relators = base_relators + [(("e_R", 1), (39, 1), ("e_R", -1), (39, -1))]
    actual = twisted_h1(actual_arcs, actual_relators)
    control = twisted_h1(control_arcs, control_relators)
    assert (len(actual["pivot_arcs"]), len(control["pivot_arcs"])) == (33, 21)
    assert (actual["h1_dimension"], control["h1_dimension"]) == (3, 2)
    link = sum(signs[label] for label, _ in cycles["U2"]
               if label in {x for x, _ in cycles["gamma_u"]})
    assert link == -2
    print(json.dumps({"source_sha256": DIGEST, "character": CHARACTER, "prime": PRIME,
                      "oriented_rim_upper_linking": link // 2, "actual": actual,
                      "meridian_extension": control}, separators=(",", ":")))


if __name__ == "__main__":
    main()
