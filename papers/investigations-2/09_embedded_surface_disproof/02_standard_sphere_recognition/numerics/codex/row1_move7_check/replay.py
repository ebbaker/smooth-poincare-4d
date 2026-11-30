"""Replay the SSR-E03af word in Spherogram from the normalized move-6 chart."""

import argparse
from fractions import Fraction
from hashlib import sha256
from importlib.metadata import version
import json
from pathlib import Path
import runpy

from spherogram.links import simplify


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
CASE = BASE.parents[2]
REQUEST = CASE / "research-progress/handoffs/REQUEST_SSR_E03_MOVE7_20261130.md"
SOURCE = BASE / "row1_curl6/receipt.json"
STAGE = BASE / "row1_movie/stage_1.json"
DISK = BASE / "row1_cap2_upper_disk/transport/receipt.json"
FEET = BASE / "row1_cap2_upper_disk/intervals/receipt.json"
FOOT_TRAJECTORY = BASE / "row1_move5_feet/receipt.json"
PRODUCER = BASE / "row1_move7_faces/word.json"
PRIOR = runpy.run_path(str(BASE / "row1_move5_check/replay.py"))
reader, movie = PRIOR["reader"], PRIOR["movie"]
arrow_map, edge_map, label = (PRIOR[f] for f in ("arrow_map", "edge_map", "label"))
cycle, shift, signed_side = (PRIOR[f] for f in ("cycle", "shift", "signed_side"))
compare_chart, invariants = (PRIOR[f] for f in ("compare_chart", "invariants"))
joint_side, lift_dart, face_region = (PRIOR[f] for f in ("joint_side", "lift_dart", "face_region"))
ATTACHING = [3, 0]
COMPONENTS = ["I0", "I1", "m", "gamma_u"]
KINDS = ("mixed RIII", "pure RIII")
FROZEN_INTERIOR = (
    "3.1 37.0 53.1 55.0 4.3", "3.2 35.3 37.3", "29.2 56.1 54.0", "53.2 54.3 56.2 55.3",
)
FROZEN_EXTERIOR = (
    "0.1 25.0 39.1 40.3 35.2 3.3 8.2 50.1 20.1", "3.0 4.0 8.1", "4.2 55.1 23.2 13.2",
    "5.0 17.0 54.2 53.3 21.0", "17.1 29.1 54.1", "21.2 37.2 35.0 43.1 42.1 45.3",
    "21.3 53.0 37.1", "23.1 55.2 56.3 51.3", "29.3 36.3 51.2 56.0",
)


def read(path):
    return json.loads(path.read_bytes())


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def named_faces(faces, offsets):
    return sorted(cycle(shift(d, offsets) for d in face) for face in faces)


def frozen_faces(words):
    return sorted(cycle(tuple(map(int, d.split("."))) for d in word.split()) for word in words)


def incoming_under_slots(chart):
    return {c: s for comp in chart["component_entries_by_live_slot"] for c, s in comp if s % 2 == 0}


def mapped_projection(link, target, pure_to_raw, offsets):
    """Check all darts against one frozen pure-to-raw map at every level."""
    pure = reader.retain(link, [0, 1])
    joint_crossings = reader.labels(pure)
    target_crossings = reader.labels(target)
    assert set(joint_crossings) == {joint for joint, _ in pure_to_raw.values()}
    assert set(target_crossings) == set(pure_to_raw)
    mapping = {
        joint_crossings[joint]: (target_crossings[saved], (rotation + offsets.get(joint, 0)) % 4)
        for saved, (joint, rotation) in pure_to_raw.items()
    }
    for c, (d, rotation) in mapping.items():
        assert c.sign == d.sign
        for slot, (neighbor, far_slot) in enumerate(c.adjacent):
            image, far_rotation = mapping[neighbor]
            assert d.adjacent[(slot + rotation) % 4] == (image, (far_slot + far_rotation) % 4)
    assert reader.compare_arrows(pure, mapping) == [[0, 1], [1, 1]]
    return mapping


