"""Read the B65 gate in the six-component chart and invert the material ledger."""

from collections import Counter
from fractions import Fraction
from hashlib import sha256
from itertools import pairwise, product
import json

from e111_joint_replay import faces, pair_mates, words_from
from e117_full_replay import CHART, COMPONENTS, HERE, MARKS, SSR, Diagram, read, rotate


PINS = {
    "e139_survivor_replay.json": "a0abb3425b4fa77eac47984c4b8237ccca4784e2bec238562eb0fe39fa82055f",
    "e142_trefoil_gate.json": "40ff07ea717fbe3e8df65686ec96927ed512b6c9ce0c54f1a1af3334d37a3027",
    f"{SSR}/row1_movie/stage_1.json": "af35b3abf265d7931dd1b65b21033444e5a32b6dadfd0fbb295d71b5005b726f",
    f"{SSR}/row1_movie/stage_2.json": "dccdff45f69396cf5ff58a24ecf2fc833f83b72af1302b88afe95c354c697a9f",
    f"{SSR}/row1_move17_signed/preparation.json": "17b5f983938251d520562b7cd650d11d680c071ab9719abf8ca4680479e9c13b",
}
GATE = ((112, 1), (135, 0))
JOIN = (((51, 1), (144, 1)), ((143, 2), (70, 0)))
FRESH = tuple(range(146, 150))


def load(path):
    data = (HERE / path).read_bytes()
    assert sha256(data).hexdigest() == PINS[path], path
    return json.loads(data)


def chart(record):
    diagram = Diagram(record["component_entries_by_live_slot"])
    assert diagram.signs == dict(zip(record["crossing_labels"], record["crossing_signs"], strict=True))
    pd_labeled = {(c, j): x for c, row in zip(record["crossing_labels"], record["pd"], strict=True)
                  for j, x in enumerate(row)}
    assert len(set(pd_labeled.values())) * 2 == len(diagram.mates)
    assert all(pd_labeled[a] == pd_labeled[b] for a, b in diagram.mates.items())
    return diagram


def str_fractions(values):
    return [str(v) for v in values]


def checked_edge(diagram, edge):
    a, b = map(tuple, edge)
    assert (diagram.mates[a], diagram.mates[b]) == (b, a)
    return a, b


def same_cycle(a, b):
    return len(a) == len(b) and (not a or (b[0] in a and a[a.index(b[0]):] + a[:a.index(b[0])] == b))


def signed(words):
    entries = {d for w in words for d in w}
    return {c: 1 if ((c, 0) in entries) != ((c, 1) in entries) else -1 for c, s in entries if s % 2 == 0}


def local_swap(words, mates, face):
    entries = {d for w in words for d in w}
    assert sorted(a[1] % 2 + mates[a][1] % 2 for a in face) == [0, 1, 2]
    swap = {}
    for a in face:
        b = mates[a]
        tail, head = (a, b) if b in entries else (b, a)
        incoming = rotate(tail)
        assert incoming in entries and head in entries
        assert incoming not in swap and head not in swap
        swap[incoming], swap[head] = head, incoming
    return tuple(tuple(swap.get(d, d) for d in w) for w in words)


