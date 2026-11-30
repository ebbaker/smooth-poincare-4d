"""Check the two literal row-1 ribbon bands and bounded interstage diagrams."""

import argparse
import hashlib
import heapq
from importlib.metadata import version
import itertools
import json
from pathlib import Path
import resource
import sys
import time

import snappy
from spherogram.links import simplify
from spherogram.links.bands.core import Band, add_one_band, normalize_crossing_labels
from spherogram.links.links_base import CrossingStrand


HERE = Path(__file__).resolve().parent
ARCHIVE = HERE.parents[3] / "numerics/codex/census/seed_1.json"
STATE_LIMIT = 4000
WALL_LIMIT = 60
RSS_LIMIT = 2**30


def rss_high_water():
    peak = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    return peak if sys.platform == "darwin" else 1024 * peak


def chart(root, offset, oriented=False):
    """Read all slots of a connected projection with cyclic-order preservation."""
    vertices = [root]
    mapping = {root: (0, offset)}
    code = []
    for crossing in vertices:
        _, shift = mapping[crossing]
        neighbors = []
        for p in range(4):
            adjacent, j = crossing.adjacent[(p + shift) % 4]
            if adjacent not in mapping:
                mapping[adjacent] = (len(vertices), j)
                vertices.append(adjacent)
            k, adjacent_shift = mapping[adjacent]
            neighbors.append((k, (j - adjacent_shift) % 4))
        entries = tuple(sorted((i - shift) % 4 for i, _ in crossing.directions))
        code.append((shift % 2, tuple(neighbors), entries if oriented else ()))
    return tuple(code), [(c, mapping[c][1]) for c in vertices]


def projection_components(link):
    pending = set(link.crossings)
    while pending:
        crossing = min(pending, key=lambda c: c.label)
        _, connected = chart(crossing, 0)
        crossings = {c for c, _ in connected}
        yield crossings
        pending.difference_update(crossings)


def state_key(link):
    parts = [
        min(chart(c, i, oriented=True)[0] for c in part for i in (0, 2))
        for part in projection_components(link)
    ]
    return link.unlinked_unknot_components, tuple(sorted(parts))


def chart_maps(source, target):
    """Map every source crossing and dart to the stored cyclic order."""
    if len(source.crossings) != len(target.crossings):
        return
    src_code, src_chart = chart(source.crossings[0], 0)
    if len(src_chart) != len(source.crossings):
        return
    for c in target.crossings:
        for i in (0, 2):
            tgt_code, tgt_chart = chart(c, i)
            if tgt_code == src_code:
                yield {
                    a: (b, (j - k) % 4)
                    for (a, k), (b, j) in zip(src_chart, tgt_chart)
                }


def transport_report(source, mapping, band=None):
    rotations = [
        [a.label, b.label, shift]
        for a, (b, shift) in sorted(mapping.items(), key=lambda x: x[0].label)
    ]
    arrows = []
    for component in source.link_components:
        image = []
        for a, slot in component:
            b, shift = mapping[a]
            dart = (slot + shift) % 4
            image.append((
                b.strand_components[dart],
                1 if dart in {entry for entry, _ in b.directions} else -1,
            ))
        assert len(set(image)) == 1
        arrows.append(list(image[0]))
    report = {
        "slot_rotations": rotations,
        "component_images_and_arrow_multipliers": arrows,
    }
    if band is not None:
        by_target = {b.label: (a.label, j) for a, (b, j) in mapping.items()}
        lifted_band = []
        for target_label, target_slot in band.cs_along_top:
            a, shift = by_target[target_label]
            lifted_band.append([a, (target_slot - shift) % 4])
        report["band_slotted_path_on_endpoint"] = lifted_band
    return report


def copy_with_splits(link):
    copy = link.copy()
    copy.unlinked_unknot_components = link.unlinked_unknot_components
    return copy