def triangle_region(link, step, mapping):
    assert step["move"][0] == "RIII"
    sides = [joint_side(lift_dart(d, link, mapping), mapping) for d in step["move"][1]]
    for side, preceding_side in zip(sides, sides[-1:] + sides[:-1], strict=True):
        assert side[-1].opposite() == preceding_side[0].rotate(1)
    faces, interior, exterior = face_region(link, sides)
    return sides, faces, interior, exterior


def support_report(link, sides, interior, exterior, offsets, saved_move):
    return dict(pure_move=saved_move, side_lengths=[len(s) for s in sides],
                side_subedges=[signed_side(s, arrow_map(link), offsets) for s in sides],
                raw_interior_faces=named_faces(interior, offsets),
                raw_side_neighbor_faces=named_faces(exterior, offsets),
                normalized_interior_faces=sorted(interior), normalized_side_neighbor_faces=sorted(exterior))


def check_material_inputs(link, offsets, source, disk, feet, mapping):
    """Compare the fixed marks across the three receipts before accepting a word."""
    names, marks = [], []
    arrows, edges = arrow_map(link), edge_map(link)
    for row in source["ports"]:
        dart, mate = tuple(row["normalized"]), tuple(row["mate_normalized"])
        assert edges[dart] == mate
        assert arrows[dart] == -arrows[mate] == row["signed_component"]
        assert shift(dart, offsets) == tuple(row["raw"])
        assert shift(mate, offsets) == tuple(row["mate_raw"])
        names.append(row["arc"] + row["end"])
        marks.append((dart, Fraction(*row["parameter_from_dart"])))
    for row in disk["disk_punctures_after_move6"]:
        dart, mate = tuple(row["dart_normalized"]), tuple(row["mate_normalized"])
        assert edges[dart] == mate
        assert arrows[dart] == -arrows[mate] == row["signed_component"]
        assert shift(dart, offsets) == tuple(row["dart_raw"])
        assert shift(mate, offsets) == tuple(row["mate_raw"])
        assert COMPONENTS[abs(arrows[dart]) - 1] == row["component"]
        assert row["intersection_sign"] in (-1, 1)
        names.append(row["mark"])
        marks.append((dart, Fraction(*row["fraction"])))
    assert len(names) == 19
    assert disk["coincidences"] == [["Rminus", "disk-2"], ["Pminus", "disk-5"]]
    assert all(marks[names.index(a)] == marks[names.index(b)] for a, b in disk["coincidences"])
    level = feet["levels"][-1]
    assert level["move"] == 6 and level["crossings"] == len(link.crossings)
    i0, *_ = link.link_components
    printed = list(map(tuple, level["printed_i0_entry_cycle"]))
    linked = list(map(label, i0))
    assert cycle(linked) == cycle(printed)
    positions = {(c, (slot + 2) % 4): i for i, (c, slot) in enumerate(printed)}
    positions_of_feet = []
    for foot in level["selected_feet"]:
        dart, mate = tuple(foot["dart"]), tuple(foot["mate"])
        first, last = (lift_dart(d, link, mapping) for d in foot["pure_dart_then_pure_mate"])
        route = joint_side(first, mapping)
        assert route[-1].opposite() == last
        assert [[list(label(d)), list(label(d.opposite()))] for d in route] == foot[
            "normalized_joint_subedges_printed_order"
        ]
        assert edges[dart] == mate and arrows[dart] == -1 and arrows[mate] == 1
        assert positions[dart] == foot["cycle_edge_index"]
        lengths = [Fraction(*v) for v in foot["subedge_lengths_from_named_dart"]]
        index = list(map(label, route)).index(dart)
        t = Fraction(*foot["fraction_from_dart_to_mate"])
        assert sum(lengths) == 1 and sum(lengths[:index]) + t * lengths[index] == Fraction(1, 2)
        positions_of_feet.append(Fraction(positions[dart]) + t)
    first, last = positions_of_feet
    assert first < last
    partition = [[], []]
    for row in level["punctures"]:
        dart, t = marks[names.index(row["mark"])]
        assert dart == tuple(row["dart"])
        assert edges[dart] == tuple(row["mate"]) and t == Fraction(*row["fraction_from_dart_to_mate"])
        forward = dart if arrows[dart] < 0 else edges[dart]
        pos = Fraction(positions[forward]) + (t if arrows[dart] < 0 else 1 - t)
        assert pos not in positions_of_feet
        partition[int(not first < pos < last)].append((pos, row["mark"], row["intersection_sign"]))
    intervals = []
    for start, group in zip(positions_of_feet, partition, strict=True):
        group.sort(key=lambda v: (v[0] - start) % len(printed))
        intervals.append(dict(ordered_marks=[name for _, name, _ in group],
                              signs=[sign for _, _, sign in group]))
    for actual, expected in zip(intervals, level["ordered_open_intervals"], strict=True):
        assert actual == {k: expected[k] for k in actual}
    signs = {row["mark"]: row["intersection_sign"] for row in disk["disk_punctures_after_move6"]}
    marks = dict(zip(names, marks, strict=True))
    for i, row in enumerate(level["selected_feet"], start=1):
        marks[f"foot-{i}"] = (tuple(row["dart"]), Fraction(*row["fraction_from_dart_to_mate"]))
    assert all(0 < t < 1 for _, t in marks.values())
    assert len(marks) == 21
    return marks, signs, dict(port_count=12, puncture_count=7, lower_foot_count=2,
                             pairwise_coincidences=disk["coincidences"],
                             initial_printed_open_intervals=intervals)


