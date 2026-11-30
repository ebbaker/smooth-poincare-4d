"""SSR-E03ap breadth-first move-9 corner tests and signed chart replay."""

import argparse
from collections import Counter, deque
from fractions import Fraction
from itertools import chain, permutations
import json
from pathlib import Path
from platform import python_version
import runpy
from time import monotonic
from typing import NamedTuple


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
PRIOR = runpy.run_path(str(BASE / "row1_move9_faces/search.py"))
raw = PRIOR["raw"]
show, pack, digest, rotations, neighborhood, cycle_key = (
    PRIOR[key] for key in ("show", "pack", "digest", "rotations", "neighborhood", "cycle_key")
)
INPUTS = {
    "row1_move9_faces/word.json": "2fd2f232ce7fad5bf6954982b0d678c4b0fa149be0d59888010e8d5275e32205",
    "row1_move9_check/receipt.json": "d612d8759dc0c83bf89a907f885532f48de30aff7d76385f9d93f997b2598292",
    "row1_move9_marks/receipt.json": "4422f7e6dc5711ea7a28644127ec7673971a7b9ca1500358d526424f45845413",
    **{name: value for name, value in PRIOR["INPUTS"].items() if name.startswith(("row1_movie/", "row1_move5_feet/"))},
}
DEPENDENCIES = (
    "row1_move9_faces/search.py", "row1_move9_marks/replay.py", "row1_move7_marks/replay.py",
    "row1_move8_marks/replay.py", *PRIOR["SUPPORT_FILES"][:-1],
    "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE9_CORNER_TEST_20261130.md",
)
SOURCE = "801ea1905e830f163d8f1ec7f037bcdceaa47e1f"
MAX_MOVES, MAX_STATES, MAX_SECONDS = 10, 12_000, 90
BIRTH = "inverse mixed RII"
MIXED_III = "mixed RIII"
PURE_III = "pure RIII"
UPPER = 4
CORNERS = (25, 35, 0)
HEIGHTS = ("under", "over")  # Height of gamma_u.
FIRST_A = [BIRTH, {"face": [[0, 1], [25, 0], [39, 1], [40, 3], [35, 2]],
                   "ports": [[40, 3], [25, 0]], "new_labels": [61, 62]}]
FIRST_B = PRIOR["FIRST"]


class History(NamedTuple):
    born: bool = False
    events: tuple = ()
    decreased: frozenset = frozenset()


class Node(NamedTuple):
    twins: dict
    arrows: dict
    sides: list
    columns: tuple
    word: tuple
    history: History


