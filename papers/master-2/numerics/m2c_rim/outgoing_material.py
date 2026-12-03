"""Compare the frozen outgoing marked material to the signed row-1 sources."""

from collections import defaultdict
from fractions import Fraction
from hashlib import sha256
from itertools import pairwise
import json
from pathlib import Path
import sys


HERE = Path(__file__).resolve().parent
SOURCE = HERE.parents[2] / "investigations-2" / "09_embedded_surface_disproof" / "numerics"
sys.path.insert(0, str(SOURCE))

from e111_joint_replay import check_chart, pin, remove, rotate, words_from
from e123_both_dots import input_chart
from e132_portal_replay import canonical_chart, directions, owner_linking, shift, signs_of
from e148_pair_movie_replay import deletion, endpoint_disk, kept_movie, remove_bigon, triangle


INPUTS = {
    "e139_survivor_replay": "a0abb3425b4fa77eac47984c4b8237ccca4784e2bec238562eb0fe39fa82055f",
    "e142_trefoil_gate": "40ff07ea717fbe3e8df65686ec96927ed512b6c9ce0c54f1a1af3334d37a3027",
    "e144_marked_gate": "87216ba059013e0f9ffabebd3fe4409232e08e526adec4023f3a514f9018f3ee",
    "e145_positive_pair": "cda9656ee20a2c2e4e4508e3e7359357bfe54e1ee3ec767a423b201b206d1bbf",
}
NAMES = ("U0", "U1", "U2", "slide", "gamma_u", "gamma_l")
PRETURN = (((51, 1), (146, 2)), ((147, 2), (70, 0)))
AXIS_STARTS = {1: (19, 2), 2: (29, 2), 3: (4, 2)}
OUTGOING = "8b6776b02aaa265fbe8d9c7842fabd04985274545f9c0d3d1383540418b25a57"
EXACT_BAND = "8a1701c59370eafb9a15e9c3dbafd1a808c344c4548dd504aaf85ccf96049590"


def edge(data):
    return tuple(map(tuple, data))


def fraction(data):
    return Fraction(*data) if isinstance(data, list) else Fraction(data)


def interval(mates, edge, old_labels):
    """Follow a named old edge through inserted visits, in its given direction."""
    start, end = edge
    pieces = [(start, mates[start])]
    while pieces[-1][1] != end:
        visit = pieces[-1][1]
        assert visit[0] not in old_labels, (edge, visit)
        start = rotate(visit, 2)
        assert start != edge[0], edge
        pieces.append((start, mates[start]))
    return tuple(pieces)


def normalized(child, reference):
    return tuple(shift(new, old[0]) for new, old in zip(child, reference, strict=True))


def checked_subdivisions(record, old_mates, old_signs, child_mates):
    cuts = {}
    for row in record["edge_subdivisions"]:
        parent = edge(row["old_edge"])
        assert parent not in cuts and old_mates[parent[0]] == parent[1]
        bounds = [fraction(a) for a, _, _ in row["segments"]] + [Fraction(1)]
        assert bounds[0] == 0 and all(a < b for a, b in pairwise(bounds))
        assert [fraction(b) for _, b, _ in row["segments"]] == bounds[1:]
        daughters = tuple(edge(s) for _, _, s in row["segments"])
        assert len(daughters) > 1 and daughters == interval(child_mates, parent, old_signs)
        cuts[parent] = bounds[1:-1]
    for a, b in old_mates.items():
        assert (child_mates[a] == b) == ((a, b) not in cuts and (b, a) not in cuts)
    return cuts


def check_projection_faces(station):
    """In convex faces, interior chord crossings are exactly alternating endpoint pairs."""
    high_crossings = 0
    for face in station["projection_faces"]:
        slots = {tuple(d): i for i, d in enumerate(face["boundary_slots"])}
        parameters = list(map(fraction, face["parabola_parameters"]))
        assert len(parameters) == len(slots) and all(a < b for a, b in pairwise(parameters))
        chords = [(s, *sorted((slots[tuple(a)], slots[tuple(b)])), role)
                  for s, _, a, b, role in face["chords"]]
        for i, (step, a, b, role) in enumerate(chords):
            for other_step, c, d, other_role in chords[i + 1:]:
                if a < c < b < d or c < a < d < b:
                    assert role == other_role == "high" and step != other_step
                    high_crossings += 1
    return high_crossings