def verify_planar(link):
    edges = edge_map(link)
    assert len(edges) == 4 * len(link.crossings)
    assert all(d != e and edges[e] == d for d, e in edges.items())
    assert link.is_planar() and link.unlinked_unknot_components == 0
    assert sum(map(len, link.link_components)) == 2 * len(link.crossings)
    assert len(link.link_components) == 4
    return len(link.faces())


def step_reader(link, kind, data, sides, faces, interior, exterior, offsets):
    support = cycle(shift(d, offsets) for d in data)
    assert support in faces, "literal oriented supporting face"
    assert support in interior | exterior, "support outside the frozen side neighborhood"
    choices = {cycle(map(label, f)): f for f in simplify.possible_type_III_moves(link)}
    assert support in choices, "height obstruction or repeated corner"
    face = choices[support]
    crossing_labels = {d.crossing.label for d in face}
    participating = {slot for d in face for slot in d.crossing.strand_components}
    if kind == "pure RIII":
        assert all(len(side) == 1 for side in sides)
        assert support == cycle(label(side[0]) for side in sides)
        assert all(slot < 2 for slot in participating)
    else:
        assert any(slot >= 2 for slot in participating)
    old_signs = {c.label: c.sign for c in link.crossings}
    _, rotations = PRIOR["triangle"](link, face, [])
    assert {c.label: c.sign for c in link.crossings} == old_signs
    updated = {c: (offsets[c] + rotations[c]) % 4 for c in offsets}
    return updated, dict(normalized_support=support,
                         region="interior" if support in interior else "side-adjacent exterior",
                         participating_slots=sorted(participating),
                         crossing_signs=sorted((c, old_signs[c]) for c in crossing_labels))


