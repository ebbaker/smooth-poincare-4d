"""Repair lower move 4 and test the bounded pair of bigons for move 5."""

from collections import Counter, deque
from hashlib import sha256
from importlib.metadata import version
from itertools import permutations
import json
from pathlib import Path
import runpy
import sys
import time

from spherogram.links import simplify


HERE = Path(__file__).resolve().parent
sys.dont_write_bytecode = True
R = runpy.run_path(str(HERE.parent / "row1_lower_move3" / "replay.py"))
LOWER = R["LOWER"]
MOVIE = R["MOVIE"]
GAMMA = R["GAMMA"]
dart_id = R["dart_id"]
label_map = R["label_map"]
json_value = R["json_value"]
try_fixed = R["try_fixed"]
SOURCES = dict(R["SOURCES"], move_3=HERE.parent / "row1_lower_move3" / "receipt.json")
MOVE4_PREPARATIONS = [
    ["inverse_RII", (11, 0), (0, 0), [17, 18]],
    ["RIII", [(0, 0), (12, 0), (18, 1)]],
    ["RIII", [(17, 0), (11, 0), (10, 1)]],
]
TARGET_DISK_COUNTS = [0, 0, 0, 1]


def reconstruct(r_record, lower_common, stage):
    chart, pure = R["reconstruct_start"](lower_common, stage)
    for row in r_record["preparatory_trace"]:
        chart = try_fixed(chart, row["move"])
        assert json_value(MOVIE.diagram(chart)) == row["diagram"]
    chart = try_fixed(chart, r_record["fixed_move_3"]["move"])
    assert json_value(MOVIE.diagram(chart)) == r_record["fixed_move_3"]["endpoint"]
    return chart, pure


def support(link, groups):
    """Union of the two bigon interiors and their exterior edge-neighbor ring."""
    inside, adjoining = set(), set()
    for corners in groups:
        faces, interior, ring = R["local_faces"](link, corners)
        inside.update(interior)
        adjoining.update(ring)
    return faces, inside, adjoining - inside


def certified_move(link, move, groups):
    faces, interior, ring = support(link, groups)
    if move[0] == "inverse_RII":
        requested = {tuple(move[1]), tuple(move[2])}
    elif move[0] == "RIII":
        requested = set(map(tuple, move[1]))
    else:
        requested = None
    if requested is not None:
        witness = next(i for i in sorted(interior | ring)
                       if requested <= set(map(dart_id, faces[i])))
        where = "interior" if witness in interior else "edge_ring"
    else:
        witness = next(i for i in sorted(interior | ring) if len(faces[i]) == 2
                       and sorted(d.crossing.label for d in faces[i]) == move[2])
        where = "interior" if witness in interior else "edge_ring"

    if move[0] == "inverse_RII":
        pair = move[3]
        assert not set(pair) & set(label_map(link))
        child = R["insert_pair"](link, *move[1:])
        pairs = [label_map(child)[n] for n in pair]
        assert pairs[0].sign == -pairs[1].sign
        assert all(GAMMA in c.strand_components and len(set(c.strand_components)) == 2 for c in pairs)
        undo = try_fixed(child, ["RII", pair[0], pair])
        assert undo is not None
        kept = set(label_map(link))
        assert LOWER["shadow_key"](undo, kept) == LOWER["shadow_key"](link, kept)
    else:
        child = try_fixed(link, move)
        assert child is not None
    return child, where, list(map(dart_id, faces[witness]))


def cap_disks(link):
    return [LOWER["cap_disks"](link, cap) for cap in (0, 1)]


def has_clear_one_passage(disks):
    for cap in disks:
        lids = cap["construction"].get("walled_lid_unsigned_counts", {})
        if TARGET_DISK_COUNTS in lids.values():
            return True
        if any(list(counts) == TARGET_DISK_COUNTS for disk in cap["disks"]
               for counts in disk["possible_unsigned_counts"]):
            return True
    return False


