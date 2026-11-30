"""SSR-E03at bounded preparation and chart replay for saved move 10 on B."""

import argparse
from collections import Counter
from fractions import Fraction
from heapq import heappop, heappush
from itertools import chain, count, permutations
import json
from pathlib import Path
from platform import python_version
import runpy
from time import monotonic
from typing import NamedTuple


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
PRIOR = runpy.run_path(str(BASE / "row1_move9_faces/search.py"))
MOVE7 = PRIOR["MOVE7"]
raw = PRIOR["raw"]
show, pack, digest, rotations, cycle_key, neighborhood = (
    PRIOR[key] for key in ("show", "pack", "digest", "rotations", "cycle_key", "neighborhood")
)
REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE10_20261130.md"
BASELINE = "ec51610caf74540ef00bbfb8b6f0c9eaf3a97e76"
INPUTS = {
    "row1_move9_corner_search/arm_b.json": "83b945fe931a32954723ee804037412671189f667b30c8028ddffe7a82ab4886",
    "row1_move9_corner_check/receipt.json": "80bf380ff1d6f86231e367ba3457d4e0b708e68cba0d6e578e257680ca9b4299",
    "row1_move9_corner_marks/arm_b.json": "2c94afdd44099a8d3970f1ba677f4f4f72029d0ceb4315defab4c9cc8b4f11d3",
    "row1_move9_corner_search/arm_a.json": "dd98780da4329f1d2da4c654841a1137a30458cc32162eda5ed502ca8537a170",
    "row1_move9_corner_marks/arm_a.json": "75ca335f131ec2cdfb72a2e9a44745112c7d0502b4ef4a663e44e58c6aa9692a",
    **{name: value for name, value in PRIOR["INPUTS"].items()
       if name.startswith(("row1_movie/", "row1_move5_feet/"))},
}
DEPENDENCIES = (
    "row1_move9_faces/search.py", "row1_move9_marks/replay.py", "row1_move7_marks/replay.py",
    "row1_move8_marks/replay.py", "row1_move9_corner_marks/replay.py",
    *PRIOR["SUPPORT_FILES"][:-1], REQUEST,
)
SAVED_TRIANGLE = [[4, 0], [10, 0], [7, 1]]
REQUESTED_FIRST = [[0, 1], [43, 3], [62, 2]]
MIXED_III, PURE_III = "mixed RIII", "pure RIII"
BIRTH, DELETION = "inverse mixed RII", "mixed RII deletion"
FIRST = [MIXED_III, show(raw.normalize_triangle(pack(REQUESTED_FIRST)))]
MAX_MOVES = 16
PASSES = ((0, 2_000, 60), (3, 18_000, 180))
BIRTH_RANK_LIMIT = MOVE7["LIMITS"]["ranked_births_per_expansion"]
COMPONENTS, COEFFICIENTS = PRIOR["COMPONENTS"], PRIOR["COEFFICIENTS"]


class Node(NamedTuple):
    twins: dict
    arrows: dict
    word: tuple
    births: int
    sides: list
    key: tuple


def mark_at(rows, name, dart, mate, fraction):
    row, = (row for row in rows if row["mark"] == name)
    assert [row["dart_raw"], row["mate_raw"], row["fraction_from_dart_to_mate"]] == [dart, mate, fraction]


