"""Bounded signed production of the local SSR-E03ae word."""

import argparse
from collections import Counter
from hashlib import sha256
from heapq import heappop, heappush
from itertools import chain, count, permutations
import json
from pathlib import Path
from platform import python_version
import runpy
from time import monotonic
from typing import NamedTuple

HERE = Path(__file__).resolve().parent
INPUTS = (
    "row1_curl6/receipt.json",
    "row1_cap2_upper_disk/transport/receipt.json",
    "row1_cap2_upper_disk/intervals/receipt.json",
    "row1_movie/stage_1.json",
    "row1_move5_faces/receipt.json",
    "row1_move4_faces/search.py",
    "row1_move3_search/search.py",
    "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE7_20261130.md",
)
LIMITS = {"moves": 24, "births": 4, "ranked_births_per_expansion": 24,
          "admitted_states": 20_000, "search_seconds": 240}
COMPONENTS = ["I0", "I1", "m", "gamma_u"]
COEFFICIENTS = [3, 0]
SIGNED_DATA = {"self_writhes": [2, -1, 3, 0],
               "linking_matrix": [[0, 0, 1, 1], [0, 0, 0, -1],
                                  [1, 0, 0, 0], [1, -1, 0, 0]]}
ENGINE = runpy.run_path(str(HERE.parent / INPUTS[5]))
raw = ENGINE["raw"]
show, emit, invariants, neighborhood = (ENGINE[f] for f in
                                         ("show", "emit", "invariants", "neighborhood"))


class FixedInput(NamedTuple):
    twins: dict
    arrows: dict
    pure_bases: frozenset
    triangle: tuple
    original_projection: tuple
    target_projection: tuple
    pure_labels: dict
    stage_charts: tuple
    initial: dict


def pack(darts):
    return tuple(4 * label + slot for label, slot in darts)


def literal_darts(text):
    return tuple(int(label) * 4 + int(slot) for label, slot in
                 (dart.split(".") for dart in text.split()))


def face_cycles(faces):
    return {min(face[i:] + face[:i] for i in range(len(face))) for face in faces}


def verify_mark_edge(mark, twin_mark, component, twins, arrows):
    (dart, mate) = pack((mark, twin_mark))
    assert twins[dart] == mate and arrows[dart] == component


