"""E52 direct marked affine checks on the intact second-R winding diagrams."""

import json

import integer_r_geometry as geometry
import physical_characters as affine
import physical_determinants as boards


PINS = {
    "second_r_freeze.json": "b07620766095e6ec3b0af1fb19659fc0968b74f100b2dbf22c3fafe309aa8404",
    "second_r_affine.json": "66548c524843567776a6672640549b8a78dbe5f4fe590178bffe531e57d94b92",
    "second_r_even.json": "c49fe9dca13f4bdca0d9d9803676eb9c22351e7622e75bfbb3d10fe7b4709322",
}
COMPONENTS = ("U1", "R", "K")
KINDS = ("actual", "centralizing")
F5_CHARACTER = (2, 4, 3)
F7_PERIOD, F5_PERIOD = 42, 20
F7_SELECTOR = {0: ((2, 2, 5), [2, 1]), 1: ((2, 2, 5), [1, 2]), 2: ((2, 2, 3), [2, 1])}
F7_COVER = ((2, 2, 3), (2, 2, 5))
IDENTITY = tuple(tuple(int(i == j) for j in range(5)) for i in range(5))


def first_witnesses(archive):
    assert (archive["field"], archive["period"], archive["remaining"]) == (7, F7_PERIOD, [])
    assert archive["freeze_sha256"] == PINS["second_r_freeze.json"]
    trials = {tuple(row["multipliers"]): row for row in archive["trials"]}
    assert len(trials) == 6**3
    witnesses = {}
    for group in archive["witnesses"]:
        character = tuple(group["multipliers"])
        assert len(character) == len(COMPONENTS) and all(0 < t < 7 for t in character)
        for index, pair in group["new_classes"].items():
            residue = int(index)
            assert residue not in witnesses and pair[0] != pair[1]
            assert pair == trials[character]["nullities_by_residue"][residue]
            witnesses[residue] = (character, pair)
    assert sorted(witnesses) == list(range(F7_PERIOD))
    return witnesses, {character: trials[character] for character, _ in witnesses.values()}


def unchanged_exterior(freeze):
    words = {n: boards.validate_chart(freeze["cases"][name]["full_chart"], 6)
             for n, name in geometry.CASES.items()}
    pieces = {n: geometry.cut_gate(cycles) for n, cycles in words.items()}
    exterior = geometry.outside(words[0], geometry.GATE)
    for cycles in words.values():
        assert geometry.outside(cycles, geometry.GATE) == exterior
    return exterior, pieces


def intact(n, exterior, pieces):
    direction = (n > 0) - (n < 0)
    cycles, _ = geometry.stack(exterior, pieces[direction], n)
    chart = affine.canonical_chart(cycles)
    assert boards.validate_chart(chart, 6) == cycles
    labels = chart["crossing_labels"]
    _, colors = boards.face_data(labels, cycles)
    systems = affine.systems(chart, COMPONENTS)
    for arcs, _, mark in systems:
        assert arcs[mark] == ("K", (10, 0))
    return dict(chart_sha256=affine.digest(chart), crossings=len(labels), faces=len(colors)), systems


def compare_rank_data(trial, expected):
    for kind, old in zip(KINDS, expected, strict=True):
        observed = trial[kind]
        assert all(observed[key] == old[key] for key in ("generators", "relations", "rank"))
        assert observed["nullity"] == old["dimension"]


def nullities(trial):
    return [trial[kind]["nullity"] for kind in KINDS]


def controls(freeze, exterior, pieces, f7_trials, f5_archive):
    f5_controls = {case["n"]: case for case in f5_archive["controls"]}
    result = {}
    for n, name in geometry.CASES.items():
        chart, systems = intact(n, exterior, pieces)
        expected_hash = freeze["cases"][name]["full_chart_sha256"]
        assert chart["chart_sha256"] == expected_hash == f5_controls[n]["chart_sha256"]
        f7 = []
        for character, record in sorted(f7_trials.items()):
            measured = affine.trial(systems, COMPONENTS, 7, character)
            compare_rank_data(measured, [record["controls"][name][kind]["intact"] for kind in KINDS])
            f7.append(measured)
        f5 = affine.trial(systems, COMPONENTS, 5, F5_CHARACTER)
        assert nullities(f5) == f5_controls[n]["glued_nullities"]
        compare_rank_data(f5, f5_controls[n]["direct"])
        result[n] = dict(**chart, F7=f7, F5=f5)
    return result


