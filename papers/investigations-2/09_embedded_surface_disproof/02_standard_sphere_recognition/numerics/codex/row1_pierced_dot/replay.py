"""Check the isolated opposite-face dot pair on the 128-crossing chart."""

from collections import Counter
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import runpy


BASE = Path(__file__).resolve().parents[1]
INPUTS = {
    "row1_lower_strip/receipt.json":
        "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd",
    "row1_lower_strip_check/replay.py":
        "022eb1195daa23295e161bc8f183821045bf2a5abf60d857b26e971b9a030708",
    "row1_lower_access/receipt.json":
        "954aaf5ba6ce449c87529e71fb04abc00787ed5a5dcd0503ca75a6e3807a8220",
}


def opposite(dart):
    return dart[0], (dart[1] + 2) % 4


def ordered_arc(cycle, start, end):
    first = cycle.index(start[1])
    last = cycle.index(opposite(end[0]))
    entries = (cycle + cycle)[first:first + (last - first) % len(cycle) + 1]
    edges = (start, *((opposite(a), b) for a, b in zip(entries, entries[1:])), end)
    return entries, edges


def dot_arcs(strip, twins, cycles):
    points = {mark["name"]: mark for mark in strip["material"]}
    assert len(points) == 21 and strip["inverse_on_named_sites"] == 21
    arcs = {}
    for name, numbers, face, reverse_rail in (
        ("U0", (4, 1), "positive", False),
        ("U1", (2, 3), "negative", True),
    ):
        marks = tuple(points[f"disk-{n}"] for n in numbers)
        assert [p["output_component"] for p in marks] == [name, name]
        assert [p["inherited_disk_intersection_sign"] for p in marks] == (
            [1, -1] if face == "positive" else [-1, 1]
        )
        ends = tuple(tuple(map(tuple, mark["edge"])) for mark in marks)
        for mark, (a, b) in zip(marks, ends, strict=True):
            assert twins[a] == b
            assert 0 < Fraction(*mark["fraction_from_first_dart"]) < 1
        rail = tuple(tuple(map(tuple, edge)) for edge in
                     strip["rails_from_foot1_to_foot2_including_belt_crossings"][name])
        if reverse_rail:
            rail = tuple((b, a) for a, b in reversed(rail))
        old, old_edges = ordered_arc(cycles[name], *ends)
        rest, rest_edges = ordered_arc(cycles[name], *reversed(ends))
        assert len(old) + len(rest) == len(cycles[name])
        assert all(twins[a] == b for a, b in (*old_edges, *rest_edges))
        assert not set(old_edges).intersection(rail)
        offset = rest_edges.index(rail[0])
        assert rest_edges[offset:offset + len(rail)] == rail
        arcs[name] = {
            "punctures_on_old_arc": marks,
            "face_of_old_arc": face,
            "old_arc_crossing_entries": old,
            "old_arc_uses_rail": False,
            "complementary_arc_crossing_entries": rest,
            "complementary_arc_uses_rail": True,
            "complementary_rail_in_printed_direction": rail,
        }
    return arcs


def underpasses(test_cycle, over_arcs, signs):
    return [(entry, over_arcs[entry[0]], signs[entry[0]]) for entry in test_cycle
            if entry[1] % 2 == 0 and entry[0] in over_arcs]


def freely_reduce(word):
    reduced = []
    for letter, exponent in word:
        if reduced and reduced[-1] == (letter, -exponent):
            reduced.pop()
        else:
            reduced.append((letter, exponent))
    return reduced


