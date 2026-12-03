"""Read E142/E17 rotations and test the marked longitude with the rim retained."""

import argparse
from collections import Counter, defaultdict
from dataclasses import dataclass
from hashlib import sha256
from itertools import permutations, product
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent
ESD = HERE.parents[2] / "investigations-2" / "09_embedded_surface_disproof" / "numerics"
SOURCES = {
    "e142_trefoil_gate.json": "40ff07ea717fbe3e8df65686ec96927ed512b6c9ce0c54f1a1af3334d37a3027",
    "e146_positive_spectators.json": "7dd5068b0aef69c027767067a7d963d32a05513ed9bc24fe83076bb0ef6ffd0e",
}
CHART_NAMES = ("U0", "U1", "U2", "slide", "gamma_u", "gamma_l")
COMPONENTS = ("U0", "U1", "R", "K", "gamma_u", "gamma_l")
RETAINED = {"R", "K"}
BASING = (17, 0)
K_MERIDIAN, R_MERIDIAN = 10, 77
IDENTITY = (1, 2, 3, 4)
S4 = tuple(permutations(IDENTITY))


def compose(left, right):
    return tuple(left[i - 1] for i in right)


def inverse(p):
    return tuple(p.index(i) + 1 for i in IDENTITY)


def conjugate(p, by):
    return compose(compose(by, p), inverse(by))


def cycle_type(p):
    unseen = set(IDENTITY)
    lengths = []
    while unseen:
        point = min(unseen)
        length = 0
        while point in unseen:
            unseen.remove(point)
            point = p[point - 1]
            length += 1
        lengths.append(length)
    return tuple(sorted(lengths, reverse=True))


def evaluate(word, images):
    result = IDENTITY
    for letter in word:
        factor = images[abs(letter)]
        result = compose(result, factor if letter > 0 else inverse(factor))
    return result


def rotate(dart, turns=2):
    label, slot = dart
    return label, (slot + turns) % 4


def cycle_from_after(word, dart):
    start = word.index(dart) + 1
    return word[start:] + word[:start]


def free_reduce(word):
    result = []
    for letter in word:
        if result and result[-1] == -letter:
            result.pop()
        else:
            result.append(letter)
    return result


def read_json(path, expected_hash=None):
    data = path.read_bytes()
    digest = sha256(data).hexdigest()
    if expected_hash is not None:
        assert digest == expected_hash, path
    return json.loads(data), digest


@dataclass
class Rotation:
    cycles: dict
    signs: dict
    owners: dict
    face_count: int
    linking: list


