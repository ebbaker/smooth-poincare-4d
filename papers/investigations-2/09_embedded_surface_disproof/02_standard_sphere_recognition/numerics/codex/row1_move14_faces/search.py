"""SSR-E03bf. Produce and audit the bounded marked replay of saved move 14."""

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
MOVE13 = runpy.run_path(str(BASE / "row1_move13_faces/search.py"))
MOVE12, MOVE11, MOVE10, PRIOR, raw = (MOVE13[k] for k in ("MOVE12", "MOVE11", "MOVE10", "PRIOR", "raw"))
show, pack, digest, neighborhood = (MOVE13[k] for k in ("show", "pack", "digest", "neighborhood"))
MIXED_III, BIRTH, DELETION = (MOVE13[k] for k in ("MIXED_III", "BIRTH", "DELETION"))
PURE_II = "pure RII deletion"
MARKS = MOVE13["MARKS"]
ENGINE = MOVE13["ENGINE"]
MARKED = ENGINE["marked"]
REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE14_20261130.md"
BASELINE = "4fd38228698d"
INPUTS = {
    "row1_move13_faces/word.json": "610835017989576e01a4f93f42779dbe5def691249e1c00ec324d4cd26924bd2",
    "row1_move13_check/receipt.json": "a89e5348b797b0aa46593d01b7898d9c97daea4f309b7a674c0b5dcc517a6824",
    "row1_move13_marks/receipt.json": "5f776485b05527fe9edb602719e591333f5136a83703e5821eb12718be32d6f2",
    REQUEST: "2027aca9b9792485743c0b820eeb1c7afce3ec6c0fa1aa1c09084547bd870157",
    **{name: value for name, value in MOVE13["INPUTS"].items()
       if name.startswith(("row1_movie/", "row1_move5_feet/", "row1_move9_corner_", "row1_belts/"))},
}
SAVED_FACE = [[6, 1], [1, 0]]
FIRST = [DELETION, [[53, 2], [54, 3]]]
PASSES = ((0, 16, 2_000, 45, 0), (4, 20, 8_000, 90, 48))
MaterialError = MOVE13["MaterialError"]


def fixed_input():
    for name, expected in INPUTS.items():
        assert digest(BASE / name) == expected, name
    producer, checker, materials = (raw.read(BASE / name) for name in list(INPUTS)[:3])
    origin, independent, inherited = (
        producer["certificate"]["levels"][-1], checker["levels"][-1], materials["levels"][-1]
    )
    assert producer["success"] and checker["exact_production_chart_face_strand_arrow_and_inverse_agreement"]
    assert materials["exact_round_trip_of_all_21_rows_and_both_closed_attaching_intervals"]
    assert independent["marks"] == inherited["marks"] and len(inherited["marks"]) == 21
    chart = raw.initial(origin["endpoint_raw"])
    assert len(chart[0]) == 284
    charts, _ = MOVE10["chart_views"](*chart)
    assert raw.initial(independent["normalized_chart"]) == charts["normalized"]
    assert all(raw.initial(inherited[f"endpoint_{key}"]) == view for key, view in charts.items())
    assert raw.initial(origin["endpoint_normalized"]) == charts["normalized"]
    stages = raw.read(BASE / "row1_movie/stage_1.json")["search"]["moves"]
    assert len(stages) == 17 and stages[13]["move"] == ["RII", 1, [1, 6]]
    assert stages[13]["supporting_faces"] == [SAVED_FACE]
    before, after = (stages[i]["diagram"] for i in (12, 13))
    labels = {old: current for old, current, _ in origin["pure_projection"]["stage_to_raw_chart"]}
    assert {labels[1], labels[6]} == {1, 25}
    bases = frozenset(4 * label for label in labels.values())
    survivors = frozenset(4 * labels[label] for label in after["crossing_labels"])
    reference = raw.initial(before, labels)
    corners = tuple(raw.normalized_slot(reference[1], 4 * labels[c] + i) for c, i in SAVED_FACE)
    assert show(corners) == [[1, 1], [25, 0]]
    fixed = PRIOR["FixedInput"](
        *chart, bases, corners, raw.pure_key(*reference, bases),
        raw.pure_key(*raw.initial(after, labels), survivors), labels, (before, after),
    )
    assert raw.pure_key(*chart, bases) == fixed.original_projection
    assert list(map(len, PRIOR["sides_at"](fixed, *chart))) == [4, 8]
    feet = raw.read(BASE / "row1_move5_feet/receipt.json")["inverse_levels_17_through_5"]
    return fixed, producer, materials, stages, (feet["13"], feet["14"])


