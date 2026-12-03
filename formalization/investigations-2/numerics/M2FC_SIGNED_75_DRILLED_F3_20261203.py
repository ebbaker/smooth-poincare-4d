"""Independent joint F3 test on the marked outgoing row-1 diagram of signed #75.

Prepared for Edward B. Baker III on 3 December 2026 with OpenAI Codex assistance.
Run with Python 3.10+ from any directory, optionally passing the pinned chart path.
Two integer bit planes store coefficients 1 and 2. Back-substitution verifies
the basis of each kernel against every original signed relation.
"""
from bisect import bisect_left
from collections import Counter, defaultdict
from hashlib import sha256
import json
from pathlib import Path
import sys

EXPECTED = "8b6776b02aaa265fbe8d9c7842fabd04985274545f9c0d3d1383540418b25a57"
CANONICAL = "0ed8806f8923d9637873f3c5c2f1062998cf08b8903e4078e4128fde3fdb4f43"
MULTIPLIERS = (1, 2, 2, 2, 1, 1)
LOCAL = "local_y"


def drawing(path):
    raw = path.read_bytes()
    assert sha256(raw).hexdigest() == EXPECTED
    doc = json.loads(raw)
    chart = doc["full_chart"]
    assert sha256(json.dumps(chart, separators=(",", ":")).encode()).hexdigest() == CANONICAL
    labels = chart["crossing_labels"]
    visits = [tuple(tuple(dart) for dart in component) for component in chart["component_entries_by_live_slot"]]
    assert doc["ordered_components"] == ["U0", "U1", "U2", "slide", "gamma_u", "gamma_l"]
    edges = {(c, slot): row[slot] for c, row in zip(labels, chart["pd"], strict=True) for slot in range(4)}
    edge_members = defaultdict(list)
    for dart, label in edges.items():
        edge_members[label].append(dart)
    assert all(len(members) == 2 for members in edge_members.values())
    owner, entries = {}, defaultdict(list)
    for name, word in enumerate(visits):
        for (c, branch), next_entry in zip(word, word[1:] + word[:1], strict=True):
            exit_dart = (c, (branch + 2) % 4)
            assert edges[exit_dart] == edges[next_entry]
            assert (c, branch) not in owner and exit_dart not in owner
            owner[c, branch] = owner[exit_dart] = name
            entries[c].append(branch)
    assert owner.keys() == edges.keys()
    signed = {}
    signed_linking = [[0 for _ in visits] for _ in visits]
    self_writhe = [0 for _ in visits]
    for c in labels:
        under, over = sorted(entries[c], key=lambda x: x % 2)
        assert under % 2 == 0 and over % 2 == 1
        # Opposite incoming tangents determine the cross-product sign in the fixed orientation.
        signed[c] = 1 if (over - under) % 4 == 3 else -1
        i, j = owner[c, under], owner[c, over]
        if i == j:
            self_writhe[i] += signed[c]
        else:
            signed_linking[i][j] += signed[c]
            signed_linking[j][i] += signed[c]
    assert list(signed.values()) == chart["crossing_signs"]
    assert all(value % 2 == 0 for row in signed_linking for value in row)
    assert [[a // 2 for a in row] for row in signed_linking] == doc["linking"]
    assert self_writhe == doc["self_writhe"]
    assert doc["linking"][1][:4] == [0, 0, 0, 1]
    assert doc["positive_K_meridian_just_after"] == [10, 0]
    assert len(labels) == 2164
    return visits, owner, signed


def adjacent_arcs(visits, owner, signed, kept):
    surviving = {c for c in signed if {owner[c, 0], owner[c, 1]} <= kept}
    arcs, rows = {}, {}
    before, after = {}, {}
    for component in sorted(kept):
        word = visits[component]
        under_indices = [i for i, (label, slot) in enumerate(word) if label in surviving and slot % 2 == 0]
        assert under_indices
        for i, (label, slot) in enumerate(word):
            preceding = under_indices[bisect_left(under_indices, i) - 1]
            before[label, slot] = word[preceding][0]
            if label in surviving and slot % 2 == 0:
                arcs[label] = component
                after[label, slot] = label
            else:
                after[label, slot] = before[label, slot]
    for c in sorted(surviving):
        over_dart = next((c, i) for i in (1, 3) if (c, i) in before)
        under_dart = next((c, i) for i in (0, 2) if (c, i) in before)
        g = before[over_dart]
        i = before[under_dart]
        s = signed[c]
        # x_over^{-s} x_in x_over^s = x_out, preserving the positive meridian convention.
        rows[c] = ((g, -s), (i, 1), (g, s), (c, -1))
        assert arcs[g] == owner[c, 1] and arcs[i] == arcs[c] == owner[c, 0]
    mark = after[10, 0]
    assert arcs[mark] == 3
    return arcs, rows, mark


def affine_coefficients(arcs, relator):
    # Compose (m,b)·(n,d)=(mn,b+md) on the unreduced signed word.
    row = Counter()
    multiplier = 1
    for g, sign in relator:
        t = MULTIPLIERS[arcs[g]]
        inverse = pow(t, -1, 3)
        factor, derivative = (t, 1) if sign == 1 else (inverse, -inverse)
        row[g] += multiplier * derivative
        multiplier = multiplier * factor % 3
    assert multiplier == 1
    return {g: coefficient % 3 for g, coefficient in row.items() if coefficient % 3}


def plane_rank_and_kernel(arcs, matrix):
    order = list(arcs)
    index = {arc: i for i, arc in enumerate(order)}
    mask = (1 << len(order)) - 1

    def pack(row):
        return tuple(sum(1 << index[g] for g in row if row[g] == r) for r in (1, 2))

    def add(first, second):
        a, aa = first
        b, bb = second
        az, bz = mask ^ (a | aa), mask ^ (b | bb)
        return (a & bz) | (az & b) | (aa & bb), (aa & bz) | (az & bb) | (a & b)

    pivots = {}
    for row in matrix:
        entry = pack(row)
        while bitset := (entry[0] | entry[1]):
            leading = bitset & -bitset
            if leading not in pivots:
                pivots[leading] = entry if entry[0] & leading else entry[::-1]
                break
            p = pivots[leading]
            entry = add(entry, p[::-1] if entry[0] & leading else p)
        assert not (entry[0] & entry[1])

    def dot(first, second):
        a, aa = first
        b, bb = second
        return ((a & b).bit_count() + 2 * (a & bb).bit_count()
                + 2 * (aa & b).bit_count() + (aa & bb).bit_count()) % 3

    packed = [pack(row) for row in matrix]
    kernel = []
    for j, arc in enumerate(order):
        bit = 1 << j
        if bit in pivots:
            continue
        x, xx = bit, 0
        for leading in sorted(pivots, reverse=True):
            value = -dot(pivots[leading], (x, xx)) % 3
            if value == 1:
                x |= leading
            elif value == 2:
                xx |= leading
        assert all(dot(row, (x, xx)) == 0 for row in packed)
        kernel.append(arc)
    return len(pivots), kernel


def main():
    chart = (Path(sys.argv[1]) if len(sys.argv) > 1 else
             Path(__file__).resolve().parents[3] / "papers/master-2/numerics/m2c_rim/outgoing_chart.json")
    visits, owner, signed = drawing(chart)
    for test, kept in (("joint drilled", {0, 1, 2, 3}), ("local-meridian model", {0, 2, 3})):
        arcs, rows, mu = adjacent_arcs(visits, owner, signed, kept)
        print(test, "marked K meridian =", mu, "crossing signs", dict(sorted(Counter(signed[c] for c in rows).items())))
        if 1 not in kept:
            arcs[LOCAL] = 1
            rows[LOCAL] = ((mu, 1), (LOCAL, 1), (mu, -1), (LOCAL, -1))
        matrix = [affine_coefficients(arcs, relator) for relator in rows.values()]
        if 1 not in kept:
            assert matrix[-1] == {mu: 2, LOCAL: 1}
            print("model row =", matrix[-1])
        for sign in (-1, 1):
            c = next(c for c in rows if c in signed and signed[c] == sign)
            print("signed sample", c, rows[c], affine_coefficients(arcs, rows[c]))
        rank, free = plane_rank_and_kernel(arcs, matrix)
        expected = (2074, 2071, 3) if 1 in kept else (1979, 1977, 2)
        assert (len(matrix), rank, len(free)) == expected and len(arcs) == len(matrix)
        print("rows", len(matrix), "columns", len(arcs), "rank", rank, "nullity", len(free),
              "free labels for back-substituted and checked kernel basis", free, "solutions", 3 ** len(free))

if __name__ == "__main__":
    main()
