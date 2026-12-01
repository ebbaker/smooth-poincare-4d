"""SSR-E03cs: build the two closed arcs and check their six deletions."""

from collections import Counter, defaultdict
from hashlib import sha256
import json
from pathlib import Path
import runpy


BASE = Path(__file__).resolve().parents[1]
REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_PIERCED_20261201.md"
CHART = "row1_move4_face_replay/receipt.json"
DISK = "row1_cap2_upper_disk/receipt.json"
PARSER = "row1_cap2_upper_disk/independent/replay.py"
STRIP = "row1_lower_strip/receipt.json"
PUSH = "row1_dot_push_check/receipt.json"
PINS = {
    REQUEST: "b86b17e782399444782188bce49d3200f755833db889e7f48475ac18ff662bd1",
    CHART: "0c3df4ff655b9d172f6e03c5a3ab18542faa1b2c0ef473b92f64791a6132e06e",
    DISK: "9ff4512c258daf0510030e440303b305bf6f8099a2aba63a8ae7b17a55214e96",
    PARSER: "f9017832a9446c041b164ec45faeb12533d4c699927a3047f885fa8a2af9cda4",
    STRIP: "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd",
    PUSH: "785d6af75b813959b4413db5680a0efdfe3978f85174a502e035b42fa886f5ee",
}
# Label 11s is the additional crossing on the returning negative spoke.
DELETIONS = (
    ("RII", (("11", 0), ("11s", 1))),
    ("RII", (("34", 1), ("48", 0))),
    ("RI", (("2", 3),)),
    ("RI", (("22", 1),)),
    ("RII", (("0", 3), ("45", 2))),
    ("RI", (("21", 2),)),
)


def read(name):
    return json.loads((BASE / name).read_bytes())


def segment(word, first, last):
    i = word.index(first)
    shifted = word[i:] + word[:i]
    return shifted[:shifted.index(last) + 1]


