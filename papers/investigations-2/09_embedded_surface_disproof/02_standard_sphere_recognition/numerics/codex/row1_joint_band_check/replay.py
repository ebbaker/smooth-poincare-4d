"""Independent oriented dart replay of the one frozen row-1 joint band."""

from collections import Counter
import hashlib
from importlib.metadata import version
import json
from pathlib import Path

import snappy
from spherogram.links import simplify
from spherogram.links.bands.core import Band, add_one_band
from spherogram.links.links_base import Crossing, CrossingStrand


HERE = Path(__file__).resolve().parent
COLLAR = HERE.parent / "row1_transport/transport.json"
UPPER = HERE.parent / "row1_movie/stage_1.json"
LOWER = HERE.parent / "row1_movie/stage_2.json"
JOINT_DARTS = [(25, 3), (25, 0), (23, 1), (21, 1), (11, 3)]
JOINT_HEIGHTS = [False, True, True]


def port(d):
    return [d.crossing.label, d.strand_index]


def dart(c, i):
    return CrossingStrand(c, i % 4)


def color(d):
    return d.crossing.strand_components[d.strand_index]


def incoming(d):
    return d.strand_index in {i for i, _ in d.crossing.directions}


def along(d):
    return dart(d.crossing, d.strand_index + 2).opposite()


def labels(link):
    return {c.label: c for c in link.crossings}


def diagram(data):
    link = snappy.Link(data["pd"])
    for c, label, sign in zip(link.crossings, data["crossing_labels"], data["crossing_signs"]):
        c.label = label
        assert c.sign == sign
    return link


def retain(link, slots):
    """Contract omitted crossings while preserving the actual old four-dart charts."""
    keep = {
        c: Crossing(c.label) for c in link.crossings
        if set(c.strand_components).issubset(slots)
    }
    for old, new in keep.items():
        new.sign = old.sign
        new.directions = old.directions.copy()
        for i in range(4):
            far = dart(old, i).opposite()
            while far.crossing not in keep:
                far = along(far)
            new.adjacent[i] = (keep[far.crossing], far.strand_index)

    starts = []
    isolated = 0
    for slot in slots:
        start = next((entry for entry in link.link_components[slot]
                      if entry.crossing in keep), None)
        if start:
            starts.append(dart(keep[start.crossing], start.strand_index))
        else:
            isolated += 1
    retained = snappy.Link(list(keep.values()), build=False)
    retained._build_components(starts)
    retained.unlinked_unknot_components = isolated
    retained._check_crossing_orientations()
    assert retained.is_planar()
    return retained


def extend_root_map(source, target, shift):
    """Propagate one cyclic, parity-preserving root assignment along edges."""
    mapping = {source: (target, shift)}
    inverse = {target: source}
    queue = [source]
    for c in queue:
        d, k = mapping[c]
        for i in range(4):
            a, j = c.adjacent[i]
            b, s = d.adjacent[(i + k) % 4]
            r = (s - j) % 4
            if r % 2:
                return None
            if a in mapping:
                if mapping[a] != (b, r):
                    return None
            elif b in inverse:
                return None
            else:
                mapping[a] = (b, r)
                inverse[b] = a
                queue.append(a)
    return mapping


def match(source, target, same_labels=False):
    assert len(source.crossings) == len(target.crossings)
    maps = (
        extend_root_map(source.crossings[0], d, k)
        for d in target.crossings for k in (0, 2)
    )
    result, = [
        m for m in maps if m and len(m) == len(source.crossings)
        and (not same_labels or all(c.label == d.label for c, (d, _) in m.items()))
    ]
    return result


def compare_arrows(source, mapping):
    answer = []
    for component in source.link_components:
        read = set()
        for c, i in component:
            d, r = mapping[c]
            image = dart(d, i + r)
            read.add((color(image), 1 if incoming(image) else -1))
        item, = read
        answer.append(list(item))
    return answer


