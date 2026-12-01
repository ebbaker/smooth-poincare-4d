"""Verify the five-component E106 movie and disk without a search or packages."""

from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import runpy

HERE = Path(__file__).resolve().parent
SSR = HERE.parents[1] / "02_standard_sphere_recognition/numerics/codex"
SOURCE = SSR / "row1_lower_strip/receipt.json"
DIGEST = "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd"
READER = runpy.run_path(str(SSR / "row1_dot_boundary/replay.py"))
Diagram, rotate, cut_sides = (READER[name] for name in ("Diagram", "rotate", "cut_sides"))
NAMES = ("U0", "U1", "R", "m", "gamma_u", "gamma_l")
START, END = (-1, 0), (-2, 0)


def connected(mates):
    reached = set()
    pending = [min(mates)]
    while pending:
        dart = pending.pop()
        if dart in reached:
            continue
        reached.add(dart)
        pending.append(mates[dart])
        if dart not in (START, END):
            pending.append(rotate(dart, 1))
    return reached == set(mates)


def start_charts():
    raw = SOURCE.read_bytes()
    assert sha256(raw).hexdigest() == DIGEST
    source = json.loads(raw)
    assert source["ordered_components"] == ["U0", "U1", "U2", "m", "gamma_u", "gamma_l"]
    full = Diagram.read(source["chart_in_raw_slots_and_inherited_printed_arrows"])
    visits = ((), *full.words[1:])
    totals = Counter(label for word in visits for label, _ in word)
    retained = {label: sign for label, sign in full.signs.items() if totals[label] == 2}
    words = [tuple(dart for dart in word if dart[0] in retained) for word in visits]
    return full, full.rebuild(words, retained)


def erase(diagram, slot, interval):
    """Remove only the uniform-height strand, keeping its two terminal darts."""
    assert interval
    assert len({d[1] % 2 for d in interval}) == 1
    original = diagram.words[slot]
    first = original.index(interval[0])
    original = original[first:] + original[:first]
    assert original[:len(interval)] == interval
    labels = {d[0] for d in interval}
    short = tuple(d for d in original[len(interval):] if d[0] not in labels)
    words = tuple(short if i == slot else tuple(d for d in word if d[0] not in labels)
                  for i, word in enumerate(diagram.words))
    assert all(after for before, after in zip(diagram.words, words, strict=True) if before)
    gap = rotate(short[-1], 2), short[0]
    edges = [(rotate(d, 2), e) for word in words
             for d, e in zip(word, word[1:] + word[:1]) if (rotate(d, 2), e) != gap]
    edges.extend(((gap[0], START), (gap[1], END)))
    mates = dict(edges + [(b, a) for a, b in edges])
    assert len(mates) == 2 * len(edges) and connected(mates)
    signs = {label: sign for label, sign in diagram.signs.items() if label not in labels}

    faces = {}
    face_count = 0
    for initial in sorted(mates):
        if initial in faces:
            continue
        dart = initial
        while dart not in faces:
            faces[dart] = face_count
            other = mates[dart]
            dart = other if other in (START, END) else rotate(other, -1)
        assert dart == initial
        face_count += 1
    assert face_count == len(signs) + 1
    return words, mates, signs, faces


def detour(diagram, slot, interval, path):
    erased = erase(diagram, slot, interval)
    words, mates, old_signs, faces = erased
    signs = old_signs.copy()
    outward = {rotate(d, 2) for word in words for d in word}
    face = faces[START]
    visited = {face}
    over = interval[0][1] % 2
    insertions, replacement = {}, []
    for label, dart in enumerate(path, start=max(diagram.signs) + 1):
        other = mates[dart]
        assert {dart, other}.isdisjoint({START, END}) and faces[dart] == face
        face = faces[other]
        assert face not in visited
        visited.add(face)
        fixed_slot = 0 if over else 1
        moved_slot = (fixed_slot - 1 if dart in outward else fixed_slot + 1) % 4
        departure = dart if dart in outward else other
        assert departure in outward and departure not in insertions
        insertions[departure] = label, fixed_slot
        replacement.append((label, moved_slot))
        under_slot, over_slot = (fixed_slot, moved_slot) if over else (moved_slot, fixed_slot)
        signs[label] = 1 if (over_slot - under_slot) % 4 == 3 else -1
    assert face == faces[END]
    rebuilt = []
    for word in words:
        entries = []
        for dart in word:
            entries.append(dart)
            extra = insertions.get(rotate(dart, 2))
            if extra is not None:
                entries.append(extra)
        rebuilt.append(tuple(entries))
    rebuilt[slot] += tuple(replacement)
    child = diagram.rebuild(rebuilt, signs)
    # Erasing the new interval exposes the identical marked complement.
    # The inverse reinserts the saved old projected interval in the same slab.
    assert erase(child, slot, tuple(replacement)) == erased
    return child, {"component": NAMES[slot], "level": "over" if over else "under",
                   "fixed_ends": [mates[START], mates[END]], "dual_path": path,
                   "inverse_restores_old_interval": interval, "new_interval": replacement}


