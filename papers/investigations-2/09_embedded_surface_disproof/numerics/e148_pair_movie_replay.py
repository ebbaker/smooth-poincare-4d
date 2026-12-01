"""Check the fixed E145 pair movie, local inverses and endpoint disk."""

from collections import Counter, defaultdict
from hashlib import sha256
from pathlib import Path
import json

from e111_joint_replay import check_chart, pin, rotate, words_from
from e132_portal_replay import canonical_chart, owner_linking


HERE = Path(__file__).resolve().parent
E142_SHA = "40ff07ea717fbe3e8df65686ec96927ed512b6c9ce0c54f1a1af3334d37a3027"
E145_SHA = "cda9656ee20a2c2e4e4508e3e7359357bfe54e1ee3ec767a423b201b206d1bbf"
POSITIVE_CHART_SHA = "68239ff0eb4ebe3c03617f94540b6afc3249693cbe8f3a0bc05679fb439565ea"
HIT_EDGE = ((17, 1), (56, 2))


def encoded(data):
    return json.dumps(data, separators=(",", ":"))


def rotate_to(word, first):
    start = word.index(first)
    return word[start:] + word[:start]


def cyclic_pairs(word):
    return zip(word, word[1:] + word[:1], strict=True)


def deletion(chart, owners):
    chosen = words_from(tuple(chart["component_entries_by_live_slot"][i] for i in owners))
    multiplicities = Counter(c for word in chosen for c, _ in word)
    labels = {c for c, n in multiplicities.items() if n == 2}
    words = tuple(tuple(d for d in word if d[0] in labels) for word in chosen)
    signed = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    signs = {c: signed[c] for c in sorted(labels)}
    check_chart(words, signs)
    return words, signs


def read_face(words, signs, face):
    mates, faces = check_chart(words, signs)
    assert face in faces
    assert len(face) == len({d[0] for d in face})
    directed = {frozenset((rotate(a, 2), b)): (i, a, b)
                for i, word in enumerate(words) for a, b in cyclic_pairs(word)}
    sides = [directed[frozenset((d, mates[d]))] for d in face]
    levels = [a[1] % 2 + b[1] % 2 for _, a, b in sides]
    return sides, levels


def remove_bigon(words, signs, face):
    sides, levels = read_face(words, signs, face)
    assert len(face) == 2 and sorted(levels) == [0, 2]
    labels = {d[0] for d in face}
    removed_signs = {c: signs[c] for c in sorted(labels)}
    assert sum(removed_signs.values()) == 0
    remaining = {c: s for c, s in signs.items() if c not in labels}
    child = tuple(tuple(d for d in word if d[0] not in labels) for word in words)

    # Record removed visits along the corresponding surviving directed edges.
    insertions = {}
    for owner, (old, kept) in enumerate(zip(words, child, strict=True)):
        scan = rotate_to(old, kept[0])
        previous = kept[0]
        pending = []
        for visit in scan[1:] + scan[:1]:
            if visit[0] in labels:
                pending.append(visit)
                continue
            if pending:
                insertions[owner, previous, visit] = tuple(pending)
                pending.clear()
            previous = visit
    inverse = (removed_signs, insertions, tuple(w[0] for w in words))
    return child, remaining, sides, levels, inverse


def restore_bigon(words, signs, inverse, face):
    removed, insertions, roots = inverse
    restored = []
    for owner, (word, start) in enumerate(zip(words, roots, strict=True)):
        restored_word = tuple(d for a, b in cyclic_pairs(word)
                              for d in (a, *insertions.get((owner, a, b), ())))
        restored.append(rotate_to(restored_word, start))
    before = tuple(restored), signs | removed
    assert remove_bigon(*before, face)[:2] == (words, signs)
    return before


