"""Check the signed trefoil turns and the positive U1 longitude with U2 retained."""

from collections import Counter
from pathlib import Path
import json

from e111_joint_replay import check_chart, pin, rotate
from e132_portal_replay import owner_linking, signs_of
from e138_jones_pair import decrease, jones, restrict

HERE = Path(__file__).resolve().parent
SLIDE = "a0abb3425b4fa77eac47984c4b8237ccca4784e2bec238562eb0fe39fa82055f"
STENCIL = "077f7a9c09b5985f74423e28f096d02801da1283e1d520f5b85116318d757d07"
IDENTITY = (1, 2, 3, 4)
ARC_GROUPS = {
    (2, 4, 3, 1): (2, 76),
    (2, 1, 4, 3): (3, 10, 34, 45, 74, 110, 113),
    (4, 3, 2, 1): (12, 46, 120, 148, 149),
    (3, 4, 1, 2): (16, 21, 22, 47, 48, 59, 60, 73, 109, 114, 119, 146, 147),
    (1, 3, 4, 2): (20, 75, 78),
    (3, 1, 2, 4): (77, 86),
    (4, 2, 1, 3): (85,),
}


def build_charts():
    parent = pin(HERE / "e139_survivor_replay.json", SLIDE)["full_slide"]
    original = [tuple(map(tuple, w)) for w in parent["component_entries_by_live_slot"]]
    mates, faces = check_chart(original, signs_of(original))
    face = next(f for f in faces if (135, 0) in f)
    assert (51, 1) in face and (112, 0) in face
    assert mates[135, 0] == (112, 1) and (135, 0) in original[3]
    assert (112, 0) not in original[1]
    results = {}
    for stencil in pin(HERE / "e140_two_turns.json", STENCIL):
        # Same approached face side. Relative to the old dot edge the axis
        # now runs the opposite way. Name the crossings along its printed
        # arrow. Choose the 180-degree slot rotation used in E142.
        def rename(dart):
            label, slot = dart
            return 295 - label, (slot + 2) % 4

        axis = [rename(rotate(d, 2)) for d in reversed(stencil["axis_new_visits"])]
        out = [rename(d) for d in stencil["forward_rail_visits"]]
        back = [rename(d) for d in stencil["reverse_rail_visits"]]
        insert = {(112, 3): axis, (51, 3): out, (143, 0): back}
        words = original.copy()
        words[3] = tuple(v for d in words[3] for v in (d, *insert.get(d, ())))
        signs = signs_of(words)
        _, faces = check_chart(words, signs)
        assert len(signs) == 136 and len(faces) == 138
        under, = [label for label, slot in out if slot % 2 == 0]
        results[signs[under]] = words, signs
    assert set(results) == {-1, 1}
    return results


def evaluate(word, colors):
    result = IDENTITY
    for signed_arc in word:
        factor = colors[abs(signed_arc)]
        if signed_arc < 0:
            factor = tuple(factor.index(i) + 1 for i in IDENTITY)
        result = tuple(result[i - 1] for i in factor)
    return result


def retained_rim(words, signs):
    # Keep the former U1 curve as a based path in the complement of R and K.
    retained = (2, 3)
    counts = Counter(c for i in retained for c, slot in words[i])
    above, before, owner = {}, {}, {}
    for i in retained:
        word = words[i]
        arc = next(c for c, slot in reversed(word) if counts[c] == 2 and slot % 2 == 0)
        for label, slot in word:
            if slot % 2:
                above[label] = arc
            elif counts[label] == 2:
                before[label], arc = arc, label
                owner[arc] = i
    relators = {c: [-signs[c] * above[c], before[c], signs[c] * above[c], -c]
                for c in sorted(before)}
    colors = {c: p for p, arcs in ARC_GROUPS.items() for c in arcs}
    assert len(colors) == 33 and set(colors) == set(relators)
    assert all(evaluate(rel, colors) == IDENTITY for rel in relators.values())
    start = words[1].index((17, 0)) + 1
    path = words[1][start:] + words[1][:start]
    visits = [(c, signs[c] * above[c]) for c, slot in path if slot % 2 == 0 and c in above]
    longitude = evaluate([v for c, v in visits], colors)
    assert longitude == IDENTITY and owner[10] == 3 and colors[10] == (2, 1, 4, 3)
    linking, _ = owner_linking(words, signs)
    assert (linking[1][2], linking[1][3]) == (0, 1)
    return dict(relators=relators, meridian_images=colors, U1_visits=visits,
                U1_image=longitude, K_meridian=10, K_meridian_image=colors[10],
                U1_linking_with_R_and_K=[linking[1][2], linking[1][3]])


def first_blocked_pair_move(words, signs):
    movie = json.loads((HERE / "e145_positive_pair.json").read_bytes())["movie"]
    triple = restrict([words[i] for i in (1, 2, 3)], signs)
    first, second = [tuple(map(tuple, row["face"])) for row in movie[:2]]
    assert first in triple.faces(-1) and first == ((91, 1), (93, 0))
    removed = {c for c, _ in first}
    assert sum(signs[c] for c in removed) == 0
    assert sorted(s % 2 + triple.mate[c, s][1] % 2 for c, s in first) == [0, 2]
    after = triple.rebuild([tuple(d for d in w if d[0] not in removed) for w in triple.words],
                           {c: v for c, v in triple.signs.items() if c not in removed})
    actual, = [f for f in after.faces(-1) if second[0] in f]
    assert second == ((92, 3), (94, 2)) and actual == ((76, 3), (94, 2), (92, 3), (78, 2))
    return dict(first_empty_bigon=first, second_pair_bigon=second, face_with_R=actual)


def main():
    charts = build_charts()
    builder = json.loads((HERE / "e142_trefoil_gate.json").read_bytes())
    for entry in builder["turns"]:
        words, signs = charts[entry["core_turn"]]
        chart = entry["full_chart"]
        assert words == [tuple(map(tuple, w)) for w in chart["component_entries_by_live_slot"]]
        assert signs == dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    pairs = {}
    for sign, (words, signs) in sorted(charts.items()):
        diagram, moves = decrease(restrict([words[1], words[3]], signs))
        core, _ = decrease(restrict([words[3]], signs))
        assert len(diagram.signs) == 15 and len(core.signs) == 3
        poly = jones(core)
        # The positive Hopf factor for the literal meridian, in the E138
        # writhe convention. The two-component control is its sum along K.
        hopf = {-10: -1, -2: -1}
        control = Counter()
        for a, u in poly.items():
            for b, v in hopf.items():
                control[a+b] += u*v
        target = jones(diagram)
        matches = target == {a: u for a, u in control.items() if u}
        assert matches == (sign == 1)
        pairs[sign] = dict(empty_face_moves=moves, pair_Jones_A=target,
                           meridian_control_Jones_A=dict(sorted(control.items())),
                           four_times_breadth=max(target)-min(target))
    print(json.dumps(dict(input_sha256=SLIDE, stencil_sha256=STENCIL, pairs=pairs,
                          positive_with_R=retained_rim(*charts[1]),
                          positive_move_with_R=first_blocked_pair_move(*charts[1])), indent=2))


if __name__ == "__main__":
    main()