def check_station_geometry(record, old, old_signs, words, signs, cut_parameters):
    factors = pin(HERE / "exact_band.json", EXACT_BAND)["optimal"]["factors"]
    old_mates, _ = check_chart(old, old_signs)
    final_mates, _ = check_chart(words, signs)
    axes = {axis: (start, old_mates[start]) for axis, start in AXIS_STARTS.items()}
    final_intervals = {axis: interval(final_mates, parent, old_signs) for axis, parent in axes.items()}
    axis_boxes = defaultdict(list)
    station_rows = []
    station_parent = old
    for i, (station, factor) in enumerate(zip(record["stations"], factors, strict=True), 1):
        assert station["source_order_along_forward"] == i
        assert station["whisker"] == factor["whisker"] and station["cap_letter"] == factor["meridian"]
        assert station["width_lane_order"] == [3, 2, 1, 0] and station["high_over_parent"]
        assert station["high_chord_height_order"] == "larger step is above smaller step"
        parent_signs = signs_of(station_parent)
        parent_mates, _ = check_chart(station_parent, parent_signs)
        end_label = max(parent_signs) + station["station_crossings"]
        stage = remove(words, {label for label in signs if label > end_label})
        stage_signs = signs_of(stage)
        stage_mates, _ = check_chart(stage, stage_signs)
        stage_labels = stage_signs.keys() - parent_signs.keys()
        assert normalized(remove(stage, stage_labels), station_parent) == station_parent
        sources = [edge(station["source_darts"][:2]), edge(station["source_darts"][2:])]
        if i == 1:
            assert tuple(sources) == PRETURN
        for (a, b), rail in zip(sources, station["rails"], strict=True):
            assert parent_mates[a] == b
            chain = interval(stage_mates, (a, b), parent_signs)
            assert tuple(piece[1] for piece in chain[:-1]) == tuple(map(tuple, rail))
        w0, w1, w2, w3 = words_from(station["walks"])
        assert words_from(station["rails"]) == (w3 + tuple(rotate(d, 2) for d in reversed(w0)),
                                                 w1 + tuple(rotate(d, 2) for d in reversed(w2)))
        high_crossings = check_projection_faces(station)

        # Every portal crossing is over its parent. Gate pockets occupy
        # disjoint windows in the original marked directed axis intervals.
        gate_rows = station["gate_paths"]
        assert [row["letter"] for row in gate_rows] == [*factor["whisker"], factor["meridian"]]
        on_station_rails = {tuple(visit) for rail in station["rails"] for visit in rail}
        axial = set()
        for j, gate in enumerate(gate_rows):
            axis = abs(gate["letter"])
            parent = axes[axis]
            window = tuple(map(fraction, gate["gate_box"]))
            assert 0 < window[0] < window[1] < 1
            axis_boxes[axis].append(window)
            axis_pieces = interval(stage_mates, parent, old_signs)
            assert tuple(gate["axis_parent_dart"]) in {a for a, _ in interval(parent_mates, parent, old_signs)}
            if j == len(gate_rows) - 1:
                labels = {row[0] for row in gate["gate_crossings"]}
                forward = [tuple(d) for d in station["rails"][0] if d[0] in labels]
                under, = [d for d in forward if d[1] % 2 == 0]
                assert signs[under[0]] == (1 if gate["letter"] > 0 else -1)
                c0, c1, c2, c3 = (crossing for crossing, _ in gate["gate_crossings"])
                caps = [(a[0], b[0]) for face in station["projection_faces"]
                        for _, _, a, b, role in face["chords"] if role == "cap pocket"]
                assert caps == [(c3, c0), (c1, c2)]
            else:
                labels = {d[0] for footprint in gate["gate_crossings"] for d in footprint}
            axial.update(labels)
            final_pieces = final_intervals[axis]
            cuts = cut_parameters[parent]
            for label in labels:
                assert sum(b[0] == label for _, b in axis_pieces) == 1
                index, = [k for k, (_, b) in enumerate(final_pieces[:-1]) if b[0] == label]
                assert window[0] < cuts[index] < window[1]
        expected_portal_count = sum(len(gate["portal_darts"]) for gate in gate_rows) * 4
        portals = {label for label in stage_labels - axial
                   if sum((label, slot) in on_station_rails for slot in range(4)) == 1}
        assert len(portals) == expected_portal_count
        assert all(sum((label, slot) in on_station_rails for slot in (1, 3)) == 1 for label in portals)
        assert high_crossings + len(axial) + len(portals) == len(stage_labels)
        station_rows.append(dict(sources=sources, cap_meridian=factor["meridian"],
                                 crossings=len(stage_labels), convex_high_crossings=high_crossings,
                                 high_portal_crossings=len(portals), gate_crossings=len(axial)))
        station_parent = stage
    assert station_parent == words
    for windows in axis_boxes.values():
        assert all(a[1] < b[0] for a, b in pairwise(sorted(windows)))
    return station_rows