def dot_words(cycles, signs):
    projection = [(label, name) for name in ("U1", "U2") for label, _ in cycles[name]]
    assert len({label for label, _ in projection}) == len(projection)
    a_meridian = {label: "a" if name == "U1" else "b" for label, name in projection}
    u0_word = underpasses(cycles["U0"], a_meridian, signs)
    assert u0_word == [((33, 0), "b", 1), ((7, 0), "a", 1),
                       ((29, 0), "a", -1), ((35, 0), "b", -1)]
    assert freely_reduce((letter, exponent) for _, letter, exponent in u0_word) == []
    level = 0
    coefficients = Counter()
    for _, letter, exponent in u0_word:
        if letter == "b":
            level += exponent
        else:
            coefficients[level] += exponent
    assert level == 0 and coefficients == {1: 0}

    u0_labels = Counter(label for label, _ in cycles["U0"])
    u2_labels = Counter(label for label, _ in cycles["U2"])
    assert u0_labels & u2_labels == dict.fromkeys((4, 33, 35, 38), 1)
    assert {label: multiplicity for label, multiplicity in u0_labels.items()
            if multiplicity > 1} == {27: 2}
    assert all(multiplicity == 1 for multiplicity in u2_labels.values())
    cuts = {35: "A", 33: "B", 27: "C"}
    over_arcs = {}
    current = None
    incoming_at_27 = outgoing_at_27 = None
    start = cycles["U0"].index((35, 0))
    for label, slot in cycles["U0"][start:] + cycles["U0"][:start]:
        if label in cuts and slot % 2 == 0:
            if label == 27:
                incoming_at_27, outgoing_at_27 = current, cuts[label]
            current = cuts[label]
        elif slot % 2:
            over_arcs[label] = current
    assert (incoming_at_27, outgoing_at_27, over_arcs[27], signs[27]) == ("B", "C", "A", 1)
    assert not set(u2_labels).intersection(label for label, _ in cycles["U1"])
    u1_word = underpasses(cycles["U1"], over_arcs, signs)
    assert [(entry[0], letter, exponent) for entry, letter, exponent in u1_word] == [
        (6, "A", 1), (36, "C", -1), (137, "A", -1), (19, "B", 1),
    ]
    # At the positive crossing 27, C=A^-1 B A, so C^-1=A^-1 B^-1 A.
    resolved_word = []
    for _, letter, exponent in u1_word:
        if letter == "C":
            resolved_word.extend((("A", -1), ("B", exponent), ("A", 1)))
        else:
            resolved_word.append((letter, exponent))
    assert freely_reduce(resolved_word) == []
    return {
        "U0_underpasses_in_exterior_of_U1_and_U2": u0_word,
        "U0_reduced_word": "1",
        "U0_level_coefficients_against_U1_lifts": sorted(coefficients.items()),
        "U1_underpasses_in_exterior_of_U0_and_U2": u1_word,
        "U0_meridians_after_underpasses": cuts,
        "relation_at_U0_self_crossing_27": "C=A^-1 B A",
        "U1_reduced_word": "1",
    }


def main():
    for name, expected in INPUTS.items():
        assert sha256((BASE / name).read_bytes()).hexdigest() == expected, name
    strip = json.loads((BASE / "row1_lower_strip/receipt.json").read_bytes())
    access = json.loads((BASE / "row1_lower_access/receipt.json").read_bytes())["postband"]
    read_pd = runpy.run_path(str(BASE / "row1_lower_strip_check/replay.py"))["read_pd"]
    raw, normalized = [strip[f"chart_in_{kind}_slots_and_inherited_printed_arrows"]
                       for kind in ("raw", "normalized")]
    charts = []
    for chart in (raw, normalized):
        twins, listed_cycles = read_pd(chart)
        assert len(twins) == 4 * 128
        cycles = dict(zip(strip["ordered_components"], listed_cycles, strict=True))
        signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
        charts.append((twins, cycles, dot_words(cycles, signs)))
    twins, cycles, words = charts[0]
    assert words["U0_underpasses_in_exterior_of_U1_and_U2"] == (
        charts[1][2]["U0_underpasses_in_exterior_of_U1_and_U2"]
    )
    assert [entry[0] for entry, _, _ in words["U1_underpasses_in_exterior_of_U0_and_U2"]] == [
        entry[0] for entry, _, _ in charts[1][2]["U1_underpasses_in_exterior_of_U0_and_U2"]
    ]
    arcs = dot_arcs(strip, twins, cycles)
    assert len(strip["feet"]) == 2 and len(strip["cap_slots"]) == 3
    assert strip["closing_4_handle"] == 1
    assert strip["framed_attaching_curves"] == access["framed_curves"]
    assert access["unsigned_counts_for_this_extension"] == [2, 2, 2, 1, 0]
    assert access["new_disk_incidence_by_geometric_construction"] == {
        "U0_rail": 0, "U1_rail": 0, "gamma_l_rim": 0,
    }
    return {
        "packet": "SSR-E03ct",
        "checkout": "6945e9e9c890",
        "date": "2026-12-01 America/New_York",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra",
        "exact_serving_telemetry": "unavailable",
        "input_sha256": INPUTS,
        "raw_printed_orientations": True,
        "crossings": 128,
        "retained_named_sites": len(strip["material"]),
        "old_and_complementary_arcs": arcs,
        "full_dot_words": words,
        "isolated_opposite_face_linking": 0,
        "starting_disk_counts": access["unsigned_counts_for_this_extension"],
        "framed_attaching_curves": strip["framed_attaching_curves"],
        "handle_counts": strip["handle_counts"],
        "closing_4_handle": strip["closing_4_handle"],
    }


if __name__ == "__main__":
    print(json.dumps(main(), indent=2))