def fixed_input():
    for name, expected in INPUTS.items():
        assert digest(BASE / name) == expected, name
    source, check, marks = [raw.read(BASE / name) for name in list(INPUTS)[:3]]
    producer = source["certificate"]["levels"][7]
    checker = check["levels"][7]
    assert check["exact_production_chart_agreement"]
    mark_rows = marks["levels"][7]["marks"]
    assert mark_rows == checker["marks"] and len(mark_rows) == 21
    assert marks["exact_round_trip_at_every_level"] and marks["exact_pure_foot_coordinate_round_trip"]
    twins, arrows = raw.initial(producer["endpoint_raw"])
    normalized = raw.initial(producer["endpoint_normalized"])
    slot = rotations(arrows)
    assert normalized == ({slot[d]: slot[e] for d, e in twins.items()}, {slot[d]: a for d, a in arrows.items()})
    assert raw.initial(checker["normalized_chart"]) == normalized
    for row in mark_rows:
        dart, mate = pack((row["dart_raw"], row["mate_raw"]))
        assert (twins[dart], arrows[dart]) == (mate, row["signed_component"])
        assert (slot[dart], slot[mate]) == pack((row["dart_normalized"], row["mate_normalized"]))
        assert 0 < Fraction(*row["fraction_from_dart_to_mate"]) < 1
    for name, dart, mate, fraction in (
        ("disk-1", [40, 2], [39, 3], [2, 3]),
        ("disk-6", [37, 2], [59, 2], [1, 2]),
    ):
        row, = (row for row in mark_rows if row["mark"] == name)
        assert [row["dart_raw"], row["mate_raw"], row["fraction_from_dart_to_mate"]] == [dart, mate, fraction]
    stage = raw.read(BASE / "row1_movie/stage_1.json")["search"]["moves"]
    assert len(stage) == 17 and stage[8]["move"] == ["RIII", PRIOR["SAVED_TRIANGLE"]]
    labels = {old: current for old, current, _ in producer["pure_projection"]["stage_to_raw_chart"]}
    pure_bases = frozenset(4 * v for v in labels.values())
    stage_before, stage_after = stage[7]["diagram"], stage[8]["diagram"]
    reference_before = raw.initial(stage_before, labels)
    triangle = tuple(raw.normalized_slot(reference_before[1], 4 * labels[c] + i) for c, i in PRIOR["SAVED_TRIANGLE"])
    assert show(triangle) == [[25, 0], [35, 2], [0, 1]]
    original = raw.pure_key(*reference_before, pure_bases)
    target = raw.pure_key(*raw.initial(stage_after, labels), pure_bases)
    fixed = PRIOR["FixedInput"](twins, arrows, pure_bases, triangle, original, target, labels,
                                (stage_before, stage_after))
    assert raw.pure_key(twins, arrows, pure_bases) == original
    assert max(twins) // 4 == 60 and len(twins) == 4 * 56
    sides = PRIOR["sides_at"](fixed, twins, arrows)
    assert [show(side) for side in sides] == producer["side_subedges_raw"]
    assert tuple(map(len, sides)) == (1, 3, 1)
    assert signed_columns(twins, arrows, sides) == ((0, 0), (1, 1), (0, 0))
    return fixed, mark_rows, marks["retained_movie_context"]


def upper_visits(twins, arrows, side):
    for d in side[:-1]:
        visit = twins[d]
        if abs(arrows[raw.rotate(visit, 1)]) == UPPER:
            yield visit, HEIGHTS[1 - (visit & 1)], raw.crossing_sign(arrows, visit & ~3)


def signed_columns(twins, arrows, sides):
    result = []
    for side in sides:
        sums = Counter()
        for _, height, sign in upper_visits(twins, arrows, side):
            sums[height] += sign
        result.append(tuple(sums[h] for h in HEIGHTS))
    return tuple(result)


def side_details(twins, arrows, sides):
    columns = signed_columns(twins, arrows, sides)
    slot = rotations(arrows)
    return [
        {"unsigned_intervening_crossings": len(side) - 1,
         "signed_by_gamma_height": dict(zip(HEIGHTS, sums)),
         "signed_gamma_sum": sum(sums),
         "gamma_visits": [{"raw_pure_visit": raw.display(d), "normalized_pure_visit": raw.display(slot[d]),
                           "gamma_height": h, "crossing_sign": s}
                          for d, h, s in upper_visits(twins, arrows, side)]}
        for side, sums in zip(sides, columns, strict=True)
    ]


