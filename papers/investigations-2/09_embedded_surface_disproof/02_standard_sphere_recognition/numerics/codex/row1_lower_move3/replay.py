"""Lift the third pure lower-cap move and compare the two cap disks."""

from collections import deque
from hashlib import sha256
import heapq
from importlib.metadata import version
from itertools import count, permutations
import json
from pathlib import Path
import runpy
import sys
import time

from spherogram.links import simplify
from spherogram.links.links_base import CrossingStrand as Dart


HERE = Path(__file__).resolve().parent
sys.dont_write_bytecode = True
LOWER = runpy.run_path(str(HERE.parent / "row1_lower_common" / "replay.py"))
MOVIE = LOWER["MOVIE"]
GAMMA = LOWER["LOWER"]
SLOTS = LOWER["SLOTS"]
dart_id = LOWER["dart_id"]
label_map = LOWER["label_map"]
json_value = LOWER["json_value"]
try_fixed = LOWER["try_fixed"]
SOURCES = {
    "lower_common": HERE.parent / "row1_lower_common" / "receipt.json",
    "upper_common": HERE.parent / "row1_upper_common" / "receipt.json",
    "stage_2": HERE.parent / "row1_movie" / "stage_2.json",
}
FIRST = ["RIII", [(16, 1), (11, 0), (1, 3)]]
MAX_DEPTH = 14
MAX_STATES = 6000
MAX_INVERSE = 2
MAX_SECONDS = 100


def reconstruct_start(archived, stage):
    _, _, _, outputs = MOVIE.certified_inputs()
    pure = [outputs[1]]
    live, isolated = [0, 1, 2], []
    for expected in stage["search"]["moves"][:5]:
        link, live, isolated = MOVIE.apply_move(pure[-1], expected["move"], live, isolated)
        assert json_value(MOVIE.diagram(link)) == expected["diagram"]
        assert live == expected["live_components"] and isolated == expected["isolated_components"]
        pure.append(link)

    link, _ = LOWER["BELTS"]["insert_transverse_circle"](pure[0], 10, 1)
    link = try_fixed(link, stage["search"]["moves"][0]["move"])
    assert json_value(MOVIE.diagram(link)) == archived["first_fixed_move"]["diagram"]
    for row in archived["repaired_trace"]:
        move = row["move"]
        if move[0] == "inverse_RII":
            assert move[-1] == [15, 16]
            link = LOWER["inverse_mixed_ii"](link, tuple(move[1]), tuple(move[2]))
        else:
            link = try_fixed(link, move)
        assert json_value(MOVIE.diagram(link)) == row["diagram"]
    LOWER["check_shadow"](link, pure[2])
    return link, pure


def local_faces(link, corners):
    """Find the pure face by gluing across gamma and take its edge-neighbor ring."""
    faces = link.faces()
    face_index = {d: i for i, face in enumerate(faces) for d in face}
    crossings = label_map(link)
    marked = {face_index[Dart(crossings[n], s)] for n, s in corners}
    interior = {min(marked)}
    pending = deque(interior)
    while pending:
        face_id = pending.popleft()
        for d in faces[face_id]:
            if d.crossing.strand_components[d.strand_index] != GAMMA:
                continue
            adjacent = face_index[d.opposite()]
            if adjacent not in interior:
                interior.add(adjacent)
                pending.append(adjacent)
    assert marked <= interior
    ring = {face_index[d.opposite()] for i in interior for d in faces[i]} - interior
    return faces, interior, ring


def side_paths(link, corners, pure_labels):
    crossings = label_map(link)
    paths = [
        LOWER["projected_path"](Dart(crossings[n], (s + 1) % 4).opposite(), pure_labels)
        for n, s in corners
    ]
    assert [path[-1] for path in paths] == list(corners[1:] + corners[:1])
    return paths


def insert_pair(link, first, second, pair):
    child = MOVIE.copy_with_splits(link)
    crossings = label_map(child)
    a, b = [Dart(crossings[n], s) for n, s in (first, second)]
    starts = [component[0] for component in child.link_components]
    simplify.reverse_type_II(child, a, b, *pair)
    for crossing in child.crossings:
        crossing._clear()
    child._orient_crossings([(s.crossing, (s.strand_index + 2) % 4) for s in starts])
    child._build_components(starts)
    child._check_crossing_orientations()
    return child


