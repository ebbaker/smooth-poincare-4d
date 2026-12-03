"""E49: exact marked affine counts at the second outside R access."""

from itertools import product
import json

from drilled_ranks import dimensions, presentation
from integer_r_affine import (
    CHARACTERS, CONTROLS, DIRECTIONS, FREEZE as FIRST_R_PIN, GATE, GLUINGS,
    IDENTITY, KEPT, STRANDS, boundary, case_matrix, closed_power, diagram,
    digest, glue, multiply, pinned, prepare, projection,
)


SECOND_R_PIN = "b07620766095e6ec3b0af1fb19659fc0968b74f100b2dbf22c3fafe309aa8404"
PROJECTED_SLOTS = ((1, 2, 3), (2, 3))
SYSTEMS = ("actual", "centralizing")
FIELD = 7
PERIOD = 42
PREVIOUS_SEVEN = ((2, 4, 2), (3, 6, 2), (6, 6, 3), (2, 2, 2),
                  (2, 3, 3), (3, 4, 5), (2, 2, 6))


def extract(freeze):
    charts = {name: freeze["cases"][name]["full_chart"] for _, name in CONTROLS}
    raw = {name: diagram(freeze["cases"][name]) for _, name in CONTROLS}
    cut = {name: boundary(cycles) for name, (cycles, _) in raw.items()}
    exterior, caps, ports, order, _ = cut["control"]
    assert all(item[:4] == cut["control"][:4] for item in cut.values())
    signs = {label: sign for label, sign in raw["control"][1].items() if label not in GATE}
    assert all(sign == signs_at_case[label] for _, signs_at_case in raw.values()
               for label, sign in signs.items())
    local = {name: (order, slots, {label: raw[name][1][label] for label in order})
             for name, (_, _, _, _, slots) in cut.items()}
    cut_systems = tuple(projection(exterior, signs, kept, extend) for kept, extend in GLUINGS)
    intact = {name: tuple(presentation(chart, slots) for slots in PROJECTED_SLOTS)
              for name, chart in charts.items()}
    assert all(system[-1] == 10 for pair in intact.values() for system in pair)
    assert all(arcs[mark] == ("K", (10, 0)) for arcs, _, mark, _, _ in cut_systems)
    return exterior, signs, caps, ports, local, cut_systems, intact


def operators(local, prime, multiplier):
    matrices = {name: case_matrix(order, slots, signs, prime, multiplier)
                for name, (order, slots, signs) in local.items()}
    plus, minus = matrices["plus"], matrices["minus"]
    assert matrices["control"] == IDENTITY
    assert plus == closed_power(1, multiplier, prime)
    assert multiply(plus, minus, prime) == multiply(minus, plus, prime) == IDENTITY
    return matrices


def prove_period(matrices, multiplier):
    powers = [IDENTITY]
    for exponent in range(1, PERIOD + 1):
        matrix = multiply(matrices["plus"], powers[-1], FIELD)
        assert matrix == closed_power(exponent, multiplier, FIELD)
        powers.append(matrix)
    assert powers[-1] == IDENTITY
    order = powers[1:].index(IDENTITY) + 1
    assert PERIOD % order == 0
    result = dict(matrices, least_positive_order=order, power_42=powers[-1],
                  powers_sha256=digest(powers))
    return result, powers[:-1]


def calibrate(prime, multipliers, cut, intact, matrices):
    character = dict(zip(KEPT[0], multipliers, strict=True))
    numeric = dict(zip(PROJECTED_SLOTS[0], multipliers, strict=True))
    reduced = tuple(prepare(system, character, prime) for system in cut)
    row_difference = len(GATE) - len(STRANDS)
    controls = {}
    for _, name in CONTROLS:
        checks = {}
        for kind, external, original in zip(SYSTEMS, reduced, intact[name], strict=True):
            direct = dimensions(original, numeric, prime, local_model=(kind == "centralizing"))
            glued = glue(external, matrices[name], prime)
            assert direct["dimension"] == glued["nullity"], (prime, multipliers, name, kind)
            assert all(direct[key] == glued[key] + row_difference
                       for key in ("generators", "relations", "rank"))
            direct["assignments"] = prime ** direct["dimension"]
            checks[kind] = dict(intact=direct, glued=glued)
        controls[name] = checks
    return reduced, controls


