"""Independently replay the bounded SSR-E03x move-5 word with Spherogram."""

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
SOURCE_RAW = BASE / "row1_move4_faces/receipt.json"
SOURCE_NORMALIZED = BASE / "row1_move4_face_replay/receipt.json"
STAGE = BASE / "row1_movie/stage_1.json"
WORD = BASE / "row1_move5_faces/receipt.json"
prior = runpy.run_path(str(BASE / "row1_move4_face_replay/replay.py"))
reader, movie = prior["reader"], prior["movie"]
COMPONENTS = ["I_0", "I_1", "m", "gamma_u"]
EXPECTED_SIDES = [[(13, 1), (3, 1), (20, 2)],
                  [(14, 0), (51, 0), (23, 3), (50, 1)],
                  [(4, 3), (8, 1)]]


def read(path):
    return json.loads(path.read_bytes())


def label(dart):
    return dart.crossing.label, dart.strand_index


def shift(dart, rotations):
    crossing, slot = dart
    return crossing, (slot + rotations.get(crossing, 0)) % 4


def edge_map(link):
    return {label(dart): label(dart.opposite()) for dart in link.crossing_strands()}


def arrow_map(link):
    result = {}
    for slot, word in enumerate(link.link_components, start=1):
        for entry in word:
            result[label(entry)] = slot
            result[label(entry.rotate(2))] = -slot
    return result


def cycle(darts):
    darts = tuple(darts)
    return min(darts[i:] + darts[:i] for i in range(len(darts)))


def compare_chart(link, chart, rotations):
    expected_edges = prior["prior"]["read_diagram"](chart)
    assert edge_map(link) == {shift(d, rotations): shift(e, rotations)
                              for d, e in expected_edges.items()}, "labeled adjacencies"
    expected_signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    assert {c.label: c.sign for c in link.crossings} == expected_signs, "crossing signs"
    assert [cycle(map(label, word)) for word in link.link_components] == [
        cycle(shift(d, rotations) for d in word)
        for word in chart["component_entries_by_live_slot"]], "ordered signed cycles"
    assert link.unlinked_unknot_components == chart["isolated_unknots"]


def projection(link, target):
    pure = reader.retain(link, [0, 1])
    mapping = reader.match(pure, target)
    assert reader.compare_arrows(pure, mapping) == [[0, 1], [1, 1]]
    assert all(c.sign == d.sign for c, (d, _) in mapping.items())
    return pure, mapping


def lift_dart(dart, link, mapping):
    crossing, index = dart
    lifted, rotation = {d.label: (c.label, k) for c, (d, k) in mapping.items()}[crossing]
    return reader.dart(reader.labels(link)[lifted], index - rotation)


def joint_side(start, mapping):
    retained = {c.label for c in mapping}
    darts = []
    d = start
    while True:
        assert d not in darts
        darts.append(d)
        mate = d.opposite()
        if mate.crossing.label in retained:
            return darts
        d = mate.rotate(2)


def face_region(link, sides):
    faces = {cycle(map(label, face)): face for face in link.faces()}
    face_of = {d: key for key in faces for d in key}
    forward = {d for side in sides for d in side}
    backward = {d.opposite() for d in forward}
    assert not forward & backward
    inner = {face_of[label(d)] for d in forward}
    outer = {face_of[label(d)] for d in backward}
    assert not inner & outer
    queue = list(inner)
    for key in queue:
        for d in faces[key]:
            if d in forward or d in backward:
                continue
            adjacent = face_of[label(d.opposite())]
            if adjacent not in inner:
                queue.append(adjacent)
                inner.add(adjacent)
    assert not inner & outer, "subdivided sides do not enclose the specified disk"
    return faces, inner, outer


