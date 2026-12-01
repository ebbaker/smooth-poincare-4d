"""Replay the survivor's filled peripheral obstruction from the raw signed chart."""

import json

from e111_joint_replay import check_chart, rotate
from e123_both_dots import DIGEST, input_chart, wirtinger
from e132_portal_replay import canonical_chart, directions, owner_linking, signs_of

ORDER = ("U0", "U1", "U2", "slide", "gamma_u", "gamma_l")
M_FOOT = (51, 1)
LOWER_FOOT = (140, 2)
FACE = ((51, 1), (70, 3), (137, 0), (140, 2), (141, 0),
        (135, 0), (112, 0), (116, 1), (87, 1))
ID = (1, 2, 3, 4)
PERMUTATIONS = {10: (2, 3, 4, 1), 16: (3, 4, 2, 1), 21: (2, 4, 1, 3)}


def cut(word, start):
    i = word.index(start)
    return word[i:] + word[:i]


def construct_full_slide(words, signs):
    mates, faces = check_chart(words, signs)
    inward, owners = directions(words)
    assert FACE in faces
    assert owners[M_FOOT] == 3 and owners[LOWER_FOOT] == 5
    assert M_FOOT not in inward and LOWER_FOOT not in inward
    assert mates[M_FOOT] == (70, 0) and mates[LOWER_FOOT] == (141, 1)

    # The two outward darts run along their printed curves with the chosen
    # face to the left.  Copy the complete lower curve on that face side.
    lower = words[5]
    assert len(lower) == len({c for c, _ in lower}) == 4
    labels = {c: max(signs) + 1 + i for i, (c, _) in enumerate(lower)}
    other_strand = {}
    for dart in lower:
        label = dart[0]
        side = rotate(dart, -1)
        fixed = side if side in inward else rotate(side, 2)
        other_strand[fixed] = ((labels[label], fixed[1]), fixed == side)
    expanded = []
    for cycle in words:
        row = []
        for d in cycle:
            if d in other_strand:
                copy, before = other_strand[d]
                row.extend((copy, d) if before else (d, copy))
            else:
                row.append(d)
        expanded.append(tuple(row))
    parallel = tuple((labels[c], slot) for c, slot in lower)
    expanded_words = (*expanded, parallel)
    expanded_signs = signs_of(expanded_words)
    assert all(expanded_signs[labels[c]] == signs[c] for c, _ in lower)
    check_chart(expanded_words, expanded_signs)
    m = cut(expanded[3], mates[M_FOOT])
    l_label, l_slot = mates[LOWER_FOOT]
    lower_part = cut(parallel, (labels[l_label], l_slot))
    expanded[3] = m + lower_part
    child = tuple(expanded)
    full_signs = signs_of(child)
    full_mate, _ = check_chart(child, full_signs)
    assert len(full_signs) == 132
    assert full_mate[rotate(m[-1], 2)] == lower_part[0]
    assert full_mate[rotate(lower_part[-1], 2)] == m[0]
    old_linking, old_writhe = owner_linking(words, signs)
    new_linking, new_writhe = owner_linking(child, full_signs)
    for j in (0, 1, 2, 4, 5):
        assert new_linking[3][j] == new_linking[j][3] == old_linking[3][j] + old_linking[5][j]
    assert new_linking[3][:3] == [0, 1, 0]
    assert new_writhe == old_writhe
    restored = list(child)
    restored[3] = m
    restored = tuple(tuple(d for d in w if d[0] in signs) for w in restored)
    assert tuple(cut(w, old[0]) for w, old in zip(restored, words, strict=True)) == words
    return child, full_signs, labels


def evaluate(word):
    values = ID
    for arc, exponent in word:
        p = PERMUTATIONS[arc]
        if exponent == -1:
            p = tuple(p.index(i) + 1 for i in ID)
        values = tuple(values[i - 1] for i in p)
    return values


def free_reduce(word):
    stack = []
    for arc, sign in word:
        if stack and stack[-1] == (arc, -sign):
            stack.pop()
        else:
            stack.append((arc, sign))
    return stack


def main():
    raw, signs = input_chart()
    words = tuple(tuple(w) for w in raw.values())
    child, child_signs, copies = construct_full_slide(words, signs)
    cycles = dict(zip(ORDER, child, strict=True))
    arcs, relations = wirtinger(cycles, child_signs, ("slide",))
    assert set(arcs) == {10, 16, 21}
    assert all(child_signs[x] == 1 for x in arcs)
    assert all(evaluate(rel) == ID for rel in relations)

    # Once the dots are filled, arc names change only at the surviving
    # self-undercrossings.  Keep the other visits for the longitude read.
    knot = cycles["slide"]
    start = next(d for d in knot if d[0] in arcs and d[1] % 2 == 0)
    knot = cut(knot, start)
    current = start[0]
    above = {}
    for label, slot in knot[1:] + knot[:1]:
        if label in arcs and not slot % 2:
            current = label
        if slot % 2:
            above[label] = current
    u1 = cut(cycles["U1"], (17, 0))
    visits = [(label, above[label], child_signs[label]) for label, slot in u1[1:] + u1[:1]
              if slot % 2 == 0 and label in above]
    assert len(visits) == 21
    longitude = [(arc, sign) for _, arc, sign in visits]
    reduced = free_reduce(longitude)
    assert reduced == [(10, 1), (21, -1), (10, 1)]
    assert sum(sign for _, sign in longitude) == 1
    image = evaluate(reduced)
    assert evaluate(longitude) == image == (2, 1, 3, 4)
    print(json.dumps({
        "source_sha256": DIGEST,
        "full_slide": canonical_chart(child, child_signs),
        "face": FACE,
        "feet": [M_FOOT, LOWER_FOOT],
        "full_lower_copy_map": copies,
        "knot_relations": relations,
        "U1_high_base_just_after": [17, 0],
        "longitude_underpasses": visits,
        "reduced_longitude": reduced,
        "permutations": PERMUTATIONS,
        "longitude_image": image,
    }, separators=(",", ":")))


if __name__ == "__main__":
    main()