def band_witness(source, band, output):
    """Check the embedded dual path and transport arrows along the old arcs."""
    faces = {s: i for i, face in enumerate(source.faces()) for s in face}
    slots = [CrossingStrand(source.crossings[c], s) for c, s in band.cs_along_top]
    dual_edges = [(faces[s.opposite()], faces[s]) for s in slots]
    assert all(v == a for (_, v), (a, _) in zip(dual_edges, dual_edges[1:]))
    dual_path = [dual_edges[0][0], *(v for _, v in dual_edges)]
    assert len(set(dual_path)) == len(dual_path)
    feet = (slots[0], slots[-1])
    assert feet[0].strand_label() != feet[1].strand_label()
    foot_components = [s.crossing.strand_components[s.strand_index] for s in feet]
    assert foot_components[0] == foot_components[1]
    foot_directions = [s == s.oriented() for s in feet]
    assert band.num_twist % 2 == (foot_directions[0] == foot_directions[1])

    cut = {tuple(s) for d in slots for s in (d, d.opposite())}
    old_count = len(source.crossings)
    old_alignment = {}
    for c in source.crossings:
        d = output.crossings[c.label]
        shift, = [
            k for k in (0, 2)
            if all(
                d.adjacent[(s + k) % 4][0].label >= old_count if (c, s) in cut
                else d.adjacent[(s + k) % 4][0].label == c.adjacent[s][0].label
                for s in range(4)
            )
        ]
        old_alignment[c] = shift

    old_arrow_images = [set() for _ in output.link_components]
    for c, k in old_alignment.items():
        d = output.crossings[c.label]
        for s in range(4):
            if (c, s) not in cut:
                a, j = c.adjacent[s]
                assert d.adjacent[(s + k) % 4] == (
                    output.crossings[a.label], (j + old_alignment[a]) % 4
                )
        for entry, _ in c.directions:
            dart = (entry + k) % 4
            slot = d.strand_components[dart]
            m = 1 if dart in {i for i, _ in d.directions} else -1
            old_arrow_images[slot].add((c.strand_components[entry], m))

    assert all(len(origins) == 1 for origins in old_arrow_images)
    return {
        "dual_face_path": dual_path, "foot_components": foot_components,
        "feet_point_with_link_arrows": foot_directions,
        "old_crossing_rotations": [old_alignment[c] for c in source.crossings],
        "output_component_sources_and_arrow_multipliers": [
            list(next(iter(origins))) for origins in old_arrow_images
        ],
    }


def carry_second_band(endpoint, stored, band, stored_output):
    mapping, = chart_maps(endpoint, stored)
    report = transport_report(endpoint, mapping, band)
    copy = copy_with_splits(endpoint)
    position = {c.label: i for i, c in enumerate(copy.crossings)}
    feet = [(position[c], s) for c, s in report["band_slotted_path_on_endpoint"]]
    normalize_crossing_labels(copy)
    lifted_band = Band(feet, band.arc_is_under, band.num_twist)
    lifted_output = add_one_band(copy, lifted_band)
    correspondence, = chart_maps(lifted_output, stored_output)
    output_map = transport_report(lifted_output, correspondence)
    lifted = band_witness(copy, lifted_band, lifted_output)
    archived = band_witness(stored, band, stored_output)
    middle = report["component_images_and_arrow_multipliers"]
    for i, (j, arrow) in enumerate(output_map["component_images_and_arrow_multipliers"]):
        source, a = lifted["output_component_sources_and_arrow_multipliers"][i]
        destination, b = archived["output_component_sources_and_arrow_multipliers"][j]
        assert middle[source] == [destination, a * arrow * b]
    return {
        "band_on_position_relabelled_endpoint": lifted_band.compressed_spec(),
        "witness": lifted,
        "post_band_map_to_archived_stage_2_start": output_map,
    }


def component_entries(link):
    return [[(c.label, i) for c, i in component] for component in link.link_components]


def diagram(link):
    return {
        "pd": link.PD_code(),
        "crossing_labels": [c.label for c in link.crossings],
        "crossing_signs": [c.sign for c in link.crossings],
        "component_entries_by_live_slot": component_entries(link),
        "isolated_unknots": link.unlinked_unknot_components,
    }


def finish_reduction(link):
    # The crossing directions on surviving darts retain their arrows. Rebuild
    # just the numbering of the still-present components in the original order.
    link._build_components([component[0] for component in link.link_components])
    link._check_crossing_orientations()


def type_three(link, face):
    a, b, c = (s.crossing for s in face)
    i, j, k = (s.strand_index for s in face)
    old_border = [(c, k - 1), (c, k - 2), (a, i - 1),
                  (a, i - 2), (b, j - 1), (b, j - 2)]
    new_border = [(a, i), (b, j + 1), (b, j),
                  (c, k + 1), (c, k), (a, i + 1)]
    transport = {
        (x, s % 4): (y, t % 4)
        for (x, s), (y, t) in zip(old_border, new_border)
    }
    # Pick one old incoming dart per component outside the triangle interior.
    # In each of the six boundary positions the direction follows its arc.
    support = {a, b, c}
    incoming = []
    for component in link.link_components:
        for x, s in component:
            if x not in support:
                incoming.append((x, s))
                break
            if (x, s) in transport:
                incoming.append(transport[x, s])
                break
            outgoing = (s + 2) % 4
            if (x, outgoing) in transport:
                y, t = transport[x, outgoing]
                incoming.append((y, (t + 2) % 4))
                break
        else:
            raise ValueError("component misses the exterior of the RIII disk")

    simplify.reidemeister_III(link, face)
    for crossing in link.crossings:
        crossing._clear()
    link._orient_crossings([(x, (s + 2) % 4) for x, s in incoming])
    link._build_components([CrossingStrand(x, s) for x, s in incoming])
    link._check_crossing_orientations()


