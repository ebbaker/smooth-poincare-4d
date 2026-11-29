#!/usr/bin/env python3
"""Check the curve-entry counts and the handedness of the frozen WEX diagram."""

from collections import Counter, defaultdict
from hashlib import sha256
from pathlib import Path
import re

from e07_kh_comparison import TREFOIL, mirror_pd, source_pd
from e17_unknotting_witness import faces, signed_visits


RECEIPT = Path(__file__).resolve().parents[1] / "notes/B14_TABLE_RECEIPT.md"
ROW_SHA256 = "b51ebe87def552e283e528f093e02d9a11c8b5742e3e10c7ca6a9f107d4a682f"
LEVELS = range(-3, 4)


def curve_counts():
    """Read the literal receipt row and count generators in Hanselman's grading."""
    match = re.search(r"^\| 68278 \| `([^`]+)` \|$", RECEIPT.read_text(), re.MULTILINE)
    row = match.group(1)
    assert sha256(row.encode("ascii")).hexdigest() == ROW_SHA256
    arc, *closed = row.split(", (")
    assert arc == "[0]"

    hat = Counter({(0, 0): 1})
    u_torsion, v_torsion = Counter(), Counter()
    boxes = 0
    for component in closed:
        a, delta, count = map(int, re.fullmatch(r"(-?\d+),(-?\d+)\)\^(\d+)", component).groups())
        boxes += count
        for height in (a, a + 1, a, a - 1):
            hat[height, delta] += count
        for height in (a, a + 1):
            u_torsion[height, delta] += count
        for height in (a, a - 1):
            v_torsion[height, delta] += count
    return boxes, hat, u_torsion, v_torsion


def kauffman_generator_counts(pd, marked_edge):
    """Count absolute (A, A-M) states of Ozsváth–Szabó's marked projection."""
    _, hands = signed_visits(pd)
    edge_faces = defaultdict(set)
    face_corners = []
    for face_index, face in enumerate(faces(pd)):
        corners = []
        for row, slot in face:
            edge_faces[pd[row - 1][slot]].add(face_index)
            sign = hands[row]
            incoming = {0, 3} if sign == 1 else {0, 1}
            corner = {(slot - 1) % 4, slot}
            twice_a, maslov = 0, 0
            if corner == incoming:
                twice_a = sign
            elif corner.isdisjoint(incoming):
                twice_a, maslov = -sign, -sign
            corners.append((row, twice_a, maslov))
        face_corners.append(corners)

    excluded = edge_faces[marked_edge]
    assert len(excluded) == 2
    options = sorted(
        (corners for i, corners in enumerate(face_corners) if i not in excluded),
        key=len,
    )
    counts = Counter()

    def assign(face, used_rows, twice_a, maslov):
        if face == len(options):
            assert twice_a % 2 == 0
            a = twice_a // 2
            counts[a, a - maslov] += 1
            return
        for row, a_part, m_part in options[face]:
            bit = 1 << (row - 1)
            if used_rows & bit == 0:
                assign(face + 1, used_rows | bit, twice_a + a_part, maslov + m_part)

    assign(0, 0, 0, 0)
    return counts


def print_diagonals(label, counts):
    for delta in sorted({delta for _, delta in counts}):
        print(label, "delta", delta, [counts[a, delta] for a in LEVELS])


if __name__ == "__main__":
    atlas_trefoil = kauffman_generator_counts(TREFOIL, 1)
    trefoil_mirror = kauffman_generator_counts(mirror_pd(TREFOIL), 1)
    assert atlas_trefoil == Counter({(a, -1): 1 for a in (-1, 0, 1)})
    assert trefoil_mirror == Counter({(a, 1): 1 for a in (-1, 0, 1)})

    boxes, hat, u_torsion, v_torsion = curve_counts()
    assert boxes == 24
    assert sum(hat.values()) == 97
    assert sum(u_torsion.values()) == sum(v_torsion.values()) == 48
    for label, counts in (("hat", hat), ("u-torsion", u_torsion), ("v-torsion", v_torsion)):
        print_diagonals(label, counts)

    pd = source_pd()
    state_counts = kauffman_generator_counts(pd, 19)
    assert sum(state_counts.values()) == 1767
    assert all(state_counts[grade] >= rank for grade, rank in hat.items())
    mirrored_hat = Counter({(-a, -delta): rank for (a, delta), rank in hat.items()})
    shortfall = {
        grade: (state_counts[grade], rank)
        for grade, rank in mirrored_hat.items()
        if state_counts[grade] < rank
    }
    assert shortfall == {(-3, 1): (0, 2), (-2, 1): (0, 7)}
    print("marked arc 19", sum(state_counts.values()), "states")
    print_diagonals("states", state_counts)
    print("mirror candidates ruled out", shortfall)
