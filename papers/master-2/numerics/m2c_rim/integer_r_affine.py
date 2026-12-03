"""E45 arithmetic of the five-strand physical R gate for six finite-field characters."""

from collections import defaultdict
from hashlib import sha256
import json
from math import lcm
from pathlib import Path

from physical_characters import checked_chart


HERE = Path(__file__).resolve().parent
FREEZE = "541f32ad3784c65f53a1b332c4d1c04b8c9e2b1bddab355f4cc4f0b1e5c6e486"
E44 = "41d92dc583a2386c66cb35e7d4b8c0d77e950c4ef013605124af54371df266ec"
NAMES = ("U0", "U1", "R", "K", "upper", "lower")
KEPT = (("U1", "R", "K"), ("R", "K"))
GLUINGS = tuple(zip(KEPT, (False, True), strict=True))
STRANDS = ("A", "X0", "X1", "X2", "X3")
DIRECTIONS = (1, -1, 1, -1, 1)
GATE = set(range(1814, 1822))
MARK = "K mark after 10.0"
IDENTITY = [[int(i == j) for j in range(5)] for i in range(5)]
CONTROLS = ((0, "control"), (1, "plus"), (-1, "minus"))
CHARACTERS = (
    ("E41 F5 (2,2,3)", 5, (2, 2, 3)),
    ("E41 F5 (2,2,4)", 5, (2, 2, 4)),
    ("E41 F5 (2,3,3)", 5, (2, 3, 3)),
    ("E41 F5 (2,4,3)", 5, (2, 4, 3)),
    ("E40 F7 (2,4,2)", 7, (2, 4, 2)),
    ("E40 joint F3 restricted to R", 3, (2, 1, 2)),
)


def digest(data):
    return sha256(json.dumps(data, separators=(",", ":")).encode()).hexdigest()


def pinned(name, expected):
    data = (HERE / name).read_bytes()
    assert sha256(data).hexdigest() == expected, name
    return json.loads(data)


def diagram(record):
    chart = checked_chart(record)
    cycles = {name: list(map(tuple, cycle)) for name, cycle in zip(
        NAMES, chart["component_entries_by_live_slot"], strict=True)}
    return cycles, dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))


def boundary(cycles):
    assert all(label not in GATE for name, cycle in cycles.items() if name != "K"
               for label, _ in cycle)
    knot = cycles["K"]
    runs = []
    for index, (label, _) in enumerate(knot):
        if label not in GATE or knot[index - 1][0] in GATE:
            continue
        end = index + 1
        while end < len(knot) and knot[end][0] in GATE:
            end += 1
        assert end < len(knot)
        runs.append((index, end, knot[index:end]))
    assert sorted(len(run) for _, _, run in runs) == [2, 2, 2, 2, 8]
    copy, = [run for _, _, run in runs if len(run) == 8]
    order = [label for label, _ in copy]
    lanes = {}
    crossing_slots = defaultdict(dict)
    caps, ports = {}, {}
    for start, end, run in runs:
        labels = [label for label, _ in run]
        if run == copy:
            strand = 0
        else:
            lane, = [order.index(label) for label in labels if label in order[:4]]
            strand = lane + 1
            assert sorted(order.index(label) for label in labels) == [lane, 7 - lane]
        direction = DIRECTIONS[strand]
        assert labels[::direction] == sorted(labels, key=order.index)
        lanes[start] = (end, STRANDS[strand])
        caps[STRANDS[strand]] = (knot[start - 1], knot[end])
        ports[STRANDS[strand]] = caps[STRANDS[strand]][::direction]
        for label, slot in run:
            crossing_slots[label][strand] = slot

    outside_knot = []
    index = 0
    while index < len(knot):
        if index in lanes:
            index, cut = lanes[index]
            outside_knot.append(cut)
        else:
            outside_knot.append(knot[index])
            index += 1
    return dict(cycles, K=outside_knot), caps, ports, order, crossing_slots


