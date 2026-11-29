#!/usr/bin/env python3
"""Fox determinants of the two shortcut closures at each marked diagram arc."""

import collections
import json
from fractions import Fraction
from hashlib import sha256


WEX = [
    (4, 2, 5, 1), (2, 8, 3, 7), (8, 4, 9, 3), (14, 5, 15, 6),
    (6, 15, 7, 16), (9, 17, 10, 16), (29, 10, 30, 11), (11, 28, 12, 29),
    (21, 12, 22, 13), (13, 20, 14, 21), (24, 17, 25, 18), (18, 32, 19, 31),
    (19, 26, 20, 27), (27, 22, 28, 23), (30, 24, 31, 23), (25, 1, 26, 32),
]
ATLAS = [
    (1, 4, 2, 5), (7, 10, 8, 11), (3, 9, 4, 8), (9, 3, 10, 2),
    (5, 12, 6, 1), (11, 6, 12, 7),
]


def visits_in_arc_order(pd):
    size = 2 * len(pd)
    visits = {}
    for index, (a, b, c, d) in enumerate(pd):
        assert a % size + 1 == c
        visits[a] = (index, True)
        if b % size + 1 == d:
            visits[b] = (index, False)
        else:
            assert d % size + 1 == b
            visits[d] = (index, False)
    assert set(visits) == set(range(1, size + 1))
    return visits


def dual_graph(pd):
    labels = collections.defaultdict(list)
    for index, row in enumerate(pd):
        for slot, edge in enumerate(row):
            labels[edge].append((index, slot))
    twins = {}
    for left, right in labels.values():
        twins[left], twins[right] = right, left
    face_of = {}
    face_count = 0
    for start in twins:
        if start in face_of:
            continue
        dart = start
        while dart not in face_of:
            face_of[dart] = face_count
            index, slot = twins[dart]
            dart = (index, (slot + 1) % 4)
        assert dart == start
        face_count += 1
    assert face_count == len(pd) + 2
    return {edge: tuple(sorted(face_of[dart] for dart in darts))
            for edge, darts in labels.items()}


def route(dual, foot):
    """Shortest simple dual route from some face of the cut to one of the foot."""
    start, end = set(dual[1]), set(dual[foot])
    neighbors = collections.defaultdict(list)
    for edge, (left, right) in sorted(dual.items()):
        if edge in (1, foot) or left == right:
            continue
        neighbors[left].append((edge, right))
        neighbors[right].append((edge, left))
    queue = collections.deque((face, ()) for face in sorted(start))
    seen = set(start)
    while queue:
        face, edges = queue.popleft()
        if face in end:
            return edges
        for edge, neighbor in neighbors[face]:
            if neighbor not in seen:
                seen.add(neighbor)
                queue.append((neighbor, edges + (edge,)))
    raise AssertionError(f"No shortcut route to arc {foot}")


def determinant(matrix):
    rows = [[Fraction(value) for value in row] for row in matrix]
    product = Fraction(1)
    for column in range(len(rows)):
        pivot = next((i for i in range(column, len(rows)) if rows[i][column]), None)
        if pivot is None:
            return 0
        rows[column], rows[pivot] = rows[pivot], rows[column]
        divisor = rows[column][column]
        product *= abs(divisor)
        for row in rows[column + 1:]:
            factor = row[column] / divisor
            if factor:
                for i in range(column + 1, len(rows)):
                    row[i] -= factor * rows[column][i]
    assert product.denominator == 1
    return int(product)


def fox(visits):
    """Use one variable per consecutive underpass interval."""
    if not visits:
        return 1
    under_count = sum(under for _, under in visits)
    matrix = [[0] * under_count for _ in range(under_count)]
    crossing_row = {crossing: i for i, crossing in enumerate(
        crossing for crossing, under in visits if under)}
    assert len(visits) == 2 * len(crossing_row)
    variable = under_count - 1
    for crossing, under in visits:
        row = matrix[crossing_row[crossing]]
        if under:
            row[variable] -= 1
            variable = (variable + 1) % under_count
            row[variable] -= 1
        else:
            row[variable] += 2
    return determinant([row[:-1] for row in matrix[:-1]])


def closure_visits(original, retained_edges, shortcut_edges, shortcut_over):
    """Discard removed visits, and add the visits along the elevated/lowered path."""
    counts = collections.Counter(original[edge][0] for edge in retained_edges)
    new_crossings = {edge: len(original) + edge for edge in shortcut_edges
                     if edge in retained_edges}
    visits = []
    for edge in retained_edges:
        if edge in new_crossings:
            visits.append((new_crossings[edge], shortcut_over))
        visit = original[edge]
        if counts[visit[0]] == 2:
            visits.append(visit)
    visits.extend((new_crossings[edge], not shortcut_over) for edge in shortcut_edges
                  if edge in new_crossings)
    return visits


def shortcut_closures(original, foot, shortcut, over):
    return (
        closure_visits(original, range(1, foot), shortcut[::-1], over),
        closure_visits(original, range(foot, len(original) + 1), shortcut, over),
    )


def analyze(pd):
    original = visits_in_arc_order(pd)
    dual = dual_graph(pd)
    knot = fox(list(original[edge] for edge in sorted(original)))
    result = {"1_after_cut": {"over": (1, knot), "under": (1, knot), "route": ()}}
    for foot in range(2, len(original) + 1):
        shortcut = route(dual, foot)
        record = {"route": shortcut}
        for label, over in (("over", True), ("under", False)):
            record[label] = tuple(fox(visits) for visits in shortcut_closures(
                original, foot, shortcut, over))
        result[str(foot)] = record
    result["1_before_cut"] = {"over": (knot, 1), "under": (knot, 1), "route": ()}
    return knot, result


def main():
    sources = (
        (WEX, "f8102835b2008bc535970e1ac34a868333d2ce338bed21b364bc0ac1c13e5348"),
        (ATLAS, "a4395413b93601930b27799c8516907996536cf09034dae1f164af9fb140e2eb"),
    )
    for diagram, digest in sources:
        compact = json.dumps(diagram, separators=(",", ":")).encode("ascii")
        assert sha256(compact).hexdigest() == digest
    wex_det, wex = analyze(WEX)
    atlas_det, atlas = analyze(ATLAS)
    assert (wex_det, atlas_det) == (1, 9)
    # Standard three-crossing trefoil control in the same PD convention.
    assert analyze([(1, 4, 2, 5), (3, 6, 4, 1), (5, 2, 6, 3)])[0] == 3
    assert wex["13"]["route"] == (20,)
    assert atlas["7"]["route"] == (5,)
    wex_example = shortcut_closures(visits_in_arc_order(WEX), 13, (20,), True)
    atlas_example = shortcut_closures(visits_in_arc_order(ATLAS), 7, (5,), True)
    example = [[(len(visits) // 2, fox(visits)) for visits in pair]
               for pair in (wex_example, atlas_example)]
    assert example == [[(3, 3), (8, 3)], [(2, 1), (1, 1)]]
    print(json.dumps({"WEX": wex, "Atlas": atlas, "example": example}, indent=2))


if __name__ == "__main__":
    main()