def main(word_path):
    source, disk, feet = map(read, (SOURCE, DISK, FEET))
    stages = read(STAGE)["search"]["moves"]
    source_pure, target_pure = (reader.diagram(stages[i]["diagram"]) for i in (5, 6))
    raw, normalized = (source[key] for key in ("endpoint_raw", "endpoint_normalized"))
    link = reader.diagram(normalized)
    offsets = incoming_under_slots(raw)
    compare_chart(link, normalized, {})
    compare_chart(link, raw, offsets)
    expected = invariants(link)
    assert expected == source["signed_data"] and expected["self_writhes"] == [2, -1, 3, 0]
    assert source["attaching_coefficients"] == disk["attaching_coefficients"] == ATTACHING
    assert disk["input_sha256"][str(SOURCE.relative_to(BASE))] == digest(SOURCE)
    assert feet["input_sha256"][str(SOURCE.relative_to(BASE))] == digest(SOURCE)
    assert feet["input_sha256"][str(DISK.relative_to(BASE))] == digest(DISK)
    assert feet["input_sha256"][str(STAGE.relative_to(BASE))] == digest(STAGE)
    assert feet["input_sha256"][str(FOOT_TRAJECTORY.relative_to(BASE))] == digest(FOOT_TRAJECTORY)
    signed_pure = reader.retain(link, [0, 1])
    initial_map = reader.match(signed_pure, source_pure)
    assert reader.compare_arrows(signed_pure, initial_map) == [[0, 1], [1, 1]]
    # Spherogram's normalized source finds the correspondence. Freeze it in raw coordinates.
    pure_to_raw = {d.label: (c.label, (rotation - offsets[c.label]) % 4)
                   for c, (d, rotation) in initial_map.items()}
    mapping = mapped_projection(link, source_pure, pure_to_raw, offsets)
    sides, _, interior, exterior = triangle_region(link, stages[6], mapping)
    assert [[[d[0], d[1]] for d in (shift(label(a), offsets) for a in side)]
            for side in sides] == source["next_raw_sides"]
    assert [[list(label(d)) for d in side] for side in sides] == source["next_normalized_sides"]
    assert named_faces(interior, offsets) == frozen_faces(FROZEN_INTERIOR)
    assert named_faces(exterior, offsets) == frozen_faces(FROZEN_EXTERIOR)
    marks, signs, material_input = check_material_inputs(link, offsets, source, disk, feet, mapping)
    result = dict(task="SSR-E03af", author="Edward B. Baker III", assistance="OpenAI Codex",
                  date="2026-11-30", timezone="America/New_York", request_checkout="01ac1ed919b0",
                  serving_telemetry="unavailable", requested_dispatch="gpt-6.2-sol/ultra",
                  spherogram=version("spherogram"), snappy=version("snappy"),
                  component_order=COMPONENTS, attaching_coefficients=ATTACHING,
                  input_sha256={str(p.relative_to(CASE)): digest(p)
                                for p in (REQUEST, SOURCE, STAGE, DISK, FEET, FOOT_TRAJECTORY)},
                  initial=dict(crossings=len(link.crossings), plane_faces=verify_planar(link),
                               signed_invariants=expected, material_inputs=material_input,
                               pure_to_raw=[[pure, *value] for pure, value in sorted(pure_to_raw.items())],
                               **support_report(link, sides, interior, exterior, offsets, stages[6]["move"])))
    if word_path is None:
        return result
    return replay_word(result, word_path, link, stages, source_pure, target_pure, pure_to_raw, offsets,
                       expected, marks, signs)


def check_producer_level(link, level, offsets, mapping, expected, saved_index):
    compare_chart(link, level["endpoint_raw"], offsets)
    compare_chart(link, level["endpoint_normalized"], {})
    assert level["crossings"] == len(link.crossings)
    assert level["faces"] == verify_planar(link)
    assert level["signed_data"] == expected
    assert level["attaching_coefficients"] == ATTACHING
    projection = level["pure_projection"]
    assert projection["saved_chart"] == f"row1_movie/stage_1.json:search.moves[{saved_index}].diagram"
    assert projection["checked_darts"] == 4 * len(mapping)
    assert sorted([d.label, c.label, -r % 4] for c, (d, r) in mapping.items()) == projection[
        "stage_to_normalized_chart"
    ]
    assert sorted([d.label, c.label, (-r - offsets.get(c.label, 0)) % 4]
                  for c, (d, r) in mapping.items()) == projection["stage_to_raw_chart"]


def transport_through_stubs(link, before, old_arrows, face, offsets_before, offsets_after, marks):
    """Read the material strand permutation from fixed exterior mates."""
    after = edge_map(link)
    arrows = arrow_map(link)
    corners = {d.crossing.label for d in face}
    interior = {d for a in face for d in (label(a), before[label(a)])}
    offsets = {c: (offsets_after[c] - r) % 4 for c, r in offsets_before.items()}

    def across_crossing(d):
        return (d[0], (d[1] + 2) % 4)

    def transported_boundary(d):
        outside = before[d]
        if outside[0] not in corners:
            return after[shift(outside, offsets)]
        partner = across_crossing(before[across_crossing(d)])
        outside_partner = before[partner]
        assert outside_partner[0] not in corners
        partner_after = after[shift(outside_partner, offsets)]
        return across_crossing(after[across_crossing(partner_after)])

    def transport(d):
        if d[0] not in corners:
            return shift(d, offsets)
        if d in interior:
            return across_crossing(transported_boundary(across_crossing(d)))
        return transported_boundary(d)

    output = {}
    for name, (d, t) in marks.items():
        new = transport(d)
        assert after[new] == transport(before[d])
        assert arrows[new] == old_arrows[d]
        output[name] = (new, t)
    return output


