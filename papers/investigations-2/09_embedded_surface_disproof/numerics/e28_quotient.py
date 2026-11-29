#!/usr/bin/env python3
"""Find and verify a noncommuting meridian pair in a small finite quotient."""

from collections import deque
from hashlib import sha256
from itertools import permutations
import json
from pathlib import Path
import re
import time


SOURCE = (Path(__file__).resolve().parents[2]
          / "07_counterexample_tests/01_examples/notes/E08_SIGNED_INPUT.md")
SOURCE_DIGEST = "f8102835b2008bc535970e1ac34a868333d2ce338bed21b364bc0ac1c13e5348"


def signed_relators():
    block = re.search(r"```json\s+(\[\[.*?\]\])\s+```", SOURCE.read_text(), re.DOTALL)
    pd = json.loads(block.group(1))
    compact = json.dumps(pd, separators=(",", ":")).encode("ascii")
    assert sha256(compact).hexdigest() == SOURCE_DIGEST
    starts = sorted(row[2] for row in pd)
    diagram_size = 2 * len(pd)
    generator = {}
    current = starts[-1]
    for arc in range(1, diagram_size + 1):
        if arc in starts:
            current = arc
        generator[arc] = current
    relators = []
    for incoming, over_1, outgoing, over_2 in pd:
        assert incoming % diagram_size + 1 == outgoing
        assert generator[over_1] == generator[over_2]
        if over_1 % diagram_size + 1 == over_2:
            exponent = 1
        else:
            assert over_2 % diagram_size + 1 == over_1
            exponent = -1
        relators.append((generator[incoming], generator[over_1], generator[outgoing], exponent))
    return generator[1], starts, relators


def perm_mul(left, right):
    return tuple(left[index] for index in right)


def perm_inv(value):
    return tuple(value.index(index) for index in range(len(value)))


def even(value):
    return sum(value[i] > value[j] for i in range(5) for j in range(i + 1, 5)) % 2 == 0


def bits(mask):
    while mask:
        low = mask & -mask
        yield low.bit_length() - 1
        mask ^= low


def search(group, representative, base, starts, relators, seconds=90):
    started = time.process_time()
    coloring_class = sorted({perm_mul(perm_mul(g, representative), perm_inv(g)) for g in group})
    class_size = len(coloring_class)
    indices = {value: i for i, value in enumerate(coloring_class)}
    arcs = {arc: i for i, arc in enumerate(starts)}
    crossing_data = []
    for incoming, over, outgoing, sign in relators:
        crossing_data.append((arcs[incoming], arcs[over], arcs[outgoing], sign))

    move = {}
    for sign in (-1, 1):
        table = []
        for over in coloring_class:
            conjugator = over if sign == 1 else perm_inv(over)
            undo = perm_inv(conjugator)
            table.append([1 << indices[perm_mul(perm_mul(conjugator, under), undo)]
                          for under in coloring_class])
        move[sign] = table

    incidence = [[] for _ in starts]
    for crossing, (i, j, k, _) in enumerate(crossing_data):
        for arc in {i, j, k}:
            incidence[arc].append(crossing)

    states = 0

    def reduce(domains, seeds):
        queue = deque(seeds)
        queued = set(queue)
        while queue:
            crossing = queue.popleft()
            queued.remove(crossing)
            i, j, k, sign = crossing_data[crossing]
            first = middle = last = 0
            for over in bits(domains[j]):
                for under in bits(domains[i]):
                    if i == j and over != under:
                        continue
                    dest = move[sign][over][under]
                    if not dest & domains[k]:
                        continue
                    if (i == k and dest != 1 << under) or (j == k and dest != 1 << over):
                        continue
                    first |= 1 << under
                    middle |= 1 << over
                    last |= dest
            if not first:
                return False
            for arc, narrowed in ((i, first), (j, middle), (k, last)):
                if narrowed != domains[arc]:
                    domains[arc] = narrowed
                    for neighbor in incidence[arc]:
                        if neighbor not in queued:
                            queued.add(neighbor)
                            queue.append(neighbor)
        return True

    def solve(domains, seeds):
        nonlocal states
        states += 1
        if time.process_time() - started >= seconds:
            raise TimeoutError
        if not reduce(domains, seeds):
            return None
        free = [i for i, mask in enumerate(domains) if mask.bit_count() > 1]
        if not free:
            assignment = [coloring_class[mask.bit_length() - 1] for mask in domains]
            meridian = assignment[arcs[base]]
            if any(perm_mul(meridian, value) != perm_mul(value, meridian) for value in assignment):
                return assignment
            return None
        arc = min(free, key=lambda i: (domains[i].bit_count(), -len(incidence[i]), i))
        for value in bits(domains[arc]):
            narrowed = domains.copy()
            narrowed[arc] = 1 << value
            result = solve(narrowed, incidence[arc])
            if result is not None:
                return result
        return None

    domains = [(1 << class_size) - 1] * len(starts)
    domains[arcs[base]] = 1 << indices[representative]
    try:
        solution = solve(domains, range(len(relators)))
        status = "solution" if solution else "exhausted"
    except TimeoutError:
        solution, status = None, "budget expired"
    statistics = {"class_size": class_size, "states": states, "status": status}
    if not solution:
        return statistics, None

    image = dict(zip(starts, solution))
    for incoming, over, outgoing, sign in relators:
        conjugator = image[over] if sign == 1 else perm_inv(image[over])
        assert perm_mul(perm_mul(conjugator, image[incoming]), perm_inv(conjugator)) == image[outgoing]
    m = image[base]
    witness = next(arc for arc in starts if perm_mul(m, image[arc]) != perm_mul(image[arc], m))
    w = image[witness]
    identity = tuple(range(5))
    elements = {identity}
    queue = deque([identity])
    while queue:
        element = queue.popleft()
        for generator in (m, w):
            neighbor = perm_mul(element, generator)
            if neighbor not in elements:
                elements.add(neighbor)
                queue.append(neighbor)
    result = {"base_arc": base, "witness_arc": witness, "images": image,
              "mw": perm_mul(m, w), "wm": perm_mul(w, m), "subgroup_size": len(elements)}
    return statistics, result


def main():
    base, starts, relators = signed_relators()
    alternating = sorted(value for value in permutations(range(5)) if even(value))
    assert len(alternating) == 60
    classes = [
        ("A5, three-cycle", (1, 2, 0, 3, 4)),
        ("A5, five-cycle", (1, 2, 3, 4, 0)),
    ]
    report = {"source_sha256": SOURCE_DIGEST, "signed_relators": relators, "attempts": []}
    for name, representative in classes:
        statistics, solution = search(alternating, representative, base, starts, relators)
        report["attempts"].append({"class": name, **statistics})
        if solution:
            report["quotient"] = name
            report["certificate"] = solution
            break
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
