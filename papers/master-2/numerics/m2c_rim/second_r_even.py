"""B41. Test the E41 character (2,4,3) on the changed gate and its own deletion."""

import json

from integer_r_direct import direct_pair, marked_systems
from integer_r_geometry import CASES, GATE, canonical_chart, cut_gate, digest, outside, stack, validate_chart
from integer_r_residues import compact_pair, exterior, pin, power_matrix


FREEZE = "b07620766095e6ec3b0af1fb19659fc0968b74f100b2dbf22c3fafe309aa8404"
PRIME, MULTIPLIERS = 5, (2, 4, 3)
SLOTS = ((1, 2, 3), (2, 3))


def rref(rows):
    """Return the nonzero rows in reduced echelon form over F5."""
    rows = [list(row) for row in rows]
    pivot = 0
    for column in range(len(rows[0])):
        other = next((i for i in range(pivot, len(rows)) if rows[i][column]), None)
        if other is None:
            continue
        rows[pivot], rows[other] = rows[other], rows[pivot]
        inverse = pow(rows[pivot][column], -1, PRIME)
        rows[pivot] = [v * inverse % PRIME for v in rows[pivot]]
        for i, row in enumerate(rows):
            if i != pivot:
                rows[i] = [(v - row[column] * b) % PRIME
                           for v, b in zip(row, rows[pivot], strict=True)]
        pivot += 1
    return rows[:pivot]


def boundary_rows(compact):
    ends, variables, rows = compact
    # Five inputs followed by five outputs. Elimination has left no free interior colors.
    order = [side for side, _ in ends] + [side for _, side in ends]
    assert len(set(order)) == variables == 10
    assert all(row.keys() <= set(order) for row in rows)
    return rref([[row.get(col, 0) for col in order] for row in rows])


def glued_nullity(rows, transfer):
    # Rows are [D | E] and output = T input. Only the five inputs remain.
    equations = [[(row[j] + sum(row[5+i] * transfer[i][j] for i in range(5))) % PRIME
                  for j in range(5)] for row in rows]
    return 5 - len(rref(equations))


def main():
    freeze = pin("second_r_freeze.json", FREEZE)
    charts = {n: freeze["cases"][name]["full_chart"] for n, name in CASES.items()}
    words = {n: validate_chart(chart, 6) for n, chart in charts.items()}
    pieces = {n: cut_gate(w) for n, w in words.items()}
    outside_words = outside(words[0], GATE)
    exteriors = [exterior(charts[0], slots) for slots in SLOTS]
    for n, chart in charts.items():
        assert [exterior(chart, slots) for slots in SLOTS] == exteriors
        assert outside(words[n], GATE) == outside_words
    character = dict(zip(SLOTS[0], MULTIPLIERS, strict=True))
    matrices = [boundary_rows(c) for c in compact_pair(exteriors, character, PRIME)]

    def trial(n):
        sign = (n > 0) - (n < 0)
        cycles, _ = stack(outside_words, pieces[sign], n)
        chart = canonical_chart(cycles)
        validate_chart(chart, 6)
        if n in CASES:
            assert digest(chart) == freeze["cases"][CASES[n]]["full_chart_sha256"]
        observed = direct_pair(marked_systems(chart), PRIME, MULTIPLIERS)
        transfer = power_matrix(MULTIPLIERS[2], n, PRIME)
        glued = tuple(glued_nullity(rows, transfer) for rows in matrices)
        assert tuple(row["dimension"] for row in observed) == glued
        return dict(n=n, chart_sha256=digest(chart), direct=observed, glued_nullities=glued)

    controls = [trial(n) for n in (0, 1, -1)]
    # q=2 mod 5 has order four. The n*q^n term has period dividing 20.
    identity = [tuple(int(i == j) for j in range(5)) for i in range(5)]
    assert power_matrix(3, 20, 5) == identity
    even = [trial(n) for n in range(-10, 10, 2)]
    assert sorted(r["n"] % 20 for r in even) == list(range(0, 20, 2))
    assert all(r["glued_nullities"][0] != r["glued_nullities"][1] for r in even)
    return dict(task="SP4-M2C B41", freeze_sha256=FREEZE, field=PRIME,
                multipliers=MULTIPLIERS, period=20, exterior_boundary_rows=matrices,
                controls=controls, even=even)


if __name__ == "__main__":
    print(json.dumps(main(), indent=2))
