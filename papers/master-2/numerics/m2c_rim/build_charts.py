"""Build the two R17 rim detours on the signed positive #75 slide."""

from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import sys


ESD = (Path(__file__).resolve().parents[3] / "investigations-2"
       / "09_embedded_surface_disproof" / "numerics")
sys.path.insert(0, str(ESD))

from e111_joint_replay import check_chart, local_move, pin, remove, rotate, words_from
from e123_both_dots import input_chart
from e132_portal_replay import canonical_chart, directions, owner_linking, shift, signs_of
from e142_trefoil_gate import AXIS_FRACTIONS, INPUT_DIGEST


E142 = "40ff07ea717fbe3e8df65686ec96927ed512b6c9ce0c54f1a1af3334d37a3027"
E144 = "87216ba059013e0f9ffabebd3fe4409232e08e526adec4023f3a514f9018f3ee"
E145 = "cda9656ee20a2c2e4e4508e3e7359357bfe54e1ee3ec767a423b201b206d1bbf"
FORWARD = ((51, 1), (146, 2))
RETURN = ((147, 2), (70, 0))
PORTAL = ((112, 0), (116, 2))
RIM = ((77, 2), (85, 0))
PORT_LABELS = (150, 151, 152, 153)
RIM_LABELS = (154, 155, 156, 157)
NEW = PORT_LABELS + RIM_LABELS


def face_at(faces, dart):
    face, = [face for face in faces if dart in face]
    return shift(face, dart)


def opened_access(words, signs):
    mates, faces = check_chart(words, signs)
    incoming, owners = directions(words)
    for (start, end), owner in zip((FORWARD, RETURN, PORTAL, RIM), (3, 3, 1, 2), strict=True):
        assert mates[start] == end and start not in incoming and owners[start] == owner
    exposed = face_at(faces, PORTAL[0])
    between = face_at(faces, FORWARD[1])
    reverse = face_at(faces, RETURN[0])
    adjacent = face_at(faces, RIM[0])
    assert len({frozenset(face) for face in (exposed, between, reverse, adjacent)}) == 4
    assert FORWARD[0] in exposed and RETURN[1] in between and PORTAL[1] in adjacent

    # Open both middle intervals, leaving one degree-one vertex on each end.
    local_mates = mates.copy()
    stubs = {(-1 - i, 0): dart for i, dart in enumerate((*FORWARD, *RETURN))}
    for stub, dart in stubs.items():
        local_mates[stub] = dart
        local_mates[dart] = stub
    dart = PORTAL[0]
    boundary = []
    while dart not in boundary:
        boundary.append(dart)
        twin = local_mates[dart]
        dart = twin if twin in stubs else rotate(twin, -1)
    assert dart == PORTAL[0]
    assert set(boundary) == set(exposed + between + reverse) | stubs.keys()
    stub_order = tuple(stubs[dart] for dart in boundary if dart in stubs)
    assert stub_order == (FORWARD[0], RETURN[1], RETURN[0], FORWARD[1])
    tracks = tuple(zip(PORT_LABELS, reversed(stub_order), strict=True))
    return dict(exposed_face=exposed, interrail_face=between, return_exterior_face=reverse,
                adjacent_face=adjacent, opened_boundary=boundary, stub_darts=tuple(stubs.items()),
                portal_order_to_stubs=tracks, portal_parameters=[[n, 200] for n in (97, 99, 101, 103)],
                rim_gate_window=[[1, 3], [2, 3]], rim_axis_parameters=AXIS_FRACTIONS,
                rim_access_pairs=[PORT_LABELS[:2], PORT_LABELS[2:]])


def crossing_visits(turn):
    # Rim-side tracks visit the gate from high to low on the forward edge.
    # At increasing x, the projected strip crosses away from the face first.
    axis = []
    forward = []
    returning = []
    for index, label in enumerate(RIM_LABELS):
        first_footprint = index < 2
        axis_slot = 0 if first_footprint == (turn == -1) else 1
        axis.append((label, axis_slot))
        if index in (0, 3):
            forward.append((label, (axis_slot + (1 if first_footprint else -1)) % 4))
        else:
            returning.append((label, (axis_slot + (-1 if first_footprint else 1)) % 4))
    return {PORTAL[0]: tuple((label, 1) for label in PORT_LABELS),
            RIM[0]: tuple(axis),
            FORWARD[0]: ((153, 0), *reversed(forward), (150, 2)),
            RETURN[0]: ((151, 0), *returning, (152, 2))}


