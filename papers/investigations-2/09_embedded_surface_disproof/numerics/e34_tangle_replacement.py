#!/usr/bin/env python3
"""Screen a bounded list of oriented rational replacements by the exact Jones polynomial."""
from collections import defaultdict, deque
import itertools
import json

from e04a_skein_replay import determinant_from_euler, summarize
import e17_unknotting_witness as e17
from e34_signed_torsion import RIGHT_TREFOIL


UNKNOT_EULER = {-1: 1, 1: 1}


def reduce_path(pd, max_states, all_states=False):
    """Enumerate triangle moves and supported Reidemeister deletions."""
    visits, hands = e17.signed_visits(pd)
    start = (tuple(visits), tuple(hands.values()))
    queue = deque([(start, ())])
    seen = {start}
    while queue and len(seen) <= max_states:
        state, path = queue.popleft()
        visits, signs = state
        if not signs:
            raise ValueError("Unexpected empty state in the queue")
        pd = e17.planar_diagram(visits, dict(enumerate(signs, 1)))
        if all_states:
            yield pd, path
        for face in e17.faces(pd):
            size = len(face)
            rows = tuple(row for row, _ in face)
            if len(set(rows)) != size or size > 3:
                continue
            edges = tuple(pd[row - 1][slot] for row, slot in face)
            if size == 1:
                remove = True
            elif size == 2:
                remove = (face[0][1] % 2 != face[1][1] % 2
                          and sum(signs[row - 1] for row in rows) == 0)
                if not remove:
                    continue
            else:
                remove = False
                parity = {(s % 2, (face[(i + 1) % 3][1] - 1) % 2) for i, (_, s) in enumerate(face)}
                if not {(0, 0), (1, 1)} <= parity:
                    continue
            if remove:
                def renumber(c):
                    label = abs(c)
                    return (1 if c > 0 else -1) * (label - sum(r < label for r in rows))
                nextv = tuple(renumber(c) for c in visits if abs(c) not in rows)
                nexts = tuple(sign for i, sign in enumerate(signs, 1) if i not in rows)
            else:
                nextv = list(visits)
                for edge in edges:
                    i, j = edge - 1, edge % len(visits)
                    nextv[i], nextv[j] = nextv[j], nextv[i]
                nextv, nexts = tuple(nextv), signs
            nxt = (nextv, nexts)
            if nxt not in seen:
                seen.add(nxt)
                newp = path + ((size, rows, edges),)
                if not nexts:
                    yield None, newp
                    return
                if remove:
                    queue.appendleft((nxt, newp))
                else:
                    queue.append((nxt, newp))


def endpoints(pd):
    ends = defaultdict(list)
    for row, crossing in enumerate(pd):
        for slot, edge in enumerate(crossing):
            ends[edge].append((row, slot))
    twins = {}
    for first, second in ends.values():
        twins[first], twins[second] = second, first
    return twins


def connected(subset, near):
    pending = 1 << ((subset & -subset).bit_length() - 1)
    seen = 0
    while pending:
        bit = pending & -pending
        pending ^= bit
        seen |= bit
        pending |= near[bit.bit_length() - 1] & subset & ~seen
    return seen == subset


def tangles(pd):
    """Find four-ended subdiagrams with a verified sequence of outer twists."""
    twins = endpoints(pd)
    n = len(pd)
    near = [0] * n
    neighbors = []
    for r in range(n):
        edges = [1 << twins[(r, s)][0] for s in range(4)]
        neighbors.append(edges)
        for e in edges:
            near[r] |= e

    def peel(subset, active, known):
        if subset == 0:
            return []
        if subset in known:
            return None
        known.add(subset)
        for row in active:
            out = tuple(i for i, bit in enumerate(neighbors[row]) if not bit & subset)
            if len(out) == 4 and subset.bit_count() == 1:
                return [(row, out)]
            if len(out) != 2 or (out[1] - out[0]) % 2 == 0:
                continue
            new_set = subset ^ (1 << row)
            new_active = (active - {row}) | {twins[row, s][0] for s in range(4) if s not in out}
            rest = peel(new_set, new_active, known)
            if rest is not None:
                return [(row, out)] + rest
        return None

    full = (1 << n) - 1
    for subset in range(1, full):
        if subset.bit_count() >= n - 1:
            continue
        legs = []
        rset = subset
        while rset:
            bit = rset & -rset
            rset ^= bit
            row = bit.bit_length() - 1
            legs.extend((row, slot) for slot, bit in enumerate(neighbors[row]) if not bit & subset)
            if len(legs) > 4:
                break
        if len(legs) != 4 or not connected(subset, near) or not connected(full ^ subset, near):
            continue
        certificate = peel(subset, {r for r, s in legs}, set())
        if certificate is None:
            continue
        boundary = [min(legs)]
        dart = boundary[0]
        while True:
            row, slot = dart if dart in legs else twins[dart]
            dart = (row, (slot + 1) % 4)
            if dart == boundary[0]:
                break
            if dart in legs:
                boundary.append(dart)
        if len(boundary) != 4:
            continue
        yield subset, boundary, certificate


def is_out(pd, r, s):
    if s % 2 == 0:
        return s == 2
    size = 2 * len(pd)
    return pd[r][(s + 2) % 4] % size + 1 == pd[r][s]


