"""Reconstruct the fixed exterior move and test the two frozen move-9 families."""

import argparse
from collections import Counter
from heapq import heappop, heappush
from itertools import chain, count
import json
from pathlib import Path
from platform import python_version
import runpy
from time import monotonic
from typing import NamedTuple

HERE = Path(__file__).resolve().parent
INPUTS = {
    "row1_move8_faces/word.json":
        "7d61476164d41b93a281d75dc19db1744617da44b174050d9e9e418c3ea12580",
    "row1_move8_check/receipt.json":
        "67797d4319d76d9b9fe89fdf0345e0676b22867b0c466e5bee0efb7d204f4fea",
    "row1_move8_marks/receipt.json":
        "46607669aeefaa6e7e918b55145b58de7b75940614e8fefe894d6fc8d1cfc7cd",
    "row1_movie/stage_1.json":
        "af35b3abf265d7931dd1b65b21033444e5a32b6dadfd0fbb295d71b5005b726f",
    "row1_movie/stage_2.json":
        "dccdff45f69396cf5ff58a24ecf2fc833f83b72af1302b88afe95c354c697a9f",
    "row1_move5_feet/receipt.json":
        "bfab4a753c0f9e07f18ed24b48f98560eb64552311fa7211461ebeb6eae96f0d",
}
REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE9_20261130.md"
SUPPORT_FILES = (
    "row1_move7_faces/search.py", "row1_move8_faces/replay.py",
    "row1_move4_faces/search.py", "row1_move3_search/search.py", REQUEST,
)
MAX_MOVES = 24
SEARCH_PASSES = ((0, 4_000, 60), (4, 20_000, 240))
SAVED_TRIANGLE = [[1, 0], [15, 2], [7, 1]]
MOVE7 = runpy.run_path(str(HERE.parent / SUPPORT_FILES[0]))
MOVE8 = runpy.run_path(str(HERE.parent / SUPPORT_FILES[1]))
raw = MOVE7["raw"]
show, emit, invariants, neighborhood, pack = (
    MOVE7[key] for key in ("show", "emit", "invariants", "neighborhood", "pack")
)
digest, cycle_key, rotations, local_strands = (
    MOVE8[key] for key in ("digest", "cycle_key", "rotations", "strands")
)
COMPONENTS = MOVE8["COMPONENTS"]
COEFFICIENTS = MOVE8["COEFFICIENTS"]
SIGNED_DATA = MOVE8["SIGNED_DATA"]
REQUESTED_FIRST = pack(((25, 1), (44, 1), (39, 0)))
FIRST = ["mixed RIII", show(raw.normalize_triangle(REQUESTED_FIRST))]
EXPECTED_INITIAL_SIDES = list(map(pack, (((25, 0),), ((35, 2), (37, 3), (40, 2), (39, 1)),
                                         ((0, 1), (20, 0)))))
EXPECTED_FIRST_SIDES = list(map(pack, (((25, 0), (44, 1)), ((35, 2), (37, 3), (40, 2)),
                                       ((0, 1), (20, 0)))))


class FixedInput(NamedTuple):
    twins: dict
    arrows: dict
    pure_bases: frozenset
    triangle: tuple
    original_projection: tuple
    target_projection: tuple
    pure_labels: dict
    stage_charts: tuple


