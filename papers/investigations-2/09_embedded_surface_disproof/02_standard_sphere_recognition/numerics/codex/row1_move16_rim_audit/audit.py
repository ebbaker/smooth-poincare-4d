"""SSR-E03bq. Static audit of the selected signed move-16 endpoint."""

from collections import Counter
from hashlib import sha256
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
WORD = "row1_move16_preparation/word.json"
STAGE = "row1_movie/stage_1.json"
REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE16_RIM_20261130.md"
INPUTS = {
    WORD: "9a9e7f56f285243fa221401510a77209c2fabb1ca3344a0b9338062e93443a60",
    STAGE: "af35b3abf265d7931dd1b65b21033444e5a32b6dadfd0fbb295d71b5005b726f",
    REQUEST: "3b160e53f6c7205863102c615d99016e131fc232649e8be4dcd5ee9b0ed011ad",
}
COMPONENTS = ("I0", "I1", "m", "gamma_u")


def label(dart):
    return list(divmod(dart, 4))


def encode(dart):
    crossing, slot = dart
    return 4 * crossing + slot


def rotate(dart, turn):
    return (dart & ~3) + ((dart + turn) & 3)


def sign(arrows, dart):
    base = dart & ~3
    return 1 if (arrows[base] > 0) != (arrows[base + 1] > 0) else -1


def plane_map(diagram):
    edges, arrows, cycles = {}, {}, []
    for crossing, row in zip(diagram["crossing_labels"], diagram["pd"], strict=True):
        for slot, edge in enumerate(row):
            edges.setdefault(edge, []).append(4 * crossing + slot)
    twins = {}
    for d, e in edges.values():
        twins[d], twins[e] = e, d
    for color, entries in enumerate(diagram["component_entries_by_live_slot"], 1):
        cycles.append(tuple(map(encode, entries)))
        for d in cycles[-1]:
            assert d not in arrows and (d ^ 2) not in arrows
            arrows[d], arrows[d ^ 2] = color, -color
        cycle = cycles[-1]
        assert all(twins[d ^ 2] == e for d, e in zip(cycle, cycle[1:] + cycle[:1], strict=True))
    assert twins.keys() == arrows.keys()
    assert all(arrows[d] == -arrows[e] for d, e in twins.items())
    assert [sign(arrows, 4 * c) for c in diagram["crossing_labels"]] == diagram["crossing_signs"]
    assert diagram["isolated_unknots"] == 0
    return twins, arrows, cycles


def face_cycles(twins):
    unseen = set(twins)
    faces = []
    while unseen:
        start = dart = min(unseen)
        cycle = []
        while dart in unseen:
            unseen.remove(dart)
            cycle.append(dart)
            dart = twins[rotate(dart, 1)]
        assert dart == start
        faces.append(tuple(cycle))
    return faces


def side_darts(twins, start, retained):
    path = [start]
    finish = twins[start]
    while finish not in retained:
        path.append(finish ^ 2)
        finish = twins[path[-1]]
    return path, finish


