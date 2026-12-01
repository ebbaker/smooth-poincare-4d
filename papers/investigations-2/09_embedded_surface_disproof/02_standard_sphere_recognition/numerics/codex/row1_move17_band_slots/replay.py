"""SSR-E03ca. Locate the archived lower band at the completed joint level."""

from collections import Counter, deque
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE17_BAND_SLOTS_20261130.md"
WORD = "row1_move17_preparation/operations.json"
DRIVER = "row1_move17_preparation/search.py"
FEET = "row1_move5_feet/replay.py"
INPUTS = {
    REQUEST: "9dd81dcdc55461dc7d7f38588f3710581950f13b36adeaf16843da2b5d367098",
    WORD: "32c3dab17474e88cdefac7f766da97df654fa87143b326708e0075efce00aca6",
    DRIVER: "10cde12d46ddeaf4bdb8d246ce30230d9268e11f09fea0b629b26bfb67be792c",
}
for name, expected in INPUTS.items():
    assert sha256((BASE / name).read_bytes()).hexdigest() == expected, name

PREP = runpy.run_path(str(BASE / DRIVER))
READER = runpy.run_path(str(BASE / FEET))
M, raw, pack, show = (PREP[key] for key in ("M", "raw", "pack", "show"))


def reconstruct():
    rows = json.loads((BASE / WORD).read_bytes())
    operations = [(kind, tuple(map(pack, darts))) for kind, darts in rows]
    assert Counter(kind for kind, _ in operations) == {"III": 21, "birth": 12, "pure": 1}
    assert len(operations) == 34 and operations[0] == PREP["first"] and operations[-1][0] == "pure"
    state = PREP["initial"]
    for kind, darts in operations:
        neighborhood = PREP["neighborhood"](state[0])
        if kind == "pure":
            assert (kind, darts) == PREP["literal"](state, neighborhood)
        elif kind == "III":
            assert (kind, M["cycle"](darts)) in PREP["admissible_existing"](state, neighborhood)
        else:
            assert (kind, darts) in PREP["births"](state, neighborhood)
        state = PREP["apply"](state, (kind, darts))
        assert PREP["receiving"](state, kind == "pure")
        projection = PREP["projection"](state[0], kind == "pure")
    chart = state[0]
    assert len(chart[0]) == 436
    assert len(projection) == 40
    stage = PREP["movie"]["search"]["moves"][-1]["diagram"]
    stored_pure = set(PREP["surviving"].values())
    for saved, joint in zip(stage["component_entries_by_live_slot"], M["emit"](chart)["component_entries_by_live_slot"][:2],
                            strict=True):
        assert M["cycle"](tuple(PREP["surviving"][pack(d)] for d in saved)) == M["cycle"](
            tuple(pack(d) for d in joint if pack(d) in stored_pure)
        )
    return state, projection, stage


def pure_band(stage):
    movie = PREP["movie"]
    witness, = movie["search"]["endpoint_maps"]
    assert witness == PREP["reference"]["signed_endpoint_map"]
    stored = movie["input"]["stored_intermediate"]
    signed_map = READER["signed_endpoint_map"](READER["Diagram"](stage), READER["Diagram"](stored), witness)
    to_stored = {pack(d): pack(e) for d, e in signed_map.items()}
    to_saved = {e: d for d, e in to_stored.items()}
    assert len(to_stored) == len(to_saved) == 40
    band = movie["input"]["bands"][1]
    assert band["spec"] == "0a05_0_1" and band["half_twists"] == 1 and not band["strand_under_band"]
    assert band["slots"] == [[1, 1], [2, 2]]
    first, second = map(pack, band["slots"])
    stored_twins, _ = M["parse"](stored)
    stored_interior = first, stored_twins[second]
    assert tuple(map(show, stored_interior)) == ([1, 1], [0, 3])
    interior_darts = tuple(to_saved[d] for d in stored_interior)
    assert tuple(map(show, interior_darts)) == ([0, 1], [2, 3])
    saved_twins = PREP["pure"][1][0]
    face, = [f for f in raw.walk_faces(saved_twins) if interior_darts[0] in f]
    assert interior_darts[1] in face
    stored_face, = [f for f in raw.walk_faces(stored_twins) if first in f]
    assert M["cycle"](tuple(to_stored[d] for d in face)) == M["cycle"](stored_face)
    assert all(to_stored[PREP["pure"][1][0][d]] == stored_twins[e] for d, e in to_stored.items())
    return band, face, interior_darts, to_stored


def foot_material(state, interior_darts):
    (twins, arrows), points, bounds = state
    lift = PREP["surviving"]
    result, interior_joint = [], []
    for i, name, dart, (lo, hi) in zip(PREP["foot_ids"], PREP["foot_names"], interior_darts, bounds, strict=True):
        start, end = raw.side(twins, lift[dart], PREP["surviving_bases"])
        foot, center = points[i]
        interior, = {foot, twins[foot]} & set(start)
        assert end == lift[PREP["pure"][1][0][dart]]
        assert arrows[interior] == PREP["pure"][1][1][dart]
        if interior == foot:
            interior_center, interior_bounds = center, (lo, hi)
        else:
            interior_center, interior_bounds = 1 - center, (1 - hi, 1 - lo)
        assert 0 < interior_bounds[0] < interior_center < interior_bounds[1] < 1
        result.append({
            "name": name, "saved_interior_dart": show(dart),
            "joint_edge_in_printed_direction": [show(foot), show(twins[foot])],
            "joint_printed_center": M["rational"](center),
            "joint_printed_closed_interval": list(map(M["rational"], (lo, hi))),
            "joint_edge_in_band_side_direction": [show(interior), show(twins[interior])],
            "joint_band_side_center": M["rational"](interior_center),
            "joint_band_side_closed_interval": list(map(M["rational"], interior_bounds)),
            "pure_printed_center": [1, 2], "pure_printed_closed_interval": [[5, 12], [7, 12]],
        })
        interior_joint.append(interior)
    second = result[-1]
    assert points[PREP["names"].index("Lminus")] == (points[PREP["foot_ids"][1]][0], bounds[1][1])
    second["Lminus_endpoint"] = {"printed": "upper", "band_side": "lower"}
    return result, interior_joint


