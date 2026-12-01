"""Mark the U1 cover and test the surviving deletion on signed #75."""
from collections import Counter
from hashlib import sha256
from itertools import product
import json
from pathlib import Path

SOURCE = Path(__file__).resolve().parents[1] / "row1_lower_strip/receipt.json"
DIGEST = "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd"
AXIS = "U1"
RIM = "U2"
DEGREE = 7


def read_chart(strip):
    raw = strip["chart_in_raw_slots_and_inherited_printed_arrows"]
    cycles = dict(zip(strip["ordered_components"], raw["component_entries_by_live_slot"], strict=True))
    signs = dict(zip(raw["crossing_labels"], raw["crossing_signs"], strict=True))
    assert len(signs) == 128 and len(cycles) == 6
    incoming = {tuple(dart) for cycle in cycles.values() for dart in cycle}
    assert len(incoming) == 256
    edges = dict(zip(signs, raw["pd"], strict=True))
    for cycle in cycles.values():
        for (label, slot), (next_label, next_slot) in zip(cycle, cycle[1:] + cycle[:1]):
            assert edges[label][(slot + 2) % 4] == edges[next_label][next_slot]
    dart_counts = Counter(number for row in edges.values() for number in row)
    assert len(dart_counts) == 256 and set(dart_counts.values()) == {2}
    assert all(sign == (1 if ((label, 0) in incoming) != ((label, 1) in incoming) else -1)
               for label, sign in signs.items())
    for name in (AXIS, RIM):
        assert len({label for label, _ in cycles[name]}) == len(cycles[name])
    assert {label for label, _ in cycles[AXIS]}.isdisjoint({label for label, _ in cycles[RIM]})

    owner, over, under_order = {}, {}, {}
    for name, cycle in cycles.items():
        first = next(i for i, (_, slot) in enumerate(cycle) if slot % 2 == 0)
        cycle = cycle[first:] + cycle[:first]
        for label, slot in cycle:
            if slot % 2 == 0:
                arc = label  # Arcs are named by the crossing they leave under.
                owner[arc] = name
            else:
                assert label not in over
                over[label] = arc
        under_order[name] = [label for label, slot in cycle[1:] + cycle[:1] if slot % 2 == 0]
    assert owner.keys() == over.keys() == signs.keys()

    relations, longitude, levels, dot_visits = [], {}, {}, {}
    for name, crossing_order in under_order.items():
        incoming_arc = crossing_order[-1]
        level = 0
        longitude[name], dot_visits[name] = [], []
        for crossing in crossing_order:
            levels[incoming_arc] = level
            sign = signs[crossing]
            over_arc = over[crossing]
            longitude[name].append((over_arc, sign))
            relation = ((over_arc, -sign), (incoming_arc, 1),
                        (over_arc, sign), (crossing, -1))
            relations.append(relation)
            if owner[over_arc] in (AXIS, RIM):
                before = level
                level += sign * (owner[over_arc] == AXIS)
                dot_visits[name].append((crossing, owner[over_arc], sign, before, level))
            incoming_arc = crossing
        assert level == (1 if name == "gamma_l" else 0)
    starts = {name: order[-1] for name, order in under_order.items()}
    return owner, relations, longitude[RIM], levels, dot_visits, starts


def reduced_word(word):
    result = []
    for letter in word:
        if result and result[-1] == -letter:
            result.pop()
        else:
            result.append(letter)
    while len(result) > 1 and result[0] == -result[-1]:
        result = result[1:-1]
    return result