def read_rotation(chart):
    cycles = dict(zip(COMPONENTS, [tuple(map(tuple, visits)) for visits in
                                   chart["component_entries_by_live_slot"]], strict=True))
    labels = chart["crossing_labels"]
    all_darts = {(label, slot) for label in labels for slot in range(4)}
    owners, twins, incoming = {}, {}, set()
    for name, cycle in cycles.items():
        for entry, following in zip(cycle, cycle[1:] + cycle[:1]):
            exit_dart = rotate(entry)
            assert entry not in owners and exit_dart not in owners
            owners[entry] = owners[exit_dart] = name
            incoming.add(entry)
            assert exit_dart not in twins and following not in twins
            twins[exit_dart], twins[following] = following, exit_dart
    assert set(owners) == set(twins) == all_darts
    assert len(incoming) == 2 * len(labels)
    signs = {label: 1 if ((label, 0) in incoming) != ((label, 1) in incoming) else -1
             for label in labels}
    assert signs == dict(zip(labels, chart["crossing_signs"], strict=True))

    pd = {(label, slot): edge for label, row in zip(labels, chart["pd"], strict=True)
          for slot, edge in enumerate(row)}
    assert Counter(pd.values()) == {edge: 2 for edge in pd.values()}
    assert pd.keys() == twins.keys() and all(pd[a] == pd[b] for a, b in twins.items())
    queue = [min(twins)]
    seen = set(queue)
    for dart in queue:
        for adjacent in (rotate(dart, 1), twins[dart]):
            if adjacent not in seen:
                seen.add(adjacent)
                queue.append(adjacent)
    assert seen == all_darts
    faces = 0
    for dart in sorted(all_darts):
        if dart not in seen:
            continue
        faces += 1
        step = dart
        while step in seen:
            seen.remove(step)
            step = twins[rotate(step, -1)]
        assert step == dart
    assert faces == len(labels) + 2

    sums = Counter()
    for label, sign in signs.items():
        under, over = owners[label, 0], owners[label, 1]
        if under != over:
            sums[under, over] += sign
            sums[over, under] += sign
    assert all(total % 2 == 0 for total in sums.values())
    linking = [[sums[a, b] // 2 for b in COMPONENTS] for a in COMPONENTS]
    return Rotation(cycles, signs, owners, faces, linking)


@dataclass
class Presentation:
    """Generators are labeled by the departures at retained undercrossings."""

    relators: dict
    generators: dict
    arc_before: dict
    arc_after: dict
    u1_visits: list

    @property
    def word(self):
        return [letter for _, letter in self.u1_visits]


def read_presentation(rotation, kept):
    crossings = {label for label in rotation.signs if {rotation.owners[label, 0],
                                                        rotation.owners[label, 1]} <= kept}
    before, after, generators = {}, {}, {}
    for name, cycle in rotation.cycles.items():
        tails = [dart for dart in cycle if dart[1] % 2 == 0 and dart[0] in crossings]
        assert bool(tails) == (name in kept)
        if not tails:
            continue
        arc = tails[-1][0]
        for dart in cycle:
            label, slot = dart
            before[dart] = arc
            if slot % 2 == 0 and label in crossings:
                arc = label
                generators[arc] = name
            after[dart] = arc
        assert arc == tails[-1][0]

    over_at = {label: arc for (label, slot), arc in before.items() if slot % 2 == 1}
    under_at = {label: arc for (label, slot), arc in before.items() if slot % 2 == 0}
    relators = {label: [-sign * over_at[label], under_at[label], sign * over_at[label], -label]
                for label, sign in sorted(rotation.signs.items()) if label in crossings}
    u1_visits = [(label, rotation.signs[label] * over_at[label])
                 for label, slot in cycle_from_after(rotation.cycles["U1"], BASING)
                 if slot % 2 == 0 and label in over_at]
    return Presentation(relators, generators, before, after, u1_visits)


def compare_witness(retained, full, rotation, coloring):
    assert set(retained.generators) == set(coloring)
    assert all(p in S4 for p in coloring.values())
    assert all(evaluate(row, coloring) == IDENTITY for row in retained.relators.values())
    lifting = {dart[0]: retained.arc_after.get(dart) for dart in full.arc_after if dart[1] % 2 == 0}
    full_colors = {arc: coloring[target] if target is not None else IDENTITY
                   for arc, target in lifting.items()}
    full_products = {label: evaluate(row, full_colors) for label, row in full.relators.items()}
    assert set(full_products.values()) == {IDENTITY}
    image = evaluate(retained.word, coloring)
    assert evaluate(full.word, full_colors) == image
    assert full_colors[K_MERIDIAN] == coloring[K_MERIDIAN]
    assert retained.generators[K_MERIDIAN] == "K" and rotation.owners[K_MERIDIAN, 0] == "K"
    meridian = coloring[K_MERIDIAN]
    return {"positive_meridian_images": dict(sorted(coloring.items())),
            "full_meridian_projection": dict(sorted(lifting.items())),
            "full_meridian_images": dict(sorted(full_colors.items())),
            "full_relator_products": full_products,
            "U1_image": image, "U1_cycle_type": cycle_type(image),
            "K_meridian_10_image": meridian, "K_meridian_10_cycle_type": cycle_type(meridian),
            "separates": cycle_type(image) != cycle_type(meridian)}


def by_cycle_type():
    classes = defaultdict(list)
    for p in S4:
        classes[cycle_type(p)].append(p)
    return dict(classes)


S4_CLASSES = by_cycle_type()


def compatible_tables(relators, domains):
    for label, row in relators.items():
        variables = tuple(sorted(set(map(abs, row))))
        supports = tuple(values for values in product(*(sorted(domains[var]) for var in variables))
                         if evaluate(row, dict(zip(variables, values))) == IDENTITY)
        yield label, variables, supports


def propagate(tables, domains):
    """Discard a value only if a row has no support for it in current domains."""
    while True:
        changed = False
        for _, variables, supports in tables:
            available = [values for values in supports
                         if all(value in domains[var] for var, value in zip(variables, values))]
            if not available:
                return False
            for var, values in zip(variables, zip(*available)):
                allowed = set(values)
                if domains[var] != allowed:
                    domains[var] = allowed
                    changed = True
        if not changed:
            return True


def colorings(tables, domains):
    if not propagate(tables, domains):
        return
    remaining = [var for var in domains if len(domains[var]) > 1]
    if not remaining:
        yield {var: next(iter(values)) for var, values in domains.items()}
        return
    var = min(remaining, key=lambda v: (len(domains[v]), v))
    for value in sorted(domains[var]):
        child = domains | {var: {value}}
        yield from colorings(tables, child)


def component_domains(presentation, k_type, r_type):
    return {var: set(S4_CLASSES[k_type if owner == "K" else r_type])
            for var, owner in sorted(presentation.generators.items())}


def forced_values(relators, fixed_images):
    """Derive values only from relators containing one unknown letter."""
    images = dict(fixed_images)
    deductions = []
    while True:
        previous = len(images)
        for label, row in relators.items():
            unknown = [i for i, letter in enumerate(row) if abs(letter) not in images]
            if len(unknown) != 1:
                continue
            i = unknown[0]
            value = inverse(compose(evaluate(row[i+1:], images), evaluate(row[:i], images)))
            letter = row[i]
            images[abs(letter)] = value if letter > 0 else inverse(value)
            deductions.append({"relator": label, "generator": abs(letter), "forced_image": images[abs(letter)]})
        if len(images) == previous:
            break
    contradicted = {}
    for label, row in relators.items():
        if all(abs(letter) in images for letter in row):
            value = evaluate(row, images)
            if value != IDENTITY:
                contradicted[label] = value
    return deductions, contradicted


def fixed_search(presentation, fixed, old_colors):
    domains = component_domains(presentation, cycle_type(old_colors[K_MERIDIAN]),
                                cycle_type(old_colors[R_MERIDIAN]))
    domains.update({var: {old_colors[var]} for var in fixed})
    tables = tuple(compatible_tables(presentation.relators, domains))
    failed = [label for label, _, supports in tables if not supports]
    solutions = list(colorings(tables, domains))
    deductions, contradictions = forced_values(presentation.relators, {var: old_colors[var] for var in fixed})
    assert not (solutions and contradictions)
    return {
        "fixed_old_generators": sorted(fixed),
        "rows_with_no_compatible_choice_before_constraint_propagation": failed,
        "forced_assignments": deductions,
        "forced_assignments_failed_relator_products": contradictions,
        "extension_count": len(solutions),
        "extensions": [{"new_or_freed_images": {var: p for var, p in color.items() if var not in fixed},
                        "U1_image": evaluate(presentation.word, color),
                        "K_meridian_10_image": color[K_MERIDIAN]} for color in solutions],
    }, solutions


def normalized_search(presentation, full, rotation, old_colors):
    """Fix K by conjugacy, then fix R up to the centralizer of that K value."""
    stats, best = [], None
    for k_type, k_class in S4_CLASSES.items():
        k_meridian = min(k_class)
        centralizer = [p for p in S4 if conjugate(k_meridian, p) == k_meridian]
        for r_type, r_class in S4_CLASSES.items():
            domains = component_domains(presentation, k_type, r_type)
            tables = tuple(compatible_tables(presentation.relators, domains))
            r_reps = [p for p in r_class if p == min(conjugate(p, q) for q in centralizer)]
            for r_meridian in r_reps:
                fixed = {K_MERIDIAN: {k_meridian}, R_MERIDIAN: {r_meridian}}
                stabilizer = [p for p in centralizer if conjugate(r_meridian, p) == r_meridian]
                assignments, separating, orbits = [], 0, 0
                for coloring in colorings(tables, domains | fixed):
                    verified = compare_witness(presentation, full, rotation, coloring)
                    values = tuple(coloring[var] for var in sorted(coloring))
                    assignments.append({"images_in_sorted_generator_order": values, "U1_image": verified["U1_image"]})
                    canonical = min(tuple(conjugate(value, p) for value in values) for p in stabilizer)
                    if values == canonical:
                        orbits += 1
                    if not verified["separates"]:
                        continue
                    separating += 1
                    for p in S4:
                        moved = {var: conjugate(value, p) for var, value in coloring.items()}
                        values = tuple(moved[var] for var in sorted(moved))
                        changes = sum(moved[var] != old for var, old in old_colors.items())
                        if best is None or (changes, values) < best[0]:
                            best = ((changes, values), moved)
                stats.append({"normalized_K10": k_meridian, "normalized_R77": r_meridian,
                              "colorings": len(assignments), "conjugacy_orbits": orbits,
                              "separating_colorings": separating, "assignments": assignments})
    return stats, best[1] if best is not None else None


def chart_report(rotation, full, retained, knot):
    u1_linking = rotation.linking[1][2:4]
    assert u1_linking == [0, 1]
    signed_sums = Counter()
    for letter in retained.word:
        signed_sums[retained.generators[abs(letter)]] += 1 if letter > 0 else -1
    assert [signed_sums[component] for component in ("R", "K")] == u1_linking
    return {"crossings": len(rotation.signs), "faces": rotation.face_count,
            "ordered_components": COMPONENTS, "linking_matrix": rotation.linking,
            "U1_linking_with_R_and_K": u1_linking, "U1_basing_after": BASING,
            "full_unfilled_relators": full.relators, "retained_relators": retained.relators,
            "retained_generator_owners": dict(sorted(retained.generators.items())),
            "U1_full_underpass_visits": full.u1_visits,
            "U1_retained_underpass_visits": retained.u1_visits,
            "U1_retained_freely_reduced_word": free_reduce(retained.word),
            "knot_only_relators": knot.relators,
            "U1_knot_only_underpass_visits": knot.u1_visits,
            "U1_knot_only_freely_reduced_word": free_reduce(knot.word)}


def positive_control(turn, printed):
    rotation = read_rotation(turn["full_chart"])
    full = read_presentation(rotation, set(COMPONENTS))
    retained = read_presentation(rotation, RETAINED)
    knot = read_presentation(rotation, {"K"})
    old_colors = {int(var): tuple(p) for var, p in printed["meridian_images"].items()}
    assert len(rotation.signs) == 136 and len(retained.relators) == 33
    assert retained.relators == {int(label): row for label, row in printed["relators"].items()}
    assert retained.u1_visits == [tuple(visit) for visit in printed["U1_visits"]]
    assert free_reduce(knot.word) == [146, -21, 10]
    assert knot.relators[146] == [-16, 10, 16, -146]
    assert knot.relators[147] == [16, 146, -16, -147]
    assert knot.relators[148] == [146, 16, -146, -148]
    assert knot.relators[149] == [-146, 148, 146, -149]
    assert knot.relators[21] == [-149, 147, 149, -21]
    verified = compare_witness(retained, full, rotation, old_colors)
    assert verified["U1_image"] == IDENTITY and verified["K_meridian_10_image"] == (2, 1, 4, 3)
    return rotation, retained, knot, old_colors, chart_report(rotation, full, retained, knot) | {
        "E146_coloring": verified,
    }


def rim_trial(turn, old, old_retained, old_knot, old_colors):
    rotation = read_rotation(turn["full_chart"])
    full = read_presentation(rotation, set(COMPONENTS))
    retained = read_presentation(rotation, RETAINED)
    knot = read_presentation(rotation, {"K"})
    fresh = set(rotation.signs) - set(old.signs)
    assert all([d for d in rotation.cycles[n] if d[0] not in fresh] == list(old.cycles[n])
               for n in COMPONENTS)
    assert all(rotation.signs[label] == sign for label, sign in old.signs.items())
    assert rotation.linking == old.linking
    assert knot.relators == old_knot.relators and knot.word == old_knot.word
    assert all(retained.generators[var] == owner for var, owner in old_retained.generators.items())
    # Collapsing the new undercrossings recovers the old arc containing its
    # departure. Old labels name only the first segment of a split arc.
    collapsed_arcs = {}
    for name in sorted(RETAINED):
        old_cycle = old.cycles[name]
        start = next(d for d in old_cycle if d[1] % 2 == 0 and d[0] in old_retained.generators)
        old_arc = start[0]
        for dart in cycle_from_after(rotation.cycles[name], start):
            label, slot = dart
            if dart in old_retained.arc_after:
                old_arc = old_retained.arc_after[dart]
            if slot % 2 == 0 and label in retained.generators:
                collapsed_arcs[label] = old_arc
    assert all(collapsed_arcs[var] == var for var in old_retained.generators)
    parent = {var: arc for var, arc in sorted(collapsed_arcs.items()) if var in fresh}
    assert set(parent) == set(retained.generators) - set(old_colors)
    continued = {var: old_colors[arc] for var, arc in collapsed_arcs.items()}
    continued_failures = {label: evaluate(row, continued) for label, row in retained.relators.items()
                          if evaluate(row, continued) != IDENTITY}

    literal, literal_solutions = fixed_search(retained, set(old_colors), old_colors)
    split, split_solutions = fixed_search(retained, set(old_colors) - set(parent.values()), old_colors)
    search, selected = normalized_search(retained, full, rotation, old_colors)
    assert any(row["separating_colorings"] for row in search) == (selected is not None)
    for coloring in literal_solutions + split_solutions:
        compare_witness(retained, full, rotation, coloring)
    report = chart_report(rotation, full, retained, knot) | {
        "turn": turn["core_turn"], "new_crossing_signs": dict(sorted((label, rotation.signs[label])
                                                                      for label in fresh)),
        "new_retained_generators_to_unsplit_old_arcs": parent,
        "unsplit_color_on_every_segment_failed_relator_products": continued_failures,
        "literal_E146_extension": literal, "extension_fixing_only_unsplit_old_arcs": split,
        "S4_assignment_generator_order": sorted(retained.generators),
        "S4_solution_counts": {
            "anchor_pairs": len(search),
            "normalized_assignments": sum(row["colorings"] for row in search),
            "simultaneous_conjugacy_orbits": sum(row["conjugacy_orbits"] for row in search),
            "separating_assignments": sum(row["separating_colorings"] for row in search),
            "assignments_with_equal_U1_and_K10_images": sum(
                assignment["U1_image"] == row["normalized_K10"]
                for row in search for assignment in row["assignments"]
            ),
        },
        "S4_normalized_search": search,
    }
    if selected is not None:
        verified = compare_witness(retained, full, rotation, selected)
        assert verified["separates"]
        report["separating_coloring"] = verified
        report["changed_literal_E146_assignments"] = {
            var: {"old": old_colors[var], "new": p} for var, p in sorted(selected.items())
            if var in old_colors and p != old_colors[var]
        }
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--control-only", action="store_true", help="read only the archival positive chart")
    args = parser.parse_args()
    archive, old_pin = read_json(ESD / "e142_trefoil_gate.json", SOURCES["e142_trefoil_gate.json"])
    printed, witness_pin = read_json(ESD / "e146_positive_spectators.json", SOURCES["e146_positive_spectators.json"])
    assert tuple(archive["ordered_components"]) == CHART_NAMES
    positive, = [turn for turn in archive["turns"] if turn["core_turn"] == 1]
    old, old_retained, old_knot, old_colors, control = positive_control(positive, printed["positive_with_R"])
    output = {"task": "SP4-M2C E18", "inputs_sha256": {"e142_trefoil_gate.json": old_pin,
                                                      "e146_positive_spectators.json": witness_pin},
              "old_positive_control": control}
    if not args.control_only:
        packet, pin = read_json(HERE / "charts.json")
        assert tuple(packet["ordered_components"]) == CHART_NAMES
        turns = sorted(packet["turns"], key=lambda t: t["core_turn"])
        assert [turn["core_turn"] for turn in turns] == [-1, 1]
        output["inputs_sha256"]["charts.json"] = pin
        output["E17_rim_trials"] = [rim_trial(t, old, old_retained, old_knot, old_colors) for t in turns]
    print(json.dumps(output, separators=(",", ":")))


if __name__ == "__main__":
    main()