def mixed_neighbors(link, corners, pairs_used):
    faces, interior, ring = local_faces(link, corners)
    allowed = interior | ring
    face_rows = {frozenset(faces[i]) for i in allowed}

    for face in simplify.possible_type_III_moves(link):
        if frozenset(face) in face_rows and any(GAMMA in d.crossing.strand_components for d in face):
            move = ["RIII", list(map(dart_id, face))]
            yield try_fixed(link, move), move, pairs_used

    for i in sorted(allowed):
        face = faces[i]
        if len(face) != 2 or not all(GAMMA in d.crossing.strand_components for d in face):
            continue
        labels = [d.crossing.label for d in face]
        if len(set(labels)) == 2:
            move = ["RII", labels[0], sorted(labels)]
            child = try_fixed(link, move)
            if child is not None:
                yield child, move, pairs_used

    if pairs_used >= MAX_INVERSE:
        return
    pair = [17 + 2 * pairs_used, 18 + 2 * pairs_used]
    for i in sorted(allowed):
        face = faces[i]
        for a, b in permutations(face, 2):
            a_is_gamma = a.crossing.strand_components[a.strand_index] == GAMMA
            b_is_gamma = b.crossing.strand_components[b.strand_index] == GAMMA
            if a_is_gamma != b_is_gamma:
                first, second = dart_id(a), dart_id(b)
                child = insert_pair(link, first, second, pair)
                yield child, ["inverse_RII", first, second, pair], pairs_used + 1


def search(start, pure_input, saved_step):
    started = time.monotonic()
    corners = tuple(map(tuple, saved_step["move"][1]))
    pure_labels = set(label_map(pure_input))
    prepared = try_fixed(start, FIRST)
    assert prepared is not None
    faces, _, ring = local_faces(start, corners)
    assert any(set(map(dart_id, faces[i])) == set(FIRST[1]) for i in ring)
    agenda = []
    sequence = count()
    seen = {}
    candidates = admitted = expanded = 0
    best = None

    def enqueue(link, path, pairs_used):
        nonlocal candidates, admitted
        candidates += 1
        depth = len(path)
        key = (LOWER["shadow_key"](link, set(label_map(link))), pairs_used)
        previous = seen.get(key)
        if previous is not None and previous <= depth:
            return
        if admitted >= MAX_STATES:
            return
        LOWER["check_shadow"](link, pure_input)
        seen[key] = depth
        admitted += 1
        paths = side_paths(link, corners, pure_labels)
        occupancy = sum(len(side) - 1 for side in paths)
        score = (occupancy, pairs_used, depth, len(link.crossings))
        heapq.heappush(agenda, (score, next(sequence), link, path, key))

    enqueue(prepared, [FIRST], 0)
    enqueue(start, [], 0)
    result = None
    while agenda and time.monotonic() - started < MAX_SECONDS:
        score, _, link, path, key = heapq.heappop(agenda)
        occupancy, pairs_used, depth, _ = score
        if seen[key] != depth:
            continue
        expanded += 1
        if best is None or score < best[0]:
            best = (score, path, side_paths(link, corners, pure_labels))
        if occupancy == 0 and try_fixed(link, saved_step["move"]) is not None:
            result = path
            break
        if depth < MAX_DEPTH and admitted < MAX_STATES:
            for child, move, child_pairs in mixed_neighbors(link, corners, pairs_used):
                if time.monotonic() - started >= MAX_SECONDS or admitted >= MAX_STATES:
                    break
                enqueue(child, path + [move], child_pairs)

    return result, dict(
        maximum_states=MAX_STATES, maximum_seconds=MAX_SECONDS, maximum_depth=MAX_DEPTH,
        maximum_inverse_pairs=MAX_INVERSE, admitted=admitted, unique_keys=len(seen),
        expanded=expanded, candidates=candidates, best_score=best[0], best_path=best[1],
        best_side_paths=best[2], elapsed_bound_reached=time.monotonic() - started >= MAX_SECONDS,
    )


def compare_cap_disks(chart, archived):
    disks = [LOWER["cap_disks"](chart, cap) for cap in (0, 1)]
    comparisons = []
    for before, after in zip(archived["disk_tests"]["repaired"], disks):
        assert before["cap_slot"] == after["cap_slot"]

        def summary(record):
            construction = record["construction"]
            counts = [sorted(tuple(x) for x in d["possible_unsigned_counts"]) for d in record["disks"]]
            return dict(walled_lid=construction.get("walled_lid_unsigned_counts"),
                        one_passage_minima=[min((c for c in side if c[GAMMA] == 1),
                                                key=lambda c: (sum(c), c)) for side in counts],
                        other_dots_clear=sorted({c for side in counts for c in side
                            if not any(c[i] for i in range(GAMMA))}),
                        all_counts=counts)

        before_summary, after_summary = summary(before), summary(after)
        for key in ("walled_lid", "one_passage_minima"):
            assert before_summary[key] == after_summary[key]
        assert set(before_summary["other_dots_clear"]) <= set(after_summary["other_dots_clear"])
        comparisons.append(dict(cap_slot=before["cap_slot"], before=before_summary, after=after_summary))
    return disks, comparisons