def fixed_input():
    for name, expected in INPUTS.items():
        assert digest(BASE / name) == expected, name
    producer, checker, materials, comp_a, marks_a = [raw.read(BASE / name) for name in list(INPUTS)[:5]]
    origin = producer["certificate"]["levels"][-1]
    independent = checker["arm_b"]["levels"][-1]
    marks = materials["levels"][-1]
    assert checker["arm_b"]["exact_production_chart_agreement"]
    assert raw.initial(origin["endpoint_normalized"]) == raw.initial(independent["normalized_chart"])
    assert marks["marks"] == independent["marks"] and len(marks["marks"]) == 21
    assert materials["exact_21_mark_round_trip_at_every_level"]
    assert materials["exact_pure_foot_coordinate_and_attachment_interval_round_trip"]
    assert marks_a["producer_word_sha256"] == INPUTS["row1_move9_corner_search/arm_a.json"]
    assert materials["producer_word_sha256"] == INPUTS["row1_move9_corner_search/arm_b.json"]
    twins, arrows = raw.initial(origin["endpoint_raw"])
    slot = rotations(arrows)
    assert raw.initial(origin["endpoint_normalized"]) == (
        {slot[d]: slot[e] for d, e in twins.items()}, {slot[d]: a for d, a in arrows.items()}
    )
    mark_at(marks["marks"], "Rplus", [13, 0], [4, 1], [2, 3])
    mark_at(marks["marks"], "disk-1", [25, 3], [35, 0], [2, 3])
    mark_at(marks_a["levels"][-1]["marks"], "disk-1", [39, 1], [25, 1], [2, 3])
    for row in marks["marks"]:
        d, mate = pack((row["dart_raw"], row["mate_raw"]))
        assert (twins[d], arrows[d]) == (mate, row["signed_component"])
        assert (slot[d], slot[mate]) == pack((row["dart_normalized"], row["mate_normalized"]))
    stages = raw.read(BASE / "row1_movie/stage_1.json")["search"]["moves"]
    assert len(stages) == 17 and stages[9]["move"] == ["RIII", SAVED_TRIANGLE]
    before, after = (stages[i]["diagram"] for i in (8, 9))
    labels = {old: current for old, current, _ in origin["pure_projection"]["stage_to_raw_chart"]}
    bases = frozenset(4 * label for label in labels.values())
    reference_before = raw.initial(before, labels)
    triangle = tuple(raw.normalized_slot(reference_before[1], 4 * labels[c] + i) for c, i in SAVED_TRIANGLE)
    assert show(triangle) == [[4, 0], [13, 0], [0, 1]]
    initial_key = raw.pure_key(*reference_before, bases)
    target_key = raw.pure_key(*raw.initial(after, labels), bases)
    assert raw.pure_key(twins, arrows, bases) == initial_key
    fixed = PRIOR["FixedInput"](twins, arrows, bases, triangle, initial_key, target_key, labels, (before, after))
    initial_sides = PRIOR["sides_at"](fixed, twins, arrows)
    assert tuple(map(len, initial_sides)) == (3, 1, 5)
    assert tuple(comp_a["certificate"]["levels"][-1]["next_pure_support"]["side_lengths"]) == (4, 1, 6)
    return fixed, materials, marks_a


