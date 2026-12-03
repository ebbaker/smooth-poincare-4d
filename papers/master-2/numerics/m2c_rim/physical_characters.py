"""E44 exact affine comparison on released physical-parallel rotations."""

from argparse import ArgumentParser
from collections import defaultdict
from hashlib import sha256
from itertools import product
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent
PAIR = (HERE.parents[2] / "investigations-2" / "09_embedded_surface_disproof"
        / "numerics" / "e142_trefoil_gate.json")
PINS = {
    "e142_trefoil_gate.json": "40ff07ea717fbe3e8df65686ec96927ed512b6c9ce0c54f1a1af3334d37a3027",
    "outgoing_chart.json": "8b6776b02aaa265fbe8d9c7842fabd04985274545f9c0d3d1383540418b25a57",
    "projected_joint_freeze.json": "fa53c73d1113ee9cb575241d10b4b0cb52f430b8c108d3700e82974297d5eefd",
    "projected_affine_audit.json": "55844e4a0ab437c72baee11b4eca11263c5771febf41079609558e1d5e9a6a27",
    "joint_survivors.json": "d0930b1804dbd48b6541d6b17e7f2d405a2cd2bd627adb8bdf1e18bfe40b1378",
    "remaining_r_characters.json": "1029d51dd6157bb6d3739fc6141f6bce52442a11d9fcefb11c7841b34bdf8160",
}
SLOTS = ("U0", "U1", "R", "K", "upper", "lower")
PROJECTIONS = {"R": ("U1", "R", "K"), "U0": ("U0", "U1", "K")}
JOINT = (("U0", "U1", "R", "K"), 3, (2, 2, 1, 2))
CHARACTERS = {
    "R": (("E41 F5 (2,2,3)", 5, (2, 2, 3)),
          ("E41 F5 (2,2,4)", 5, (2, 2, 4)),
          ("E41 F5 (2,3,3)", 5, (2, 3, 3)),
          ("E41 F5 (2,4,3)", 5, (2, 4, 3)),
          ("E40 F7 (2,4,2)", 7, (2, 4, 2)),
          ("E40 joint F3 restricted to R", 3, (2, 1, 2))),
    "U0": (("E40 F5 (2,2,4)", 5, (2, 2, 4)),
           ("E40 joint F3 restricted to U0", 3, (2, 2, 2))),
}
CASES = ("plus", "minus", "control")


def digest(value):
    return sha256(json.dumps(value, separators=(",", ":")).encode()).hexdigest()


def pinned_json(path, expected):
    data = path.read_bytes()
    actual = sha256(data).hexdigest()
    if actual != expected:
        raise ValueError(f"{path.name}: SHA-256 {actual} differs from the pin {expected}")
    return json.loads(data)


def canonical_chart(cycles):
    visits, edges = defaultdict(list), []
    for cycle in cycles:
        for incoming, successor in zip(cycle, cycle[1:] + cycle[:1], strict=True):
            label, slot = incoming
            assert 0 <= slot < 4
            visits[label].append(slot)
            twin = (label, (slot + 2) % 4)
            edges.append(tuple(sorted((twin, successor))))
    edge_numbers = {dart: i for i, edge in enumerate(sorted(edges)) for dart in edge}
    assert len(edge_numbers) == 4 * len(visits) and len(edges) == 2 * len(visits)
    labels, signs = sorted(visits), []
    for label in labels:
        even, odd = sorted(visits[label], key=lambda slot: slot % 2)
        assert even % 2 == 0 and odd % 2 == 1
        signs.append(1 if (odd - even) % 4 == 3 else -1)
    pd = [[edge_numbers[label, slot] for slot in range(4)] for label in labels]
    return dict(crossing_labels=labels, crossing_signs=signs, pd=pd,
                component_entries_by_live_slot=cycles)


