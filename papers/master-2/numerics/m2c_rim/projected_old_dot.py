"""E37 exact U0 projection survey on the frozen E31 link."""

from collections import defaultdict
from fractions import Fraction
from hashlib import sha256
from heapq import heapify, heappop, heappush
from itertools import combinations
import json

import checkerboard as board


BASELINE = (1776, 72)
COMPONENTS = (("U1", "U0", "K"), ("U0", "K"))
FREEZE_SHA256 = "4969fd191e35f480ef788ab5bad341bf3b26173b91862f7629e316bc83ab8d18"


def factor(matrix):
    """Store the pivot equations and exact elimination operations in pivot order."""
    rows = [row.copy() for row in matrix]
    columns = defaultdict(set)
    for i, row in enumerate(rows):
        for j in row:
            columns[j].add(i)
    heap = [(len(row), i) for i, row in enumerate(rows)]
    heapify(heap)
    pivots = []
    determinant = Fraction(1)
    while heap:
        size, i = heappop(heap)
        row = rows[i]
        if not size or len(row) != size:
            continue
        j = min(row, key=lambda j: (len(columns[j]), abs(row[j]) != 1, j))
        pivot = row[j]
        determinant *= pivot
        operations = []
        for target in sorted(columns[j] - {i}):
            affected = rows[target]
            ratio = Fraction(affected.pop(j), pivot)
            operations.append((target, ratio))
            for k, coefficient in row.items():
                if k == j:
                    continue
                value = affected.get(k, 0) - ratio * coefficient
                if value:
                    affected[k] = value
                    columns[k].add(target)
                else:
                    affected.pop(k, None)
                    columns[k].discard(target)
            if affected:
                heappush(heap, (len(affected), target))
        for k in row:
            columns[k].remove(i)
        pivots.append((i, j, pivot, {k: value for k, value in row.items() if k != j}, operations))
        rows[i] = {}
    assert len(pivots) == len(matrix)
    assert determinant.denominator == 1
    return pivots, abs(int(determinant))


def solve(matrix, pivots, column):
    """Solve for a sparse right-hand side and verify it in the original matrix."""
    rhs = [column.get(i, 0) for i in range(len(matrix))]
    for i, _, _, _, operations in pivots:
        if rhs[i]:
            for target, ratio in operations:
                rhs[target] -= ratio * rhs[i]
    solution = [None] * len(matrix)
    for i, j, pivot, remaining, _ in reversed(pivots):
        residual = rhs[i] - sum(coefficient * solution[k] for k, coefficient in remaining.items())
        solution[j] = Fraction(residual, pivot)
    assert all(sum(value * solution[j] for j, value in row.items()) == column.get(i, 0)
               for i, row in enumerate(matrix))
    return solution


def prepare(words, names, labels, shading, baseline):
    keep, face_of, colors = board.regions(words, names)
    region_count, matrix, digest = board.goeritz(keep, face_of, colors, shading)
    assert labels <= set(keep)
    pivots, determinant = factor(matrix)
    assert determinant == baseline
    faces = sorted(face for face, color in colors.items() if color == shading)
    index = {face: i - 1 for i, face in enumerate(faces)}
    columns = {}
    coefficients = {}
    for label in sorted(labels):
        parity = 0 if colors[face_of[label, 0]] == shading else 1
        a, b = (index[face_of[label, slot]] for slot in (parity, parity + 2))
        if a != b:
            columns[label] = {i: value for i, value in ((a, 1), (b, -1)) if i >= 0}
            coefficients[label] = -2 if parity == 0 else 2

    scaled_products = {}
    for label, column in columns.items():
        solution = solve(matrix, pivots, column)
        for other, other_column in columns.items():
            value = determinant * sum(weight * solution[i] for i, weight in other_column.items())
            assert value.denominator == 1
            scaled_products[other, label] = int(value)
    assert all(scaled_products[b, a] == value for (a, b), value in scaled_products.items())

    def evaluate(switches):
        # det(A + V D V^T) = det(A) det(I + V^T A^-1 V D).
        # Scale the small matrix by abs(det(A)) so its entries are integers.
        active = [label for label in switches if label in columns]
        small = []
        for i, label in enumerate(active):
            row = {}
            for j, other in enumerate(active):
                value = scaled_products[label, other] * coefficients[other]
                if i == j:
                    value += determinant
                if value:
                    row[j] = value
            small.append(row)
        _, scaled_determinant = board.eliminate(small)
        result, remainder = divmod(scaled_determinant * determinant, determinant ** len(active))
        assert remainder == 0
        return result

    control = dict(shading=shading, crossings=len(keep), regions=region_count, determinant=determinant,
                   signed_incidence_sha256=digest)
    return evaluate, control