def saved_movie(stage):
    path = f"{SSR}/row1_movie/stage_{stage}.json"
    archive = load(path)
    record = archive["start"]
    live = list(range(len(record["component_entries_by_live_slot"])))
    isolated, moves = [], []
    for i, row in enumerate(archive["search"]["moves"], 1):
        old = words_from(record["component_entries_by_live_slot"])
        mates = pair_mates(old)
        move = row["move"]
        supports = [tuple(map(tuple, f)) for f in row["supporting_faces"]]
        rotation_faces = faces(mates)
        assert all(any(same_cycle(f, s) or same_cycle(f, s[::-1]) for f in rotation_faces) for s in supports)
        if move[0] == "RIII":
            support, = supports
            output = local_swap(old, mates, support)
            inverse_mates = pair_mates(output)
            labels = {c for c, _ in support}
            inverse, = [f for f in faces(inverse_mates) if {c for c, _ in f} == labels
                        and sorted(d[1] % 2 + inverse_mates[d][1] % 2 for d in f) == [0, 1, 2]
                        and local_swap(output, inverse_mates, f) == old]
        else:
            labels = set(move[2])
            assert all({c for c, _ in f} == labels and len(f) == len(labels) for f in supports)
            if move[0] == "RII":
                assert all(sorted(a[1] % 2 + mates[a][1] % 2 for a in f) == [0, 2] for f in supports)
                assert sum(signed(old)[c] for c in labels) == 0
            output = tuple(tuple(d for d in w if d[0] not in labels) for w in old)
            inverse = [(slot, pos, d) for slot, w in zip(live, old, strict=True)
                       for pos, d in enumerate(w) if d[0] in labels]
            restored = {slot: list(word) for slot, word in zip(live, output, strict=True)}
            for slot, pos, dart in inverse:
                restored[slot].insert(pos, dart)
            assert tuple(tuple(restored[slot]) for slot in live) == old
        isolated.extend(slot for slot, w in zip(live, output, strict=True) if not w)
        live = [slot for slot, w in zip(live, output, strict=True) if w]
        assert live == row["live_components"] and isolated == row["isolated_components"]
        record = row["diagram"]
        target = words_from(record["component_entries_by_live_slot"])
        assert all(same_cycle(a, b) for a, b in zip((w for w in output if w), target, strict=True))
        assert signed(output) == dict(zip(record["crossing_labels"], record["crossing_signs"], strict=True))
        moves.append(dict(step=i, move=move, supports=supports, inverse=inverse,
                          crossings=len(signed(output)), isolated_cap_slots=isolated[:]))
    assert record == archive["search"]["endpoint"]
    return archive, moves


def band_trace(source, target, band):
    old = pair_mates(words_from(source["component_entries_by_live_slot"]))
    new = pair_mates(words_from(target["component_entries_by_live_slot"]))
    signs = dict(zip(target["crossing_labels"], target["crossing_signs"], strict=True))
    shifts = dict(zip(source["crossing_labels"], band["witness"]["old_crossing_rotations"], strict=True))
    image = lambda d: rotate(d, shifts[d[0]])
    slots = tuple(map(tuple, band["slots"]))
    cut = {e for a in slots for e in (a, old[a])}
    for a, b in old.items():
        if a not in cut:
            assert new[image(a)] == image(b)

    def strip_path(start):
        edge, out = [], image(start)
        while True:
            incoming = new[out]
            edge.append((out, incoming))
            if incoming[0] in shifts:
                return edge
            out = rotate(incoming)

    through = [(strip_path(a), old[a]) for a in slots[1:-1]]
    assert all(path[-1][1] == image(end) and len(path) == 3 for path, end in through)
    rails = [strip_path(a) for a in (slots[0], old[slots[0]])]
    assert {p[-1][1] for p in rails} == {image(slots[-1]), image(old[slots[-1]])}
    rail_visits = [[b for _, b in path[:-1]] for path in rails]
    spectator_visits = [[b for _, b in path[:-1]] for path, _ in through]
    rail_labels = [{c for c, _ in w} for w in rail_visits]
    twist, = rail_labels[0] & rail_labels[1]
    assert {s % 2 for w in rail_visits for c, s in w if c == twist} == {0, 1}
    assert rail_labels[0] | rail_labels[1] == set(signs) - shifts.keys()
    assert all(all(s % 2 == int(not under) for _, s in w)
               for w, under in zip(spectator_visits, band["strand_under_band"], strict=True))
    assert all(len(labels) == 1 + len(through) for labels in rail_labels)
    return dict(spec=band["spec"], positive_half_twists=band["half_twists"], twist_label=twist,
                printed_twist_sign=signs[twist], rail_edges=rails,
                stationary_edge_subdivisions=[path for path, _ in through])


def signed_endpoint(stage, reference):
    old_words = words_from(stage["search"]["endpoint"]["component_entries_by_live_slot"])
    stored_words = words_from(stage["input"]["stored_intermediate"]["component_entries_by_live_slot"])
    old_mates, stored_mates = pair_mates(old_words), pair_mates(stored_words)
    mapping = {a: (target, (a[1] + turn) % 4)
               for source, target, turn in reference["slot_rotations"] for a in old_mates if a[0] == source}
    assert len(mapping) == len(set(mapping.values())) == 40
    assert all(stored_mates[mapping[a]] == mapping[b] for a, b in old_mates.items())
    for word, (component, multiplier) in zip(old_words, reference["component_images_and_arrow_multipliers"], strict=True):
        forward = tuple(mapping[a] for a in word)
        if multiplier == -1:
            forward = tuple(rotate(a) for a in forward[::-1])
        assert same_cycle(forward, stored_words[component])
    assert [mapping[tuple(d)] for d in reference["band_slotted_path_on_endpoint"]] == [(1, 1), (2, 2)]


