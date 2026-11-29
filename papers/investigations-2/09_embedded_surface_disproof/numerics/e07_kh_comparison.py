#!/usr/bin/env python3
"""Replay ESD-E07 with Python 3.10+ and only exact integer arithmetic."""

from collections import Counter, defaultdict
from hashlib import sha256
from math import comb, gcd
from pathlib import Path
import json
import re


WEX_NOTE = (
    Path(__file__).resolve().parents[2]
    / "07_counterexample_tests/01_examples/notes/E08_SIGNED_INPUT.md"
)
WEX_SHA256 = "f8102835b2008bc535970e1ac34a868333d2ce338bed21b364bc0ac1c13e5348"

# Literal diagrams from Knot Atlas K11n42, revision 110869, and 3_1.
KT = (
    (4, 2, 5, 1), (8, 4, 9, 3), (12, 5, 13, 6), (2, 8, 3, 7),
    (9, 18, 10, 19), (11, 21, 12, 20), (6, 13, 7, 14),
    (15, 10, 16, 11), (17, 22, 18, 1), (19, 15, 20, 14), (21, 16, 22, 17),
)
TREFOIL = ((1, 4, 2, 5), (3, 6, 4, 1), (5, 2, 6, 3))


def source_pd():
    first_block = re.search(r"```json\s+(\[\[.*?\]\])\s+```", WEX_NOTE.read_text(), re.DOTALL)
    if first_block is None:
        raise ValueError("The frozen WEX PD could not be read")
    pd = json.loads(first_block.group(1))
    compact = json.dumps(pd, separators=(",", ":")).encode("ascii")
    if sha256(compact).hexdigest() != WEX_SHA256:
        raise ValueError("The first WEX PD differs from the frozen input")
    return pd


def mirror_pd(pd):
    return [(a, d, c, b) for a, b, c, d in pd]


def crossing_counts(pd):
    n = len(pd)
    arc_counts = Counter(arc for row in pd for arc in row)
    assert arc_counts == {arc: 2 for arc in range(1, 2 * n + 1)}

    def successor(arc):
        return arc % (2 * n) + 1

    negative = 0
    for a, b, c, d in pd:
        assert successor(a) == c
        if n == 1:
            # At the sole crossing, the overstrand exits along a.
            negative += (d == a)
        else:
            assert (successor(b) == d) != (successor(d) == b)
            negative += (successor(b) == d)
    return n - negative, negative


def circles(pd, state):
    """The circle partition, encoded by masks of the arcs on each circle."""
    parent = list(range(2 * len(pd)))

    def find(arc):
        while arc != parent[arc]:
            arc = parent[arc]
        return arc

    def connect(first, second):
        parent[find(first - 1)] = find(second - 1)

    for crossing, (a, b, c, d) in enumerate(pd):
        if state & (1 << crossing):
            connect(a, d)
            connect(b, c)
        else:
            connect(a, b)
            connect(c, d)

    if not pd:
        return (1,)  # The specific crossingless input is the one-component unknot.
    masks = defaultdict(int)
    for arc in range(len(parent)):
        masks[find(arc)] |= 1 << arc
    return tuple(sorted(masks.values()))


def nonzero(entries):
    return {key: value for key, value in entries.items() if value}