def retain(words, slots):
    multiplicity = Counter(label for slot in slots for label, _ in words[slot])
    return tuple(tuple(dart for dart in words[slot] if multiplicity[dart[0]] == 2) for slot in slots)


def forget_rim(child, old, pair):
    remaining = (0, 1, 3, 4, 5)
    words = retain(child, remaining)
    signs = signs_of(words)
    assert len(signs) == 100
    movie = []
    for face in (((151, 2), (152, 1)), ((150, 2), (153, 1))):
        labels = {label for label, _ in face}
        _, owners = directions(words)
        assert all(owners[label, 0] == 2 and owners[label, 1] == 1 for label in labels)
        inverse = [(slot, index, dart) for slot, word in enumerate(words)
                   for index, dart in enumerate(word) if dart[0] in labels]
        result, next_signs = local_move(words, signs, face, {"inverse_restores_old_words": words})
        restored = [list(word) for word in result]
        for slot, index, dart in inverse:
            restored[slot].insert(index, dart)
        assert words_from(restored) == words and signs_of(restored) == signs
        check_chart(result, next_signs)
        movie.append(dict(face=face, inverse_reinsertions=inverse, crossings_after=len(next_signs)))
        words, signs = result, next_signs
    assert len(signs) == 96 and words == retain(old, remaining)

    pair_words = retain(words, (1, 2))
    pair_chart = canonical_chart(pair_words, signs_of(pair_words))
    assert json.loads(json.dumps(pair_chart)) == pair["initial"]
    return dict(movie=movie, e142_recovered_crossings=len(signs),
                e145_recovered_pair_crossings=len(pair_chart["crossing_labels"]))


def marked_edges(marked):
    edges = [row["raw_edge"] for row in marked["marked_material"].values() if "raw_edge" in row]
    edges.extend(seam[join] for seam in marked["seams"].values() for join in ("low_join", "high_join"))
    edges.extend(edge for rail in marked["old_rails"].values() for edge in rail)
    return tuple(tuple(map(tuple, edge)) for edge in edges)


def verify_unslide(child, e142, marked):
    original = tuple(map(tuple, marked["original_slide_foot"]))
    parallel = tuple(map(tuple, marked["auxiliary_parallel_cut"]))
    raw, raw_signs = input_chart()
    raw_words = words_from(raw.values())
    raw_mates, _ = check_chart(raw_words, raw_signs)
    assert raw_mates[original[0]] == original[1]
    slide = shift(child[3], original[1])
    forward_start = slide.index(rotate(original[0], 2)) + 1
    parallel_start = slide.index(parallel[1])
    return_start = slide.index(rotate(parallel[0], 2)) + 1
    assert 0 < forward_start < parallel_start < return_start < len(slide)
    band_labels = {label for label, _ in slide[forward_start:parallel_start] + slide[return_start:]}
    assert band_labels == set(NEW) | set(e142["inverse_placement"]["remove_gate_labels_from_full_words"])
    # Excise the two rails, close m and the parallel at the original feet.
    detached = (*child[:3], slide[:forward_start], *child[4:], slide[parallel_start:return_start])
    detached = remove(detached, band_labels)
    detached_mates, _ = check_chart(detached, signs_of(detached))
    assert detached_mates[original[0]] == original[1] and detached_mates[parallel[0]] == parallel[1]
    e139 = pin(ESD / "e139_survivor_replay.json", INPUT_DIGEST)
    copies = {int(label): copied for label, copied in e139["full_lower_copy_map"].items()}
    lower_foot = tuple(map(tuple, marked["stationary_lower_foot"]))
    assert raw_mates[lower_foot[0]] == lower_foot[1]
    assert detached[-1] == tuple((copies[label], slot) for label, slot in shift(raw_words[5], lower_foot[1]))
    restored = remove(detached[:-1], set(copies.values()))
    restored = tuple(shift(word, old[0]) for word, old in zip(restored, raw_words, strict=True))
    assert restored == raw_words and signs_of(restored) == raw_signs
    check_chart(restored, raw_signs)
    assert owner_linking(raw_words, raw_signs)[0][3][5] == 0
    return dict(trefoil_reclosure=original, parallel_reclosure=parallel,
                deleted_parallel_labels=sorted(copies.values()), restored_raw_crossings=len(raw_signs))