def first_chart(fixed):
    chart = fixed.twins, fixed.arrows
    inner, outer, _ = neighborhood(chart[0], PRIOR["sides_at"](fixed, *chart))
    (move, child, _), = PRIOR["fixed_choices"](*chart, inner + outer)
    assert move == FIRST and pack(move[1]) in inner
    assert show(MOVE10["rotations"](chart[1])[d] for d in pack(move[1])) == [[53, 0], [54, 1]]
    assert [raw.crossing_sign(chart[1], 4 * label) for label in (53, 54)] == [-1, 1]
    assert [show(side) for side in PRIOR["sides_at"](fixed, *child)][0] == [[1, 1], [28, 2]]
    assert list(map(len, PRIOR["sides_at"](fixed, *child))) == [2, 8]
    assert child[0][pack([[28, 2]])[0]] == pack([[25, 1]])[0]
    return child


class Material(MOVE13["Material"]):
    def pure_paths(self, chart, final):
        if not final:
            return super().pure_paths(chart, False)
        _, stage_arrows = raw.initial(self.fixed.stage_charts[1])
        survivors = frozenset(base for base in self.fixed.pure_bases if base in chart[0])
        paths = {}
        for number, reference in enumerate(self.feet[1], 1):
            start, finish = (raw.normalized_slot(
                chart[1], 4 * self.fixed.pure_labels[d[0]] + raw.normalized_slot(stage_arrows, pack([d])[0]) % 4
            ) for d in (reference["dart"], reference["mate"]))
            path, end = raw.side(chart[0], start, survivors)
            assert end == finish and all(chart[1][d] == -1 for d in path)
            paths[f"foot-{number}"] = path
        return paths

    def advance(self, before, after, move, material, *, exact=False):
        if move[0] != PURE_II:
            return super().advance(before, after, move, material, exact=exact)
        assert self.feet[0] == self.feet[1]
        result = super().advance(before, after, [DELETION, move[1]], material, exact=exact)
        assert self.pure_paths(after, True) == self.pure_paths(after, False)
        return result

    def replay(self, word):
        chart = self.initial_chart
        state = self.start
        for index, move in enumerate(word, 1):
            if move[0] == PURE_II:
                child = raw.delete_two(*chart, pack(move[1]))
            else:
                child = MARKED["replay_move"](vars(raw), chart, move)
            try:
                state, _, _ = self.advance(chart, child, move, state, exact=True)
            except MaterialError as error:
                raise MaterialError(error.reason, index) from error
            chart = child
        return state


