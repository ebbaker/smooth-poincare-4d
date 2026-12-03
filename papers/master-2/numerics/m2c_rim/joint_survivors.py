"""E39 exact checkerboard survey of the eleven frozen joint survivors."""

from hashlib import sha256
import json

import checkerboard as board
from projected_lift_freeze import changed_chart


PINS = {
    "outgoing_chart.json": board.PINS[board.HERE / "outgoing_chart.json"],
    "projected_lift_freeze.json": "4969fd191e35f480ef788ab5bad341bf3b26173b91862f7629e316bc83ab8d18",
    "projected_joint_freeze.json": "fa53c73d1113ee9cb575241d10b4b0cb52f430b8c108d3700e82974297d5eefd",
    "projected_rim.json": "b9298fb1d3f7b51317dec960557f9ff99636c273c359800dda601a843332e030",
    "projected_old_dot.json": "8bc67ae017c715cbc6c6fa1da21f88e21c9f3397dde97080cb589ade0ff642ba",
}
R_PORTALS = (1518, 1522, 1534, 1614, 1650, 1674, 1710, 1734, 1742, 1786, 1794)
U0_PORTALS = (154, 358)
PROJECTIONS = {
    "both": (("U0", "R"), None),
    "R": (("R",), (16, 8)),
    "U0": (("U0",), (8976, 4488)),
    "neither": ((), (6, 3)),
}


def pinned_inputs():
    inputs = {}
    for name, digest in PINS.items():
        data = (board.HERE / name).read_bytes()
        assert sha256(data).hexdigest() == digest, name
        inputs[name] = json.loads(data)
    return inputs


def compare(words, names):
    labels, corners, colors = board.regions(words, names)
    shadings = []
    for shade in (0, 1):
        regions, matrix, digest = board.goeritz(labels, corners, colors, shade)
        rank, det = board.eliminate(matrix)
        shadings.append(dict(color=shade, regions=regions, rank=rank,
                             determinant=det, signed_incidence_sha256=digest))
    assert shadings[0]["determinant"] == shadings[1]["determinant"], names
    return dict(components=names, crossings=len(labels), faces=len(colors),
                determinant=shadings[0]["determinant"], shadings=shadings)


def projections(chart):
    words = board.cycles(chart, board.COMPONENTS)
    results = {}
    for name, (spectators, expected) in PROJECTIONS.items():
        drilled = compare(words, ("U1", *spectators, "K"))
        deleted = compare(words, (*spectators, "K"))
        d, e = drilled["determinant"], deleted["determinant"]
        if expected is not None:
            assert (d, e) == expected, (name, d, e)
        results[name] = dict(d=d, e=e, delta=d - 2 * e, drilled=drilled, deleted=deleted)
    return results


def survey(inputs):
    outgoing = inputs["outgoing_chart.json"]
    assert tuple(outgoing["ordered_components"]) == ("U0", "U1", "U2", "slide", "gamma_u", "gamma_l")
    frozen = inputs["projected_lift_freeze.json"]
    joint_control = inputs["projected_joint_freeze.json"]
    assert joint_control["E31_file_sha256"] == frozen["E31_file_sha256"] == PINS["outgoing_chart.json"]
    assert joint_control["family_file_sha256"] == PINS["projected_lift_freeze.json"]
    assert frozen["old_chart_sha256"] == outgoing["full_chart_sha256"]
    rim_successes = [r for r in inputs["projected_rim.json"]["measurements"] if r["delta"] == 0]
    assert all(len(r["boxes"]) == 1 for r in rim_successes)
    assert tuple(sorted(r["boxes"][0][0] for r in rim_successes)) == R_PORTALS
    old_dot_successes = [r for r in inputs["projected_old_dot.json"]["measurements"] if r["delta"] == 0]
    assert [tuple(r["boxes"]) for r in old_dot_successes] == [U0_PORTALS]

    rim = {record["labels"][0]: record["labels"] for record in frozen["R"]}
    old_dot = {record["labels"][0]: record["labels"] for record in frozen["U0"]}
    for key in R_PORTALS:
        boxes = [rim[key], *(old_dot[portal] for portal in U0_PORTALS)]
        assert all(box == list(range(box[0], box[0] + 4)) for box in boxes)
        switches = [label for box in boxes for label in box]
        assert len(switches) == len(set(switches)) == 12
        chart = changed_chart(outgoing["full_chart"], switches)
        assert len(chart["crossing_labels"]) == outgoing["crossing_count"]
        encoded = json.dumps(chart, separators=(",", ":")).encode()
        digest = sha256(encoded).hexdigest()
        if key == 1518:
            assert switches == joint_control["selected_labels"]
            assert json.loads(encoded) == joint_control["full_chart"]
            assert digest == joint_control["full_chart_sha256"]
        yield dict(R_portal=key, U0_portals=U0_PORTALS, switches=switches,
                   full_chart_sha256=digest, projections=projections(chart))


def main():
    measurements = list(survey(pinned_inputs()))
    survivors = [row["R_portal"] for row in measurements if row["projections"]["both"]["delta"] == 0]
    receipt = dict(task="SP4-M2C E39", inputs_sha256=PINS, measurements=measurements,
                   joint_passing_R_portals=survivors)
    print(json.dumps(receipt, separators=(",", ":")))


if __name__ == "__main__":
    main()