def corner_event(twins, arrows, move):
    if move[0] != MIXED_III:
        return None
    face = pack(move[1])
    labels = {d // 4 for d in face}
    corners = labels.intersection(CORNERS)
    if len(corners) != 1:
        return None
    corner, = corners
    other = labels - {corner}
    if not all(UPPER in (abs(arrows[4 * c]), abs(arrows[4 * c + 1])) for c in other):
        return None
    contacts = []
    for d in face:
        pair = (d, twins[d])
        if pair[1] // 4 == corner:
            pair = pair[::-1]
        at_corner, at_mixed = pair
        if at_corner // 4 == corner:
            assert at_mixed // 4 in other and abs(arrows[raw.rotate(at_mixed, 1)]) == UPPER
            contacts.append((abs(arrows[at_corner]), at_corner % 4, HEIGHTS[1 - (at_mixed & 1)]))
    assert len(contacts) == 2 and {c[1] % 2 for c in contacts} == {0, 1}
    return corner, tuple(sorted(contacts))


def advance_history(arm, start, before, after, move, event, history):
    columns_changed = [
        (i, j, right - left)
        for i, (old, new) in enumerate(zip(before, after, strict=True))
        for j, (left, right) in enumerate(zip(old, new, strict=True)) if left != right
    ]
    if event is None:
        assert not columns_changed
    else:
        corner, contacts = event
        affected = {25: {0, 1}, 35: {1, 2}, 0: {0, 2}}[corner]
        assert {i for i, _, _ in columns_changed} == affected
        assert len(columns_changed) == 2 and all(abs(d) == 1 for _, _, d in columns_changed)
        if arm == "A":
            if corner == 0 or len(history.events) == 2:
                return None
            i1_height, = (height for component, _, height in contacts if component == 2)
            if i1_height != {25: "over", 35: "under"}[corner]:
                return None
            if history.events and history.events[0][0] != corner:
                return None
            column, change = next((j, d) for i, j, d in columns_changed if i == 1)
            if change != -1 or column in history.decreased:
                return None
        elif len(history.events) == 5:
            return None
    reached = {i for i, (a, b) in enumerate(zip(start[1], after[1], strict=True)) if b < a}
    events = history.events + ((event,) if event else ())
    return History(history.born or move[0] == BIRTH, events, history.decreased | reached)


def birth_choices(twins, arrows, faces):
    for face in faces:
        for over, under in permutations(face, 2):
            colors = {abs(arrows[over]), abs(arrows[under])}
            if twins[over] == under or colors not in ({1, UPPER}, {2, UPPER}):
                continue
            move = [BIRTH, {"face": show(face), "ports": show((over, under)), "new_labels": [61, 62]}]
            yield move, raw.insert_two(twins, arrows, over, under, 4 * 61, 4 * 62)


def mixed_choices(fixed, twins, arrows, faces):
    for move, child, _ in PRIOR["fixed_choices"](twins, arrows, faces):
        if move[0] == "mixed RII deletion":
            assert not any(d & ~3 in fixed.pure_bases for d in pack(move[1]))
        yield move, child


def final_candidate(fixed, node, inner, arm):
    if any(len(side) != 1 for side in node.sides):
        return None
    events = [event[0] for event in node.history.events]
    if arm == "A":
        if len(events) != 2 or node.history.decreased != {0, 1}:
            return None
    elif len(events) < 3 or (len(events) == 3 and sorted(events) != sorted(CORNERS)):
        return None
    face = raw.normalize_triangle(tuple(side[0] for side in node.sides))
    if face is None or face not in {raw.normalize_triangle(f) for f in inner}:
        return None
    child, arrows = raw.type_three(node.twins, node.arrows, face)
    raw.check_arrows(child, arrows)
    if raw.pure_key(child, arrows, fixed.pure_bases) != fixed.target_projection:
        return None
    # Projection checks all labeled darts in both their charts, with signed arrows.
    PRIOR["level"](child, arrows, fixed, True)
    return PURE_III, show(face)


def first_inverse(fixed, move, twins, arrows):
    # The forced III's inverse uses the same three crossings.
    return (move[0] == MIXED_III and {c for c, _ in move[1]} == {c for c, _ in FIRST_B[1]}
            and raw.state_key(twins, arrows, fixed.pure_bases)
            == raw.state_key(fixed.twins, fixed.arrows, fixed.pure_bases))


def prefix_rank(node):
    return (sum(len(side) - 1 for side in node.sides), sum(map(abs, node.columns[1])),
            -len(node.history.decreased), len(node.word))


def search(fixed, arm):
    start = monotonic()
    queue, seen, stats = deque(), set(), Counter()
    admitted_by_depth, tested_by_depth = Counter(), Counter()
    state_cut = time_cut = False
    best = success_word = None
    initial_sides = PRIOR["sides_at"](fixed, fixed.twins, fixed.arrows)
    restart = signed_columns(fixed.twins, fixed.arrows, initial_sides)
    initial = Node(fixed.twins, fixed.arrows, initial_sides, restart, (), History())
    inner, outer, _ = neighborhood(fixed.twins, initial_sides)
    if arm == "A":
        first = birth_choices(fixed.twins, fixed.arrows, inner + outer)
    else:
        face = pack(FIRST_B[1])
        assert face in {raw.normalize_triangle(f) for f in outer}
        first = ((FIRST_B, raw.type_three(fixed.twins, fixed.arrows, face)),)

    def admit(parent, candidates):
        nonlocal best, state_cut, time_cut
        for move, (twins, arrows) in candidates:
            if monotonic() - start >= MAX_SECONDS:
                time_cut = True
                break
            if stats["admitted"] == MAX_STATES:
                state_cut = True
                break
            stats["offered_" + move[0]] += 1
            if arm == "B" and len(parent.word) == 1 and first_inverse(fixed, move, twins, arrows):
                stats["immediate_inverse_rejections"] += 1
                continue
            raw.check_arrows(twins, arrows)
            assert raw.pure_key(twins, arrows, fixed.pure_bases) == fixed.original_projection
            sides = PRIOR["sides_at"](fixed, twins, arrows)
            columns = signed_columns(twins, arrows, sides)
            event = corner_event(parent.twins, parent.arrows, move)
            history = advance_history(arm, restart, parent.columns, columns, move, event, parent.history)
            if history is None:
                stats["event_rejections"] += 1
                continue
            key = (raw.state_key(twins, arrows, fixed.pure_bases), history)
            if key in seen:
                stats["duplicate_rejections"] += 1
                continue
            seen.add(key)
            node = Node(twins, arrows, sides, columns, (*parent.word, move), history)
            queue.append(node)
            stats["admitted"] += 1
            admitted_by_depth[len(node.word)] += 1
            stats["max_admitted_depth"] = max(stats["max_admitted_depth"], len(node.word))
            if best is None or prefix_rank(node) < prefix_rank(best):
                best = node

    admit(initial, first)
    while queue:
        if monotonic() - start >= MAX_SECONDS:
            time_cut = True
            break
        node = queue.popleft()
        depth = len(node.word)
        stats["tested"] += 1
        tested_by_depth[depth] += 1
        stats["max_tested_depth"] = max(stats["max_tested_depth"], depth)
        inner, outer, _ = neighborhood(node.twins, node.sides)
        final = final_candidate(fixed, node, inner, arm)
        if final is not None:
            success_word = [*node.word, list(final)]
            best = node
            break
        if depth == MAX_MOVES - 1:
            stats["at_preparatory_depth_limit"] += 1
            continue
        if stats["admitted"] == MAX_STATES:
            state_cut = True
            continue
        stats["expanded"] += 1
        faces = inner + outer
        choices = mixed_choices(fixed, node.twins, node.arrows, faces)
        if arm == "B" and not node.history.born:
            choices = chain(choices, birth_choices(node.twins, node.arrows, faces))
        admit(node, choices)

    assert best
    return {
        "arm": arm, "success": success_word is not None,
        "termination": ("signed pure endpoint reached" if success_word else "search time cap" if time_cut
                        else "admitted-state cap" if state_cut else "bounded breadth-first queue exhausted"),
        "elapsed_search_seconds": round(monotonic() - start, 6),
        "unvisited_admitted_at_stop": len(queue), "statistics": dict(stats),
        "admitted_by_preparatory_depth": dict(admitted_by_depth),
        "tested_by_preparatory_depth": dict(tested_by_depth),
        "unvisited_by_preparatory_depth": dict(Counter(len(node.word) for node in queue)),
        "tested_at_preparatory_depth_limit": tested_by_depth[MAX_MOVES - 1],
        "unvisited_at_preparatory_depth_limit": sum(len(node.word) == MAX_MOVES - 1 for node in queue),
        "max_admitted_states_reached": stats["admitted"] == MAX_STATES,
        "state_cap_truncated_expansion": state_cut, "time_cap_truncated_search": time_cut,
        "selected_preparation_rank": list(prefix_rank(best)),
        "selected_last_preparatory_signed_gamma_columns": best.columns,
        "selected_corner_events": best.history.events,
        "selected_moves": success_word or best.word,
    }


def next_support(fixed, twins, arrows):
    stage = raw.read(BASE / "row1_movie/stage_1.json")["search"]["moves"][9]
    kind, support = stage["move"]
    assert kind == "RIII" and support == [[4, 0], [10, 0], [7, 1]]
    stage_arrows = raw.initial(fixed.stage_charts[1], fixed.pure_labels)[1]
    triangle = tuple(raw.normalized_slot(stage_arrows, 4 * fixed.pure_labels[c] + i) for c, i in support)
    sides = raw.support_sides(twins, arrows, fixed.pure_bases, triangle)
    slot = rotations(arrows)
    inner, outer, _ = neighborhood(twins, sides)
    return {
        "saved_pure_move": stage["move"], "executed": False,
        "triangle_raw": show(side[0] for side in sides),
        "triangle_normalized": show(slot[side[0]] for side in sides),
        "side_lengths": list(map(len, sides)),
        "side_edges_raw": [[show((d, twins[d])) for d in side] for side in sides],
        "side_edges_normalized": [[show((slot[d], slot[twins[d]])) for d in side] for side in sides],
        "interior_faces_raw": [show(f) for f in inner],
        "exterior_faces_raw": [show(f) for f in outer],
        "interior_faces_normalized": [show(slot[d] for d in f) for f in inner],
        "exterior_faces_normalized": [show(slot[d] for d in f) for f in outer],
    }


def chart_views(twins, arrows):
    slot = rotations(arrows)
    return {"raw": (twins, arrows),
            "normalized": ({slot[d]: slot[e] for d, e in twins.items()}, {slot[d]: a for d, a in arrows.items()})}, slot


def level(fixed, twins, arrows, final):
    result = PRIOR["level"](twins, arrows, fixed, final)
    if final:
        result["next_pure_support"] = next_support(fixed, twins, arrows)
    else:
        sides = PRIOR["sides_at"](fixed, twins, arrows)
        result["side_signed_counts"] = side_details(twins, arrows, sides)
    return result


def replay(fixed, mark_rows, context, arm, moves, success):
    assert 1 <= len(moves) <= MAX_MOVES
    assert (moves[-1][0] == PURE_III) == success
    assert sum(kind == BIRTH for kind, _ in moves) <= 1
    if arm in ("A", "control A"):
        assert moves[0][0] == BIRTH
    else:
        assert arm == "B" and moves[0] == FIRST_B
    if arm == "control A":
        assert moves == [FIRST_A] and not success

    # Use the preceding marked lift to position cuts. The independent marks
    # packet verifies the full foot coordinates and the full material ledger.
    marked = runpy.run_path(str(BASE / "row1_move9_marks/replay.py"))
    maps7 = runpy.run_path(str(BASE / "row1_move7_marks/replay.py"))
    maps8 = runpy.run_path(str(BASE / "row1_move8_marks/replay.py"))
    points = {
        c: {r["mark"]: (*pack((r[f"dart_{c}"], r[f"mate_{c}"])), Fraction(*r["fraction_from_dart_to_mate"]))
            for r in mark_rows}
        for c in ("raw", "normalized")
    }
    twins, arrows = fixed.twins, fixed.arrows
    levels = [level(fixed, twins, arrows, False)]
    steps = []
    start_sides = PRIOR["sides_at"](fixed, twins, arrows)
    start_columns = signed_columns(twins, arrows, start_sides)
    history = History()
    for index, move in enumerate(moves):
        kind, support = move
        final = kind == PURE_III
        sides = PRIOR["sides_at"](fixed, twins, arrows)
        inner, outer, _ = neighborhood(twins, sides)
        if final:
            assert index == len(moves) - 1 and success
            node = Node(twins, arrows, sides, signed_columns(twins, arrows, sides), (), history)
            assert final_candidate(fixed, node, inner, arm) == (kind, support)
            face = pack(support)
            child, new_arrows = raw.type_three(twins, arrows, face)
        else:
            choices = (birth_choices(twins, arrows, inner + outer) if kind == BIRTH
                       else mixed_choices(fixed, twins, arrows, inner + outer))
            (child, new_arrows), = (chart for candidate, chart in choices if candidate == move)
            face = pack(support["face"] if kind == BIRTH else support)
        if arm == "B" and index == 1:
            assert not first_inverse(fixed, move, child, new_arrows)
        new_only = child.keys() - twins.keys()
        gone = twins.keys() - child.keys()
        if kind == BIRTH:
            over, under = pack(support["ports"])
            assert twins[over] != under
            bases = tuple(4 * c for c in support["new_labels"])
            assert not any(base in twins for base in bases)
            assert new_only == {b + i for b in bases for i in range(4)} and not gone
            assert raw.crossing_sign(new_arrows, bases[0]) == -raw.crossing_sign(new_arrows, bases[1])
            before_retained = {d & ~3 for d in twins}
            strands = []
            for d, height in ((over, "over"), (under, "under")):
                path, end = raw.side(child, d, before_retained)
                assert end == twins[d] and len(path) == 3
                assert all(new_arrows[e] == arrows[d] for e in path)
                assert all(HEIGHTS[e & 1] == height for e in path[1:])
                strands.append({"signed_component": arrows[d], "heights_after": [height, height],
                                "path_before_raw": [show((d, end))],
                                "path_after_raw": [show((e, child[e])) for e in path]})
        else:
            assert cycle_key(face) in {cycle_key(f) for f in inner + outer}
            bases = tuple(d & ~3 for d in face)
            strands = PRIOR["local_strands"](twins, arrows, child, new_arrows, face)
        assert all(raw.crossing_sign(arrows, b) == raw.crossing_sign(new_arrows, b)
                   for b in twins.keys() & child.keys() if b % 4 == 0)
        assert raw.pure_key(child, new_arrows, fixed.pure_bases) == (
            fixed.target_projection if final else fixed.original_projection)

        old_chart, old_slots = chart_views(twins, arrows)
        new_chart, new_slots = chart_views(child, new_arrows)
        maps, affine_report = marked["step_maps"](vars(raw), maps7, maps8, (old_chart, new_chart),
                                                   (old_slots, new_slots), points, move)
        for c in old_chart:
            inverse = marked["inverse_map"](old_chart[c], new_chart[c], maps[c])
            carried = marked["map_points"](old_chart[c], new_chart[c], maps[c], points[c])
            assert marked["map_points"](new_chart[c], old_chart[c], inverse, carried) == points[c]
            points[c] = carried
        assert all((new_slots[d], new_slots[e], t) == points["normalized"][name]
                   for name, (d, e, t) in points["raw"].items())
        information = {
            "kind": kind, "support_face_raw": show(face),
            "support_face_normalized": show(old_slots[d] for d in face),
            "support_is_interior": cycle_key(face) in {cycle_key(f) for f in inner},
            "crossing_signs_before": [[b // 4, raw.crossing_sign(arrows, b)] for b in bases if b in arrows],
            "crossing_signs_after": [[b // 4, raw.crossing_sign(new_arrows, b)] for b in bases if b in new_arrows],
            "strands": strands,
        }
        if kind == BIRTH:
            information["affine_birth_sites"] = affine_report
        if not final:
            event = corner_event(twins, arrows, move)
            new_sides = PRIOR["sides_at"](fixed, child, new_arrows)
            history = advance_history(arm, start_columns, signed_columns(twins, arrows, sides),
                                      signed_columns(child, new_arrows, new_sides), move, event, history)
            assert history is not None
            if event:
                corner, contacts = event
                information["gamma_corner_event"] = {
                    "corner": corner,
                    "contacts": [{"pure_component": PRIOR["COMPONENTS"][color - 1],
                                  "raw_pure_corner_slot": i, "gamma_height": height}
                                 for color, i, height in contacts],
                }
        levels.append(level(fixed, child, new_arrows, final))
        steps.append(information)
        twins, arrows = child, new_arrows

    endpoint = levels[-1]
    certificate = {
        "moves": moves, "endpoint": endpoint["endpoint_raw"], "endpoint_normalized": endpoint["endpoint_normalized"],
        "signed_data": endpoint["signed_data"], "component_map": [[i, 1] for i in range(4)],
        "stage_to_endpoint_chart": endpoint["pure_projection"]["stage_to_raw_chart"],
        "saved_pure_move9_face": PRIOR["SAVED_TRIANGLE"], "replay_steps": steps, "levels": levels,
    }
    if not success:
        certificate["missing_support"] = endpoint["side_edges_raw"]
    return {
        "task": "SSR-E03ap", "arm": arm, "success": success, "input_sha256": INPUTS,
        "replay_dependencies_sha256": {rel: digest(BASE / rel) for rel in DEPENDENCIES},
        "ordered_components": PRIOR["COMPONENTS"], "attaching_coefficients": PRIOR["COEFFICIENTS"],
        "retained_movie_context": context, "certificate": certificate,
    }


def compare_endpoints(fixed, a, b):
    ca, cb = a["certificate"], b["certificate"]
    charts = [raw.initial(c["endpoint_normalized"]) for c in (ca, cb)]
    same = raw.state_key(*charts[0], fixed.pure_bases) == raw.state_key(*charts[1], fixed.pure_bases)
    i1_self_crossings = [
        [d // 4 for d in sorted(arrows) if d % 4 == 0 and abs(arrows[d]) == abs(arrows[d + 1]) == 2]
        for _, arrows in charts
    ]
    first_mismatch = None
    for d in sorted(charts[0][0]):
        first, second = (chart[0].get(d) for chart in charts)
        if first != second:
            first_mismatch = {"dart": raw.display(d), "arm_a_mate": raw.display(first),
                              "arm_b_mate": None if second is None else raw.display(second)}
            first_mismatch["mate_crossing_signs"] = [
                None if mate is None else raw.crossing_sign(arrows, mate & ~3)
                for (_, arrows), mate in zip(charts, (first, second), strict=True)
            ]
            break
    return {
        "raw_chart_literal_agreement": ca["endpoint"] == cb["endpoint"],
        "normalized_chart_literal_agreement": ca["endpoint_normalized"] == cb["endpoint_normalized"],
        "first_normalized_adjacency_difference": first_mismatch,
        "I1_self_crossing_labels": i1_self_crossings,
        "signed_graph_isomorphism_fixing_pure_labels": same,
        "isomorphism_method": "Full connected dart traversal rooted at a fixed normalized pure dart, "
                              "with cyclic slots, parity, signed arrows and labeled pure vertices.",
    }


def write(path, data):
    path.write_text(json.dumps(data, indent=1) + "\n")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--search", type=Path, help="write bounded search results and chart certificates to this directory")
    mode.add_argument("--replay", type=Path, help="reconstruct and verify a word certificate")
    args = parser.parse_args()
    fixed, marks, context = fixed_input()
    if args.search:
        paths = args.search
        control = replay(fixed, marks, context, "control A", [FIRST_A], False)
        write(paths / "control_a.json", control)
        results, words = [], []
        for arm in "AB":
            result = search(fixed, arm)
            moves = list(result["selected_moves"])
            word = replay(fixed, marks, context, arm, moves, result["success"])
            results.append(result)
            words.append(word)
            write(paths / f"arm_{arm.lower()}.json", word)
        write(paths / "search_receipt.json", {
            "task": "SSR-E03ap", "date": "2026-11-30", "timezone": "America/New_York",
            "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
            "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
            "request_baseline": SOURCE, "python": python_version(),
            "source_sha256": digest(Path(__file__)), "input_sha256": INPUTS,
            "limits_per_arm": {"elementary_moves_including_final_pure_III": MAX_MOVES,
                               "new_births": 1, "admitted_states": MAX_STATES, "search_seconds": MAX_SECONDS},
            "arms": results,
            "terminal_chart_comparison": compare_endpoints(fixed, *words),
        })
    else:
        expected = raw.read(args.replay)
        actual = replay(fixed, marks, context, expected["arm"], expected["certificate"]["moves"], expected["success"])
        encoded = json.dumps(actual, indent=1)
        assert json.loads(encoded) == expected
        print(encoded)


if __name__ == "__main__":
    main()
