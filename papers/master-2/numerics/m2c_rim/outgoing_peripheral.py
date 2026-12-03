"""M2C E32: test the actual outgoing peripheral words using scalar affine images."""

import argparse
from collections import Counter
from dataclasses import dataclass
from itertools import product
import json
from pathlib import Path

from check_group import (
    BASING, COMPONENTS, ESD, HERE, SOURCES, cycle_from_after, free_reduce,
    read_json, read_rotation,
)


PRIMES = (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31)
K_BASING = (10, 0)
KEEP_SCOPES = (("K",), ("U0", "K"), ("R", "K"), ("U0", "R", "K"))
IDENTITY = (1, 0)
E145_DIGEST = "cda9656ee20a2c2e4e4508e3e7359357bfe54e1ee3ec767a423b201b206d1bbf"


@dataclass
class Presentation:
    kept: tuple
    owners: dict
    generator_darts: dict
    after: dict
    rows: dict
    u1_visits: tuple
    u1_longitude: tuple
    k_meridian: int


def wire(rotation, kept):
    kept = tuple(kept)
    retained = set(kept)
    labels = {c for c in rotation.signs if {rotation.owners[c, 0], rotation.owners[c, 1]} <= retained}
    owners, generator_darts, after, overs, unders = {}, {}, {}, {}, {}
    first_fresh = max(rotation.signs) + 1
    for component in kept:
        cycle = rotation.cycles[component]
        cut_at = [dart for dart in cycle if dart[1] % 2 == 0 and dart[0] in labels]
        if cut_at:
            arc = cut_at[-1][0]
        else:
            arc = first_fresh + COMPONENTS.index(component)
            owners[arc] = component
            generator_darts[arc] = None
        for dart in cycle:
            label, slot = dart
            if slot % 2:
                overs[label] = arc
            elif label in labels:
                unders[label] = arc
                arc = label
                owners[arc] = component
                generator_darts[arc] = dart
            after[dart] = arc

    rows = {c: (-rotation.signs[c] * overs[c], unders[c], rotation.signs[c] * overs[c], -c)
            for c in sorted(labels)}
    visits = tuple((c, rotation.signs[c] * overs[c])
                   for c, slot in cycle_from_after(rotation.cycles["U1"], BASING)
                   if slot % 2 == 0 and c in overs)
    longitude = tuple(letter for _, letter in visits)
    if "U1" in kept:
        self_writhe = sum(rotation.signs[c] for c, letter in visits if owners[abs(letter)] == "U1")
        meridian = after[BASING]
        assert owners[meridian] == "U1"
        correction = (-meridian,) * self_writhe if self_writhe >= 0 else (meridian,) * -self_writhe
        longitude += correction
    k_meridian = after[K_BASING]
    assert owners[k_meridian] == "K"
    powers = Counter()
    for letter in longitude:
        powers[owners[abs(letter)]] += 1 if letter > 0 else -1
    u1 = COMPONENTS.index("U1")
    assert all(powers[name] == rotation.linking[u1][COMPONENTS.index(name)] for name in kept)
    assert all(powers[name] == (name == "K") for name in retained & {"U0", "U1", "R", "K"})
    return Presentation(kept, owners, generator_darts, after, rows, visits, longitude, k_meridian)


def meridian_projection(full, projected):
    mapping = {}
    for arc, owner in full.owners.items():
        if owner not in projected.kept:
            mapping[arc] = None
        else:
            dart = full.generator_darts[arc]
            mapping[arc] = arc if dart is None else projected.after[dart]
            assert projected.owners[mapping[arc]] == owner

    def project(word):
        return free_reduce((1 if letter > 0 else -1) * mapping[abs(letter)]
                           for letter in word if mapping[abs(letter)] is not None)

    assert mapping[full.k_meridian] == projected.k_meridian
    assert project(full.u1_longitude) == free_reduce(projected.u1_longitude)
    for label, row in full.rows.items():
        expect = projected.rows.get(label, ())
        assert project(row) == free_reduce(expect), label
    return mapping


def scale_add(row, other, scale, p):
    for variable, coefficient in other.items():
        value = (row.get(variable, 0) + scale * coefficient) % p
        if value:
            row[variable] = value
        else:
            row.pop(variable, None)


def linear_word(word, multiplier, inverse, p):
    """Translation of a product of maps x -> a*x+b, with rightmost map acting first."""
    a, b = 1, {}
    for letter in word:
        variable = abs(letter)
        m = multiplier[variable]
        if letter > 0:
            scale = a
            a = a * m % p
        else:
            a = a * inverse[m] % p
            scale = -a
        value = (b.get(variable, 0) + scale) % p
        if value:
            b[variable] = value
        else:
            b.pop(variable, None)
    return a, b


