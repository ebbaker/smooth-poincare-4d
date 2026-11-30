"""Check a planar disk for the marked post-saddle cap-2/trefoil pair."""
import argparse
from collections import deque
from hashlib import sha256
from importlib.metadata import version
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path
import resource
import sys
import time

from spherogram.links.links_base import CrossingStrand as Dart

HERE = Path(__file__).resolve().parent
SOURCE = HERE.parent / "row1_joint_band/replay.py"
SPEC = spec_from_file_location("row1_joint_band", SOURCE)
first = module_from_spec(SPEC)
SPEC.loader.exec_module(first)

PATH = [
    ["RII", 24, [24, 32]],
    ["RIII", [(3, 2), (0, 2), (34, 3)]],
    ["RIII", [(20, 0), (34, 0), (0, 1)]],
    ["RI", 0, [0]],
]
INPUTS = [
    HERE.parent / "row1_joint_band/receipt.json",
    HERE.parent / "row1_cap2/receipt.json",
    HERE.parent / "row1_cap2_check/receipt.json",
]


def read(path):
    return json.loads(path.read_bytes())


def as_json(data):
    return json.loads(json.dumps(data))


def initial_pair():
    joint = first.literal_joint()
    first.normalize_crossing_labels(joint)
    _, seeds, bands, _ = first.movie.certified_inputs()
    darts, _, heights = next(first.band_lifts(joint, seeds[0], bands[0]))
    band = first.Band([tuple(first.dart_id(d)) for d in darts], heights, bands[0].num_twist)
    output = first.add_one_band(joint, band)
    band_receipt, fox, bracket = map(read, INPUTS)
    assert as_json(first.movie.diagram(output)) == band_receipt["postband"]
    assert band_receipt["core_slot"] == 2
    pair = output.sublink([1, 2])
    assert as_json(first.movie.diagram(pair)) == band_receipt["cap2_pair"]
    assert [c.label for c in pair.crossings] == fox["joint_labels"]
    assert as_json(pair.PD_code()) == fox["pair"]["pd"]
    assert len(pair.crossings) == 12 and pair.linking_number() == 0
    assert fox["pair"]["absolute_determinant"] == bracket["pair"]["absolute_link_determinant"] == 8
    return pair


def disk_sides(pair):
    """Glue projected faces across the core edges only."""
    faces = pair.faces()
    face_id = {dart: i for i, face in enumerate(faces) for dart in face}
    adjacency = [set() for _ in faces]
    for dart, i in face_id.items():
        if dart.crossing.strand_components[dart.strand_index] == 1:
            adjacency[i].add(face_id[dart.opposite()])

    rest = set(range(len(faces)))
    sides = []
    while rest:
        seed = min(rest)
        side = {seed}
        frontier = [seed]
        while frontier:
            current = frontier.pop()
            new = adjacency[current] - side
            side.update(new)
            frontier.extend(sorted(new))
        sides.append(side)
        rest.difference_update(side)

    assert len(sides) == 2
    for dart, i in face_id.items():
        j = face_id[dart.opposite()]
        same_side = (i in sides[0]) == (j in sides[0])
        core_edge = dart.crossing.strand_components[dart.strand_index] == 1
        assert same_side == core_edge
    return faces, face_id, sides


def height(entry):
    core_is_over = entry.is_over_crossing()
    if len(set(entry.crossing.strand_components)) == 1:
        # Place projected core self-crossings below the cap level,
        # preserving their order at each crossing.
        return -1 if core_is_over else -2
    return 1 if core_is_over else -1


