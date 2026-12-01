"""Independent integer replay of the signed E106 five-component movie."""

from collections import Counter
from hashlib import sha256
import json
from pathlib import Path

BASE = Path(__file__).resolve().parents[1]
SOURCE = BASE / "02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json"
WITNESS = BASE / "numerics/e106_joint_redraw/witness.json"
RECEIPT = BASE / "numerics/e106_joint_redraw/receipt.json"
NAMES = ("U0", "U1", "R", "m", "gamma_u", "gamma_l")
HEAD, TAIL = (-1, 0), (-2, 0)
ENDS = {HEAD, TAIL}


def pin(path, digest):
    data = path.read_bytes()
    assert sha256(data).hexdigest() == digest
    return json.loads(data)


def rotate(dart, turn):
    return dart[0], (dart[1] + turn) % 4


def after(word):
    return word[1:] + word[:1]


def words_from(data):
    return tuple(tuple(map(tuple, word)) for word in data)


def pair_mates(words, opening=None):
    edges = [(rotate(a, 2), b) for word in words for a, b in zip(word, after(word))]
    if opening:
        a, b = opening
        edges.remove(opening)
        edges.extend(((a, HEAD), (TAIL, b)))
    mates = dict(edges + [(b, a) for a, b in edges])
    assert len(mates) == 2 * len(edges)
    return mates


def faces(mates):
    unused = set(mates)
    result = []
    while unused:
        start = dart = min(unused)
        face = []
        while dart in unused:
            unused.remove(dart)
            face.append(dart)
            neighbor = mates[dart]
            dart = neighbor if neighbor in ENDS else rotate(neighbor, -1)
        assert dart == start
        result.append(tuple(face))
    return result


def check_chart(words, signs, opening=None):
    mates = pair_mates(words, opening)
    inward = {dart for word in words for dart in word}
    expected = {(label, slot) for label in signs for slot in range(4)}
    expected |= ENDS if opening else set()
    assert set(mates) == expected
    assert len(inward) == 2 * len(signs)
    assert inward.isdisjoint({rotate(dart, 2) for dart in inward})
    for label, sign in signs.items():
        under, = [slot for slot in (0, 2) if (label, slot) in inward]
        over, = [slot for slot in (1, 3) if (label, slot) in inward]
        assert sign == (1 if (over - under) % 4 == 3 else -1)
    reached = set()
    todo = [min(mates)]
    while todo:
        dart = todo.pop()
        if dart not in reached:
            reached.add(dart)
            todo.append(mates[dart])
            if dart not in ENDS:
                todo.append(rotate(dart, 1))
    assert reached == expected
    boundary = faces(mates)
    assert len(boundary) == len(signs) + (1 if opening else 2)
    return mates, boundary


def remove(words, labels):
    return tuple(tuple(d for d in word if d[0] not in labels) for word in words)


def open_interval(words, slot, interval):
    original = words[slot]
    start = original.index(interval[0])
    cycle = original[start:] + original[:start]
    assert cycle[:len(interval)] == interval
    labels = {d[0] for d in interval}
    assert len(labels) == len(interval)
    work = list(remove(words, labels))
    work[slot] = tuple(d for d in cycle[len(interval):] if d[0] not in labels)
    assert all(w for w, old in zip(work, words) if old)
    first, last = work[slot][0], work[slot][-1]
    return tuple(work), (rotate(last, 2), first)


def signed_detour(words, signs, slot, interval, gates, record):
    parity, = {d[1] % 2 for d in interval}
    cut, opening = open_interval(words, slot, interval)
    remaining_signs = {l: s for l, s in signs.items() if l not in {d[0] for d in interval}}
    mates, boundary = check_chart(cut, remaining_signs, opening)
    face_number = {d: i for i, face in enumerate(boundary) for d in face}
    assert tuple(map(tuple, record["fixed_ends"])) == opening
    assert record["component"] == NAMES[slot]
    assert record["level"] == ("over" if parity else "under")
    assert tuple(map(tuple, record["inverse_restores_old_interval"])) == interval
    assert tuple(map(tuple, record["dual_path"])) == gates
    route = [face_number[HEAD]]
    outgoing = {rotate(d, 2) for word in cut for d in word}
    visits = dict()
    new_interval = tuple(map(tuple, record["new_interval"]))
    assert [d[0] for d in new_interval] == list(range(max(signs) + 1, max(signs) + 1 + len(gates)))
    new_crossings = []
    for gate, (label, moving_slot) in zip(gates, new_interval, strict=True):
        opposite = mates[gate]
        assert {gate, opposite}.isdisjoint(ENDS)
        assert face_number[gate] == route[-1]
        route.append(face_number[opposite])
        gate_is_out = gate in outgoing
        fixed_out = gate if gate_is_out else opposite
        fixed_slot = 1 - parity
        # The crossing arc runs from the left face of the gate to its right face.
        assert (moving_slot - fixed_slot) % 4 == (3 if gate_is_out else 1)
        assert moving_slot % 2 == parity
        assert fixed_out in outgoing and fixed_out not in visits
        visits[fixed_out] = (label, fixed_slot)
        u, o = (fixed_slot, moving_slot) if parity else (moving_slot, fixed_slot)
        remaining_signs[label] = 1 if (o - u) % 4 == 3 else -1
        fixed_owner, = [NAMES[i] for i, w in enumerate(cut) if rotate(fixed_out, 2) in w]
        new_crossings.append([label, NAMES[slot], record["level"], fixed_owner, remaining_signs[label]])
    assert len(set(route)) == len(route) and route[-1] == face_number[TAIL]
    new_words = []
    for i, word in enumerate(cut):
        new_word = []
        for dart in word:
            new_word.append(dart)
            if rotate(dart, 2) in visits:
                new_word.append(visits[rotate(dart, 2)])
        if i == slot:
            new_word.extend(new_interval)
        new_words.append(tuple(new_word))
    new_words = tuple(new_words)
    inverse_cut, inverse_opening = open_interval(new_words, slot, new_interval)
    assert (inverse_cut, inverse_opening) == (cut, opening)
    return new_words, remaining_signs, new_crossings


