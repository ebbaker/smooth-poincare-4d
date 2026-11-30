"""SSR-E03bc: bounded marked preparation of saved move 13."""

import argparse
from collections import Counter
from fractions import Fraction
from hashlib import sha256
from heapq import heappop, heappush
from itertools import chain, count, permutations, product
import json
from pathlib import Path
from platform import python_version
import runpy
from time import monotonic
from typing import NamedTuple


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
MOVE12 = runpy.run_path(str(BASE / "row1_move12_faces/search.py"))
MOVE11, MOVE10, PRIOR, raw = (MOVE12[k] for k in ("MOVE11", "MOVE10", "PRIOR", "raw"))
show, pack, digest, neighborhood = (MOVE12[k] for k in ("show", "pack", "digest", "neighborhood"))
MIXED_III, PURE_III, BIRTH, DELETION = (MOVE12[k] for k in ("MIXED_III", "PURE_III", "BIRTH", "DELETION"))
MARKS = runpy.run_path(str(BASE / "row1_move12_marks/replay.py"))
ENGINE = runpy.run_path(str(BASE / "row1_move9_corner_marks/replay.py"))
REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE13_20261130.md"
BASELINE = "a3373c7d93f02f1e8f0157eb3654b6a0911ea83a"
INPUTS = {
    "row1_move12_faces/word.json": "da386bcc4b4b5b413132edf182b1f6279583c1ca24cc5d16c898e370bfff9a64",
    "row1_move12_check/receipt.json": "297569574a976ba82f2320c2614e8e4d16d4b2b80b14d567701a53928a6f2360",
    "row1_move12_marks/receipt.json": "5a0be7068f146d4603036a27104959f26231f731b2cce03a878e323783dbd512",
    REQUEST: "75a829c964ff665fc67228064d25623707a12371d8e12779b39da0db06d0b8e4",
    **{name: value for name, value in MOVE12["INPUTS"].items()
       if name.startswith(("row1_movie/", "row1_move5_feet/", "row1_move9_corner_", "row1_belts/"))},
}
SAVED_TRIANGLE = [[4, 1], [1, 0], [16, 3]]
REQUESTED_FIRST = pack([[36, 3], [51, 2], [54, 0]])
FIRST = [MIXED_III, show(raw.normalize_triangle(REQUESTED_FIRST))]
PASSES = ((0, 20, 2_000, 45, 0), (4, 20, 8_000, 90, 24), (5, 24, 8_000, 90, 48))
ComponentPairs = MOVE12["BIRTH_COMPONENT_PAIRS"]


class MaterialError(Exception):
    def __init__(self, reason, level=None):
        self.reason, self.level = reason, level
        super().__init__(reason)


class Node(NamedTuple):
    chart: tuple
    word: tuple
    births: int
    sides: list
    key: tuple
    material: object


def fixed_input():
    for name, expected in INPUTS.items():
        assert digest(BASE / name) == expected, name
    producer, checker, materials = (raw.read(BASE / name) for name in list(INPUTS)[:3])
    origin = producer["certificate"]["levels"][-1]
    independent = checker["levels"][-1]
    inherited = materials["levels"][-1]
    assert checker["exact_production_chart_face_strand_arrow_and_inverse_agreement"]
    assert materials["exact_round_trip_of_all_21_rows_and_both_closed_attaching_intervals"]
    assert independent["marks"] == inherited["marks"] and len(inherited["marks"]) == 21
    twins, arrows = raw.initial(origin["endpoint_raw"])
    charts, _ = MOVE10["chart_views"](twins, arrows)
    assert len(twins) == 252
    assert raw.initial(independent["normalized_chart"]) == charts["normalized"]
    assert all(raw.initial(inherited[f"endpoint_{c}"]) == chart for c, chart in charts.items())
    assert raw.initial(origin["endpoint_normalized"]) == charts["normalized"]
    stages = raw.read(BASE / "row1_movie/stage_1.json")["search"]["moves"]
    assert len(stages) == 17 and stages[12]["move"] == ["RIII", SAVED_TRIANGLE]
    before, after = (stages[i]["diagram"] for i in (11, 12))
    labels = {old: current for old, current, _ in origin["pure_projection"]["stage_to_raw_chart"]}
    bases = frozenset(4 * label for label in labels.values())
    reference = raw.initial(before, labels)
    triangle = tuple(raw.normalized_slot(reference[1], 4 * labels[c] + i) for c, i in SAVED_TRIANGLE)
    assert show(triangle) == [[4, 1], [25, 0], [36, 3]]
    fixed = PRIOR["FixedInput"](
        twins, arrows, bases, triangle, raw.pure_key(*reference, bases),
        raw.pure_key(*raw.initial(after, labels), bases), labels, (before, after),
    )
    assert raw.pure_key(twins, arrows, bases) == fixed.original_projection
    assert list(map(len, PRIOR["sides_at"](fixed, twins, arrows))) == [7, 1, 7]
    feet = raw.read(BASE / "row1_move5_feet/receipt.json")["inverse_levels_17_through_5"]
    return fixed, producer, materials, stages, (feet["12"], feet["13"])