def disk_candidate(pair):
    if len(pair.link_components) != 2 or any(set(c.strand_components) == {0} for c in pair.crossings):
        return None
    faces, face_id, sides = disk_sides(pair)
    core_self = [c for c in pair.crossings if set(c.strand_components) == {1}]
    core = pair.link_components[1]
    cap = pair.link_components[0]
    assert all(height(c.entry_points()[1]) > height(c.entry_points()[0]) for c in core_self)

    for side in sides:
        if any(face_id[Dart(c, 0)] in side for c in core_self):
            continue
        inside = [(a, a.next()) for a in core if face_id[a.rotate(2)] in side]
        assert all(a.crossing not in core_self and b.crossing not in core_self for a, b in inside)
        arcs = [dict(start=first.dart_id(a), end=first.dart_id(b),
                     endpoint_heights=[height(a), height(b)],
                     height_direction=(height(b) - height(a)) // 2 if height(a) * height(b) < 0 else 0)
                for a, b in inside]
        intersections = [dict(arc_index=i, height_direction=arc["height_direction"], parameter=[1, 2])
                         for i, arc in enumerate(arcs) if arc["height_direction"]]
        if sorted(x["height_direction"] for x in intersections) != [-1, 1]:
            continue
        boundary_labels = [d.crossing.label for d in cap]
        if len(set(boundary_labels)) != 6:
            continue
        assert sorted(d[0] for arc in arcs for d in (arc["start"], arc["end"])) == sorted(boundary_labels)
        for arc in arcs:
            arc["hexagon_vertex_indices"] = [boundary_labels.index(arc[k][0]) for k in ("start", "end")]
        if not all((i-j) % 6 in (1, 5) for i, j in (a["hexagon_vertex_indices"] for a in arcs)):
            continue
        return dict(
            chosen_face_ids=sorted(side),
            face_cycles=[[first.dart_id(d) for d in row] for row in faces],
            oriented_cap_cycle=[first.dart_id(d) for d in cap],
            core_self_crossings_outside=[c.label for c in core_self],
            oriented_core_height_samples=[dict(dart=first.dart_id(d), height=height(d)) for d in core],
            inside_arcs=arcs, intersections=intersections,
        )
    return None


def diagram_key(link):
    return tuple((c.label, c.sign, tuple((d.label, slot) for d, slot in c.adjacent))
                 for c in link.crossings)


def search(pair):
    # This search looks for a disk side without projected core self-crossings.
    limit = 5000
    start = time.monotonic()
    queue = deque([(pair, [])])
    seen = {diagram_key(pair)}
    expanded = 0
    while queue and time.monotonic() - start < 59:
        rss = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
        rss *= 1 if sys.platform == "darwin" else 1024
        if rss >= 1024**3:
            break
        link, path = queue.popleft()
        expanded += 1
        if disk_candidate(link):
            return path, expanded, len(seen)
        for child, move, live, split in first.movie.successors(link, [0, 1], []):
            if live != [0, 1] or split:
                continue
            key = diagram_key(child)
            if key not in seen and len(seen) < limit:
                seen.add(key)
                queue.append((child, [*path, move]))
    raise RuntimeError(f"No qualifying disk among {expanded} expanded diagrams")


def certificate(pair, path):
    endpoint, states = first.movie.trace(pair, path)
    assert len(endpoint.crossings) == 9 and endpoint.linking_number() == 0
    assert sum(c.sign for c in endpoint.sublink(1).crossings) == 3
    disk = disk_candidate(endpoint)
    assert disk is not None
    return dict(
        date="2026-11-30", prepared_for="Edward B. Baker III", baseline="3d3099cedac4",
        dispatch="gpt-6.2-sol / ultra", exact_server_telemetry="unavailable",
        python=sys.version.split()[0], software={p: version(p) for p in ("snappy", "spherogram")},
        input_sha256={p.parent.name + "/" + p.name: sha256(p.read_bytes()).hexdigest()
                      for p in (SOURCE, *INPUTS)},
        component_order=["cap 2", "core"],
        full_postband_slots=[1, 2],
        initial_pair=first.movie.diagram(pair), move_states=states,
        reduced_pair=first.movie.diagram(endpoint), disk=disk,
        inherited_link_determinant=8, linking_number=0, geometric_intersection_minimum=2,
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--search", action="store_true")
    args = parser.parse_args()
    pair = initial_pair()
    path = PATH
    if args.search:
        path, expanded, admitted = search(pair)
        print(f"Expanded {expanded}, admitted {admitted} diagrams", file=sys.stderr)
        assert path == PATH
    print(json.dumps(certificate(pair, path), indent=1))