def disk_faces(twins, sides, faces):
    face_of = {d: face for face in faces for d in face}
    rim = {d for side in sides for d in side}
    assert len(rim) == sum(map(len, sides))
    assert len({d // 4 for d in rim}) == len(rim), "rim repeats a vertex"
    reverse = {twins[d] for d in rim}
    assert rim.isdisjoint(reverse)
    interior = {face_of[d] for d in rim}
    collar = {face_of[d] for d in reverse}
    queue = list(interior)
    for face in queue:
        for d in face:
            other = face_of[twins[d]]
            if d not in rim | reverse and other not in interior:
                interior.add(other)
                queue.append(other)
    assert interior.isdisjoint(collar)
    internal = {d for face in interior for d in face} - rim
    assert all(twins[d] in internal for d in internal)
    interior_crossings = sorted({d // 4 for d in internal} - {d // 4 for d in rim})
    vertex_count = len(rim) + len(interior_crossings)
    edge_count = len(rim) + len(internal) // 2
    assert vertex_count - edge_count + len(interior) == 1
    return interior, collar, internal, interior_crossings


def arc_paths(twins, arrows, internal, boundary_ends):
    unchecked = set(internal)
    open_paths, closed_paths = [], []
    for start in boundary_ends:
        if start not in unchecked:
            continue
        path = []
        d = start
        while True:
            e = twins[d]
            assert d in unchecked and e in unchecked
            unchecked.difference_update((d, e))
            path.append((d, e))
            if e in boundary_ends:
                break
            d = e ^ 2
        open_paths.append(path)
    while unchecked:
        start = d = min(unchecked)
        path = []
        while d in unchecked:
            e = twins[d]
            unchecked.difference_update((d, e))
            path.append((d, e))
            d = e ^ 2
        assert d == start
        closed_paths.append(path)
    rows = []
    for path in (*open_paths, *closed_paths):
        assert len({arrows[d] for d, _ in path}) == 1
        chart_arrow = arrows[path[0][0]]
        printed_path = path if chart_arrow < 0 else [(e, d) for d, e in reversed(path)]
        rows.append({
            "component": COMPONENTS[abs(chart_arrow) - 1],
            "closed": path in closed_paths,
            "path_in_printed_direction": [[label(d), label(e)] for d, e in printed_path],
        })
    return rows


def bigon_tests(faces, interior, collar, twins, arrows, endpoint):
    rows = []
    for face in faces:
        if len(face) != 2:
            continue
        corners = {d // 4 for d in face}
        signs = [sign(arrows, d) for d in face]
        parities = [d & 1 for d in face]
        consistent_heights = all((d & 1) == (twins[d] & 1) for d in face)
        marked = [row["mark"] for row in endpoint["marks"]
                  if row["dart_raw"][0] in corners or row["mate_raw"][0] in corners]
        intervals = [name for name, interval in endpoint["lower_attaching_intervals"].items()
                     if any(dart[0] in corners for piece in interval["raw"]
                            for dart in piece["directed_joint_edge"])]
        rows.append({
            "region": "interior" if face in interior else "whole_edge_collar" if face in collar else "outside",
            "face_raw": list(map(label, face)), "crossing_signs": signs, "corner_parities": parities,
            "material_names_on_affected_edges": marked, "closed_feet_on_affected_edges": intervals,
            "affected_edges_empty": not (marked or intervals),
            "deletion_legal": len(corners) == 2 and signs[0] != signs[1] and parities[0] != parities[1]
            and consistent_heights,
        })
    return rows


def audit():
    for file, expected in INPUTS.items():
        assert sha256((BASE / file).read_bytes()).hexdigest() == expected, file
    endpoint = json.loads((BASE / WORD).read_bytes())["endpoint"]
    stages = json.loads((BASE / STAGE).read_bytes())["search"]["moves"]
    twins, arrows, cycles = plane_map(endpoint["endpoint_raw"])
    pure_twins, pure_arrows, pure_cycles = plane_map(stages[14]["diagram"])
    to_pure = {encode(raw): encode(pure) for raw, pure in endpoint["raw_to_pure"]}
    from_pure = {p: d for d, p in to_pure.items()}
    assert len(to_pure) == len(from_pure) == len(pure_twins) == 48
    assert from_pure.keys() == pure_twins.keys() and endpoint["stage_index"] == 14
    for dart, pure in to_pure.items():
        path, mate = side_darts(twins, dart, to_pure)
        assert to_pure[mate] == pure_twins[pure]
        assert all(arrows[d] == pure_arrows[pure] for d in path)
    for cycle, saved in zip(cycles[:2], pure_cycles, strict=True):
        projected = tuple(to_pure[d] for d in cycle if d in to_pure)
        shift = projected.index(saved[0])
        assert projected[shift:] + projected[:shift] == saved

    corners = [from_pure[encode(d)] for d in stages[15]["supporting_faces"][0]]
    side_rows = [side_darts(twins, d, to_pure) for d in corners]
    sides = [path for path, _ in side_rows]
    assert all(finish == rotate(corners[i - 1], 1) for i, (_, finish) in enumerate(side_rows))
    assert list(map(len, sides)) == [9, 1, 1]
    faces = face_cycles(twins)
    assert len(faces) + len(twins) // 4 - len(twins) // 2 == 2
    interior, collar, internal, interior_crossings = disk_faces(twins, sides, faces)
    heights, visits, boundary_ends = Counter(), [], []
    for x in sides[0][:-1]:
        d = twins[x]
        a, = {rotate(d, 1), rotate(d, -1)} & internal
        other = COMPONENTS[abs(arrows[a]) - 1]
        higher = "I1" if d & 1 else other
        assert abs(arrows[d]) == 2 and other in ("m", "gamma_u")
        heights[(other, higher)] += sign(arrows, d)
        visits.append({
            "pure_visit_raw": label(d), "pure_arrow": arrows[d],
            "spectator": other, "interior_spectator_dart_raw": label(a),
            "spectator_arrow_at_interior_dart": arrows[a],
            "sign": sign(arrows, d), "higher_component": higher,
        })
        boundary_ends.append(a)
    assert len(visits) == 8 and len(heights) == 4 and set(heights.values()) == {1}
    arcs = arc_paths(twins, arrows, internal, boundary_ends)
    assert len(interior) == 5 and len(collar) == 10
    assert len(arcs) == 4 and all(not row["closed"] for row in arcs)
    assert not interior_crossings
    tests = bigon_tests(faces, interior, collar, twins, arrows, endpoint)
    assert len(tests) == 13 and not any(row["deletion_legal"] for row in tests)
    nearby = [row for row in tests if row["region"] != "outside"]
    assert len(nearby) == 2 and all(row["affected_edges_empty"] for row in nearby)
    assert [len(path) for path in sides] == endpoint["saved_move16_support"]["side_lengths"]
    return {
        "task": "SSR-E03bq", "date": "2026-11-30", "timezone": "America/New_York",
        "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
        "request_baseline": "455500f61110", "source_sha256": sha256(Path(__file__).read_bytes()).hexdigest(),
        "input_sha256": INPUTS, "scope": "selected terminal chart, static plane-map audit",
        "stage_1_index": 14, "pure_darts_checked": 48, "pure_arrows_checked": 2,
        "joint_darts": len(twins), "joint_arrows": len(cycles), "joint_faces": len(faces),
        "corners": list(map(label, corners)), "rim_side_lengths": list(map(len, sides)),
        "rim_edges": [[[label(d), label(twins[d])] for d in side] for side in sides],
        "interior_faces_raw": [list(map(label, face)) for face in sorted(interior)],
        "whole_edge_collar_faces_raw": [list(map(label, face)) for face in sorted(collar)],
        "interior_crossings": interior_crossings, "spectator_arcs": arcs,
        "rim_visits_in_side_order": visits,
        "signed_counts_on_long_side": [{"spectator": k[0], "higher_component": k[1], "signed_count": n}
                                       for k, n in sorted(heights.items())],
        "long_side": {
            "component": "I1", "first_dart": label(sides[0][0]), "last_mate": label(side_rows[0][1]),
            "first_corner_long_side_higher": bool(sides[0][0] & 1),
            "last_corner_long_side_higher": bool(side_rows[0][1] & 1),
        },
        "bigon_tests": tests,
        "minimum_further_mixed_III_passages_at_long_side_corners": sum(map(abs, heights.values())),
    }


if __name__ == "__main__":
    print(json.dumps(audit(), indent=2))
