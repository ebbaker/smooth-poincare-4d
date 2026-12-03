"""E46 exact based Fox determinants at the signed #75 R gate."""

from collections import Counter, defaultdict
from hashlib import sha256
from heapq import heapify, heappop, heappush
from math import gcd
import json
from pathlib import Path

from physical_determinants import validate_chart


HERE = Path(__file__).resolve().parent
PINS = {
    "physical_R_freeze.json": "541f32ad3784c65f53a1b332c4d1c04b8c9e2b1bddab355f4cc4f0b1e5c6e486",
    "physical_determinants.json": "520f37fae157876d93b45e4a70a864463a704b69714e24c3138fc5678b1ad795",
}
GLUINGS = {"drilled": (1, 2, 3), "U1-deleted": (2, 3)}
CONTROLS = {0: "control", 1: "plus", -1: "minus"}
GATE = frozenset(range(1814, 1822))
MARK = (10, 0)
REVERSED = frozenset((1, 3))  # Walk 0 is the copy, then walks 1 through 4 are lanes.
H_FORM = (0, -1, 1, -1, 1)


def read_pinned(filename):
    raw = (HERE / filename).read_bytes()
    assert sha256(raw).hexdigest() == PINS[filename], filename
    return json.loads(raw)


def digest(value):
    return sha256(json.dumps(value, sort_keys=True, separators=(",", ":")).encode()).hexdigest()


def successor_map(cycles):
    return {dart: after for cycle in cycles
            for dart, after in zip(cycle, cycle[1:] + cycle[:1], strict=True)}


def projection(cycles, slots):
    visits = Counter(label for slot in slots for label, _ in cycles[slot])
    return tuple(tuple(dart for dart in cycles[slot] if visits[dart[0]] == 2) for slot in slots)


def crossing_rows(after, labels, names):
    """Use incoming projected visits as edge variables, before overpass elimination."""
    visits = defaultdict(list)
    for dart in after:
        if dart[0] in labels:
            visits[dart[0]].append(dart)
    rows = []
    for label, darts in sorted(visits.items()):
        under, over = sorted(darts, key=lambda dart: dart[1] % 2)
        assert under[1] % 2 == 0 and over[1] % 2 == 1, label
        rows.append(sparse(((names[after[over]], 1), (names[over], -1))))
        rows.append(sparse(((names[under], 1), (names[after[under]], 1), (names[over], -2))))
    return rows


def sparse(terms):
    row = Counter()
    for column, coefficient in terms:
        row[column] += coefficient
    return {column: value for column, value in sorted(row.items()) if value}


def dense(rows, columns):
    return [[row.get(column, 0) for column in columns] for row in rows]


def reduce_units(rows, columns, reserved=()):
    """Split off unit blocks over Z, retaining every remaining row, even a zero row."""
    rows = {i: row.copy() for i, row in enumerate(rows)}
    incidence = defaultdict(set)
    for i, row in rows.items():
        for column in row:
            incidence[column].add(i)
    reserved = set(reserved)

    def candidates(i):
        row = rows[i]
        return [(len(row), i, column) for column, value in row.items()
                if abs(value) == 1 and column not in reserved]

    options = [entry for i in rows for entry in candidates(i)]
    heapify(options)
    pivots = []
    while options:
        width, i, column = heappop(options)
        if i not in rows or len(rows[i]) != width or abs(rows[i].get(column, 0)) != 1:
            continue
        row = rows.pop(i)
        unit = row[column]
        neighbors = sorted(incidence[column] - {i})
        for col in row:
            incidence[col].remove(i)
        for j in neighbors:
            target = rows[j]
            factor = target[column] * unit
            for col, value in row.items():
                old = target.get(col, 0)
                new = old - factor * value
                if new:
                    target[col] = new
                    if not old:
                        incidence[col].add(j)
                elif old:
                    del target[col]
                    incidence[col].remove(j)
            for candidate in candidates(j):
                heappush(options, candidate)
        assert not incidence[column]
        pivots.append((i, column, unit))
    removed = {column for _, column, _ in pivots}
    return rows, [column for column in columns if column not in removed], pivots


def determinant(matrix):
    """Signed Bareiss determinant, with exact quotients and row exchanges."""
    if not matrix:
        return 1
    matrix = [row[:] for row in matrix]
    sign, previous = 1, 1
    for i in range(len(matrix) - 1):
        pivot_row = next((j for j in range(i, len(matrix)) if matrix[j][i]), None)
        if pivot_row is None:
            return 0
        if pivot_row != i:
            matrix[i], matrix[pivot_row] = matrix[pivot_row], matrix[i]
            sign = -sign
        pivot = matrix[i][i]
        for j in range(i + 1, len(matrix)):
            for k in range(i + 1, len(matrix)):
                numerator = matrix[j][k] * pivot - matrix[j][i] * matrix[i][k]
                matrix[j][k], remainder = divmod(numerator, previous)
                assert not remainder
            matrix[j][i] = 0
        previous = pivot
    return sign * matrix[-1][-1]


