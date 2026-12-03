"""Audit E42's physical lower copy, marked slides, and signed band charts."""

from hashlib import sha256
from itertools import pairwise
import json
from pathlib import Path

from outgoing_material import (
    INPUTS, OUTGOING, SOURCE, audit, check_projection_faces, checked_subdivisions,
    edge, fraction, interval, normalized,
)
from e111_joint_replay import check_chart, pin, remove, rotate, words_from
from e132_portal_replay import canonical_chart, directions, signs_of
from projected_material import JOINT_HASH, old_body_visits, protected_edges, sewing
from three_dots import BASIS, read_chart, readings
from dotted_words import inverse


HERE = Path(__file__).resolve().parent
PARALLEL = ((145, 3), (142, 0))
STATIONARY = ((139, 3), (138, 0))
BASINGS = ((17, 2), (10, 2))
LANES = range(4)
STUBS = ((-4, 0), (-3, 0), (-2, 0), (-1, 0))
AXIS_ROOTS = {1: (19, 2), 2: (29, 2), 3: (4, 2), 4: PARALLEL[0]}
FREEZES = {
    "R": "541f32ad3784c65f53a1b332c4d1c04b8c9e2b1bddab355f4cc4f0b1e5c6e486",
    "U0": "8995a9ba1d6b34d629480e7da98fd63c522402c811deeea2dfa60838c93a31bc",
}


def canonical_digest(chart):
    return sha256(json.dumps(chart, separators=(",", ":")).encode()).hexdigest()


def body_identification(words, signs, marked, e139):
    mates, faces = check_chart(words, signs)
    _, owners = directions(words)
    bodies = old_body_visits(words, marked)
    assert PARALLEL[1] in bodies["parallel"]
    i = bodies["parallel"].index(PARALLEL[1])
    assert rotate(bodies["parallel"][i - 1], 2) == PARALLEL[0]
    copies = {int(label): copied for label, copied in e139["full_lower_copy_map"].items()}
    assert tuple((copies[c], s) for c, s in STATIONARY) == PARALLEL
    for piece, slot in ((PARALLEL, 3), (STATIONARY, 5)):
        a, b = piece
        assert mates[a] == b and owners[a] == owners[b] == slot
    assert frozenset(PARALLEL) not in protected_edges(marked)
    return dict(
        auxiliary_parallel_edge=PARALLEL,
        stationary_lower_counterpart=STATIONARY,
        auxiliary_slot=3,
        stationary_slot=5,
        physical_copy_labels=copies,
        adjacent_faces=[next(face for face in faces if dart in face) for dart in PARALLEL],
        reclosures={key: marked[key] for key in
                    ("original_slide_foot", "auxiliary_parallel_cut", "stationary_lower_foot")},
    )


def marked_reference():
    outgoing = pin(HERE / "outgoing_chart.json", OUTGOING)
    joint = pin(HERE / "projected_joint_freeze.json", JOINT_HASH)
    records = {name: pin(SOURCE / (name + ".json"), digest) for name, digest in INPUTS.items()}
    records["joint"] = joint
    positive, = (item["full_chart"] for item in records["e142_trefoil_gate"]["turns"]
                 if item["core_turn"] == 1)
    old_words, old_signs = read_chart(positive)
    old_mates, _ = check_chart(old_words, old_signs)
    words, signs = read_chart(outgoing["full_chart"])
    mates, _ = check_chart(words, signs)
    cuts = checked_subdivisions(outgoing, old_mates, old_signs, mates)
    marked = records["e144_marked_gate"]
    result = body_identification(words, signs, marked, records["e139_survivor_replay"])
    joint_words, joint_signs = read_chart(joint["full_chart"])
    assert body_identification(joint_words, joint_signs, marked,
                               records["e139_survivor_replay"]) == result
    inherited = audit(outgoing["full_chart"], cuts)
    return outgoing, records, result, inherited