def first_chart(fixed):
    chart = fixed.twins, fixed.arrows
    inner, _, _ = neighborhood(chart[0], PRIOR["sides_at"](fixed, *chart))
    child, = (after for move, after, _ in PRIOR["fixed_choices"](*chart, inner) if move == FIRST)
    assert show(MOVE10["rotations"](chart[1])[d] for d in REQUESTED_FIRST) == [[36, 3], [51, 2], [54, 2]]
    assert [show(side) for side in PRIOR["sides_at"](fixed, *child)] == [
        [[4, 1], [67, 1], [65, 1], [63, 2], [64, 2], [23, 1]],
        [[25, 0]], [[36, 3], [53, 1], [58, 0], [57, 0], [37, 3], [40, 2]],
    ]
    return child


class Material:
    def __init__(self, fixed, inherited, feet):
        self.fixed, self.feet = fixed, feet
        self.start = (MOVE11["MATERIAL"]["coordinates"](inherited, "raw"),
                      inherited["lower_attaching_intervals"])
        self.initial_chart = fixed.twins, fixed.arrows
        self.inherited = inherited

    def pure_paths(self, chart, final):
        _, stage_arrows = raw.initial(self.fixed.stage_charts[final])
        all_paths = {}
        for number, reference in enumerate(self.feet[final], 1):
            start, finish = (raw.normalized_slot(chart[1],
                             4 * self.fixed.pure_labels[d[0]] + raw.normalized_slot(stage_arrows, pack([d])[0]) % 4)
                             for d in (reference["dart"], reference["mate"]))
            path, end = raw.side(chart[0], start, self.fixed.pure_bases)
            assert end == finish and all(chart[1][d] == -1 for d in path)
            all_paths[f"foot-{number}"] = path
        return all_paths

    def attachment_key(self, chart, material, final=False):
        points, attachments = material
        paths = self.pure_paths(chart, final)
        key = []
        for name, intervals in attachments.items():
            path = paths[name]
            detail = []
            previous = None
            pure_cursor = Fraction(5, 12)
            center = set()
            foot, _, t = points[name]
            for part in intervals["raw"]:
                d, e = pack(part["directed_joint_edge"])
                if d not in path:
                    raise MaterialError(f"{name} leaves its signed receiving pure edge on {show((d, e))}")
                low, high = MARKS["bounds"](part, "closed_joint_interval")
                u, v = MARKS["bounds"](part, "closed_pure_interval")
                assert chart[0][d] == e and 0 <= low < high <= 1 and u == pure_cursor < v
                location = path.index(d)
                if previous is not None:
                    p, b = previous
                    assert (location == p and b == low) or (location == p + 1 and b == 1 and low == 0)
                if d == foot and low <= t <= high:
                    center.add(ENGINE["marked"]["interpolate"](t, (low, high), (u, v)))
                previous, pure_cursor = (location, high), v
                detail.append((location, low, high, u, v))
            assert pure_cursor == Fraction(7, 12) and center == {Fraction(1, 2)}
            key.append(tuple(detail))
        end = attachments["foot-2"]["raw"][-1]
        d, e = pack(end["directed_joint_edge"])
        assert points["Lminus"] == (d, e, MARKS["bounds"](end, "closed_joint_interval")[1])
        if final:
            assert len(paths["foot-2"]) == 1
        return tuple(key)

    def advance(self, before, after, move, material, *, exact=False):
        points, intervals = material
        marked = ENGINE["marked"]
        Piece = marked["Piece"]
        final = move[0] == PURE_III
        if move[0] == BIRTH:
            try:
                mapping, _ = MARKS["birth_map"](ENGINE, before, after, move, points, intervals)
            except ValueError as error:
                raise MaterialError(str(error)) from error
        else:
            face = pack(move[1])
            if move[0] == DELETION:
                deletion, _ = MOVE11["MATERIAL"]["deletion_intervals"](before, after, face)
                mapping = {d: [Piece(MARKS["FULL"], e, (a, b))] for d, (e, a, b) in deletion.items()}
            else:
                germs, _ = MOVE11["MARKS"]["triangle_map"](vars(raw), face, before, after)
                mapping = {d: [Piece(MARKS["FULL"], germs.get(d, d), MARKS["FULL"])] for d in before[0]}
        new_points = marked["map_points"](before, after, mapping, points)
        new_intervals = MARKS["transfer_attachments"](ENGINE, {"raw": after}, {"raw": mapping}, intervals)
        following = new_points, new_intervals
        key = self.attachment_key(after, following, final)
        if final:
            assert [ref["dart"] for ref in self.feet[0]][1] == [4, 1]
            assert [ref["mate"] for ref in self.feet[0]][1] == [16, 0]
            assert [ref["dart"] for ref in self.feet[1]][1] == [16, 2]
            assert [ref["mate"] for ref in self.feet[1]][1] == [4, 3]
            central, = self.pure_paths(before, False)["foot-2"]
            new_central, = self.pure_paths(after, True)["foot-2"]
            assert points["foot-2"][0] == points["Lminus"][0] == central
            assert new_points["foot-2"][0] == new_points["Lminus"][0] == new_central
            assert all(points[n][2] == new_points[n][2] for n in ("foot-2", "Lminus"))
        if exact:
            inverse = marked["inverse_map"](before, after, mapping)
            assert marked["map_points"](after, before, inverse, new_points) == points
            restored = MARKS["transfer_attachments"](ENGINE, {"raw": before}, {"raw": inverse}, new_intervals)
            assert all(restored[name]["raw"] == intervals[name]["raw"] for name in restored)
            return following, key, mapping
        return following, key

    def replay(self, word):
        chart = self.initial_chart
        state = self.start
        for index, move in enumerate(word, 1):
            child = ENGINE["marked"]["replay_move"](vars(raw), chart, move)
            try:
                state, _, _ = self.advance(chart, child, move, state, exact=True)
            except MaterialError as error:
                raise MaterialError(error.reason, index) from error
            chart = child
        return state


