"""E36 exact Goeritz determinants for the frozen R26 second-whisker lifts."""

from hashlib import sha256
from itertools import combinations
import json
from sys import stderr

from checkerboard import COMPONENTS, HERE, PINS, cycles, eliminate, goeritz, read, regions, rotate


OUTGOING = HERE / "outgoing_chart.json"
FREEZE = HERE / "projected_lift_freeze.json"
FREEZE_SHA256 = "4969fd191e35f480ef788ab5bad341bf3b26173b91862f7629e316bc83ab8d18"
PROJECTIONS = (("U1", "R", "K"), ("R", "K"))


def frozen_blocks(outgoing):
    data = FREEZE.read_bytes()
    assert sha256(data).hexdigest() == FREEZE_SHA256
    freeze = json.loads(data)
    assert freeze["E31_file_sha256"] == PINS[OUTGOING]
    assert freeze["old_chart_sha256"] == outgoing["full_chart_sha256"]
    blocks = sorted(tuple(box["labels"]) for box in freeze["R"])
    assert len(blocks) == 25 and all(len(block) == 4 for block in blocks)
    assert len({label for block in blocks for label in block}) == 4 * len(blocks)
    return blocks


def signed_updates(labels, face_of, colors, shading):
    """Return (row, column, incidence) for switches on the fixed projection."""
    faces = sorted(face for face, color in colors.items() if color == shading)
    index = {face: i - 1 for i, face in enumerate(faces)}
    updates = {}
    for label in labels:
        parity = int(colors[face_of[label, 0]] != shading)
        a = index[face_of[label, parity]]
        b = index[face_of[label, parity + 2]]
        updates[label] = (a, b, 1 if parity == 0 else -1)
    return updates


def changed_determinant(matrix, updates, switched):
    changed = [row.copy() for row in matrix]
    for label in switched:
        a, b, sign = updates[label]
        if a == b:
            continue
        # An odd slot rotation reverses the Goeritz incidence. A negative
        # index represents the region whose row and column were deleted.
        for i, j in ((a, b), (b, a)):
            if i >= 0:
                changed[i][i] = changed[i].get(i, 0) - 2 * sign
                if j >= 0:
                    changed[i][j] = changed[i].get(j, 0) + 2 * sign
    return eliminate(changed)[1]


def direct_replay(chart, switched):
    words = cycles(chart, COMPONENTS)
    changed_words = [[rotate(dart, 1) if dart[0] in switched else dart
                      for dart in words[name]] for name in COMPONENTS]
    changed_signs = [-sign if label in switched else sign for label, sign in
                     zip(chart["crossing_labels"], chart["crossing_signs"], strict=True)]
    # The incoming slot representation is the source for the rebuilt planar
    # rotations. The original PD tuple list is not used in this replay.
    rotated_chart = dict(crossing_labels=chart["crossing_labels"], crossing_signs=changed_signs,
                         component_entries_by_live_slot=changed_words)
    rotated_words = cycles(rotated_chart, COMPONENTS)
    results = []
    for names in PROJECTIONS:
        labels, face_of, colors = regions(rotated_words, names)
        shadings = []
        for color in (0, 1):
            count, matrix, incidence_sha256 = goeritz(labels, face_of, colors, color)
            rank, determinant = eliminate(matrix)
            shadings.append(dict(color=color, regions=count, rank=rank,
                                 determinant=determinant, incidence_sha256=incidence_sha256))
        assert shadings[0]["determinant"] == shadings[1]["determinant"]
        results.append(dict(components=names, crossings=len(labels), shadings=shadings))
    return results


def det_pair(replay):
    return tuple(projection["shadings"][0]["determinant"] for projection in replay)


def measure_family(outgoing, blocks):
    chart = outgoing["full_chart"]
    assert tuple(outgoing["ordered_components"]) == ("U0", "U1", "U2", "slide", "gamma_u", "gamma_l")
    baseline = direct_replay(chart, set())
    assert det_pair(baseline) == (144, 8)

    words = cycles(chart, COMPONENTS)
    touched = {label for block in blocks for label in block}
    projections = []
    for names in PROJECTIONS:
        labels, face_of, colors = regions(words, names)
        assert touched <= set(labels)
        _, matrix, _ = goeritz(labels, face_of, colors, 0)
        projections.append((matrix, signed_updates(touched, face_of, colors, 0)))

    measurements = []
    successes = {}
    for size in (1, 2):
        for boxes in combinations(blocks, size):
            switched = {label for box in boxes for label in box}
            d, e = [changed_determinant(matrix, updates, switched) for matrix, updates in projections]
            row = dict(boxes=boxes, d=d, e=e, delta=d - 2 * e)
            measurements.append(row)
            if row["delta"] == 0 and (d, e) not in successes:
                replay = direct_replay(chart, switched)
                assert det_pair(replay) == (d, e)
                successes[d, e] = dict(row, direct_replay=replay)
                print(f"Confirmed passing R determinant pair {d}/{e} at {boxes}", file=stderr)
    assert len(measurements) == 325

    selected = min(measurements, key=lambda row: (abs(row["delta"]), len(row["boxes"]), row["boxes"]))
    if successes:
        assert selected["delta"] == 0
        selected = successes[selected["d"], selected["e"]]
    else:
        switched = {label for box in selected["boxes"] for label in box}
        replay = direct_replay(chart, switched)
        assert det_pair(replay) == (selected["d"], selected["e"])
        selected = dict(selected, direct_replay=replay)

    return dict(task="SP4-M2C E36", inputs_sha256={OUTGOING.name: PINS[OUTGOING], FREEZE.name: FREEZE_SHA256},
                baseline=dict(d=144, e=8, delta=128, direct_replay=baseline),
                measurements=measurements, distinct_successes=list(successes.values()), selected=selected)


def main():
    outgoing = read(OUTGOING)
    receipt = measure_family(outgoing, frozen_blocks(outgoing))
    print(json.dumps(receipt, separators=(",", ":")))


if __name__ == "__main__":
    main()