def sides(link, groups, pure):
    retained = set(label_map(pure))
    return [R["side_paths"](link, corners, retained) for corners in groups]


def mixed_successors(chart, groups, pairs_used):
    faces, interior, ring = support(chart, groups)
    allowed = interior | ring
    allowed_faces = {frozenset(faces[i]) for i in allowed}
    for face in simplify.possible_type_III_moves(chart):
        if frozenset(face) in allowed_faces and any(GAMMA in d.crossing.strand_components for d in face):
            move = ["RIII", list(map(dart_id, face))]
            yield try_fixed(chart, move), move, pairs_used

    for i in sorted(allowed):
        face = faces[i]
        if len(face) != 2 or not all(GAMMA in d.crossing.strand_components for d in face):
            continue
        labels = [d.crossing.label for d in face]
        if len(set(labels)) != 2:
            continue
        move = ["RII", labels[0], sorted(labels)]
        trial = try_fixed(chart, move)
        if trial is not None:
            yield trial, move, pairs_used

    if pairs_used:
        return
    pair = [19, 20]
    assert not set(pair) & set(label_map(chart))
    for i in sorted(allowed):
        for a, b in permutations(faces[i], 2):
            if (a.crossing.strand_components[a.strand_index] == GAMMA) != (
                    b.crossing.strand_components[b.strand_index] == GAMMA):
                move = ["inverse_RII", dart_id(a), dart_id(b), pair]
                yield R["insert_pair"](chart, *move[1:]), move, 1


def bounded_move5(chart, pure, step):
    groups = [tuple(map(tuple, f)) for f in step["supporting_faces"]]
    started = time.monotonic()
    pending = deque([(chart, [], 0)])
    visited = {(LOWER["shadow_key"](chart, set(label_map(chart))), 0)}
    examined = Counter()
    candidates = 1
    best = None
    accepted = None
    reason = "exhausted reachable states in the stated support"
    while pending:
        if time.monotonic() - started >= 60:
            reason = "time bound"
            break
        current, path, pairs_used = pending.popleft()
        path_sides = sides(current, groups, pure)
        occupancy = sorted(sum(len(edge) - 1 for edge in f) for f in path_sides)
        examined[tuple(occupancy)] += 1
        score = (*occupancy, len(path), pairs_used)
        if best is None or score < best[0]:
            best = (score, path, path_sides)
        if try_fixed(current, step["move"]) is not None:
            accepted = path
            reason = "fifth fixed move is legal"
            break

        for child, move, child_pairs in mixed_successors(current, groups, pairs_used):
            if time.monotonic() - started >= 60:
                reason = "time bound"
                break
            mixed_count = len(path) + 1 - child_pairs
            if mixed_count > 6:
                continue
            candidates += 1
            key = (LOWER["shadow_key"](child, set(label_map(child))), child_pairs)
            if key in visited:
                continue
            if len(visited) >= 1500:
                reason = "state bound"
                continue
            LOWER["check_shadow"](child, pure)
            visited.add(key)
            pending.append((child, path + [move], child_pairs))
    search = dict(
        bounds=dict(maximum_states=1500, maximum_seconds=60, maximum_inverse_pairs=1,
                    maximum_other_mixed_moves=6),
        support="dynamic pure bigon interiors and edge-neighbor ring",
        admitted=len(visited), candidates=candidates, expanded=sum(examined.values()),
        expansions_by_bigons_occupancy=[
            [occupancy, count] for occupancy, count in sorted(examined.items())
        ],
        stop_reason=reason,
        best_occupancy=best[0][:2],
        best_side_paths=best[2],
    )
    return best[1] if accepted is None else accepted, accepted, search


def trace_chart(link, move, groups, expected_pure):
    link, kind, face = certified_move(link, move, groups)
    LOWER["check_shadow"](link, expected_pure)
    return link, dict(move=move, support=kind, supporting_face=face,
                      diagram=MOVIE.diagram(link), disk_tests=cap_disks(link))


