"""Verify the E104 and E109 fivefold witnesses from the raw signed PD."""

from collections import Counter, defaultdict
from hashlib import sha256
from itertools import combinations
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent
CHART = "../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json"
FROZEN = {
    CHART: "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd",
    "e104_fivefold.json": "ea676c0ee6ff3d46a370e11fe4e9b295950869745c9b9d68ed45a796acf35712",
    "e109_enlarged_fills.json": "96401a489c87f2720269782f07323bd828c5c3e42369af01119075e76d6c4ae1",
    "e112_seven_hits.json": "d326a25fcbc4a5ae0780469080395f5b2dfdc870f48cc0f21698b5ef0cebbc41",
}
COMPONENTS = ("U0", "U1", "U2", "m", "gamma_u", "gamma_l")
STARTS = dict(zip(COMPONENTS, (52, 17, 2, 123, 39, 138)))
IDENTITY = (0, 1, 2)
SHEETS = tuple(range(5))


def read(name):
    content = (HERE / name).read_bytes()
    assert sha256(content).hexdigest() == FROZEN[name], name
    return json.loads(content)


def straight(dart):
    label, slot = dart
    return label, (slot + 2) % 4


def raw_incidence(raw):
    chart = raw["chart_in_raw_slots_and_inherited_printed_arrows"]
    labels, rows, recorded_signs = (chart[name] for name in ("crossing_labels", "pd", "crossing_signs"))
    assert tuple(raw["ordered_components"]) == COMPONENTS
    assert len(set(labels)) == len(rows) == 128
    edges = defaultdict(list)
    for label, row in zip(labels, rows):
        assert len(row) == 4
        for slot, edge in enumerate(row):
            edges[edge].append((label, slot))
    assert len(edges) == 256 and all(len(edge) == 2 for edge in edges.values())
    mate = {a: b for ends in edges.values() for a, b in (ends, ends[::-1])}
    cycles = {name: tuple(map(tuple, row)) for name, row in
              zip(COMPONENTS, chart["component_entries_by_live_slot"])}
    owner, direction = {}, {}
    incoming, over = {}, {}
    for name, cycle in cycles.items():
        previous = next(label for label, slot in reversed(cycle) if slot % 2 == 0)
        for entry, successor in zip(cycle, cycle[1:] + cycle[:1]):
            label, slot = entry
            exit_dart = straight(entry)
            assert mate[exit_dart] == successor
            assert entry not in owner and exit_dart not in owner
            owner[entry] = owner[exit_dart] = name
            direction[entry], direction[exit_dart] = 1, -1
            if slot % 2 == 0:
                incoming[label] = previous
                previous = label
            else:
                over[label] = previous
    assert owner.keys() == mate.keys() and len(mate) == 512
    assert incoming.keys() == over.keys() == set(labels)
    sign = {label: -direction[label, 0] * direction[label, 1] for label in labels}
    assert list(sign.values()) == recorded_signs
    shift = {label: int(owner[label, 0] == "U1") for label in labels}
    return sign, owner, cycles, incoming, over, shift


def successive_visits(cycle, start):
    i, = [i for i, entry in enumerate(cycle) if entry[0] == start]
    assert cycle[i][1] % 2 == 0
    return cycle[i + 1:] + cycle[:i + 1]


def lifted_word(word, sheet, shift):
    letters = []
    for label, exponent in word:
        assert exponent in (-1, 1)
        if exponent == -1:
            sheet = (sheet - shift[label]) % 5
        letters.append((label, sheet, exponent))
        if exponent == 1:
            sheet = (sheet + shift[label]) % 5
    return sheet, letters


def image(letters, table):
    result = IDENTITY
    for label, sheet, exponent in letters:
        current = table[label, sheet]
        if exponent < 0:
            current = tuple(current.index(x) for x in IDENTITY)
        # This is the usual composition result ∘ current.
        result = tuple(result[x] for x in current)
    return result


