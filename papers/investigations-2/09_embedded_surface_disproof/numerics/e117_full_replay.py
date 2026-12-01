"""Reconstruct the E116 full-link movie and E100's 128-to-114 line."""

from collections import Counter, defaultdict
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent
SSR = "../02_standard_sphere_recognition/numerics/codex"
CHART = f"{SSR}/row1_lower_strip/receipt.json"
MARKS = f"{SSR}/row1_drilled_y_rim/receipt.json"
E116 = "e116_full_disk/witness.json"
E116_RETURN = "e116_full_disk/receipt.json"
E100 = "e100_redraw/receipt.json"
FROZEN = {
    CHART: "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd",
    MARKS: "c467e4128661ab6785af9f215edba493f209699c8231aa60042be0338aeba1fb",
    E116: "e0e32e47fb49a8ace38fd36e4871f6afbbba0e61e4efe481f0059957727e4262",
    E116_RETURN: "cf84260ebef3f9e639983082c8837c26e818dc83b54c4be07fadaad1c5cabeaa",
    E100: "c156b1b98db3b79555adb1810ae37f72542d7e13d4ac38f6c82019ce8cdc8c0a",
}
COMPONENTS = ("U0", "U1", "U2", "m", "gamma_u", "gamma_l")
START, END = (-1, 0), (-2, 0)


def read(file):
    data = (HERE / file).read_bytes()
    assert sha256(data).hexdigest() == FROZEN[file], file
    return json.loads(data)


def rotate(dart, turn=2):
    label, slot = dart
    return (label, (slot + turn) % 4) if label >= 0 else dart


def edges(word):
    return zip(word, word[1:] + word[:1])


def pair(items):
    mates = {}
    for a, b in items:
        assert a not in mates and b not in mates and a != b
        mates[a], mates[b] = b, a
    return mates


def face_regions(mates):
    lead = next(iter(mates))
    visited, queue = {lead}, [lead]
    for d in queue:
        for next_d in (mates[d], rotate(d, 1)):
            if next_d not in visited:
                visited.add(next_d)
                queue.append(next_d)
    assert visited == mates.keys()
    face_of, faces = {}, []
    for d in sorted(mates):
        if d in face_of:
            continue
        face, next_d = [], d
        while next_d not in face_of:
            face.append(next_d)
            face_of[next_d] = len(faces)
            next_d = rotate(mates[next_d], -1)
        assert next_d == d
        faces.append(tuple(face))
    assert len({d[0] for d in mates}) - len(mates) // 2 + len(faces) == 2
    return face_of, faces