def projection(cycles, signs, kept, extend=False):
    """Cut before splitting arcs, retaining every end and the based meridian."""
    visits = defaultdict(list)
    for name in kept:
        for event in cycles[name]:
            if isinstance(event, tuple):
                visits[event[0]].append(event)
    surviving = {label for label, pair in visits.items() if len(pair) == 2}
    arcs, incoming, outgoing = [], {}, {}
    for name in kept:
        events = []
        for event in cycles[name]:
            if isinstance(event, str) or event[0] in surviving:
                events.append(event)
            if name == "K" and event == (10, 0):
                events.append(MARK)
        walls = {}
        for event in events:
            if event in STRANDS or (isinstance(event, tuple) and event[1] % 2 == 0):
                walls[event] = len(arcs)
                arcs.append((name, event))
        if walls:
            arc = list(walls.values())[-1]
        else:
            arc = len(arcs)
            arcs.append((name, None))
        for event in events:
            incoming[event] = arc
            arc = walls.get(event, arc)
            outgoing[event] = arc

    rows = []
    for label in sorted(surviving):
        under, over = sorted(visits[label], key=lambda visit: visit[1] % 2)
        assert under[1] % 2 == 0 and over[1] % 2 == 1
        rows.append((incoming[under], incoming[over], outgoing[under], signs[label]))
    mark = outgoing[MARK]
    assert arcs[mark][0] == "K"
    added = None
    if extend:
        added = len(arcs)
        arcs.append(("U1", "centralizing meridian"))

    ends = None
    if all(strand in incoming for strand in STRANDS):
        pairs = [(incoming[strand], outgoing[strand])[::direction]
                 for strand, direction in zip(STRANDS, DIRECTIONS, strict=True)]
        ends = list(map(list, zip(*pairs, strict=True)))
    return arcs, rows, mark, added, ends


def linear_row(terms, prime):
    row = {}
    for arc, value in terms:
        row[arc] = (row.get(arc, 0) + value) % prime
    return {arc: value for arc, value in row.items() if value}


def transport(change, over, sign, t_change, t_over, prime):
    """Offset of (t_over, over)^(-sign) (t_change, change) (t_over, over)^sign."""
    scale = pow(t_over, -sign, prime)
    shift = (1 - t_change) * (pow(t_over, -1, prime) if sign == 1 else -1)
    return (scale * change - shift * over) % prime


def evaluated(presentation, character, prime):
    arcs, crossings, mark, added, _ = presentation
    multiplier = [character[name] for name, _ in arcs]
    rows = []
    for under, over, out, sign in crossings:
        coefficients = (
            (out, 1),
            (under, -transport(1, 0, sign, multiplier[under], multiplier[over], prime)),
            (over, -transport(0, 1, sign, multiplier[under], multiplier[over], prime)),
        )
        rows.append(linear_row(coefficients, prime))
    if added is not None:
        rows.append(linear_row(((mark, 1 - multiplier[added]), (added, multiplier[mark] - 1)), prime))
    return rows


def extend_echelon(pivots, rows, prime):
    for row in rows:
        row = row.copy()
        while row:
            head = max(row)
            scale = row[head]
            if head not in pivots:
                reciprocal = pow(scale, -1, prime)
                pivots[head] = {col: value * reciprocal % prime for col, value in row.items()}
                break
            for col, value in pivots[head].items():
                value = (row.get(col, 0) - scale * value) % prime
                if value:
                    row[col] = value
                else:
                    row.pop(col, None)


def size(generators, relations, rank, prime):
    nullity = generators - rank
    return dict(generators=generators, relations=relations, rank=rank, nullity=nullity,
                assignments=prime ** nullity)


def full_control(presentation, character, prime):
    rows = evaluated(presentation, character, prime)
    pivots = {}
    extend_echelon(pivots, sorted(rows, key=len), prime)
    return size(len(presentation[0]), len(rows), len(pivots), prime)


