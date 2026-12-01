#!/usr/bin/env python3
"""Apply only the frozen move-17 operation list to the signed chart."""

import argparse
from hashlib import sha256
import json
from pathlib import Path

from replay import (
    AFFINE, EIGHT, FEET, FIRST, FIRST_FACE, MOVES, MOVIE, PREP_REQUEST, PRIOR, Replay,
    arrow_map, canonical, compare_chart, crossing_signs, cycle, digest, edge_map,
    label, metadata, read, reader, rename,
)


PREP_HASH = "6386bc1580dc488be1f50e5f5563010e223b5e4570a26e10d38d9a0275d4b5e8"
FIRST_HASH = "fbce290fd950349576889bbcf9827c24a94ffd2e97d177ae5030395c53f5b6ff"


def affected_material(replay, darts):
    return dict(names=sorted(name for name, (d, _) in replay.marks.items() if d in darts),
                feet=sorted(name for name, foot in replay.intervals.items()
                            if any(tuple(d) in darts for piece in foot["normalized"]
                                   for d in piece["directed_joint_edge"])))


def birth(replay, raw):
    offsets = replay.offsets
    edges, arrows, signs = edge_map(replay.link), arrow_map(replay.link), crossing_signs(replay.link)
    _, faces, inside, collar = replay.support()
    ports, new_labels = raw[:2], raw[2:]
    ports = [rename(tuple(d), offsets) for d in ports]
    assert len(new_labels) == 2 and all(slot == 0 for _, slot in new_labels)
    news = {c for c, _ in new_labels}
    assert len(news) == 2 and not (news & signs.keys())
    assert ports[0] not in (ports[1], edges[ports[1]])
    assert max(abs(arrows[d]) for d in ports) >= 3
    face, = [f for f in inside | collar if set(ports) <= set(f)]
    objects = {label(d): d for d in faces[face]}
    hit = set(ports) | {edges[d] for d in ports}
    material = affected_material(replay, hit)
    assert not (material["names"] or material["feet"]), f"birth intersects protected material {material}"
    replay.offsets, direct_marks, paths = MOVES["move_birth"](
        replay.link, offsets, replay.marks, [objects[d] for d in ports], [c for c, _ in new_labels])
    new_edges, new_signs = edge_map(replay.link), crossing_signs(replay.link)
    assert new_signs == signs | {c: new_signs[c] for c in news}
    assert all(path["cuts"] == ["1/2", "3/4"] for path in paths)
    assert [[row["mate_normalized"][1] % 2 for row in p["after"][:-1]] for p in paths] == [[1, 1], [0, 0]]
    remap = {d: rename(rename(d, offsets, True), replay.offsets) for d in edges}
    assert all(new_edges[remap[d]] == remap[edges[d]] for d in edges.keys() - hit)
    candidates = [cycle(map(label, f)) for f in replay.link.faces()
                  if len(f) == 2 and {d.crossing.label for d in f} == news]
    inverse, = candidates
    assert valid_bigon(inverse, new_edges, new_signs)
    step = dict(kind="inverse mixed RII", strand_paths=paths, raw_support=FIRST["raw_cycle"](face, offsets),
                normalized_support=face, raw_inverse_support=FIRST["raw_cycle"](inverse, replay.offsets),
                normalized_inverse_support=inverse, region="interior" if face in inside else "whole-edge exterior collar",
                material_on_affected_edges=material)
    replay.marks = AFFINE["transport_marks"](replay.marks, step, edges, offsets, replay.offsets)
    assert replay.marks == direct_marks
    replay.intervals = AFFINE["transport_intervals"](replay.intervals, step, offsets, replay.offsets)
    return canonical(step)


def valid_bigon(face, edges, signs):
    return (len(face) == 2 and len({d[0] for d in face}) == 2
            and {signs[c] for c, _ in face} == {-1, 1}
            and {(d[1] % 2, edges[d][1] % 2) for d in face} == {(0, 0), (1, 1)})