class Diagram:
    def __init__(self, words):
        assert len(words) == 6 and all(words)
        self.words = tuple(tuple(map(tuple, word)) for word in words)
        self.mates = pair((rotate(a), b) for word in self.words for a, b in edges(word))
        self.entries = {d: name for name, w in zip(COMPONENTS, self.words) for d in w}
        self.owners = {d: name for a, name in self.entries.items() for d in (a, rotate(a))}
        assert self.owners.keys() == self.mates.keys()
        assert all((d in self.entries) != (rotate(d) in self.entries) for d in self.mates)
        self.signs = {label: -1 if ((label, 0) in self.entries) == ((label, 1) in self.entries) else 1
                      for label, slot in self.mates if slot == 0}
        self.face_of, self.faces = face_regions(self.mates)

    def linking(self):
        sums = Counter()
        for label, sign in self.signs.items():
            a, b = self.owners[label, 0], self.owners[label, 1]
            if a != b:
                sums[a, b] += sign
                sums[b, a] += sign
        assert all(v % 2 == 0 for v in sums.values())
        return [[sums[a, b] // 2 for b in COMPONENTS] for a in COMPONENTS]


def exact_face(diagram, darts):
    result, = [face for face in diagram.faces if set(face) == set(darts)]
    assert len(set(d[0] for d in result)) == len(result) == len(darts)
    return result


def reidemeister(before, darts):
    face = exact_face(before, darts)
    labels = {dart[0] for dart in face}
    mode = len(face)
    ranks = sorted((a[1] % 2) + (before.mates[a][1] % 2) for a in face)
    if mode == 2:
        assert ranks == [0, 2] and sum(before.signs[label] for label in labels) == 0
        return Diagram([tuple(d for d in w if d[0] not in labels) for w in before.words])
    assert mode == 3 and ranks == [0, 1, 2]
    swaps = {}
    for a in face:
        b = before.mates[a]
        tail, head = (a, b) if b in before.entries else (b, a)
        pair_start = rotate(tail)
        assert pair_start in before.entries and head in before.entries
        assert pair_start not in swaps and head not in swaps
        swaps[pair_start], swaps[head] = head, pair_start
    child = Diagram([tuple(swaps.get(d, d) for d in w) for w in before.words])
    assert child.signs == before.signs
    return child


def open_interval(diagram, index, interval):
    raw = diagram.words[index]
    first = raw.index(interval[0])
    sequence = raw[first:] + raw[:first]
    assert sequence[:len(interval)] == interval
    labels = {label for label, _ in interval}
    assert len(interval) == len(labels) and {slot % 2 for _, slot in interval} == {1}
    assert sequence[-1][0] not in labels and sequence[len(interval)][0] not in labels
    words = tuple(tuple(d for d in w if d[0] not in labels)
                  if i != index else tuple(d for d in sequence[len(interval):] if d[0] not in labels)
                  for i, w in enumerate(diagram.words))
    stubs = rotate(words[index][-1]), words[index][0]
    mates = pair([(rotate(a), b) for w in words for a, b in edges(w)
                  if (rotate(a), b) != stubs] + [(stubs[0], START), (stubs[1], END)])
    return words, stubs, mates


def detour(before, index, interval, path):
    words, stubs, cut_mates = open_interval(before, index, interval)
    face_of, _ = face_regions(cut_mates)
    face_track = [face_of[START]]
    departures = {rotate(d) for w in words for d in w}
    added_to_stationary, new = {}, []
    crossed_edges = []
    for label, dart in enumerate(path, start=max(before.signs) + 1):
        mate = cut_mates[dart]
        assert min(dart[0], mate[0]) >= 0 and face_of[dart] == face_track[-1]
        assert face_of[mate] not in face_track
        face_track.append(face_of[mate])
        # Starting from the left of a directed stationary edge enters at over slot 3.
        departure = dart if dart in departures else mate
        arrival = cut_mates[departure]
        assert departure not in added_to_stationary
        added_to_stationary[departure] = label, 0
        new.append((label, 3 if dart == departure else 1))
        crossed_edges.append((departure, arrival))
    assert face_track[-1] == face_of[END]
    inserted_words = []
    for i, word in enumerate(words):
        inserted_word = [entry for d in word for entry in [d] +
                         ([added_to_stationary[rotate(d)]] if rotate(d) in added_to_stationary else [])]
        inserted_words.append(inserted_word + new if i == index else inserted_word)
    child = Diagram(inserted_words)
    assert open_interval(child, index, tuple(new)) == (words, stubs, cut_mates)
    return child, {"fixed_end_darts": stubs, "face_track": face_track,
                   "stationary_edges_crossed_printed": crossed_edges, "new_visits": new}


def jordan_sides(diagram):
    rim = diagram.words[2]
    assert len({d[0] for d in rim}) == len(rim)
    adjacency = defaultdict(set)
    for a, b in diagram.mates.items():
        if diagram.owners[a] != "U2":
            adjacency[diagram.face_of[a]].add(diagram.face_of[b])
    sides = {}
    for side, start in (("left", rotate(rim[0])), ("right", diagram.mates[rotate(rim[0])])):
        queue = [diagram.face_of[start]]
        touched = set(queue)
        for face in queue:
            for neighbor in adjacency[face]:
                if neighbor not in touched:
                    touched.add(neighbor)
                    queue.append(neighbor)
        for face in touched:
            assert face not in sides
            sides[face] = side
    assert len(sides) == len(diagram.faces)
    sides_at_dart = {d: sides[f] for d, f in diagram.face_of.items()}
    assert all(sides_at_dart[rotate(d)] == "left" and
               sides_at_dart[diagram.mates[rotate(d)]] == "right" for d in rim)
    return sides_at_dart, dict(Counter(sides.values()))


def graph_hits(diagram, heat, side):
    sides, face_count = jordan_sides(diagram)
    local = [(component, a, b) for component, w in zip(COMPONENTS, diagram.words)
             for a, b in edges(w) if component != "U2" and sides[rotate(a)] == side]
    height = {tuple(d): z for d, z in heat}
    assert height.keys() == {d for _, a, b in local for d in (a, b)}
    for d, z in height.items():
        label, slot = d
        other = next(q for q in (rotate(d, -1), rotate(d, 1)) if q in diagram.entries)
        other_z = 0 if diagram.entries[other] == "U2" else height[other]
        assert z != other_z and (z > other_z) == bool(slot % 2) and z
    normal = 1 if side == "left" else -1
    hits = []
    for name, start, end in local:
        assert sides[end] == side and diagram.mates[rotate(start)] == end
        a, b = height[start], height[end]
        if a * b < 0:
            hit = Fraction(-a, b - a)
            hits.append((name, rotate(start), end, normal if a < b else -normal, hit))
    return hits, height, sides, face_count


def sheet_reads(diagram, hits):
    levels = {}
    for name, basing in {"U0": 52, "m": 123, "gamma_u": 39, "U2": 2}.items():
        word = diagram.words[COMPONENTS.index(name)]
        i, = [i for i, d in enumerate(word) if d[0] == basing]
        phase = 0
        for label, slot in word[i + 1:] + word[:i + 1]:
            if slot % 2 == 0 and diagram.owners[label, 1] == "U1":
                phase += diagram.signs[label]
            levels[label, slot] = phase
        assert phase == 0
    return [-levels[rotate(start)] for _, start, _, _, _ in hits]


def right_pins(diagram):
    sides, _ = jordan_sides(diagram)
    rim_labels = {d[0] for d in diagram.words[2]}
    result = {}
    for name in ("U0", "m", "gamma_u"):
        cycle = tuple(d for d in diagram.words[COMPONENTS.index(name)] if d[0] in rim_labels)
        result[name] = [(a, a[1] % 2, b, b[1] % 2) for a, b in edges(cycle)
                        if sides[rotate(a)] == "right" and (a[1] - b[1]) % 2]
    assert [len(pins) for pins in result.values()] == [2, 6, 3]
    return result


def audit_e116(original, raw, marks):
    witness, producer = read(E116), read(E116_RETURN)
    bigon, move = witness["moves"]
    intermediate = reidemeister(original, tuple(map(tuple, bigon)))
    removed = set(original.signs) - set(intermediate.signs)
    assert removed == {91, 93}
    assert all(original.owners[l, 0] == "U1" and original.owners[l, 1] == "m" for l in removed)
    assert len(intermediate.signs) == 126
    _, component, interval, path = move
    assert COMPONENTS[component] == "m"
    endpoint, detour_record = detour(intermediate, component, tuple(map(tuple, interval)), tuple(map(tuple, path)))
    assert endpoint.words == tuple(tuple(map(tuple, word)) for word in witness["final_words"])
    assert len(endpoint.signs) == 126 and endpoint.linking() == original.linking()
    assert all(endpoint.mates[tuple(d)] == tuple(e) for d, e in zip(detour_record["fixed_end_darts"],
                                                                   ((142, 1), (146, 1))))
    hits, height, sides, faces = graph_hits(endpoint, witness["height_levels_on_left"], "left")
    assert len(height) == 200
    seen = json.loads(json.dumps([h[:4] for h in hits]))
    assert seen == producer["left_disk"]["signed_hits_departure_to_arrival"]
    assert faces == producer["left_disk"]["faces_by_side"]
    for name in ("U1", "gamma_l"):
        for d in endpoint.words[COMPONENTS.index(name)]:
            assert sides[d] == sides[rotate(d)] == "left" and height[d] < 0
    assert all(original.mates[d] == e for _, d, e, _, _ in hits)
    for label, name in {52: "U0", 2: "U2", 123: "m", 39: "gamma_u"}.items():
        entry, = [d for d in original.words[COMPONENTS.index(name)] if d[0] == label]
        assert entry[1] % 2 == 0
        assert original.mates[rotate(entry)] == intermediate.mates[rotate(entry)] == endpoint.mates[rotate(entry)]
    sheets = sheet_reads(endpoint, hits)
    assert sheets == sheet_reads(original, hits)
    ledger = Counter((name, sheet, sign) for (name, _, _, sign, _), sheet in zip(hits, sheets))
    assert ledger == Counter({
        ("U0", 0, -1): 1, ("U0", 0, 1): 1,
        ("m", -1, -1): 1, ("m", 0, -1): 1, ("m", 0, 1): 1, ("m", 1, 1): 1,
        ("gamma_u", -1, -1): 1, ("gamma_u", -1, 1): 1, ("gamma_u", 0, -1): 1,
    })
    rail_hits = {}
    for name, rail in raw["rails_from_foot1_to_foot2_including_belt_crossings"].items():
        assert len(rail) == 11
        rail = {frozenset(map(tuple, edge)) for edge in rail}
        for pair_of_darts in rail:
            a, b = tuple(pair_of_darts)
            assert original.mates[a] == intermediate.mates[a] == endpoint.mates[a] == b
        rail_hits[name] = [h[1:3] for h in hits if frozenset(h[1:3]) in rail]
    assert rail_hits == {"U0": [h[1:3] for h in hits if h[0] == "U0"], "U1": []}
    for foot in raw["feet"]:
        for junction in foot["junctions"]:
            a, b = map(tuple, junction["edge_from_old_germ"])
            assert endpoint.mates[a] == b and not any({a, b} == {d, e} for _, d, e, _, _ in hits)
    assert producer["seams"] == raw["feet"]
    assert producer["cap_slots"] == raw["cap_slots"]
    assert [x["crossing_free_at_saved_move"] for x in raw["cap_slots"]] == [9, 5, 8]
    assert producer["framed_attaching_curves"] == [["m", 3], ["gamma_u", 0], ["gamma_l", 0]]
    assert producer["handle_counts"] == [1, 3, 3, 0, 1] and producer["closing_4_handle"]
    lineage = marks["band_and_move_reference"]
    assert lineage["bands"] == ["23160407_2_1", "0a05_0_1"]
    assert [band["half_twists"] for band in lineage["band_data"]] == [1, 1]
    assert len(lineage["interstage_moves"]) == 17
    material, incidence = [], []
    for name, mark in marks["physical_marks"].items():
        if "edge" not in mark:
            material.append((name, mark["inverse_seam"], mark["seam_parameter"]))
            continue
        a, b = map(tuple, mark["edge"])
        t = Fraction(*mark["parameter"])
        assert original.mates[a] == b
        if endpoint.mates[a] != b:
            assert name == "disk-1" and (a, b) == ((29, 2), (35, 0))
            assert endpoint.mates[a] == (144, 0) and endpoint.mates[b] == (144, 2)
            a, t = (144, 2), 2 * t - 1
        else:
            assert intermediate.mates[a] == b
        assert endpoint.mates[a] == b and 0 < t < 1
        for _, x, y, sign, u in hits:
            if (a, b, t) in ((x, y, u), (y, x, 1 - u)):
                incidence.append((name, sign))
        material.append((name, (a, b), (t.numerator, t.denominator)))
    assert len(material) == 21
    assert incidence == [("disk-7", -1)]
    return {"initial_RII_components": ["U1", "m"], "detour": detour_record,
            "face_counts": faces, "retained_material": material, "rail_hits": rail_hits,
            "retained_named_site_incidence": incidence,
            "hits": [(*h[:4], (h[4].numerator, h[4].denominator), index)
                     for h, index in zip(hits, sheets)]}


def unordered_edges(mates):
    return {tuple(sorted((d, e))) for d, e in mates.items()}


def audit_e100(original):
    data = read(E100)["cases"]["114_crossing_redraw"]
    chart = original
    orders = []
    for step in data["movie"]["steps"]:
        kind, darts = step["move"]
        old = chart
        chart = reidemeister(old, tuple(map(tuple, darts)))
        assert len(chart.signs) == step["crossings"]
        old_edges, new_edges = unordered_edges(old.mates), unordered_edges(chart.mates)
        recorded_removed = {tuple(map(tuple, edge)) for edge in step["removed_edges"]}
        recorded_inserted = {tuple(map(tuple, edge)) for edge in step["inserted_edges"]}
        assert old_edges - new_edges == recorded_removed and new_edges - old_edges == recorded_inserted
        if kind == "III":
            back = reidemeister(chart, tuple(map(tuple, step["inverse_III_face"])))
            assert back.mates == old.mates and back.entries == old.entries
        assert chart.linking() == original.linking()
        orders.append(len(chart.signs))
    assert len(chart.signs) == 114
    checked = []
    for row in data["graph_families"]:
        if row["feasible"]:
            hits, _, _, _ = graph_hits(chart, row["heights"], row["side"])
            counts = Counter(h[0] for h in hits)
            assert [counts[name] for name in COMPONENTS] == row["counts"]
            checked.append((row["side"], [counts[name] for name in COMPONENTS]))
    return {"crossings_after_moves": orders, "verified_endpoint_graph_witnesses": checked,
            "right_forced_pin_intervals": right_pins(chart)}


def main():
    raw = read(CHART)
    raw_chart = raw["chart_in_raw_slots_and_inherited_printed_arrows"]
    original = Diagram(raw_chart["component_entries_by_live_slot"])
    pd = defaultdict(list)
    for label, darts in zip(raw_chart["crossing_labels"], raw_chart["pd"]):
        for slot, index in enumerate(darts):
            pd[index].append((label, slot))
    assert original.mates == pair(pd.values()) and len(original.mates) == 512
    assert original.signs == dict(zip(raw_chart["crossing_labels"], raw_chart["crossing_signs"]))
    assert original.linking() == raw["raw_printed_linking_matrix"]
    return {"packet": "E117", "baseline": "726be8d23549", "date": "2026-12-01",
            "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
            "actual_serving_model_and_effort": "unavailable", "source_sha256": FROZEN,
            "full_disk": audit_e116(original, raw, read(MARKS)), "E100": audit_e100(original)}


if __name__ == "__main__":
    print(json.dumps(main(), indent=2, sort_keys=True))
