"""Construct and verify the based connector lift for the first E25 band."""

import argparse
from collections import Counter
from hashlib import sha256
from pathlib import Path
import re
from typing import NamedTuple


RELATORS = ("XyyxYYY", "XyxxYXX")


class Edge(NamedTuple):
    source: int
    label: str
    target: int
    row_word: tuple


def inverse(word):
    return tuple(-letter for letter in reversed(word))


def multiply(*words):
    result = []
    for word in words:
        for letter in word:
            if result and result[-1] == -letter:
                result.pop()
            else:
                result.append(letter)
    return tuple(result)


def read_earlier_rows():
    handoffs = Path(__file__).resolve().parents[1] / "research-progress/handoffs"
    text = (handoffs / "RETURN_E23_20261202.md").read_text()
    rows = [(int(index), whisker) for index, whisker in
            re.findall(r"^\| ([12]) \| `([xXyY]+)` \|$", text, re.MULTILINE)]
    assert Counter(index for index, _ in rows) == {1: 19, 2: 4}
    assert rows[0] == (1, "xxxxyyyyyyy") and rows[2] == (1, "xxxxyyyyyy")
    return rows


def free_reduce(word):
    result = []
    for letter in word:
        if result and result[-1] == letter.swapcase():
            result.pop()
        else:
            result.append(letter)
    return "".join(result)


def bouquet(images):
    edges = []
    next_vertex = 1
    for row, word in enumerate(images, start=1):
        source = 0
        for position, letter in enumerate(word, start=1):
            if position == len(word):
                target = 0
                row_word = (row,)
            else:
                target = next_vertex
                next_vertex += 1
                row_word = ()
            edges.append(Edge(source, letter, target, row_word))
            edges.append(Edge(target, letter.swapcase(), source, inverse(row_word)))
            source = target
    return edges, next_vertex


def annotated_lifts(images):
    edges, vertices = bouquet(images)
    parent = list(range(vertices))
    to_parent = [()] * vertices

    def route(vertex):
        word = ()
        while vertex != parent[vertex]:
            word = multiply(word, to_parent[vertex])
            vertex = parent[vertex]
        return vertex, word

    merges = 0
    while True:
        preliminary = {}
        for edge in edges:
            source, source_route = route(edge.source)
            target, target_route = route(edge.target)
            key = source, edge.label
            first = preliminary.get(key)
            if first is None:
                preliminary[key] = edge, source_route, target, target_route
                continue
            old_edge, old_source_route, old_target, old_target_route = first
            if old_target == target:
                continue

            # Bridge the targets via the old edge backwards, the common source
            # class, and the new edge forwards, then transport to representatives.
            bridge = multiply(
                inverse(old_target_route), inverse(old_edge.row_word),
                old_source_route, inverse(source_route), edge.row_word, target_route,
            )
            if old_target < target:
                parent[target] = old_target
                to_parent[target] = inverse(bridge)
            else:
                parent[old_target] = target
                to_parent[old_target] = bridge
            merges += 1
            break
        else:
            break

    assert merges == vertices - 1
    lifts = []
    for letter in "xy":
        edge, source_route, target, target_route = preliminary[0, letter]
        assert target == 0
        lifts.append(multiply(inverse(source_route), edge.row_word, target_route))
    return lifts, vertices, merges


def expand(word, images):
    return free_reduce("".join(
        images[row - 1] if row > 0 else images[-row - 1][::-1].swapcase()
        for row in word
    ))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--word", action="store_true", help="also emit the literal signed rows of D")
    args = parser.parse_args()
    rows = read_earlier_rows()
    images = [free_reduce(whisker + RELATORS[index - 1] + whisker[::-1].swapcase())
              for index, whisker in rows]
    (x_lift, y_lift), vertices, merges = annotated_lifts(images)
    assert expand(x_lift, images) == "x"
    assert expand(y_lift, images) == "y"

    lift = multiply(x_lift * 4, y_lift, inverse(x_lift) * 4)
    first_whisker, third_whisker = rows[0][1], rows[2][1]
    target = free_reduce(first_whisker + third_whisker[::-1].swapcase())
    assert expand(lift, images) == target == "xxxxyXXXX"
    relation = multiply((1,), lift, (-3,), inverse(lift))
    assert expand(relation, images) == ""
    exponents = Counter()
    for row in relation:
        exponents[abs(row)] += 1 if row > 0 else -1
    assert {row: count for row, count in exponents.items() if count} == {1: 1, 3: -1}

    encoded_lift = ",".join(map(str, lift))
    print(f"Bouquet vertices: {vertices}; annotated mergers: {merges}")
    print(f"Lift of x: {len(x_lift)} signed rows; lift of y: {len(y_lift)} signed rows")
    print(f"D: {len(lift)} signed rows, free expansion {target}")
    print(f"D (comma-separated ASCII): SHA-256 {sha256(encoded_lift.encode()).hexdigest()}")
    print("g1 D g3^-1 D^-1: empty free expansion; exponent vector e1 - e3")
    if args.word:
        print(encoded_lift)


if __name__ == "__main__":
    main()