def oriented_intervals(link, marks, signs):
    entries = [label(d) for d in link.link_components[0]]
    outgoing = {(c, (slot + 2) % 4): i for i, (c, slot) in enumerate(entries)}
    feet = [outgoing[marks[name][0]] + marks[name][1] for name in ("foot-1", "foot-2")]
    positions = {name: outgoing[d] + t for name, (d, t) in marks.items()
                 if name in signs and d in outgoing}
    intervals = []
    for first, last in (feet, feet[::-1]):
        length = (last - first) % len(entries)
        ordered = sorted(((p - first) % len(entries), name) for name, p in positions.items())
        assert all(d not in (0, length) for d, _ in ordered)
        names = [name for d, name in ordered if d < length]
        intervals.append(dict(ordered_marks=names, signs=[signs[name] for name in names]))
    assert sum(len(i["ordered_marks"]) for i in intervals) == 4
    return intervals


def marked_support(link, marks, signs, sides, interior, offsets, mapping):
    edges = edge_map(link)
    boundary = {label(d) for side in sides for s in side for d in (s, s.opposite())}
    inside = {d for f in interior for d in f}
    result = {}
    for name, (dart, t) in marks.items():
        mate = edges[dart]
        if dart in boundary:
            where = "boundary"
        elif dart in inside and mate in inside:
            where = "interior"
        else:
            continue
        result[name] = dict(region=where, normalized=dart, mate_normalized=mate,
                            raw=shift(dart, offsets), mate_raw=shift(mate, offsets),
                            fraction=[t.numerator, t.denominator])
        if name in signs:
            result[name]["intersection_sign"] = signs[name]
    for i, foot in enumerate(read(FOOT_TRAJECTORY)["inverse_levels_17_through_5"]["7"], start=1):
        first, last = (lift_dart(foot[k], link, mapping) for k in ("dart", "mate"))
        side = joint_side(first, mapping)
        assert side[-1].opposite() == last
        dart, t = marks[f"foot-{i}"]
        assert dart in map(label, side)
        fractions = [Fraction(1)] if i == 1 else [Fraction(1, 3), Fraction(1, 2), Fraction(1, 6)]
        assert len(side) == len(fractions)
        j = list(map(label, side)).index(dart)
        assert sum(fractions[:j]) + t * fractions[j] == Fraction(foot["normalized_subedge_position"])
    return result