def signed_inputs():
    move6, disk, intervals, stage, move5 = [raw.read(HERE.parent / p) for p in INPUTS[:5]]
    stage_before, stage_after = stage["search"]["moves"][5:7]
    chart = move5["witness"]["stage_to_endpoint_chart"]
    labels = set(stage_before["diagram"]["crossing_labels"])
    rename = {pure: joint for pure, joint, _ in chart if pure in labels}
    assert all(rotation == 0 for _, _, rotation in chart)
    assert len(rename) == len(labels) == 15
    twins, arrows = raw.initial(move6["endpoint_raw"])
    norm_twins, norm_arrows = raw.initial(move6["endpoint_normalized"])

    def normalize(dart):
        return raw.normalized_slot(arrows, dart)

    assert {normalize(d): normalize(e) for d, e in twins.items()} == norm_twins
    assert {normalize(d): a for d, a in arrows.items()} == norm_arrows
    raw.check_arrows(twins, arrows)
    assert len(twins) == 4 * 54 and sum(1 for _ in raw.walk_faces(twins)) == 56
    assert invariants(arrows) == SIGNED_DATA == move6["signed_data"]
    assert move6["attaching_coefficients"] == disk["attaching_coefficients"] == COEFFICIENTS
    assert disk["components"] == COMPONENTS

    before = raw.initial(stage_before["diagram"], rename)
    after = raw.initial(stage_after["diagram"], rename)
    pure_bases = frozenset(4 * joint for joint in rename.values())
    source_key = raw.pure_key(*before, pure_bases)
    target_key = raw.pure_key(*after, pure_bases)
    assert raw.pure_key(twins, arrows, pure_bases) == source_key
    assert stage_after["move"] == ["RIII", move6["next_pure_triangle"]]
    literal = tuple(4 * rename[c] + i for c, i in stage_after["move"][1])
    assert literal == literal_darts("35.3 29.2 4.3")
    triangle = tuple(normalize(dart) for dart in literal)
    sides = raw.support_sides(twins, arrows, pure_bases, triangle)
    assert [tuple(side) for side in sides] == [literal_darts(side) for side in (
        "35.3 3.1", "29.2 54.3 53.1 37.3", "4.3 55.3 56.1")]
    assert [show(side) for side in sides] == move6["next_raw_sides"]
    assert [[raw.display(normalize(d)) for d in side] for side in sides] == move6["next_normalized_sides"]
    inner, outer, _ = neighborhood(twins, sides)
    assert face_cycles(inner) == face_cycles(map(literal_darts, (
        "3.1 37.0 53.1 55.0 4.3", "3.2 35.3 37.3",
        "29.2 56.1 54.0", "53.2 54.3 56.2 55.3")))
    assert face_cycles(outer) == face_cycles(map(literal_darts, (
        "0.1 25.0 39.1 40.3 35.2 3.3 8.2 50.1 20.1",
        "3.0 4.0 8.1", "4.2 55.1 23.2 13.2", "5.0 17.0 54.2 53.3 21.0",
        "17.1 29.1 54.1", "21.2 37.2 35.0 43.1 42.1 45.3",
        "21.3 53.0 37.1", "23.1 55.2 56.3 51.3", "29.3 36.3 51.2 56.0")))
    ports = move6["ports"]
    punctures = disk["disk_punctures_after_move6"]
    interval_start = intervals["levels"][-1]
    assert len({(port["arc"], port["end"]) for port in ports}) == 12 == len(ports)
    assert len({point["mark"] for point in punctures}) == 7 == len(punctures)
    for port in ports:
        verify_mark_edge(port["raw"], port["mate_raw"], port["signed_component"], twins, arrows)
        verify_mark_edge(port["normalized"], port["mate_normalized"],
                         port["signed_component"], norm_twins, norm_arrows)
    for point in punctures:
        component = point["signed_component"]
        assert point["intersection_sign"] in (-1, 1)
        assert point["component"] == COMPONENTS[abs(component) - 1]
        verify_mark_edge(point["dart_raw"], point["mate_raw"], component, twins, arrows)
        verify_mark_edge(point["dart_normalized"], point["mate_normalized"],
                         component, norm_twins, norm_arrows)
    assert interval_start["move"] == 6 and len(interval_start["selected_feet"]) == 2
    for foot in interval_start["selected_feet"]:
        verify_mark_edge(foot["dart"], foot["mate"], -1, norm_twins, norm_arrows)
    initial = {"triangle": show(literal), "side_subedges": [show(side) for side in sides],
               "normalized_side_subedges": move6["next_normalized_sides"],
               "interior_faces": [show(face) for face in inner],
               "immediately_incident_exterior_faces": [show(face) for face in outer],
               "signed_data": SIGNED_DATA}
    return FixedInput(twins, arrows, pure_bases, triangle, source_key, target_key,
                      rename, (stage_before["diagram"], stage_after["diagram"]), initial)


def new_triangles(twins, first):
    """Count legal triangles incident to a newborn crossing."""
    found = set()
    for a in range(first, first + 8):
        b = twins[raw.rotate(a, 1)]
        c = twins[raw.rotate(b, 1)]
        if twins[raw.rotate(c, 1)] == a:
            face = raw.normalize_triangle((a, b, c))
            if face is not None:
                found.add(face)
    return len(found)