def jones_euler(pd):
    positive, negative = crossing_counts(pd)
    states = Counter(
        (state.bit_count(), len(circles(pd, state))) for state in range(1 << len(pd))
    )
    bracket = Counter()
    for (ones, circle_count), count in states.items():
        extra_circles = circle_count - 1
        sign = (-1) ** (extra_circles % 2)
        for r in range(extra_circles + 1):
            a_degree = 2 * ones - len(pd) + 4 * r - 2 * extra_circles
            bracket[a_degree] += sign * count * comb(extra_circles, r)

    writhe = positive - negative
    reduced = {}
    for a_degree, coefficient in nonzero(bracket).items():
        normalized_degree = a_degree + 3 * writhe
        assert normalized_degree % 2 == 0
        reduced[normalized_degree // 2] = (-1) ** (writhe % 2) * coefficient
    assert sum(reduced.values()) == 1

    euler = Counter()
    for q_degree, coefficient in reduced.items():
        euler[q_degree - 1] += coefficient
        euler[q_degree + 1] += coefficient

    cube_euler = Counter()
    for (ones, circle_count), count in states.items():
        sign = (-1) ** ((ones - negative) % 2)
        for r in range(circle_count + 1):
            j = ones + positive - 2 * negative + 2 * r - circle_count
            cube_euler[j] += sign * count * comb(circle_count, r)
    assert nonzero(euler) == nonzero(cube_euler)

    return {
        "crossing_counts": [positive, negative],
        "state_counts_by_ones_and_circles": [
            [ones, circle_count, count] for (ones, circle_count), count in sorted(states.items())
        ],
        "reduced_bracket_A": sorted(nonzero(bracket).items()),
        "reduced_jones_q": sorted(reduced.items()),
        "unreduced_jones_euler_q": sorted(nonzero(euler).items()),
    }


def column_rank(columns):
    """Integer elimination with rational rescaling. The rank is over Q."""
    pivots = {}
    for column in columns:
        column = dict(column)
        while column:
            row = max(column)
            lead = column[row]
            divisor = gcd(*column.values())
            column = {key: value // divisor for key, value in column.items()}
            lead //= divisor
            if row not in pivots:
                pivots[row] = column
                break
            pivot = pivots[row]
            pivot_lead = pivot[row]
            combined = {key: pivot_lead * value for key, value in column.items()}
            for key, value in pivot.items():
                combined[key] = combined.get(key, 0) - lead * value
            column = nonzero(combined)
    return len(pivots)


def saddle(source, target):
    """Describe the common circle positions and the one merge or split."""
    shared = sorted(set(source) & set(target))
    common = [(source.index(circle), target.index(circle)) for circle in shared]
    old = [index for index, circle in enumerate(source) if circle not in shared]
    new = [index for index, circle in enumerate(target) if circle not in shared]
    assert (len(old), len(new)) in ((2, 1), (1, 2))
    assert sum(source[index] for index in old) == sum(target[index] for index in new)
    return common, old, new


def saddle_terms(label, common, old, new):
    """The nonzero Frobenius output masks. A set bit encodes x of degree -1."""
    copied = sum(1 << out for inc, out in common if label & (1 << inc))
    changed = sum(bool(label & (1 << inc)) for inc in old)
    output_bits = [1 << out for out in new]
    if len(old) == 2:
        if changed < 2:
            yield copied | changed * output_bits[0]
    elif changed:
        yield copied | sum(output_bits)
    else:
        for bit in output_bits:
            yield copied | bit


def khovanov(pd):
    positive, negative = crossing_counts(pd)
    all_circles = [circles(pd, state) for state in range(1 << len(pd))]
    grades = {}
    dimensions = Counter()
    for state, components in enumerate(all_circles):
        size = len(components)
        ones = state.bit_count()
        for label in range(1 << size):
            i = ones - negative
            j = ones + positive - 2 * negative + size - 2 * label.bit_count()
            grades[state, label] = (i, j)
            dimensions[i, j] += 1

    differential = defaultdict(dict)
    for state, source in enumerate(all_circles):
        for crossing in range(len(pd)):
            flip = 1 << crossing
            if state & flip:
                continue
            target_state = state | flip
            sign = (-1) ** ((state & (flip - 1)).bit_count() % 2)
            data = saddle(source, all_circles[target_state])
            for label in range(1 << len(source)):
                i, j = grades[state, label]
                for output in saddle_terms(label, *data):
                    assert grades[target_state, output] == (i + 1, j)
                    differential[state, label][target_state, output] = sign

    blocks = defaultdict(list)
    for source, column in differential.items():
        square = Counter()
        for intermediate, coefficient in column.items():
            for target, next_coefficient in differential.get(intermediate, {}).items():
                square[target] += coefficient * next_coefficient
        assert not any(square.values())
        blocks[grades[source]].append(column)

    ranks = Counter({degree: column_rank(columns) for degree, columns in blocks.items()})
    homology = {
        (i, j): size - ranks[i, j] - ranks[i - 1, j]
        for (i, j), size in dimensions.items()
    }
    assert min(homology.values()) >= 0
    homology = nonzero(homology)
    euler = Counter()
    for (i, j), rank in homology.items():
        euler[j] += (-1) ** (i % 2) * rank
    assert sorted(nonzero(euler).items()) == jones_euler(pd)["unreduced_jones_euler_q"]
    return {
        "bidegree_complex_sizes_and_outgoing_ranks": [
            [i, j, size, ranks[i, j]] for (i, j), size in sorted(dimensions.items())
        ],
        "homology": [[i, j, rank] for (i, j), rank in sorted(homology.items())],
    }


def comparison(euler, homology):
    totals = Counter()
    for _, j, rank in homology:
        totals[j] += rank
    return {
        "ranks_by_q_degree": sorted(totals.items()),
        "rank_deficits_j_lower_bound_target_rank": [
            [j, abs(coefficient), totals[j]]
            for j, coefficient in euler if abs(coefficient) > totals[j]
        ],
    }


def main():
    diagrams = {
        "unknot": [],
        "atlas_trefoil": TREFOIL,
        "mirror_atlas_trefoil": mirror_pd(TREFOIL),
        "atlas_11n42": KT,
        "mirror_atlas_11n42": mirror_pd(KT),
    }
    small_results = {name: khovanov(pd) for name, pd in diagrams.items()}
    unknot = small_results["unknot"]["homology"]
    trefoil = small_results["atlas_trefoil"]["homology"]
    kt = small_results["atlas_11n42"]["homology"]
    assert unknot == [[0, -1, 1], [0, 1, 1]]
    assert trefoil == [[-3, -9, 1], [-2, -5, 1], [0, -3, 1], [0, -1, 1]]
    for name in ("atlas_trefoil", "atlas_11n42"):
        expected = sorted([-i, -j, rank] for i, j, rank in small_results[name]["homology"])
        assert small_results[f"mirror_{name}"]["homology"] == expected

    # Free ranks of the integral table in Knot Atlas K11n42, revision 110869.
    atlas_by_i = {
        -6: (0, 1, 0), -5: (0, 1, 1), -4: (0, 1, 1), -3: (0, 2, 1),
        -2: (1, 1, 2), -1: (1, 2, 1), 0: (1, 3, 2), 1: (2, 1, 1),
        2: (1, 2, 0), 3: (1, 1, 0), 4: (1, 1, 0), 5: (0, 1, 0),
    }
    expected_kt = []
    for i, ranks in atlas_by_i.items():
        expected_kt.extend(
            [i, 2 * i + delta, rank] for delta, rank in zip((-3, -1, 1), ranks) if rank
        )
    assert kt == expected_kt

    wex_pd = source_pd()
    wex = jones_euler(wex_pd)
    euler = wex["unreduced_jones_euler_q"]
    receipt = {
        "source_pd_sha256_compact_ascii_json": WEX_SHA256,
        "wex_signed_16n68278": {"pd": wex_pd, **wex},
        "small_diagrams": {
            name: {"pd": pd, **jones_euler(pd), **small_results[name]}
            for name, pd in diagrams.items()
        },
        "comparisons": {
            name: comparison(euler, small_results[name]["homology"])
            for name in ("atlas_11n42", "mirror_atlas_11n42")
        },
    }
    print(json.dumps(receipt, indent=2))


if __name__ == "__main__":
    main()
