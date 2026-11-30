"""SSR-E03az: bounded face search for saved move 12 on B's descendant."""

import argparse
from collections import Counter
from heapq import heappop, heappush
from itertools import chain, count, permutations
import json
from pathlib import Path
from platform import python_version
import runpy
from time import monotonic


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
MOVE11 = runpy.run_path(str(BASE / "row1_move11_faces/replay.py"))
MOVE10, PRIOR, raw = (MOVE11[key] for key in ("MOVE10", "PRIOR", "raw"))
show, pack, digest, neighborhood = (MOVE10[key] for key in ("show", "pack", "digest", "neighborhood"))
MIXED_III, PURE_III, BIRTH, DELETION = (MOVE10[key] for key in ("MIXED_III", "PURE_III", "BIRTH", "DELETION"))
REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE12_20261130.md"
BASELINE = "55f7b9737ede40ab72878fe7c2f2b1c4ee8ff05d"
INPUTS = {
    "row1_move11_faces/word.json": "c60a8c6369b3e774ff36b102f123854392d2f708e69b96b1b2698762ee6d3042",
    "row1_move11_check/receipt.json": "bbc317077338ef74ed950c66380817a0a065592f977dfa900bcd4e49c11d709c",
    "row1_move11_marks/receipt.json": "883d70165fcdeec60325721116ba3d924fc4a183b74555dddf6675840ee26e26",
    REQUEST: "2787975a957e020ef4bb39933c34f0dc91187d0a40df10a7dd2e72d6902acf2d",
    **{name: value for name, value in MOVE11["INPUTS"].items()
       if name.startswith(("row1_movie/", "row1_move5_feet/", "row1_move9_corner_", "row1_belts/"))},
}
SAVED_TRIANGLE = [[1, 1], [4, 0], [3, 1]]
FIRST = [MIXED_III, [[29, 1], [58, 2], [64, 1]]]
MAX_MOVES = 16
PASSES = ((0, 2_000, 60), (3, 4_000, 90))
BIRTH_RANK_LIMIT = MOVE10["BIRTH_RANK_LIMIT"]
BIRTH_COMPONENT_PAIRS = ({1, 3}, {2, 3}, {1, 4}, {2, 4})
Node = MOVE10["Node"]


def fixed_input():
    for name, expected in INPUTS.items():
        assert digest(BASE / name) == expected, name
    producer, checker, materials = (raw.read(BASE / name) for name in list(INPUTS)[:3])
    origin = producer["certificate"]["levels"][-1]
    independent = checker["levels"][-1]
    marks = materials["levels"][-1]
    assert checker["exact_production_chart_face_move_and_mark_agreement"]
    assert materials["exact_round_trip_of_all_21_rows_and_both_closed_attaching_intervals"]
    assert origin["marks"] == independent["marks"] == marks["marks"] and len(marks["marks"]) == 21
    assert origin["lower_attaching_intervals"] == marks["lower_attaching_intervals"]
    twins, arrows = raw.initial(origin["endpoint_raw"])
    charts, _ = MOVE10["chart_views"](twins, arrows)
    assert len(twins) == 236
    assert raw.initial(independent["normalized_chart"]) == charts["normalized"]
    assert all(raw.initial(marks[f"endpoint_{c}"]) == chart for c, chart in charts.items())
    assert raw.initial(origin["endpoint_normalized"]) == charts["normalized"]
    stages = raw.read(BASE / "row1_movie/stage_1.json")["search"]["moves"]
    assert len(stages) == 17 and stages[11]["move"] == ["RIII", SAVED_TRIANGLE]
    before, after = (stages[i]["diagram"] for i in (10, 11))
    labels = {old: current for old, current, _ in origin["pure_projection"]["stage_to_raw_chart"]}
    bases = frozenset(4 * label for label in labels.values())
    reference = raw.initial(before, labels)
    triangle = tuple(raw.normalized_slot(reference[1], 4 * labels[c] + i) for c, i in SAVED_TRIANGLE)
    assert show(triangle) == [[25, 1], [4, 0], [29, 1]]
    fixed = PRIOR["FixedInput"](
        twins, arrows, bases, triangle, raw.pure_key(*reference, bases),
        raw.pure_key(*raw.initial(after, labels), bases), labels, (before, after),
    )
    assert raw.pure_key(twins, arrows, bases) == fixed.original_projection
    assert list(map(len, PRIOR["sides_at"](fixed, twins, arrows))) == [5, 3, 3]
    return fixed, materials, origin, stages