def printable_map(mapping):
    return [[c.label, d.label, r] for c, (d, r) in sorted(
        mapping.items(), key=lambda item: item[0].label
    )]


def band_face_path(link, parts):
    faces = {corn: i for i, face in enumerate(link.faces()) for corn in face}
    edges = [(faces[s.opposite()], faces[s]) for s in parts]
    assert all(u == v for (_, u), (v, _) in zip(edges, edges[1:]))
    path = [edges[0][0], *[v for _, v in edges]]
    assert len(path) == len(set(path))
    return path


def verify_old_arcs(before, after, cut_darts):
    """Compute rotations, then test every uncut band arc with both endpoint slots."""
    cut = {(s.crossing, s.strand_index)
           for part in cut_darts for s in (part, part.opposite())}
    old = len(before.crossings)
    by = labels(after)
    mapping = {}
    for c in before.crossings:
        d = by[c.label]
        shift, = [
            k for k in (0, 2)
            if all(
                d.adjacent[(i + k) % 4][0].label >= old if (c, i) in cut else
                d.adjacent[(i + k) % 4][0].label == c.adjacent[i][0].label
                for i in range(4)
            )
        ]
        mapping[c] = (d, shift)

    per_component = [set() for _ in after.link_components]
    for c, (d, k) in mapping.items():
        for i, (a, j) in enumerate(c.adjacent):
            if (c, i) not in cut:
                b, r = mapping[a]
                assert d.adjacent[(i + k) % 4] == (b, (j + r) % 4)
        for i, _ in c.directions:
            source = dart(c, i)
            output = dart(d, i + k)
            per_component[color(output)].add((
                color(source), 1 if incoming(output) else -1
            ))
    assert all(len(items) == 1 for items in per_component)
    return mapping, [list(next(iter(items))) for items in per_component]


def mixed_counts(link, a, b, signs=None):
    counts = Counter()
    sign = signs or [1] * len(link.link_components)
    for c in link.crossings:
        if set(c.strand_components) == {a, b}:
            counts[c.sign * sign[a] * sign[b]] += 1
    return dict(counts)


def output_data(link):
    return {
        "pd": link.PD_code(),
        "labels": [c.label for c in link.crossings],
        "signs": [c.sign for c in link.crossings],
        "component_darts": [[port(s) for s in component] for component in link.link_components],
    }