def fixed_input():
    for name, expected in INPUTS.items():
        assert digest(HERE.parent / name) == expected, name
    source = raw.read(HERE.parent / "row1_move8_faces/word.json")
    stage = raw.read(HERE.parent / "row1_movie/stage_1.json")["search"]["moves"]
    assert source["success"] and len(stage) == 17
    source_level = source["certificate"]["levels"][2]
    assert source_level["attaching_coefficients"] == COEFFICIENTS
    twins, arrows = raw.initial(source_level["endpoint_raw"])
    slot = rotations(arrows)
    assert raw.initial(source_level["endpoint_normalized"]) == (
        {slot[d]: slot[t] for d, t in twins.items()}, {slot[d]: a for d, a in arrows.items()}
    )
    labels = {old: current for old, current, _ in source_level["pure_projection"]["stage_to_raw_chart"]}
    pure_bases = frozenset(4 * label for label in labels.values())
    stage_before, stage_after = stage[7]["diagram"], stage[8]["diagram"]
    assert stage[8]["move"] == ["RIII", SAVED_TRIANGLE]
    stage_arrows = raw.initial(stage_before, labels)[1]
    triangle = tuple(raw.normalized_slot(stage_arrows, 4 * labels[c] + i)
                     for c, i in SAVED_TRIANGLE)
    assert show(triangle) == [[25, 0], [35, 2], [0, 1]]
    before = raw.pure_key(*raw.initial(stage_before, labels), pure_bases)
    after = raw.pure_key(*raw.initial(stage_after, labels), pure_bases)
    assert raw.pure_key(twins, arrows, pure_bases) == before
    assert list(map(tuple, raw.support_sides(twins, arrows, pure_bases, triangle))) == EXPECTED_INITIAL_SIDES
    return FixedInput(twins, arrows, pure_bases, triangle, before, after, labels, (stage_before, stage_after))


def admissible_deletion(twins, arrows, face):
    return (
        len(face) == 2
        and face[0] // 4 != face[1] // 4
        and (face[0] & 1) != (face[1] & 1)
        and raw.crossing_sign(arrows, face[0] & ~3) == -raw.crossing_sign(arrows, face[1] & ~3)
        and all((d & 1) == (twins[d] & 1) for d in face)
    )


def fixed_choices(twins, arrows, faces):
    for face in faces:
        if max(abs(arrows[(d & ~3) + i]) for d in face for i in (0, 1)) < 3:
            continue
        triangle = raw.normalize_triangle(face)
        if triangle is not None:
            yield ["mixed RIII", show(triangle)], raw.type_three(twins, arrows, triangle), False
        elif admissible_deletion(twins, arrows, face):
            yield ["mixed RII deletion", show(face)], raw.delete_two(twins, arrows, face), False


def sides_at(fixed, twins, arrows):
    return raw.support_sides(twins, arrows, fixed.pure_bases, fixed.triangle)


def undo_first(fixed, twins, arrows, move):
    kind, support = move
    return (kind == FIRST[0] and {c for c, _ in support} == {c for c, _ in FIRST[1]}
            and raw.state_key(twins, arrows, fixed.pure_bases)
            == raw.state_key(fixed.twins, fixed.arrows, fixed.pure_bases))