def full_material(chart, parent, cuts, inherited, expected_marks):
    """Check the exact E142 material and raw inverse on a new six-slot chart."""
    words, signs = read_chart(chart)
    mates, faces = check_chart(words, signs)
    assert canonical_digest(canonical_chart(words, signs)) == canonical_digest(chart)
    old_words, old_signs = read_chart(parent["full_chart"])
    old_mates, _ = check_chart(old_words, old_signs)
    fresh = signs.keys() - old_signs.keys()
    assert normalized(remove(words, fresh), old_words) == old_words
    assert {label: signs[label] for label in old_signs} == old_signs
    for dart in BASINGS:
        outgoing_dart = rotate(dart, 2)
        assert mates[outgoing_dart] == old_mates[outgoing_dart]
    result = audit(chart, cuts)
    for name, point in result["material"]["points"].items():
        expected = expected_marks[name]
        if "edge" in point:
            actual_edge = edge(expected["outgoing_edge"])
            assert actual_edge in (point["edge"], point["edge"][::-1])
            parameter = fraction(expected["outgoing_parameter"])
            parameter = parameter if actual_edge == point["edge"] else 1 - parameter
            assert parameter == fraction(point["coordinate"])
        for key in ("origin", "marked_disk_sign"):
            assert point.get(key) == inherited["material"]["points"][name].get(key)
    for key in ("seam_junctions", "old_rails"):
        assert result["material"][key] == inherited["material"][key]
    assert result["inverse"] == inherited["inverse"]
    assert result["linking"] == inherited["linking"]
    assert result["self_writhes"] == inherited["self_writhes"]
    assert len(faces) == len(signs) + 2
    return result


def exact_dotted_word(chart, reference):
    words, signs = read_chart(chart)
    old_words, old_signs = read_chart(reference)
    group, cert, (knot, lower) = readings((words, signs), (0, 1, 2), tuple(BASIS))
    old_group, old_cert, (old_knot, old_lower) = readings(
        (old_words, old_signs), (0, 1, 2), tuple(BASIS)
    )
    assert cert["relations"] == old_cert["relations"]
    assert group["owners"] == old_group["owners"]
    assert knot["word"] == old_knot["word"] and lower["word"] == old_lower["word"]
    printed = pin(HERE / "three_dots.json",
                  "35c2c0e3a0d2238d978b42f91b40c97e42fa55def746e7029c3a1c93d27cd0dd")["words"]
    conjugator = tuple(printed["M"][:32])
    assert knot["word"] == conjugator + (1,) + inverse(conjugator)
    assert lower["word"] == tuple(printed["L"])
    return dict(K_from_70_0=knot["word"], lower_from_141_1=lower["word"],
                conjugator=conjugator, dot_relations=len(cert["relations"]))


def transport(dart, switches):
    return rotate(dart, 1) if dart[0] in switches else dart


def face_of_opening(mates, source):
    a, b, c, d = source
    assert mates[a] == b and mates[c] == d
    mates = mates.copy()
    for stub, end in zip(STUBS, (a, d, c, b), strict=True):
        mates[stub], mates[end] = end, stub
    unused = set(mates)
    face_of = {}
    faces = []
    while unused:
        start = dart = min(unused)
        ring = []
        while dart in unused:
            unused.remove(dart)
            face_of[dart] = len(faces)
            ring.append(dart)
            twin = mates[dart]
            dart = twin if twin in STUBS else rotate(twin, -1)
        assert dart == start
        faces.append(tuple(ring))
    assert tuple(d for d in faces[face_of[STUBS[0]]] if d in STUBS) == STUBS
    return face_of, faces


def contacts_from(record):
    return {tuple(arrival): (row["old_edge"], hi)
            for row in record["edge_subdivisions"]
            for _, hi, (_, arrival) in row["segments"][:-1]}


def rotated_subdivisions(rows, switches):
    return {"edge_subdivisions": [
        dict(old_edge=row["old_edge"],
             segments=[(lo, hi, [transport(tuple(d), switches) for d in piece])
                       for lo, hi, piece in row["segments"]])
        for row in rows
    ]}