def signed_closures(chart, disk, parser):
    twins, arrows, cycles = parser["chart_darts"](chart)
    curl, corners, lobes, interior = parser["lobe_geometry"](twins, arrows, cycles)
    assert (len(twins) // 4, curl, corners) == (53, [0, -1], [1, 3])
    height = {tuple(d): h for d, h in disk["heights"]}

    def hit(i, normal, name):
        record = disk["punctures"][i - 1]
        a, b = map(tuple, record["edge"])
        assert interior[a, b] == (name, normal)
        assert (height[a], height[b]) == (1, -1)
        assert record["sign"] == -normal and record["parameter"] == [1, 2]
        return a, b

    def material(name, first_hit, last_hit):
        word = segment(cycles[name], first_hit[1], last_hit[0])
        hit_edges = {tuple(map(tuple, p["edge"])) for p in disk["punctures"]}
        assert not hit_edges.intersection(zip(word, word[1:]))
        return word

    a2, a3 = hit(2, 1, "I0"), hit(3, -1, "I0")
    b5, b6 = hit(5, 1, "m"), hit(6, -1, "m")
    assert (a2[1], a3[0], b5[1], b6[1]) == ((11, 0), (4, 3), (46, 0), (3, 0))
    a = material("I0", a2, a3)
    b = material("m", b6, b5)
    a_rim = segment(cycles["I1"], (4, 0), (11, 1))
    b_rim = segment(cycles["I1"], (46, 1), (3, 3))
    overlap = tuple(d for d in a_rim if d in b_rim)
    assert overlap == ((46, 1), (11, 1))
    depart = parser["rotate"](overlap[0])
    assert twins[depart] == overlap[1]
    face_of, faces = parser["faces"](twins)
    up_lobe, = [lobe for lobe in lobes if lobe["normal"] == 1]
    assert faces[face_of[depart]] in up_lobe["faces"]

    # The elbow at each of 4, 11, 3 and 46 joins its own collar to its
    # material branch without a self-crossing. At 11 the positive collar
    # still crosses both negative branches. At 46 the collars stay separate.
    assert not {46, 4}.intersection(d[0] for d in b)
    assert 3 not in {d[0] for d in a + a_rim}
    a_visits = [d for d in a + a_rim if d[0] not in (4, 46) and d != (11, 1)]
    b_visits = [d for d in b + b_rim if d[0] not in (3, 46)]
    multiplicity = Counter(d[0] for d in a_visits + b_visits)
    assert max(multiplicity.values()) == 2
    assert {n for n, k in multiplicity.items() if k == 2} == {
        0, 2, 5, 11, 17, 21, 22, 34, 45, 48,
    }
    sign = {n: -arrows[n, 0][1] * arrows[n, 1][1] for n in multiplicity}
    assert {d: height[d] for d in ((2, 1), (3, 0), (4, 3), (11, 0), (22, 0),
                                  (34, 0), (45, 0), (46, 0), (48, 0))} == {
        (2, 1): 1, (3, 0): -1, (4, 3): 1, (11, 0): -1, (22, 0): -1,
        (34, 0): -1, (45, 0): -1, (46, 0): -1, (48, 0): -1,
    }

    def crossing_visits(visits):
        return [
            (str(n), "over" if slot % 2 else "under", sign[n])
            for n, slot in visits if multiplicity[n] == 2
        ]

    a_word = crossing_visits(a_visits)
    b_word = crossing_visits(b_visits)
    a_word.append(("11s", "under", -sign[11]))
    b_word.insert(b_word.index(("11", "over", sign[11])), ("11s", "over", -sign[11]))
    return (a_word, b_word), {
        "negative_material": a,
        "negative_cap": a_rim,
        "positive_material": b,
        "positive_cap": b_rim,
        "shared_cap_edge": (depart, overlap[1]),
    }


def diagram(words):
    by_crossing = defaultdict(list)
    rows = defaultdict(lambda: [None] * 4)
    offset = 0
    for word in words:
        for i, (label, height, sign) in enumerate(word):
            by_crossing[label].append((height, sign))
            # Incoming underpass is slot 0. Slot 1 or 3 is the overpass
            # arrow, determined by the chart's oriented sign convention.
            slot = 0 if height == "under" else 1 if sign == -1 else 3
            assert rows[label][slot] is None
            rows[label][slot] = offset + i
            rows[label][(slot + 2) % 4] = offset + (i + 1) % len(word)
        offset += len(word)

    assert all(sorted(h for h, _ in visits) == ["over", "under"]
               and len({s for _, s in visits}) == 1 for visits in by_crossing.values())
    edge_darts = defaultdict(list)
    for label, row in rows.items():
        assert None not in row
        for slot, edge in enumerate(row):
            edge_darts[edge].append((label, slot))
    assert all(len(ends) == 2 for ends in edge_darts.values())
    twins = {p: q for a, b in edge_darts.values() for p, q in ((a, b), (b, a))}

    def rotate(d):
        return d[0], (d[1] + 1) % 4

    seen = set()
    faces = []
    for first in sorted(twins):
        if first in seen:
            continue
        boundary, d = [], first
        while d not in seen:
            seen.add(d)
            boundary.append(d)
            d = twins[rotate(d)]
        assert d == first
        faces.append(tuple(boundary))
    # The two component words share crossings, so their drawing is connected.
    assert {x[0] for x in words[0]} & {x[0] for x in words[1]}
    assert len(faces) == len(rows) + 2
    return dict(sorted(rows.items())), faces


def reduce_diagram(words):
    steps = []
    for kind, face in DELETIONS:
        rows, faces = diagram(words)
        assert face in faces
        labels = {label for label, _ in face}
        assert len(labels) == len(face) == (1 if kind == "RI" else 2)
        if kind == "RII":
            first, second = face
            # A bigon side must stay over or stay under at both ends.
            assert (first[1] - second[1]) % 2 == 1
            signs = {s for word in words for label, _, s in word if label in labels}
            assert signs == {-1, 1}
        steps.append({"move": kind, "face": face, "crossings_before": len(rows)})
        words = tuple([visit for visit in word if visit[0] not in labels] for word in words)
        diagram(words)
    assert words == (
        [("5", "over", 1), ("17", "under", 1)],
        [("5", "under", 1), ("17", "over", 1)],
    )
    return steps, words


def main():
    for path, digest in PINS.items():
        assert sha256((BASE / path).read_bytes()).hexdigest() == digest, path
    parser = runpy.run_path(str(BASE / PARSER))
    chart = read(CHART)["spherogram_endpoint"]
    disk = read(DISK)["full"]["witnesses"][0]
    words, source_paths = signed_closures(chart, disk, parser)
    a, b = words
    b_labels = {label for label, _, _ in b}
    mixed = {label: (height, sign) for label, height, sign in a if label in b_labels}
    assert mixed == {
        "11": ("under", -1), "5": ("over", 1), "17": ("under", 1),
        "0": ("over", -1), "45": ("over", 1), "11s": ("under", 1),
    }
    assert sum(sign for _, sign in mixed.values()) == 2
    pd, _ = diagram(words)
    steps, terminal = reduce_diagram(words)
    terminal_pd, _ = diagram(terminal)

    strip = read(STRIP)
    push = read(PUSH)
    mark_names = [row["name"] for row in strip["material"]]
    assert len(mark_names) == len(set(mark_names)) == 21
    assert set(mark_names) == set(push["postband_mark_names"])
    marks = {row["name"]: row for row in strip["material"]}
    for i, component, sign in ((2, "U1", -1), (3, "U1", 1), (5, "m", -1), (6, "m", 1)):
        row = marks[f"disk-{i}"]
        assert (row["output_component"], row["inherited_disk_intersection_sign"]) == (component, sign)
    assert strip["with_belt_crossing_count"] == 128
    lineage = strip["retained_lineage"]["inherited"]
    assert len(lineage["interstage_moves"]) == 17
    half_twists = [b["half_twists"] for b in lineage["band_data"]]
    assert half_twists == [1, 1]
    assert len(strip["feet"]) == len(push["both_inverse_seams"]) == 2
    assert push["endpoint_track_in_time_order"] == ["Y", "Y", "X^-1", "Y^-1"]
    return {
        "task": "SSR-E03cs",
        "date": "2026-12-01",
        "timezone": "America/New_York",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra",
        "exact_serving_telemetry": "unavailable",
        "request_baseline": "6945e9e9c890",
        "input_sha256": PINS,
        "source_paths": source_paths,
        "closed_arc_words": words,
        "normalized_signed_pd": pd,
        "reduced_pair_linking": sum(sign for _, sign in mixed.values()) // 2,
        "reidemeister_deletions": steps,
        "terminal_words": terminal,
        "terminal_pd": terminal_pd,
        "terminal_type": "positive Hopf link",
        "point_push_track": push["endpoint_track_in_time_order"] + ["X"],
        "postband_names": mark_names,
        "postband_seams": push["both_inverse_seams"],
        "postband_band_half_twists": half_twists,
        "postband_handle_inventory": push["handle_inventory"],
        "reduced_scope": "ambient pair after forgetting the opposite material halves and spectators",
    }


if __name__ == "__main__":
    print(json.dumps(main(), indent=2, sort_keys=True))