def deletion_check(chart, old_chart, stations, control):
    slots = (1, 3, 4, 5)
    assert control["retained_slots_during_retraction"] == list(slots)
    assert control["retraction_order"] == [2, 1]
    words, signs = deletion(chart, slots)
    counts = [len(signs)]
    labels = chart["crossing_labels"]
    intervals = []
    start = len(old_chart["crossing_labels"])
    for station in stations:
        stop = start + station["crossings"]
        intervals.append(set(labels[start:stop]))
        start = stop
    for detour in reversed(intervals):
        words = remove(words, detour)
        signs = {label: sign for label, sign in signs.items() if label not in detour}
        check_chart(words, signs)
        counts.append(len(signs))
    expected, old_signs = deletion(old_chart, slots)
    assert normalized(words, expected) == expected and signs == old_signs
    pair, pair_signs = deletion(canonical_chart(expected, old_signs), (0, 1))
    pair_digest = sha256(json.dumps(canonical_chart(pair, pair_signs), separators=(",", ":")).encode()).hexdigest()
    assert pair_digest == control["e145_initial_chart_sha256"] and len(pair_signs) == control["pair_crossings"]
    return dict(frozen_delete_U0_R_crossings=counts[0], after_second_detour=counts[1],
                after_first_detour=counts[2], after_removing_companions=len(pair_signs))


def transfer_material(mates, words, old_signs, marked, cut_parameters):
    """Verify daughter edges, exact point coordinates and marked rail chains."""
    _, owners = directions(words)

    def pieces_of(parent):
        return interval(mates, parent, old_signs)

    point_rows = {}
    for name, data in marked["marked_material"].items():
        row = {"origin": data["origin"]}
        if "raw_edge" in data:
            parent = edge(data["raw_edge"])
            pieces = pieces_of(parent)
            if parent in cut_parameters:
                cuts = cut_parameters[parent]
            else:
                cuts = [1 - value for value in reversed(cut_parameters.get(parent[::-1], []))]
            bounds = [Fraction(0), *cuts, Fraction(1)]
            assert len(bounds) == len(pieces) + 1, (name, "missing edge cuts", parent)
            assert all(a < b for a, b in pairwise(bounds))
            assert all(NAMES[owners[a]] == NAMES[owners[b]] == data["after_slide_component"]
                       for a, b in pieces)
            parameter = fraction(data["parameter"])
            index, = [i for i, (a, b) in enumerate(pairwise(bounds)) if a < parameter < b]
            a, b = bounds[index:index + 2]
            rescaled = (parameter - a) / (b - a)
            assert a + (b - a) * rescaled == parameter
            assert 1 - b + (b - a) * (1 - rescaled) == 1 - parameter
            row.update(edge=pieces[index], old_edge=parent, coordinate=str(rescaled),
                       inverse_scale_and_shift=[str(b - a), str(a)], owner=data["after_slide_component"])
            if "marked_disk_sign" in data:
                row["marked_disk_sign"] = data["marked_disk_sign"]
        if "seam" in data:
            seam = marked["seams"][data["seam"]]
            slope, shift_ = map(fraction, seam["source_to_seam_affine"])
            t = fraction(data["origin"]["parameter"])
            assert slope * t + shift_ == fraction(data["seam_parameter"])
            row.update(seam=data["seam"], seam_parameter=data["seam_parameter"])
        point_rows[name] = row
    for a, b in (("Pminus", "disk-5"), ("Rminus", "disk-2")):
        assert all(point_rows[a][key] == point_rows[b][key] for key in ("edge", "coordinate"))
    assert len(point_rows) == 21

    seam_rows = {}
    for name, seam in marked["seams"].items():
        lo, hi = map(fraction, seam["closed_interval"])
        forward_scale, forward_shift = map(fraction, seam["source_to_seam_affine"])
        inverse_scale, inverse_shift = map(fraction, seam["seam_to_source_affine"])
        assert [forward_scale * t + forward_shift for t in (lo, hi)] == [0, 1]
        assert (inverse_shift, inverse_scale + inverse_shift) == (lo, hi)
        pure_scale, pure_shift = map(fraction, seam["pure_attachment"]["joint_to_pure_on_foot_affine_scale_and_shift"])
        assert [pure_scale * t + pure_shift for t in (lo, hi)] == list(map(fraction, seam["pure_attachment"]["closed_interval"]))
        seam_rows[name] = {key: pieces_of(edge(seam[key])) for key in ("low_join", "high_join")}

    rail_rows = {}
    for name, rail in marked["old_rails"].items():
        pieces = tuple(piece for source_edge in rail for piece in pieces_of(edge(source_edge)))
        assert all(rotate(a[1], 2) == b[0] for a, b in pairwise(pieces))
        assert all(NAMES[owners[a]] == NAMES[owners[b]] == name for a, b in pieces)
        rail_rows[name] = pieces
    return dict(points=point_rows, seam_junctions=seam_rows, old_rails=rail_rows)