def phase_data(sign, owner, cycles, shift):
    phases, linking, axis_degree = {}, {}, {}
    for name in ("U0", "U2", "m", "gamma_u", "gamma_l"):
        phase = 0
        lookup = {}
        events = Counter()
        for label, slot in successive_visits(cycles[name], STARTS[name]):
            if slot % 2 == 0:
                if owner[label, 1] == "U1":
                    phase += sign[label]
                if owner[label, 1] == "U2":
                    # Translating the rim level to zero negates this level.
                    events[-phase] += sign[label]
                lookup[label] = phase
        axis_degree[name] = phase
        if phase == 0:
            phases[name] = lookup
        linking[name] = {k: v for k, v in sorted(events.items()) if v}
        assert all(shift[label] == 0 for label in lookup)
    assert axis_degree == {"U0": 0, "U2": 0, "m": 0, "gamma_u": 0, "gamma_l": 1}
    assert linking == {"U0": {}, "U2": {}, "m": {-1: -1, 1: 1},
                       "gamma_u": {0: -1}, "gamma_l": {}}
    return phases, linking, axis_degree


def reduced_dot_words(sign, owner, cycles):
    result = {}
    dot_indices = {"U1": 1, "U2": 2}
    for name in ("U0", "m", "gamma_u"):
        word = []
        reduced = []
        for label, slot in successive_visits(cycles[name], STARTS[name]):
            other = owner[label, 1]
            if slot % 2 == 0 and other in dot_indices:
                letter = dot_indices[other] * sign[label]
                word.append(letter)
                if reduced and reduced[-1] == -letter:
                    reduced.pop()
                else:
                    reduced.append(letter)
        while len(reduced) > 1 and reduced[0] == -reduced[-1]:
            reduced = reduced[1:-1]
        result[name] = {"word_length": len(word), "cyclically_reduced": reduced}
    assert result["m"] == {
        "word_length": 30, "cyclically_reduced": [-2, -1, 2, 1, 2, 1, -2, -1]
    }
    assert result["gamma_u"] == {"word_length": 13, "cyclically_reduced": [-2]}
    assert result["U0"] == {"word_length": 4, "cyclically_reduced": []}
    return result


def audit_file(filename, relators, longitude, shift, phases):
    certificate = read(filename)
    assert certificate["chart_sha256"] == FROZEN[CHART]
    assert certificate["degree"] == 5 and certificate["field"] == 3
    assert certificate["axis"] == "U1" and certificate["rim"] == "U2"
    assert certificate["initial_outgoing_arcs"] == STARTS
    assert certificate["digit_rule"] == "t + 3*bit for x -> (-1)^bit x+t over F3"
    assert certificate["positive_generator_index"] == "sheet before traversing the positive meridian"
    arcs = certificate["arc_order"]
    assert len(arcs) == 128 and set(arcs) == shift.keys()
    tree = {(STARTS["U1"], j) for j in range(4)}
    results = []
    for case in certificate["cases"]:
        rows = case["arc_images"]
        assert len(rows) == len(arcs) and all(len(row) == 5 for row in rows)
        table = {}
        for arc, row in zip(arcs, rows):
            for sheet, encoded in enumerate(row):
                bit, offset = divmod(int(encoded), 3)
                assert bit in (0, 1)
                table[arc, sheet] = tuple(((-1) ** bit * x + offset) % 3 for x in IDENTITY)
        assert all(image(word, table) == IDENTITY for word in relators)
        assert all(table[arc] == IDENTITY for arc in tree)
        m_case = case["trefoil_middle"]
        trefoil = sorted({4, m_case, 1}) if isinstance(m_case, int) else sorted(set(m_case))
        fillings = {"U0": case["old_dot_fill"], "m": trefoil, "gamma_u": case.get("upper_fill", [0])}
        filled = set()
        for component, sheets in fillings.items():
            assert set(sheets) <= set(SHEETS)
            for mark in sheets:
                for arc, phase in phases[component].items():
                    lifted = (arc, (mark + phase) % 5)
                    assert table[lifted] == IDENTITY
                    filled.add(lifted)
        assert len(filled) == sum(len(phases[n]) * len(sheets) for n, sheets in fillings.items())
        assert not filled & tree
        actual = image(longitude, table)
        sign, offset = case["longitude"]
        assert sign == 1 and offset in (1, 2)
        assert actual == tuple((sign * x + offset) % 3 for x in IDENTITY)
        results.append({
            "filled_sheets": fillings,
            "filled_edges_checked": len(filled),
            "tree_edges_checked": len(tree),
            "relators_checked": len(relators),
            "longitude_permutation_on_0_1_2": actual,
        })
    return results