def local_move(words, signs, face, record):
    mates, boundary = check_chart(words, signs)
    assert face in boundary and len({d[0] for d in face}) == len(face)
    heights = sorted(d[1] % 2 + mates[d][1] % 2 for d in face)
    if len(face) == 2:
        assert heights == [0, 2]
        assert len({signs[d[0]] for d in face}) == 2
        assert words_from(record["inverse_restores_old_words"]) == words
        labels = {d[0] for d in face}
        return remove(words, labels), {l: s for l, s in signs.items() if l not in labels}

    assert len(face) == 3 and heights == [0, 1, 2]
    face_edges = {frozenset((d, mates[d])) for d in face}

    def swap_sides(current, sides):
        swapped = {}
        for word in current:
            for a, b in zip(word, after(word)):
                if frozenset((rotate(a, 2), b)) in sides:
                    assert a not in swapped and b not in swapped
                    swapped[a], swapped[b] = b, a
        assert len(swapped) == 6
        return tuple(tuple(swapped.get(d, d) for d in word) for word in current)

    child = swap_sides(words, face_edges)
    inv_mates, child_faces = check_chart(child, signs)
    inverse = tuple(map(tuple, record["inverse_face"]))
    assert inverse in child_faces
    assert {d[0] for d in inverse} == {d[0] for d in face}
    assert sorted(d[1] % 2 + inv_mates[d][1] % 2 for d in inverse) == [0, 1, 2]
    assert swap_sides(child, {frozenset((d, inv_mates[d])) for d in inverse}) == words
    return child, signs


def right_disk(words, signs, levels):
    mates, boundary = check_chart(words, signs)
    face_number = {d: i for i, face in enumerate(boundary) for d in face}
    rim = words[2]
    assert len(rim) == len({d[0] for d in rim})
    rim_edges = {frozenset((rotate(a, 2), b)) for a, b in zip(rim, after(rim))}
    right = {face_number[rim[0]]}
    while True:
        before = len(right)
        for a, b in mates.items():
            if frozenset((a, b)) not in rim_edges and face_number[a] in right:
                right.add(face_number[b])
        if len(right) == before:
            break
    assert all(face_number[b] in right and face_number[rotate(a, 2)] not in right
               for a, b in zip(rim, after(rim)))
    arcs = [(NAMES[i], a, b) for i, word in enumerate(words) if i != 2
            for a, b in zip(word, after(word)) if face_number[rotate(a, 2)] in right]
    nodes = {d for _, a, b in arcs for d in (a, b)}
    assert set(levels) == nodes and all(levels.values())
    rim_labels = {d[0] for d in rim}
    for (label, slot), height in levels.items():
        if label in rim_labels:
            assert (height > 0) == bool(slot % 2)
        else:
            other, = [v for (l, s), v in levels.items() if l == label and s != slot]
            assert (height > other) == bool(slot % 2)
    hits = [[name, list(rotate(a, 2)), list(b), 1 if levels[a] > 0 else -1] for name, a, b in arcs
            if levels[a] * levels[b] < 0]
    assert all(mates[tuple(departure)] == tuple(arrival) for _, departure, arrival, _ in hits)
    return {"right_faces": len(right), "left_faces": len(boundary) - len(right),
            "hits_departure_to_arrival": hits}