def first_chart(fixed):
    twins, arrows = fixed.twins, fixed.arrows
    inner, outer, _ = neighborhood(twins, PRIOR["sides_at"](fixed, twins, arrows))
    face = pack(FIRST[1])
    assert face in {raw.normalize_triangle(f) for f in inner}
    assert [move for move, _, _ in PRIOR["fixed_choices"](twins, arrows, inner + outer)] == [FIRST]
    assert any(len(f) == 2 and {d // 4 for d in f} == {20, 60} for f in inner + outer)
    child = raw.type_three(twins, arrows, face)
    assert [show(side) for side in PRIOR["sides_at"](fixed, *child)] == [
        [[4, 0], [3, 3]], [[13, 0]], [[0, 1], [59, 3], [60, 1], [20, 0]],
    ]
    return child


def rank_births(twins, arrows, inner, outer, boundary, deadline, stats):
    first = max(twins) + 1
    near = {dart & ~3 for dart in boundary}
    ranked = []
    for interior, faces in ((True, inner), (False, outer)):
        for face in faces:
            for over, under in permutations(face, 2):
                if monotonic() >= deadline:
                    stats["incomplete_birth_rankings"] += 1
                    return
                participants = {abs(arrows[over]), abs(arrows[under])}
                if twins[over] == under or participants not in ({1, 3}, {2, 3}):
                    continue
                child, child_arrows = raw.insert_two(twins, arrows, over, under, first, first + 4)
                incidence = sum(dart & ~3 in near for dart in (over, under))
                direct = sum(dart in boundary for dart in (over, under))
                priority = (-MOVE7["new_triangles"](child, first), -int(interior), -incidence, -direct, over, under)
                support = {"face": show(face), "ports": show((over, under)),
                           "new_labels": [first // 4, first // 4 + 1]}
                ranked.append((priority, [BIRTH, support], (child, child_arrows), True))
    stats["completed_birth_rankings"] += 1
    stats["eligible_birth_choices"] += len(ranked)
    stats["birth_choices_beyond_rank_limit"] += max(0, len(ranked) - BIRTH_RANK_LIMIT)
    if len(ranked) > BIRTH_RANK_LIMIT:
        stats["truncated_birth_rankings"] += 1
    for _, move, child, born in sorted(ranked, key=lambda entry: entry[0])[:BIRTH_RANK_LIMIT]:
        yield move, child, born


def final_candidate(fixed, twins, arrows, sides, inner):
    if any(len(side) != 1 for side in sides):
        return None
    face = raw.normalize_triangle(tuple(side[0] for side in sides))
    if face is None or face not in {raw.normalize_triangle(f) for f in inner}:
        return None
    child = raw.type_three(twins, arrows, face)
    if raw.pure_key(*child, fixed.pure_bases) != fixed.target_projection:
        return None
    return [PURE_III, show(face)], child


def immediate_inverse(fixed, move, child):
    return (move[0] == FIRST[0] and {c for c, _ in move[1]} == {c for c, _ in FIRST[1]}
            and raw.state_key(*child, fixed.pure_bases) == raw.state_key(fixed.twins, fixed.arrows, fixed.pure_bases))


def search_pass(fixed, first, max_births, max_states, max_seconds):
    start = monotonic()
    deadline = start + max_seconds
    queue, seen, stats = [], {}, Counter()
    admitted_depth, tested_depth, tested_births = Counter(), Counter(), Counter()
    serial = count()
    best = success = None
    admission_truncated = False

    def admit(chart, word, births):
        twins, arrows = chart
        depth = len(word)
        assert depth < MAX_MOVES and births <= max_births
        key = raw.state_key(twins, arrows, fixed.pure_bases)
        frontier = seen.get(key, ())
        if any(d <= depth and b <= births for d, b in frontier):
            stats["dominated_rejections"] += 1
            return
        raw.check_arrows(twins, arrows)
        assert raw.pure_key(twins, arrows, fixed.pure_bases) == fixed.original_projection
        sides = PRIOR["sides_at"](fixed, twins, arrows)
        seen[key] = [(d, b) for d, b in frontier if not (depth <= d and births <= b)]
        seen[key].append((depth, births))
        excess = sum(len(side) - 1 for side in sides)
        heappush(queue, (excess, depth, next(serial), Node(twins, arrows, word, births, sides, key)))
        stats["admitted"] += 1
        admitted_depth[depth] += 1

    admit(first, (FIRST,), 0)
    while queue and monotonic() < deadline:
        excess, depth, insertion_id, node = heappop(queue)
        twins, arrows, word, births, sides, key = node
        if (depth, births) not in seen[key]:
            stats["stale_queue_entries"] += 1
            continue
        stats["tested"] += 1
        tested_depth[depth] += 1
        tested_births[births] += 1
        rank = (excess, sum(len(side) > 1 for side in sides), depth, insertion_id)
        if best is None or rank < best[0]:
            best = (rank, word, sides)
        inner, outer, boundary = neighborhood(twins, sides)
        if winner := final_candidate(fixed, twins, arrows, sides, inner):
            success = ((0, 0, depth + 1), (*word, winner[0]), sides)
            break
        if depth == MAX_MOVES - 1:
            stats["depth_bound_states"] += 1
            continue
        if stats["admitted"] >= max_states:
            admission_truncated = True
            stats["expansions_skipped_at_admission_cap"] += 1
            continue
        stats["expanded"] += 1
        choices = PRIOR["fixed_choices"](twins, arrows, inner + outer)
        if births < max_births:
            choices = chain(choices, rank_births(twins, arrows, inner, outer, boundary, deadline, stats))
        else:
            stats["expansions_at_birth_budget"] += 1
        for move, child, born in choices:
            if monotonic() >= deadline:
                break
            if stats["admitted"] >= max_states:
                admission_truncated = True
                stats["expansions_cut_at_admission_cap"] += 1
                break
            stats[f"offered_{move[0]}"] += 1
            if depth == 1 and immediate_inverse(fixed, move, child):
                stats["immediate_inverse_rejections"] += 1
                continue
            admit(child, (*word, move), births + born)

    timed_out = monotonic() >= deadline
    if success:
        reason = "literal signed pure endpoint reached"
    elif timed_out:
        reason = "search time cap"
    elif admission_truncated:
        reason = "admission cap"
    else:
        reason = "local queue exhausted"
    rank, word, sides = success or best
    return {
        "success": success is not None,
        "limits": {"births": max_births, "admitted_states": max_states, "search_seconds": max_seconds,
                   "elementary_moves_including_final_pure_III": MAX_MOVES,
                   "ranked_birth_choices_per_expansion": BIRTH_RANK_LIMIT if max_births else 0},
        "termination": reason, "admission_truncated": admission_truncated, "time_cap_reached": timed_out,
        "elapsed_search_seconds": round(monotonic() - start, 6),
        "statistics": dict(sorted(stats.items())), "unprocessed_queue_entries": len(queue),
        "admitted_by_preparatory_depth": dict(sorted(admitted_depth.items())),
        "tested_by_preparatory_depth": dict(sorted(tested_depth.items())),
        "tested_by_births_used": dict(sorted(tested_births.items())),
        "score": list(rank[:3]), "moves": list(word),
        "last_preparatory_raw_sides": [show(side) for side in sides],
    }


def search(fixed):
    first = first_chart(fixed)
    passes = [search_pass(fixed, first, *PASSES[0])]
    if not passes[0]["success"]:
        passes.append(search_pass(fixed, first, *PASSES[1]))
    selected = min(passes, key=lambda p: (not p["success"], p["score"]))
    return {
        "task": "SSR-E03at", "date": "2026-11-30", "timezone": "America/New_York",
        "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
        "request_baseline": BASELINE, "python": python_version(), "source_sha256": digest(Path(__file__)),
        "input_sha256": INPUTS, "passes": passes, "selected_pass": passes.index(selected) + 1,
    }


def move_support(fixed, before, move, index, final):
    twins, arrows = before
    sides = PRIOR["sides_at"](fixed, twins, arrows)
    inner, outer, _ = neighborhood(twins, sides)
    kind, support = move
    if final:
        candidate, child = final_candidate(fixed, twins, arrows, sides, inner)
        assert candidate == move
        face = pack(support)
    elif kind == BIRTH:
        face = pack(support["face"])
        over, under = pack(support["ports"])
        assert face in inner + outer and over in face and under in face
        assert over != under and twins[over] != under
        assert {abs(arrows[over]), abs(arrows[under])} in ({1, 3}, {2, 3})
        bases = tuple(4 * c for c in support["new_labels"])
        assert len(set(bases)) == 2 and all(b not in twins for b in bases)
        child = raw.insert_two(twins, arrows, over, under, *bases)
    else:
        face = pack(support)
        child, = (chart for legal, chart, _ in PRIOR["fixed_choices"](twins, arrows, inner + outer) if legal == move)
    assert index != 1 or not immediate_inverse(fixed, move, child)
    slot = rotations(arrows)
    if kind != BIRTH:
        bases = tuple(d & ~3 for d in face)
        assert (set(bases) <= fixed.pure_bases) == final
        strands = PRIOR["local_strands"](twins, arrows, *child, face)
    else:
        assert raw.crossing_sign(child[1], bases[0]) == -raw.crossing_sign(child[1], bases[1])
        old_bases = {d & ~3 for d in twins}
        strands = []
        for d, height in ((over, "over"), (under, "under")):
            path, end = raw.side(child[0], d, old_bases)
            assert end == twins[d] and len(path) == 3
            assert all(child[1][e] == arrows[d] for e in path)
            assert all(bool(e & 1) == (height == "over") for e in path[1:])
            strands.append({"signed_component": arrows[d], "heights_after": [height, height],
                            "path_before_raw": [show((d, end))],
                            "path_after_raw": [show((e, child[0][e])) for e in path]})
    expected_depth_change = {BIRTH: 8, DELETION: -8}.get(kind, 0)
    assert len(child[0]) == len(twins) + expected_depth_change
    assert all(raw.crossing_sign(arrows, b) == raw.crossing_sign(child[1], b)
               for b in twins.keys() & child[0].keys() if b % 4 == 0)
    return child, {
        "kind": kind, "support_face_raw": show(face), "support_face_normalized": show(slot[d] for d in face),
        "support_is_interior": cycle_key(face) in {cycle_key(f) for f in inner}, "strands": strands,
        "crossing_signs_before": [[b // 4, raw.crossing_sign(arrows, b)] for b in bases if b in arrows],
        "crossing_signs_after": [[b // 4, raw.crossing_sign(child[1], b)] for b in bases if b in child[1]],
    }


def side_contacts(twins, arrows, path):
    slot = rotations(arrows)
    visits = []
    for d in path[:-1]:
        at = twins[d]
        spectator = abs(arrows[raw.rotate(at, 1)])
        assert spectator in (3, 4), show((d, at))
        visits.append({
            "pure_visit_raw": raw.display(at), "pure_visit_normalized": raw.display(slot[at]),
            "spectator": COMPONENTS[spectator - 1], "pure_height": "over" if at & 1 else "under",
            "crossing_sign": raw.crossing_sign(arrows, at & ~3),
        })
    return visits


def support_record(twins, arrows, sides, marks):
    slot = rotations(arrows)
    inner, outer, boundary = neighborhood(twins, sides)
    internal = {raw.rotate(d, 1) for f in inner for d in f} - boundary
    region = {cycle_key(f) for f in inner}
    legal_mixed, mixed_bigons = [], []
    for face in inner + outer:
        if max(abs(arrows[(d & ~3) + i]) for d in face for i in (0, 1)) < 3:
            continue
        record = {"face_raw": show(face), "face_normalized": show(slot[d] for d in face),
                  "interior": cycle_key(face) in region}
        triangle = raw.normalize_triangle(face)
        if triangle:
            legal_mixed.append(record | {"move_raw": [MIXED_III, show(triangle)]})
        if len(face) == 2:
            permitted = PRIOR["admissible_deletion"](twins, arrows, face)
            mixed_bigons.append(record | {"crossing_signs": [raw.crossing_sign(arrows, d & ~3) for d in face],
                                          "deletion_permitted": permitted})
            if permitted:
                legal_mixed.append(record | {"move_raw": [DELETION, show(face)]})
    return {
        "side_lengths": list(map(len, sides)),
        "side_subedges_raw": [show(side) for side in sides],
        "side_subedges_normalized": [show(slot[d] for d in side) for side in sides],
        "side_edges_raw": [[show((d, twins[d])) for d in side] for side in sides],
        "side_edges_normalized": [[show((slot[d], slot[twins[d]])) for d in side] for side in sides],
        "side_visits": [side_contacts(twins, arrows, side) for side in sides],
        "interior_faces_raw": [show(f) for f in inner], "exterior_faces_raw": [show(f) for f in outer],
        "interior_faces_normalized": [show(slot[d] for d in f) for f in inner],
        "exterior_faces_normalized": [show(slot[d] for d in f) for f in outer],
        "boundary_marks": [r["mark"] for r in marks if pack((r["dart_raw"],))[0] in boundary],
        "interior_marks": [r["mark"] for r in marks if pack((r["dart_raw"],))[0] in internal],
        "permitted_mixed_moves_excluding_births": legal_mixed, "mixed_bigons": mixed_bigons,
    }


def next_support(fixed, twins, arrows, marks):
    stages = raw.read(BASE / "row1_movie/stage_1.json")["search"]["moves"]
    next_move = stages[10]["move"]
    assert next_move == ["RI", 7, [7]]
    stage_twins, stage_arrows = raw.initial(fixed.stage_charts[1], fixed.pure_labels)
    base = 4 * fixed.pure_labels[next_move[1]]
    (corner,), = (face for face in raw.walk_faces(stage_twins) if len(face) == 1 and face[0] & ~3 == base)
    norm_corner = raw.normalized_slot(stage_arrows, corner)
    joint_corner = raw.normalized_slot(arrows, norm_corner)
    path, end = raw.side(twins, joint_corner, fixed.pure_bases)
    assert raw.normalized_slot(arrows, end) == raw.normalized_slot(stage_arrows, stage_twins[corner])
    record = support_record(twins, arrows, [path], marks)
    return record | {"saved_pure_move": next_move, "saved_move_index": 10, "executed": False,
                     "monogon_start_raw": raw.display(joint_corner),
                     "monogon_start_normalized": raw.display(norm_corner),
                     "literal_support_present": len(path) == 1}


def chart_views(twins, arrows):
    slot = rotations(arrows)
    return {"raw": (twins, arrows),
            "normalized": ({slot[d]: slot[e] for d, e in twins.items()}, {slot[d]: a for d, a in arrows.items()})}, slot


def replay(fixed, materials, static_a, moves, success):
    assert 1 <= len(moves) <= (MAX_MOVES if success else MAX_MOVES - 1)
    assert moves[0] == FIRST and (moves[-1][0] == PURE_III) == success
    assert sum(kind == BIRTH for kind, _ in moves) <= 3
    inherited = materials["levels"][-1]
    mark_reader = runpy.run_path(str(BASE / "row1_move7_marks/replay.py"))
    previous = runpy.run_path(str(BASE / "row1_move8_marks/replay.py"))
    marked = runpy.run_path(str(BASE / "row1_move9_marks/replay.py"))
    old_corner_marks = runpy.run_path(str(BASE / "row1_move9_corner_marks/replay.py"))
    pure_feet = raw.read(BASE / "row1_move5_feet/receipt.json")
    inverse_feet = pure_feet["inverse_levels_17_through_5"]
    movie = materials["retained_movie_context"]
    inverse_13 = movie["inverse_III_13_foot_2"]
    assert inverse_13["choice"] == pure_feet["first_underdetermination_with_exterior_convention"]
    assert inverse_13["level_12"] == inverse_feet["12"][1] and inverse_13["level_13"] == inverse_feet["13"][1]
    stages = raw.read(BASE / "row1_movie/stage_1.json")["search"]["moves"]
    assert movie["interstage_moves"] == [row["move"] for row in stages] and len(stages) == 17
    assert len(movie["bands"]) == len(movie["band_data"]) == 2
    assert movie["signed_endpoint_map"] == pure_feet["signed_endpoint_map"]
    assert movie["cap_closure_order"] == ["U1", "U2", "U0"]
    assert movie["ordered_attaching_coefficients"] == [["m", 3], ["gamma_u", 0]]
    marks_a = {r["mark"]: r for r in static_a["levels"][-1]["marks"]}
    metadata = {r["mark"]: {k: r[k] for k in ("kind", "signed_component", "intersection_sign") if k in r}
                for r in inherited["marks"]}
    points = {c: previous["coordinates"](inherited, c) for c in ("raw", "normalized")}
    chart = fixed.twins, fixed.arrows
    charts, slots = chart_views(*chart)
    levels, steps = [], []
    profiles = None
    for index, move in enumerate([None, *moves]):
        final = move is not None and move[0] == PURE_III
        assert not final or (success and index == len(moves))
        maps = None
        if move:
            before, before_slots = charts, slots
            chart, step = move_support(fixed, chart, move, index - 1, final)
            charts, slots = chart_views(*chart)
            maps, affine_report = marked["step_maps"](vars(raw), mark_reader, previous, (before, charts),
                                                       (before_slots, slots), points, move)
            for c in charts:
                inverse = marked["inverse_map"](before[c], charts[c], maps[c])
                carried = marked["map_points"](before[c], charts[c], maps[c], points[c])
                assert marked["map_points"](charts[c], before[c], inverse, carried) == points[c]
                points[c] = carried
                if profiles is not None:
                    for p in profiles.values():
                        carried_profile = marked["transport_profile"](p[c], maps[c])
                        recovered = marked["transport_profile"](carried_profile, inverse)
                        marked["compare_profiles"](p[c], recovered)
            step["local_material_correspondence"] = affine_report
            steps.append(step)
        level = MOVE7["level"](*chart, fixed, final)
        pure_level = 10 if final else 9
        level["pure_projection"]["saved_chart"] = f"row1_movie/stage_1.json:search.moves[{pure_level - 1}].diagram"
        check, projection = previous["pure_projection"](vars(raw), charts, level["pure_projection"],
                                                       fixed.stage_charts[final], pure_level)
        level["pure_projection"].update(check)
        level.update(previous["checked_report"](mark_reader, vars(raw), chart, points, metadata, move,
                                                inherited, levels[-1]["marks"] if levels else inherited["marks"]))
        level["lower_foot_paths"], profiles = marked["foot_paths"](
            vars(raw), charts, projection, points, inverse_feet[str(pure_level)],
            inherited["lower_foot_paths"], profiles, maps)
        level["lower_attaching_intervals"] = old_corner_marks["attachment_intervals"](
            charts, profiles, level["lower_foot_paths"])
        assert level["disk_unsigned_intersections"] == inherited["disk_unsigned_intersections"]
        assert level["disk_algebraic_intersections"] == inherited["disk_algebraic_intersections"]
        if final:
            level["next_pure_support"] = next_support(fixed, *chart, level["marks"])
        else:
            sides = PRIOR["sides_at"](fixed, *chart)
            level.update(support_record(*chart, sides, level["marks"]))
        if index <= 1:
            mark_at(level["marks"], "Rplus", [13, 0], [4, 1], [2, 3])
            assert level["boundary_marks"] == ["Rplus"] and not level["interior_marks"]
        if index == 1:
            assert level["marks"] == inherited["marks"]
            assert level["side_lengths"] == [2, 1, 4]
        levels.append(level)
    endpoint = levels[-1]
    certificate = {
        "moves": list(moves), "endpoint": endpoint["endpoint_raw"],
        "endpoint_normalized": endpoint["endpoint_normalized"], "signed_data": endpoint["signed_data"],
        "component_map": [[i, 1] for i in range(4)],
        "stage_to_endpoint_chart": endpoint["pure_projection"]["stage_to_raw_chart"],
        "requested_first_face_raw": REQUESTED_FIRST, "saved_pure_move10_face": SAVED_TRIANGLE,
        "replay_steps": steps, "levels": levels,
    }
    if not success:
        certificate["missing_support"] = endpoint["side_edges_raw"]
    return {
        "task": "SSR-E03at", "success": success, "request_baseline": BASELINE, "input_sha256": INPUTS,
        "replay_dependencies_sha256": {rel: digest(BASE / rel) for rel in DEPENDENCIES},
        "ordered_components": COMPONENTS, "attaching_coefficients": COEFFICIENTS,
        "retained_movie_context": movie, "lower_geometry_reference": materials["lower_geometry_reference"],
        "static_A_comparison": {"side_lengths": [4, 1, 6], "puncture_1": marks_a["disk-1"]},
        "exact_21_mark_and_pure_foot_coordinate_round_trip": True,
        "certificate": certificate,
    }


def validate_search(result):
    assert result["task"] == "SSR-E03at" and result["input_sha256"] == INPUTS
    assert result["source_sha256"] == digest(Path(__file__))
    passes = result["passes"]
    assert len(passes) == (1 if passes[0]["success"] else 2)
    for outcome, (births, states, seconds) in zip(passes, PASSES):
        limits, stats = outcome["limits"], outcome["statistics"]
        assert [limits[k] for k in ("births", "admitted_states", "search_seconds")] == [births, states, seconds]
        assert 1 <= stats["tested"] <= stats["admitted"] <= states
        assert sum(outcome["admitted_by_preparatory_depth"].values()) == stats["admitted"]
        assert sum(outcome["tested_by_preparatory_depth"].values()) == stats["tested"]
        assert sum(outcome["tested_by_births_used"].values()) == stats["tested"]
        assert max(map(int, outcome["tested_by_births_used"])) <= births
        assert max(map(int, outcome["admitted_by_preparatory_depth"])) < MAX_MOVES
        assert stats.get(f"offered_{BIRTH}", 0) <= BIRTH_RANK_LIMIT * stats.get("completed_birth_rankings", 0)
        assert sum(kind == BIRTH for kind, _ in outcome["moves"]) <= births
    selected = min(passes, key=lambda p: (not p["success"], p["score"]))
    assert result["selected_pass"] == passes.index(selected) + 1
    return selected


def encode(data):
    return json.dumps(data, indent=1) + "\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--first", type=Path, help="save the deterministic first-step certificate")
    mode.add_argument("--search", type=Path, help="save the bounded search receipt and both certificates to a directory")
    mode.add_argument("--replay", type=Path, help="reconstruct and verify either word certificate")
    args = parser.parse_args()
    fixed, material, comp_a = fixed_input()
    if args.first:
        args.first.write_text(encode(replay(fixed, material, comp_a, [FIRST], False)))
    elif args.search:
        result = search(fixed)
        selected = validate_search(result)
        first = replay(fixed, material, comp_a, [FIRST], False)
        word = replay(fixed, material, comp_a, selected["moves"], selected["success"])
        assert first["certificate"]["levels"] == word["certificate"]["levels"][:2]
        for name, record in (("first.json", first), ("word.json", word), ("search_receipt.json", result)):
            (args.search / name).write_text(encode(record))
    else:
        expected = raw.read(args.replay)
        reconstructed = replay(fixed, material, comp_a, expected["certificate"]["moves"], expected["success"])
        result = encode(reconstructed)
        assert json.loads(result) == expected
        print(result, end="")


if __name__ == "__main__":
    main()
