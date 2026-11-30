"""Replay two pointed lower-band feet through the fixed pure upper movie."""

from collections import defaultdict
from hashlib import sha256
from itertools import combinations
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent
INPUTS = {
    "../row1_movie/stage_1.json":
        "af35b3abf265d7931dd1b65b21033444e5a32b6dadfd0fbb295d71b5005b726f",
    "../row1_movie/stage_2.json":
        "dccdff45f69396cf5ff58a24ecf2fc833f83b72af1302b88afe95c354c697a9f",
    "../../../../numerics/codex/census/seed_1.json":
        "00436307b52786e66c94f74afca83efc46df1912e056bcc2b874c5ff68223d82",
}


def load_inputs():
    data = []
    for name, expected in INPUTS.items():
        raw = (HERE / name).read_bytes()
        assert sha256(raw).hexdigest() == expected, name
        data.append(json.loads(raw))
    return data


def rotate(dart, shift=2):
    return dart[0], (dart[1] + shift) % 4


def invert(mapping):
    inverse = {image: source for source, image in mapping.items()}
    assert len(inverse) == len(mapping)
    return inverse


class Diagram:
    def __init__(self, data):
        self.labels = set(data["crossing_labels"])
        self.signs = dict(zip(data["crossing_labels"], data["crossing_signs"]))
        pairs = defaultdict(list)
        for label, row in zip(data["crossing_labels"], data["pd"]):
            for slot, edge in enumerate(row):
                pairs[edge].append((label, slot))
        self.mate = {}
        for a, b in pairs.values():
            self.mate[a], self.mate[b] = b, a
        self.owner = {}
        self.heads = set()
        for slot, entries in enumerate(data["component_entries_by_live_slot"]):
            entries = list(map(tuple, entries))
            for entry, following in zip(entries, entries[1:] + entries[:1]):
                outgoing = rotate(entry)
                assert self.mate[outgoing] == following
                self.heads.add(entry)
                assert entry not in self.owner and outgoing not in self.owner
                self.owner[entry] = self.owner[outgoing] = slot
        assert set(self.owner) == set(self.mate)
        assert all(self.sign(dart) == -self.sign(mate) and
                   self.owner[dart] == self.owner[mate]
                   for dart, mate in self.mate.items())

    def sign(self, dart):
        return 1 if dart in self.heads else -1

    def face(self, start):
        corners = [start]
        current = self.mate[rotate(start, 1)]
        while current != start:
            assert current not in corners
            corners.append(current)
            current = self.mate[rotate(current, 1)]
        return corners

    def strand(self, start, exits):
        """Enter a support port and follow the strand to its other port."""
        path = [start, rotate(start)]
        while path[-1] not in exits:
            step = self.mate[path[-1]]
            assert step not in path
            path.extend((step, rotate(step)))
        return path

    def mark(self, dart, induced_arrows):
        owner = self.owner[dart]
        printed = self.sign(dart)
        return {
            "dart": dart,
            "mate": self.mate[dart],
            "component": owner,
            "printed_arrow_sign_toward_dart": printed,
            "induced_arrow_sign_toward_dart": induced_arrows[owner] * printed,
            "normalized_subedge_position": "1/2",
        }


def check_signed_dart(old, new, a, b):
    assert old.owner[a] == new.owner[b]
    assert old.sign(a) == new.sign(b)


