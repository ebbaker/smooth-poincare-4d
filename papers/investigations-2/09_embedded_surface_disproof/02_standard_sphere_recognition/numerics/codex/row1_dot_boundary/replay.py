"""SSR-E03ci. Check the two fixed longitudes against a graph over raw U2."""

from collections import defaultdict
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import sys


BASE = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(BASE / "row1_move3_check"))
from replay import Diagram, cycles, rotate


REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_DOT_BIGON_20261130.md"
ENDPOINT = "row1_lower_strip/receipt.json"
INPUTS = {
    REQUEST: "f3b9b06cfe4b4da1edcfffa66effa52e1fd076e4cd3e2ec699fc6083a39a4598",
    ENDPOINT: "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd",
    "row1_move3_check/replay.py": "7cfde76511f5e0456b96ddfc8b2c4fc323da4bfee5c6e50b242eed0481da9675",
}


def segment(word, first, last):
    shifted = word[word.index(first):] + word[:word.index(first)]
    return shifted[:shifted.index(last) + 1]


def cut_sides(diagram):
    faces = diagram.faces(-1)
    assert len(faces) == len(diagram.signs) + 2
    face_of = {dart: i for i, face in enumerate(faces) for dart in face}
    slots = diagram.slots()
    neighbors = defaultdict(set)
    for departure, arrival in diagram.mate.items():
        if slots[departure] != 2:
            neighbors[face_of[departure]].add(face_of[arrival])

    cap = diagram.words[2]
    assert len(cap) == len({c for c, _ in cap})
    assert all(slots[rotate(dart, 1)] != 2 for dart in cap)
    sides = {}
    sizes = {}
    initial = rotate(cap[0], 2)
    for side, dart in (("left", initial), ("right", diagram.mate[initial])):
        # At a departing dart, the clockwise face turn keeps the face on the left.
        reached = {face_of[dart]}
        queue = list(reached)
        for face in queue:
            for neighbor in sorted(neighbors[face] - reached):
                reached.add(neighbor)
                queue.append(neighbor)
        sizes[side] = len(reached)
        for face in reached:
            for corner in faces[face]:
                assert corner not in sides
                sides[corner] = side
    assert sides.keys() == diagram.mate.keys()
    for entry, successor in zip(cap, cycles(cap)):
        assert (sides[rotate(entry, 2)], sides[successor]) == ("left", "right")
    return sides, sizes


def crossing_row(diagram, components, owners, entries, sides, dart):
    c, slot = dart
    other, = [rotate(dart, turn) for turn in (1, -1) if rotate(dart, turn) in entries]
    assert other[0] == c
    return {
        "entry": dart,
        "height_order": "over" if slot % 2 else "under",
        "other_component": components[owners[other]],
        "other_entry": other,
        "sign": diagram.signs[c],
        "approach_side": sides[dart],
        "departure_side": sides[rotate(dart, 2)],
    }