def evaluate(word, images, p):
    """Replay using group products on numerical pairs, independently of the linearization."""
    a, b = IDENTITY
    for letter in word:
        m, t = images[abs(letter)]
        if letter < 0:
            m = pow(m, -1, p)
            t = -m * t
        a, b = a * m % p, (b + a * t) % p
    return a, b


def normal_form(row, pivots, p):
    while known := (row.keys() & pivots.keys()):
        variable = min(known, key=lambda x: pivots[x][0])
        scale_add(row, pivots[variable][1], -row[variable], p)
    return row


def echelon(rows, inverse, p):
    occurrence = Counter(x for row in rows for x in row)
    pivots = {}
    for row in sorted(rows, key=len):
        row = normal_form(row.copy(), pivots, p)
        if row:
            variable = min(row, key=lambda x: (occurrence[x], x))
            normalization = inverse[row[variable]]
            pivots[variable] = (len(pivots), {x: b * normalization % p for x, b in row.items()})
    return pivots


def multiplier_group(values, p):
    group = {1}
    for value in values:
        powers = {1}
        power = value
        while power != 1:
            powers.add(power)
            power = power * value % p
        group = {a * b % p for a in group for b in powers}
    return group


def translation_separator(left, right, group, inverse, p):
    """Find free coordinates on which the translation forms are in distinct orbits."""
    if not left and not right:
        return "both_zero", None
    if not left or not right:
        return "one_zero_form", {min(left or right): 1}

    base = min(right)
    ratio = left.get(base, 0) * inverse[right[base]] % p
    for variable in sorted(left.keys() | right.keys()):
        if (left.get(variable, 0) - ratio * right.get(variable, 0)) % p:
            cancel = -right.get(variable, 0) * inverse[right[base]] % p
            return "independent_forms", {variable: 1, base: cancel}
    if ratio not in group:
        return "ratio_outside_image_multipliers", {base: 1}
    return ("equal_forms" if ratio == 1 else "proportional_in_image_orbit"), None


def character_trial(wiring, character, inverse, p):
    multiplier = {arc: character[owner] for arc, owner in wiring.owners.items()}
    rows = []
    for word in wiring.rows.values():
        a, row = linear_word(word, multiplier, inverse, p)
        assert a == 1
        rows.append(row)
    pivots = echelon(rows, inverse, p)
    a, left = linear_word(wiring.u1_longitude, multiplier, inverse, p)
    assert a == multiplier[wiring.k_meridian] == 1
    left = normal_form(left, pivots, p)
    right = normal_form({wiring.k_meridian: 1}, pivots, p)
    group = multiplier_group(character.values(), p)
    kind, free_values = translation_separator(left, right, group, inverse, p)
    witness = None
    if free_values is not None:
        values = {arc: free_values.get(arc, 0) for arc in multiplier}
        for arc, (_, row) in reversed(pivots.items()):
            values[arc] = -sum(b * values[x] for x, b in row.items() if x != arc) % p
        witness = {arc: (a, values[arc]) for arc, a in sorted(multiplier.items())}
    return len(pivots), kind, witness


def replay(full, wiring, full_to_projected, witness, p):
    assert set(witness) == set(wiring.owners)
    assert all(1 <= a < p and 0 <= b < p for a, b in witness.values())
    images = {arc: witness.get(target, IDENTITY) for arc, target in sorted(full_to_projected.items())}
    row_products = {c: evaluate(word, images, p) for c, word in full.rows.items()}
    assert all(value == IDENTITY for value in row_products.values())
    assert all(evaluate(word, witness, p) == IDENTITY for word in wiring.rows.values())
    longitude = evaluate(full.u1_longitude, images, p)
    meridian = images[full.k_meridian]
    assert longitude == evaluate(wiring.u1_longitude, witness, p)
    assert meridian == witness[wiring.k_meridian]
    assert longitude[0] == meridian[0] == 1
    group = sorted(multiplier_group({a for a, _ in images.values()}, p))
    assert all(longitude[1] != a * meridian[1] % p for a in group)
    return dict(full_positive_meridian_images=images, full_row_products=row_products,
                full_U1_longitude_image=longitude, full_positive_K_meridian_image=meridian,
                actual_image_multiplier_subgroup=group,
                separates_in_full_affine_group=(longitude[1] == 0) != (meridian[1] == 0))