def apply_move(link, move, live_ids, split_ids):
    child = copy_with_splits(link)
    crossings = {c.label: c for c in child.crossings}
    if move[0] == "RIII":
        requested = [tuple(s) for s in move[1]]
        possible = simplify.possible_type_III_moves(child)
        face, = [f for f in possible if [(c.label, s) for c, s in f] == requested]
        type_three(child, face)
        removed_ids = []
    else:
        eliminating, _ = simplify.reidemeister_I_and_II(child, crossings[move[1]])
        labels = {c.label for c in eliminating}
        assert sorted(labels) == list(move[2])
        removed_ids = [
            slot for slot, component in zip(live_ids, link.link_components)
            if all(c.label in labels for c, _ in component)
        ]
        finish_reduction(child)
    split_ids = split_ids + removed_ids
    live_ids = [slot for slot in live_ids if slot not in removed_ids]
    assert len(child.link_components) == len(live_ids)
    assert child.unlinked_unknot_components == len(split_ids)
    return child, live_ids, split_ids


def successors(link, live_ids, split_ids):
    for i in range(len(link.crossings)):
        child = copy_with_splits(link)
        original_crossing = child.crossings[i]
        elim, _ = simplify.reidemeister_I_and_II(child, original_crossing)
        if not elim:
            continue
        labels = {c.label for c in elim}
        move = ["RI" if len(labels) == 1 else "RII", original_crossing.label, sorted(labels)]
        removed_ids = [
            slot for slot, component in zip(live_ids, link.link_components)
            if all(c.label in labels for c, _ in component)
        ]
        finish_reduction(child)
        child_live = [slot for slot in live_ids if slot not in removed_ids]
        child_split = split_ids + removed_ids
        assert len(child.link_components) == len(child_live)
        assert child.unlinked_unknot_components == len(child_split)
        yield child, move, child_live, child_split

    for face in simplify.possible_type_III_moves(link):
        move = ["RIII", [(c.label, s) for c, s in face]]
        child, child_live, child_split = apply_move(link, move, live_ids, split_ids)
        yield child, move, child_live, child_split


def trace(start, path):
    """Validate the path afresh by exact recorded choices and component slots."""
    link = start
    live_ids = list(range(len(start.link_components)))
    split_ids = []
    states = []
    for move in path:
        if move[0] == "RIII":
            supporting_faces = [move[1]]
        else:
            eliminated = list(move[2])
            supporting_faces = [
                [(c.label, s) for c, s in face] for face in link.faces()
                if sorted(c.label for c, _ in face) == eliminated
                and (len(eliminated) == 1 or sum(s % 2 for _, s in face) == 1)
            ]
        assert supporting_faces
        link, live_ids, split_ids = apply_move(link, move, live_ids, split_ids)
        assert link.is_planar()
        states.append({
            "move": move, "diagram": diagram(link),
            "supporting_faces": supporting_faces,
            "live_components": live_ids, "isolated_components": split_ids,
        })
    return link, states


def search(start, target, second_band=None):
    start_time = time.monotonic()
    serial = itertools.count()
    queue = []
    seen = set()
    lowest = len(start.crossings)
    visited = 0

    def enqueue(link, path, live_ids, split_ids):
        key = state_key(link)
        if key in seen:
            return
        seen.add(key)
        heapq.heappush(queue, (len(link.crossings), len(path), next(serial),
                               link, path, live_ids, split_ids))

    enqueue(start, [], list(range(len(start.link_components))), [])
    result = {"status": "state space exhausted"}
    while queue:
        if time.monotonic() - start_time >= WALL_LIMIT:
            result = {"status": "wall limit"}
            break
        if rss_high_water() >= RSS_LIMIT:
            result = {"status": "RSS limit"}
            break
        n, _, _, link, path, live_ids, split_ids = heapq.heappop(queue)
        lowest = min(lowest, n)
        visited += 1
        if target is None:
            end = n == 0 and len(split_ids) == 3
        else:
            end = (
                n == len(target.crossings)
                and len(live_ids) == len(target.link_components)
                and len(split_ids) == target.unlinked_unknot_components
                and list(chart_maps(link, target))
            )
        if end:
            checked, states = trace(start, path)
            assert diagram(checked) == diagram(link)
            result = {"status": "replayed", "moves": states, "endpoint": diagram(checked)}
            if target is not None:
                result["endpoint_maps"] = [
                    transport_report(checked, m, second_band)
                    for m in chart_maps(checked, target)
                ]
            break
        if len(seen) == STATE_LIMIT:
            if not queue:
                result = {"status": "state limit"}
            continue
        for child, move, child_live, child_split in successors(link, live_ids, split_ids):
            if target is not None and len(child.crossings) < len(target.crossings):
                continue
            enqueue(child, [*path, move], child_live, child_split)
            if len(seen) == STATE_LIMIT:
                break

    return {
        **result, "expanded": visited, "distinct_states": len(seen),
        "least_crossings_expanded": lowest,
        "wall_seconds": round(time.monotonic() - start_time, 6),
        "process_peak_rss_bytes": rss_high_water(),
    }


