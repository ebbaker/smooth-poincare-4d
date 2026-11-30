"""Lift the literal first row-1 saddle on the signed joint collar endpoint."""
from collections import deque
from hashlib import sha256
import importlib.util
from itertools import product
import json
from pathlib import Path

from spherogram import Link
from spherogram.links import simplify
from spherogram.links.bands.core import Band, add_one_band, normalize_crossing_labels
from spherogram.links.links_base import CrossingStrand as Dart


HERE = Path(__file__).resolve().parent


def module(dirname):
    path = HERE.parent / dirname / "replay.py"
    spec = importlib.util.spec_from_file_location(dirname, path)
    result = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(result)
    return result


collar = module("row1_75")
movie = module("row1_movie")


def by_label(link, label):
    return next(c for c in link.crossings if c.label == label)


def collect_face(link, darts):
    wanted = list(map(tuple, darts))
    return next(f for f in link.faces() if [(c.label, i) for c, i in f] == wanted)


def literal_joint():
    joint = Link(collar.read(collar.HERE / "joint_pd.json")["pd"])
    for tri in collar.JOINT_NEAR_PATH:
        collar.perform_three_move(joint, tri)
        joint._rebuild(same_components_and_orientations=True)
    face = collect_face(joint, [(26,0),(0,3),(2,2),(23,0),(3,2)])
    simplify.reverse_type_II(joint, face[1], face[3], 31, 32, rebuild=True)
    for tri in [((2,0),(31,2),(0,1)), ((23,3),(32,2),(0,3)),
                ((3,0),(26,2),(0,1)), ((0,2),(25,0),(3,3))]:
        collar.perform_three_move(joint, tri)
        joint._rebuild(same_components_and_orientations=True)
        assert joint.linking_number() == 1
    c = by_label(joint, 3)
    assert simplify.reidemeister_I(joint, c)[0] == {c}
    joint._rebuild(same_components_and_orientations=True)
    assert joint.is_planar() and joint.linking_number() == 1
    return joint


def segments(dart, retained):
    """Directed joint subedges making up one oriented edge of the projected sublink."""
    yield dart
    arrival = dart.opposite()
    while arrival.crossing not in retained:
        dart = Dart(arrival.crossing, (arrival.strand_index + 2) % 4)
        yield dart
        arrival = dart.opposite()


def projection_maps(target, joint, core):
    """All cyclic, parity-preserving crossing charts after forgetting only core."""
    retained = {c for c in joint.crossings if core not in c.strand_components}
    if len(retained) != len(target.crossings):
        return
    edges = {Dart(c, i): list(segments(Dart(c, i), retained)) for c in retained for i in range(4)}
    root = target.crossings[0]
    for image, rot in product(sorted(retained, key=lambda c: c.label), (0, 2)):
        mapping = {root: (image, rot)}
        queue = deque([root])
        valid = True
        while queue and valid:
            a = queue.popleft()
            b, k = mapping[a]
            for i in range(4):
                n, p = a.adjacent[i]
                m, q = edges[Dart(b, (i + k) % 4)][-1].opposite()
                expected = (m, (q - p) % 4)
                if expected[1] % 2 or (n in mapping and mapping[n] != expected):
                    valid = False
                    break
                if n not in mapping:
                    mapping[n] = expected
                    queue.append(n)
        if valid and len(mapping) == len(retained) == len({c for c, _ in mapping.values()}):
            yield mapping, edges


def dart_id(d):
    return [d.crossing.label, d.strand_index]


def band_lifts(joint, seed, band, core_slot=1):
    (mapping, edges), = projection_maps(seed, joint, core_slot)
    options = []
    for c, i in band.cs_along_top:
        b, k = mapping[seed.crossings[c]]
        options.append(edges[Dart(b, (i + k) % 4)])
    face = {dart: i for i, f in enumerate(joint.faces()) for dart in f}
    options = [set(group) for group in options]
    core_routes = {}
    for d, dest in face.items():
        if d.crossing.strand_components[d.strand_index] == core_slot:
            core_routes.setdefault(face[d.opposite()], []).append(d)
    queue = deque()
    for d in sorted(options[0], key=dart_id):
        queue.append((1, [d], [face[d.opposite()], face[d]], []))
    while queue:
        step, route, path, flags = queue.popleft()
        if step == len(options):
            yield route, path, flags
            continue
        for d in sorted(options[step] | set(core_routes.get(path[-1], [])), key=dart_id):
            if face[d.opposite()] != path[-1] or face[d] in path:
                continue
            advances = d in options[step]
            heights = flags
            if not advances:
                heights = [*flags, True]  # this interior piece of band passes above m
            elif step < len(options) - 1:
                heights = [*flags, band.arc_is_under[step - 1]]
            queue.append((step + advances, [*route, d], [*path, face[d]], heights))