def compare(full, wiring):
    full_to_projected = meridian_projection(full, wiring)
    spectators = tuple(name for name in wiring.kept if name != "K")
    result = dict(kept_after_meridional_fillings=wiring.kept,
                  geometric_exterior_before_U1_filling=["U1", *wiring.kept],
                  projected_Wirtinger_rows=wiring.rows, projected_generator_owners=wiring.owners,
                  projected_U1_underpasses=wiring.u1_visits, projected_U1_longitude=wiring.u1_longitude,
                  projected_positive_K_meridian=wiring.k_meridian, full_to_projected=full_to_projected,
                  by_prime=[], separating_certificate=None)
    for p in PRIMES:
        inverse = {a: pow(a, -1, p) for a in range(1, p)}
        ranks, kinds = Counter(), Counter()
        stats = dict(p=p, candidate_characters=(p - 1) ** len(spectators),
                     row_ranks=ranks, peripheral_form_cases=kinds)
        result["by_prime"].append(stats)
        for values in product(range(1, p), repeat=len(spectators)):
            character = {"K": 1, **dict(zip(spectators, values, strict=True))}
            rank, kind, witness = character_trial(wiring, character, inverse, p)
            ranks[rank] += 1
            kinds[kind] += 1
            if witness is not None:
                result["separating_certificate"] = dict(p=p, character=character, kind=kind,
                                                        **replay(full, wiring, full_to_projected, witness, p))
                return result
    return result


def archived_control(archive, e145):
    positive, = (turn for turn in archive["turns"] if turn["core_turn"] == 1)
    rotation = read_rotation(positive["full_chart"])
    pair_labels = {c for c in rotation.signs if {rotation.owners[c, 0], rotation.owners[c, 1]} <= {"U1", "K"}}
    pair_chart = e145["initial"]
    assert e145["source_sha256"] == SOURCES["e142_trefoil_gate.json"]
    assert dict(zip(pair_chart["crossing_labels"], pair_chart["crossing_signs"], strict=True)) == {
        c: rotation.signs[c] for c in pair_labels}
    assert tuple(tuple(map(tuple, cycle)) for cycle in pair_chart["component_entries_by_live_slot"]) == tuple(
        tuple(dart for dart in rotation.cycles[name] if dart[0] in pair_labels) for name in ("U1", "K"))
    wiring = wire(rotation, ("K",))
    assert free_reduce(wiring.u1_longitude) == [146, -21, 10]
    assert wiring.rows[146] == (-16, 10, 16, -146)
    assert wiring.rows[147] == (16, 146, -16, -147)
    assert wiring.rows[148] == (146, 16, -146, -148)
    assert wiring.rows[149] == (-146, 148, 146, -149)
    assert wiring.rows[21] == (-149, 147, 149, -21)
    result = compare(wire(rotation, COMPONENTS), wiring)
    assert result["separating_certificate"] is None
    assert all(stats["peripheral_form_cases"] == {"equal_forms": 1} for stats in result["by_prime"])
    return dict(E145_initial_pair_crossings=len(pair_labels), E143_reduced_U1_word=[146, -21, 10],
                E143_equal_generator_pair=[146, 21], **result)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--chart", type=Path, default=HERE / "outgoing_chart.json")
    parser.add_argument("--expected-sha256", required=True, help="approved E31 freeze digest")
    args = parser.parse_args()
    outgoing, outgoing_digest = read_json(args.chart, args.expected_sha256)
    assert tuple(outgoing["ordered_components"]) == ("U0", "U1", "U2", "slide", "gamma_u", "gamma_l")
    archive, archive_digest = read_json(ESD / "e142_trefoil_gate.json", SOURCES["e142_trefoil_gate.json"])
    e145, e145_digest = read_json(ESD / "e145_positive_pair.json", E145_DIGEST)
    control = archived_control(archive, e145)
    rotation = read_rotation(outgoing["full_chart"])
    full = wire(rotation, COMPONENTS)
    report = dict(task="SP4-M2C E32", input_sha256={args.chart.name: outgoing_digest,
                  "e142_trefoil_gate.json": archive_digest, "e145_positive_pair.json": e145_digest},
                  primes=PRIMES, component_order=COMPONENTS, linking_matrix=rotation.linking,
                  faces=rotation.face_count, full_crossings=len(rotation.signs),
                  full_Wirtinger_rows=full.rows, full_generator_owners=full.owners,
                  full_U1_basing_after=BASING, full_U1_underpasses=full.u1_visits,
                  full_U1_preferred_longitude=full.u1_longitude, full_K_basing_after=K_BASING,
                  full_positive_K_meridian=full.k_meridian, archived_deleted_positive_control=control,
                  outgoing_tests=[])
    for kept in KEEP_SCOPES:
        test = compare(full, wire(rotation, kept))
        report["outgoing_tests"].append(test)
        if test["separating_certificate"] is not None:
            break
    print(json.dumps(report, separators=(",", ":")))


if __name__ == "__main__":
    main()
