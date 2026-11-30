"""Replay the lower saddle collar and test projected spanning disks."""

from collections import Counter, deque
from hashlib import sha256
from importlib.metadata import version
from itertools import permutations, product
import json
from pathlib import Path
import runpy
import sys

from spherogram.links import simplify
from spherogram.links.links_base import CrossingStrand as Dart


HERE = Path(__file__).resolve().parent
sys.dont_write_bytecode = True
BELTS = runpy.run_path(str(HERE.parent / "row1_belts" / "replay.py"))
MOVIE = BELTS["movie"]
SOURCES = {
    "stage_1": HERE.parent / "row1_movie" / "stage_1.json",
    "stage_2": HERE.parent / "row1_movie" / "stage_2.json",
    "belts": HERE.parent / "row1_belts" / "receipt.json",
    "joint_upper": HERE.parent / "row1_joint_band" / "receipt.json",
}
SLOTS = [0, 1, 2, 3]
LOWER = 3
COLLAR_LABELS = {2, 6, 13, 14, 15, 16}
INSERTION = ((2, 3), (13, 0))
PREPARATION = (
    ["RIII", [(13, 0), (6, 2), (16, 1)]],
    ["RIII", [(14, 2), (15, 0), (2, 3)]],
)
MAX_MIXED = 12


def json_value(value):
    return json.loads(json.dumps(value))


def label_map(link):
    return {c.label: c for c in link.crossings}


def dart_id(dart):
    return (dart.crossing.label, dart.strand_index)


def faces_on(link, corners):
    corners = {tuple(corner) for corner in corners}
    return [tuple(map(dart_id, f)) for f in link.faces() if corners.intersection(map(dart_id, f))]


def oriented_cycle(component, labels):
    entries = [dart_id(entry) for entry in component if entry.crossing.label in labels]
    return min((entries[i:] + entries[:i] for i in range(len(entries))), default=[])


def projected_path(head, labels):
    """List successive edge heads ending at the next retained crossing."""
    result = []
    while True:
        result.append(dart_id(head))
        if head.crossing.label in labels:
            return result
        head = head.rotate(2).opposite()


def shadow_key(link, labels):
    """Collapse mixed strands without the orientation reset in Link.sublink."""
    retained = sorted((c for c in link.crossings if c.label in labels), key=lambda c: c.label)
    rotation = tuple(
        (c.label, c.sign, tuple(projected_path(Dart(c, s).opposite(), labels)[-1] for s in range(4)))
        for c in retained
    )
    arrows = tuple(tuple(oriented_cycle(component, labels)) for component in link.link_components)
    return rotation, arrows


def check_shadow(decorated, pure):
    assert decorated.is_planar()
    assert len(decorated.link_components) == 4
    labels = set(label_map(pure))
    rotation, arrows = shadow_key(decorated, labels)
    assert (rotation, arrows[:3]) == shadow_key(pure, labels)
    assert not arrows[LOWER]
    assert decorated.linking_matrix() == [
        [0, 0, 0, 1], [0, 0, 0, -1], [0, 0, 0, 0], [1, -1, 0, 0],
    ]
    assert all(set(c.strand_components) != {LOWER} for c in decorated.crossings)


def inverse_mixed_ii(link, first, second):
    copies = MOVIE.copy_with_splits(link)
    crossings = label_map(copies)
    starts = [component[0] for component in copies.link_components]
    simplify.reverse_type_II(copies, Dart(crossings[first[0]], first[1]),
                             Dart(crossings[second[0]], second[1]), 15, 16)
    for crossing in copies.crossings:
        crossing._clear()
    copies._orient_crossings([(s.crossing, (s.strand_index + 2) % 4) for s in starts])
    copies._build_components(starts)
    copies._check_crossing_orientations()
    assert copies.is_planar()
    assert {c.label for c in copies.crossings if c.label >= 15} == {15, 16}
    inserted = [label_map(copies)[label] for label in (15, 16)]
    assert inserted[0].sign == -inserted[1].sign
    assert all(LOWER in c.strand_components and len(set(c.strand_components)) == 2 for c in inserted)
    undo = try_fixed(copies, ["RII", 15, [15, 16]])
    assert undo is not None
    assert shadow_key(undo, set(label_map(link))) == shadow_key(link, set(label_map(link)))
    return copies