def main():
    for name, expected in INPUTS.items():
        assert sha256((BASE / name).read_bytes()).hexdigest() == expected, name
    data = json.loads((BASE / ENDPOINT).read_bytes())
    components = data["ordered_components"]
    assert components == ["U0", "U1", "U2", "m", "gamma_u", "gamma_l"]
    diagram = Diagram.read(data["chart_in_raw_slots_and_inherited_printed_arrows"])
    assert len(diagram.signs) == 128 and len(diagram.mate) == 512
    sides, sizes = cut_sides(diagram)
    owners, entries = diagram.slots(), diagram.inwards()
    cap_labels = {entry[0] for entry in diagram.words[2]}

    def row(dart):
        return crossing_row(diagram, components, owners, entries, sides, dart)

    sites = {}
    for mark in data["material"]:
        name = mark["name"]
        if not name.startswith("disk-"):
            continue
        a, b = map(tuple, mark["edge"])
        assert diagram.mate[a] == b and sides[a] == sides[b]
        fraction = Fraction(*mark["fraction_from_first_dart"])
        if a in entries:
            a, b = b, a
            fraction = 1 - fraction
        assert 0 < fraction < 1
        sites[name] = {
            "edge_in_raw_direction": (a, b),
            "fraction_in_raw_direction": (fraction.numerator, fraction.denominator),
            "component": mark["output_component"],
            "sign": mark["inherited_disk_intersection_sign"],
            "side": sides[a],
        }
    assert set(sites) == {f"disk-{i}" for i in range(1, 8)}
    assert {name for name, site in sites.items() if site["side"] == "right"} == {"disk-4"}

    dot = diagram.words[1]
    assert len(dot) == len({entry[0] for entry in dot}) == 50
    assert all(entry[0] not in cap_labels and sides[entry] == sides[rotate(entry, 2)] == "left"
               for entry in dot)
    p2, p3 = (sites[f"disk-{index}"]["edge_in_raw_direction"] for index in (2, 3))
    old = segment(dot, p2[1], rotate(p3[0], 2))
    rail = segment(dot, p3[1], rotate(p2[0], 2))
    assert len(old) == 36 and len(rail) == 14
    assert set(old).isdisjoint(rail) and set(old + rail) == set(dot)
    rail_edges = tuple(tuple(map(tuple, edge))
                       for edge in data["rails_from_foot1_to_foot2_including_belt_crossings"]["U1"])
    reverse_edges = {(entry, rotate(previous, 2)) for previous, entry in zip(rail, rail[1:])}
    assert set(rail_edges) <= reverse_edges

    meridian = diagram.words[3]
    trefoil_excursion = segment(meridian, (34, 0), (48, 0))
    assert row(old[0])["height_order"] == "over"
    assert row(old[1])["other_entry"] == (17, 3) and row(old[1])["height_order"] == "under"
    assert (17, 3) in trefoil_excursion[1:-1]
    assert all(visit[0] not in cap_labels for visit in trefoil_excursion[1:-1])
    assert {visit[0] for visit in (trefoil_excursion[0], trefoil_excursion[-1])} <= cap_labels
    assert all(row(visit)["height_order"] == "under"
               for visit in (trefoil_excursion[0], trefoil_excursion[-1]))
    assert all(sides[rotate(visit, 2)] == sides[next_visit] == "left"
               for visit, next_visit in zip(trefoil_excursion, trefoil_excursion[1:]))
    excursion_edges = {(rotate(a, 2), b) for a, b in zip(trefoil_excursion, trefoil_excursion[1:])}
    assert not any(site["edge_in_raw_direction"] in excursion_edges for site in sites.values())

    belt = diagram.words[5]
    assert all(entry[0] not in cap_labels and sides[entry] == sides[rotate(entry, 2)] == "left"
               for entry in belt)
    assert all(site["component"] != "gamma_l" for site in sites.values())
    assert rail[:4] == ((36, 0), (137, 2), (140, 3), (141, 2))
    assert [row(d)["height_order"] for d in rail[:4]] == ["under", "under", "over", "under"]
    assert all(row(d)["other_component"] == "gamma_l" for d in rail[2:4])

    notes = {
        "old_arc": {
            "raw_direction": ["disk-2", "disk-3"],
            "fixed_graph_side": "below",
            "first_forced_intervening_crossing": 17,
            "witness": "m is under U2 at both ends of its left excursion and has no hit there.",
            "m_excursion_boundary_to_boundary": [row(d) for d in trefoil_excursion],
        },
        "rail_arc": {
            "raw_direction": ["disk-3", "disk-2"],
            "fixed_graph_side": "above",
            "first_forced_intervening_crossing_in_raw_direction": 140,
            "witness": "gamma_l is above U1 at 141 and has no hit anywhere in the left side.",
            "gamma_l_word": [row(d) for d in belt],
        },
    }
    print(json.dumps({
        "task": "SSR-E03ci",
        "date": "2026-11-30",
        "timezone": "America/New_York",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra",
        "exact_serving_telemetry": "unavailable",
        "request_baseline": "31ec30b9b93e",
        "input_sha256": INPUTS,
        "crossings": len(diagram.signs),
        "ordered_components": components,
        "framed_attaching_curves": data["framed_attaching_curves"],
        "cap_slots": data["cap_slots"],
        "handle_counts": data["handle_counts"],
        "closing_4_handle": data["closing_4_handle"],
        "inverse_on_named_sites": data["inverse_on_named_sites"],
        "seams": data["feet"],
        "face_counts_by_side": sizes,
        "U2_boundary_word": [row(d) for d in diagram.words[2]],
        "seven_marked_hits": sites,
        "U1_old_arc_crossings": [row(d) for d in old],
        "U1_complementary_rail_arc_crossings_in_raw_direction": [row(d) for d in rail],
        "conditional_left_graph_curtains": notes,
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