def invariants(link):
    writhe = [0] * 4
    sums = [[0] * 4 for _ in COMPONENTS]
    for c in link.crossings:
        a, b = c.strand_components[0], c.strand_components[1]
        if a == b:
            writhe[a] += c.sign
        else:
            sums[a][b] += c.sign
            sums[b][a] += c.sign
    assert all(value % 2 == 0 for row in sums for value in row)
    return dict(self_writhes=writhe, linking_matrix=[[v // 2 for v in row] for row in sums])


def reorient(link, entries):
    # Read the new cyclic routes in the pre-normalization slots first.
    routes = []
    for entry in entries:
        route = [entry]
        while route[-1].next() != entry:
            assert route[-1].next() not in route
            route.append(route[-1].next())
        routes.append(route)
    assert sum(map(len, routes)) == 2 * len(link.crossings)
    under = {d.crossing.label: d.strand_index for route in routes
             for d in route if d.strand_index % 2 == 0}
    assert len(under) == len(link.crossings)
    route_labels = [cycle(shift(label(d), under) for d in route) for route in routes]
    starts = [label(d) for d in entries]
    for c in link.crossings:
        c._clear()
    link._orient_crossings([(d.crossing, (d.strand_index + 2) % 4) for d in entries])
    crossings = reader.labels(link)
    link._build_components([reader.dart(crossings[c], j) for c, j in
                            (shift(d, under) for d in starts)])
    link._check_crossing_orientations()
    assert [cycle(map(label, word)) for word in link.link_components] == route_labels
    return under


def anchors(link, support):
    # Preserve each named component by an incoming dart off the supporting disk.
    return [next(d for d in word if d.crossing.label not in support)
            for word in link.link_components]


def triangle_map(face):
    """Identify the six exterior stubs and each middle segment of a III disk."""
    a, b, c = face
    before = [c.rotate(-1), c.rotate(-2), a.rotate(-1),
              a.rotate(-2), b.rotate(-1), b.rotate(-2)]
    after = [a, b.rotate(1), b, c.rotate(1), c, a.rotate(1)]
    return {old: new for u, v in zip(before, after, strict=True)
            for old, new in [(label(u), label(v)), (label(u.rotate(2)), label(v.rotate(2)))]}


def triangle(link, face, marks):
    before_edges = edge_map(link)
    before_arrows = arrow_map(link)
    mapping = triangle_map(face)
    entries = anchors(link, {d.crossing.label for d in face})
    simplify.reidemeister_III(link, face)
    after_edges = edge_map(link)
    for d, e in before_edges.items():
        assert after_edges[mapping.get(d, d)] == mapping.get(e, e)
    marks = [(mapping.get(d, d), t) for d, t in marks]
    rotations = reorient(link, entries)
    assert arrow_map(link) == {shift(mapping.get(d, d), rotations): arrow
                               for d, arrow in before_arrows.items()}
    return marks, rotations


def birth(link, selected, labels, marks):
    first, second = selected
    assert first not in (second, second.opposite())
    assert len(set(labels)) == 2 and not set(labels) & reader.labels(link).keys()
    entries = anchors(link, set())
    before_arrows = arrow_map(link)
    updated = list(marks)
    for port in selected:
        near, far = label(port), label(port.opposite())
        on_edge = [(index, d, t if d == near else 1 - t)
                   for index, (d, t) in enumerate(marks) if d in (near, far)]
        # Choose the birth interval past every material point on the selected
        # edge when traversing from its face dart. Keep an exact parameter there.
        cutoff = (1 + max((t for _, _, t in on_edge), default=Fraction(0))) / 2
        for index, d, t in on_edge:
            new_mate = (labels[0], 1) if port == first else (labels[1], 2)
            updated[index] = (near, t / cutoff) if d == near else (new_mate, 1 - t / cutoff)
    simplify.reverse_type_II(link, first, second, *labels, rebuild=False)
    assert first.opposite().strand_index % 2 == 1 and second.opposite().strand_index % 2 == 0
    rotations = reorient(link, entries)
    after_arrows = arrow_map(link)
    assert all(after_arrows[shift(d, rotations)] == arrow for d, arrow in before_arrows.items())
    assert len({reader.labels(link)[c].sign for c in labels}) == 2
    return updated, rotations


def deletion(link, face, marks):
    removed = {d.crossing.label for d in face}
    assert len(removed) == 2
    a, b = face
    assert a.strand_index % 2 != b.strand_index % 2 and a.crossing.sign == -b.crossing.sign
    entries = anchors(link, removed)
    chains = {}
    for d in link.crossing_strands():
        if d.crossing.label in removed or d.opposite().crossing.label not in removed:
            continue
        e = d
        chain = [e]
        while e.opposite().crossing.label in removed:
            e = e.opposite().rotate(2)
            assert e not in chain
            chain.append(e)
        assert len(chain) == 3, "the two bigon strands must both cross the disk"
        chains[d] = chain
    assert len(chains) == 4
    fused = {start: chain[-1].opposite() for start, chain in chains.items()}
    mapping = {label(d): (label(start), index, len(chain))
               for start, chain in chains.items() for index, d in enumerate(chain)}
    updated = []
    for d, t in marks:
        if d in mapping:
            start, index, length = mapping[d]
            updated.append((start, (index + t) / length))
        else:
            assert d[0] not in removed
            updated.append((d, t))
    removed_actual, _ = simplify.reidemeister_I_and_II(link, a.crossing)
    assert {c.label for c in removed_actual} == removed, "literal RII deletion"
    assert all(start.opposite() == end for start, end in fused.items())
    rotations = reorient(link, entries)
    return updated, rotations


def material_data(link, marks, offsets, old_ports):
    arrows, edges = arrow_map(link), edge_map(link)
    report = []
    points = set()
    for row, (dart, fraction) in zip(old_ports, marks, strict=True):
        mate = edges[dart]
        assert 0 < fraction < 1 and arrows[dart] == -arrows[mate] == row["signed_component"]
        point = (dart, fraction) if dart < mate else (mate, 1 - fraction)
        assert point not in points, "coincident material marks"
        points.add(point)
        report.append(dict(arc=row["arc"], end=row["end"], normalized=dart, mate_normalized=mate,
                           raw=shift(dart, offsets), mate_raw=shift(mate, offsets),
                           signed_component=arrows[dart], parameter_from_dart=str(fraction)))
    return report


def signed_side(side, arrows, offsets):
    return [dict(normalized=label(d), mate_normalized=label(d.opposite()),
                 raw=shift(label(d), offsets), mate_raw=shift(label(d.opposite()), offsets),
                 signed_component=arrows[label(d)], mate_signed_component=arrows[label(d.opposite())])
            for d in side]


def next_curl(link, mapping, target, step, offsets):
    kind, crossing, deleted = step["move"]
    assert kind == "RI" and deleted == [crossing]
    curl, = [f[0] for f in target.faces() if len(f) == 1 and f[0].crossing.label == crossing]
    joint_corner = lift_dart(label(curl), link, mapping)
    side = joint_side(joint_corner, mapping)
    assert side[-1].opposite() == joint_corner.rotate(1)
    arrows = arrow_map(link)
    _, inner, outer = face_region(link, [side])
    return dict(pure_move=step["move"], pure_corner=label(curl),
                pure_mate=label(curl.opposite()), curl_sign=curl.crossing.sign,
                joint_loop=signed_side(side, arrows, offsets),
                joint_continuations=[
                    signed_side(joint_side(joint_corner.rotate(i), mapping), arrows, offsets)
                    for i in (2, 3)],
                joint_interior_faces=sorted(inner), joint_side_neighbor_faces=sorted(outer),
                literal_joint_curl=len(side) == 1)


def main(input_only=False):
    previous = read(SOURCE_NORMALIZED)
    raw = read(SOURCE_RAW)["witness"]
    stages = read(STAGE)["search"]["moves"]
    saved = previous["spherogram_endpoint"]
    link = reader.diagram(saved)
    offsets = dict(previous["raw_to_spherogram_slot_rotations"])
    compare_chart(link, saved, {})
    compare_chart(link, raw["endpoint"], offsets)
    source = reader.diagram(stages[3]["diagram"])
    target = reader.diagram(stages[4]["diagram"])
    pure_triangle = stages[4]["move"][1]
    _, mapping = projection(link, source)
    sides = [joint_side(lift_dart(d, link, mapping), mapping) for d in pure_triangle]
    assert [[shift(label(d), offsets) for d in side] for side in sides] == EXPECTED_SIDES
    _, inner, outer = face_region(link, sides)
    expected_invariants = invariants(link)
    assert expected_invariants == raw["signed_data"]
    assert expected_invariants["self_writhes"][2:] == [3, 0]
    old_ports = previous["previous_move_ports"]
    marks = [(shift(row["after_raw"], offsets), Fraction(1, 2)) for row in old_ports]
    initial_ports = material_data(link, marks, offsets, old_ports)
    assert len(marks) == 12
    assert [tuple(row["opposite_raw"]) for row in old_ports] == [
        row["mate_raw"] for row in initial_ports]

    inputs = [SOURCE_RAW, SOURCE_NORMALIZED, STAGE]
    result = dict(task="SSR-E03x", date="2026-11-30", request_baseline="024650ca71a7",
                  execution_baseline="c74de3a1b7e4", spherogram=version("spherogram"),
                  component_order=COMPONENTS, attaching_coefficients=[3, 0],
                  initial=dict(crossings=len(link.crossings), invariants=expected_invariants,
                               signed_stage4_projection=reader.printable_map(mapping),
                               raw_to_normalized_rotations=sorted(offsets.items()),
                               pure_stage5_triangle=pure_triangle, ports=initial_ports,
                               disk_faces=len(inner), side_neighbor_faces=len(outer),
                               joint_sides=[signed_side(side, arrow_map(link), offsets) for side in sides]))
    if input_only:
        result["input_sha256"] = {str(p.relative_to(BASE)): sha256(p.read_bytes()).hexdigest()
                                  for p in inputs}
        return result

    inputs.append(WORD)
    proposed = read(WORD)
    assert proposed["ordered_components"] == ["I0", "I1", "m", "gamma_u"]
    assert proposed["attaching_coefficients"] == [3, 0]
    witness = proposed.get("witness")
    path = (witness or proposed["best_preparatory_state"])["moves"]
    assert len(path) <= 24
    assert sum(kind == "inverse mixed RII" for kind, _ in path) <= 4
    events = []
    for index, (kind, data) in enumerate(path, start=1):
        try:
            _, mapping = projection(link, source)
            sides = [joint_side(lift_dart(d, link, mapping), mapping) for d in pure_triangle]
            faces, inner, outer = face_region(link, sides)
            birth_move = kind == "inverse mixed RII"
            support = cycle(shift(d, offsets) for d in (data["face"] if birth_move else data))
            assert support in faces, "literal oriented face"
            assert support in inner | outer, "face outside the frozen side neighborhood"
            face = faces[support]
            old_signs = {c.label: c.sign for c in link.crossings}
            if birth_move:
                ports = [shift(d, offsets) for d in data["ports"]]
                assert all(d in support for d in ports)
                assert any(abs(arrow_map(link)[d]) >= 3 for d in ports)
                first, second = ({label(d): d for d in face}[p] for p in ports)
                marks, rotations = birth(link, [first, second], data["new_labels"], marks)
            elif kind == "mixed RII deletion":
                assert any(max(d.crossing.strand_components) >= 2 for d in face)
                marks, rotations = deletion(link, face, marks)
            else:
                assert kind in ("mixed RIII", "pure RIII")
                choices = {cycle(map(label, f)): f for f in simplify.possible_type_III_moves(link)}
                assert support in choices, "height or repeated-corner obstruction"
                if kind == "pure RIII":
                    assert witness and index == len(path)
                    assert all(len(side) == 1 for side in sides)
                    assert support == cycle(label(side[0]) for side in sides)
                else:
                    assert any(max(d.crossing.strand_components) >= 2 for d in face)
                marks, rotations = triangle(link, choices[support], marks)
            offsets = {c: (offsets.get(c, 0) + r) % 4 for c, r in rotations.items()
                       if (offsets.get(c, 0) + r) % 4}
            marks = [(shift(d, rotations), t) for d, t in marks]
            assert all(c.sign == old_signs.get(c.label, c.sign) for c in link.crossings)
            assert link.is_planar() and len(link.link_components) == 4
            assert invariants(link) == expected_invariants
            new_pure, new_map = projection(link, target if kind == "pure RIII" else source)
            events.append(dict(step=index, kind=kind, normalized_support=support,
                               location="inside" if support in inner else "side-neighbor",
                               sides_before=list(map(len, sides)), crossings=len(link.crossings),
                               ordered_pure_arrows=reader.compare_arrows(new_pure, new_map),
                               ports=material_data(link, marks, offsets, old_ports)))
        except (AssertionError, IndexError, KeyError, StopIteration, ValueError) as e:
            result["first_replay_failure"] = dict(step=index, kind=kind, raw_support=data,
                                                  issue=str(e) or type(e).__name__)
            break
    else:
        endpoint = (witness or proposed["best_preparatory_state"])["endpoint"]
        compare_chart(link, endpoint, offsets)
        _, mapping = projection(link, target if witness else source)
        final = dict(crossings=len(link.crossings), all_adjacencies_signs_ordered_arrows_verified=True,
                     signed_projection=reader.printable_map(mapping), invariants=invariants(link),
                     component_arrow_multipliers=[1, 1, 1, 1],
                     raw_to_normalized_rotations=sorted(offsets.items()),
                     spherogram_endpoint=movie.diagram(link))
        if witness:
            assert path[-1][0] == "pure RIII"
            expected_map = {joint: (stage, (-rot - offsets.get(joint, 0)) % 4)
                            for stage, joint, rot in witness["stage_to_endpoint_chart"]}
            assert {c.label: (d.label, rot) for c, (d, rot) in mapping.items()} == expected_map
            final["next_stage1_move6"] = next_curl(link, mapping, target, stages[5], offsets)
        else:
            final["first_missing_pure_stage5_support"] = [
                signed_side(joint_side(lift_dart(d, link, mapping), mapping), arrow_map(link), offsets)
                for d in pure_triangle]
        result["endpoint"] = final
    result["series"] = events
    result["input_sha256"] = {str(p.relative_to(BASE)): sha256(p.read_bytes()).hexdigest()
                              for p in inputs}
    return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--input-only", action="store_true")
    args = parser.parse_args()
    result = main(args.input_only)
    print(json.dumps(result, indent=1))
    if "first_replay_failure" in result:
        raise SystemExit(1)