def interstage_step(link, pure_output_mapping, stage):
    backward = {d.label: (c.label, r) for c, (d, r) in pure_output_mapping.items()}
    step = stage["search"]["moves"][0]
    assert step["move"][0] == "RIII"
    requested = []
    for label, i in step["move"][1]:
        c, r = backward[label]
        requested.append([c, (i - r) % 4])
    supporting = [f for f in simplify.possible_type_III_moves(link)
                  if [port(s) for s in f] == requested]
    if not supporting:
        face, = [f for f in link.faces() if requested[0] in [port(s) for s in f]]
        return {"first_move": "blocked on the frozen full diagram",
                "pure_mapped_triangle": requested, "full_face": [port(s) for s in face]}

    # The first move changes only seed crossings. Carry arrows by stable
    # exterior darts, and compare the restricted seed to the saved next state.
    assert len(supporting) == 1
    support = {s.crossing for s in supporting[0]}
    starts = [next(entry for entry in component if entry.crossing not in support)
              for component in link.link_components]
    simplify.reidemeister_III(link, supporting[0])
    for c in link.crossings:
        c._clear()
    link._orient_crossings([(s.crossing, (s.strand_index + 2) % 4) for s in starts])
    link._build_components(starts)
    link._check_crossing_orientations()
    restricted = retain(link, [0, 1])
    next_literal = diagram(step["diagram"])
    new_map = match(restricted, next_literal)
    assert compare_arrows(restricted, new_map) == [[0, 1], [1, 1]]

    # Replay only the specific old RII chosen by the saved second step.
    step2 = stage["search"]["moves"][1]
    assert step2["move"][0] == "RII"
    inv = {d.label: (c.label, r) for c, (d, r) in new_map.items()}
    at = inv[step2["move"][1]][0]
    pair = sorted(inv[c][0] for c in step2["move"][2])
    needed = [[[inv[c][0], (i - inv[c][1]) % 4] for c, i in face]
              for face in step2["supporting_faces"]]
    full = [[port(s) for s in f] for f in link.faces()
            if any(n[0] in [port(s) for s in f] for n in needed)]
    removed, _ = simplify.reidemeister_I_and_II(link, labels(link)[at])
    assert not removed or sorted(c.label for c in removed) == pair
    report = {
        "first_move": "replayed",
        "pure_mapped_triangle": requested,
        "second_move": "replayed" if removed else "blocked on the frozen full diagram",
        "pure_mapped_bigons": needed, "full_faces": full,
    }
    if removed:
        link._build_components([component[0] for component in link.link_components])
        link._check_crossing_orientations()
        twice = retain(link, [0, 1])
        expected = diagram(step2["diagram"])
        two_map = match(twice, expected)
        assert compare_arrows(twice, two_map) == [[0, 1], [1, 1]]
        report["twice_moved_link"] = output_data(link)
        pair_after_moves = retain(link, [1, 2])
        assert pair_after_moves.linking_number() == 0
        assert sorted(mixed_counts(link, 1, 2).items()) == [(-1, 3), (1, 3)]
        assert [(c.label, c.sign) for c in link.crossings
                if set(c.strand_components) == {2}] == [(10, 1), (16, 1), (21, 1)]
        report["cap2_core_after_two_moves"] = output_data(pair_after_moves)
    return report