def sheet_record(visits):
    word = [(1 if name == AXIS else 2) * sign for _, name, sign, _, _ in visits]
    reduced = reduced_word(word)
    level, reduced_events = 0, []
    for letter in reduced:
        if abs(letter) == 1:
            level += letter
        else:
            reduced_events.append((level, letter // 2))
    assert level == 0
    coefficients = Counter()
    for _, name, sign, before, _ in visits:
        if name == RIM:
            # An event of the zero lift at U2_before translates to U2_0
            # on the lift with the negative of that index.
            coefficients[-before] += sign
    return {
        "signed_underpasses": visits, "meridian_word_a_is_1_b_is_2": word,
        "cyclically_reduced_word": reduced,
        "reduced_b_events_level_and_sign": reduced_events,
        "signed_intersections_of_fixed_rim_disk_by_component_lift": sorted(coefficients.items()),
    }


def add(row, variable, coefficient, modulus):
    coefficient = (row.get(variable, 0) + coefficient) % modulus
    if coefficient:
        row[variable] = coefficient
    else:
        row.pop(variable, None)


def reduce_row(row, basis, modulus):
    while row:
        pivot = min(row)
        if pivot not in basis:
            return row
        coefficient = row[pivot]
        for variable, entry in basis[pivot].items():
            add(row, variable, -coefficient * entry, modulus)
    return row


def put_row(row, basis, modulus):
    row = reduce_row(row, basis, modulus)
    if row:
        pivot = min(row)
        inverse = pow(row[pivot], -1, modulus)
        basis[pivot] = {variable: value * inverse % modulus for variable, value in row.items()}


def lift_path(word, sheet, owner):
    result = []
    for arc, sign in word:
        advance = int(owner[arc] == AXIS)
        if sign < 0:
            sheet = (sheet - advance) % DEGREE
        result.append(((arc, sheet), sign))
        if sign > 0:
            sheet = (sheet + advance) % DEGREE
    return tuple(result), sheet


def coloring_test(owner, relations, rim_word, levels, starts, extra_sheet, all_characters):
    edges = [(arc, sheet) for arc in sorted(owner) for sheet in range(DEGREE)]
    lifted = []
    for word in relations:
        for sheet in range(DEGREE):
            relation, end = lift_path(word, sheet, owner)
            assert end == sheet
            lifted.append(relation)
    longitude, end = lift_path(rim_word, 0, owner)
    assert end == 0

    def component_lift(edge):
        arc, sheet = edge
        return owner[arc], (sheet - levels[arc]) % DEGREE

    tree = {(starts[AXIS], sheet) for sheet in range(DEGREE - 1)}
    removed_lifts = {("gamma_u", 0), ("m", 1), ("m", DEGREE - 1), ("m", extra_sheet)}
    removed = {edge for edge in edges if owner[edge[0]] in ("U0", "gamma_l")
               or component_lift(edge) in removed_lifts}
    fixed_identity = tree | removed
    retained_trefoils = {("m", sheet) for sheet in range(DEGREE)} - removed_lifts
    retained_uppers = sorted({("gamma_u", sheet) for sheet in range(DEGREE)} - removed_lifts)
    upper_bits = list(product((0, 1), repeat=len(retained_uppers))) if all_characters else [(0,) * len(retained_uppers)]
    constant = (max(owner) + 1, 0)
    result = {}

    for modulus in ((3, 5) if all_characters else (3,)):
        ranks, witnesses = Counter(), []
        for bits, rim_parity in product(upper_bits, (0, 1) if all_characters else (0,)):
            reflected = retained_trefoils | {lift for lift, bit in zip(retained_uppers, bits) if bit}
            parity = {edge: int(component_lift(edge) in reflected or
                               (owner[edge[0]] == RIM and rim_parity))
                      for edge in edges if owner[edge[0]] != AXIS}
            parity.update({(starts[AXIS], sheet): 0 for sheet in range(DEGREE)})
            assert not any(parity.get(edge, 0) for edge in fixed_identity)
            parity_basis = {}
            for relation in lifted:
                row = {}
                for edge, _ in relation:
                    if edge not in parity:
                        add(row, edge, 1, 2)
                    elif parity[edge]:
                        add(row, constant, 1, 2)
                put_row(row, parity_basis, 2)
            assert constant not in parity_basis
            assert len(parity_basis) == len(edges) - len(parity)
            parity[constant] = 1
            for variable, row in reversed(sorted(parity_basis.items())):
                parity[variable] = sum(parity.get(key, 0) for key in row if key != variable) % 2

            def character(edge):
                return (-1) ** parity.get(edge, 0)

            def form(path):
                row = {}
                slope = 1
                for edge, direction in path:
                    char = character(edge)
                    if edge not in fixed_identity:
                        add(row, edge, slope if direction > 0 else -slope * char, modulus)
                    slope *= char
                return row, slope

            basis = {}
            for relation in lifted:
                row, slope = form(relation)
                assert slope == 1
                put_row(row, basis, modulus)
            ranks[len(basis)] += 1
            row, slope = form(longitude)
            assert slope == 1  # All potentially hit meridians have been filled.
            residual = reduce_row(row, basis, modulus)
            if not residual:
                continue

            # Choose one free translation and back-substitute. Verify with
            # actual affine permutation products, independently of rank.
            free = min(residual)
            translations = {free: pow(residual[free], -1, modulus)}
            for variable, equation in reversed(sorted(basis.items())):
                translations[variable] = -sum(value * translations.get(key, 0)
                                              for key, value in equation.items()
                                              if key != variable) % modulus

            def permutation(path):
                values = tuple(range(modulus))
                for edge, direction in path:
                    char = character(edge)
                    offset = translations.get(edge, 0)
                    if direction < 0:
                        offset = -char * offset
                    values = tuple(values[(char * x + offset) % modulus] for x in range(modulus))
                return values

            identity = tuple(range(modulus))
            assert all(permutation(relation) == identity for relation in lifted)
            assert all(permutation(((edge, 1),)) == identity for edge in fixed_identity)
            target = permutation(longitude)
            assert target == tuple((x + 1) % modulus for x in range(modulus))
            witnesses.append({
                "reflective_upper_lifts": [lift for lift, bit in zip(retained_uppers, bits) if bit],
                "all_rim_lifts_reflective": bool(rim_parity),
                "nonidentity_arc_images": [
                    [edge, character(edge), translations.get(edge, 0)]
                    for edge in edges if character(edge) != 1 or translations.get(edge, 0)
                ],
                "preferred_longitude_permutation": target,
            })
        result[modulus] = {"rank_multiplicities": sorted(ranks.items()), "witnesses": witnesses}
    return {
        "extra_trefoil_sheet": extra_sheet,
        "removed_lifts": sorted(removed_lifts), "all_lifts_filled": ["U0", "gamma_l"],
        "retained_trefoil_lifts_forced_reflective": sorted(retained_trefoils),
        "retained_upper_lifts": retained_uppers, "tree_edges": sorted(tree),
        "degree": DEGREE, "lifted_relators": len(lifted), "arc_edges": len(edges),
        "marked_longitude_lift_path": longitude, "tests_over_prime_field": result,
    }


def run():
    raw = SOURCE.read_bytes()
    assert sha256(raw).hexdigest() == DIGEST
    strip = json.loads(raw)
    owner, relations, rim_word, levels, visits, starts = read_chart(strip)
    assert (starts["m"], starts[RIM], starts["gamma_u"]) == (123, 2, 39)
    m = sheet_record(visits["m"])
    upper = sheet_record(visits["gamma_u"])
    assert m["cyclically_reduced_word"] == [-2, -1, 2, 1, 2, 1, -2, -1]
    assert m["reduced_b_events_level_and_sign"] == [(0, -1), (-1, 1), (0, 1), (1, -1)]
    assert m["signed_intersections_of_fixed_rim_disk_by_component_lift"] == [(-1, -1), (0, 0), (1, 1)]
    assert upper["cyclically_reduced_word"] == [-2]
    assert upper["signed_intersections_of_fixed_rim_disk_by_component_lift"] == [(-1, 0), (0, -1)]
    survivor = coloring_test(owner, relations, rim_word, levels, starts, 0, True)
    assert all(not result["witnesses"] for result in survivor["tests_over_prime_field"].values())
    control = coloring_test(owner, relations, rim_word, levels, starts, 1, False)
    assert len(control["tests_over_prime_field"][3]["witnesses"]) == 1
    assert strip["framed_attaching_curves"] == [["m", 3], ["gamma_u", 0], ["gamma_l", 0]]
    assert len(strip["material"]) == 21 and strip["handle_counts"] == [1, 3, 3, 0, 1]
    return {
        "packet": "SSR-E03dd", "baseline": "6945e9e9c890", "date": "2026-12-01 America/New_York",
        "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
        "fixed_chart_sha256": DIGEST, "raw_component_order": strip["ordered_components"],
        "crossings": len(relations), "zero_sheet_outgoing_arcs": starts,
        "trefoil": m, "upper_saddle": upper, "surviving_case": survivor,
        "already_excluded_control": control,
        "identity_inventory": {
            "material": strip["material"], "feet": strip["feet"], "cap_slots": strip["cap_slots"],
            "framed_attaching_curves": strip["framed_attaching_curves"],
            "closing_4_handle": strip["closing_4_handle"], "handle_counts": strip["handle_counts"],
        },
    }


if __name__ == "__main__":
    print(json.dumps(run(), indent=2))