def certified_inputs():
    archived = ARCHIVE.read_bytes()
    certificate = json.loads(archived)["seed"]["certificate"]
    installed = snappy.RibbonLinks(num_cusps=1)[1].ribbon_cert
    assert json.loads(json.dumps(installed)) == certificate
    assert certificate[-1] == "unknot"
    links = [snappy.Link(certificate[i]) for i in (0, 2)]
    bands = [Band(certificate[i]) for i in (1, 3)]
    assert [band.compressed_spec() for band in bands] == [certificate[1], certificate[3]]
    band_outputs = [add_one_band(link, band) for link, band in zip(links, bands)]
    assert [len(link.link_components) for link in links] == [1, 2]
    assert [len(link.link_components) for link in band_outputs] == [2, 3]
    assert [len(link.crossings) for link in band_outputs] == [18, 11]
    return {
        "seed_file_sha256": hashlib.sha256(archived).hexdigest(),
        "certificate_sha256": hashlib.sha256(
            json.dumps(certificate, separators=(",", ":")).encode()).hexdigest(),
        "source_link": diagram(links[0]),
        "stored_intermediate": diagram(links[1]),
        "bands": [
            {
                "spec": band.compressed_spec(), "slots": band.cs_along_top,
                "strand_under_band": band.arc_is_under, "half_twists": band.num_twist,
                "witness": band_witness(link, band, output),
            } for link, band, output in zip(links, bands, band_outputs)
        ],
    }, links, bands, band_outputs


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--stage", type=int, choices=(1, 2), required=True)
    parser.add_argument("--receipt", type=Path, help="replay a recorded path without searching")
    args = parser.parse_args()
    inputs, links, bands, band_outputs = certified_inputs()
    start = band_outputs[args.stage - 1]
    if args.receipt:
        receipt = json.loads(args.receipt.read_bytes())
        assert receipt["stage"] == args.stage
        assert receipt["input"]["certificate_sha256"] == inputs["certificate_sha256"]
        result = receipt["search"]
    else:
        result = search(start, links[1] if args.stage == 1 else None, bands[1])

    if result["status"] == "replayed":
        endpoint, states = trace(start, [step["move"] for step in result["moves"]])
        # JSON normalization permits replay of the same tuples from the file.
        replayed = json.loads(json.dumps(states))
        assert json.loads(json.dumps(diagram(endpoint))) == json.loads(json.dumps(result["endpoint"]))
        for observed, saved in zip(replayed, json.loads(json.dumps(result["moves"]))):
            assert saved == {k: observed[k] for k in saved}
        result["moves"] = replayed
        if args.stage == 1:
            endpoint_maps = [transport_report(endpoint, m, bands[1])
                             for m in chart_maps(endpoint, links[1])]
            assert endpoint_maps == result["endpoint_maps"]
            result["carried_second_band"] = carry_second_band(
                endpoint, links[1], bands[1], band_outputs[1]
            )
            first = inputs["bands"][0]["witness"]["output_component_sources_and_arrow_multipliers"]
            second = inputs["bands"][1]["witness"]["output_component_sources_and_arrow_multipliers"]
            maps, = result["endpoint_maps"]
            middle = {
                target_slot: m * first[source_slot][1]
                for source_slot, (target_slot, m) in enumerate(maps["component_images_and_arrow_multipliers"])
            }
            result["induced_arrows_in_stored_intermediate"] = [
                middle[i] for i in range(len(middle))
            ]
            result["induced_arrows_in_stage_2_start"] = [middle[i] * m for i, m in second]
        else:
            assert not endpoint.crossings and endpoint.unlinked_unknot_components == 3
    print(json.dumps({
        "stage": args.stage, "input": inputs,
        "software": {"snappy": version("snappy"), "spherogram": version("spherogram")},
        "limits": {"distinct_states": STATE_LIMIT, "wall_seconds": WALL_LIMIT, "rss_bytes": RSS_LIMIT},
        "start": diagram(start), "search": result,
    }, indent=2))


if __name__ == "__main__":
    main()