def deletion(replay, raw, pure):
    offsets = replay.offsets
    edges, arrows, signs = edge_map(replay.link), arrow_map(replay.link), crossing_signs(replay.link)
    sides, faces, inside, collar = replay.support()
    face = cycle(rename(tuple(d), offsets) for d in raw)
    assert face in inside | collar and valid_bigon(face, edges, signs)
    if pure:
        assert [len(side) for side in sides] == [1, 1], "saved bigon still subdivided"
        assert face == cycle(label(side[0]) for side in sides)
        assert {d[0] for d in face} == {13, 11}
        assert all(abs(arrows[d]) <= 2 for d in face)
    else:
        assert any(abs(arrows[d]) >= 3 for d in face)
    rotations, direct_marks, chains = EIGHT["delete_bigon"](replay.link, faces[face], offsets, replay.marks)
    replay.offsets = MOVES["update_offsets"](offsets, rotations)
    paths = EIGHT["trace_strands"](replay.link, chains, set(), replay.offsets)
    assert [len(path["after"]) for path in paths] == [1, 1]
    assert crossing_signs(replay.link) == {c: s for c, s in signs.items() if c not in {d[0] for d in face}}
    hit = {tuple(row[f"{end}_normalized"]) for branch in paths for row in branch["before"]
           for end in ("dart", "mate")}
    step = dict(kind="literal pure RII deletion" if pure else "mixed RII deletion", strand_paths=paths,
                raw_support=FIRST["raw_cycle"](face, offsets), normalized_support=face,
                region="interior" if face in inside else "whole-edge exterior collar",
                corner_signs=[signs[c] for c, _ in face], literal_pure_II=pure,
                material_on_affected_edges=affected_material(replay, hit))
    affine_step = dict(step, kind="mixed RII deletion")
    replay.marks = AFFINE["transport_marks"](replay.marks, affine_step, edges, offsets, replay.offsets)
    assert replay.marks == direct_marks
    replay.intervals = AFFINE["transport_intervals"](replay.intervals, affine_step, offsets, replay.offsets)
    if pure:
        replay.set_stage(16)
    return canonical(step)


def undo(replay, step, target):
    if step["kind"] in ("mixed RIII", "inverse mixed RII"):
        replay.inverse(step)
        return
    edges = edge_map(replay.link)
    later_offsets = replay.offsets
    later_faces = [cycle(map(label, f)) for f in replay.link.faces()]
    replay.link, replay.offsets, inverse_ports = PRIOR["delete_inverse"](replay.link, later_offsets, step, target)
    ordered_ports = [rename(tuple(d), later_offsets) for d in inverse_ports["ports_raw"]]
    inverse_face, = [face for face in later_faces if set(ordered_ports) <= set(face)]
    affine_step = dict(step, kind="mixed RII deletion")
    replay.marks = AFFINE["transport_marks"](
        replay.marks, affine_step, edges, replay.offsets, later_offsets, inverse=True)
    replay.intervals = AFFINE["transport_intervals"](
        replay.intervals, affine_step, replay.offsets, later_offsets, inverse=True)
    step["inverse_birth"] = canonical(dict(
        inverse_ports, raw_face=FIRST["raw_cycle"](inverse_face, later_offsets), normalized_face=inverse_face,
        ordered_normalized_ports=ordered_ports, port_height_order=["over", "under"],
    ))
    if step["literal_pure_II"]:
        replay.set_stage(15)


def stored_band_map(replay, level):
    """Compose the stage-16 map with the signed stored-intermediate map."""
    assert level["stage_1_index"] == 16
    archive = read(MOVIE)
    witness, = archive["search"]["endpoint_maps"]
    assert witness == read(FEET)["signed_endpoint_map"]
    stored = reader.diagram(archive["input"]["stored_intermediate"])
    pure = reader.retain(replay.link, [0, 1])
    stage_mapping = {c.label: (d.label, r) for c, (d, r) in replay.mapping().items()}
    saved_to_stored = {s: (t, r) for s, t, r in witness["slot_rotations"]}

    def destination(dart):
        c, i = dart
        s, u = stage_mapping[c]
        t, r = saved_to_stored[s]
        return t, (i + u + r) % 4

    stored_mates, stored_arrows = edge_map(stored), arrow_map(stored)
    joint_mates, joint_arrows = edge_map(pure), arrow_map(pure)
    endpoint_map = {d: destination(d) for d in joint_mates}
    assert len(endpoint_map) == 40 and set(endpoint_map.values()) == set(stored_mates)
    image_roles = witness["component_images_and_arrow_multipliers"]
    assert image_roles == [[0, 1], [1, -1]]
    joint_signs, stored_signs = crossing_signs(pure), crossing_signs(stored)
    for d, mate in joint_mates.items():
        a = joint_arrows[d]
        image_component, multiplier = image_roles[abs(a) - 1]
        target_arrow = (image_component + 1) * (1 if a * multiplier > 0 else -1)
        assert stored_arrows[endpoint_map[d]] == target_arrow
        assert stored_mates[endpoint_map[d]] == endpoint_map[mate]
    for crossing, sign in joint_signs.items():
        under, over = (image_roles[abs(joint_arrows[crossing, slot]) - 1][1] for slot in (0, 1))
        assert sign * under * over == stored_signs[endpoint_map[crossing, 0][0]]
    band = archive["input"]["bands"][1]
    assert band["spec"] == "0a05_0_1"
    stored_slots = []
    for i, (name, foot) in enumerate(level["receiving_feet"].items()):
        route = foot["joint_route_normalized"]
        pure_start = tuple(route[0][0])
        pure_end = tuple(route[-1][1])
        d, e = destination(pure_start), destination(pure_end)
        assert list(d) == band["slots"][i] and stored_mates[d] == e
        assert stored_arrows[d] == -1 and foot["center_in_pure"] == [1, 2]
        cuts = level["attaching_intervals"][name]["normalized"]
        assert all(piece["closed_pure_interval"] == [[5, 12], [7, 12]] for piece in cuts)
        stored_slots.append(dict(name=name, stored_band_slot=d, stored_band_slot_mate=e,
                                 pure_parameter=[1, 2], pure_interval=[[5, 12], [7, 12]],
                                 receiving_foot=foot))
    return canonical(dict(
        normalized_joint_to_stored=[[d, e, joint_arrows[d], stored_arrows[e]] for d, e in sorted(endpoint_map.items())],
        raw_joint_to_stored=sorted((rename(d, replay.offsets, True), e) for d, e in endpoint_map.items()),
        printed_arrow_multipliers=image_roles,
        stored_induced_arrows=archive["search"]["induced_arrows_in_stored_intermediate"],
        band_spec=band["spec"], band_slots=stored_slots,
    ))