def reidemeister(diagram, face):
    assert face in diagram.faces(-1)
    labels = {dart[0] for dart in face}
    assert len(labels) == len(face)
    heights = sorted(d[1] % 2 + diagram.mate[d][1] % 2 for d in face)
    if len(face) == 2:
        assert heights == [0, 2]
        assert sum(diagram.signs[label] for label in labels) == 0
        words = tuple(tuple(d for d in word if d[0] not in labels) for word in diagram.words)
        signs = {label: sign for label, sign in diagram.signs.items() if label not in labels}
        child = diagram.rebuild(words, signs)
        return child, {"face": face, "removed_signs": sorted((l, diagram.signs[l]) for l in labels),
                       "inverse_restores_old_words": diagram.words}
    assert len(face) == 3 and heights == [0, 1, 2]
    child = diagram.triangle(face, -1)
    inverse, = (f for f in child.faces(-1) if len(f) == 3 and {d[0] for d in f} == labels
                and sorted(d[1] % 2 + child.mate[d][1] % 2 for d in f) == [0, 1, 2]
                and child.triangle(f, -1) == diagram)
    return child, {"face": face, "inverse_face": inverse}


def disk(diagram, levels):
    sides, sizes = cut_sides(diagram)
    rim = {label for label, _ in diagram.words[2]}
    assert len(rim) == len(diagram.words[2])
    assert all(diagram.slots()[rotate(d, 1)] != 2 for d in diagram.words[2])
    edges = [(i, a, b) for i, word in enumerate(diagram.words) if i != 2
             for a, b in zip(word, word[1:] + word[:1])
             if sides[rotate(a, 2)] == "right"]
    vertices = {d for _, a, b in edges for d in (a, b)}
    assert set(levels) == vertices and all(levels.values())
    for dart, level in levels.items():
        label, slot = dart
        if label in rim:
            assert (level > 0) == bool(slot % 2)
        else:
            other, = (e for e in vertices if e[0] == label and e != dart)
            assert (level > levels[other]) == bool(slot % 2)

    hits = [(NAMES[i], rotate(a, 2), b, -1 if levels[b] > 0 else 1)
            for i, a, b in edges if levels[a] * levels[b] < 0]
    assert Counter(kind for kind, _, _, _ in hits) == {"m": 4, "gamma_u": 1}
    assert sorted(s for kind, _, _, s in hits if kind == "m") == [-1, -1, 1, 1]
    assert [s for kind, _, _, s in hits if kind == "gamma_u"] == [-1]
    return {"faces_by_side": sizes, "side": "right", "heights": sorted(levels.items()),
            "signed_hits_departure_to_arrival": hits, "U1_and_gamma_l_hits": [0, 0]}


def main():
    raw_witness = (HERE / "witness.json").read_bytes()
    witness = json.loads(raw_witness)
    full, chart = start_charts()
    assert len(chart.signs) == 83
    first = (3, 3), (73, 0)
    blocked_face, = (f for f in chart.faces(-1) if first[0] in f)
    assert blocked_face == ((3, 3), (43, 0), (72, 0), (73, 0))
    assert chart.slots()[(72, 3)] == chart.slots()[(43, 0)] == 4
    first_joint = tuple(map(tuple, witness["moves"][0]))
    split_faces = tuple(f for f in full.faces(-1) if set(f).intersection(first_joint))
    assert split_faces == (((38, 0), (61, 0), (39, 1)), ((38, 1), (39, 0), (41, 1)))
    assert full.slots()[(38, 1)] == full.slots()[(39, 1)] == 0
    records = []
    kinds = Counter()
    for raw in witness["moves"]:
        if raw[0] == "detour":
            _, slot, interval, path = raw
            chart, record = detour(chart, slot, tuple(map(tuple, interval)), tuple(map(tuple, path)))
            kind = "detour"
        else:
            chart, record = reidemeister(chart, tuple(map(tuple, raw)))
            kind = {2: "II", 3: "III"}[len(raw)]
        assert connected(chart.mate) and len(chart.faces(-1)) == len(chart.signs) + 2
        assert all(chart.words[1:]) and not chart.words[0]
        kinds[kind] += 1
        records.append({"move": kind, "crossings_after": len(chart.signs), **record})
    assert len(chart.signs) == 25 and len(records) == 28
    assert kinds == {"II": 14, "III": 2, "detour": 12}
    assert chart.words == tuple(tuple(map(tuple, w)) for w in witness["final_words"])
    graph = disk(chart, {tuple(d): z for d, z in witness["height_levels_on_right"]})
    result = {
        "task": "E106", "date": "2026-12-01", "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex", "actual_model_and_effort": "unavailable",
        "request_baseline": "726be8d", "source_sha256": DIGEST,
        "witness_sha256": sha256(raw_witness).hexdigest(), "retained": NAMES[1:],
        "initial_crossings": 83, "final_crossings": 25,
        "E103_first_support_blocked": blocked_face,
        "E106_first_support_after_restoring_U0": split_faces,
        "number_of_moves_by_kind": dict(kinds),
        "movie": records, "right_disk": graph,
    }
    print(json.dumps(result, separators=(",", ":")))


if __name__ == "__main__":
    main()
