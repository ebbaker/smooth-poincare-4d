#!/usr/bin/env python3
"""Verify a marked presentation's order by the action and a trivial vertex stabilizer.

SP4-M3, 4 December 2026. This reader does not call the coset enumerator.
Edges are the seven named positive generators in the order of the E05 diagram.
"""

import json
from collections import deque
from pathlib import Path
import sys


def inverse(word):
    return tuple(-letter for letter in reversed(word))


def reduce_word(word):
    stack = []
    for letter in word:
        if stack and stack[-1] == -letter:
            stack.pop()
        else:
            stack.append(letter)
    # All callers below use relators, so cyclic reduction preserves the quotient.
    start, stop = 0, len(stack)
    while stop - start >= 2 and stack[start] == -stack[stop - 1]:
        start += 1
        stop -= 1
    return tuple(stack[start:stop])


def verify(row):
    edges = row["positive_edges"]
    size, rank = len(edges), len(edges[0])
    vertices = tuple(range(size))
    assert all(len(edge) == rank for edge in edges)
    backward = []
    for column in zip(*edges):
        assert sorted(column) == list(vertices)
        permutation = [None] * size
        for x, y in enumerate(column):
            permutation[y] = x
        backward.append(permutation)

    def step(x, letter):
        return edges[x][letter - 1] if letter > 0 else backward[-letter - 1][x]

    def apply(x, word):
        for letter in word:
            x = step(x, letter)
        return x

    # Each oriented positive edge represents one Schreier generator. Kill the
    # edges of a spanning tree when reading relators of the stabilizer.
    reached = {0}
    todo = deque([0])
    tree = set()
    signed_letters = [(i, sign) for i in range(1, rank + 1) for sign in (1, -1)]
    while todo:
        x = todo.popleft()
        for i, sign in signed_letters:
            y = step(x, sign * i)
            if y not in reached:
                reached.add(y)
                tree.add((x if sign == 1 else y, i))
                todo.append(y)
    assert len(reached) == size
    labels = {(x, i): x * rank + i for x in vertices for i in range(1, rank + 1)
              if (x, i) not in tree}
    live = set(labels.values())
    relators = set()
    for x in vertices:
        for word in row["relators"]:
            y, trace = x, []
            for letter in word:
                assert 0 < abs(letter) <= rank
                z = step(y, letter)
                edge = (y if letter > 0 else z, abs(letter))
                if edge in labels:
                    trace.append(labels[edge] if letter > 0 else -labels[edge])
                y = z
            assert y == x
            relators.add(reduce_word(trace))
    while live:
        pivot = None
        for word in sorted(relators, key=lambda w: (len(w), w)):
            for i, letter in enumerate(word):
                if word.count(letter) + word.count(-letter) == 1:
                    pivot = word, i, letter
                    break
            if pivot:
                break
        if not pivot:
            raise ValueError(f'{row["case"]} stabilizer has {len(live)} generators left')
        word, i, letter = pivot
        tail = word[i+1:] + word[:i]
        # letter * tail = 1
        replacement = inverse(tail) if letter > 0 else tail
        opposite = inverse(replacement)
        gen = abs(letter)
        new_relators = set()
        relators.remove(word)
        for relation in relators:
            rewritten = []
            for a in relation:
                if a == gen:
                    rewritten.extend(replacement)
                elif a == -gen:
                    rewritten.extend(opposite)
                else:
                    rewritten.append(a)
            new_relators.add(reduce_word(rewritten))
        relators = new_relators
        live.remove(gen)
    assert not any(relators)

    # Trivial stabilizer makes the checked action regular. Exhibit two
    # reflections generating the odd dihedral group, or the order-two group.
    if size > 2:
        p = size // 2
        assert 2*p == size and p % 2
        found = False
        for a in range(1, rank+1):
            for b in range(1, rank+1):
                if apply(0, [a,a]) or apply(0, [b,b]):
                    continue
                x, orbit = 0, set()
                while x not in orbit:
                    orbit.add(x)
                    x = apply(x, [a,b])
                if len(orbit) == p and apply(0, [a]) not in orbit:
                    found = True
        assert found
    else:
        assert size == 2
    print(row['case'], row['slope'], 'order', size, 'trivial stabilizer')


if __name__ == '__main__':
    if not __debug__:
        sys.exit('The certificate reader requires Python assertions. Run without -O.')
    path = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).with_name('terminal_actions.json')
    rows = json.loads(path.read_text())
    expected = [('D6-control', 0, 0, 6), ('T21', 1, -1, 2), ('T21', 2, -1, 18),
                ('T15', 1, -1, 2), ('I3', 1, -1, 30), ('I5prime', 1, -1, 2),
                ('I5prime', 2, -1, 14)]
    if len(rows) == 1 and len(sys.argv) > 1:
        expected = expected[:1]  # Standalone known-answer calibration.
    assert [(r['case'], *r['slope'], len(r['positive_edges'])) for r in rows] == expected
    for row in rows:
        verify(row)