def pure_candidate(fixed, chart, sides, inner):
    if any(len(side) != 1 for side in sides):
        return None
    corners = tuple(side[0] for side in sides)
    face = next((face for face in inner if PRIOR["cycle_key"](face) == PRIOR["cycle_key"](corners)), None)
    if face is None or not PRIOR["admissible_deletion"](*chart, face):
        return None
    assert {d // 4 for d in face} == {1, 25}
    child = raw.delete_two(*chart, face)
    survivors = fixed.pure_bases - {d & ~3 for d in face}
    assert len(survivors) == 12 and raw.pure_key(*child, survivors) == fixed.target_projection
    MOVE11["projection"](child, fixed.pure_labels, fixed.stage_charts[1], 13)
    return [PURE_II, show(face)], child


def move_support(fixed, chart, move, index):
    if move[0] != PURE_II:
        return MOVE12["move_support"](fixed, chart, move, index, False)
    sides = PRIOR["sides_at"](fixed, *chart)
    inner, _, _ = neighborhood(chart[0], sides)
    legal, child = pure_candidate(fixed, chart, sides, inner)
    assert legal == move
    face = pack(move[1])
    rotations = MOVE10["rotations"](chart[1])
    return child, {
        "kind": PURE_II, "support_face_raw": show(face),
        "support_face_normalized": show(rotations[d] for d in face),
        "support_is_interior": True, "strands": PRIOR["local_strands"](*chart, *child, face),
        "crossing_signs_before": [[d // 4, raw.crossing_sign(chart[1], d & ~3)] for d in face],
        "crossing_signs_after": [], "inverse_face_raw": None, "inverse_face_normalized": None,
        "inverse_face_recovers_exact_joint_chart": False,
    }


def record_level(fixed, policy, stages, chart, material, origin, move, final):
    twins, arrows = chart
    charts, slots = MOVE10["chart_views"](*chart)
    raw.check_arrows(*chart)
    survivors = frozenset(base for base in fixed.pure_bases if base in twins)
    raw.state_key(*chart, survivors)
    cycles = {key: tuple(raw.walk_faces(view[0])) for key, view in charts.items()}
    crossings = len(twins) // 4
    assert len(cycles["raw"]) == len(cycles["normalized"]) == crossings + 2
    cycle_key = PRIOR["cycle_key"]
    assert {cycle_key(tuple(slots[d] for d in face)) for face in cycles["raw"]} == {
        cycle_key(face) for face in cycles["normalized"]
    }
    endpoints = {f"endpoint_{key}": MOVE11["emit"](*view) for key, view in charts.items()}
    assert all(raw.initial(endpoints[f"endpoint_{key}"]) == view for key, view in charts.items())
    signed_data = MOVE11["invariants"](arrows)
    # The deleted pure pair has opposite signs on the same pure strand pair.
    assert signed_data == origin["signed_data"]
    stage_index = 13 if final else 12
    projection = MOVE11["projection"](chart, fixed.pure_labels, stages[stage_index]["diagram"], stage_index)
    assert projection["checked_darts"] == (48 if final else 56)
    points, intervals = material
    points = {"raw": points, "normalized": {name: (slots[d], slots[e], t)
              for name, (d, e, t) in points.items()}}
    inherited = policy.inherited
    metadata = {row["mark"]: {k: row[k] for k in ("kind", "signed_component", "intersection_sign")
                              if k in row} for row in inherited["marks"]}
    signed_marks = MOVE11["MATERIAL"]["checked_report"](
        MOVE11["MARKS"], vars(raw), chart, points, metadata, move, inherited, inherited["marks"])
    marks = signed_marks["marks"]
    protected = {
        key: {"pure_edge_in_printed_direction": [ref["dart"], ref["mate"]],
              "raw": values["raw"], "normalized": [
                  part | {"directed_joint_edge": show(slots[d] for d in pack(part["directed_joint_edge"]))}
                  for part in values["raw"]]}
        for (key, values), ref in zip(intervals.items(), policy.feet[final], strict=True)
    }
    record = {
        "move": move, "crossings": crossings, "darts": len(twins), "faces": len(cycles["raw"]),
        **endpoints, "face_cycles_raw": [show(face) for face in cycles["raw"]],
        "face_cycles_normalized": [show(face) for face in cycles["normalized"]],
        "signed_data": signed_data, "attaching_coefficients": MOVE11["COEFFICIENTS"],
        "pure_projection": projection, "lower_attaching_intervals": protected,
        "protected_rows": [row for row in marks if row["mark"] in ("foot-1", "foot-2", "Lminus")],
        "marks": marks,
    }
    if not final:
        record.update(MOVE11["local_support"](chart, PRIOR["sides_at"](fixed, *chart), marks))
    else:
        saved_face, = stages[14]["supporting_faces"]
        assert stages[14]["move"] == ["RIII", saved_face]
        _, stage_arrows = raw.initial(stages[13]["diagram"], fixed.pure_labels)
        corners = tuple(raw.normalized_slot(stage_arrows, 4 * fixed.pure_labels[c] + i) for c, i in saved_face)
        sides = raw.support_sides(*chart, survivors, corners)
        inner, _, _ = neighborhood(twins, sides)
        face = tuple(side[0] for side in sides)
        literal = (all(len(side) == 1 for side in sides)
                   and cycle_key(face) in {cycle_key(f) for f in inner}
                   and raw.normalize_triangle(face) is not None)
        record["next_pure_support"] = MOVE11["local_support"](chart, sides, marks) | {
            "saved_move_index": 14, "saved_pure_move": stages[14]["move"], "saved_pure_face": saved_face,
            "corners_raw": show(face), "corners_normalized": show(corners),
            "literal_support_present": literal, "executed": False,
        }
    return record


def first_material_audit(before, after, step, first_level, next_level):
    assert step["crossing_signs_before"] == [[53, -1], [54, 1]]
    assert step["crossing_signs_after"] == []
    assert len(step["strands"]) == 2
    assert {tuple(row["heights_before"]) for row in step["strands"]} == {("over", "over"), ("under", "under")}
    assert all(len(row["path_before_raw"]) == 3 and len(row["path_after_raw"]) == 1 for row in step["strands"])
    old_edges = {frozenset(pack(edge)) for row in step["strands"] for edge in row["path_before_raw"]}
    incident = [row for row in first_level["marks"]
                if frozenset(pack([row["dart_raw"], row["mate_raw"]])) in old_edges]
    assert not incident and first_level["marks"] == next_level["marks"]
    assert first_level["lower_attaching_intervals"] == next_level["lower_attaching_intervals"]
    for level in (first_level, next_level):
        assert not level["boundary_marks"] and not level["interior_marks"]
        hplus, = (row for row in level["exterior_collar_mark_rows"] if row["mark"] == "Hplus")
        MOVE10["mark_at"]([hplus], "Hplus", [12, 1], [48, 3], [1, 2])
        MOVE10["mark_at"](level["marks"], "foot-1", [27, 1], [19, 0], [1, 2])
        MOVE10["mark_at"](level["marks"], "foot-2", [36, 2], [4, 3], [4, 9])
        MOVE10["mark_at"](level["marks"], "Lminus", [36, 2], [4, 3], [1, 2])
    pure, = (row for row in step["strands"] if tuple(row["heights_before"]) == ("over", "over"))
    assert abs(pure["signed_component"]) <= 2
    assert frozenset(pack(pure["path_after_raw"][0])) == frozenset(pack([[28, 2], [25, 1]]))
    trefoil, = (row for row in step["strands"] if tuple(row["heights_before"]) == ("under", "under"))
    assert abs(trefoil["signed_component"]) == 3
    assert len(before[0]) - len(after[0]) == 8
    return {
        "affected_named_rows": incident, "all_21_named_rows_preserve_coordinates": True,
        "both_closed_intervals_preserve_coordinates": True,
        "Hplus_before_and_after_in_rim_exterior_collar": hplus,
        "rim_lengths_before": first_level["side_lengths"], "rim_lengths_after": next_level["side_lengths"],
    }


def provenance():
    return {
        "task": "SSR-E03bf", "date": "2026-11-30", "timezone": "America/New_York",
        "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
        "request_baseline": BASELINE, "source_sha256": digest(Path(__file__)), "input_sha256": INPUTS,
    }


def replay(fixed, producer, materials, stages, policy, moves, success):
    assert moves[0] == FIRST and (moves[-1][0] == PURE_II) == success
    assert len(moves) <= 20 and sum(kind == BIRTH for kind, _ in moves) <= 4
    chart = policy.initial_chart
    origin = producer["certificate"]["levels"][-1]
    state = policy.start
    levels = [record_level(fixed, policy, stages, chart, state, origin, None, False)]
    steps = []
    for index, move in enumerate(moves):
        final = move[0] == PURE_II
        assert not final or index == len(moves) - 1
        child, record = move_support(fixed, chart, move, index)
        assert index != 1 or not immediate_inverse(fixed, move, child)
        following, _, mapping = policy.advance(chart, child, move, state, exact=True)
        if move[0] in (BIRTH, DELETION, PURE_II):
            inverse = MARKED["inverse_map"](chart, child, mapping)
            record["raw_affine_pieces"] = MARKS["affine_report"](MARKED, chart, child, mapping)
            record["raw_inverse_affine_pieces"] = MARKS["affine_report"](MARKED, child, chart, inverse)
        if move[0] == BIRTH:
            _, record["birth_supports_raw"] = MARKS["birth_map"](ENGINE, chart, child, move, *state)
        if move[0] in (DELETION, PURE_II):
            record["inverse_birth"] = MOVE13["inverse_deletion"](chart, child, move, record)
        levels.append(record_level(fixed, policy, stages, child, following, origin, move[0], final))
        if index == 0:
            record["first_material_and_collar_audit"] = first_material_audit(chart, child, record, *levels)
        chart, state = child, following
        steps.append(record)
    endpoint = levels[-1]
    return {
        **provenance(),
        "replay_dependencies_sha256": {name: digest(BASE / name) for name in (
            "row1_move13_faces/search.py", "row1_move12_faces/search.py", "row1_move12_marks/replay.py",
            "row1_move11_faces/replay.py", "row1_move9_corner_marks/replay.py", *MOVE11["DEPENDENCIES"],
        )},
        "ordered_components": MOVE10["COMPONENTS"], "handle_framings": MOVE11["FRAMINGS"],
        "retained_movie_context": materials["retained_movie_context"],
        "static_A_comparison": producer["static_A_comparison"], "success": success,
        "certificate": {
            "moves": moves, "endpoint": endpoint["endpoint_raw"],
            "endpoint_normalized": endpoint["endpoint_normalized"],
            "signed_data": endpoint["signed_data"], "component_map": [[i, 1] for i in range(4)],
            "stage_to_endpoint_chart": endpoint["pure_projection"]["stage_to_raw_chart"],
            "requested_first_face_raw": FIRST[1], "saved_pure_move14_face": SAVED_FACE,
            "replay_steps": steps, "levels": levels,
        },
    }


def immediate_inverse(fixed, move, child):
    return move[0] == BIRTH and raw.state_key(*child, fixed.pure_bases) == raw.state_key(
        fixed.twins, fixed.arrows, fixed.pure_bases)


class Node(NamedTuple):
    chart: tuple
    word: tuple
    births: int
    sides: list
    key: tuple
    material: tuple


def ranked_births(fixed, chart, inner, outer, rim, limit, deadline, stats):
    twins, arrows = chart
    fresh = max(twins) + 1
    new_bases = {fresh, fresh + 4}
    nearby = {d & ~3 for d in rim}
    corners = {d & ~3 for d in fixed.triangle}
    ranked = []
    seen_ports = set()
    for interior, faces in ((True, inner), (False, outer)):
        for face in faces:
            for over, under in permutations(face, 2):
                if monotonic() >= deadline:
                    stats["incomplete_birth_rankings"] += 1
                    stats["choices_considered_in_incomplete_rankings"] += len(ranked)
                    return
                if twins[over] == under or {abs(arrows[over]), abs(arrows[under])} not in MOVE12["BIRTH_COMPONENT_PAIRS"]:
                    continue
                if (over, under) in seen_ports:
                    stats["duplicate_birth_ports_in_ranking"] += 1
                    continue
                seen_ports.add((over, under))
                child = raw.insert_two(*chart, over, under, fresh, fresh + 4)
                sides = PRIOR["sides_at"](fixed, *child)
                child_inner, child_outer, _ = neighborhood(child[0], sides)
                opens_corner = False
                for local in child_inner + child_outer:
                    if len(local) != 3:
                        continue
                    bases = {d & ~3 for d in local}
                    if bases & corners and bases & new_bases and raw.normalize_triangle(local):
                        opens_corner = True
                        break
                excess = sum(len(side) - 1 for side in sides)
                incident = sum(d & ~3 in nearby for d in (over, under))
                direct = sum(d in rim for d in (over, under))
                rank = (-int(opens_corner), excess, -MOVE10["MOVE7"]["new_triangles"](child[0], fresh),
                        -int(interior), -incident, -direct, over, under)
                move = [BIRTH, {"face": show(face), "ports": show((over, under)),
                                "new_labels": [fresh // 4, fresh // 4 + 1]}]
                ranked.append((rank, move, child, True))
    stats["completed_birth_rankings"] += 1
    stats["eligible_birth_choices"] += len(ranked)
    stats["birth_choices_beyond_rank_limit"] += max(0, len(ranked) - limit)
    if len(ranked) > limit:
        stats["truncated_birth_rankings"] += 1
    for _, move, child, born in sorted(ranked, key=lambda entry: entry[0])[:limit]:
        yield move, child, born


def search_pass(fixed, policy, first, first_material, limits):
    max_births, max_moves, max_admissions, max_seconds, rank_limit = limits
    started = monotonic()
    deadline = started + max_seconds
    queue, seen = [], {}
    stats, rejections = Counter(), Counter()
    admitted_depth, tested_depth, tested_births = Counter(), Counter(), Counter()
    serial = count()
    best = success = None
    admission_truncated = False

    def admit(chart, word, births, material, stamp):
        nonlocal best
        depth = len(word)
        key = raw.state_key(*chart, fixed.pure_bases), stamp
        frontier = seen.get(key, ())
        if any(old_depth <= depth and old_births <= births for old_depth, old_births in frontier):
            stats["dominated_rejections"] += 1
            return
        raw.check_arrows(*chart)
        assert raw.pure_key(*chart, fixed.pure_bases) == fixed.original_projection
        seen[key] = [(d, b) for d, b in frontier if not (depth <= d and births <= b)] + [(depth, births)]
        sides = PRIOR["sides_at"](fixed, *chart)
        excess = sum(len(side) - 1 for side in sides)
        insertion = next(serial)
        heappush(queue, (excess, depth, insertion, Node(chart, word, births, sides, key, material)))
        stats["admitted"] += 1
        admitted_depth[depth] += 1
        score = excess, sum(len(side) > 1 for side in sides), depth, insertion
        if best is None or score < best[0]:
            # Admission has already checked both signed receiving paths. Invert
            # the rational maps on each newly better prefix before saving it.
            policy.replay(word)
            best = (score, word, sides)

    admit(first, (FIRST,), 0, first_material, policy.attachment_key(first, first_material))
    while queue and monotonic() < deadline:
        _, depth, _, node = heappop(queue)
        chart, word, births, sides, key, material = node
        if (depth, births) not in seen[key]:
            stats["stale_queue_entries"] += 1
            continue
        stats["tested"] += 1
        tested_depth[depth] += 1
        tested_births[births] += 1
        inner, outer, rim = neighborhood(chart[0], sides)
        if candidate := pure_candidate(fixed, chart, sides, inner):
            stats["literal_pure_targets_tested"] += 1
            final_word = (*word, candidate[0])
            try:
                policy.replay(final_word)
            except MaterialError as error:
                stats["literal_pure_targets_rejected_on_material"] += 1
                rejections[f"completion level {error.level}: {error.reason}"] += 1
            else:
                success = ((0, 0, depth + 1), final_word, sides)
                break
        if depth >= max_moves - 1:
            stats["depth_bound_states"] += 1
            continue
        if stats["admitted"] >= max_admissions:
            admission_truncated = True
            stats["expansions_skipped_at_admission_cap"] += 1
            continue
        stats["expanded"] += 1
        choices = PRIOR["fixed_choices"](*chart, inner + outer)
        if births < max_births:
            choices = chain(choices, ranked_births(fixed, chart, inner, outer, rim, rank_limit, deadline, stats))
        else:
            stats["expansions_at_birth_budget"] += 1
        for move, child, born in choices:
            if monotonic() >= deadline:
                break
            if stats["admitted"] >= max_admissions:
                admission_truncated = True
                stats["expansions_cut_at_admission_cap"] += 1
                break
            stats[f"offered_{move[0]}"] += 1
            if depth == 1 and immediate_inverse(fixed, move, child):
                stats["immediate_inverse_rejections"] += 1
                continue
            try:
                following, stamp = policy.advance(chart, child, move, material)
            except MaterialError as error:
                stats["protected_transfer_rejections"] += 1
                rejections[error.reason] += 1
                continue
            admit(child, (*word, move), births + born, following, stamp)

    elapsed = monotonic() - started
    timed_out = elapsed >= max_seconds
    termination = ("literal signed marked pure endpoint reached" if success else
                   "search time cap" if timed_out else "admission cap" if admission_truncated else
                   "local queue exhausted")
    score, word, sides = success or best
    return {
        "success": success is not None, "termination": termination,
        "limits": {"births": max_births, "total_moves_including_final": max_moves,
                   "preparatory_depth": max_moves - 1, "admissions": max_admissions,
                   "seconds": max_seconds, "ranked_births": rank_limit},
        "protection_in_duplicate_key": True,
        "time_cap_reached": timed_out, "admission_truncated": admission_truncated,
        "elapsed_search_seconds": round(elapsed, 6),
        "statistics": dict(sorted(stats.items())), "unprocessed_queue_entries": len(queue),
        "admitted_by_preparatory_depth": dict(sorted(admitted_depth.items())),
        "tested_by_preparatory_depth": dict(sorted(tested_depth.items())),
        "tested_by_births_used": dict(sorted(tested_births.items())),
        "material_rejection_reasons": dict(sorted(rejections.items())),
        "score": list(score[:3]), "moves": list(word),
        "last_preparatory_raw_sides": [show(side) for side in sides],
    }


def validate_search(passes):
    assert 1 <= len(passes) <= 2 and (passes[-1]["success"] or len(passes) == 2)
    assert not any(outcome["success"] for outcome in passes[:-1])
    for outcome, limits in zip(passes, PASSES):
        births, moves, admissions, seconds, rank_limit = limits
        assert list(outcome["limits"].values()) == [births, moves, moves - 1, admissions, seconds, rank_limit]
        stats = outcome["statistics"]
        assert 1 <= stats["tested"] <= stats["admitted"] <= admissions
        histogram = zip(
            ("admitted_by_preparatory_depth", "tested_by_preparatory_depth", "tested_by_births_used"),
            (stats["admitted"], stats["tested"], stats["tested"]),
            (moves - 1, moves - 1, births),
        )
        for field, total, limit in histogram:
            assert sum(outcome[field].values()) == total and max(map(int, outcome[field])) <= limit
        assert len(outcome["moves"]) <= moves - int(not outcome["success"])
        assert sum(kind == BIRTH for kind, _ in outcome["moves"]) <= births
    return min(passes, key=lambda outcome: (not outcome["success"], outcome["score"]))


def run_search(replay_inputs, first, first_material, destination):
    fixed, _, _, _, policy = replay_inputs
    destination.mkdir(parents=True, exist_ok=True)
    first_certificate = replay(*replay_inputs, [FIRST], False)
    (destination / "first.json").write_text(encode(first_certificate))
    passes = []
    for limits in PASSES:
        result = search_pass(fixed, policy, first, first_material, limits)
        passes.append(result)
        print(f'{result["termination"]}: {result["statistics"]}, score {result["score"]}, '
              f'word {result["moves"]}', flush=True)
        if result["success"]:
            break
    selected = validate_search(passes)
    word = replay(*replay_inputs, selected["moves"], selected["success"])
    assert first_certificate["certificate"]["levels"] == word["certificate"]["levels"][:2]
    (destination / "word.json").write_text(encode(word))
    receipt = {
        **provenance(), "python": python_version(),
        "chart_key": ("Labeled pure signed oriented chart with spectator crossing labels quotiented, "
                      "plus both ordered attachment piece positions along their signed receiving paths and their "
                      "joint and pure rational bounds. Dominance compares depth and births used."),
        "queue_ranking": ["rim excess", "depth", "insertion order"],
        "birth_ranking_ascending": ["negative newborn corner III flag", "resulting rim excess",
                                    "negative number of newborn triangles", "negative interior flag",
                                    "negative rim-crossing incidence", "negative direct rim incidence",
                                    "raw over dart", "raw under dart"],
        "partial_selection": ["rim excess", "nontrivial sides", "depth", "admission order"],
        "passes": passes, "selected_pass": passes.index(selected) + 1,
        "first_sha256": digest(destination / "first.json"), "word_sha256": digest(destination / "word.json"),
    }
    (destination / "search_receipt.json").write_text(MOVE10["encode"](receipt))


def encode(data):
    return MOVE13["encode"](data)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--first", action="store_true", help="emit first-operation certificate")
    mode.add_argument("--search", type=Path, help="write the bounded search receipts")
    mode.add_argument("--replay", type=Path, help="verify and reproduce one certificate")
    args = parser.parse_args()
    fixed, producer, materials, stages, feet = fixed_input()
    chart = first_chart(fixed)
    policy = Material(fixed, materials["levels"][-1], feet)
    replay_inputs = fixed, producer, materials, stages, policy
    if args.first:
        print(encode(replay(*replay_inputs, [FIRST], False)), end="")
    elif args.replay:
        expected = raw.read(args.replay)
        word = replay(*replay_inputs, expected["certificate"]["moves"], expected["success"])
        assert json.loads(encode(word)) == expected
        print(encode(word), end="")
    else:
        first_material, _, _ = policy.advance(policy.initial_chart, chart, FIRST, policy.start, exact=True)
        run_search(replay_inputs, chart, first_material, args.search)


if __name__ == "__main__":
    main()