def prepare(presentation, character, prime):
    arcs, _, mark, added, ends = presentation
    end_arcs = sorted({arc for side in ends for arc in side})
    assert len(end_arcs) == 2 * len(STRANDS)
    order = end_arcs + sorted(set(range(len(arcs))) - set(end_arcs))
    column = {arc: col for col, arc in enumerate(order)}
    rows = [{column[arc]: value for arc, value in row.items()}
            for row in evaluated(presentation, character, prime)]
    pivots = {}
    extend_echelon(pivots, sorted(rows, key=len), prime)
    boundary_rows = {head: row for head, row in sorted(pivots.items()) if head < len(end_arcs)}
    interior_rank = len(pivots) - len(boundary_rows)
    return dict(generators=len(arcs), relations=len(rows), interior_rank=interior_rank,
                exterior_rank=len(pivots), boundary_arcs=[arcs[arc] for arc in end_arcs],
                boundary_columns=[[column[arc] for arc in side] for side in ends],
                boundary_pivots=boundary_rows, marked_K_arc=arcs[mark],
                adjoined_meridian=arcs[added] if added is not None else None,
                row_sha256=digest(rows), echelon_sha256=digest(pivots))


def glue(exterior, operator, prime):
    inlet, outlet = exterior["boundary_columns"]
    equations = [linear_row([(out, 1)] + [(arc, -coeff) for arc, coeff in
                                         zip(inlet, row, strict=True)], prime)
                 for out, row in zip(outlet, operator, strict=True)]
    pivots = exterior["boundary_pivots"].copy()
    extend_echelon(pivots, equations, prime)
    return size(exterior["generators"], exterior["relations"] + len(equations),
                exterior["interior_rank"] + len(pivots), prime)


def case_matrix(order, slots, signs, prime, t):
    """Read the eight oriented crossings directly, with sign reversal on 0 and 2."""
    state = [row.copy() for row in IDENTITY]
    for label in order:
        under, over = sorted(slots[label], key=lambda strand: slots[label][strand] % 2)
        assert slots[label][under] % 2 == 0 and slots[label][over] % 2 == 1
        state[under] = [transport(a, b, signs[label] * DIRECTIONS[under], t, t, prime)
                        for a, b in zip(state[under], state[over], strict=True)]
    return state


def action(prime, t):
    q = pow(t, -1, prime)
    a = [1] + [(1 - q) * sign % prime for sign in (-1, 1, -1, 1)]
    return [a] + [[((1 - q) * value + q * (j == k)) % prime
                   for k, value in enumerate(a)] for j in range(1, 5)]


def multiply(left, right, prime):
    return [[sum(a * b for a, b in zip(row, col, strict=True)) % prime
             for col in zip(*right, strict=True)] for row in left]


def closed_power(exponent, t, prime):
    q = pow(t, -1, prime)
    scale = pow(q, exponent, prime)
    h = (0, -1, 1, -1, 1)
    first = [1] + [(1 - scale) * sign % prime for sign in h[1:]]
    coefficient = (1 - scale) - exponent * (1 - q) * scale
    rest = [[((1 - scale) * (k == 0) + coefficient * sign + scale * (j == k)) % prime
             for k, sign in enumerate(h)] for j in range(1, 5)]
    return [first] + rest


def powers(matrix, prime, t):
    # A prime times the order of t is a bound by the scalar and unipotent factors.
    result = [IDENTITY]
    current = matrix
    while current != IDENTITY:
        assert len(result) < prime * (prime - 1), "claimed period bound"
        result.append(current)
        current = multiply(matrix, current, prime)
    assert all(operator == closed_power(exponent, t, prime)
               for exponent, operator in enumerate(result))
    assert current == closed_power(len(result), t, prime)
    return result, current