def try_fixed(link, move):
    """Apply the given move only on its literal support."""
    if move[0] == "RIII":
        if tuple(map(tuple, move[1])) not in map(lambda f: tuple(map(dart_id, f)),
                                               simplify.possible_type_III_moves(link)):
            return None
    else:
        trial = MOVIE.copy_with_splits(link)
        removed, _ = simplify.reidemeister_I_and_II(trial, label_map(trial)[move[1]])
        if sorted(c.label for c in removed) != move[2]:
            return None
    child, live, isolated = MOVIE.apply_move(link, move, SLOTS, [])
    assert live == SLOTS and not isolated
    return child


def local_moves(link):
    """Allow the original face corners and the two inserted crossing labels."""
    by_label = label_map(link)
    for child, move, live, isolated in MOVIE.successors(link, SLOTS, []):
        if move[0] == "RI":
            continue
        labels = {dart[0] for dart in move[1]} if move[0] == "RIII" else set(move[2])
        if labels <= COLLAR_LABELS and any(LOWER in by_label[label].strand_components for label in labels):
            assert live == SLOTS and not isolated
            yield child, move


def repair_search(link, face, pure_steps, steps):
    """Enumerate both ordered placements on each pair with the one lower arc."""
    assert not list(local_moves(link))
    table = []
    for first, second in permutations(face, 2):
        if (13, 0) not in (first, second):
            continue
        inserted = inverse_mixed_ii(link, first, second)
        queue = deque([(inserted, 1, 0)])
        reached = set()
        counts = Counter()
        hit_depth = None
        while queue:
            current, prefix, depth = queue.popleft()
            key = (prefix, shadow_key(current, set(label_map(current))))
            if key in reached:
                continue
            reached.add(key)
            counts[prefix] += 1
            check_shadow(current, pure_steps[prefix])
            following = try_fixed(current, steps[prefix]["move"])
            if following is not None:
                check_shadow(following, pure_steps[prefix + 1])
                if prefix == 2:
                    hit_depth = depth
                    break
                queue.appendleft((following, prefix + 1, depth))
            if depth < MAX_MIXED:
                queue.extend((child, prefix, depth + 1) for child, _ in local_moves(current))
        table.append(dict(ordered_edge_heads=[first, second],
                          states_by_pure_prefix=dict(sorted(counts.items())),
                          moves_after_insertion_to_pass_step_3=hit_depth))
    return table


def projection_regions(link, cap):
    faces = link.faces()
    face_id = {d: i for i, f in enumerate(faces) for d in f}
    neighbors = [set() for _ in faces]
    for d, i in face_id.items():
        if d.crossing.strand_components[d.strand_index] != cap:
            neighbors[i].add(face_id[d.opposite()])
    regions = []
    unseen = set(range(len(faces)))
    while unseen:
        first = min(unseen)
        region = {first}
        pending = [first]
        while pending:
            more = neighbors[pending.pop()] - region
            region.update(more)
            pending.extend(more)
        unseen -= region
        regions.append(region)
    for dart, i in face_id.items():
        j = face_id[dart.opposite()]
        same_region = any(i in region and j in region for region in regions)
        assert same_region == (dart.crossing.strand_components[dart.strand_index] != cap)
    return faces, face_id, regions