def replay_word(result, word_path, link, stages, source_pure, target_pure, pure_to_raw, offsets,
                expected, marks, signs):
    proposed = read(word_path)
    certificate = proposed["certificate"]
    moves = certificate["moves"]
    assert proposed["ordered_components"] == COMPONENTS
    assert proposed["attaching_coefficients"] == ATTACHING
    for p in (SOURCE, STAGE, DISK, FEET):
        assert proposed["input_sha256"][str(p.relative_to(BASE))] == digest(p)
    assert proposed["success"] and 1 <= len(moves) <= 24
    assert [kind for kind, _ in moves] == ["mixed RIII"] * (len(moves) - 1) + ["pure RIII"]
    result["input_sha256"][str(word_path.resolve().relative_to(CASE))] = digest(word_path)
    events = []
    levels = certificate["levels"]
    assert len(levels) == len(moves) + 1
    assert len(certificate["replay_steps"]) == len(moves)
    mapping = mapped_projection(link, source_pure, pure_to_raw, offsets)
    check_producer_level(link, levels[0], offsets, mapping, expected, 5)
    for index, ((kind, data), proposed_step) in enumerate(zip(moves, certificate["replay_steps"], strict=True), start=1):
        assert kind in KINDS
        mapping = mapped_projection(link, source_pure, pure_to_raw, offsets)
        sides, faces, interior, exterior = triangle_region(link, stages[6], mapping)
        support = support_report(link, sides, interior, exterior, offsets, stages[6]["move"])
        before_offsets = offsets
        before_edges, before_arrows = edge_map(link), arrow_map(link)
        offsets, event = step_reader(link, kind, data, sides, faces, interior, exterior, offsets)
        original_marks = marks
        marks = transport_through_stubs(link, before_edges, before_arrows,
                                        faces[event["normalized_support"]], before_offsets, offsets, marks)
        assert all(marks[a] == marks[b] for a, b in result["initial"]["material_inputs"]["pairwise_coincidences"])
        intervals = oriented_intervals(link, marks, signs)
        assert intervals == result["initial"]["material_inputs"]["initial_printed_open_intervals"]
        assert proposed_step["kind"] == kind
        assert cycle(map(tuple, proposed_step["support_face_normalized"])) == event["normalized_support"]
        assert cycle(shift(d, before_offsets) for d in proposed_step["support_face_raw"]) == event["normalized_support"]
        assert proposed_step["support_is_interior"] == (event["region"] == "interior")
        assert proposed_step["participating_slots"] == event["participating_slots"]
        for k in ("crossing_signs_before", "crossing_signs_after"):
            assert sorted(map(tuple, proposed_step[k])) == event["crossing_signs"]
        after_edges = edge_map(link)
        changed_marks = {}
        for name, (dart, _) in marks.items():
            old_dart, _ = original_marks[name]
            old_edge, new_edge = (old_dart, before_edges[old_dart]), (dart, after_edges[dart])
            if old_edge != new_edge:
                changed_marks[name] = dict(before=old_edge, after=new_edge)
        projection = target_pure if kind == "pure RIII" else source_pure
        mapping = mapped_projection(link, projection, pure_to_raw, offsets)
        assert invariants(link) == expected
        check_producer_level(link, levels[index], offsets, mapping, expected, 6 if kind == "pure RIII" else 5)
        events.append(dict(step=index, word_move=[kind, data], **event, support_before=support,
                           crossings=len(link.crossings), sphere_faces=verify_planar(link),
                           exact_producer_level_agreement=True,
                           independently_moved_mark_edges_normalized=changed_marks,
                           independently_checked_open_intervals=intervals,
                           attaching_coefficients=ATTACHING, signed_invariants=expected,
                           signed_projection=reader.printable_map(mapping),
                           raw_to_normalized_rotations=sorted(offsets.items()),
                           normalized_chart=movie.diagram(link)))
    compare_chart(link, certificate["endpoint"], offsets)
    compare_chart(link, certificate["endpoint_normalized"], {})
    assert certificate["stage_to_endpoint_chart"] == [[pure, *value] for pure, value in sorted(pure_to_raw.items())]
    assert certificate["signed_data"] == expected
    assert certificate["component_map"] == [[i, 1] for i in range(4)]
    result["series"] = events
    mapping = mapped_projection(link, target_pure, pure_to_raw, offsets)
    next_stage = stages[7]
    sides, _, interior, exterior = triangle_region(link, next_stage, mapping)
    endpoint = dict(crossings=len(link.crossings), sphere_faces=verify_planar(link),
                    exact_producer_endpoint_agreement=True,
                    signed_projection=reader.printable_map(mapping), signed_invariants=expected,
                    raw_to_normalized_rotations=sorted(offsets.items()),
                    normalized_chart=movie.diagram(link),
                    inherited_marks_on_or_in_next_support=marked_support(link, marks, signs, sides, interior,
                                                                        offsets, mapping),
                    next_support=support_report(link, sides, interior, exterior, offsets, next_stage["move"]))
    result["endpoint"] = endpoint
    result["literal_pure_move7_replayed"] = True
    return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--input-only", action="store_true")
    parser.add_argument("--word", type=Path, default=PRODUCER)
    args = parser.parse_args()
    print(json.dumps(main(None if args.input_only else args.word), indent=1))