def search_pass(fixed, first, max_births, states, seconds):
    start = monotonic()
    deadline = start + seconds
    queue, seen, stats = [], {}, Counter()
    serial = count()
    best = None
    success = False

    def offer(twins, arrows, word, births):
        if stats["admitted"] >= states or monotonic() >= deadline:
            return
        depth = len(word)
        key = raw.state_key(twins, arrows, fixed.pure_bases)
        frontier = seen.get(key, ())
        if any(n <= depth and b <= births for n, b in frontier):
            stats["dominated_rejections"] += 1
            return
        raw.check_arrows(twins, arrows)
        if raw.pure_key(twins, arrows, fixed.pure_bases) != fixed.original_projection:
            stats["changed_pure_rejections"] += 1
            return
        seen[key] = [(n, b) for n, b in frontier if not (depth <= n and births <= b)]
        seen[key].append((depth, births))
        sides = sides_at(fixed, twins, arrows)
        hits = sum(len(side) - 1 for side in sides)
        occupied = sum(len(side) > 1 for side in sides)
        rank = (3 * hits + 4 * occupied + depth + 2 * births,
                occupied, hits, depth, births, next(serial))
        heappush(queue, (rank, twins, arrows, word, sides, key))
        stats["admitted"] += 1
        stats["max_admitted_depth"] = max(stats["max_admitted_depth"], depth)
        stats["max_admitted_births"] = max(stats["max_admitted_births"], births)

    offer(*first, (FIRST,), 0)
    while queue and monotonic() < deadline:
        rank, twins, arrows, word, sides, key = heappop(queue)
        _, occupied, hits, depth, births, _ = rank
        if (depth, births) not in seen[key]:
            continue
        stats["tested"] += 1
        stats["max_tested_depth"] = max(stats["max_tested_depth"], depth)
        stats["max_tested_births"] = max(stats["max_tested_births"], births)
        progress = (hits, occupied, depth, births)
        if best is None or progress < best[0]:
            best = (progress, word, sides)
        inner, outer, boundary = neighborhood(twins, sides)
        if hits == 0:
            face = raw.normalize_triangle(tuple(side[0] for side in sides))
            if face is not None and face in [raw.normalize_triangle(f) for f in inner]:
                child, marks = raw.type_three(twins, arrows, face)
                if raw.pure_key(child, marks, fixed.pure_bases) == fixed.target_projection:
                    best = ((0, 0, depth + 1, births), (*word, ["pure RIII", show(face)]), sides)
                    success = True
                    break
        if depth >= MAX_MOVES - 1 or stats["admitted"] >= states:
            continue
        stats["expanded"] += 1
        choices = fixed_choices(twins, arrows, inner + outer)
        if births < max_births:
            choices = chain(choices, MOVE7["ranked_births"](twins, arrows, inner, outer, boundary, deadline))
        for move, (child, marks), born in choices:
            if monotonic() >= deadline or stats["admitted"] >= states:
                break
            stats["offered_" + move[0]] += 1
            if depth == 1 and undo_first(fixed, child, marks, move):
                stats["immediate_undo_rejections"] += 1
                continue
            offer(child, marks, (*word, move), births + born)

    if success:
        reason = "signed pure endpoint reached"
    elif monotonic() >= deadline:
        reason = "search time cap"
    elif stats["admitted"] >= states:
        reason = "admitted-state cap"
    else:
        reason = "local queue exhausted"
    assert best is not None
    score, word, sides = best
    return {
        "success": success, "limits": {"births": max_births, "admitted_states": states,
                                       "search_seconds": seconds, "elementary_moves": MAX_MOVES,
                                       "ranked_births_per_expansion": 24 if max_births else 0},
        "termination": reason, "statistics": dict(stats), "elapsed_search_seconds": round(monotonic() - start, 6),
        "score": list(score), "moves": list(word), "last_preparatory_raw_sides": [show(side) for side in sides],
    }


def level(twins, arrows, fixed, final):
    # Reuse the compact certificate chart plus all-dart projection from move 7.
    result = MOVE7["level"](twins, arrows, fixed, final)
    result["pure_projection"]["saved_chart"] = f"row1_movie/stage_1.json:search.moves[{7 + final}].diagram"
    if not final:
        sides = sides_at(fixed, twins, arrows)
        slot = rotations(arrows)
        inner, outer, _ = neighborhood(twins, sides)
        result["side_edges_raw"] = [[show((d, twins[d])) for d in side] for side in sides]
        result["side_edges_normalized"] = [[show((slot[d], slot[twins[d]])) for d in side] for side in sides]
        result["side_lengths"] = [len(side) for side in sides]
        result["interior_faces_raw"] = [show(f) for f in inner]
        result["interior_faces_normalized"] = [show(slot[d] for d in f) for f in inner]
        result["exterior_faces_raw"] = [show(f) for f in outer]
        result["exterior_faces_normalized"] = [show(slot[d] for d in f) for f in outer]
    return result


