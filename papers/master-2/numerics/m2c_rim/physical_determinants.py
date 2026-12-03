"""E43 independent checkerboard determinants for the sealed R and U0 charts."""

from argparse import ArgumentParser
from collections import Counter
from fractions import Fraction
from hashlib import sha256
from heapq import heapify, heappop, heappush
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent
ESD = HERE.parents[2] / "investigations-2" / "09_embedded_surface_disproof" / "numerics"
OUTGOING_PIN = "8b6776b02aaa265fbe8d9c7842fabd04985274545f9c0d3d1383540418b25a57"
PROJECTED_PIN = "fa53c73d1113ee9cb575241d10b4b0cb52f430b8c108d3700e82974297d5eefd"
POSITIVE_PIN = "cda9656ee20a2c2e4e4508e3e7359357bfe54e1ee3ec767a423b201b206d1bbf"
CASES = ("plus", "minus", "control")
NAMES = ("U0", "U1", "R", "K", "upper", "lower")


def require(condition, reason):
    if not condition:
        raise ValueError(reason)


def digest(value):
    return sha256(json.dumps(value, separators=(",", ":")).encode()).hexdigest()


def read_pin(path, pin):
    raw = path.read_bytes()
    actual = sha256(raw).hexdigest()
    require(actual == pin, f"{path.name}: expected byte SHA-256 {pin}, found {actual}")
    return json.loads(raw)


def turn(dart, quarter_turns):
    crossing, slot = dart
    return crossing, (slot + quarter_turns) % 4


def edges(cycles):
    pairs = {}
    for cycle in cycles:
        for i, incoming in enumerate(cycle):
            tail, head = turn(incoming, 2), cycle[(i + 1) % len(cycle)]
            require(tail != head and tail not in pairs and head not in pairs,
                    f"reused edge dart at {tail}, {head}")
            pairs[tail], pairs[head] = head, tail
    return pairs


def validate_chart(chart, components):
    cycles = tuple(tuple(map(tuple, word)) for word in chart["component_entries_by_live_slot"])
    require(len(cycles) == components and all(cycles), f"expected {components} nonempty cycles")
    labels = chart["crossing_labels"]
    require(labels == sorted(set(labels)), "crossing labels are not canonical")
    visits = {dart for cycle in cycles for dart in cycle}
    require(len(visits) == sum(map(len, cycles)) == 2 * len(labels), "duplicate or missing incoming visits")
    signs = []
    for label in labels:
        under = [slot for slot in (0, 2) if (label, slot) in visits]
        over = [slot for slot in (1, 3) if (label, slot) in visits]
        require(len(under) == len(over) == 1, f"invalid incoming slots at crossing {label}")
        signs.append(1 if (under[0] == 0) != (over[0] == 1) else -1)
    require(signs == chart["crossing_signs"], "crossing signs disagree with incoming slots")
    pairs = edges(cycles)
    ordered_pairs = sorted((dart, mate) for dart, mate in pairs.items() if dart < mate)
    edge_ids = {dart: i for i, pair in enumerate(ordered_pairs) for dart in pair}
    require([[edge_ids[label, s] for s in range(4)] for label in labels] == chart["pd"],
            "canonical PD edges disagree with oriented cycles")
    return cycles


def projection(cycles, retained):
    visits = Counter(label for i in retained for label, _ in cycles[i])
    labels = sorted(label for label, count in visits.items() if count == 2)
    keep = set(labels)
    return labels, [tuple(dart for dart in cycles[i] if dart[0] in keep) for i in retained]