def all_minors(matrix):
    assert len(matrix) == len(matrix[0]) + 1
    return [determinant(matrix[:i] + matrix[i + 1:]) for i in range(len(matrix))]


def original_determinant(cycles):
    after = successor_map(cycles)
    names = {dart: i for i, dart in enumerate(sorted(after))}
    rows = crossing_rows(after, {label for label, _ in after}, names)
    rows.append({names[after[MARK]]: 1})
    remaining, columns, pivots = reduce_units(rows, list(names.values()))
    minors = all_minors(dense(remaining.values(), columns))
    return dict(crossings=len(after) // 2, determinant=gcd(*minors), minors=minors,
                presentation_sha256=digest(rows), unit_pivots=len(pivots))


def gate_walks(k_cycle):
    components = defaultdict(list)
    for dart in k_cycle:
        components[dart[0]].append(dart)
    assert all(len(components[label]) == 2 for label in GATE)
    after = successor_map((k_cycle,))
    copy, = [tuple(k_cycle[i:i + 8]) for i in range(len(k_cycle) - 7)
             if {label for label, _ in k_cycle[i:i + 8]} == GATE]
    assert tuple(label for label, _ in copy) == (1814, 1815, 1816, 1817, 1821, 1820, 1819, 1818)
    complement = {label: next(dart for dart in components[label] if dart not in copy)
                  for label in GATE}
    walks = (copy,) + tuple((complement[1814 + lane], complement[1818 + lane]) for lane in range(4))
    for i, walk in enumerate(walks):
        directed = walk[::-1] if i in REVERSED else walk
        assert all(after[start] == end for start, end in zip(directed, directed[1:]))
        assert after[directed[-1]][0] not in GATE
        assert k_cycle[k_cycle.index(directed[0]) - 1][0] not in GATE
    return walks


def exterior(cycles):
    after = successor_map(cycles)
    before = {end: start for start, end in after.items()}
    walks = gate_walks(cycles[-1])
    boundary_names, boundary_edges = {}, []
    for i, walk in enumerate(walks):
        back = i in REVERSED
        first, last = (walk[-1], walk[0]) if back else (walk[0], walk[-1])
        entry_edge, exit_edge = (before[first], first), (last, after[last])
        boundaries = (exit_edge, entry_edge) if back else (entry_edge, exit_edge)
        boundary_edges.append(boundaries)
        for side, (_, edge_end) in enumerate(boundaries):
            assert edge_end not in boundary_names
            boundary_names[edge_end] = 5 * side + i
    names = dict(boundary_names)
    for dart in sorted(after):
        if dart[0] not in GATE and dart not in names:
            names[dart] = len(names)
    assert len(names) == len(after) - (len(GATE) * 2 - len(walks))
    rows = crossing_rows(after, {label for label, _ in after} - GATE, names)
    rows.append({names[after[MARK]]: 1})
    assert len(rows) + 5 == len(names) + 1
    return rows, list(range(len(names))), walks, boundary_edges


def identity(size):
    return [tuple(int(i == j) for j in range(size)) for i in range(size)]


def crossing_action(walks):
    """Build the t=-1 local action directly from the incoming crossing-slot parities."""
    current = identity(5)
    track = {label: (i, slot) for i, walk in enumerate(walks[1:], 1) for label, slot in walk}
    seen = Counter()
    for label, copy_slot in walks[0]:
        lane, lane_slot = track[label]
        assert label == walks[lane][seen[lane]][0], "mouth order along the lane"
        assert (copy_slot - lane_slot) % 2 == 1
        under, over = (0, lane) if copy_slot % 2 == 0 else (lane, 0)
        current[under] = tuple(2 * y - x for x, y in zip(current[under], current[over], strict=True))
        seen[lane] += 1
    assert seen == {i: 2 for i in range(1, 5)}
    return current


def transfer_at_parity(parity, n):
    """The affine formula in n for a fixed parity, in outward lane coordinates."""
    eye = identity(5)
    if parity == 0:
        return [eye[0]] + [tuple(x - 2 * n * y for x, y in zip(row, H_FORM, strict=True))
                            for row in eye[1:]]
    return [tuple(x + 2 * y for x, y in zip(eye[0], H_FORM, strict=True))] + [
        tuple(2 * a - b + 2 * (n + 1) * y for a, b, y in zip(eye[0], row, H_FORM, strict=True))
        for row in eye[1:]]


def gluing_rows(transfer):
    return [sparse([(5 + i, 1)] + [(column, -entry) for column, entry in enumerate(row)])
            for i, row in enumerate(transfer)]