def main():
    data = [p.read_bytes() for p in (COLLAR, UPPER, LOWER)]
    collar, upper, lower = map(json.loads, data)
    literal = diagram(upper["input"]["source_link"])
    link = snappy.Link(collar["final_joint_PD"])
    assert len(link.crossings) == 32 and len(link.link_components) == 2
    assert link.linking_number() == 1 and collar["framing"] == [0, 3]
    assert [c.sign for c in link.crossings] == collar["states"][-1]["crossing_signs"]
    pure = retain(link, [0])
    pure_map = match(pure, literal)
    assert compare_arrows(pure, pure_map) == [[0, 1]]

    darts = [dart(link.crossings[i], s) for i, s in JOINT_DARTS]
    assert [color(s) for s in darts] == [0, 0, 0, 1, 0]
    path = band_face_path(link, darts)
    assert incoming(darts[0]) == incoming(darts[-1])
    pure_walks = []
    reduced_darts = []
    pure_heights = []
    by_original = {c.label: (d.label, r) for c, (d, r) in pure_map.items()}
    for n, s in enumerate(darts):
        if color(s) != 0:
            continue
        walk = [port(s)]
        while s.crossing.label not in by_original:
            s = along(s)
            walk.append(port(s))
        label, shift = by_original[s.crossing.label]
        reduced_darts.append((label, (s.strand_index + shift) % 4))
        pure_walks.append(walk)
        if 0 < n < len(darts) - 1:
            pure_heights.append(JOINT_HEIGHTS[n - 1])
    expected_band = Band(upper["input"]["bands"][0]["spec"])
    assert reduced_darts == expected_band.cs_along_top
    assert pure_heights == expected_band.arc_is_under

    joint_band = Band(JOINT_DARTS, JOINT_HEIGHTS, 1)
    result = add_one_band(link, joint_band)
    assert len(result.crossings) == 39 and len(result.link_components) == 3
    old_map, output_arrows = verify_old_arcs(link, result, darts)
    assert [original for original, _ in output_arrows] == [0, 0, 1]
    core_before = retain(link, [1])
    core_after = retain(result, [2])
    core_map = match(core_before, core_after, same_labels=True)
    assert compare_arrows(core_before, core_map) == [[0, output_arrows[2][1]]]
    assert all(c.sign == 1 for c in core_before.crossings + core_after.crossings)

    after_forgetting_core = retain(result, [0, 1])
    literal_output = diagram(upper["start"])
    pure_output_map = match(after_forgetting_core, literal_output)
    pure_output_arrows = compare_arrows(after_forgetting_core, pure_output_map)
    assert [slot for slot, _ in pure_output_arrows] == [0, 1]
    literal_output_arrows = [
        m for _, m in upper["input"]["bands"][0]["witness"]
        ["output_component_sources_and_arrow_multipliers"]
    ]
    assert [m * literal_output_arrows[slot] for slot, m in pure_output_arrows] == [
        m for _, m in output_arrows[:2]
    ]
    endpoint_map, = upper["search"]["endpoint_maps"]
    second_saddle_sources = lower["input"]["bands"][1]["witness"][
        "output_component_sources_and_arrow_multipliers"
    ]
    cap2_ancestor, cap2_arrow = second_saddle_sources[2]
    assert cap2_ancestor == 1 and lower["input"]["bands"][1]["witness"]["foot_components"] == [0, 0]
    i, = [i for i, (slot, _) in enumerate(endpoint_map["component_images_and_arrow_multipliers"])
          if slot == cap2_ancestor]
    assert i == 1
    assert lower["search"]["moves"][7]["isolated_components"] == [1, 2]
    assert upper["search"]["induced_arrows_in_stage_2_start"] == [1, 1, 1]
    cap_and_core = retain(result, [1, 2])
    assert len(cap_and_core.crossings) == 12 and cap_and_core.linking_number() == 0
    output_multipliers = [m for _, m in output_arrows]
    cap_to_literal = cap2_arrow * endpoint_map["component_images_and_arrow_multipliers"][1][1] * (
        pure_output_arrows[1][1]
    )
    assert cap_to_literal == output_multipliers[1]
    pair_mixed = mixed_counts(result, 1, 2, output_multipliers)
    assert pair_mixed == {-1: 3, 1: 3}
    baseline = "3d3099cedac41a04c7dbf37a92a7baf257703224"
    print(json.dumps({
        "baseline": baseline,
        "hashes": {p.name: hashlib.sha256(b).hexdigest()
                   for p, b in zip([COLLAR, UPPER, LOWER], data)},
        "software": {"snappy": version("snappy"), "spherogram": version("spherogram")},
        "joint_band": {
            "code": joint_band.compressed_spec(),
            "darts": JOINT_DARTS, "dual_face_path": path,
            "below_then_above_flags": JOINT_HEIGHTS, "half_twist": 1,
            "seed_only_dart_walks": pure_walks, "literal_band_darts": reduced_darts,
            "normalized_seed_to_literal_crossing_map": printable_map(pure_map),
        },
        "joint_output": output_data(result),
        "old_crossings_to_output_slots": printable_map(old_map),
        "output_slots_origins_and_arrow_multipliers": output_arrows,
        "joint_output_to_pure_output_crossing_map": printable_map(pure_output_map),
        "joint_output_to_pure_output_component_arrows": pure_output_arrows,
        "core_self_crossing_labels": [c.label for c in core_after.crossings],
        "core_crossing_map": printable_map(core_map),
        "core_framing": 3,
        "cap2_genealogy": [1, cap2_ancestor, 2],
        "cap2_inner_unlink_step": 8,
        "output_cap2_arrow_to_literal_inner_arrow": cap_to_literal,
        "cap2_and_core": output_data(cap_and_core),
        "cap2_and_core_sign_counts_in_induced_arrows": pair_mixed,
        "cap2_and_core_linking": 0,
        "first_two_interstage_moves": interstage_step(result, pure_output_map, upper),
    }, indent=2))


if __name__ == "__main__":
    main()
