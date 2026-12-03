"""Exact Whitehead minima for all 1,152 shortest R27 rail lifts."""

import argparse
from collections import Counter, deque
from hashlib import sha256
from itertools import product

from e29_band_word import RELATORS, free_reduce, inverse, multiply, read_earlier_rows
from e42_band_basis import rank_preserving_rose
from e62_primitive import (
    ELIMINATE,
    ambient,
    apply_move,
    cyclic_reduce,
    first_seven,
    signed_digest,
    substitute,
)


SIGNED = tuple(letter for ordinal in range(1, 6) for letter in (ordinal, -ordinal))
INDEX = {letter: index for index, letter in enumerate(SIGNED)}
LIFT_OPTIONS = {"x": (1, 2), "y": (3, 4, 5), "X": (-1, -2)}
CANONICAL = (1, 1, 1, 3, 3, -1, -1, -1, -1)


def stage_seven():
    rows = read_earlier_rows()
    images = [
        free_reduce(whisker + RELATORS[family - 1] + whisker[::-1].swapcase())
        for family, whisker in rows
    ]
    _, labels, generators = rank_preserving_rose(images)
    prior_labels, pairs, relators = first_seven()
    assert labels == prior_labels and pairs[-1] == (8, 9)
    left, right = (generators[row - 1] for row in pairs[-1])
    for stage, petal in enumerate(ELIMINATE):
        word = relators[stage]
        (index,) = (position for position, letter in enumerate(word) if abs(letter) == petal)
        before, after = word[:index], word[index + 1:]
        replacement = (multiply(inverse(before), inverse(after)) if word[index] > 0
                       else multiply(after, before))
        assert ambient(replacement, labels) == labels[petal - 1]
        left = substitute(left, petal, replacement)
        right = substitute(right, petal, replacement)
        for position in range(stage, len(relators)):
            relators[position] = substitute(relators[position], petal, replacement)
        assert not relators[stage]
    assert len(ELIMINATE) == 6 and all(petal not in ELIMINATE for petal in range(1, 6))
    assert all(letter in INDEX for letter in left + right)
    assert len(left) == 39 and len(right) == 135
    assert ambient(left, labels) == images[7] and ambient(right, labels) == images[8]
    assert relators[-1] == multiply(left, CANONICAL, inverse(right), inverse(CANONICAL))
    assert signed_digest(cyclic_reduce(relators[-1])) == (
        "5997a5d70ef4a414689789b3cd0965cb10bb9b6e11ff796817f1aba6ced49bf4"
    )
    difference = free_reduce(rows[7][1] + rows[8][1][::-1].swapcase())
    assert difference == "xxxyyXXXX"
    return left, right, labels, difference


def whitehead_graph(word):
    capacity = [[0] * len(SIGNED) for _ in SIGNED]
    for left, right in zip(word, word[1:] + word[:1]):
        first, second = INDEX[left], INDEX[-right]
        assert first != second  # The word is cyclically reduced.
        capacity[first][second] += 1
        capacity[second][first] += 1
    return capacity


def minimum_cut(capacity, source, sink):
    residual = [row.copy() for row in capacity]
    size = len(residual)
    value = 0
    while True:
        parent = [None] * size
        parent[source] = source
        pending = deque([source])
        while pending and parent[sink] is None:
            vertex = pending.popleft()
            for target, remaining in enumerate(residual[vertex]):
                if remaining and parent[target] is None:
                    parent[target] = vertex
                    pending.append(target)
        if parent[sink] is None:
            side = {vertex for vertex, entry in enumerate(parent) if entry is not None}
            other = set(range(size)) - side
            assert sum(capacity[i][j] for i in side for j in other) == value
            assert all(residual[i][j] >= 0
                       and residual[i][j] + residual[j][i] == capacity[i][j] + capacity[j][i]
                       for i in range(size) for j in range(size))
            divergence = [sum(initial) - sum(current)
                          for initial, current in zip(capacity, residual)]
            expected = [0] * size
            expected[source], expected[sink] = value, -value
            assert divergence == expected
            return value, side

        path = []
        vertex = sink
        while vertex != source:
            previous = parent[vertex]
            path.append((previous, vertex))
            vertex = previous
        amount = min(residual[i][j] for i, j in path)
        for i, j in path:
            residual[i][j] -= amount
            residual[j][i] += amount
        value += amount


def minimize(word):
    moves = 0
    while len(word) > 1:
        capacity = whitehead_graph(word)
        best_change = 0
        best_move = None
        cut_values = []
        for source, multiplier in enumerate(SIGNED):
            value, side = minimum_cut(capacity, source, INDEX[-multiplier])
            change = value - sum(capacity[source])
            assert change <= 0  # The one-vertex cut attains the degree.
            cut_values.append(value)
            if change < best_change:
                best_change = change
                best_move = multiplier, {SIGNED[vertex] for vertex in side}
        if best_move is None:
            return word, moves, tuple(cut_values)
        reduced = apply_move(word, *best_move)
        assert len(reduced) == len(word) + best_change
        word = reduced
        moves += 1
    return word, moves, ()


def serialize(word):
    return ",".join(map(str, word))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--certificates", action="store_true",
                        help="print each lift, its terminal word and its ten minimum cut values")
    args = parser.parse_args()
    left, right, labels, difference = stage_seven()
    records = []
    for lift in product(*(LIFT_OPTIONS[letter] for letter in difference)):
        assert len(lift) == 9 and ambient(lift, labels) == difference
        relator = multiply(left, lift, inverse(right), inverse(lift))
        assert ambient(relator, labels) == ""
        initial = cyclic_reduce(relator)
        terminal, count, cuts = minimize(initial)
        records.append((lift, terminal, count))
        if args.certificates:
            print(lift, "start", len(initial), "terminal", terminal, "cuts", cuts)
    histogram = Counter(len(word) for _, word, _ in records)
    assert len(records) == len({lift for lift, _, _ in records}) == 1152
    assert records[0][0] == CANONICAL and len(records[0][1]) == 31
    assert min(histogram) == 28 and max(histogram) == 139 and histogram[28] == 1
    encoding = ";".join(f"{serialize(lift)}:{serialize(word)}" for lift, word, _ in records)
    digest = sha256(encoding.encode("ascii")).hexdigest()
    assert digest == "1999c69e106bee89ad9b8d3561a8976456e7c3a67754c9ef804f88a7bf4599fd"
    print("Terminal cyclic length histogram:", sorted(histogram.items()))
    print("Shortest terminal record:", min(records, key=lambda record: len(record[1])))
    print("Maximum shortening moves:", max(count for _, _, count in records))
    print("All lift/terminal word records SHA-256:", digest)


if __name__ == "__main__":
    main()