def face_data(labels, cycles):
    if not labels:
        require(len(cycles) == 1, "crossingless projection with multiple components")
        return {}, [0, 1]
    require(all(cycles), "projection has a crossingless component")
    pairs = edges(cycles)
    sectors = {}
    count = 0
    for start in sorted(pairs):
        if start in sectors:
            continue
        dart = start
        while dart not in sectors:
            sectors[dart] = count
            dart = turn(pairs[dart], 1)
        require(dart == start, f"face traversal failed to close at {start}")
        count += 1
    require(count == len(labels) + 2, "Euler characteristic differs from a connected planar projection")

    adjacency = [set() for _ in range(count)]
    for dart, mate in pairs.items():
        adjacency[sectors[dart]].add(sectors[mate])
    colors = [None] * count
    colors[0] = 0
    to_visit = [0]
    for face in to_visit:
        for neighbor in sorted(adjacency[face]):
            expected_color = 1 - colors[face]
            if colors[neighbor] is None:
                colors[neighbor] = expected_color
                to_visit.append(neighbor)
            require(colors[neighbor] == expected_color, "projection faces are not checkerboard colorable")
    require(len(to_visit) == count, "face graph is disconnected")
    return sectors, colors


def goeritz(labels, sectors, colors, shade):
    faces = [face for face, color in enumerate(colors) if color == shade]
    indices = {face: i for i, face in enumerate(faces)}
    matrix = [Counter() for _ in faces]
    incidences = []
    for label in labels:
        # A dart reached after the turn bounds the sector that starts one slot earlier.
        corners = [sectors[label, (slot + 1) % 4] for slot in range(4)]
        opposite = [slot for slot, face in enumerate(corners) if colors[face] == shade]
        require(opposite in ([0, 2], [1, 3]), f"non-opposite like-colored sectors at {label}")
        a, b = [corners[slot] for slot in opposite]
        weight = 1 if opposite[0] == 0 else -1
        incidences.append((label, a, b, weight))
        x, y = indices[a], indices[b]
        matrix[x][x] += weight
        matrix[y][y] += weight
        matrix[x][y] -= weight
        matrix[y][x] -= weight
    reduced = [{i - 1: value for i, value in sorted(row.items()) if i and value} for row in matrix[1:]]
    return reduced, digest(incidences)


def set_entry(rows, i, j, value):
    if value:
        rows[i][j] = rows[j][i] = value
    else:
        rows[i].pop(j, None)
        rows[j].pop(i, None)


def exact_determinant(matrix):
    """Eliminate symmetric Schur complements using exact rational arithmetic."""
    rows = {i: dict(row) for i, row in enumerate(matrix)}
    heap = [(len(row), i) for i, row in rows.items() if i in row]
    heapify(heap)
    product = Fraction(1)
    while rows:
        while heap:
            size, pivot_row = heappop(heap)
            if pivot_row in rows and pivot_row in rows[pivot_row] and len(rows[pivot_row]) == size:
                break
        else:
            # All remaining diagonals vanish. Add a partner's row and column
            # to the pivot's row and column, a determinant-one congruence.
            pivot_row = next((i for i, row in rows.items() if row), None)
            if pivot_row is None:
                return 0
            partner = min(rows[pivot_row])
            diagonal = 2 * rows[pivot_row][partner]
            for j, entry in list(rows[partner].items()):
                if j != pivot_row:
                    set_entry(rows, pivot_row, j, rows[pivot_row].get(j, 0) + entry)
            rows[pivot_row][pivot_row] = diagonal

        row = rows.pop(pivot_row)
        pivot = row.pop(pivot_row)
        product *= pivot
        neighbors = sorted(row)
        for i in neighbors:
            del rows[i][pivot_row]
        for n, i in enumerate(neighbors):
            factor = Fraction(row[i], pivot)
            for j in neighbors[n:]:
                set_entry(rows, i, j, rows[i].get(j, 0) - factor * row[j])
            if i in rows[i]:
                heappush(heap, (len(rows[i]), i))
    require(product.denominator == 1, "integral matrix has a nonintegral determinant")
    return product.numerator


def measure(cycles, slots):
    labels, projected = projection(cycles, slots)
    sectors, colors = face_data(labels, projected)
    boards = []
    for shade in (0, 1):
        matrix, incidence_pin = goeritz(labels, sectors, colors, shade)
        boards.append(dict(shade=shade, reduced_size=len(matrix),
                           determinant=exact_determinant(matrix), incidence_sha256=incidence_pin,
                           reduced_matrix_sha256=digest(matrix)))
    determinant = abs(boards[0]["determinant"])
    require(determinant == abs(boards[1]["determinant"]), f"the two shadings disagree for slots {slots}")
    return dict(slots=slots, crossings=len(labels), faces=len(colors),
                determinant=determinant, checkerboards=boards)


