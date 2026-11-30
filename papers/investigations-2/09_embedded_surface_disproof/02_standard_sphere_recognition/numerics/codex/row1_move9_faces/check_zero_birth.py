"""Enumerate the complete local zero-birth component of the signed move-8 chart."""

from pathlib import Path
import runpy


BASE = Path(__file__).resolve().parent.parent
PRIOR = runpy.run_path(str(BASE / "row1_move8_marks/check_visits.py"))
VISITS = PRIOR["VISITS"]
read, rotate = VISITS["read"], VISITS["rotate"]
FIRST = ((25, 1), (44, 1), (39, 0))
INVERSE = ((25, 3), (44, 3), (39, 2))


def local_faces(cycles, corners, kept):
    positions = VISITS["directors"](cycles)

    def mate(dart):
        component, i, forward = positions[dart]
        strand = cycles[component]
        return strand[(i + 1) % len(strand)] if forward else rotate(strand[i], 2)

    face_of = {}
    for dart in positions:
        if dart in face_of:
            continue
        face = [dart]
        next_dart = mate(rotate(dart, 1))
        while next_dart != dart:
            assert next_dart not in face
            face.append(next_dart)
            next_dart = mate(rotate(next_dart, 1))
        i = face.index(min(face))
        canonical = tuple(face[i:] + face[:i])
        face_of.update(dict.fromkeys(face, canonical))
    assert len(set(face_of.values())) == 54

    sides = []
    for dart in corners:
        side = [dart]
        while mate(side[-1])[0] not in kept:
            d = rotate(mate(side[-1]), 2)
            assert d not in side
            side.append(d)
        sides.append(side)
    boundary = {d for side in sides for d in side}
    exterior = {face_of[mate(d)] for d in boundary}
    interior = {face_of[d] for d in boundary}
    queue = list(interior)
    for face in queue:
        for d in face:
            neighbour = face_of[mate(d)]
            if d not in boundary and mate(d) not in boundary and neighbour not in interior:
                interior.add(neighbour)
                queue.append(neighbour)
    assert not interior.intersection(exterior)
    return sides, interior, exterior


def admissible(faces, pure, signs):
    result = []
    for face in faces:
        labels = {crossing for crossing, _ in face}
        if labels <= pure or len(labels) != len(face):
            continue
        odd = sum(slot % 2 for _, slot in face)
        if len(face) == 3 and odd in (1, 2):
            result.append(face)
        if len(face) == 2 and odd == 1 and sum(signs[k] for k in labels) == 0:
            result.append(face)
    return sorted(result)


def main():
    source = read("row1_move8_faces/word.json")["certificate"]["levels"][-1]
    rows = read("row1_move8_marks/receipt.json")["levels"][-1]["marks"]
    chart = source["endpoint_raw"]
    signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    labels = {pure: joint for pure, joint, rotation in source["pure_projection"]["stage_to_raw_chart"]
              if rotation == 0}
    assert len(labels) == 15
    pure = set(labels.values())
    move = read("row1_movie/stage_1.json")["search"]["moves"][8]["move"]
    assert move == ["RIII", [[1, 0], [15, 2], [7, 1]]]
    corners = [(labels[label], slot) for label, slot in move[1]]
    before = VISITS["visits"](chart)
    points = PRIOR["starting_points"](before, rows)
    after = VISITS["swap_visits"](before, FIRST)
    assert VISITS["swap_visits"](after, INVERSE) == before
    for cycles, lengths, face in ((before, (1, 4, 2), FIRST), (after, (2, 3, 2), INVERSE)):
        sides, interior, exterior = local_faces(cycles, corners, pure)
        assert tuple(map(len, sides)) == lengths
        assert admissible(interior, pure, signs) == []
        assert admissible(exterior, pure, signs) == [face]
        print(f"Sides {lengths}, {len(interior)} interior and {len(exterior)} exterior faces, "
              f"sole mixed move {face}.")
    old = VISITS["marked_edges"](before, points)
    new = VISITS["marked_edges"](after, points)
    changes = [name for name in old if old[name] != new[name]]
    assert changes == ["disk-1"]
    assert new["disk-1"][:2] == ((40, 2), (25, 1))
    assert new["disk-6"][:2] == ((20, 1), (37, 0))
    assert new["disk-1"][2].as_integer_ratio() == (2, 3)
    assert new["disk-6"][2].as_integer_ratio() == (1, 2)
    VISITS["check_partition"](points)
    print("The inverse restores all oriented visits and material coordinates.")


if __name__ == "__main__":
    main()