def matrix_product(left, right, prime):
    columns = tuple(zip(*right, strict=True))
    return tuple(tuple(sum(x * y for x, y in zip(row, col, strict=True)) % prime for col in columns)
                 for row in left)


def matrix_at(images, multiplier, prime):
    matrix = []
    for image in images:
        word = [(abs(letter) - 1, 1 if letter > 0 else -1) for letter in image]
        values = [affine.affine_word(word, [multiplier] * 5, vector, prime) for vector in IDENTITY]
        assert all(scale == multiplier for scale, _ in values)
        matrix.append(tuple(offset for _, offset in values))
    return tuple(matrix)


def certify_period(images, prime, multiplier, period):
    control, positive, negative = (matrix_at(images[n], multiplier, prime) for n in (0, 1, -1))
    assert control == IDENTITY
    assert matrix_product(positive, negative, prime) == IDENTITY
    assert matrix_product(negative, positive, prime) == IDENTITY
    powers = []
    powered = IDENTITY
    for _ in range(period):
        powered = matrix_product(powered, positive, prime)
        powers.append(powered)
    assert powers[-1] == IDENTITY
    order = powers.index(IDENTITY) + 1
    assert period % order == 0
    return dict(control=control, positive=positive, negative=negative,
                least_order=order, period=period, period_power=powers[-1])


def representatives(exterior, pieces, witnesses, f7_trials, f5_archive):
    f5_trials = {case["n"]: case for case in f5_archive["even"]}
    assert sorted(n % F5_PERIOD for n in f5_trials) == list(range(0, F5_PERIOD, 2))
    observed = {}
    for n in range(-20, 22):
        chart, systems = intact(n, exterior, pieces)
        residue = n % F7_PERIOD
        character, expected = witnesses[residue]
        f7 = affine.trial(systems, COMPONENTS, 7, character)
        assert nullities(f7) == expected and f7["separates"], (n, character, expected, f7)
        cover = {}
        for triple in F7_COVER:
            measured = f7 if triple == character else affine.trial(systems, COMPONENTS, 7, triple)
            expected = f7_trials[triple]["nullities_by_residue"][residue]
            assert nullities(measured) == expected, (n, triple, expected, measured)
            cover[triple] = measured
        selected, expected = F7_SELECTOR[n % 3]
        assert nullities(cover[selected]) == expected and cover[selected]["separates"]
        observed[n] = dict(**chart, residue_F7=residue, F7=f7, two_character_F7=list(cover.values()),
                           selected_F7=selected)
        if n in f5_trials:
            f5 = affine.trial(systems, COMPONENTS, 5, F5_CHARACTER)
            expected = f5_trials[n]
            assert chart["chart_sha256"] == expected["chart_sha256"]
            assert nullities(f5) == expected["glued_nullities"] and f5["separates"], (n, f5)
            compare_rank_data(f5, expected["direct"])
            observed[n].update(residue_F5=n % F5_PERIOD, F5=f5)
    assert sorted(row["residue_F7"] for row in observed.values()) == list(range(F7_PERIOD))
    assert sum("F5" in row for row in observed.values()) == len(f5_trials)
    return observed


def main():
    freeze, f7, f5 = (boards.read_pin(boards.HERE / name, pin) for name, pin in PINS.items())
    assert f5["freeze_sha256"] == PINS["second_r_freeze.json"]
    assert (f5["field"], tuple(f5["multipliers"]), f5["period"]) == (5, F5_CHARACTER, F5_PERIOD)
    exterior, pieces = unchanged_exterior(freeze)
    witnesses, f7_trials = first_witnesses(f7)
    calibration = controls(freeze, exterior, pieces, f7_trials, f5)
    actions = geometry.check_actions(pieces)
    images = {n: row["images"] for n, row in actions.items()}
    f7_powers = {t: certify_period(images, 7, t, F7_PERIOD) for t in range(1, 7)}
    assert all(row["least_order"] == f7["action_checks"][str(t)]["least_positive_order"]
               for t, row in f7_powers.items())
    f5_power = certify_period(images, 5, F5_CHARACTER[2], F5_PERIOD)
    diagrams = representatives(exterior, pieces, witnesses, f7_trials, f5)
    result = dict(task="SP4-M2C E52", input_sha256=PINS, controls=calibration, local_actions=actions,
                  action_powers=dict(F7=f7_powers, F5=f5_power), representatives=diagrams)
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