def main():
    freeze = pinned("second_r_freeze.json", SECOND_R_PIN)
    first = pinned("physical_R_freeze.json", FIRST_R_PIN)
    exterior, signs, caps, ports, local, cut, intact = extract(freeze)
    old_exterior, old_signs, old_caps, old_ports, old_local, old_cut, _ = extract(first)
    assert caps == old_caps and ports == old_ports and local == old_local
    assert signs.keys() == old_signs.keys()
    changed = [label for label in signs if signs[label] != old_signs[label]]
    assert changed == list(range(1518, 1526))
    assert all(before != after for before, after in zip(old_cut, cut, strict=True))

    matrices = {t: operators(local, FIELD, t) for t in range(1, FIELD)}
    named_controls = {}
    for name, prime, triple in CHARACTERS:
        _, controls = calibrate(prime, triple, cut, intact, operators(local, prime, triple[2]))
        named_controls[name] = dict(prime=prime, multipliers=triple, controls=controls)
    triples = tuple(dict.fromkeys((*PREVIOUS_SEVEN, *product(range(1, FIELD), repeat=3))))
    assert len(triples) == (FIELD - 1) ** 3
    # All intact 0,+1,-1 checks precede evaluation of other exponents.
    calibrated = {triple: calibrate(FIELD, triple, cut, intact, matrices[triple[2]])
                  for triple in triples}
    periods, powers = {}, {}
    for t, matrix in matrices.items():
        periods[t], powers[t] = prove_period(matrix, t)

    trials, witnesses = [], []
    remaining = set(range(PERIOD))
    for triple, (ext, controls) in calibrated.items():
        nullities = [tuple(glue(system, matrix, FIELD)["nullity"] for system in ext)
                     for matrix in powers[triple[2]]]
        separates = [n for n, (actual, model) in enumerate(nullities) if actual != model]
        new = {n: nullities[n] for n in separates if n in remaining}
        if new:
            witnesses.append(dict(multipliers=triple, new_classes=new))
            remaining.difference_update(new)
        trials.append(dict(multipliers=triple, controls=controls, nullities_by_residue=nullities,
                           separates=separates, exterior=dict(zip(SYSTEMS, ext, strict=True))))
    previous_coverage = set().union(*(set(trial["separates"]) for trial in trials[:len(PREVIOUS_SEVEN)]))
    receipt = dict(
        task="SP4-M2C E49", freeze_sha256=SECOND_R_PIN, first_R_freeze_sha256=FIRST_R_PIN,
        charts={name: freeze["cases"][name]["full_chart_sha256"] for _, name in CONTROLS},
        exterior_changes=dict(signs_reversed=changed, first_signed_exterior_sha256=digest((old_exterior, old_signs)),
                              second_signed_exterior_sha256=digest((exterior, signs)),
                              presentation_sha256=dict(zip(SYSTEMS, map(digest, cut), strict=True))),
        projected_slots=PROJECTED_SLOTS, positive_cycle_ends=caps, stack_ends=ports,
        strand_order=STRANDS, traversal_directions=DIRECTIONS, copy_crossing_order=local["control"][0],
        mark="positive K meridian after 10.0", prior_named_controls=named_controls,
        field=FIELD, period=PERIOD, action_checks=periods, trials=trials,
        previous_seven_uncovered=sorted(set(range(PERIOD)) - previous_coverage),
        witnesses=witnesses, remaining=sorted(remaining),
    )
    print(json.dumps(receipt, separators=(",", ":")))


if __name__ == "__main__":
    main()