def determinant(pd):
    visits, _ = e17.signed_visits(pd)
    seg = next(c - 1 for c in reversed(visits) if c > 0)
    mat = [[0] * len(pd) for _ in pd]
    for visit in visits:
        if visit > 0:
            previous, seg = seg, visit - 1
            mat[seg][previous] += 1
            mat[seg][seg] += 1
        else:
            mat[-visit - 1][seg] -= 2
    # Set the final generator to zero for the reduced Fox determinant.
    mat = [row[:-1] for row in mat[:-1]]
    previous_pivot = 1
    for col in range(len(mat) - 1):
        pivot_row = next((row for row in range(col, len(mat)) if mat[row][col]), None)
        if pivot_row is None:
            return 0
        mat[pivot_row], mat[col] = mat[col], mat[pivot_row]
        pivot = mat[col][col]
        for row in range(col + 1, len(mat)):
            for index in range(col + 1, len(mat)):
                entry = mat[row][index] * pivot - mat[row][col] * mat[col][index]
                assert entry % previous_pivot == 0
                mat[row][index] = entry // previous_pivot
        previous_pivot = pivot
    return abs(mat[-1][-1])


def build_replacement(pd, subset, legs, base, word):
    kept_rows = [r for r in range(len(pd)) if not (subset & (1 << r))]
    retained = [list(pd[r]) for r in kept_rows]
    edges = [pd[r][s] for r, s in legs]
    incoming = [not is_out(pd, *dart) for dart in legs]

    first_new_label = 2 * len(pd) + 1
    second_new_label = first_new_label + 1
    pairings = (
        [first_new_label, first_new_label, second_new_label, second_new_label],
        [first_new_label, second_new_label, second_new_label, first_new_label],
    )
    core_arcs = pairings[base]
    boundaries = core_arcs[:]
    permutation = list(range(4))
    old_rows = len(retained)
    fresh = second_new_label + 1
    for i, sign in word:
        j = i + 1
        row = [fresh, fresh + 1, boundaries[j], boundaries[i]]
        boundaries[i:j + 1] = row[:2]
        retained.append(row if sign > 0 else row[1:] + row[:1])
        fresh += 2
        permutation[i], permutation[j] = permutation[j], permutation[i]
    pairs = defaultdict(list)
    for i, j in enumerate(permutation):
        pairs[core_arcs[j]].append(i)
    if any(incoming[i] == incoming[j] for i, j in pairs.values()):
        return None
    merges = {}
    attach = {}
    for inside, outside in zip(boundaries, edges):
        if inside in attach:
            merges[outside] = attach[inside]
        else:
            attach[inside] = outside
    for r in range(old_rows):
        retained[r] = [merges.get(edge, edge) for edge in retained[r]]
    for r in range(old_rows, len(retained)):
        retained[r] = [attach.get(edge, edge) for edge in retained[r]]

    twins = endpoints(retained)
    dart = (0, 2)
    arrival = set()
    edge_labels = {}
    while dart not in edge_labels:
        target = twins[dart]
        edge = len(arrival) + 1
        arrival.add(target)
        edge_labels[dart] = edge_labels[target] = edge
        dart = (target[0], (target[1] + 2) % 4)
    if len(edge_labels) != 4 * len(retained):
        return None
    out = []
    for new_row, old_row in enumerate(kept_rows):
        for slot in range(4):
            assert ((new_row, slot) not in arrival) == is_out(pd, old_row, slot)
    for row in range(len(retained)):
        under_in = 0 if (row, 0) in arrival else 2
        out.append([edge_labels[(row, (slot + under_in) % 4)] for slot in range(4)])
    e17.faces(out)
    return out


def slopes(crossings):
    """Keep the first word for each primitive pair in a bounded twist list."""
    zero, infinity = (0, 1), (1, 0)
    queue = deque([(1, zero, ()), (0, infinity, ())])
    seen = {zero, infinity}
    while queue:
        base, value, word = queue.popleft()
        yield base, value, word
        if len(word) >= crossings:
            continue
        a, b = value
        for direction, sign in itertools.product((0, 1), (-1, 1)):
            neighbor = (a + sign * b, b) if direction == 0 else (a, b - sign * a)
            numerator, denominator = neighbor
            if denominator < 0 or (denominator == 0 and numerator < 0):
                neighbor = (-numerator, -denominator)
            if neighbor not in seen:
                seen.add(neighbor)
                queue.append((base, neighbor, word + ((direction, sign),)))


def trefoil_control():
    for subset, legs, _ in tangles(RIGHT_TREFOIL):
        for base, _, word in slopes(2):
            pd = build_replacement(RIGHT_TREFOIL, subset, legs, base, word)
            if pd is None or len(pd) != 3 or summarize(pd)["euler"] != UNKNOT_EULER:
                continue
            for final, path in reduce_path(pd, 30):
                if final is None:
                    return {"pd": pd, "moves": path}
    raise ValueError("The trefoil control did not find its rational unknotting")


def screen():
    records = []
    source = e17.source_pd()
    assert determinant(source) == 1
    for pd, moves in reduce_path(source, 500, all_states=True):
        if pd is None:
            raise ValueError("The nontrivial source reduced to the unknot")
        details = []
        for subset, legs, peel in tangles(pd):
            valid = 0
            determinant_one = []
            for base, slope, word in slopes(8):
                candidate = build_replacement(pd, subset, legs, base, word)
                if candidate is None:
                    continue
                valid += 1
                if determinant(candidate) != 1:
                    continue
                euler = summarize(candidate)["euler"]
                assert determinant_from_euler(euler) == 1
                determinant_one.append(
                    {"slope": slope, "word": word, "euler": euler, "base": base}
                )
            details.append({"peeling": peel, "boundary": legs, "tested": valid,
                            "determinant_one": determinant_one})
        records.append({"moves": moves, "disks": details})
    return records


if __name__ == "__main__":
    print(json.dumps({"trefoil_control": trefoil_control(), "target": screen()}, indent=2))