def first_chart(fixed):
    chart = fixed.twins, fixed.arrows
    inner, _, _ = neighborhood(chart[0], PRIOR["sides_at"](fixed, *chart))
    child, = (after for move, after, _ in PRIOR["fixed_choices"](*chart, inner) if move == FIRST)
    assert show(MOVE10["rotations"](chart[1])[d] for d in pack(FIRST[1])) == [[29, 1], [58, 0], [64, 1]]
    sides = PRIOR["sides_at"](fixed, *child)
    assert [show(side) for side in sides] == [
        [[25, 1], [40, 0], [37, 1], [57, 2]], [[4, 0], [3, 3], [43, 3]], [[29, 1], [63, 0]],
    ]
    return child


def rank_births(twins, arrows, inner, outer, boundary, deadline, stats):
    first = max(twins) + 1
    near = {d & ~3 for d in boundary}
    ranked = []
    for interior, faces in ((True, inner), (False, outer)):
        for face in faces:
            for over, under in permutations(face, 2):
                if monotonic() >= deadline:
                    stats["incomplete_birth_rankings"] += 1
                    return
                if twins[over] == under or {abs(arrows[over]), abs(arrows[under])} not in BIRTH_COMPONENT_PAIRS:
                    continue
                child = raw.insert_two(twins, arrows, over, under, first, first + 4)
                incidence = sum(d & ~3 in near for d in (over, under))
                direct = sum(d in boundary for d in (over, under))
                priority = (-MOVE10["MOVE7"]["new_triangles"](child[0], first),
                            -int(interior), -incidence, -direct, over, under)
                support = {"face": show(face), "ports": show((over, under)),
                           "new_labels": [first // 4, first // 4 + 1]}
                ranked.append((priority, [BIRTH, support], child, True))
    stats["completed_birth_rankings"] += 1
    stats["eligible_birth_choices"] += len(ranked)
    stats["birth_choices_beyond_rank_limit"] += max(0, len(ranked) - BIRTH_RANK_LIMIT)
    if len(ranked) > BIRTH_RANK_LIMIT:
        stats["truncated_birth_rankings"] += 1
    for _, move, child, born in sorted(ranked, key=lambda entry: entry[0])[:BIRTH_RANK_LIMIT]:
        yield move, child, born


def immediate_inverse(fixed, move, child):
    return (move[0] == FIRST[0] and {c for c, _ in move[1]} == {c for c, _ in FIRST[1]}
            and child == (fixed.twins, fixed.arrows))


def search_pass(fixed, first, max_births, max_states, max_seconds):
    start = monotonic()
    deadline = start + max_seconds
    queue, seen, stats = [], {}, Counter()
    admitted_depth, tested_depth, tested_births = Counter(), Counter(), Counter()
    serial = count()
    best = success = None
    admission_truncated = False

    def admit(chart, word, births):
        depth = len(word)
        assert depth < MAX_MOVES and births <= max_births
        key = raw.state_key(*chart, fixed.pure_bases)
        frontier = seen.get(key, ())
        if any(d <= depth and b <= births for d, b in frontier):
            stats["dominated_rejections"] += 1
            return
        raw.check_arrows(*chart)
        assert raw.pure_key(*chart, fixed.pure_bases) == fixed.original_projection
        sides = PRIOR["sides_at"](fixed, *chart)
        seen[key] = [(d, b) for d, b in frontier if not (depth <= d and births <= b)]
        seen[key].append((depth, births))
        excess = sum(len(side) - 1 for side in sides)
        heappush(queue, (excess, depth, next(serial), Node(*chart, word, births, sides, key)))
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
        if winner := MOVE10["final_candidate"](fixed, twins, arrows, sides, inner):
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
                   "maximum_preparatory_depth": MAX_MOVES - 1,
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


def bounded_search(fixed, first):
    passes = [search_pass(fixed, first, *PASSES[0])]
    if not passes[0]["success"]:
        passes.append(search_pass(fixed, first, *PASSES[1]))
    selected = min(passes, key=lambda result: (not result["success"], result["score"]))
    return {
        "task": "SSR-E03az", "date": "2026-11-30", "timezone": "America/New_York",
        "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
        "request_baseline": BASELINE, "python": python_version(), "source_sha256": digest(Path(__file__)),
        "input_sha256": INPUTS, "passes": passes, "selected_pass": passes.index(selected) + 1,
    }


def first_material(fixed, first, marks):
    """Check the named central subedge before any other operation."""
    start = fixed.twins, fixed.arrows
    material = MOVE11["MATERIAL"]
    named = runpy.run_path(str(BASE / "row1_move9_marks/replay.py"))
    old, old_slots = MOVE10["chart_views"](*start)
    new, new_slots = MOVE10["chart_views"](*first)
    points = {convention: material["coordinates"](marks, convention) for convention in old}
    maps, _ = named["step_maps"](vars(raw), MOVE11["MARKS"], material,
                                  (old, new), (old_slots, new_slots), points, FIRST)
    images = {}
    for convention in old:
        inverse = named["inverse_map"](old[convention], new[convention], maps[convention])
        carried = named["map_points"](old[convention], new[convention], maps[convention], points[convention])
        assert named["map_points"](new[convention], old[convention], inverse, carried) == points[convention]
        images[convention] = carried
    rows = []
    for row in marks["marks"]:
        updated = row.copy()
        for convention, carried in images.items():
            dart, mate, fraction = carried[row["mark"]]
            updated[f"dart_{convention}"], updated[f"mate_{convention}"] = show((dart, mate))
            updated["fraction_from_dart_to_mate"] = named["ratio"](fraction)
            raw_dart, raw_mate, raw_fraction = images["raw"][row["mark"]]
            if convention == "normalized":
                assert (dart, mate, fraction) == (new_slots[raw_dart], new_slots[raw_mate], raw_fraction)
        rows.append(updated)
    MOVE10["mark_at"](marks["marks"], "disk-3", [64, 2], [29, 1], [1, 3])
    MOVE10["mark_at"](marks["marks"], "disk-6", [37, 2], [3, 0], [1, 2])
    MOVE10["mark_at"](marks["marks"], "Rplus", [4, 3], [13, 2], [2, 3])
    MOVE10["mark_at"](rows, "disk-3", [29, 3], [64, 0], [1, 3])
    MOVE10["mark_at"](rows, "disk-6", [37, 2], [3, 0], [1, 2])
    MOVE10["mark_at"](rows, "Rplus", [4, 3], [13, 2], [2, 3])
    support = MOVE11["local_support"](first, PRIOR["sides_at"](fixed, *first), rows)
    assert not support["boundary_marks"] and support["interior_marks"] == ["disk-6"]
    assert any(row["mark"] == "disk-3" for row in support["exterior_collar_mark_rows"])
    return rows


def move_support(fixed, before, move, index, final):
    twins, arrows = before
    sides = PRIOR["sides_at"](fixed, *before)
    inner, outer, _ = neighborhood(twins, sides)
    kind, support = move
    slots = MOVE10["rotations"](arrows)
    if kind == BIRTH:
        face = pack(support["face"])
        over, under = pack(support["ports"])
        assert face in inner + outer and over in face and under in face and under not in (over, twins[over])
        assert {abs(arrows[over]), abs(arrows[under])} in BIRTH_COMPONENT_PAIRS
        bases = tuple(4 * c for c in support["new_labels"])
        assert len(set(bases)) == 2 and all(b not in twins for b in bases)
        child = raw.insert_two(*before, over, under, *bases)
        old_bases = {d & ~3 for d in twins}
        strands = []
        for dart, height in ((over, "over"), (under, "under")):
            path, end = raw.side(child[0], dart, old_bases)
            assert end == twins[dart] and len(path) == 3
            assert all(child[1][d] == arrows[dart] for d in path)
            assert all(bool(d & 1) == (height == "over") for d in path[1:])
            strands.append({"signed_component": arrows[dart], "heights_after": [height, height],
                            "path_before_raw": [show((dart, end))],
                            "path_after_raw": [show((d, child[0][d])) for d in path]})
        inverse_face, = (
            f for f in raw.walk_faces(child[0]) if set(bases) == {d & ~3 for d in f}
            and PRIOR["admissible_deletion"](*child, f) and raw.delete_two(*child, f) == before
        )
    else:
        face = pack(support)
        bases = tuple(d & ~3 for d in face)
        if final:
            candidate, child = MOVE10["final_candidate"](fixed, *before, sides, inner)
            assert candidate == move
        else:
            children = PRIOR["fixed_choices"](*before, (inner if index == 0 else inner + outer))
            child, = (chart for legal, chart, _ in children if legal == move)
        assert (set(bases) <= fixed.pure_bases) == final
        strands = PRIOR["local_strands"](*before, *child, face)
        if kind in (MIXED_III, PURE_III):
            inverse_face = raw.normalize_triangle(tuple(d ^ 2 for d in face))
            assert inverse_face in {raw.normalize_triangle(f) for f in raw.walk_faces(child[0])}
            assert raw.type_three(*child, inverse_face) == before
        else:
            inverse_face = None
    assert index != 1 or not immediate_inverse(fixed, move, child)
    expected_delta = {BIRTH: 8, DELETION: -8}.get(kind, 0)
    assert len(child[0]) == len(twins) + expected_delta
    assert all(raw.crossing_sign(arrows, b) == raw.crossing_sign(child[1], b)
               for b in twins.keys() & child[0].keys() if b % 4 == 0)
    if kind == BIRTH:
        assert raw.crossing_sign(child[1], bases[0]) == -raw.crossing_sign(child[1], bases[1])
    old_to_normalized = slots
    new_to_normalized = MOVE10["rotations"](child[1])
    return child, {
        "kind": kind, "support_face_raw": show(face),
        "support_face_normalized": show(old_to_normalized[d] for d in face),
        "support_is_interior": PRIOR["cycle_key"](face) in {PRIOR["cycle_key"](f) for f in inner},
        "strands": strands,
        "crossing_signs_before": [[b // 4, raw.crossing_sign(arrows, b)] for b in bases if b in arrows],
        "crossing_signs_after": [[b // 4, raw.crossing_sign(child[1], b)] for b in bases if b in child[1]],
        "inverse_face_raw": show(inverse_face) if inverse_face else None,
        "inverse_face_normalized": show(new_to_normalized[d] for d in inverse_face) if inverse_face else None,
        "inverse_face_recovers_exact_joint_chart": bool(inverse_face),
    }


def level(chart, fixed, origin, stages, move, final, marks):
    twins, arrows = chart
    charts, slots = MOVE10["chart_views"](*chart)
    for convention in charts:
        raw.check_arrows(*charts[convention])
    raw.state_key(twins, arrows, fixed.pure_bases)
    cycles = {key: tuple(raw.walk_faces(view[0])) for key, view in charts.items()}
    crossings = len(twins) // 4
    assert len(cycles["raw"]) == len(cycles["normalized"]) == crossings + 2
    cycle_key = PRIOR["cycle_key"]
    assert {cycle_key(tuple(slots[d] for d in face)) for face in cycles["raw"]} == {
        cycle_key(face) for face in cycles["normalized"]
    }
    endpoints = {f"endpoint_{c}": MOVE11["emit"](*view) for c, view in charts.items()}
    assert all(raw.initial(endpoints[f"endpoint_{c}"]) == view for c, view in charts.items())
    signed_data = MOVE11["invariants"](arrows)
    assert signed_data == origin["signed_data"]
    stage_index = 11 if final else 10
    record = {
        "move": move, "crossings": crossings, "darts": len(twins), "faces": len(cycles["raw"]),
        **endpoints, "face_cycles_raw": [show(face) for face in cycles["raw"]],
        "face_cycles_normalized": [show(face) for face in cycles["normalized"]],
        "signed_data": signed_data, "attaching_coefficients": MOVE11["COEFFICIENTS"],
        "pure_projection": MOVE11["projection"](chart, fixed.pure_labels,
                                                stages[stage_index]["diagram"], stage_index),
    }
    if final:
        next_move = stages[12]["move"]
        assert next_move == ["RIII", [[4, 1], [1, 0], [16, 3]]]
        _, pure_arrows = raw.initial(stages[11]["diagram"], fixed.pure_labels)
        corners = tuple(raw.normalized_slot(pure_arrows, 4 * fixed.pure_labels[c] + i) for c, i in next_move[1])
        sides = raw.support_sides(*chart, fixed.pure_bases, corners)
        inner, _, _ = neighborhood(twins, sides)
        face = raw.normalize_triangle(tuple(side[0] for side in sides))
        literal = all(len(side) == 1 for side in sides) and face in {raw.normalize_triangle(f) for f in inner}
        record["next_pure_support"] = MOVE11["local_support"](chart, sides, []) | {
            "saved_move_index": 12, "saved_pure_move": next_move,
            "corners_raw": show(side[0] for side in sides), "corners_normalized": show(corners),
            "literal_support_present": literal, "executed": False,
        }
    else:
        record.update(MOVE11["local_support"](chart, PRIOR["sides_at"](fixed, *chart), marks or []))
    if marks is not None:
        record["marks"] = marks
    else:
        # Only the material reader owns the later name and interval coordinates.
        support = record["next_pure_support"] if final else record
        for key in ("boundary_marks", "interior_marks", "boundary_mark_rows", "interior_mark_rows",
                    "exterior_collar_mark_rows"):
            del support[key]
    return record


def replay(fixed, materials, origin, stages, moves, success, first_rows):
    assert moves[0] == FIRST and len(moves) <= (MAX_MOVES if success else MAX_MOVES - 1)
    assert (moves[-1][0] == PURE_III) == success and sum(kind == BIRTH for kind, _ in moves) <= 3
    chart = fixed.twins, fixed.arrows
    levels = [level(chart, fixed, origin, stages, None, False, materials["levels"][-1]["marks"])]
    steps = []
    for index, move in enumerate(moves):
        final = move[0] == PURE_III
        assert not final or index == len(moves) - 1
        chart, step = move_support(fixed, chart, move, index, final)
        row = level(chart, fixed, origin, stages, move[0], final, first_rows if index == 0 else None)
        steps.append(step)
        levels.append(row)
    endpoint = levels[-1]
    static_a = MOVE11["raw"].read(BASE / "row1_move9_corner_search/arm_a.json")["certificate"]["levels"][-1]
    marks_a = MOVE11["raw"].read(BASE / "row1_move9_corner_marks/arm_a.json")["levels"][-1]["marks"]
    return {
        "task": "SSR-E03az", "date": "2026-11-30", "timezone": "America/New_York",
        "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
        "request_baseline": BASELINE, "source_sha256": digest(Path(__file__)), "input_sha256": INPUTS,
        "replay_dependencies_sha256": {name: digest(BASE / name) for name in (
            "row1_move11_faces/replay.py", *MOVE11["DEPENDENCIES"], "row1_move9_marks/replay.py",
        )},
        "ordered_components": MOVE10["COMPONENTS"], "handle_framings": MOVE11["FRAMINGS"],
        "retained_movie_context": materials["retained_movie_context"],
        "static_A_comparison": {"crossings": static_a["crossings"], "stage_1_move_index": 8,
                                "puncture_1": next(row for row in marks_a if row["mark"] == "disk-1")},
        "success": success,
        "certificate": {
            "moves": moves, "endpoint": endpoint["endpoint_raw"],
            "endpoint_normalized": endpoint["endpoint_normalized"],
            "signed_data": endpoint["signed_data"], "component_map": [[i, 1] for i in range(4)],
            "stage_to_endpoint_chart": endpoint["pure_projection"]["stage_to_raw_chart"],
            "requested_first_face_raw": FIRST[1], "saved_pure_move12_face": SAVED_TRIANGLE,
            "replay_steps": steps, "levels": levels,
        },
    }


def validate_search(result):
    passes = result["passes"]
    assert len(passes) == (1 if passes[0]["success"] else 2)
    for outcome, (births, states, seconds) in zip(passes, PASSES):
        limits, stats = outcome["limits"], outcome["statistics"]
        assert [limits[key] for key in ("births", "admitted_states", "search_seconds")] == [births, states, seconds]
        assert 1 <= stats["tested"] <= stats["admitted"] <= states
        assert sum(outcome["admitted_by_preparatory_depth"].values()) == stats["admitted"]
        assert sum(outcome["tested_by_preparatory_depth"].values()) == stats["tested"]
        assert sum(outcome["tested_by_births_used"].values()) == stats["tested"]
        assert max(map(int, outcome["tested_by_births_used"])) <= births
        assert max(map(int, outcome["admitted_by_preparatory_depth"])) < MAX_MOVES
        assert stats.get(f"offered_{BIRTH}", 0) <= BIRTH_RANK_LIMIT * stats.get("completed_birth_rankings", 0)
        assert sum(kind == BIRTH for kind, _ in outcome["moves"]) <= births
    selected = min(passes, key=lambda outcome: (not outcome["success"], outcome["score"]))
    assert result["selected_pass"] == passes.index(selected) + 1
    return selected


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--search", type=Path, help="write the bounded search and deterministic charts to a directory")
    mode.add_argument("--replay", type=Path, help="reconstruct and verify a saved word certificate")
    args = parser.parse_args()
    fixed, materials, origin, stages = fixed_input()
    first = first_chart(fixed)
    first_rows = first_material(fixed, first, materials["levels"][-1])
    if args.search:
        result = bounded_search(fixed, first)
        selected = validate_search(result)
        first_receipt = replay(fixed, materials, origin, stages, [FIRST], False, first_rows)
        word = replay(fixed, materials, origin, stages, selected["moves"], selected["success"], first_rows)
        assert first_receipt["certificate"]["levels"] == word["certificate"]["levels"][:2]
        for name, record in (("first.json", first_receipt), ("word.json", word), ("search_receipt.json", result)):
            (args.search / name).write_text(MOVE10["encode"](record))
    else:
        expected = raw.read(args.replay)
        word = replay(fixed, materials, origin, stages, expected["certificate"]["moves"],
                      expected["success"], first_rows)
        result = MOVE10["encode"](word)
        assert json.loads(result) == expected
        print(result, end="")


if __name__ == "__main__":
    main()