def station_geometry(station, parent, child, coordinates, protected):
    """Read four paired tracks from the open faces, chart and exact coordinates."""
    parent_signs = signs_of(parent)
    mates, _ = check_chart(parent, parent_signs)
    local_mates, _ = check_chart(child, signs_of(child))
    incoming, _ = directions(parent)
    source = tuple(map(tuple, station["source_darts"]))
    face_of, faces = face_of_opening(mates, source)
    assert faces[face_of[STUBS[0]]] == tuple(map(tuple, station["opened_face"]))
    assert station["width_lane_order"] == [3, 2, 1, 0]
    assert station["high_chord_height_order"] == "larger step is above smaller step"
    assert station["high_over_parent"]

    walks = words_from(station["walks"])
    rails = words_from(station["rails"])
    opposite = [tuple(rotate(d, 2) for d in reversed(walk)) for walk in walks]
    assert rails == (walks[3] + opposite[0], walks[1] + opposite[2])
    for piece, rail in zip((source[:2], source[2:]), rails, strict=True):
        assert tuple(b for _, b in interval(local_mates, piece, parent_signs)[:-1]) == rail

    chords, cap_pairs = {}, []
    for group in station["projection_faces"]:
        face = group["face"]
        assert faces[face] == tuple(map(tuple, group["face_darts"]))
        for step, lane, start, end, kind in group["chords"]:
            if lane == -1:
                assert kind == "cap pocket"
                cap_pairs.append((face, start[0], end[0]))
            else:
                assert (step, lane) not in chords
                chords[step, lane] = (face, start[0], end[0], kind)
    for lane in LANES:
        chain = [chords[step, lane] for step in range(len(chords) // 4)]
        assert chain[0][1] == STUBS[3 - lane][0]
        assert all(a[2] == b[1] for a, b in pairwise(chain))
        indices = [next(i for i, d in enumerate(walks[lane]) if d[0] == c)
                   for _, _, c, _ in chain]
        assert all(a < b for a, b in pairwise(indices)) and indices[-1] == len(walks[lane]) - 1
    encounters = check_projection_faces(station)
    new_labels = signs_of(child).keys() - parent_signs.keys()
    guide = {d for rail in rails for d in rail}
    assert {d[0] for d in guide} == new_labels
    actual = {d[0]: d for word in child for d in word if d[0] in new_labels and d not in guide}
    assert encounters + len(actual) == len(new_labels)

    step, current = 0, face_of[STUBS[0]]
    footprints, windows, events, gate_rows = [], [], [], []
    for index, gate in enumerate(station["gate_paths"]):
        for portal in map(tuple, gate["portal_darts"]):
            assert face_of[portal] == current
            labels = tuple(chords[step, lane][2] for lane in LANES)
            against = (mates[portal], portal) if portal in incoming else (portal, mates[portal])
            arrival_darts = {b for _, b in interval(local_mates, against, parent_signs)[:-1]}
            positions = []
            for lane, label in enumerate(labels):
                assert chords[step, lane][0] == current and chords[step, lane][3] == "high"
                assert actual[label] in arrival_darts and actual[label][1] % 2 == 0
                edge_root, coordinate = coordinates[actual[label]]
                positions.append((edge(edge_root), fraction(coordinate)))
            root, = {piece for piece, _ in positions}
            assert frozenset(root) not in protected and root != PARALLEL
            t = [p for _, p in positions]
            assert t == sorted(set(t)) or t == sorted(set(t), reverse=True)
            footprints.append((root, min(t), max(t), labels))
            events.append((next(d for d in walks[3] if d[0] == labels[3]), actual[labels[3]], against[0]))
            current = face_of[mates[portal]]
            step += 1

        axis = tuple(gate["axis_parent_dart"])
        other = face_of[mates[axis]]
        assert current == gate["access_face"] == face_of[axis]
        arrivals = {b for _, b in interval(local_mates, (axis, mates[axis]), parent_signs)[:-1]}
        cap = index == len(station["gate_paths"]) - 1
        if cap:
            labels, lanes = zip(*gate["gate_crossings"], strict=True)
            assert tuple(lanes) == tuple(LANES)
            assert [chords[step, lane][2] for lane in LANES] == list(labels)
            assert cap_pairs == [(other, labels[3], labels[0]), (other, labels[1], labels[2])]
            cap_entry = next(d for d in walks[3] if d[0] == labels[3])
            cap_exit = next(d for d in opposite[0] if d[0] == labels[0])
            events.extend((d, actual[d[0]], axis) for d in (cap_entry, cap_exit))
            mouths = (labels[:2], labels[2:])
            step += 1
        else:
            mouths = tuple(tuple(d[0] for d in mouth) for mouth in gate["gate_crossings"])
            labels = mouths[0] + mouths[1]
            for lane in LANES:
                assert (chords[step, lane][0], chords[step, lane][2]) == (current, mouths[0][lane])
                assert (chords[step + 1, lane][0], chords[step + 1, lane][2]) == (other, mouths[1][lane])
                assert chords[step + 1, lane][3] == "gate pocket"
            events.extend((next(d for d in walks[3] if d[0] == c), actual[c], axis)
                          for c in (mouths[0][3], mouths[1][3]))
            step += 2
        start, finish = map(fraction, gate["gate_box"])
        root = AXIS_ROOTS[abs(gate["letter"])]
        for label in labels:
            assert actual[label] in arrivals
            root_edge, parameter = coordinates[actual[label]]
            assert tuple(root_edge[0]) == root and start < fraction(parameter) < finish
        windows.append((root, start, finish))
        gate_rows.append(dict(letter=gate["letter"], axis=axis, mouths=mouths,
                              window=[str(start), str(finish)]))
    assert 4 * step == len(chords)
    return dict(walks=walks, rails=rails, footprints=footprints, events=events,
                windows=windows, gates=gate_rows, encounters=encounters)


def width_certificate(geometries, selected, name, trefoil_edges):
    variant = 1 if name == "R" else 0
    lowered = [row for row in geometries[variant]["footprints"] if set(row[3]) <= selected]
    assert {c for _, _, _, labels in lowered for c in labels} == selected
    assert all(piece in trefoil_edges for piece, *_ in lowered)
    exact_rows = []
    for root, low, high, labels in lowered:
        gaps = []
        if variant == 1:
            for old_root, a, b, _ in geometries[0]["footprints"]:
                if old_root == root:
                    gap = max(low - b, a - high)
                    assert gap > 0
                    gaps.append(gap)
        exact_rows.append(dict(edge=root, labels=labels, interval=[str(low), str(high)],
                               gap_from_earlier_footprint=str(min(gaps)) if gaps else None))
    all_windows = sorted(window for geometry in geometries for window in geometry["windows"])
    for (a, _, b), (c, d, _) in pairwise(all_windows):
        assert a != c or b < d
    return exact_rows


def case_checks(record, key, candidate, common, geometry, positive, inherited, reference):
    expected = {"plus": 1, "minus": -1, "control": 0}[key]
    assert candidate["winding"] == expected
    switches = set(candidate["switches"])
    words, signs = read_chart(candidate["full_chart"])
    assert words == tuple(tuple(transport(d, switches) for d in w) for w in common)
    assert canonical_digest(candidate["full_chart"]) == candidate["full_chart_sha256"]
    old, old_signs = read_chart(positive)
    old_mates, _ = check_chart(old, old_signs)
    mates, _ = check_chart(words, signs)
    subdivisions = rotated_subdivisions(record["edge_subdivisions"], switches)
    cuts = checked_subdivisions(subdivisions, old_mates, old_signs, mates)
    result = full_material(candidate["full_chart"], {"full_chart": positive}, cuts, inherited,
                           candidate["marked_material"])
    assert result["crossings"] + 2 == candidate["face_count"]
    assert result["inverse"]["crossings_restored"] == candidate["raw_crossings"] == 128
    inverse_row = result["inverse"]
    saved_inverse = dict(raw_trefoil_reclosure=inverse_row["trefoil"],
                         parallel_reclosure=inverse_row["parallel"],
                         stationary_lower_foot=inverse_row["stationary_lower_foot"],
                         removed_band_labels=sorted((signs.keys() - old_signs.keys()) | {146, 147, 148, 149}),
                         removed_parallel_labels=inverse_row["auxiliary_copy_labels"],
                         restored_raw_crossings=inverse_row["crossings_restored"])
    assert canonical_digest(saved_inverse) == candidate["inverse_sha256"]
    exact_dotted_word(candidate["full_chart"], reference)

    contacts = contacts_from(record)
    visits = []
    target = 1 if record["projection"] == "R" else 0
    for station, checked in enumerate(geometry):
        events = []
        for visit, parent, parent_start in checked["events"]:
            if transport(visit, switches)[1] % 2 == 0:
                events.append([visit[0], signs[visit[0]], [*contacts[parent], list(parent_start)]])
        assert events == candidate["outward_low_visits"][station], (
            key, station, events, candidate["outward_low_visits"][station]
        )
        assert events[-1][1] == (-1 if station else 1)
        for gate in checked["gates"][:-1]:
            letter = gate["letter"]
            want = expected if letter == 4 else (1 if letter > 0 else -1)
            for lane in LANES:
                hits = [c for mouth in gate["mouths"] for c in [mouth[lane]]
                        for d in checked["walks"][lane]
                        if d[0] == c and transport(d, switches)[1] % 2 == 0]
                orientation = 1 if lane in (1, 3) else -1
                assert [orientation * signs[c] for c in hits] == ([want] if want else [])
        gate_sign = -1 if station else 1
        near, far = checked["gates"][-1]["mouths"]
        reverse_hit, = [d[0] for d in checked["rails"][1] if d[0] in (near[1], far[0])
                        and transport(d, switches)[1] % 2 == 0]
        assert signs[reverse_hit] == -gate_sign
        copy_events = [row for row in events if edge(row[2][0]) == PARALLEL]
        assert [s for _, s, _ in copy_events] == ([expected] if expected and station == target else [])
        visits.append(dict(cap_sign=gate_sign, copy_events=copy_events, parent_underpasses=events))
    return result, visits


def replay(name, freeze_hash, outgoing, records, inherited):
    record = pin(HERE / ("physical_" + name + "_freeze.json"), freeze_hash)
    assert record["projection"] == name
    assert canonical_digest(record["stations"]) == record["common_geometry_sha256"]
    assert record["components"] == ["U0", "U1", "R", "K", "upper", "lower"]
    assert edge(record["parallel"]) == PARALLEL and edge(record["stationary"]) == STATIONARY
    marked = records["e144_marked_gate"]
    assert record["feet"] == [marked[key] for key in
                              ("original_slide_foot", "auxiliary_parallel_cut", "stationary_lower_foot")]
    assert record["framings"] == [3, 0, 0]
    assert record["based_after"] == [[17, 0], [10, 0]]
    positive, = (row["full_chart"] for row in records["e142_trefoil_gate"]["turns"]
                 if row["core_turn"] == 1)
    old, old_signs = read_chart(positive)
    trefoil_body = old_body_visits(old, marked)["m"]
    trefoil_edges = {(rotate(a, 2), b) for a, b in pairwise(trefoil_body)}
    plus_words, _ = read_chart(record["cases"]["plus"]["full_chart"])
    selected = set(record["cases"]["plus"]["switches"])
    common = tuple(tuple(rotate(d, -1) if d[0] in selected else d for d in w) for w in plus_words)
    contacts = contacts_from(record)
    geometry = []
    parent, end = old, max(old_signs)
    protected = protected_edges(marked)
    target = 1 if name == "R" else 0
    for index, (station, previous) in enumerate(zip(record["stations"], outgoing["stations"], strict=True)):
        end += station["station_crossings"]
        child = remove(common, {c for c in signs_of(common) if c > end})
        assert normalized(remove(child, signs_of(child).keys() - signs_of(parent).keys()), parent) == parent
        assert station["source_darts"] == previous["source_darts"]
        assert station["cap_letter"] == previous["cap_letter"]
        expected = previous["whisker"] + ([4] if index == target else [])
        assert station["whisker"] == expected
        assert [p["letter"] for p in station["gate_paths"]] == [*expected, previous["cap_letter"]]
        assert station["gate_paths"][-1]["gate_box"] == previous["gate_paths"][-1]["gate_box"]
        geometry.append(station_geometry(station, parent, child, contacts, protected))
        parent = child
    assert parent == common
    assert len(selected) == 4 * len(record["old_m_boxes"])
    lower_boxes = width_certificate(geometry, selected, name, trefoil_edges)
    assert {edge(box["E142_edge"]) for box in record["old_m_boxes"]} == {
        entry["edge"] for entry in lower_boxes
    }
    winding_gate, = (gate for gate in geometry[target]["gates"][:-1] if gate["letter"] == 4)
    assert winding_gate["axis"] == PARALLEL[0]
    assert winding_gate["window"] == (["5/8", "3/4"] if target else ["1/4", "3/8"])
    first, second = map(set, winding_gate["mouths"])
    assert len(first | second) == 8 and selected.isdisjoint(first | second)
    assert set(record["cases"]["minus"]["switches"]) == selected | first | second
    assert set(record["cases"]["control"]["switches"]) == selected | second
    result, material = {}, None
    for key, candidate in record["cases"].items():
        receipt, visits = case_checks(record, key, candidate, common, geometry, positive, inherited,
                                      outgoing["full_chart"])
        if material is None:
            material = receipt["material"]
        assert material == receipt["material"]
        result[key] = dict(chart_sha256=candidate["full_chart_sha256"], lifted_paths=visits,
                           crossings=receipt["crossings"], faces=receipt["faces"],
                           raw_crossings=receipt["inverse"]["crossings_restored"],
                           self_writhes=receipt["self_writhes"], linking=receipt["linking"])
    return dict(freeze_sha256=freeze_hash, physical_gate=winding_gate,
                lower_boxes=lower_boxes, cases=result, inherited_material=material)


def main():
    outgoing, records, body, inherited = marked_reference()
    results = {name: replay(name, digest, outgoing, records, inherited)
               for name, digest in FREEZES.items()}
    result = dict(task="M2C-E42", baseline="ff9fd00f48dc",
                  archive_inputs=INPUTS, E31=OUTGOING, E38_joint=JOINT_HASH,
                  physical_body=body, cases=results, signed_inverse=inherited["inverse"],
                  signed_sewing=sewing(),
                  dotted_word=exact_dotted_word(outgoing["full_chart"], outgoing["full_chart"]))
    print(json.dumps(result, separators=(",", ":")))


if __name__ == "__main__":
    main()