def triangle(words, signs, face):
    sides, levels = read_face(words, signs, face)
    assert len(face) == 3 and sorted(levels) == [0, 1, 2]
    swaps = {p: q for _, a, b in sides for p, q in ((a, b), (b, a))}
    assert len(swaps) == 6
    grade = {d: level for (_, a, b), level in zip(sides, levels, strict=True) for d in (a, b)}
    for c in {d[0] for d in face}:
        under, = [d for d in grade if d[0] == c and d[1] % 2 == 0]
        over, = [d for d in grade if d[0] == c and d[1] % 2 == 1]
        assert grade[under] < grade[over]
    return tuple(tuple(swaps.get(d, d) for d in word) for word in words), sides, levels


def kept_movie(words, signs, movie):
    current = (words, signs)
    checked, inverses = [], []
    for step in movie:
        face = tuple(map(tuple, step["face"]))
        assert {d[0] for d in face}.isdisjoint({d[0] for d in HIT_EDGE})
        before_words, before_signs = current
        restored_runs = []
        if step["kind"] == "II":
            child, remaining, sides, levels, inverse = remove_bigon(*current, face)
            assert dict(step["removed_signs"]) == inverse[0]
            old = words_from(step["inverse_restores_old_words"])
            assert tuple(w for w in old if w) == before_words
            current = child, remaining
            inverses.append((face, inverse))
            restored_runs = [(owner, rotate(a, 2), b, visits)
                             for (owner, a, b), visits in inverse[1].items()]
        else:
            assert step["kind"] == "III"
            child, sides, levels = triangle(*current, face)
            inverse_face = tuple(map(tuple, step["inverse_face"]))
            assert {d[0] for d in inverse_face} == {d[0] for d in face}
            assert triangle(child, before_signs, inverse_face)[0] == before_words
            current = child, before_signs
            inverses.append((inverse_face, None))
        mates, faces = check_chart(*current)
        assert len(current[1]) == step["crossings_after"] and mates[HIT_EDGE[0]] == HIT_EDGE[1]
        assert owner_linking(*current)[0] == [[0, 1], [1, 0]]
        checked.append({
            "kind": step["kind"], "face": face, "crossings_after": len(current[1]),
            "faces_after": len(faces),
            "support_edges": [(owner, rotate(a, 2), b) for owner, a, b in sides],
            "support_edge_height_types": levels,
            "inverse_face": inverses[-1][0],
            "restored_runs_on_directed_edges": restored_runs,
        })
    recovered = current
    for face, inverse in reversed(inverses):
        if inverse is None:
            recovered = triangle(*recovered, face)[0], recovered[1]
        else:
            recovered = restore_bigon(*recovered, inverse, face)
        mates, _ = check_chart(*recovered)
        assert mates[HIT_EDGE[0]] == HIT_EDGE[1]
    assert recovered == (words, signs)
    return current, checked


def endpoint_disk(words, signs, disk):
    mates, faces = check_chart(words, signs)
    dot, knot = words
    assert len({c for c, _ in dot}) == len(dot)
    face_of = {dart: i for i, cycle in enumerate(faces) for dart in cycle}
    rim = {frozenset((rotate(a, 2), b)) for a, b in cyclic_pairs(dot)}
    passages = defaultdict(set)
    for a, b in mates.items():
        if frozenset((a, b)) not in rim:
            passages[face_of[a]].add(face_of[b])
    right = set()
    stack = [face_of[dot[0]]]
    while stack:
        face = stack.pop()
        if face not in right:
            right.add(face)
            stack.extend(passages[face] - right)
    assert all(face_of[b] in right and face_of[rotate(a, 2)] not in right
               for a, b in cyclic_pairs(dot))
    assert disk["side"] == "right" and disk["faces"] == {"right": len(right), "left": len(faces) - len(right)}

    heights = {tuple(d): z for d, z in disk["height_levels"]}
    arcs = [(a, b) for a, b in cyclic_pairs(knot) if face_of[rotate(a, 2)] in right]
    assert set(heights) == {d for arc in arcs for d in arc}
    assert {c for c, _ in heights} == {c for c, _ in dot}
    assert all(z == (1 if slot % 2 else -1) for (_, slot), z in heights.items())
    hits = [["slide", list(rotate(a, 2)), list(b), 1 if heights[a] > heights[b] else -1]
            for a, b in arcs if heights[a] * heights[b] < 0]
    assert hits == disk["hits"] == [["slide", *map(list, HIT_EDGE), 1]]
    assert disk["slide_hits"] == 1 and disk["feasible"]
    return {"right_faces": [face for i, face in enumerate(faces) if i in right],
            "in_disk_edges_and_endpoint_heights": [(rotate(a, 2), b, heights[a], heights[b]) for a, b in arcs],
            "positive_hit_edge": HIT_EDGE, "possible_parameter_along_edge": [1, 2]}