def third_map(old, new, step):
    a, b, c = face = list(map(tuple, step["move"][1]))
    assert old.face(a) == face and len({v[0] for v in face}) == 3
    assert sum(dart[1] % 2 for dart in face) in (1, 2)
    assert old.signs == new.signs
    labels = {v[0] for v in face}
    old_ports = [rotate(c, -1), rotate(c, -2), rotate(a, -1),
                 rotate(a, -2), rotate(b, -1), rotate(b, -2)]
    new_ports = [a, rotate(b, 1), b, rotate(c, 1), c, rotate(a, 1)]
    exterior = {dart: dart for dart in old.mate if dart[0] not in labels}
    exterior.update(zip(old_ports, new_ports))
    for dart, image in exterior.items():
        assert exterior[old.mate[dart]] == new.mate[image]
        check_signed_dart(old, new, dart, image)

    strand_pairs = []
    middle = {}
    covered = set()
    for i, start in enumerate(old_ports):
        before = old.strand(start, old_ports)
        j = old_ports.index(before[-1])
        if j < i:
            continue
        after = new.strand(new_ports[i], new_ports)
        assert after[-1] == new_ports[j]
        assert len(before) == len(after) == 4
        assert [(label, slot % 2) for label, slot in before[::2]] == [
            (label, slot % 2) for label, slot in reversed(after[::2])
        ]
        assert not covered.intersection(before)
        covered.update(before)
        for old_dart, new_dart in zip(before[1:3], after[1:3]):
            assert old.owner[old_dart] == new.owner[new_dart]
            assert old.sign(old_dart) == new.sign(new_dart)
            middle[old_dart] = new_dart
        strand_pairs.append({
            "boundary_port_indices": (i, j),
            "before_path": before,
            "after_path": after,
        })
    assert covered == {dart for dart in old.mate if dart[0] in labels}
    # The three disk strands have a total height order at the crossings.
    higher_than = set()
    for i, j in combinations(range(len(strand_pairs)), 2):
        left = strand_pairs[i]["before_path"][::2]
        right = strand_pairs[j]["before_path"][::2]
        over, = [(x[1] % 2, y[1] % 2) for x in left for y in right if x[0] == y[0]]
        assert over in ((0, 1), (1, 0))
        higher_than.add((i, j) if over[0] else (j, i))
    assert len({sum(i == over for over, _ in higher_than) for i in range(3)}) == 3
    assert set(exterior).isdisjoint(middle)
    assert set(exterior) | set(middle) == set(old.mate)
    mapping = exterior | middle
    assert set(mapping.values()) == set(new.mate)
    return mapping, {
        "boundary_port_map_before_to_after": list(zip(old_ports, new_ports)),
        "boundary_external_mates_before_to_after": [
            (old.mate[dart], new.mate[exterior[dart]]) for dart in old_ports
        ],
        "disk_strands": strand_pairs,
        "central_directed_subedge_map_before_to_after": list(middle.items()),
    }


def deletion_map(old, new, step):
    kind, pivot, removed = step["move"]
    labels = set(removed)
    face, = step["supporting_faces"]
    face = list(map(tuple, face))
    assert old.face(face[0]) == face
    assert {dart[0] for dart in face} == labels
    assert pivot in labels and new.labels == old.labels - labels
    assert all(old.signs[label] == sign for label, sign in new.signs.items())
    if kind == "RII":
        assert len(face) == 2 and sum(dart[1] % 2 for dart in face) == 1
        assert sum(old.signs[label] for label in labels) == 0
    else:
        assert kind == "RI" and len(face) == 1
    stable = {}
    strands = []
    covered = set()
    for dart, port in old.mate.items():
        if dart[0] in labels:
            continue
        check_signed_dart(old, new, dart, dart)
        if port[0] not in labels:
            assert new.mate[dart] == port
            stable[dart] = dart
            continue
        path = old.strand(port, {d for d in old.mate if d[0] in labels
                                 and old.mate[d][0] not in labels})
        other = old.mate[path[-1]]
        assert new.mate[dart] == other
        if dart < other:
            assert not covered.intersection(path)
            covered.update(path)
            strands.append({"surviving_mates": (dart, other), "before_path": path})
    assert len(strands) == len(labels)
    assert covered == {dart for dart in old.mate if dart[0] in labels}
    return stable, {"surviving_disk_strands": strands}