def level_digest(level):
    return sha256(json.dumps(level, sort_keys=True, separators=(",", ":")).encode()).hexdigest()


def replay_word(path):
    assert digest(PREP_REQUEST) == PREP_HASH
    first_path = Path(__file__).with_name("first.json")
    assert digest(first_path) == FIRST_HASH
    first = read(first_path)
    operations = read(path)
    if isinstance(operations, dict):
        operations = operations["operations"]
    assert operations and operations[0] == ["III", FIRST_FACE]
    assert len(operations) <= 49 and sum(kind == "birth" for kind, _ in operations) <= 12
    replay = Replay()
    levels, steps = [replay.level()], []
    for i, (kind, darts) in enumerate(operations, 1):
        assert replay.saved == 15, "word continues after saved pure II"
        try:
            if kind == "III":
                step = replay.apply_triangle(darts)
            elif kind == "birth":
                step = birth(replay, darts)
            else:
                assert kind in ("delete", "pure"), kind
                step = deletion(replay, darts, pure=kind == "pure")
            steps.append(step)
            levels.append(replay.level())
        except (AssertionError, ValueError) as err:
            raise AssertionError(f"forward step {i} {kind} {darts}: {err or type(err).__name__}") from err
    assert levels[:2] == first["levels"]
    endpoint = levels[-1]
    band = stored_band_map(replay, endpoint) if replay.saved == 16 else None
    for i in reversed(range(len(steps))):
        try:
            undo(replay, steps[i], levels[i])
            actual = replay.level()
            compare_chart(replay.link, levels[i]["normalized_chart"], {})
            assert {k: v for k, v in actual.items() if k != "normalized_chart"} == {
                k: v for k, v in levels[i].items() if k != "normalized_chart"
            }, "signed chart, material, foot or face inventory"
        except (AssertionError, ValueError) as err:
            raise AssertionError(f"inverse step {i + 1}: {err or type(err).__name__}") from err
    compact = []
    for level in levels:
        values = {key: level[key] for key in (
            "stage_1_index", "crossings", "marks", "attaching_intervals", "receiving_feet",
            "pure_projected_directed_twins",
        )}
        if "bigon" in level:
            values["rim_lengths"] = level["bigon"]["side_lengths"]
        compact.append(dict(values, full_level_sha256=level_digest(level)))
    return dict(metadata(replay), preparation_request_sha256=PREP_HASH, initial_signed_receipt_sha256=FIRST_HASH,
                operation_list_sha256=digest(path), operations=operations, steps=steps, levels=compact,
                endpoint=endpoint, literal_saved_move17=band is not None, endpoint_stored_band_map=band,
                inverse_replays=len(steps), inverse_on_all_saved_fields=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("operation_list", type=Path)
    args = parser.parse_args()
    print(json.dumps(replay_word(args.operation_list), separators=(",", ":"), sort_keys=True))


if __name__ == "__main__":
    main()