def materials(raw, source, full, rim, preparation):
    records = {p["name"]: p for p in raw["material"]}
    initial = {p["mark"]: p for p in preparation["endpoint"]["marks"]}
    assert len(records) == len(initial) == 21 and records.keys() == initial.keys() == rim["physical_marks"].keys()
    output = {}
    for name, p in records.items():
        reference = rim["physical_marks"][name]
        old = initial[name]
        record = {"origin": {"component": old["component"], "edge": [old["dart_raw"], old["mate_raw"]],
                             "parameter": old["fraction_from_dart_to_mate"]}}
        edge = p.get("edge", p.get("edge_from_old_germ"))
        if edge is not None:
            a, b = checked_edge(source, edge)
            checked_edge(full, edge)
            parameter = p.get("fraction_from_first_dart", p.get("fraction"))
            assert edge == reference["edge"] and parameter == reference["parameter"]
            assert p["output_component"] == source.owners[a] == reference["component"]
            assert full.owners[a] == source.owners[a]  # owner's index 3 now names the slide
            record.update(raw_edge=edge, printed_raw_component=source.owners[a],
                          after_slide_component="slide" if source.owners[a] == "m" else source.owners[a],
                          parameter=parameter, reverse_parameter=str(1 - Fraction(*parameter)))
            if "inherited_disk_intersection_sign" in p:
                record["marked_disk_sign"] = p["inherited_disk_intersection_sign"]
        if "seam" in p:
            assert (p["seam"], p["seam_fraction"]) == (reference["inverse_seam"], reference["seam_parameter"])
            foot = rim["physical_seams"][p["seam"]]
            assert record["origin"]["edge"] == foot["original_edge"]
            assert record["origin"]["parameter"] == (foot["closed_interval"][1] if name == "Lminus"
                                                        else foot["original_center"])
            record.update(seam=p["seam"], seam_parameter=p["seam_fraction"])
        else:
            assert record["origin"]["edge"] == edge and record["origin"]["parameter"] == parameter
        output[name] = record
    assert output["Pminus"]["raw_edge"] == output["disk-5"]["raw_edge"]
    assert output["Rminus"]["raw_edge"] == output["disk-2"]["raw_edge"]
    assert all(output[a]["parameter"] == output[b]["parameter"] for a, b in (("Pminus", "disk-5"), ("Rminus", "disk-2")))
    for name, foot in rim["physical_seams"].items():
        spec, = [p for p in raw["feet"] if p["foot"] == name]
        assert (spec["input_edge"], spec["input_closed_interval"]) == (foot["original_edge"], foot["closed_interval"])
        prep_foot, = preparation["endpoint"]["attaching_intervals"][name]["raw"]
        assert (prep_foot["directed_joint_edge"], prep_foot["closed_joint_interval"]) == (
            foot["original_edge"], foot["closed_interval"])
        assert {tuple(map(tuple, p["edge_from_old_germ"])) for p in spec["junctions"]} == {
            tuple(map(tuple, foot[k])) for k in ("low_join", "high_join")}
        for joint in ("low_join", "high_join"):
            checked_edge(full, foot[joint])
        lo, hi = (Fraction(*t) for t in foot["closed_interval"])
        center = Fraction(*foot["original_center"])
        assert (center - lo) / (hi - lo) == Fraction(1, 2)
        foot["source_to_seam_affine"] = str_fractions((1 / (hi - lo), -lo / (hi - lo)))
        foot["seam_to_source_affine"] = str_fractions((hi - lo, lo))
        foot["pure_attachment"] = spec["pure_attachment"]
    return output