def audit():
    sign, owner, cycles, incoming, over, shift = raw_incidence(read(CHART))
    assert shift[STARTS["U1"]] == 1
    phases, linking, axis_degree = phase_data(sign, owner, cycles, shift)
    relators = []
    for label, exponent in sign.items():
        # outgoing = over**(-sign) incoming over**sign
        base = [(over[label], -exponent), (incoming[label], 1),
                (over[label], exponent), (label, -1)]
        for sheet in SHEETS:
            end, lifted = lifted_word(base, sheet, shift)
            assert end == sheet
            relators.append(lifted)
    assert len(relators) == 640
    rim_visits = successive_visits(cycles["U2"], STARTS["U2"])
    assert len({label for label, slot in rim_visits}) == len(rim_visits) == 40
    base_longitude = [(over[label], sign[label]) for label, slot in rim_visits if slot % 2 == 0]
    end, longitude = lifted_word(base_longitude, 0, shift)
    assert end == 0 and len(longitude) == 13

    primary, enlarged, seven_hits = [
        audit_file(name, relators, longitude, shift, phases)
        for name in ("e104_fivefold.json", "e109_enlarged_fills.json", "e112_seven_hits.json")
    ]
    assert len(primary) == 6 and len(enlarged) == 18 and len(seven_hits) == 6
    singleton = {(j,) for j in SHEETS}
    pairs = set(combinations(SHEETS, 2))
    normal = [row for row in primary if row["filled_sheets"]["m"] == [0, 1, 4]]
    full_m = [row for row in enlarged if row["filled_sheets"]["m"] == list(SHEETS)]
    normal_m = [row for row in enlarged if row["filled_sheets"]["m"] == [0, 1, 4]]
    dot_sheets = lambda rows: {tuple(row["filled_sheets"]["U0"]) for row in rows}
    assert dot_sheets(normal) == singleton and len(normal) == 5
    assert dot_sheets(full_m) == singleton | {(0, 1), (0, 2), (1, 2), (3, 4)}
    assert dot_sheets(normal_m) == pairs - {(0, 4)}
    upper_cases = [row["filled_sheets"] for row in seven_hits if not row["filled_sheets"]["U0"]]
    assert len(upper_cases) == 5
    assert all(case["m"] == [0, 1, 4] for case in upper_cases)
    assert {tuple(case["gamma_u"]) for case in upper_cases} == {(0,)} | {(0, j) for j in range(1, 5)}
    final, = [row["filled_sheets"] for row in seven_hits if row["filled_sheets"]["U0"]]
    assert final == {"U0": [0, 1, 2, 3], "m": [0, 1, 4], "gamma_u": [0]}
    return {
        "packet": "E107",
        "date": "2026-12-01",
        "baseline": "726be8d23549",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra",
        "exact_serving_telemetry": "unavailable",
        "source_sha256": FROZEN,
        "crossings_checked": len(sign),
        "based_zero_sheet_outgoing_arcs": STARTS,
        "component_U1_degree": axis_degree,
        "signed_intersection_ledger_of_R0_by_lift": linking,
        "cyclic_dot_words_a_is_1_b_is_2": reduced_dot_words(sign, owner, cycles),
        "rim_longitude_arc_and_exponent": base_longitude,
        "rim_longitude_arc_presheet_and_exponent": longitude,
        "primary": primary,
        "enlarged": enlarged,
        "seven_hits_and_forced_U0_sheet": seven_hits,
    }


if __name__ == "__main__":
    print(json.dumps(audit(), indent=2, sort_keys=True))