def disk_height_test(link, cap, face_id, regions):
    """Enumerate relative height orders and save a witness for each count."""
    selected = set().union(*regions)
    edges = [(p, p.next(), slot) for slot, comp in enumerate(link.link_components)
             if slot != cap for p in comp if face_id[p.rotate(2)] in selected]
    boundary = {p for a, b, _ in edges for p in (a, b) if cap in p.crossing.strand_components}
    interior = sorted({p.crossing for a, b, _ in edges for p in (a, b) if p not in boundary},
                      key=lambda c: c.label)
    assert boundary == {p.other() for p in link.link_components[cap]
                        if len(set(p.crossing.strand_components)) == 2}
    examples = {}
    for pairs in product(((-2, -1), (-1, 1), (1, 2)), repeat=len(interior)):
        heights = {p: 1 if p.is_over_crossing() else -1 for p in boundary}
        for crossing, pair in zip(interior, pairs):
            heights.update(zip(crossing.entry_points(), pair))
        intersections = []
        counts = [0] * len(SLOTS)
        for start, end, slot in edges:
            h0, h1 = heights[start], heights[end]
            if h0 * h1 < 0:
                counts[slot] += 1
                sign = (h1 > h0) - (h1 < h0)
                intersections.append(dict(slot=slot, start=dart_id(start), end=dart_id(end),
                                          direction_in_projection_height=sign,
                                          parameter=[abs(h0), abs(h0) + abs(h1)]))
        examples.setdefault(tuple(counts), dict(
            height_samples=sorted((dart_id(d), h) for d, h in heights.items()),
            intersections=intersections,
        ))
    # A one-passage witness and the best witness keeping other dots clear, if available.
    one = [key for key in examples if key[LOWER] == 1]
    clear = [
        key for key in examples if not any(key[slot] for slot in SLOTS if slot not in (cap, LOWER))
    ]
    winners = [min(candidates, key=lambda key: (sum(key), key)) for candidates in (one, clear)
               if candidates]
    return dict(
        projected_face_groups=[sorted(region) for region in regions],
        interior_crossing_labels=[c.label for c in interior],
        all_interior_edges=[(dart_id(a), dart_id(b), slot) for a, b, slot in edges],
        possible_unsigned_counts=sorted(examples),
        witnesses=[dict(unsigned_counts=key, **examples[key]) for key in dict.fromkeys(winners)],
    )


def cap_disks(link, cap):
    faces, face_id, regions = projection_regions(link, cap)
    self_crossings = [c for c in link.crossings if set(c.strand_components) == {cap}]
    extra = {}
    if self_crossings:
        cross, = self_crossings
        assert len(regions) == 3
        around = [next(i for i, r in enumerate(regions) if face_id[Dart(cross, s)] in r)
                  for s in range(4)]
        counts = Counter(around)
        lobes = [i for i, r in enumerate(around) if counts[r] == 1]
        assert (lobes[1] - lobes[0]) == 2
        entering = dict(cross.directions)
        assert all(sum(s in entering for s in (i, (i + 1) % 4)) == 1 for i in lobes)
        options = [[regions[around[i]] for i in lobes]]
        extra = dict(crossing_for_cap_band=cross.label, smoothing_corners=lobes)
    else:
        assert len(regions) == 2
        options = [[r] for r in regions]
        # A projected Jordan wall extends upwards/downwards from the curve
        # to a horizontal lid lying beyond all of the marked curves.
        walled_lids = {"above": [0] * len(SLOTS), "below": [0] * len(SLOTS)}
        for p in link.link_components[cap]:
            other = p.other()
            walled_lids["above" if other.is_over_crossing() else "below"][
                other.component_label()] += 1
        extra = dict(walled_lid_unsigned_counts=walled_lids)
    return dict(cap_slot=cap, construction=extra,
                oriented_boundary=list(map(dart_id, link.link_components[cap])),
                faces=[list(map(dart_id, face)) for face in faces],
                disks=[disk_height_test(link, cap, face_id, option) for option in options])


def source_upper_edges(belts, joint):
    pure_to_joint = {a: (b, k) for a, b, k in joint["chart_to_joint"]["crossing_map"]}
    joint_pure_labels = {b for b, _ in pure_to_joint.values()}
    pd = joint["postband"]
    edge_to_darts = {}
    for label, row in zip(pd["crossing_labels"], pd["pd"]):
        for s, edge in enumerate(row):
            edge_to_darts.setdefault(edge, []).append((label, s))
    opposite = {u: v for a, b in edge_to_darts.values() for u, v in ((a, b), (b, a))}
    paths = []
    for start, end in belts["upper_saddle"]["disk_section_darts_and_far_ends"]:
        a, s = start
        b, t = end
        initial = (pure_to_joint[a][0], (s + pure_to_joint[a][1]) % 4)
        finish = (pure_to_joint[b][0], (t + pure_to_joint[b][1]) % 4)
        path = [initial]
        while True:
            head, head_slot = opposite[path[-1]]
            path.append((head, head_slot))
            if head in joint_pure_labels:
                break
            path.append((head, (head_slot + 2) % 4))
        assert path[-1] == finish
        paths.append(path)
    return paths