def checked_chart(record):
    chart = record["full_chart"]
    cycles = tuple(tuple(map(tuple, cycle)) for cycle in chart["component_entries_by_live_slot"])
    assert len(cycles) == 6 and all(cycles)
    rebuilt = canonical_chart(cycles)
    assert rebuilt["crossing_signs"] == chart["crossing_signs"], "oriented crossing signs"
    assert digest(rebuilt) == digest(chart) == record["full_chart_sha256"], "canonical rotation"
    assert (10, 0) in cycles[SLOTS.index("K")], "positive K meridian mark"
    return chart


def presentation(chart, kept):
    cycles = dict(zip(SLOTS, map(tuple, chart["component_entries_by_live_slot"]), strict=True))
    occurrences = defaultdict(list)
    for name in kept:
        for label, slot in cycles[name]:
            occurrences[label].append((name, slot))
    surviving = {label for label, visits in occurrences.items() if len(visits) == 2}
    arcs, ports = [], {}
    for name in kept:
        cycle = cycles[name]
        starts = [i for i, (label, slot) in enumerate(cycle) if label in surviving and slot % 2 == 0]
        # Split the cyclic sequence at outgoing underpasses. Retain a whole
        # circle as one arc if its projection has no underpass.
        for index, start in enumerate(starts or [0]):
            end = starts[(index + 1) % len(starts)] if starts else start
            length = (end - start) % len(cycle) or len(cycle)
            arc = len(arcs)
            arcs.append((name, tuple(cycle[start]) if starts else None))
            for step in range(length):
                ports[tuple(cycle[(start + step) % len(cycle)])] = arc
    mark = ports[10, 0]
    assert arcs[mark][0] == "K"

    previous = {tuple(dart): tuple(cycle[i - 1]) for name in kept
                for cycle in (cycles[name],) for i, dart in enumerate(cycle)}
    signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    crossings = []
    for label in sorted(surviving):
        (_, under), (_, over) = sorted(occurrences[label], key=lambda visit: visit[1] % 2)
        incoming, outgoing = ports[previous[label, under]], ports[label, under]
        overpass = ports[label, over]
        assert ports[previous[label, over]] == overpass
        assert arcs[incoming][0] == arcs[outgoing][0]
        crossings.append((label, signs[label], incoming, overpass, outgoing))
    return arcs, crossings, mark


def sparse(terms, prime):
    row = {}
    for arc, value in terms:
        row[arc] = (row.get(arc, 0) + value) % prime
    return {arc: value for arc, value in row.items() if value}


def row_and_word(crossing, multipliers, prime):
    _, sign, incoming, over, outgoing = crossing
    t_in, t_over = multipliers[incoming], multipliers[over]
    word = ((over, -sign), (incoming, 1), (over, sign), (outgoing, -1))
    if sign == 1:
        terms = ((outgoing, t_over), (incoming, -1), (over, 1 - t_in))
        scale = -pow(t_over, -1, prime)
    else:
        terms = ((outgoing, 1), (incoming, -t_over), (over, t_in - 1))
        scale = -1
    return sparse(terms, prime), word, scale


def affine_word(word, multipliers, translations, prime):
    slope, offset = 1, 0
    for arc, power in reversed(word):
        t, b = multipliers[arc], translations[arc]
        if power == -1:
            t = pow(t, -1, prime)
            b = -t * b
        slope, offset = t * slope % prime, (t * offset + b) % prime
    return slope, offset


def row_echelon(rows, prime):
    pivots = {}
    for row in sorted(rows, key=len):
        row = row.copy()
        while row:
            head = max(row)
            coefficient = row[head]
            if head not in pivots:
                scale = pow(coefficient, -1, prime)
                pivots[head] = {arc: value * scale % prime for arc, value in row.items()}
                break
            for arc, value in pivots[head].items():
                remainder = (row.get(arc, 0) - coefficient * value) % prime
                if remainder:
                    row[arc] = remainder
                else:
                    row.pop(arc, None)
    return pivots