def lift_ledger(words, signs, slot, start):
    inward = {dart: i for i, word in enumerate(words) for dart in word}
    path = words[slot]
    at, = [i for i, (label, side) in enumerate(path) if label == start and side % 2 == 0]
    path = path[at + 1:] + path[:at + 1]
    syllables = []
    level = 0
    linking = Counter()
    for label, side in path:
        if side % 2:
            continue
        over, = [inward[(label, s)] for s in (1, 3) if (label, s) in inward]
        if over not in (1, 2):
            continue
        letter = signs[label] * over
        syllables.append(letter)
        if over == 1:
            level += letter
        else:
            linking[-level] += signs[label]
    assert level == 0
    reduced = []
    for letter in syllables:
        if reduced and reduced[-1] == -letter:
            reduced.pop()
        else:
            reduced.append(letter)
    while len(reduced) > 1 and reduced[0] == -reduced[-1]:
        reduced = reduced[1:-1]
    events = []
    for letter in reduced:
        if abs(letter) == 1:
            level += letter
        else:
            events.append([-level, letter // 2])
    assert level == 0
    return {"letters": syllables, "cyclic_reduction": reduced, "events": events,
            "marked_linking": sorted(linking.items())}


def main():
    source = pin(SOURCE, "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd")
    witness = pin(WITNESS, "3c2d0d06de419a295b373a33899c9ee38ebf97309f67b30ec72c3589f5b5a748")
    receipt = pin(RECEIPT, "d1f77e5a8d30c0763f51b9d5ef3c063673a64a350ed52a8794291ba73cd4e8dd")
    assert source["ordered_components"] == ["U0", "U1", "U2", "m", "gamma_u", "gamma_l"]
    raw = source["chart_in_raw_slots_and_inherited_printed_arrows"]
    full = words_from(raw["component_entries_by_live_slot"])
    full_signs = dict(zip(raw["crossing_labels"], raw["crossing_signs"], strict=True))
    full_mate, full_faces = check_chart(full, full_signs)
    edges = dict(zip(full_signs, raw["pd"], strict=True))
    assert all(edges[a[0]][a[1]] == edges[b[0]][b[1]] for a, b in full_mate.items())
    chosen = ((), *full[1:])
    visits = Counter(label for cycle in chosen for label, _ in cycle)
    erased = {label for label in full_signs if visits[label] != 2}
    words = remove(chosen, erased)
    signs = {label: sign for label, sign in full_signs.items() if label not in erased}
    assert (len(full_signs), len(signs)) == (128, 83)
    differences = []
    kind_counts = Counter()
    new_crossings = []
    for i, (move, record) in enumerate(zip(witness["moves"], receipt["movie"], strict=True), 1):
        if move[0] == "detour":
            _, slot, interval, gates = move
            words, signs, rows = signed_detour(words, signs, slot, tuple(map(tuple, interval)),
                                               tuple(map(tuple, gates)), record)
            new_crossings.append([i, rows])
            kind = "detour"
        else:
            kind = "II" if len(move) == 2 else "III"
            words, signs = local_move(words, signs, tuple(map(tuple, move)), record)
        check_chart(words, signs)
        assert record["move"] == kind and record["crossings_after"] == len(signs)
        kind_counts[kind] += 1
        differences.append(len(signs))
    assert kind_counts == {"II": 14, "III": 2, "detour": 12}
    assert len(signs) == 25 and words == words_from(witness["final_words"])
    disk = right_disk(words, signs, {tuple(d): level for d, level in witness["height_levels_on_right"]})
    hits = disk["hits_departure_to_arrival"]
    assert hits == receipt["right_disk"]["signed_hits_departure_to_arrival"]
    assert Counter(hit[0] for hit in hits) == {"m": 4, "gamma_u": 1}
    assert next(d for d in full[2] if d[0] == 2)[1] % 2 == 0
    m_lifts = lift_ledger(full, full_signs, 3, 123)
    upper_lifts = lift_ledger(full, full_signs, 4, 39)
    assert len(m_lifts["letters"]) == 30 and len(upper_lifts["letters"]) == 13
    assert m_lifts["cyclic_reduction"] == [-2, -1, 2, 1, 2, 1, -2, -1]
    assert upper_lifts["cyclic_reduction"] == [-2]
    for ledger in (m_lifts, upper_lifts):
        actual = {j: x for j, x in ledger["marked_linking"] if x}
        predicted = Counter()
        for index, sign in ledger["events"]:
            predicted[index] += sign
        assert {j: x for j, x in predicted.items() if x} == actual
    events = m_lifts["events"]
    trefoil_hits = [hit for hit in hits if hit[0] == "m"]
    shift, = [i for i in range(len(events))
              if [sign for _, sign in events[i:] + events[:i]] == [hit[-1] for hit in trefoil_hits]]
    assert [j for j, _ in events[shift:] + events[:shift]] == [1, 0, -1, 0]
    disk["hit_lifts_in_order"] = [1, 0, -1, 0, 0]
    first = set(map(tuple, witness["moves"][0]))
    first_in_full = [f for f in full_faces if first.intersection(f)]
    assert first_in_full == [((38, 0), (61, 0), (39, 1)), ((38, 1), (39, 0), (41, 1))]
    assert {(38, 1), (39, 3)} <= set(full[0])
    print(json.dumps({"crossing_counts": differences, "move_kinds": kind_counts,
                      "new_crossings": new_crossings, "disk": disk,
                      "m_lift_ledger": m_lifts, "upper_lift_ledger": upper_lifts,
                      "first_support_with_U0": first_in_full}, indent=2))


if __name__ == "__main__":
    main()