def finish_fifth(chart, move, groups, shadow):
    child, kind, face = certified_move(chart, move, groups)
    retained = set(label_map(shadow))
    rotation, arrows = LOWER["shadow_key"](child, retained)
    assert (rotation, (arrows[0], arrows[2])) == LOWER["shadow_key"](shadow, retained)
    assert not arrows[1] and not arrows[GAMMA]
    assert child.linking_matrix() == chart.linking_matrix()
    return child, dict(move=move, support=kind, supporting_face=face,
                       diagram=MOVIE.diagram(child), disk_tests=cap_disks(child))


def main():
    records = {name: json.loads(path.read_bytes()) for name, path in SOURCES.items()}
    chart, pure = reconstruct(records["move_3"], records["lower_common"], records["stage_2"])
    steps = records["stage_2"]["search"]["moves"]
    start = MOVIE.diagram(chart)
    fourth = steps[3]
    fourth_groups = [tuple(map(tuple, f)) for f in fourth["supporting_faces"]]
    assert try_fixed(chart, fourth["move"]) is None
    fourth_trace = []
    for move in MOVE4_PREPARATIONS:
        chart, row = trace_chart(chart, move, fourth_groups, pure[3])
        fourth_trace.append(row)
        assert not has_clear_one_passage(row["disk_tests"])
    chart, row = trace_chart(chart, fourth["move"], fourth_groups, pure[4])
    fourth_trace.append(row)
    assert not has_clear_one_passage(row["disk_tests"])
    fifth = steps[4]
    fifth_groups = [tuple(map(tuple, f)) for f in fifth["supporting_faces"]]
    assert try_fixed(chart, fifth["move"]) is None
    assert fifth["live_components"] == [0, 2] and fifth["isolated_components"] == [1]
    actual_start_faces = [LOWER["faces_on"](chart, face) for face in fifth_groups]
    path, accepted, search = bounded_move5(chart, pure[4], fifth)
    best_trace = []
    for move in path:
        chart, row = trace_chart(chart, move, fifth_groups, pure[4])
        best_trace.append(row)
        assert not has_clear_one_passage(row["disk_tests"])
    obstructing_face = None
    fixed_row = None
    if accepted is None:
        obstructing_face = [(15, 1), (14, 1), (8, 1)]
        assert any(set(map(dart_id, f)) == set(obstructing_face) for f in chart.faces())
        assert not any(set(map(dart_id, f)) == set(obstructing_face)
                       for f in simplify.possible_type_III_moves(chart))
        assert try_fixed(chart, fifth["move"]) is None
        status = "blocked"
    else:
        chart, fixed_row = finish_fifth(chart, fifth["move"], fifth_groups, pure[5])
        status = "replayed"
    record = dict(
        packet="SSR-E03s", checkout="797cedb6ec4a", date="2026-11-30",
        software={p: version(p) for p in ("snappy", "spherogram")},
        input_sha256={name: sha256(path.read_bytes()).hexdigest() for name, path in SOURCES.items()},
        source_chart=start, live_slots=["U0", "U1", "U2", "lower_saddle"],
        lower_saddle_framing=0,
        move4_bounds=dict(maximum_preparations=12, maximum_inverse_pairs=2,
                          maximum_admitted_states=3000, maximum_seconds=90),
        move4_trace=fourth_trace, signed_pure_move4_endpoint=MOVIE.diagram(pure[4]),
        move5=dict(
            move=fifth["move"], pure_bigons=fifth_groups, actual_start_faces=actual_start_faces,
            search=search, best_trace=best_trace, cyclic_triangle=obstructing_face,
            absent_pure_slot_at_move5=1,
            retained_u1_entries=[dart_id(e) for e in chart.link_components[1]],
            retained_lower_linking_with_u1=chart.linking_matrix()[1][GAMMA],
            pure_endpoint=fifth["diagram"], fixed_trace=fixed_row, status=status,
        ),
        missing_marks=records["move_3"]["lower_chart_missing"],
    )
    print(json.dumps(record, indent=1))


if __name__ == "__main__":
    main()