def solve(pres, character, prime, extend=False):
    arcs, crossings, mark = pres
    arcs = list(arcs)
    if extend:
        added = len(arcs)
        arcs.append(("U1", "centralizing meridian"))
    multipliers = [character[name] for name, _ in arcs]
    assert all(0 < t < prime for t in multipliers)
    relations = [row_and_word(c, multipliers, prime) for c in crossings]
    if extend:
        row = sparse(((mark, 1 - multipliers[added]), (added, multipliers[mark] - 1)), prime)
        word = ((mark, 1), (added, 1), (mark, -1), (added, -1))
        relations.append((row, word, 1))

    # Check each signed relation on unit translations on its own support.
    # This checks row coefficients even when the eventual kernel is trivial.
    translation = [0] * len(arcs)
    for row, word, scale in relations:
        relation_support = {arc for arc, _ in word}
        assert row.keys() <= relation_support
        for arc in relation_support:
            translation[arc] = 1
            slope, offset = affine_word(word, multipliers, translation, prime)
            assert slope == 1 and offset == row.get(arc, 0) * scale % prime
            translation[arc] = 0

    rows = [row for row, _, _ in relations]
    words = [word for _, word, _ in relations]
    pivots = row_echelon(rows, prime)
    ordered_pivots = sorted(pivots)
    free = sorted(set(range(len(arcs))) - pivots.keys())
    basis = []
    for column in free:
        values = [0] * len(arcs)
        values[column] = 1
        for head in ordered_pivots:
            values[head] = -sum(value * values[arc] for arc, value in pivots[head].items()) % prime
        assert all(values[arc] == (arc == column) for arc in free)
        assert all(sum(value * values[arc] for arc, value in row.items()) % prime == 0 for row in rows)
        assert all(affine_word(word, multipliers, values, prime) == (1, 0) for word in words)
        basis.append(values)
    return dict(generators=len(arcs), relations=len(rows), rank=len(pivots), nullity=len(free),
                assignments=prime ** len(free), marked_K_arc=arcs[mark],
                arc_order_sha256=digest(arcs), original_words_sha256=digest(words),
                basis_sha256=digest(basis), free_arcs=[arcs[arc] for arc in free])


def systems(chart, kept):
    return presentation(chart, kept), presentation(chart, tuple(name for name in kept if name != "U1"))


def trial(presentations, kept, prime, values):
    character = dict(zip(kept, values, strict=True))
    actual, deleted = presentations
    actual = solve(actual, character, prime)
    extension = solve(deleted, character, prime, extend=True)
    return dict(prime=prime, character=character, actual=actual, centralizing=extension,
                separates=actual["assignments"] != extension["assignments"])


def check_archive(observed, expected):
    for new_key, old_key in (("actual", "outgoing"), ("centralizing", "local_meridian")):
        new, old = observed[new_key], expected[old_key]
        for name in ("rank", "generators", "relations"):
            assert new[name] == old[name], (name, new, old)
        assert new["nullity"] == old.get("nullity", old.get("dimension"))