def chart_record(mapping):
    components = {}
    for a, (b, k) in mapping.items():
        for i, _ in a.directions:
            j = (i + k) % 4
            components.setdefault(a.strand_components[i], set()).add(
                (b.strand_components[j], 1 if (j, (j + 2) % 4) in b.directions else -1))
    assert all(len(values) == 1 for values in components.values())
    return dict(crossing_map=sorted([a.label, b.label, k] for a, (b, k) in mapping.items()),
                component_map=[list(next(iter(components[i]))) for i in range(len(components))])


def direct_prefix(reference, joint, core, receipt, record):
    pure_slots = list(range(len(reference.link_components)))
    joint_slots = list(range(len(joint.link_components)))
    for number, row in enumerate(receipt["search"]["moves"], 1):
        operation = row["move"]
        (mapping, edges), = projection_maps(reference, joint, core)
        charts = chart_record(mapping)
        if operation[0] == "RIII":
            requested = []
            for label, slot in operation[1]:
                b, k = mapping[by_label(reference, label)]
                requested.append(Dart(b, (slot + k) % 4))
            candidate = [[d.crossing.label, d.strand_index] for d in requested]
            lifted = ["RIII", candidate]
            legal = tuple(map(tuple, candidate)) in collar.triangle_darts(joint)
        else:
            lifted = [operation[0], mapping[by_label(reference, operation[1])][0].label,
                      sorted(mapping[by_label(reference, i)][0].label for i in operation[2])]
            test = joint.copy()
            eliminated = simplify.reidemeister_I_and_II(test, by_label(test, lifted[1]))[0]
            legal = sorted(c.label for c in eliminated) == lifted[2]
        if not legal:
            supports = []
            for face in row["supporting_faces"]:
                darts = []
                for label, p in face:
                    c, k = mapping[by_label(reference, label)]
                    d = Dart(c, (p + k) % 4)
                    darts.append(dict(start=dart_id(d), subedges=[dart_id(x) for x in edges[d]]))
                supports.append(darts)
            record["first_blocked"] = dict(number=number, pure=operation, mapped=lifted,
                    supports=supports, chart=charts, current_joint=movie.diagram(joint))
            break
        reference, _, _ = movie.apply_move(reference, operation, pure_slots, [])
        joint, _, _ = movie.apply_move(joint, lifted, joint_slots, [])
        (after, _), = projection_maps(reference, joint, core)
        record["interstage"].append(dict(number=number, requested=operation, full=lifted,
                                        endpoint_chart=chart_record(after)))
    return joint


def main():
    joint = literal_joint()
    original_labels = [c.label for c in joint.crossings]
    normalize_crossing_labels(joint)
    _, inputs, bands, outputs = movie.certified_inputs()
    lifts = list(band_lifts(joint, inputs[0], bands[0]))
    choice, face_path, heights = lifts[0]
    band = Band([tuple(dart_id(d)) for d in choice], heights, bands[0].num_twist)
    output = add_one_band(joint, band)
    witness = movie.band_witness(joint, band, output)
    core, = [i for i, (source, _) in enumerate(witness["output_component_sources_and_arrow_multipliers"]) if source == 1]
    (mapping, _), = projection_maps(outputs[0], output, core)
    stage = json.loads((movie.HERE / "stage_1.json").read_bytes())
    assert len(output.crossings) == 39 and output.is_planar()
    assert witness["foot_components"] == [0, 0]
    crossings_hit = [d.crossing.strand_components[d.strand_index] for d in choice]
    assert crossings_hit == [0, 0, 0, 1, 0]
    assert [height for height, component in zip(heights, crossings_hit[1:-1])
            if component == 0] == list(bands[0].arc_is_under)
    disk_pair = output.sublink([1, core])
    assert len(disk_pair.crossings) == 12 and disk_pair.linking_number() == 0
    record = dict(baseline="3d3099cedac4", date="2026-11-30", software=stage["software"],
        original_joint_labels_in_position_order=original_labels,
        complete_simple_face_paths=len(lifts), length_distribution={str(n):sum(len(s)==n for s,_,_ in lifts)
                    for n in sorted({len(s) for s,_,_ in lifts})},
        lifted_band=dict(slots=[dart_id(x) for x in choice], band_over_strand=heights,
            crossed_components=crossings_hit,
            num_twist=band.num_twist, witness=witness), postband=movie.diagram(output),
        chart_to_joint=chart_record(mapping), cap2_pair=movie.diagram(disk_pair),
        raw_linking_matrix=[list(row) for row in output.linking_matrix()], core_slot=core, interstage=[])
    direct_prefix(outputs[0], output, core, stage, record)
    record["input_sha256"] = {p.name: sha256(p.read_bytes()).hexdigest() for p in
                [collar.HERE/'joint_pd.json', collar.HERE/'replay.json', movie.HERE/'stage_1.json',
                 movie.HERE/'stage_2.json', movie.ARCHIVE]}
    print(json.dumps(record, indent=1))


if __name__ == "__main__":
    main()
