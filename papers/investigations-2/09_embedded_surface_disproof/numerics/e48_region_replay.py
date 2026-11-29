#!/usr/bin/env python3
"""Check the E48 Fox determinants with checkerboard faces and Bareiss elimination."""

from collections import Counter, defaultdict, deque

from e17_unknotting_witness import faces
from e48_interval_sweep import build, cases, fox_minor, sparse_determinant


def goeritz(pd):
    """Build a reduced Goeritz matrix from the planar rotation system."""
    regions = faces(pd)
    region = {dart: index for index, darts in enumerate(regions) for dart in darts}
    along_edge = defaultdict(list)
    for row, crossing in enumerate(pd, 1):
        for slot, edge in enumerate(crossing):
            along_edge[edge].append(region[row, slot])
    adjacency = defaultdict(set)
    for a, b in along_edge.values():
        adjacency[a].add(b)
        adjacency[b].add(a)

    colors = {0: 0}
    pending = deque([0])
    while pending:
        a = pending.popleft()
        for b in adjacency[a]:
            if b not in colors:
                colors[b] = 1 - colors[a]
                pending.append(b)
            assert colors[b] != colors[a]
    assert len(colors) == len(regions)

    white = {r: i for i, r in enumerate(r for r in sorted(colors) if colors[r] == 0)}
    matrix = [[0] * len(white) for _ in white]
    for row in range(1, len(pd) + 1):
        slots = [slot for slot in range(4) if region[row, slot] in white]
        assert len(slots) == 2 and slots[1] - slots[0] == 2
        a, b = (white[region[row, slot]] for slot in slots)
        incidence = (-1) ** slots[0]
        matrix[a][b] -= incidence
        matrix[b][a] -= incidence
        matrix[a][a] += incidence
        matrix[b][b] += incidence
    return [row[:-1] for row in matrix[:-1]]


def bareiss(matrix):
    """Compute the absolute determinant using fraction-free integer elimination."""
    if not matrix:
        return 1
    size = len(matrix)
    previous = 1
    for k in range(size - 1):
        pivot_row = next((i for i in range(k, size) if matrix[i][k]), None)
        if pivot_row is None:
            return 0
        matrix[k], matrix[pivot_row] = matrix[pivot_row], matrix[k]
        top = matrix[k]
        pivot = top[k]
        for row in matrix[k + 1:]:
            factor = row[k]
            for j in range(k + 1, size):
                row[j], remainder = divmod(row[j] * pivot - factor * top[j], previous)
                assert remainder == 0
            row[k] = 0
        previous = pivot
    return abs(matrix[-1][-1])


def main():
    trefoil = [(1, 4, 2, 5), (3, 6, 4, 1), (5, 2, 6, 3)]
    assert bareiss(goeritz(trefoil)) == 3
    counts = Counter()
    for case in cases():
        words, signs, _, pd = build(*case)
        det = bareiss(goeritz(pd))
        assert det == sparse_determinant(fox_minor(words, signs)), case
        counts[det] += 1
    print(dict(sorted(counts.items())))


if __name__ == '__main__':
    main()
