"""Replay the other signed #75 one-hit obstructions at fixed characters."""

import json
from e123_both_dots import DIGEST, input_chart, twisted_h1, wirtinger

CASES = {
    "m": {
        "prime": 5,
        "values": (2, 2, 2, 4),
        "base_target_arc": 46,
        "actual_expected": (98, 96, 1),
        "control_expected": (62, 61, 0),
    },
    "gamma_u": {
        "prime": 3,
        "values": (-1, 1, -1, 1),
        "base_target_arc": 127,
        "actual_expected": (37, 33, 3),
        "control_expected": (21, 18, 2),
    },
}


def sizes(result):
    return len(result["ordered_arcs"]), len(result["pivot_arcs"]), result["h1_dimension"]


def main():
    cycles, signs = input_chart()
    tests = {}
    for target, parameters in CASES.items():
        keep = ("U0", "U1", "U2", target)
        base = ("U1", "U2", target)
        prime = parameters["prime"]
        character = dict(zip(keep, parameters["values"], strict=True))
        arcs, relators = wirtinger(cycles, signs, keep)
        base_arcs, base_relators = wirtinger(cycles, signs, base)
        meridian = parameters["base_target_arc"]
        assert base_arcs[meridian] == target
        control_arcs = {**base_arcs, "e_U0": "U0"}
        control_relators = base_relators + [
            (("e_U0", 1), (meridian, 1), ("e_U0", -1), (meridian, -1)),
        ]
        actual = twisted_h1(arcs, relators, character, prime)
        control = twisted_h1(control_arcs, control_relators, character, prime)
        assert sizes(actual) == parameters["actual_expected"]
        assert sizes(control) == parameters["control_expected"]
        target_labels = {x for x, _ in cycles[target]}
        linking = sum(signs[label] for label, _ in cycles["U0"] if label in target_labels)
        assert linking == 2
        tests[target] = {"prime": prime, "character": character,
                         "base_component_order": base, "base_target_arc": meridian,
                         "positive_linking": linking // 2, "actual": actual,
                         "meridian_extension": control}
    print(json.dumps({"source_sha256": DIGEST, "tests": tests}, separators=(",", ":")))


if __name__ == "__main__":
    main()