def inverse(words, detached_labels, e139, marked):
    """Close the physical old trefoil and the detached positive lower parallel."""
    cut_m = edge(marked["original_slide_foot"])
    cut_parallel = edge(marked["auxiliary_parallel_cut"])
    stationary = edge(marked["stationary_lower_foot"])
    slide = shift(words[3], cut_m[1])
    end_m = slide.index(rotate(cut_m[0], 2)) + 1
    start_parallel = slide.index(cut_parallel[1])
    end_parallel = slide.index(rotate(cut_parallel[0], 2)) + 1
    assert 0 < end_m < start_parallel < end_parallel < len(slide)
    rail_darts = (*slide[end_m:start_parallel], *slide[end_parallel:])
    assert {label for label, _ in rail_darts} == detached_labels
    components = (*words[:3], slide[:end_m], *words[4:], slide[start_parallel:end_parallel])
    detached = remove(components, detached_labels)
    mates, _ = check_chart(detached, signs_of(detached))
    assert all(mates[a] == b for a, b in (cut_m, cut_parallel, stationary))

    raw_by_name, raw_signs = input_chart()
    raw = words_from(raw_by_name.values())
    copies = {int(label): copied for label, copied in e139["full_lower_copy_map"].items()}
    physical_parallel = tuple((copies[label], slot) for label, slot in shift(raw[5], stationary[1]))
    assert detached[-1] == physical_parallel
    restored = normalized(remove(detached[:-1], set(copies.values())), raw)
    assert restored == raw and signs_of(restored) == raw_signs
    check_chart(restored, raw_signs)
    linking, _ = owner_linking(restored, raw_signs)
    assert linking[3][5] == 0
    return dict(trefoil=cut_m, parallel=cut_parallel, stationary_lower_foot=stationary,
                crossings_restored=len(raw_signs), auxiliary_copy_labels=sorted(copies.values()),
                raw_linking_m_lower=0)


def companion_support(chart, pair, pair_replay):
    """Test the literal E145 face sequence after reinstating old companions."""
    cases = []
    for slots in ((1, 3, 4), (1, 3, 5), (1, 3, 4, 5)):
        words, signs = deletion(chart, slots)
        pure_words, pure_signs = deletion(chart, (1, 3))
        initial_crossings = len(signs)
        linking, _ = owner_linking(words, signs)
        for step, move in enumerate(pair["movie"], 1):
            intended = edge(move["face"])
            _, faces = check_chart(words, signs)
            actual, = [face for face in faces if intended[0] in face]
            if actual != intended:
                _, owners = directions(words)
                extra = sorted({dart[0] for dart in actual} - {dart[0] for dart in intended})
                cases.append(dict(companions=[NAMES[slot] for slot in slots[2:]],
                                  initial_crossings=initial_crossings, first_blocked=step,
                                  intended_face=intended, actual_face=actual,
                                  extra_crossings={c: [NAMES[slots[owners[c, s]]] for s in (0, 1)]
                                                   for c in extra}))
                break
            if move["kind"] == "II":
                words, signs, *_ = remove_bigon(words, signs, intended)
                pure_words, pure_signs, *_ = remove_bigon(pure_words, pure_signs, intended)
            else:
                words, *_ = triangle(words, signs, intended)
                pure_words, *_ = triangle(pure_words, pure_signs, intended)
            assert owner_linking(words, signs)[0] == linking
            pair_words, pair_signs = deletion(canonical_chart(words, signs), (0, 1))
            assert normalized(pair_words, pure_words) == pure_words and pair_signs == pure_signs
            assert len(pair_signs) == pair_replay[step - 1]["crossings_after"]
        else:
            cases.append(dict(companions=[NAMES[slot] for slot in slots[2:]],
                              initial_crossings=initial_crossings, steps_lifted=len(pair_replay)))
    return cases