def direct_rotated_replay(chart, switches):
    switches = set(switches)
    entries = [
        [board.rotate(dart, int(dart[0] in switches)) for dart in map(tuple, cycle)]
        for cycle in chart["component_entries_by_live_slot"]
    ]
    labels = chart["crossing_labels"]
    signs = [(-sign if label in switches else sign)
             for label, sign in zip(labels, chart["crossing_signs"], strict=True)]
    rotated = dict(component_entries_by_live_slot=entries, crossing_labels=labels, crossing_signs=signs)
    words = board.cycles(rotated, board.COMPONENTS)
    replay = []
    for names in COMPONENTS:
        result = board.compare(words, names)
        replay.append(dict(components=names, crossings=result["crossings"], faces=result["faces"],
                           determinant=result["absolute_determinant"],
                           shadings=[dict(color=shade["color"], regions=shade["regions"],
                                          determinant=shade["absolute_determinant"],
                                          signed_incidence_sha256=shade["signed_incidence_sha256"])
                                     for shade in result["checkerboards"]]))
    return replay


def measure(outgoing, frozen):
    assert tuple(outgoing["ordered_components"]) == ("U0", "U1", "U2", "slide", "gamma_u", "gamma_l")
    chart = outgoing["full_chart"]
    words = board.cycles(chart, board.COMPONENTS)
    boxes = sorted(tuple(record["labels"]) for record in frozen["U0"])
    assert boxes and all(len(box) == len(set(box)) == 4 for box in boxes)
    assert len({box[0] for box in boxes}) == len(boxes)
    labels = {label for box in boxes for label in box}
    evaluations = []
    controls = []
    for names, baseline in zip(COMPONENTS, BASELINE, strict=True):
        evaluators, shadings = zip(*(prepare(words, names, labels, shade, baseline) for shade in (0, 1)))
        evaluations.append(evaluators)
        controls.append(dict(components=names, shadings=shadings))

    measurements = []
    overlap_exclusions = []
    for size in (1, 2):
        for group in combinations(boxes, size):
            keys = tuple(box[0] for box in group)
            switches = tuple(sorted(label for box in group for label in box))
            if len(set(switches)) != len(switches):
                overlap_exclusions.append(keys)
                continue
            (d, d_dual), (e, e_dual) = [[evaluate(switches) for evaluate in projection]
                                        for projection in evaluations]
            assert d == d_dual and e == e_dual, keys
            measurements.append(dict(boxes=keys, labels=switches, d=d, e=e, delta=d - 2 * e))

    def preference(record):
        return abs(record["delta"]), len(record["boxes"]), record["labels"]

    selected = min(measurements, key=preference)
    successes = [record for record in measurements if record["delta"] == 0]
    by_pair = {}
    for record in sorted(successes, key=preference):
        by_pair.setdefault((record["d"], record["e"]), record)
    distinct_successes = list(by_pair.values())
    direct_replays = []
    for record in distinct_successes or [selected]:
        replay = direct_rotated_replay(chart, record["labels"])
        assert tuple(item["determinant"] for item in replay) == (record["d"], record["e"])
        direct_replays.append(dict(boxes=record["boxes"], labels=record["labels"], projections=replay))
    return dict(controls=controls, overlap_exclusions=overlap_exclusions, measurements=measurements,
                success_count=len(successes), distinct_successes=distinct_successes, selected=selected,
                direct_replays=direct_replays)


def main():
    chart_path = board.HERE / "outgoing_chart.json"
    freeze_path = board.HERE / "projected_lift_freeze.json"
    outgoing = board.read(chart_path)
    freeze_bytes = freeze_path.read_bytes()
    assert sha256(freeze_bytes).hexdigest() == FREEZE_SHA256
    frozen = json.loads(freeze_bytes)
    assert frozen["E31_file_sha256"] == board.PINS[chart_path]
    assert frozen["old_chart_sha256"] == outgoing["full_chart_sha256"]
    receipt = dict(task="SP4-M2C E37", inputs_sha256={chart_path.name: board.PINS[chart_path],
                                                     freeze_path.name: FREEZE_SHA256})
    receipt.update(measure(outgoing, frozen))
    print(json.dumps(receipt, separators=(",", ":")))


if __name__ == "__main__":
    main()