def ranked_births(twins, arrows, inner, outer, boundary, deadline):
    first = max(twins) + 1
    near = {dart & ~3 for dart in boundary}
    ranked = []
    for interior, faces in ((True, inner), (False, outer)):
        for face in faces:
            for over, under in permutations(face, 2):
                if monotonic() >= deadline:
                    return
                if twins[over] == under or max(abs(arrows[over]), abs(arrows[under])) < 3:
                    continue
                child, marks = raw.insert_two(twins, arrows, over, under, first, first + 4)
                incidence = sum(dart & ~3 in near for dart in (over, under))
                direct = sum(dart in boundary for dart in (over, under))
                priority = (-new_triangles(child, first), -int(interior), -incidence, -direct, over, under)
                support = {"face": show(face), "ports": show((over, under)),
                           "new_labels": [first // 4, first // 4 + 1]}
                ranked.append((priority, ["inverse mixed RII", support], (child, marks), True))
    for _, move, child, born in sorted(ranked, key=lambda item: item[0])[
            :LIMITS["ranked_births_per_expansion"]]:
        yield move, child, born


def bounded_search(fixed):
    start = monotonic()
    deadline = start + LIMITS["search_seconds"]
    queue, seen, stats = [], {}, Counter()
    serial = count()
    best = None

    def offer(twins, arrows, word, births):
        if stats["admitted"] >= LIMITS["admitted_states"] or monotonic() >= deadline:
            return
        key = raw.state_key(twins, arrows, fixed.pure_bases)
        depth = len(word)
        frontier = seen.get(key, [])
        if any(n <= depth and b <= births for n, b in frontier):
            return
        raw.check_arrows(twins, arrows)
        if raw.pure_key(twins, arrows, fixed.pure_bases) != fixed.original_projection:
            stats["changed_pure_rejections"] += 1
            return
        seen[key] = [(n, b) for n, b in frontier if not (depth <= n and births <= b)]
        seen[key].append((depth, births))
        sides = raw.support_sides(twins, arrows, fixed.pure_bases, fixed.triangle)
        hits = sum(len(side) - 1 for side in sides)
        occupied = sum(len(side) > 1 for side in sides)
        rank = (3 * hits + 4 * occupied + depth + 2 * births,
                occupied, hits, depth, births, next(serial))
        heappush(queue, (rank, twins, arrows, word, sides, key))
        stats["admitted"] += 1

    offer(fixed.twins, fixed.arrows, (), 0)
    while queue and monotonic() < deadline:
        rank, twins, arrows, word, sides, key = heappop(queue)
        _, occupied, hits, depth, births, _ = rank
        if (depth, births) not in seen[key]:
            continue
        stats["tested"] += 1
        stats["max_tested_depth"] = max(stats["max_tested_depth"], depth)
        progress = (hits, occupied, depth)
        if best is None or progress < best[0]:
            best = (progress, word, twins, arrows)
        inner, outer, boundary = neighborhood(twins, sides)
        if hits == 0:
            face = raw.normalize_triangle(tuple(side[0] for side in sides))
            if face in [raw.normalize_triangle(f) for f in inner]:
                child, marks = raw.type_three(twins, arrows, face)
                if raw.pure_key(child, marks, fixed.pure_bases) == fixed.target_projection:
                    elapsed = round(monotonic() - start, 6)
                    return (True, (*word, ["pure RIII", show(face)]), child, marks,
                            dict(stats), elapsed, "signed pure endpoint reached")
        if depth >= LIMITS["moves"] - 1 or stats["admitted"] >= LIMITS["admitted_states"]:
            continue
        stats["expanded"] += 1
        choices = ENGINE["fixed_choices"](twins, arrows, inner + outer)
        if births < LIMITS["births"]:
            choices = chain(choices, ranked_births(twins, arrows, inner, outer, boundary, deadline))
        for move, (child, marks), born in choices:
            if monotonic() >= deadline or stats["admitted"] >= LIMITS["admitted_states"]:
                break
            stats["offered_" + move[0]] += 1
            offer(child, marks, (*word, move), births + born)
    if monotonic() >= deadline:
        reason = "240-second search cap"
    elif stats["admitted"] >= LIMITS["admitted_states"]:
        reason = "20,000-state cap"
    else:
        reason = "bounded local queue exhausted"
    _, word, twins, arrows = best
    return False, word, twins, arrows, dict(stats), round(monotonic() - start, 6), reason


def input_hashes():
    return {name: sha256((HERE.parent / name).read_bytes()).hexdigest() for name in INPUTS}


def search_result(fixed):
    success, moves, twins, arrows, stats, elapsed, reason = bounded_search(fixed)
    return {"task": "SSR-E03ae", "success": success, "input_sha256": input_hashes(),
            "ordered_components": COMPONENTS, "attaching_coefficients": COEFFICIENTS,
            "certificate": {"moves": moves, "endpoint": emit(twins, arrows),
                            "signed_data": invariants(arrows)},
            "initial": fixed.initial, "statistics": stats,
            "elapsed_search_seconds": elapsed, "termination": reason}


def projection(twins, arrows, fixed, final):
    """Compare the directed endpoint of each surviving pure dart to the saved chart."""
    stage_twins, stage_arrows = raw.initial(fixed.stage_charts[final], fixed.pure_labels)
    inverse = {joint: pure for pure, joint in fixed.pure_labels.items()}
    stage_to_raw = []
    stage_to_normalized = []
    observed = {}
    for dart in sorted(stage_twins):
        normalized = raw.normalized_slot(stage_arrows, dart)
        source = raw.normalized_slot(arrows, normalized)
        _, end = raw.side(twins, source, fixed.pure_bases)
        normalized_end = raw.normalized_slot(arrows, end)
        target = raw.normalized_slot(stage_arrows, normalized_end)
        assert stage_twins[dart] == target and stage_arrows[dart] == arrows[source]
        observed[dart] = target
        if dart % 4 == 0:
            label = dart // 4
            stage_to_raw.append([inverse[label], label, source % 4])
            stage_to_normalized.append([inverse[label], label, normalized % 4])
    assert observed == stage_twins
    return {
        "saved_chart": f"row1_movie/stage_1.json:search.moves[{5 + final}].diagram",
        "checked_darts": len(observed),
        "stage_to_raw_chart": sorted(stage_to_raw),
        "stage_to_normalized_chart": sorted(stage_to_normalized),
    }


def level(twins, arrows, fixed, final):
    assert len(twins) == len(arrows) and twins.keys() == arrows.keys()
    raw.check_arrows(twins, arrows)
    raw.state_key(twins, arrows, fixed.pure_bases)  # Traverses the whole connected chart.
    face_count = sum(1 for _ in raw.walk_faces(twins))
    assert face_count == len(twins) // 4 + 2
    signed = invariants(arrows)
    assert signed == SIGNED_DATA
    endpoint = emit(twins, arrows)
    assert raw.initial(endpoint) == (twins, arrows)
    rotation = {dart: raw.normalized_slot(arrows, dart) for dart in twins}
    normalized_twins = {rotation[d]: rotation[e] for d, e in twins.items()}
    normalized_arrows = {rotation[d]: a for d, a in arrows.items()}
    normalized = emit(normalized_twins, normalized_arrows)
    assert raw.initial(normalized) == (normalized_twins, normalized_arrows)
    information = {
        "crossings": len(twins) // 4,
        "faces": face_count,
        "endpoint_raw": endpoint,
        "endpoint_normalized": normalized,
        "signed_data": signed,
        "attaching_coefficients": COEFFICIENTS,
        "pure_projection": projection(twins, arrows, fixed, final),
    }
    if not final:
        sides = raw.support_sides(twins, arrows, fixed.pure_bases, fixed.triangle)
        information["side_subedges_raw"] = [show(side) for side in sides]
        information["side_subedges_normalized"] = [show(rotation[d] for d in side) for side in sides]
    return information


def replay(fixed, moves, success):
    """Verify the word without using the search queue or its captured states."""
    assert len(moves) <= LIMITS["moves"]
    assert sum(kind == "inverse mixed RII" for kind, _ in moves) <= LIMITS["births"]
    twins, arrows = fixed.twins, fixed.arrows
    levels = [level(twins, arrows, fixed, False)]
    steps = []
    for index, (kind, support) in enumerate(moves):
        sides = raw.support_sides(twins, arrows, fixed.pure_bases, fixed.triangle)
        inner, outer, _ = neighborhood(twins, sides)
        faces = inner + outer
        rotation = {dart: raw.normalized_slot(arrows, dart) for dart in twins}
        pure = kind == "pure RIII"
        if kind == "inverse mixed RII":
            face = pack(support["face"])
            over, under = pack(support["ports"])
            assert face in faces and over in face and under in face
            assert over != under and twins[over] != under
            participants = {abs(arrows[over]), abs(arrows[under])}
            bases = tuple(4 * label for label in support["new_labels"])
            assert len(set(bases)) == 2 and all(base not in twins for base in bases)
            child, marks = raw.insert_two(twins, arrows, over, under, *bases)
            assert raw.crossing_sign(marks, bases[0]) == -raw.crossing_sign(marks, bases[1])
            assert set(child) - set(twins) == {base + i for base in bases for i in range(4)}
        else:
            support_darts = pack(support)
            bases = tuple(d & ~3 for d in support_darts)
            participants = {abs(arrows[base + i]) for base in bases for i in (0, 1)}
            if kind in ("pure RIII", "mixed RIII"):
                face, = (cycle for cycle in faces if raw.normalize_triangle(cycle) == support_darts)
                if pure:
                    assert success and index == len(moves) - 1
                    assert all(len(side) == 1 for side in sides)
                    assert support_darts == raw.normalize_triangle(tuple(side[0] for side in sides))
                    assert set(bases) <= fixed.pure_bases
                child, marks = raw.type_three(twins, arrows, support_darts)
                assert child.keys() == twins.keys()
            else:
                face = support_darts
                assert kind == "mixed RII deletion" and face in faces and len(face) == 2
                assert bases[0] != bases[1] and (face[0] & 1) != (face[1] & 1)
                assert raw.crossing_sign(arrows, bases[0]) == -raw.crossing_sign(arrows, bases[1])
                child, marks = raw.delete_two(twins, arrows, face)
                assert set(twins) - set(child) == {base + i for base in bases for i in range(4)}
        assert (max(participants) < 3) == pure
        common = {dart for dart in arrows.keys() & marks.keys() if dart % 4 == 0}
        assert all(raw.crossing_sign(arrows, dart) == raw.crossing_sign(marks, dart)
                   for dart in common)
        current = level(child, marks, fixed, pure)
        expected_key = fixed.target_projection if pure else fixed.original_projection
        assert raw.pure_key(child, marks, fixed.pure_bases) == expected_key
        steps.append({
            "kind": kind,
            "support_face_raw": show(face),
            "support_face_normalized": show(rotation[d] for d in face),
            "support_is_interior": face in inner,
            "participating_slots": sorted(color - 1 for color in participants),
            "crossing_signs_before": [[b // 4, raw.crossing_sign(arrows, b)]
                                      for b in bases if b in arrows],
            "crossing_signs_after": [[b // 4, raw.crossing_sign(marks, b)]
                                     for b in bases if b in marks],
        })
        levels.append(current)
        twins, arrows = child, marks
    assert bool(moves and moves[-1][0] == "pure RIII") == success
    endpoint = levels[-1]
    certificate = {
        "moves": moves,
        "endpoint": endpoint["endpoint_raw"],
        "endpoint_normalized": endpoint["endpoint_normalized"],
        "signed_data": endpoint["signed_data"],
        "component_map": [[i, 1] for i in range(4)],
        "stage_to_endpoint_chart": endpoint["pure_projection"]["stage_to_raw_chart"],
        "replay_steps": steps,
        "levels": levels,
    }
    if not success:
        certificate["missing_support"] = next(
            (side for side in endpoint["side_subedges_raw"] if len(side) > 1),
            fixed.initial["triangle"],
        )
    return certificate


def certify(result, fixed):
    assert result["task"] == "SSR-E03ae"
    assert result["input_sha256"] == input_hashes()
    assert result["initial"] == fixed.initial
    assert result["ordered_components"] == COMPONENTS
    assert result["attaching_coefficients"] == COEFFICIENTS
    assert result["elapsed_search_seconds"] <= LIMITS["search_seconds"]
    assert result["statistics"]["admitted"] <= LIMITS["admitted_states"]
    assert result["statistics"]["offered_inverse mixed RII"] <= (
        result["statistics"]["expanded"] * LIMITS["ranked_births_per_expansion"])
    word = {name: result[name] for name in
            ("task", "success", "input_sha256", "ordered_components", "attaching_coefficients")}
    expected = result["certificate"]
    word["certificate"] = actual = replay(fixed, expected["moves"], result["success"])
    assert {name: actual[name] for name in expected} == expected
    return word


def write(path, data):
    path.write_text(json.dumps(data, indent=1) + "\n")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    modes = parser.add_mutually_exclusive_group(required=True)
    modes.add_argument("--search-output", type=Path, help="run the bounded search")
    modes.add_argument("--certify-search", type=Path, help="replay a saved search result")
    modes.add_argument("--replay", type=Path, help="verify a standalone word")
    parser.add_argument("--word-file", type=Path)
    parser.add_argument("--receipt-file", type=Path)
    args = parser.parse_args()
    if args.certify_search and (args.word_file is None or args.receipt_file is None):
        parser.error("--certify-search requires --word-file and --receipt-file")
    fixed = signed_inputs()
    if args.replay:
        word = raw.read(args.replay)
        assert word["input_sha256"] == input_hashes()
        assert word["ordered_components"] == COMPONENTS
        assert word["attaching_coefficients"] == COEFFICIENTS
        actual = replay(fixed, word["certificate"]["moves"], word["success"])
        assert actual == word["certificate"]
        print(json.dumps(word, indent=1))
    elif args.search_output:
        result = search_result(fixed)
        write(args.search_output, result)
    else:
        result = raw.read(args.certify_search)
        word = certify(result, fixed)
        write(args.word_file, word)
        receipt = {name: value for name, value in result.items() if name != "certificate"}
        receipt.update({
            "date": "2026-11-30",
            "timezone": "America/New_York",
            "intended_author": "Edward B. Baker III",
            "assistance": "OpenAI Codex",
            "execution_checkout": "01ac1ed919b0488496fafc68fc53fa846051aaf8",
            "requested_dispatch": "gpt-6.2-sol/ultra",
            "actual_serving_model_and_effort": "unavailable",
            "source": "search.py",
            "source_sha256": sha256(Path(__file__).read_bytes()).hexdigest(),
            "python": python_version(),
            "limits": LIMITS,
            "word": "word.json",
            "word_sha256": sha256(args.word_file.read_bytes()).hexdigest(),
            "moves": len(word["certificate"]["moves"]),
            "births": sum(kind == "inverse mixed RII" for kind, _ in word["certificate"]["moves"]),
            "verified_levels": len(word["certificate"]["levels"]),
            "endpoint_crossings": word["certificate"]["levels"][-1]["crossings"],
            "evidence_scope": "Production replay of one signed local interstage word.",
        })
        write(args.receipt_file, receipt)


if __name__ == "__main__":
    main()