def compare(cycles, slots, drilled_slot=1):
    drilled = measure(cycles, slots)
    deleted = measure(cycles, tuple(slot for slot in slots if slot != drilled_slot))
    d, e = drilled["determinant"], deleted["determinant"]
    return dict(d=d, e=e, twice_e=2 * e, delta=d - 2 * e, drilled=drilled, deleted=deleted)


def controls():
    results = {}
    for filename, pin, expected in (
        ("outgoing_chart.json", OUTGOING_PIN, ((6, 3), (144, 8), (1776, 72), (52736, 3328))),
        ("projected_joint_freeze.json", PROJECTED_PIN, ((6, 3), (16, 8), (8976, 4488), (1664, 2240))),
    ):
        archive = read_pin(HERE / filename, pin)
        chart = archive["full_chart"]
        require(digest(chart) == archive["full_chart_sha256"], f"invalid canonical hash on {filename}")
        cycles = validate_chart(chart, 6)
        cases = {}
        for (name, slots), pair in zip((
            ("neither", (1, 3)), ("R", (1, 2, 3)), ("U0", (0, 1, 3)), ("both", (0, 1, 2, 3)),
        ), expected, strict=True):
            comparison = compare(cycles, slots)
            require((comparison["d"], comparison["e"]) == pair, f"{filename} {name} control disagrees")
            cases[name] = comparison
        results[filename] = dict(bytes_sha256=pin, full_chart_sha256=digest(chart), cases=cases)

    positive_file = "e145_positive_pair.json"
    archive = read_pin(ESD / positive_file, POSITIVE_PIN)
    cases = {}
    for name in ("initial", "endpoint"):
        comparison = compare(validate_chart(archive[name], 2), (0, 1), drilled_slot=0)
        require((comparison["d"], comparison["e"]) == (6, 3), f"{name} positive control disagrees")
        cases[name] = comparison
    results[positive_file] = dict(bytes_sha256=POSITIVE_PIN, cases=cases)
    hopf = (((1, 0), (2, 3)), ((1, 3), (2, 0)))
    results["elementary_hopf"] = compare(hopf, (0, 1), drilled_slot=0)
    require((results["elementary_hopf"]["d"], results["elementary_hopf"]["e"]) == (2, 1),
            "elementary Hopf control disagrees")
    return results


def trial(carrier, pin, slots):
    filename = f"physical_{carrier}_freeze.json"
    frozen = read_pin(HERE / filename, pin)
    require(set(frozen["cases"]) == set(CASES), f"{filename} has the wrong case keys")
    measurements = {}
    for name in CASES:
        record = frozen["cases"][name]
        chart = record["full_chart"]
        chart_pin = digest(chart)
        require(chart_pin == record["full_chart_sha256"], f"invalid canonical hash for {carrier} {name}")
        try:
            measurements[name] = dict(full_chart_sha256=chart_pin, **compare(validate_chart(chart, 6), slots))
        except (ValueError, KeyError) as error:
            raise ValueError(f"{carrier} {name}: {error}") from error
    return dict(file=filename, bytes_sha256=pin, cases=measurements)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--r-sha256", help="byte SHA-256 of the released R freeze")
    parser.add_argument("--u0-sha256", help="byte SHA-256 of the released U0 freeze")
    args = parser.parse_args()
    if args.u0_sha256 and not args.r_sha256:
        parser.error("measure R before U0 by also supplying --r-sha256")
    receipt = dict(task="SP4-M2C E43", full_chart_slot_names=NAMES, controls=controls(), trials={})
    if args.r_sha256:
        receipt["trials"]["R"] = trial("R", args.r_sha256, (1, 2, 3))
    if args.u0_sha256:
        receipt["trials"]["U0"] = trial("U0", args.u0_sha256, (0, 1, 3))
    print(json.dumps(receipt, indent=2))


if __name__ == "__main__":
    main()