def historical_controls():
    archive = {name: pinned_json(PAIR if name == PAIR.name else HERE / name, pin)
               for name, pin in PINS.items()}
    pair, = (turn for turn in archive[PAIR.name]["turns"] if turn["core_turn"] == 1)
    pair_chart = checked_chart(pair)
    pair_names = ("U1", "K")
    pair_sys = systems(pair_chart, pair_names)
    pair_trials = [trial(pair_sys, pair_names, prime, values)
                   for prime in (3, 5, 7) for values in product(range(1, prime), repeat=2)]
    assert len(pair_trials) == 56 and not any(row["separates"] for row in pair_trials)

    parent = checked_chart(archive["outgoing_chart.json"])
    selected = archive["projected_joint_freeze.json"]
    selected_chart = checked_chart(selected)
    e39 = archive["joint_survivors.json"]["measurements"]
    e40 = archive["projected_affine_audit.json"]
    e40_r = {row["R_box"]: row for row in e40["R_tests"]}
    e41 = {row["R_portal"]: row for row in archive["remaining_r_characters.json"]["tests"]}
    r_controls, distinct_f5 = [], set()
    assert set(e40_r) == {row["R_portal"] for row in e39}
    for overlay in e39:
        portal, switches = overlay["R_portal"], set(overlay["switches"])
        cycles = tuple(tuple((label, (slot + (label in switches)) % 4) for label, slot in cycle)
                       for cycle in parent["component_entries_by_live_slot"])
        chart = canonical_chart(cycles)
        chart_hash = digest(chart)
        assert chart_hash == overlay["full_chart_sha256"] == e40_r[portal]["chart_sha256"]
        if portal == 1518:
            assert chart_hash == selected["full_chart_sha256"]
        kept = PROJECTIONS["R"]
        r_systems = systems(chart, kept)
        f7 = trial(r_systems, kept, 7, (2, 4, 2))
        assert f7["character"] == e40_r[portal]["character"] and e40_r[portal]["prime"] == 7
        check_archive(f7, e40_r[portal])
        result = dict(R_portal=portal, chart_sha256=chart_hash, E40_F7=f7)
        if portal in e41:
            prior = e41[portal]["separator"]
            values = tuple(prior["character"][name] for name in kept)
            assert chart_hash == e41[portal]["full_chart_sha256"] and prior["prime"] == 5
            result["E41_F5"] = trial(r_systems, kept, 5, values)
            check_archive(result["E41_F5"], prior)
            distinct_f5.add(values)
        r_controls.append(result)
    assert distinct_f5 == {values for _, prime, values in CHARACTERS["R"] if prime == 5}

    kept = PROJECTIONS["U0"]
    u0_control = trial(systems(selected_chart, kept), kept, 5, (2, 2, 4))
    joint_names, joint_prime, joint_values = JOINT
    joint_control = trial(systems(selected_chart, joint_names), joint_names, joint_prime, joint_values)
    for new, old in ((u0_control, e40["U0_test_on_selected"]), (joint_control, e40["joint_control"])):
        assert new["prime"] == old["prime"] and new["character"] == old["character"]
        check_archive(new, old)
    return dict(positive_pair_chart_sha256=pair["full_chart_sha256"],
                positive_pair_trials=len(pair_trials), positive_pair_trials_sha256=digest(pair_trials),
                old_R_overlays=r_controls, old_selected_U0=u0_control, old_selected_joint=joint_control)


def released_trials(spectator, freeze_pin):
    name = f"physical_{spectator}_freeze.json"
    frozen = pinned_json(HERE / name, freeze_pin)
    assert frozen["cases"].keys() == set(CASES)
    kept = PROJECTIONS[spectator]
    joint_names, joint_prime, joint_values = JOINT
    restricted = dict(zip(joint_names, joint_values, strict=True))
    trials = {}
    for case_name in CASES:
        record = frozen["cases"][case_name]
        chart = checked_chart(record)
        presentations = systems(chart, kept)
        for label, prime, values in CHARACTERS[spectator]:
            if prime == joint_prime:
                assert values == tuple(restricted[name] for name in kept)
        trials[case_name] = dict(full_chart_sha256=record["full_chart_sha256"],
                                 tests={label: trial(presentations, kept, prime, values)
                                        for label, prime, values in CHARACTERS[spectator]})
    return dict(freeze_file=name, freeze_sha256=freeze_pin, kept=kept, cases=trials)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--r", metavar="SHA256", help="pin of the released R freeze")
    parser.add_argument("--u0", metavar="SHA256", help="pin of the released U0 freeze")
    args = parser.parse_args()
    if args.u0 and not args.r:
        parser.error("the ordered experiment reads the released R freeze before U0")
    receipt = dict(task="SP4-M2C E44", slots=SLOTS, archived_inputs_sha256=PINS,
                   historical_controls=historical_controls(), released_tests={})
    for spectator, pin in (("R", args.r), ("U0", args.u0)):
        if pin:
            receipt["released_tests"][spectator] = released_trials(spectator, pin)
    print(json.dumps(receipt, separators=(",", ":")))


if __name__ == "__main__":
    main()