def old_rails(raw, source, full):
    rails, splits = {}, []
    for component, edges in raw["rails_from_foot1_to_foot2_including_belt_crossings"].items():
        rail = []
        for edge in edges:
            a, b = checked_edge(source, edge)
            assert source.owners[a] == component
            if full.mates[a] == b:
                rail.append(edge)
                continue
            cut = full.mates[a]
            continuation = rotate(cut)
            assert cut[0] in range(142, 146) and full.mates[continuation] == b
            pieces = [(a, cut), (continuation, b)]
            rail.extend(pieces)
            # The copies have no specified scalar on these old edges. This audit chooses 1/3.
            splits.append(dict(component=component, old=edge, pieces=pieces, chosen_cut="1/3",
                               source_to_piece_affine=[["3", "0"], ["3/2", "-1/2"]],
                               piece_to_source_affine=[["1/3", "0"], ["2/3", "1/3"]]))
        assert all(rotate(a[1]) == tuple(b[0]) for a, b in pairwise(rail))
        assert all(full.owners[tuple(a)] == component for a, _ in rail)
        rails[component] = rail
    assert len(splits) == 4
    return rails, splits


def insert_gate(full, first_under):
    axis = {k: (k, int((k < 148) == first_under)) for k in FRESH}
    trials = []
    for rotations in product((0, 2), repeat=4):
        rails = {k: (k, 1 - axis[k][1] + t) for k, t in zip(FRESH, rotations, strict=True)}
        added = {(112, 3): tuple(axis.values()), (51, 3): (rails[146], rails[149]),
                 (143, 0): (rails[148], rails[147])}
        words = tuple(tuple(v for d in word for v in (d, *added.get(d, ()))) for word in full.words)
        try:
            child = Diagram(words)
        except AssertionError:
            continue
        trials.append((child, added))
    (child, added), = trials
    assert tuple(tuple(d for d in w if d[0] not in FRESH) for w in child.words) == full.words
    assert child.linking() == full.linking()
    signs = [child.signs[c] for c in FRESH]
    assert signs == ([1, -1, -1, 1] if first_under else [-1, 1, 1, -1])
    assert sum(signs) == 0
    return child, added, signs


