"""Construct both oriented trefoil-gate slides on the full E139 diagram."""

from hashlib import sha256
import json
from pathlib import Path

from e111_joint_replay import check_chart, pin, rotate, words_from
from e123_both_dots import DIGEST, input_chart
from e132_portal_replay import canonical_chart, directions, owner_linking, shift, signs_of
from e139_survivor_replay import FACE, LOWER_FOOT, M_FOOT, ORDER


INPUT = Path(__file__).with_name("e139_survivor_replay.json")
INPUT_DIGEST = "a0abb3425b4fa77eac47984c4b8237ccca4784e2bec238562eb0fe39fa82055f"
AXIS = ((112, 1), (135, 0))
FORWARD = ((51, 1), (144, 1))
RETURN = ((143, 2), (70, 0))
APPROACH = ((51, 1), (144, 0), (135, 0), (112, 0), (116, 1), (87, 1))
LABELS = (146, 147, 148, 149)
AXIS_FRACTIONS = ((149, 360), (151, 360), (209, 360), (211, 360))


def signed_visits(turn):
    """Read the local strip against the oriented axis, before splicing."""
    axis, forward, returning = [], [], []
    for index, label in enumerate(LABELS):
        first = index < 2
        axis_is_under = first == (turn == -1)
        axis_slot = 0 if axis_is_under else 1
        axis.append((label, axis_slot))
        # The forward rail arrives from the face side at its first footprint
        # and from the opposite side at its second footprint.
        forward_slot = (axis_slot + (1 if first else -1)) % 4
        if index in (0, 3):
            forward.append((label, forward_slot))
        else:
            returning.append((label, (forward_slot + 2) % 4))
    return tuple(axis), tuple(forward), tuple(reversed(returning))


def build(words, signs, turn):
    old_mates, old_faces = check_chart(words, signs)
    inward, owners = directions(words)
    assert APPROACH in old_faces
    assert AXIS[1] in APPROACH and FORWARD[0] in APPROACH
    assert all(old_mates[a] == b and a not in inward and owners[a] == 3
               for a, b in (AXIS, FORWARD, RETURN))

    axis, forward, returning = signed_visits(turn)
    insertions = {edge[0]: visits for edge, visits in
                  zip((AXIS, FORWARD, RETURN), (axis, forward, returning), strict=True)}
    child = tuple(tuple(item for d in word
                        for item in (d, *insertions.get(rotate(d, 2), ())))
                  for word in words)
    new_signs = signs_of(child)
    mates, faces = check_chart(child, new_signs)
    assert len(new_signs) == 136 and len(faces) == 138
    assert {c: new_signs[c] for c in signs} == signs
    assert [new_signs[c] for c in LABELS] == [turn, -turn, -turn, turn]
    assert [new_signs[c] for c, s in forward if s % 2 == 0] == [turn]
    assert all(sum(d[0] == c for d in child[3]) == 2 for c in LABELS)
    assert all(child[i] == words[i] for i in (0, 1, 2, 4, 5))
    for dart, mate in old_mates.items():
        if dart not in insertions and mate not in insertions:
            assert mates[dart] == mate
    for (a, b), visits in zip((AXIS, FORWARD, RETURN), (axis, forward, returning), strict=True):
        outgoing = (a, *(rotate(d, 2) for d in visits))
        incoming = (*visits, b)
        assert all(mates[d] == e for d, e in zip(outgoing, incoming, strict=True))

    recovered = tuple(tuple(d for d in word if d[0] not in LABELS) for word in child)
    assert recovered == words and signs_of(recovered) == signs
    assert canonical_chart(recovered, signs) == canonical_chart(words, signs)
    linking, writhe = owner_linking(child, new_signs)
    assert (linking, writhe) == owner_linking(words, signs)
    assert linking[3][:3] == [0, 1, 0]
    assert writhe == [1, 0, 0, 3, 0, 0]

    full_chart = canonical_chart(child, new_signs)
    chart_bytes = json.dumps(full_chart, separators=(",", ":")).encode()
    return dict(core_turn=turn, coordinate_angle_turn=-turn, axis_visits=axis,
                forward_rail_visits=forward, return_rail_visits=returning,
                gate_crossing_signs=[new_signs[c] for c in LABELS],
                crossings=len(new_signs), faces=len(faces),
                linking=linking, self_writhe=writhe,
                framed_attachings={"slide": 3, "gamma_u": 0, "gamma_l": 0},
                dot_incidence=linking[3][:3],
                full_chart_sha256=sha256(chart_bytes).hexdigest(), full_chart=full_chart)


def verify_unslide(words, source, copies):
    raw, raw_signs = input_chart()
    raw_words = tuple(tuple(w) for w in raw.values())
    raw_mates, raw_faces = check_chart(raw_words, raw_signs)
    assert source["source_sha256"] == DIGEST and FACE in raw_faces
    assert raw_mates[AXIS[0]] == AXIS[1]
    assert raw_mates[M_FOOT] == (70, 0) and raw_mates[LOWER_FOOT] == (141, 1)
    assert tuple(map(tuple, source["feet"])) == (M_FOOT, LOWER_FOOT)
    assert words[3][0] == raw_mates[M_FOOT]
    split = words[3].index(rotate(M_FOOT, 2)) + 1
    attached = words[3][split:]
    expected_parallel = tuple((copies[c], s) for c, s in shift(raw_words[5], raw_mates[LOWER_FOOT]))
    assert attached == expected_parallel
    assert owner_linking(raw_words, raw_signs)[0][3][5] == 0
    restored = (*words[:3], words[3][:split], *words[4:])
    restored = tuple(shift(tuple(d for d in word if d[0] in raw_signs), old[0])
                     for word, old in zip(restored, raw_words, strict=True))
    assert restored == raw_words and signs_of(restored) == raw_signs
    check_chart(restored, raw_signs)
    return len(raw_signs)


def main():
    source = pin(INPUT, INPUT_DIGEST)
    original = source["full_slide"]
    words = words_from(original["component_entries_by_live_slot"])
    signs = dict(zip(original["crossing_labels"], original["crossing_signs"], strict=True))
    copies = {int(k): v for k, v in source["full_lower_copy_map"].items()}
    assert json.loads(json.dumps(canonical_chart(words, signs))) == original
    raw_count = verify_unslide(words, source, copies)
    inverse = dict(remove_gate_labels_from_full_words=LABELS,
                   cut_transfer_rail_edges=[FORWARD, RETURN],
                   reclose_trefoil_foot=[M_FOOT, (70, 0)],
                   reclose_lower_parallel=[(143, 2), (144, 1)],
                   erase_auxiliary_crossings=sorted(copies.values()),
                   restored_raw_crossings=raw_count)
    receipt = dict(task="E142", source_sha256=INPUT_DIGEST, raw_sha256=DIGEST,
                   ordered_components=ORDER, source_crossings=len(signs),
                   original_face=FACE, approach_face=APPROACH,
                   feet=[M_FOOT, LOWER_FOOT], foot_fractions=[[1, 2]] * 2,
                   oriented_axis=AXIS, forward_rail=FORWARD, return_rail=RETURN,
                   gate_window=[[1, 3], [2, 3]], axis_fractions=AXIS_FRACTIONS,
                   inverse_placement=inverse, turns=[build(words, signs, turn) for turn in (-1, 1)])
    print(json.dumps(receipt, separators=(",", ":")))


if __name__ == "__main__":
    main()