def ranked_births(fixed, chart, inner, outer, boundary, limit, deadline, stats, corner_priority):
    if not corner_priority:
        yield from MOVE12["rank_births"](*chart, inner, outer, boundary, deadline, stats)
        return
    twins, arrows = chart
    first = max(twins) + 1
    near = {dart & ~3 for dart in boundary}
    target = {d & ~3 for d in fixed.triangle}
    ranked = []
    for interior, faces in ((True, inner), (False, outer)):
        for face in faces:
            for over, under in permutations(face, 2):
                if monotonic() >= deadline:
                    stats["incomplete_birth_rankings"] += 1
                    return
                if twins[over] == under or {abs(arrows[over]), abs(arrows[under])} not in ComponentPairs:
                    continue
                child = raw.insert_two(*chart, over, under, first, first + 4)
                sides = PRIOR["sides_at"](fixed, *child)
                child_inner, child_outer, _ = neighborhood(child[0], sides)
                new = {first, first + 4}
                corner = False
                for local in child_inner + child_outer:
                    bases = {d & ~3 for d in local}
                    if bases & target and bases & new and raw.normalize_triangle(local):
                        corner = True
                        break
                incidence = sum(d & ~3 in near for d in (over, under))
                direct = sum(d in boundary for d in (over, under))
                priority = (-int(corner), -MOVE10["MOVE7"]["new_triangles"](child[0], first),
                            -int(interior), -incidence, -direct, over, under)
                move = [BIRTH, {"face": show(face), "ports": show((over, under)),
                                "new_labels": [first // 4, first // 4 + 1]}]
                ranked.append((priority, move, child, True))
    stats["completed_birth_rankings"] += 1
    stats["eligible_birth_choices"] += len(ranked)
    stats["birth_choices_beyond_rank_limit"] += max(0, len(ranked) - limit)
    if len(ranked) > limit:
        stats["truncated_birth_rankings"] += 1
    for _, move, child, born in sorted(ranked, key=lambda entry: entry[0])[:limit]:
        yield move, child, born


def search_pass(fixed, first, policy, first_material, limits, protect):
    max_births, max_moves, max_states, max_seconds, rank_limit = limits
    start = monotonic()
    deadline = start + max_seconds
    queue, seen, stats = [], {}, Counter()
    depths, tests, births_tested = Counter(), Counter(), Counter()
    serial = count()
    best = success = None
    rejected_targets = []
    rejection_reasons = Counter()
    truncated = False

    def admit(chart, word, births, material=None, stamp=None):
        depth = len(word)
        key = raw.state_key(*chart, fixed.pure_bases)
        if protect:
            key = (key, stamp)
        frontier = seen.get(key, ())
        if any(d <= depth and b <= births for d, b in frontier):
            stats["dominated_rejections"] += 1
            return
        raw.check_arrows(*chart)
        assert raw.pure_key(*chart, fixed.pure_bases) == fixed.original_projection
        sides = PRIOR["sides_at"](fixed, *chart)
        seen[key] = [(d, b) for d, b in frontier if not (depth <= d and births <= b)] + [(depth, births)]
        excess = sum(len(side) - 1 for side in sides)
        heappush(queue, (excess, depth, next(serial), Node(chart, word, births, sides, key, material)))
        stats["admitted"] += 1
        depths[depth] += 1

    admit(first, (FIRST,), 0, first_material, policy.attachment_key(first, first_material))
    while queue and monotonic() < deadline:
        excess, depth, insertion, node = heappop(queue)
        chart, word, births, sides, key, material = node
        if (depth, births) not in seen[key]:
            stats["stale_queue_entries"] += 1
            continue
        stats["tested"] += 1
        tests[depth] += 1
        births_tested[births] += 1
        rank = (excess, sum(len(side) > 1 for side in sides), depth, insertion)
        if best is None or rank < best[0]:
            try:
                policy.replay(word)
            except MaterialError as error:
                stats["better_prefixes_rejected_on_material"] += 1
                rejection_reasons[error.reason] += 1
            else:
                best = (rank, word, sides)
        inner, outer, boundary = neighborhood(chart[0], sides)
        if winner := MOVE10["final_candidate"](fixed, *chart, sides, inner):
            candidate = (*word, winner[0])
            try:
                policy.replay(candidate)
            except MaterialError as error:
                rejected_targets.append({"moves": candidate, "first_offending_level": error.level,
                                         "reason": error.reason})
            else:
                success = ((0, 0, depth + 1), candidate, sides)
                break
        if depth >= max_moves - 1:
            stats["depth_bound_states"] += 1
            continue
        if stats["admitted"] >= max_states:
            truncated = True
            stats["expansions_skipped_at_admission_cap"] += 1
            continue
        stats["expanded"] += 1
        choices = PRIOR["fixed_choices"](*chart, inner + outer)
        if births < max_births:
            choices = chain(choices, ranked_births(fixed, chart, inner, outer, boundary,
                                                   rank_limit, deadline, stats, protect))
        else:
            stats["expansions_at_birth_budget"] += 1
        for move, child, born in choices:
            if monotonic() >= deadline:
                break
            if stats["admitted"] >= max_states:
                truncated = True
                stats["expansions_cut_at_admission_cap"] += 1
                break
            stats[f"offered_{move[0]}"] += 1
            if depth == 1 and child == (fixed.twins, fixed.arrows):
                stats["immediate_inverse_rejections"] += 1
                continue
            if protect:
                try:
                    new_material, stamp = policy.advance(chart, child, move, material)
                except MaterialError as error:
                    stats["protected_transfer_rejections"] += 1
                    rejection_reasons[error.reason] += 1
                    continue
                admit(child, (*word, move), births + born, new_material, stamp)
            else:
                admit(child, (*word, move), births + born)

    timeout = monotonic() >= deadline
    reason = ("literal signed marked pure endpoint reached" if success else "search time cap" if timeout
              else "admission cap" if truncated else "local queue exhausted")
    rank, word, sides = success or best
    return {
        "success": success is not None, "termination": reason,
        "limits": {"births": max_births, "total_moves_including_final": max_moves,
                   "preparatory_depth": max_moves - 1, "admissions": max_states,
                   "seconds": max_seconds, "ranked_births": rank_limit},
        "protection_in_duplicate_key": protect, "time_cap_reached": timeout, "admission_truncated": truncated,
        "elapsed_search_seconds": round(monotonic() - start, 6),
        "statistics": dict(sorted(stats.items())), "unprocessed_queue_entries": len(queue),
        "admitted_by_preparatory_depth": dict(sorted(depths.items())),
        "tested_by_preparatory_depth": dict(sorted(tests.items())),
        "tested_by_births_used": dict(sorted(births_tested.items())),
        "rejected_geometric_completions": rejected_targets,
        "material_rejection_reasons": dict(sorted(rejection_reasons.items())),
        "score": list(rank[:3]), "moves": list(word),
        "last_preparatory_raw_sides": [show(side) for side in sides],
    }


def bounded_search(fixed, first, policy, first_material):
    passes = []
    for n, limits in enumerate(PASSES):
        result = search_pass(fixed, first, policy, first_material, limits, n == 2)
        passes.append(result)
        if result["success"]:
            break
    selected = min(passes, key=lambda result: (not result["success"], result["score"]))
    return {"task": "SSR-E03bc", "date": "2026-11-30", "timezone": "America/New_York",
            "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
            "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
            "request_baseline": BASELINE, "python": python_version(),
            "source_sha256": digest(Path(__file__)), "input_sha256": INPUTS,
            "passes": passes, "selected_pass": passes.index(selected) + 1}


def record_level(fixed, policy, stage, chart, material, origin, move, final, include_marks):
    twins, arrows = chart
    charts, slots = MOVE10["chart_views"](*chart)
    raw.check_arrows(*chart)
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
    stage_index = 12 if final else 11
    projection = MOVE11["projection"](chart, fixed.pure_labels, stage[stage_index]["diagram"], stage_index)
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
    }
    if include_marks:
        record["marks"] = marks
    if not final:
        record.update(MOVE11["local_support"](chart, PRIOR["sides_at"](fixed, *chart), marks))
    else:
        assert stage[13]["move"] == ["RII", 1, [1, 6]]
        saved_face, = stage[13]["supporting_faces"]
        assert saved_face == [[6, 1], [1, 0]]
        _, stage_arrows = raw.initial(stage[12]["diagram"], fixed.pure_labels)
        corners = tuple(raw.normalized_slot(stage_arrows, 4 * fixed.pure_labels[c] + i) for c, i in saved_face)
        sides = raw.support_sides(*chart, fixed.pure_bases, corners)
        inner, _, _ = neighborhood(twins, sides)
        face = tuple(side[0] for side in sides)
        literal = (all(len(side) == 1 for side in sides)
                   and cycle_key(face) in {cycle_key(f) for f in inner}
                   and PRIOR["admissible_deletion"](*chart, face))
        record["next_pure_support"] = MOVE11["local_support"](chart, sides, marks) | {
            "saved_move_index": 13, "saved_pure_move": stage[13]["move"], "saved_pure_face": saved_face,
            "corners_raw": show(face), "corners_normalized": show(corners),
            "literal_support_present": literal, "executed": False,
        }
    return record


def inverse_deletion(before, after, move, record):
    """Reinsert the two material strands in one face and restore within-crossing slots."""
    bases = tuple(4 * c for c, _ in move[1])
    joined = [{*pack(strand["path_after_raw"][0])}
              for kind in ("over", "under") for strand in record["strands"]
              if tuple(strand["heights_before"]) == (kind, kind)]
    assert len(joined) == 2
    for face in raw.walk_faces(after[0]):
        for over, under in permutations(face, 2):
            if {over, after[0][over]} != joined[0] or {under, after[0][under]} != joined[1]:
                continue
            for fresh in permutations(bases):
                twins, arrows = raw.insert_two(*after, over, under, *fresh)
                for flips in product((0, 2), repeat=2):
                    offsets = dict(zip(fresh, flips))
                    slots = {d: d ^ offsets.get(d & ~3, 0) for d in twins}
                    restored = ({slots[d]: slots[e] for d, e in twins.items()},
                                {slots[d]: a for d, a in arrows.items()})
                    if restored == before:
                        return {"face_raw": show(face), "ports_raw_over_then_under": show((over, under)),
                                "new_labels": [crossing // 4 for crossing in fresh],
                                "slot_rotations_on_new_labels": list(flips),
                                "recovers_exact_joint_chart": True}
    raise AssertionError("no signed local inverse for the selected deletion")


def replay(fixed, producer, materials, stage, policy, moves, success):
    assert moves[0] == FIRST and (moves[-1][0] == PURE_III) == success
    assert len(moves) <= 24 and sum(kind == BIRTH for kind, _ in moves) <= 5
    chart = policy.initial_chart
    origin = producer["certificate"]["levels"][-1]
    state = policy.start
    levels = [record_level(fixed, policy, stage, chart, state, origin, None, False, True)]
    steps = []
    for index, move in enumerate(moves):
        final = move[0] == PURE_III
        assert not final or index == len(moves) - 1
        child, record = MOVE12["move_support"](fixed, chart, move, index, final)
        assert index != 1 or child != policy.initial_chart
        state, _, mapping = policy.advance(chart, child, move, state, exact=True)
        if move[0] in (BIRTH, DELETION):
            marked = ENGINE["marked"]
            inverse = marked["inverse_map"](chart, child, mapping)
            record["raw_affine_pieces"] = MARKS["affine_report"](marked, chart, child, mapping)
            record["raw_inverse_affine_pieces"] = MARKS["affine_report"](marked, child, chart, inverse)
        if move[0] == DELETION:
            record["inverse_birth"] = inverse_deletion(chart, child, move, record)
        chart = child
        levels.append(record_level(fixed, policy, stage, child, state, origin, move[0], final, index == 0))
        steps.append(record)
    endpoint = levels[-1]
    return {
        "task": "SSR-E03bc", "date": "2026-11-30", "timezone": "America/New_York",
        "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
        "request_baseline": BASELINE, "source_sha256": digest(Path(__file__)), "input_sha256": INPUTS,
        "replay_dependencies_sha256": {name: digest(BASE / name) for name in (
            "row1_move12_faces/search.py", "row1_move12_marks/replay.py",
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
            "requested_first_face_raw": show(REQUESTED_FIRST), "saved_pure_move13_face": SAVED_TRIANGLE,
            "replay_steps": steps, "levels": levels,
        },
    }


def encode(data):
    return json.dumps(data, separators=(",", ":")) + "\n"


def validate_search(result):
    passes = result["passes"]
    assert 1 <= len(passes) <= 3 and (passes[-1]["success"] or len(passes) == 3)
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
        assert sum(kind == BIRTH for kind, _ in outcome["moves"]) <= births
    selected = min(passes, key=lambda outcome: (not outcome["success"], outcome["score"]))
    assert result["selected_pass"] == passes.index(selected) + 1
    return selected


def compact_rejections(result):
    for outcome in result["passes"]:
        rejected = outcome["rejected_geometric_completions"]
        histogram = Counter((item["first_offending_level"], item["reason"]) for item in rejected)
        outcome["rejected_geometric_completions"] = {
            "count": len(rejected), "first": rejected[0] if rejected else None,
            "by_offending_level_and_reason": [
                {"level": level, "reason": reason, "count": total}
                for (level, reason), total in sorted(histogram.items())],
            "ordered_records_sha256": sha256(encode(rejected).encode()).hexdigest(),
        }
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--search", type=Path, help="write bounded search receipt and charts to this directory")
    mode.add_argument("--replay", type=Path, help="reconstruct and verify a saved word certificate")
    mode.add_argument("--selection", type=Path, help="publish charts from a previously run search receipt")
    args = parser.parse_args()
    fixed, producer, materials, stages, feet = fixed_input()
    chart = first_chart(fixed)
    policy = Material(fixed, materials["levels"][-1], feet)
    first_material, _, _ = policy.advance(policy.initial_chart, chart, FIRST, policy.start, exact=True)
    if args.replay:
        expected = raw.read(args.replay)
        word = replay(fixed, producer, materials, stages, policy, expected["certificate"]["moves"], expected["success"])
        result = encode(word)
        assert json.loads(result) == expected
        print(result, end="")
        return
    if args.search:
        result = bounded_search(fixed, chart, policy, first_material)
        destination = args.search
    else:
        result = raw.read(args.selection)
        destination = HERE
    selected = validate_search(result)
    first = replay(fixed, producer, materials, stages, policy, [FIRST], False)
    word = replay(fixed, producer, materials, stages, policy, selected["moves"], selected["success"])
    assert first["certificate"]["levels"] == word["certificate"]["levels"][:2]
    for name, data in (("first.json", first), ("word.json", word)):
        (destination / name).write_text(encode(data))
    (destination / "search_receipt.json").write_text(MOVE10["encode"](compact_rejections(result)))


if __name__ == "__main__":
    main()