def main():
    frozen = pinned("physical_R_freeze.json", FREEZE)
    archived = pinned("physical_characters.json", E44)["released_tests"]["R"]
    assert archived["freeze_sha256"] == FREEZE
    archive_cases = archived["cases"]
    raw = {name: diagram(frozen["cases"][name]) for _, name in CONTROLS}
    clipped = {name: boundary(cycles) for name, (cycles, _) in raw.items()}
    exterior, caps, ports, order, _ = clipped["control"]
    assert all(record[:4] == clipped["control"][:4] for record in clipped.values())
    signs = {label: sign for label, sign in raw["control"][1].items() if label not in GATE}
    assert all(sign == other[label] for _, other in raw.values() for label, sign in signs.items())
    presentations = [projection(exterior, signs, kept, extend) for kept, extend in GLUINGS]
    names = ("actual", "centralizing")
    cases = {name: [projection(*raw[name], kept, extend) for kept, extend in GLUINGS]
             for _, name in CONTROLS}
    receipt = dict(task="SP4-M2C E45", freeze_sha256=FREEZE, E44_sha256=E44,
                   charts={name: frozen["cases"][name]["full_chart_sha256"] for _, name in CONTROLS},
                   positive_cycle_ends=caps, stack_ends=ports, copy_crossing_order=order,
                   exterior_sha256=digest(exterior), controls={}, characters={})
    prepared = {}
    for label, prime, values in CHARACTERS:
        character = dict(zip(KEPT[0], values, strict=True))
        plus = action(prime, character["K"])
        fixed = [prepare(pres, character, prime) for pres in presentations]
        prepared[label] = (prime, character, plus, fixed)
        calibrated = {}
        for exponent, name in CONTROLS:
            archive_case = archive_cases[name]
            assert archive_case["full_chart_sha256"] == receipt["charts"][name]
            reference = archive_case["tests"][label]
            assert (reference["prime"], reference["character"]) == (prime, character)
            operator = case_matrix(order, clipped[name][4], raw[name][1], prime, character["K"])
            if exponent == -1:
                assert multiply(operator, plus, prime) == multiply(plus, operator, prime) == IDENTITY
            else:
                assert operator == (plus if exponent else IDENTITY)
            controls = {}
            for kind, pres, ext in zip(names, cases[name], fixed, strict=True):
                original = full_control(pres, character, prime)
                assert all(value == reference[kind][key] for key, value in original.items())
                stitched = glue(ext, operator, prime)
                assert stitched["nullity"] == original["nullity"], (name, label, kind)
                for key in ("generators", "relations", "rank"):
                    assert stitched[key] + len(GATE) - len(STRANDS) == original[key]
                controls[kind] = dict(original=original, glued=stitched)
            calibrated[name] = dict(exponent=exponent, matrix=operator, **controls)
        receipt["controls"][label] = calibrated

    # No non-control residue is evaluated until all 18 original and cut controls agree.
    for label, (prime, character, matrix, fixed) in prepared.items():
        operators, return_matrix = powers(matrix, prime, character["K"])
        table = []
        for residue, operator in enumerate(operators):
            actual, centralizing = [glue(ext, operator, prime) for ext in fixed]
            table.append(dict(residue=residue, actual_rank=actual["rank"],
                              centralizing_rank=centralizing["rank"],
                              actual_nullity=actual["nullity"], centralizing_nullity=centralizing["nullity"],
                              separates=actual["nullity"] != centralizing["nullity"]))
        receipt["characters"][label] = dict(prime=prime, character=character, matrix=matrix,
            period=len(operators), power_at_period=return_matrix, powers_sha256=digest(operators),
            exterior=dict(zip(names, fixed, strict=True)), table=table,
            agreeing_residues=[row["residue"] for row in table if not row["separates"]])

    characters = receipt["characters"]
    common = lcm(*(trial["period"] for trial in characters.values()))
    witnesses = [[label for label, trial in characters.items()
                  if trial["table"][n % trial["period"]]["separates"]] for n in range(common)]
    f5 = [trial for trial in characters.values() if trial["prime"] == 5]
    f5_period = lcm(*(trial["period"] for trial in f5))
    f5_agreement = [n for n in range(f5_period)
                    if all(n % trial["period"] in trial["agreeing_residues"] for trial in f5)]
    receipt["common_coverage"] = dict(period=common, F5_agreement=dict(period=f5_period, residues=f5_agreement),
        covered=sum(bool(witness) for witness in witnesses),
        uncovered=[n for n, witness in enumerate(witnesses) if not witness], witnesses=witnesses)
    print(json.dumps(receipt, separators=(",", ":")))


if __name__ == "__main__":
    main()