def replay_step(fixed, twins, arrows, move, index):
    kind, support = move
    inner, outer, _ = neighborhood(twins, sides_at(fixed, twins, arrows))
    faces = inner + outer
    slot = rotations(arrows)
    if kind == "inverse mixed RII":
        face = pack(support["face"])
        over, under = pack(support["ports"])
        assert face in faces and over in face and under in face
        assert over != under and twins[over] != under
        participants = {abs(arrows[over]), abs(arrows[under])}
        bases = tuple(4 * c for c in support["new_labels"])
        assert len(set(bases)) == 2 and all(b not in twins for b in bases)
        child, marks = raw.insert_two(twins, arrows, over, under, *bases)
        assert raw.crossing_sign(marks, bases[0]) == -raw.crossing_sign(marks, bases[1])
        assert set(child) - set(twins) == {b + i for b in bases for i in range(4)}
        birth_paths = [raw.side(child, d, {old & ~3 for old in twins}) for d in (over, under)]
        strands = []
        for d, (path, mate), height in zip((over, under), birth_paths, ("over", "under")):
            assert mate == twins[d] and len(path) == 3
            assert all(marks[e] == arrows[d] for e in path)
            assert all(bool(e & 1) == (height == "over") for e in path[1:])
            strands.append({"signed_component": arrows[d], "heights_after": [height, height],
                            "path_before_raw": [show((d, mate))],
                            "path_after_raw": [show((e, child[e])) for e in path]})
    else:
        face = pack(support)
        assert cycle_key(face) in {cycle_key(f) for f in faces}
        bases = tuple(d & ~3 for d in face)
        participants = {abs(arrows[b + i]) for b in bases for i in (0, 1)}
        if kind in ("mixed RIII", "pure RIII"):
            assert raw.normalize_triangle(face) == face
            if kind == "pure RIII":
                sides = sides_at(fixed, twins, arrows)
                assert all(len(side) == 1 for side in sides)
                assert face == raw.normalize_triangle(tuple(side[0] for side in sides))
                assert set(bases) <= fixed.pure_bases
            child, marks = raw.type_three(twins, arrows, face)
            assert child.keys() == twins.keys()
        else:
            assert kind == "mixed RII deletion" and admissible_deletion(twins, arrows, face)
            child, marks = raw.delete_two(twins, arrows, face)
            assert set(twins) - set(child) == {b + i for b in bases for i in range(4)}
        strands = local_strands(twins, arrows, child, marks, face)
    interior = cycle_key(face) in {cycle_key(f) for f in inner}
    assert (max(participants) < 3) == (kind == "pure RIII")
    if index == 0:
        assert move == FIRST and not interior
    elif index == 1:
        assert not undo_first(fixed, child, marks, move)
    assert all(raw.crossing_sign(arrows, b) == raw.crossing_sign(marks, b)
               for b in twins.keys() & child.keys() if b % 4 == 0)
    data = {
        "kind": kind, "support_face_raw": show(face),
        "support_face_normalized": show(slot[d] for d in face), "support_is_interior": interior,
        "participating_slots": sorted(c - 1 for c in participants),
        "crossing_signs_before": [[b // 4, raw.crossing_sign(arrows, b)] for b in bases if b in arrows],
        "crossing_signs_after": [[b // 4, raw.crossing_sign(marks, b)] for b in bases if b in marks],
        "strands": strands,
    }
    return child, marks, data


def replay(fixed, moves, success):
    assert 1 <= len(moves) <= MAX_MOVES and moves[0] == FIRST
    assert sum(kind == "inverse mixed RII" for kind, _ in moves) <= 4
    assert (moves[-1][0] == "pure RIII") == success
    twins, arrows = fixed.twins, fixed.arrows
    levels = [level(twins, arrows, fixed, False)]
    steps = []
    for index, move in enumerate(moves):
        pure = move[0] == "pure RIII"
        assert not pure or (success and index == len(moves) - 1)
        twins, arrows, step = replay_step(fixed, twins, arrows, move, index)
        if index == 0:
            assert list(map(tuple, sides_at(fixed, twins, arrows))) == EXPECTED_FIRST_SIDES
        expected = fixed.target_projection if pure else fixed.original_projection
        assert raw.pure_key(twins, arrows, fixed.pure_bases) == expected
        levels.append(level(twins, arrows, fixed, pure))
        steps.append(step)
    endpoint = levels[-1]
    certificate = {
        "moves": moves, "endpoint": endpoint["endpoint_raw"], "endpoint_normalized": endpoint["endpoint_normalized"],
        "signed_data": endpoint["signed_data"], "component_map": [[i, 1] for i in range(4)],
        "stage_to_endpoint_chart": endpoint["pure_projection"]["stage_to_raw_chart"],
        "requested_first_face_raw": show(REQUESTED_FIRST), "saved_pure_move9_face": SAVED_TRIANGLE,
        "replay_steps": steps, "levels": levels,
    }
    if not success:
        certificate["missing_support"] = endpoint["side_edges_raw"]
    return {
        "task": "SSR-E03ak", "success": success, "input_sha256": INPUTS,
        "replay_dependencies_sha256": {rel: digest(HERE.parent / rel) for rel in SUPPORT_FILES},
        "ordered_components": COMPONENTS, "attaching_coefficients": COEFFICIENTS, "certificate": certificate,
    }


def write(path, data):
    path.write_text(json.dumps(data, indent=1) + "\n")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    modes = parser.add_mutually_exclusive_group(required=True)
    modes.add_argument("--first", type=Path, help="produce the deterministic exterior-first prefix")
    modes.add_argument("--search", type=Path, help="execute both bounded search passes as needed")
    modes.add_argument("--certify-search", type=Path, help="certify a finished search receipt")
    modes.add_argument("--replay", type=Path, help="reconstruct and verify a saved word")
    parser.add_argument("--word-file", type=Path)
    args = parser.parse_args()
    fixed = fixed_input()
    if args.first:
        write(args.first, replay(fixed, [FIRST], False))
    elif args.search:
        first = replay_step(fixed, fixed.twins, fixed.arrows, FIRST, 0)[:2]
        passes = [search_pass(fixed, first, *SEARCH_PASSES[0])]
        if not passes[-1]["success"]:
            passes.append(search_pass(fixed, first, *SEARCH_PASSES[1]))
        selected = min(passes, key=lambda p: (not p["success"], p["score"]))
        write(args.search, {
            "task": "SSR-E03ak",
            "date": "2026-11-30",
            "timezone": "America/New_York",
            "intended_author": "Edward B. Baker III",
            "assistance": "OpenAI Codex",
            "requested_dispatch": "gpt-6.2-sol/ultra",
            "actual_serving_model_and_effort": "unavailable",
            "execution_checkout": "2fe7e3148bd46312a950c37dcfe3251ecc30df1c",
            "python": python_version(),
            "source_sha256": digest(Path(__file__)),
            "input_sha256": INPUTS,
            "passes": passes,
            "selected_pass": passes.index(selected) + 1,
        })
    elif args.certify_search:
        if args.word_file is None:
            parser.error("--certify-search requires --word-file")
        search = raw.read(args.certify_search)
        assert search["task"] == "SSR-E03ak" and search["input_sha256"] == INPUTS
        assert search["source_sha256"] == digest(Path(__file__))
        passes = search["passes"]
        assert 1 <= len(passes) <= len(SEARCH_PASSES) and bool(passes[-1]["success"] or len(passes) == 2)
        for item, (births, states, seconds) in zip(passes, SEARCH_PASSES):
            limits, stats = item["limits"], item["statistics"]
            assert [limits[k] for k in ("births", "admitted_states", "search_seconds")] == [births, states, seconds]
            assert 1 <= stats["tested"] <= stats["admitted"] <= states
            assert stats["max_tested_births"] <= stats["max_admitted_births"] <= births
            assert stats["max_tested_depth"] <= stats["max_admitted_depth"] < MAX_MOVES
            assert stats.get("offered_inverse mixed RII", 0) <= 24 * stats["expanded"]
            assert sum(kind == "inverse mixed RII" for kind, _ in item["moves"]) <= births
        selected = min(passes, key=lambda item: (not item["success"], item["score"]))
        assert search["selected_pass"] == passes.index(selected) + 1
        write(args.word_file, replay(fixed, selected["moves"], selected["success"]))
    else:
        expected = raw.read(args.replay)
        actual = replay(fixed, expected["certificate"]["moves"], expected["success"])
        encoded = json.dumps(actual, indent=1)
        assert json.loads(encoded) == expected
        print(encoded)


if __name__ == "__main__":
    main()