def build(words, signs, turn, e142, marked, pair):
    insertions = crossing_visits(turn)
    child = tuple(tuple(dart for old_dart in word
                        for dart in (old_dart, *insertions.get(rotate(old_dart, 2), ())))
                  for word in words)
    child_signs = signs_of(child)
    old_mates, _ = check_chart(words, signs)
    mates, faces = check_chart(child, child_signs)
    incoming, owners = directions(child)
    assert len(child_signs) == 144 and len(faces) == 146
    assert all(child_signs[label] == sign for label, sign in signs.items())
    assert tuple(child_signs[label] for label in PORT_LABELS) == (1, -1, 1, -1)
    assert tuple(child_signs[label] for label in RIM_LABELS) == (turn, -turn, -turn, turn)
    assert all(owners[label, 0] == 3 and owners[label, 1] == 1 for label in PORT_LABELS)
    assert all({owners[label, 0], owners[label, 1]} == {2, 3} for label in RIM_LABELS)
    assert [child_signs[label] for label, slot in insertions[FORWARD[0]]
            if label in RIM_LABELS and slot % 2 == 0] == [turn]
    assert all(visit in incoming for visits in insertions.values() for visit in visits)
    assert all(mates[a] == b for a, b in old_mates.items() if a not in insertions and b not in insertions)
    for start, visits in insertions.items():
        outs = (start, *(rotate(dart, 2) for dart in visits))
        ins = (*visits, old_mates[start])
        assert all(mates[a] == b for a, b in zip(outs, ins, strict=True))
    assert all(mates[a] == b for a, b in marked_edges(marked))
    assert all(child[slot] == words[slot] for slot in (0, 4, 5))
    assert remove(child, set(NEW)) == words
    linking, writhe = owner_linking(child, child_signs)
    assert (linking, writhe) == owner_linking(words, signs)
    assert linking[3][:3] == [0, 1, 0] and writhe == [1, 0, 0, 3, 0, 0]
    full_chart = canonical_chart(child, child_signs)
    encoded = json.dumps(full_chart, separators=(",", ":")).encode()
    return dict(core_turn=turn, coordinate_angle_turn=-turn, crossings=len(child_signs), faces=len(faces),
                insertions=list(insertions.items()), linking=linking, self_writhe=writhe,
                framed_attachings={"slide": 3, "gamma_u": 0, "gamma_l": 0},
                full_chart_sha256=sha256(encoded).hexdigest(), full_chart=full_chart,
                rim_forgotten=forget_rim(child, words, pair), framed_inverse=verify_unslide(child, e142, marked))


def main():
    e142 = pin(ESD / "e142_trefoil_gate.json", E142)
    marked = pin(ESD / "e144_marked_gate.json", E144)
    pair = pin(ESD / "e145_positive_pair.json", E145)
    positive, = [turn for turn in e142["turns"] if turn["core_turn"] == 1]
    source = positive["full_chart"]
    words = words_from(source["component_entries_by_live_slot"])
    signs = dict(zip(source["crossing_labels"], source["crossing_signs"], strict=True))
    assert json.loads(json.dumps(canonical_chart(words, signs))) == source
    receipt = dict(task="M2C-E17", e142_sha256=E142, e144_sha256=E144, e145_sha256=E145,
                   ordered_components=e142["ordered_components"], source_crossings=len(signs),
                   forward_rail=FORWARD, return_rail=RETURN, portal=PORTAL, rim=RIM,
                   access=opened_access(words, signs),
                   turns=[build(words, signs, turn, e142, marked, pair) for turn in (-1, 1)])
    print(json.dumps(receipt, separators=(",", ":")))


if __name__ == "__main__":
    main()
