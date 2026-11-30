"""Exact Fox coloring rank test on the marked cap pair and three small controls."""
from fractions import Fraction
from math import gcd
from pathlib import Path
import json
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "row1_joint_band"))
import replay as first


def determinant(matrix):
    rows = [[Fraction(x) for x in row] for row in matrix]
    result = 1
    for j in range(len(rows)):
        pivot = next((k for k in range(j, len(rows)) if rows[k][j]), None)
        if pivot is None:
            return 0
        if pivot != j:
            rows[j], rows[pivot] = rows[pivot], rows[j]
            result = -result
        result *= rows[j][j]
        for k in range(j + 1, len(rows)):
            ratio = rows[k][j] / rows[j][j]
            for p in range(j, len(rows)):
                rows[k][p] -= ratio * rows[j][p]
    assert result.denominator == 1
    return int(result)


def coloring(pd):
    # One generator per directed PD edge. The overpassing edge keeps its color.
    n = 2 * len(pd)
    rows = []
    for a, b, c, d in pd:
        over = [0] * n
        over[b] += 1
        over[d] -= 1
        fox = [0] * n
        fox[a] += 1
        fox[c] += 1
        fox[b] -= 2
        rows.extend([over, fox])
    minors = [determinant([row[1:] for i, row in enumerate(rows) if i != j]) for j in range(n)]
    return dict(pd=pd, delete_column=0, deleted_row_minors=minors,
                absolute_determinant=gcd(*minors))


def main():
    joint = first.literal_joint()
    first.normalize_crossing_labels(joint)
    _, seeds, bands, _ = first.movie.certified_inputs()
    darts, _, heights = next(first.band_lifts(joint, seeds[0], bands[0]))
    band = first.Band([tuple(first.dart_id(d)) for d in darts], heights, bands[0].num_twist)
    result = first.add_one_band(joint, band)
    pair = result.sublink([1, 2])
    trefoil = first.Link("3_1").PD_code()
    hopf = first.Link("L2a1").PD_code()
    # Split union of a one-crossing curled unknot and the trefoil.
    split = trefoil + [(6, 6, 7, 7)]
    controls = {k: coloring(pd) for k, pd in (("trefoil", trefoil), ("hopf", hopf), ("split", split))}
    assert [v["absolute_determinant"] for v in controls.values()] == [3, 2, 0]
    assert len(pair.crossings) == 12 and pair.linking_number() == 0
    print(json.dumps(dict(pair=coloring(pair.PD_code()), joint_labels=[c.label for c in pair.crossings],
                          linking=pair.linking_number(), controls=controls), indent=1))


if __name__ == "__main__":
    main()