def audit(chart, cut_parameters):
    records = {name: pin(SOURCE / (name + ".json"), digest) for name, digest in INPUTS.items()}
    e139, e142, marked, pair = records.values()
    positive, = [turn["full_chart"] for turn in e142["turns"] if turn["core_turn"] == 1]
    old = words_from(positive["component_entries_by_live_slot"])
    old_signs = dict(zip(positive["crossing_labels"], positive["crossing_signs"], strict=True))
    words = words_from(chart["component_entries_by_live_slot"])
    signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    mates, face_list = check_chart(words, signs)
    assert len(words) == len(NAMES)
    assert json.loads(json.dumps(canonical_chart(words, signs))) == chart
    fresh = signs.keys() - old_signs.keys()
    assert {label: signs[label] for label in old_signs} == old_signs
    assert normalized(remove(words, fresh), old) == old
    preturn_chains = [interval(mates, parent, old_signs) for parent in PRETURN]
    assert {a[0] for path in preturn_chains for a, _ in path[1:]} == fresh
    linking, writhe = owner_linking(words, signs)
    assert linking == owner_linking(old, old_signs)[0]
    gate_crossings = set(e142["inverse_placement"]["remove_gate_labels_from_full_words"])
    pair_words, pair_signs = deletion(positive, (1, 3))
    assert json.loads(json.dumps(canonical_chart(pair_words, pair_signs))) == pair["initial"]
    endpoint, move_replay = kept_movie(pair_words, pair_signs, pair["movie"])
    assert json.loads(json.dumps(canonical_chart(*endpoint))) == pair["endpoint"]
    return dict(inputs=INPUTS, crossings=len(signs), faces=len(face_list), linking=linking,
                self_writhes=writhe, preturn_daughter_edge_counts=list(map(len, preturn_chains)),
                material=transfer_material(mates, words, old_signs, marked, cut_parameters),
                inverse=inverse(words, fresh | gate_crossings, e139, marked),
                deleted_pair_control=dict(initial_crossings=len(pair_signs), moves=len(move_replay),
                                          end_crossings=len(endpoint[1]),
                                          disk=endpoint_disk(*endpoint, pair["disk"]),
                                          literal_companion_support=companion_support(positive, pair, move_replay)))


def main():
    record = pin(HERE / "outgoing_chart.json", OUTGOING)
    chart = record["full_chart"]
    digest = sha256(json.dumps(chart, separators=(",", ":")).encode()).hexdigest()
    assert digest == record["full_chart_sha256"]
    words = words_from(chart["component_entries_by_live_slot"])
    signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    mates, _ = check_chart(words, signs)
    e142 = pin(SOURCE / "e142_trefoil_gate.json", INPUTS["e142_trefoil_gate"])
    old_chart, = [item["full_chart"] for item in e142["turns"] if item["core_turn"] == 1]
    old = words_from(old_chart["component_entries_by_live_slot"])
    old_signs = signs_of(old)
    old_mates, _ = check_chart(old, old_signs)
    cuts = checked_subdivisions(record, old_mates, old_signs, mates)
    result = audit(chart, cuts)
    received = record["marked_material"]
    for name, row in result["material"]["points"].items():
        if "edge" in row:
            actual = edge(received[name]["outgoing_edge"])
            parameter = fraction(received[name]["outgoing_parameter"])
            assert actual in (row["edge"], row["edge"][::-1])
            assert fraction(row["coordinate"]) == (parameter if actual == row["edge"] else 1 - parameter)
    assert record["framed_attachings"] == {"slide": 3, "gamma_u": 0, "gamma_l": 0}
    assert tuple(map(edge, record["original_rail_edges"])) == PRETURN
    a, b = result["inverse"]["stationary_lower_foot"]
    assert old_mates[a] == mates[a] == b
    stations = check_station_geometry(record, old, old_signs, words, signs, cuts)
    controls = deletion_check(chart, old_chart, stations, record["deleted_pair_control"])
    print(json.dumps(dict(task="M2C-E33", outgoing_receipt_sha256=OUTGOING, chart_sha256=digest,
                          checked_subdivided_old_edges=len(cuts), stations=stations,
                          deletion_check=controls, **result),
                     separators=(",", ":")))


if __name__ == "__main__":
    main()
