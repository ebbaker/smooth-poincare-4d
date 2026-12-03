"""Replay both R winding witness tables on intact stacked diagrams."""

import json

from drilled_ranks import dimensions, presentation, SLOTS as R32_SLOTS
from integer_r_geometry import (
    CASES, GATE, HERE, R_PIN, SLOTS, action, canonical_chart, cut_gate, digest,
    face_data, outside, read_pin, stack, validate_chart,
)


PINS = {
    "physical_characters.json": "41d92dc583a2386c66cb35e7d4b8c0d77e950c4ef013605124af54371df266ec",
    "integer_r_residues.json": "952ae3dfa75aa652b743f863f0aca1cc26a5cb4419329f413919b77f7df8b098",
    "integer_r_seven.json": "3311e6dc39201c45fdae8a12dfd15f94c61f596fa12ec0ecaeb26a7cdaf75dc1",
}
FIELD = 7
PERIOD = 42
DELETED = (2, 3)


def witness_table(record):
    assert (record["field"], record["period"], record["remaining"]) == (FIELD, PERIOD, [])
    assert record["freeze_sha256"] == R_PIN and record["affine_sha256"] == PINS["physical_characters.json"]
    witnesses = {}
    for group in record["witnesses"]:
        multipliers = tuple(group["multipliers"])
        assert len(multipliers) == 3 and all(0 < t < FIELD for t in multipliers)
        for residue, pair in group["new_classes"].items():
            residue = int(residue)
            assert residue not in witnesses and pair[0] != pair[1]
            witnesses[residue] = (multipliers, pair)
    assert sorted(witnesses) == list(range(PERIOD))
    return witnesses


def marked_systems(chart):
    # R32 reads the incoming K mark from the archived list-form chart words.
    chart = {**chart, "component_entries_by_live_slot": [
        [list(dart) for dart in word] for word in chart["component_entries_by_live_slot"]]}
    return presentation(chart, SLOTS), presentation(chart, DELETED)


def direct_pair(systems, prime, multipliers):
    character = dict(zip(SLOTS, multipliers, strict=True))
    actual, deleted = systems
    return dimensions(actual, character, prime), dimensions(deleted, character, prime, local_model=True)


def calibrate(freeze, archive, exterior, pieces):
    checks = {}
    for n, name in CASES.items():
        words, _ = stack(exterior, pieces[n], n)
        chart = canonical_chart(words)
        pin = digest(chart)
        assert pin == freeze["cases"][name]["full_chart_sha256"] == archive[name]["full_chart_sha256"]
        systems = marked_systems(chart)
        trials = {}
        for key, expected in archive[name]["tests"].items():
            prime = expected["prime"]
            multipliers = tuple(expected["character"][R32_SLOTS[slot]] for slot in SLOTS)
            pair = direct_pair(systems, prime, multipliers)
            for item, section in zip(pair, ("actual", "centralizing"), strict=True):
                old = expected[section]
                assert all(item[k] == old[k] for k in ("generators", "relations", "rank"))
                assert item["dimension"] == old["nullity"]
            trials[key] = dict(prime=prime, multipliers=multipliers, actual=pair[0], centralizing=pair[1])
        checks[n] = dict(chart_sha256=pin, tests=trials)
    return checks


def evaluate(word, t, translations):
    multiplier, offset = 1, 0
    for letter in word:
        translation = translations[abs(letter) - 1]
        scale = t
        if letter < 0:
            scale = pow(t, -1, FIELD)
            translation = -scale * translation
        offset = (offset + multiplier * translation) % FIELD
        multiplier = multiplier * scale % FIELD
    assert multiplier == t
    return offset


def product(left, right):
    return tuple(tuple(sum(x * y for x, y in zip(row, column, strict=True)) % FIELD
                       for column in zip(*right, strict=True)) for row in left)


def check_period(multipliers, pieces):
    basis = tuple((i,) for i in range(1, 6))
    identity = tuple(tuple(int(i == j) for i in range(5)) for j in range(5))
    positive, negative = (action(pieces[n], basis)[0] for n in (1, -1))
    result = {}
    for t in sorted(multipliers):
        plus = tuple(tuple(evaluate(word, t, v) for v in identity) for word in positive)
        minus = tuple(tuple(evaluate(word, t, v) for v in identity) for word in negative)
        assert product(plus, minus) == identity == product(minus, plus)
        order = None
        powered = identity
        for n in range(1, PERIOD + 1):
            powered = product(powered, plus)
            if powered == identity and order is None:
                order = n
        assert powered == identity and PERIOD % order == 0
        result[t] = dict(positive_matrix=plus, negative_matrix=minus, order=order, power_42=powered)
    return result


def main():
    freeze = read_pin(HERE / "physical_R_freeze.json", R_PIN)
    records = {name: read_pin(HERE / name, pin) for name, pin in PINS.items()}
    words = {n: validate_chart(freeze["cases"][name]["full_chart"], 6) for n, name in CASES.items()}
    pieces = {n: cut_gate(cycles) for n, cycles in words.items()}
    exterior = outside(words[0], GATE)
    assert all(outside(cycles, GATE) == exterior for cycles in words.values())
    archive = records["physical_characters.json"]["released_tests"]["R"]["cases"]
    controls = calibrate(freeze, archive, exterior, pieces)
    tables = {key: witness_table(records[filename]) for key, filename in (
        ("first_witness", "integer_r_residues.json"), ("seven_characters", "integer_r_seven.json"))}
    assert len({triple for triple, _ in tables["seven_characters"].values()}) == 7
    periods = check_period({triple[2] for table in tables.values() for triple, _ in table.values()}, pieces)

    representatives = {}
    for n in range(-20, 22):
        sign = (n > 0) - (n < 0)
        built, _ = stack(exterior, pieces[sign], n)
        chart = canonical_chart(built)
        validate_chart(chart, 6)
        labels = chart["crossing_labels"]
        _, colors = face_data(labels, built)
        systems = marked_systems(chart)
        residue = n % PERIOD
        observed = {}
        results_by_character = {}
        for key, table in tables.items():
            multipliers, expected = table[residue]
            if multipliers not in results_by_character:
                results_by_character[multipliers] = direct_pair(systems, FIELD, multipliers)
            pair = results_by_character[multipliers]
            assert [item["dimension"] for item in pair] == expected, (n, key, multipliers, pair, expected)
            assert pair[0]["dimension"] != pair[1]["dimension"]
            observed[key] = dict(multipliers=multipliers, actual=pair[0], centralizing=pair[1])
        representatives[n] = dict(residue=residue, chart_sha256=digest(chart), crossings=len(labels),
                                  faces=len(colors), marked_K_arcs=[p[-1] for p in systems], witnesses=observed)
    assert sorted(row["residue"] for row in representatives.values()) == list(range(PERIOD))
    print(json.dumps(dict(task="SP4-M2C E48", inputs_sha256={"physical_R_freeze.json": R_PIN, **PINS},
                          prime=FIELD, period=PERIOD, controls=controls, action_powers=periods,
                          representatives=representatives), indent=2))


if __name__ == "__main__":
    main()