def main():
    inputs = {name: json.loads(path.read_bytes()) for name, path in SOURCES.items()}
    start, pure = reconstruct_start(inputs["lower_common"], inputs["stage_2"])
    steps = inputs["stage_2"]["search"]["moves"]
    corners = tuple(map(tuple, steps[2]["move"][1]))
    pure_labels = set(label_map(pure[2]))
    path, search_record = search(start, pure[2], steps[2])
    if path is None:
        raise RuntimeError(f"Bounded search found no lift: {search_record}")

    repaired = start
    trace = []
    for move in path:
        faces, interior, ring = local_faces(repaired, corners)
        assert move[0] == "RIII"  # The found witness uses only these moves.
        face_id, = [i for i in interior | ring if set(map(dart_id, faces[i])) == set(move[1])]
        before = side_paths(repaired, corners, pure_labels)
        repaired = try_fixed(repaired, move)
        assert repaired is not None
        LOWER["check_shadow"](repaired, pure[2])
        trace.append(dict(move=move, support="interior" if face_id in interior else "edge_ring",
                          side_paths_before=before, side_paths_after=side_paths(repaired, corners, pure_labels),
                          diagram=MOVIE.diagram(repaired)))
    assert side_paths(repaired, corners, pure_labels) == [[corner] for corner in corners[1:] + corners[:1]]
    end = try_fixed(repaired, steps[2]["move"])
    assert end is not None
    LOWER["check_shadow"](end, pure[3])
    assert all(set(c.strand_components) != {GAMMA} for c in end.crossings)

    # Test the prescribed literal next movie and leave later steps pending
    # if the current legal prefix ends.
    fourth_faces = LOWER["faces_on"](end, steps[3]["supporting_faces"][0])
    assert try_fixed(end, steps[3]["move"]) is None
    face, = fourth_faces
    assert face == ((12, 0), (11, 0), (10, 1), (0, 0))
    crossings = label_map(end)
    fourth_types = [(d, crossings[d[0]].strand_components[d[1]]) for d in face]
    assert fourth_types == [((12, 0), 0), ((11, 0), GAMMA), ((10, 1), 0), ((0, 0), 1)]

    disks, comparisons = compare_cap_disks(end, inputs["lower_common"])
    upper = inputs["upper_common"]["move3"]["endpoint"]
    assert len(upper["pd"]) == 47
    record = dict(
        packet="SSR-E03r", checkout="797cedb6ec4a", date="2026-11-30",
        software={p: version(p) for p in ("snappy", "spherogram")},
        input_sha256={name: sha256(path.read_bytes()).hexdigest() for name, path in SOURCES.items()},
        slot_names=["U0", "U1", "U2", "lower_saddle"], lower_saddle_framing=0,
        initial_moves_accepted_from_lower_common=[1, 2],
        initial_chart=MOVIE.diagram(start),
        search=dict(support="pure triangle and dynamic edge-neighbor ring", **search_record),
        preparatory_trace=trace,
        fixed_move_3=dict(move=steps[2]["move"], endpoint=MOVIE.diagram(end),
                          exact_signed_pure_endpoint=MOVIE.diagram(pure[3])),
        fixed_move_4=dict(move=steps[3]["move"], literal_face=steps[3]["supporting_faces"][0],
                          actual_face=face, edge_heads_and_slots=fourth_types, status="blocked",
                          proposed_untried_inverse_ii_edge_heads=[[11, 0], [0, 0]]),
        fixed_move_5=dict(move=steps[4]["move"], status="pending move 4"),
        disk_tests=disks, disk_comparison=comparisons,
        lower_chart_missing=[
            {"curve": "m", "framing": 3, "last_input_chart": "row1_upper_common move3.endpoint slot 2"},
            {"curve": "upper_saddle", "framing": 0, "last_input_chart": "row1_upper_common move3.endpoint slot 3"},
        ],
    )
    print(json.dumps(record, indent=1))


if __name__ == "__main__":
    main()