def refined_search(state, pure_face, interior_joint):
    (twins, arrows), points, bounds = state
    joint_faces = tuple(raw.walk_faces(twins))
    face_of = {d: f for f in joint_faces for d in f}
    source, target = map(face_of.__getitem__, interior_joint)
    band_boundary = {
        d for p in pure_face for d in raw.side(twins, PREP["surviving"][p], PREP["surviving_bases"])[0]
    }
    assert set(interior_joint) <= band_boundary
    distances = {source: 0}
    path_counts = {source: 1}
    parent = {}
    queue = deque([source])
    while queue:
        face = queue.popleft()
        for edge in face:
            if abs(arrows[edge]) < 3:
                continue
            across = face_of[twins[edge]]
            if across not in distances:
                distances[across] = distances[face] + 1
                path_counts[across] = 0
                parent[across] = face, edge
                queue.append(across)
            if distances[across] == distances[face] + 1:
                # Each outgoing dart represents one directed subedge sequence.
                path_counts[across] += path_counts[face]
    reachable = set(distances)
    boundary = {d for f in reachable for d in f if abs(arrows[d]) < 3}
    assert boundary <= band_boundary, "refined component has a boundary in a different pure face"
    report = {
        "source_joint_face_raw": list(map(show, source)),
        "target_joint_face_raw": list(map(show, target)),
        "pure_boundary_joint_raw_edges": [[show(d), show(twins[d])] for d in sorted(band_boundary)],
        "reachable_pure_boundary_joint_raw_edges": [[show(d), show(twins[d])] for d in sorted(boundary)],
        "reachable_joint_faces": [
            {"raw": list(map(show, face)), "distance": distances[face], "shortest_directed_sequences": path_counts[face]}
            for face in sorted(reachable)
        ],
        "same_pure_face_and_connected": target in reachable,
    }
    if target not in reachable:
        return report
    assert boundary == band_boundary
    normalized, _ = M["normalized"](state[0])
    cuts = []
    face = target
    while face != source:
        prev, d = parent[face]
        mate = twins[d]
        named_points = []
        for name, (dart, t) in zip(PREP["names"], points, strict=True):
            if dart in (d, mate):
                named_points.append({"name": name, "coordinate": M["rational"](t if dart == d else 1 - t)})
        intervals = []
        for name, i, (lo, hi) in zip(PREP["foot_names"], PREP["foot_ids"], bounds, strict=True):
            dart, _ = points[i]
            if dart in (d, mate):
                bounds_from_d = (lo, hi) if dart == d else (1 - hi, 1 - lo)
                intervals.append({"name": name, "closed_interval": list(map(M["rational"], bounds_from_d))})
        cuts.append({
            "from_face_raw": list(map(show, prev)), "to_face_raw": list(map(show, face)),
            "directed_edge_raw": [show(d), show(mate)],
            "directed_edge_normalized": [show(normalized[d]), show(normalized[mate])],
            "spectator": M["COMPONENTS"][abs(arrows[d]) - 1], "signed_arrow_at_departure_dart": arrows[d],
            "named_points_on_cut_edge": named_points, "closed_intervals_on_cut_edge": intervals,
        })
        face = prev
    walk = list(reversed(cuts))
    return report | {
        "minimum_spectator_cuts": distances[target],
        "number_of_shortest_directed_subedge_sequences": path_counts[target],
        "witness": walk,
        "spectator_counts_in_witness": Counter(edge["spectator"] for edge in walk),
        "all_witness_cut_edges_clear_of_names_and_intervals": not any(
            edge["named_points_on_cut_edge"] or edge["closed_intervals_on_cut_edge"] for edge in walk
        ),
    }


def replay():
    state, projection, stage = reconstruct()
    band, pure_face, interior_darts, to_stored = pure_band(stage)
    feet, interior_joint = foot_material(state, interior_darts)
    graph = refined_search(state, pure_face, interior_joint)
    return {
        "task": "SSR-E03ca", "date": "2026-11-30", "timezone": "America/New_York",
        "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
        "request_baseline": "9e102441525e", "source_sha256": sha256(Path(__file__).read_bytes()).hexdigest(),
        "input_sha256": INPUTS | PREP["INPUTS"] | {FEET: sha256((BASE / FEET).read_bytes()).hexdigest()},
        "scope": "Static projected lower band core in one joint chart",
        "terminal_joint_crossings": len(state[0][0]) // 4,
        "pure_stage_1_index": 16, "checked_pure_darts": 40, "checked_pure_arrows": 2,
        "raw_to_saved_pure_darts": projection,
        "signed_saved_to_stored_dart_map": [[show(d), show(e)] for d, e in sorted(to_stored.items())],
        "stored_arrow_multipliers": [1, -1],
        "encoded_band": band["spec"], "positive_half_twists": band["half_twists"],
        "stored_band_top_slots": band["slots"], "stored_dual_face_walk": band["witness"]["dual_face_path"],
        "saved_pure_band_face": list(map(show, pure_face)),
        "stored_pure_band_face": list(map(show, M["cycle"](tuple(to_stored[d] for d in pure_face)))),
        "feet": feet, "graph": graph,
    }


if __name__ == "__main__":
    print(json.dumps(replay(), indent=2, sort_keys=True))