def rim_block(full_chart, movie, first_pair_after):
    words, signs = deletion(full_chart, (1, 2, 3))
    face = tuple(map(tuple, movie[0]["face"]))
    played = remove_bigon(words, signs, face)
    child, child_signs = played[:2]
    assert owner_linking(child, child_signs)[0] == owner_linking(words, signs)[0]
    pair, pair_signs = deletion(canonical_chart(child, child_signs), (0, 2))
    assert (pair, pair_signs) == first_pair_after
    _, boundary = check_chart(child, child_signs)
    next_face = tuple(map(tuple, movie[1]["face"]))
    assert next_face not in boundary
    actual, = [face for face in boundary if next_face[0] in face]
    assert actual == ((76, 3), (94, 2), (92, 3), (78, 2))
    assert next_face[1] in actual
    return {"first_supported_face": face, "first_blocked_step_number": 2, "second_pair_face": next_face,
            "second_actual_face_with_R": actual}


def main():
    source = pin(HERE / "e142_trefoil_gate.json", E142_SHA)
    full_chart, = [t["full_chart"] for t in source["turns"] if t["core_turn"] == 1]
    assert sha256(encoded(full_chart).encode()).hexdigest() == POSITIVE_CHART_SHA
    witness = pin(HERE / "e145_positive_pair.json", E145_SHA)
    assert witness["source_sha256"] == E142_SHA
    assert witness["ordered_components"] == ["U1", "slide"]
    assert witness["omitted_components"] == ["U0", "U2", "gamma_u", "gamma_l"]
    assert witness["movie_word_slots"] == ["U0", "R", "U1", "slide", "gamma_u", "gamma_l"]
    original = deletion(full_chart, (1, 3))
    assert json.loads(encoded(canonical_chart(*original))) == witness["initial"]
    mates, _ = check_chart(*original)
    assert mates[HIT_EDGE[0]] == HIT_EDGE[1]
    assert len(original[1]) == witness["initial_crossings"] == 41
    endpoint, movie = kept_movie(*original, witness["movie"])
    assert json.loads(encoded(canonical_chart(*endpoint))) == witness["endpoint"]
    assert len(endpoint[1]) == witness["final_crossings"] == 9
    assert dict(Counter(step["kind"] for step in movie)) == witness["move_counts"] == {"II": 16, "III": 3}
    disk = endpoint_disk(*endpoint, witness["disk"])
    first_face = tuple(map(tuple, witness["movie"][0]["face"]))
    first_pair_after = remove_bigon(*original, first_face)[:2]
    print(encoded({
        "task": "E148", "E142_receipt_sha256": E142_SHA, "E145_receipt_sha256": E145_SHA,
        "positive_full_chart_sha256": POSITIVE_CHART_SHA, "deletion_component_order": ["U1", "slide"],
        "movie": movie, "inverse_recovers_identical_pair": True,
        "disk": disk, "first_blocked_pair_step_with_R": rim_block(full_chart, witness["movie"], first_pair_after),
    }))


if __name__ == "__main__":
    main()