def main():
    raw, rim = read(CHART), read(MARKS)
    prep = load(f"{SSR}/row1_move17_signed/preparation.json")
    source = chart(raw["chart_in_raw_slots_and_inherited_printed_arrows"])
    parent = load("e139_survivor_replay.json")
    builder = load("e142_trefoil_gate.json")
    full = chart(parent["full_slide"])
    face = lambda diagram, dart: diagram.faces[diagram.face_of[dart]]
    assert face(source, GATE[1]) == words_from((parent["face"],))[0]
    assert face(full, GATE[0]) == face(source, GATE[0])
    for d in JOIN + (GATE,):
        checked_edge(full, d)
    exposed = face(full, GATE[1])
    assert exposed == face(full, JOIN[0][0])
    assert all(face(full, dart) != exposed for dart in (*JOIN[1], (140, 2), GATE[0]))
    assert face(full, JOIN[0][1]) == face(full, JOIN[1][1]) == face(full, (140, 2))
    stationary_foot = checked_edge(full, ((140, 2), (141, 1)))
    checked_edge(source, stationary_foot)
    old_foot = checked_edge(source, ((51, 1), (70, 0)))
    closed_foot = ((143, 2), (144, 1))
    restored = tuple(tuple(d for d in w if d[0] < 142) for w in full.words)
    assert all(same_cycle(a, b) for a, b in zip(restored, source.words, strict=True))
    restored = Diagram(restored)
    checked_edge(restored, old_foot)
    checked_edge(restored, stationary_foot)

    marks = materials(raw, source, full, rim, prep)
    rails, rail_splits = old_rails(raw, source, full)
    stage_1, interstage = saved_movie(1)
    stage_2, caps = saved_movie(2)
    band_ref = rim["band_and_move_reference"]
    assert stage_1["input"]["bands"] == stage_2["input"]["bands"] == band_ref["band_data"]
    assert [b["half_twists"] for b in band_ref["band_data"]] == [1, 1]
    assert raw["twist"]["half_twists"] == 1 and raw["twist"]["label"] == 137
    assert [p["move"] for p in interstage] == band_ref["interstage_moves"]
    assert Counter(p["move"][0] for p in interstage) == {"RIII": 12, "RII": 3, "RI": 2}
    assert stage_1["search"]["endpoint_maps"] == [band_ref["signed_endpoint_map"]]
    signed_endpoint(stage_1, band_ref["signed_endpoint_map"])
    band_movements = [band_trace(stage["input"][input_name], stage["start"], band)
                      for stage, input_name, band in zip((stage_1, stage_2), ("source_link", "stored_intermediate"),
                                                        band_ref["band_data"], strict=True)]
    assert prep["endpoint"]["checked_darts"] == 436 and prep["endpoint"]["checked_pure_darts"] == 40
    closures = [[c["step"], c["isolated_cap_slots"]] for c in caps if c["step"] in (5, 8, 9)]
    assert closures == band_ref["terminal_stage_2_cap_closures"]
    assert [p["component"] for p in sorted(raw["cap_slots"], key=lambda p: p["crossing_free_at_saved_move"])] == ["U1", "U2", "U0"]
    assert source.linking() == raw["raw_printed_linking_matrix"] and full.linking()[3][:3] == [0, 1, 0]

    last = raw["fourteen_actual_rail_crossings"][-1]
    assert last["from_to_raw"] == [[112, 1], [28, 1]] and last["over_crossing_labels"] == [135, 136]
    assert last["along_edge_fractions"] == [[1, 3], [2, 3]]
    lo, hi = (Fraction(*t) for t in builder["gate_window"])
    cuts = [lo + u * (hi - lo) for u in (Fraction(29, 120), Fraction(31, 120), Fraction(89, 120), Fraction(91, 120))]
    assert cuts == [Fraction(*t) for t in builder["axis_fractions"]]
    assert cuts[0] > Fraction(1, 3) and cuts[-1] < Fraction(3, 4)
    turns = []
    for first_under in (True, False):
        child, added, signs = insert_gate(full, first_under)
        supplied, = [t for t in builder["turns"] if t["core_turn"] == (1 if first_under else -1)]
        supplied_chart = chart(supplied["full_chart"])
        assert supplied_chart.words == child.words and supplied_chart.signs == child.signs
        assert len(child.faces) == supplied["faces"] == 138
        for data in marks.values():
            if "raw_edge" in data:
                checked_edge(child, data["raw_edge"])
        for rail in rails.values():
            for edge in rail:
                checked_edge(child, edge)
        endpoints = (GATE[0], *(rotate(a) for a in added[112, 3]))
        ends = (*added[112, 3], GATE[1])
        pieces = [checked_edge(child, edge) for edge in zip(endpoints, ends, strict=True)]
        subdivisions = []
        for edge, (a, b) in zip(pieces, pairwise([0, *cuts, 1]), strict=True):
            subdivisions.append(dict(edge=edge, gate_interval=str_fractions((a, b)),
                                     prestrip_interval=str_fractions((Fraction(a) / 3, Fraction(b) / 3)),
                                     inverse_gate_affine=str_fractions((b - a, a))))
        turns.append(dict(outgoing_rail_under_sign=1 if first_under else -1,
                          axis=added[112, 3], forward_rail=added[51, 3], return_rail=added[143, 0],
                          crossing_signs=signs, faces=len(child.faces), subdivisions=subdivisions,
                          dot_incidences=child.linking()[3][:3]))

    print(json.dumps(dict(inputs={**PINS, **raw_pins()}, raw_crossings=len(source.signs),
                          full_slide_crossings=len(full.signs), marked_material=marks,
                          seams=rim["physical_seams"], old_rails=rails, old_rail_splits=rail_splits,
                          prestrip_axis_edge=last["from_to_raw"], axes_on_prestrip_edge=["0", "1/3"],
                          chosen_gate_support=str_fractions((lo, hi)),
                          reverse_support=str_fractions((1 - hi, 1 - lo)),
                          original_face=face(source, GATE[1]), exposed_face=exposed,
                          opposite_gate_face=face(full, GATE[0]),
                          return_rail_faces=[face(full, d) for d in JOIN[1]],
                          original_slide_foot=old_foot, stationary_lower_foot=stationary_foot,
                          auxiliary_parallel_cut=closed_foot, joining_rails=JOIN, turns=turns,
                          bands=band_ref["band_data"], pure_band_rail_movements=band_movements,
                          physical_lower_half_twist=raw["twist"],
                          interstage_moves=interstage, signed_endpoint_map=band_ref["signed_endpoint_map"],
                          cap_moves=caps, cap_slots=raw["cap_slots"], inventory=rim["handle_inventory"]),
                     separators=(",", ":")))


def raw_pins():
    return {path: sha256((HERE / path).read_bytes()).hexdigest() for path in (CHART, MARKS)}


if __name__ == "__main__":
    main()