def signed_endpoint_map(old, new, witness):
    shifts = {a: (b, shift) for a, b, shift in witness["slot_rotations"]}
    assert set(shifts) == old.labels and {b for b, _ in shifts.values()} == new.labels
    assert all(shift in (0, 2) for _, shift in shifts.values())
    mapping = {dart: rotate((shifts[dart[0]][0], dart[1]), shifts[dart[0]][1])
               for dart in old.mate}
    arrows = witness["component_images_and_arrow_multipliers"]
    assert arrows == [[0, 1], [1, -1]]
    for dart, image in mapping.items():
        target, multiplier = arrows[old.owner[dart]]
        assert new.owner[image] == target
        assert old.sign(dart) * new.sign(image) == multiplier
        assert mapping[old.mate[dart]] == new.mate[image]
    for a, (b, _) in shifts.items():
        under = arrows[old.owner[(a, 0)]][1]
        over = arrows[old.owner[(a, 1)]][1]
        assert old.signs[a] * under * over == new.signs[b]
    return mapping


def track(feet, maps):
    result = [feet]
    for mapping in maps:
        result.append(tuple(mapping[dart] for dart in result[-1]))
    return result


def main():
    stage_one, stage_two, archive = load_inputs()
    assert stage_one["input"] == stage_two["input"]
    supplied = stage_two["input"]
    certificate = archive["seed"]["certificate"]
    assert sha256(json.dumps(certificate, separators=(",", ":")).encode()).hexdigest() == (
        supplied["certificate_sha256"]
    )
    assert [band["spec"] for band in supplied["bands"]] == [certificate[1], certificate[3]]
    assert certificate[-1] == "unknot"
    band = supplied["bands"][1]
    slot_string, intervening, twist = band["spec"].split("_")
    feet = tuple(divmod(n, 4) for n in bytes.fromhex(slot_string)[::-1])
    assert feet == tuple(map(tuple, band["slots"])) == ((1, 1), (2, 2))
    assert intervening == "0" and not band["strand_under_band"]
    assert int(twist) == band["half_twists"] == 1

    saved = stage_one["search"]
    moves = saved["moves"]
    assert len(moves) == 17 and moves[-1]["diagram"] == saved["endpoint"]
    charts = {i: Diagram(moves[i - 1]["diagram"]) for i in range(5, 18)}
    stored = Diagram(supplied["stored_intermediate"])
    endpoint_witness, = saved["endpoint_maps"]
    endpoint = signed_endpoint_map(charts[17], stored, endpoint_witness)
    archived_feet = tuple(map(tuple, endpoint_witness["band_slotted_path_on_endpoint"]))
    assert track(feet, [invert(endpoint)])[-1] == archived_feet

    face_nine = stored.face(feet[0])
    assert stored.mate[feet[1]] in face_nine
    assert feet[1] not in face_nine and stored.mate[feet[0]] not in face_nine
    assert stored.mate[feet[0]] not in stored.face(feet[1])

    induced = [multiplier for _, multiplier in
               supplied["bands"][0]["witness"]["output_component_sources_and_arrow_multipliers"]]
    stored_induced = saved["induced_arrows_in_stored_intermediate"]
    assert [induced[i] * multiplier for i, (_, multiplier) in enumerate(
        endpoint_witness["component_images_and_arrow_multipliers"])] == stored_induced
    local_maps = []
    supports = []
    for i in range(6, 18):
        step = moves[i - 1]
        build = third_map if step["move"][0] == "RIII" else deletion_map
        mapping, support = build(charts[i - 1], charts[i], step)
        local_maps.append(mapping)
        supports.append(support)

    backwards = track(archived_feet, map(invert, reversed(local_maps)))
    by_level = dict(zip(range(17, 4, -1), backwards))
    forward = track(by_level[5], local_maps + [endpoint])
    assert forward == list(reversed(backwards)) + [feet]
    records = {}
    for i in range(5, 18):
        marks = [charts[i].mark(dart, induced) for dart in by_level[i]]
        assert all(mark["component"] == 0 and mark["induced_arrow_sign_toward_dart"] == 1
                   for mark in marks)
        records[i] = marks
    stored_feet = [stored.mark(dart, stored_induced) for dart in feet]
    assert all(mark["component"] == 0 and mark["induced_arrow_sign_toward_dart"] == 1
               for mark in stored_feet)

    for i, support in zip(range(6, 18), supports):
        support["move_number"] = i
        support["move"] = moves[i - 1]["move"]
        support["supporting_faces"] = moves[i - 1]["supporting_faces"]
        internal = dict(support.get("central_directed_subedge_map_before_to_after", []))
        support["marks_using_central_subedge_matching"] = [
            k for k, dart in enumerate(by_level[i - 1]) if dart in internal
        ]
    assert [(s["move_number"], s["marks_using_central_subedge_matching"])
            for s in supports if s["marks_using_central_subedge_matching"]] == [(13, [1])]

    move_thirteen = supports[13 - 6]
    old, new = charts[12], charts[13]
    central_after = by_level[13][1]
    strand, = [path for path in move_thirteen["disk_strands"]
               if central_after in path["after_path"][1:3]]
    d0, d1, d2, d3 = strand["before_path"]
    candidate_edges = [(old.mate[d0], d0), (d1, d2), (d3, old.mate[d3])]
    alternatives = [
        old.mark(next(dart for dart in pair if old.sign(dart) == -1), induced)
        for pair in candidate_edges
    ]

    terminal = stage_two["search"]["moves"]
    prior_caps = [[]] + [step["isolated_components"] for step in terminal]
    cap_closures = [(i, step["isolated_components"]) for i, step in enumerate(terminal, 1)
                    if step["isolated_components"] != prior_caps[i - 1]]
    assert cap_closures == [(5, [1]), (8, [1, 2]), (9, [1, 2, 0])]
    return {
        "packet": "SSR-E03y",
        "date": "2026-11-30 America/New_York",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "dispatch": "gpt-6.2-sol/ultra",
        "serving_telemetry": "unavailable",
        "request_baseline": "024650ca71a7",
        "execution_checkout": "c74de3a1b7e40846bdc36cdfca3a49886a755389",
        "frozen_input_sha256": INPUTS,
        "convention": {
            "direction": "the recorded dart is the head, with data for its mate as tail",
            "marked_point": "midpoint in a normalized oriented subedge chart",
            "III": "match exterior portions by boundary ports and central subedges by strand",
            "RI_and_RII": "both marks remain on surviving exterior edges",
            "scope": "two points in the pure movie; central matching is a chosen subdivision",
        },
        "lower_band_stored_feet_in_band_top_order": stored_feet,
        "lower_band_dual_path_in_saved_face_labels": band["witness"]["dual_face_path"],
        "lower_band_interior_face_side_darts": [feet[0], stored.mate[feet[1]]],
        "signed_endpoint_map": endpoint_witness,
        "inverse_levels_17_through_5": {i: records[i] for i in range(17, 4, -1)},
        "local_strand_maps_6_through_17": supports,
        "first_underdetermination_with_exterior_convention": {
            "inverse_move": 13,
            "last_level_before_choice": 13,
            "foot_index_zero_based": 1,
            "reason": "matching boundary ports alone leaves the interior point's location on the pre-strand free",
            "before_edges_meeting_disk_strand_in_boundary_order": alternatives,
            "chosen_before_dart": by_level[12][1],
        },
        "forward_check": {
            "ordered_darts_levels_5_through_17_then_stored": forward,
            "all_intermediate_marks_match_inverse": True,
            "recovers_literal_band_top_darts": True,
        },
        "preserved_movie": {
            "bands": [certificate[1], certificate[3]],
            "interstage_moves": [step["move"] for step in moves],
            "terminal_stage_2_cap_closures": cap_closures,
        },
    }


if __name__ == "__main__":
    print(json.dumps(main(), indent=2))