def coefficients(remaining, columns, parity):
    """Get all signed maximal minors as pairs [constant, coefficient of n]."""
    zero_transfer = transfer_at_parity(parity, 0)
    base = dense([*remaining.values(), *gluing_rows(zero_transfer)], columns)
    u = [0] * (len(base) - 4) + [2 if parity == 0 else -2] * 4
    v = [H_FORM[column] if column < 5 else 0 for column in columns]
    for n in (0, 2) if parity == 0 else (-1, 1):
        actual = dense([*remaining.values(), *gluing_rows(transfer_at_parity(parity, n))], columns)
        assert actual == [[value + n * ui * vj for value, vj in zip(row, v, strict=True)]
                          for row, ui in zip(base, u, strict=True)]
    output = []
    for i in range(len(base)):
        keep = [j for j in range(len(base)) if j != i]
        square = [base[j] for j in keep]
        bordered = [base[j] + [u[j]] for j in keep] + [v + [0]]
        output.append([determinant(square), -determinant(bordered)])
    assert all(slope == 0 for _, slope in output), "unexpected nonconstant maximal minor"
    divisor = gcd(*(constant for constant, _ in output))
    assert divisor > 0, "rank drop"
    return dict(base=base, u=u, v=v, maximal_minors=output, determinantal_divisor=divisor)


def outside_ends(boundaries):
    """Report the exterior incoming visits nearest outward input and output."""
    return [(entry[1] if i in REVERSED else entry[0], exit[0] if i in REVERSED else exit[1])
            for i, (entry, exit) in enumerate(boundaries)]


def measure(freeze, archive):
    raw, charts = {}, {}
    for n, name in CONTROLS.items():
        case = freeze["cases"][name]
        chart = case["full_chart"]
        assert sha256(json.dumps(chart, separators=(",", ":")).encode()).hexdigest() == case["full_chart_sha256"]
        cycles = validate_chart(chart, 6)
        full_k = cycles[3]
        full_copy = gate_walks(full_k)[0]
        assert full_k[full_k.index(full_copy[0]) - 1] == (145, 1)
        assert successor_map((full_k,))[full_copy[-1]] == (142, 0)
        charts[n] = {key: projection(cycles, slots) for key, slots in GLUINGS.items()}
        raw[n] = {key: original_determinant(projected) for key, projected in charts[n].items()}
        archived = archive["trials"]["R"]["cases"][name]
        assert (raw[n]["drilled"]["determinant"], raw[n]["U1-deleted"]["determinant"]) == (archived["d"], archived["e"])

    result = {}
    for key in GLUINGS:
        rows, columns, _, boundary_edges = exterior(charts[0][key])
        fixed_ends = outside_ends(boundary_edges)
        k_labels = {label for label, _ in charts[0][key][-1]}
        assert all(k_labels.intersection(label for label, _ in cycle)
                   for cycle in charts[0][key][:-1]), "connected projection through K"
        remaining, surviving_columns, pivots = reduce_units(rows, columns, reserved=range(10))
        by_case = {}
        for n in CONTROLS:
            control_rows, control_columns, walks, edges = exterior(charts[n][key])
            assert control_rows == rows and control_columns == columns
            assert outside_ends(edges) == fixed_ends
            transfer = crossing_action(walks)
            assert transfer == transfer_at_parity(n % 2, n)
            combined = dense([*remaining.values(), *gluing_rows(transfer)], surviving_columns)
            minors = all_minors(combined)
            assert gcd(*minors) == raw[n][key]["determinant"]
            by_case[n] = dict(original=raw[n][key], local_walks=walks, outward_boundary_edges=edges,
                              local_transfer=transfer, reduced_maximal_minors=minors)
        by_parity = {parity: coefficients(remaining, surviving_columns, parity) for parity in (0, 1)}
        for n in CONTROLS:
            assert [constant + n * slope for constant, slope in by_parity[n % 2]["maximal_minors"]] == (
                by_case[n]["reduced_maximal_minors"])
        result[key] = dict(
            controls=by_case, fixed_outside_ends=fixed_ends, exterior_rows=len(rows), exterior_columns=len(columns),
            exterior_sha256=digest(rows), integral_unit_pivots=len(pivots),
            pivots_sha256=digest(pivots), reduced_columns=surviving_columns,
            remaining_exterior_rows=list(remaining), parities=by_parity)
    return result


def main():
    result = measure(read_pinned("physical_R_freeze.json"), read_pinned("physical_determinants.json"))
    comparison = {}
    for parity in (0, 1):
        d, e = (result[key]["parities"][parity]["determinantal_divisor"] for key in GLUINGS)
        comparison[parity] = dict(d=d, e=e, d_minus_twice_e=d - 2 * e, passes=d == 2 * e)
    print(json.dumps(dict(task="SP4-M2C E46", inputs=PINS, gluings=result, comparison=comparison),
                     indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