def main():
    inputs = {name: json.loads(path.read_bytes()) for name, path in SOURCES.items()}
    _, _, _, outputs = MOVIE.certified_inputs()
    pure = outputs[1]
    saved = inputs["stage_2"]
    steps = saved["search"]["moves"]
    assert json_value(MOVIE.diagram(pure)) == saved["start"]
    assert len(steps) == 9
    pure_steps = [pure]
    pure_live = [0, 1, 2]
    isolated = []
    for row in steps:
        pure, pure_live, isolated = MOVIE.apply_move(pure, row["move"], pure_live, isolated)
        assert pure_live == row["live_components"] and isolated == row["isolated_components"]
        assert json_value(MOVIE.diagram(pure)) == row["diagram"]
        pure_steps.append(pure)

    initial, lower_labels = BELTS["insert_transverse_circle"](pure_steps[0], 10, 1)
    old_lower = inputs["belts"]["lower_saddle"]
    assert lower_labels == [11, 12, 13, 14]
    assert json_value(MOVIE.diagram(initial)) == old_lower["projection_of_disk_boundary"]
    check_shadow(initial, pure_steps[0])
    first = try_fixed(initial, steps[0]["move"])
    assert first is not None
    assert json_value(MOVIE.diagram(first)) == old_lower["marked_trace"]["current_decorated_diagram"]
    check_shadow(first, pure_steps[1])
    assert try_fixed(first, steps[1]["move"]) is None
    face, = faces_on(first, steps[1]["supporting_faces"][0])
    assert face == ((14, 2), (13, 0), (6, 2), (2, 3))
    local = repair_search(first, face, pure_steps, steps)
    assert sum(row["states_by_pure_prefix"].get(2, 0) for row in local) == 1
    assert all(row["moves_after_insertion_to_pass_step_3"] is None for row in local)

    repaired = inverse_mixed_ii(first, *INSERTION)
    check_shadow(repaired, pure_steps[1])
    repaired_trace = [dict(move=["inverse_RII", *INSERTION, [15, 16]], diagram=MOVIE.diagram(repaired))]
    for move in PREPARATION:
        repaired = try_fixed(repaired, move)
        assert repaired is not None
        check_shadow(repaired, pure_steps[1])
        repaired_trace.append(dict(move=move, diagram=MOVIE.diagram(repaired)))
    assert faces_on(repaired, steps[1]["supporting_faces"][0]) == [((6, 2), (2, 3))]
    repaired = try_fixed(repaired, steps[1]["move"])
    assert repaired is not None
    check_shadow(repaired, pure_steps[2])
    repaired_trace.append(dict(move=steps[1]["move"], diagram=MOVIE.diagram(repaired)))
    assert try_fixed(repaired, steps[2]["move"]) is None
    labels = set(label_map(pure_steps[2]))
    starts = steps[2]["supporting_faces"][0]
    paths = [projected_path(Dart(label_map(repaired)[a], (s + 1) % 4).opposite(), labels)
             for a, s in starts]
    assert [p[-1] for p in paths] == list(map(tuple, starts[1:] + starts[:1]))

    joint_upper = inputs["joint_upper"]
    core = joint_upper["core_slot"]
    upper_disk = inputs["belts"]["upper_saddle"]
    arrow_key = "output_component_sources_and_arrow_multipliers"
    first_genealogy = joint_upper["lifted_band"]["witness"][arrow_key]
    pure_first_genealogy = inputs["stage_1"]["input"]["bands"][0]["witness"][arrow_key]
    first_printed_to_induced = [m for _, m in first_genealogy]
    assert pure_first_genealogy == first_genealogy[:2]
    assert first_printed_to_induced == [-1, -1, -1]
    assert joint_upper["chart_to_joint"]["component_map"] == [[0, 1], [1, 1]]
    raw_core_lk = joint_upper["raw_linking_matrix"][core][:2]
    raw_upper_lk = upper_disk["oriented_disk_intersections_by_printed_output_component"]
    core_lk = [lk * sign * first_printed_to_induced[core]
               for lk, sign in zip(raw_core_lk, first_printed_to_induced)]
    upper_lk = [lk * sign for lk, sign in zip(raw_upper_lk, first_printed_to_induced)]
    assert core_lk == [1, 0] and upper_lk == [-1, 1]
    assert upper_lk == upper_disk["oriented_disk_intersections_by_induced_output_component"]
    interstage = inputs["stage_1"]["search"]
    endpoint, = interstage["endpoint_maps"]
    end_slot_and_arrow = endpoint["component_images_and_arrow_multipliers"]
    assert [i for i, _ in end_slot_and_arrow] == [0, 1]
    induced_intermediate = [m * a for m, (_, a) in zip(first_printed_to_induced, end_slot_and_arrow)]
    assert induced_intermediate == interstage["induced_arrows_in_stored_intermediate"] == [-1, 1]
    lower_genealogy = saved["input"]["bands"][1]["witness"][arrow_key]
    assert lower_genealogy == [[0, -1], [0, -1], [1, 1]]
    induced_caps = [induced_intermediate[i] * a for i, a in lower_genealogy]
    assert induced_caps == interstage["induced_arrows_in_stage_2_start"] == [1, 1, 1]
    result = dict(
        packet="SSR-E03j", checkout="2369602547e4", date="2026-11-30",
        software={package: version(package) for package in ("snappy", "spherogram")},
        input_sha256={name: sha256(path.read_bytes()).hexdigest() for name, path in SOURCES.items()},
        slot_names=["U0", "U1", "U2", "lower_saddle"],
        fixed_pure_movie=[dict(move=row["move"], supporting_faces=row["supporting_faces"],
                               live=row["live_components"], capped=row["isolated_components"]) for row in steps],
        pinned_lower_circle=old_lower["disk_section_darts_and_far_ends"],
        initial_chart=MOVIE.diagram(initial),
        first_fixed_move=dict(move=steps[0]["move"], diagram=MOVIE.diagram(first)),
        originally_blocked=dict(step=2, literal_face=steps[1]["supporting_faces"][0], decorated_face=face),
        local_search=dict(maximum_mixed_moves_after_insertion=MAX_MIXED,
                          maximum_inverse_mixed_ii=1, allowed_crossing_labels=sorted(COLLAR_LABELS),
                          branches=local),
        repaired_trace=repaired_trace,
        next_blocked=dict(step=3, literal_face=starts, actual_faces=faces_on(repaired, starts),
                          side_edge_heads=paths,
                          permitted_mixed_triangles=[list(map(dart_id, face))
                              for face in simplify.possible_type_III_moves(repaired)
                              if any(LOWER in c.strand_components for c, _ in face)]),
        disk_tests={name: [cap_disks(diagram, cap) for cap in (0, 1)]
                    for name, diagram in (("initial", initial), ("after_first", first), ("repaired", repaired))},
        remaining_marks=dict(
            upper_saddle_source_section_at_39_crossing_first_saddle=source_upper_edges(
                inputs["belts"], inputs["joint_upper"]),
            raw_gamma_upper_linking_with_intermediate_slots=raw_upper_lk,
            raw_core_linking_with_intermediate_slots=raw_core_lk,
            upper_circle_orientation_darts=upper_disk["red_component_entries"],
            first_printed_to_induced_multipliers=first_printed_to_induced,
            induced_intermediate_relative_to_stored=induced_intermediate,
            induced_caps_relative_to_stage_2_print=induced_caps,
            gamma_upper_linking_with_intermediate_slots=upper_lk,
            core_linking_with_intermediate_slots=core_lk,
            lower_saddle_framing=0,
            core_seifert_framing=3,
            full_lower_interface_chart=None,
            full_six_component_before_after=None,
        ),
    )
    print(json.dumps(result, indent=1))


if __name__ == "__main__":
    main()
