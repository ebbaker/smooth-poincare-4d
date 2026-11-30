"""Replay the frozen signed #75 move-8 word without a search."""

import argparse
from hashlib import sha256
import json
from pathlib import Path
from platform import python_version
import runpy

HERE = Path(__file__).resolve().parent
INPUTS = {
    "row1_move7_faces/word.json":
        "33e6c22278ff61d2e0c6dfc5d59d3223bd1151485f1336be49128dd4c3b4938e",
    "row1_move7_marks/receipt.json":
        "3836ecd7ab5b290046cf31f0dc72fa414f4f110c7b15c0678ce2e8737dbbdfd3",
    "row1_move7_check/receipt.json":
        "dcc7fb21cdc873242b92b4dbdf2c6a7c424153d342c4f4b025cf120f7f4ca682",
    "row1_movie/stage_1.json":
        "af35b3abf265d7931dd1b65b21033444e5a32b6dadfd0fbb295d71b5005b726f",
    "row1_movie/stage_2.json":
        "dccdff45f69396cf5ff58a24ecf2fc833f83b72af1302b88afe95c354c697a9f",
    "row1_move5_feet/receipt.json":
        "bfab4a753c0f9e07f18ed24b48f98560eb64552311fa7211461ebeb6eae96f0d",
}
ENGINE_PATH = "row1_move4_faces/search.py"
RAW_ENGINE_PATH = "row1_move3_search/search.py"
REQUEST_PATH = "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE8_20261130.md"
COMPONENTS = ["I0", "I1", "m", "gamma_u"]
COEFFICIENTS = [3, 0]
SIGNED_DATA = {
    "self_writhes": [2, -1, 3, 0],
    "linking_matrix": [[0, 0, 1, 1], [0, 0, 0, -1], [1, 0, 0, 0], [1, -1, 0, 0]],
}
ENGINE = runpy.run_path(str(HERE.parent / ENGINE_PATH))
raw = ENGINE["raw"]
show, emit, invariants, neighborhood = (
    ENGINE[key] for key in ("show", "emit", "invariants", "neighborhood")
)


def pack(pairs):
    return tuple(4 * label + slot for label, slot in pairs)


BIGON = pack(((8, 3), (50, 0)))
PENTAGON = pack(((8, 0), (29, 3), (35, 2), (13, 3), (50, 3)))
TRIANGLE = pack(((29, 3), (35, 2), (13, 3)))
SAVED_TRIANGLE = [[3, 3], [15, 2], [10, 3]]
INITIAL_SIDES = (pack(((29, 3), (8, 3), (50, 3))), (TRIANGLE[1],), (TRIANGLE[2],))


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def cycle_key(cycle):
    """Canonical start for an oriented cycle."""
    start = cycle.index(min(cycle))
    return cycle[start:] + cycle[:start]


def rotations(arrows):
    return {dart: raw.normalized_slot(arrows, dart) for dart in arrows}


def projection(twins, arrows, normalized_twins, normalized_arrows, stage, move, labels):
    """Compare every surviving pure dart and component cycle in each chart."""
    stage_twins, stage_arrows = raw.initial(stage)
    stage_slots = rotations(stage_arrows)
    full_slots = rotations(arrows)
    joint_bases = {4 * full for full in labels.values()}
    assert set(stage["crossing_labels"]) == set(labels), "saved pure labels"
    source_to_raw = {}
    for dart in stage_twins:
        label, slot = raw.display(stage_slots[dart])
        source_to_raw[dart] = full_slots[4 * labels[label] + slot]
    source_to_normalized = {d: full_slots[n] for d, n in source_to_raw.items()}
    assert len(set(source_to_raw.values())) == 60 == len(stage_twins), "pure dart bijection"

    witnesses = []
    for dart in sorted(stage_twins):
        target = stage_twins[dart]
        source_raw, source_normalized = source_to_raw[dart], source_to_normalized[dart]
        raw_path, raw_end = raw.side(twins, source_raw, joint_bases)
        norm_path, norm_end = raw.side(normalized_twins, source_normalized, joint_bases)
        arrow = stage_arrows[dart]
        assert raw_end == source_to_raw[target], f"raw projection at {raw.display(dart)}"
        assert norm_end == source_to_normalized[target], f"normalized projection at {raw.display(dart)}"
        assert [full_slots[d] for d in raw_path] == norm_path, "normalized pure-side subdivision"
        assert all(arrows[d] == arrow for d in raw_path) and arrows[raw_end] == -arrow, "raw pure arrows"
        assert all(normalized_arrows[d] == arrow for d in norm_path), "normalized pure arrows"
        assert normalized_arrows[norm_end] == -arrow, "normalized pure mate arrow"
        witnesses.append({
            "saved_edge": show((dart, target)),
            "signed_component_at_saved_dart": arrow,
            "raw_edge_after_projection": show((source_raw, raw_end)),
            "normalized_edge_after_projection": show((source_normalized, norm_end)),
            "raw_subedges": [show((d, twins[d])) for d in raw_path],
            "normalized_subedges": [show((d, normalized_twins[d])) for d in norm_path],
        })

    for chart, mapping in ((emit(twins, arrows), source_to_raw),
                           (emit(normalized_twins, normalized_arrows), source_to_normalized)):
        for saved_cycle, full_cycle in zip(stage["component_entries_by_live_slot"],
                                           chart["component_entries_by_live_slot"][:2]):
            actual = tuple(d for d in pack(full_cycle) if d & ~3 in joint_bases)
            expected = tuple(mapping[d] for d in pack(saved_cycle))
            assert cycle_key(actual) == cycle_key(expected), "projected signed cycle"

    return {
        "saved_chart": f"row1_movie/stage_1.json:search.moves[{move - 1}].diagram",
        "checked_darts": len(witnesses),
        "stage_to_raw_chart": [[c, labels[c], source_to_raw[4 * c] % 4] for c in sorted(labels)],
        "stage_to_normalized_chart": [
            [c, labels[c], source_to_normalized[4 * c] % 4] for c in sorted(labels)
        ],
        "directed_edge_witnesses": witnesses,
    }


def level(twins, arrows, stage, move, labels, crossing_count):
    assert twins.keys() == arrows.keys() and len(twins) == 4 * crossing_count, "dart count"
    raw.check_arrows(twins, arrows)
    raw.state_key(twins, arrows, {4 * full for full in labels.values()})
    faces = tuple(raw.walk_faces(twins))
    assert sum(map(len, faces)) == len(twins), "face partition of the raw darts"
    edges = len(twins) // 2
    assert crossing_count - edges + len(faces) == 2, "Euler characteristic of the connected chart"
    signed_data = invariants(arrows)
    assert signed_data == SIGNED_DATA, "self-writhe and linking matrix"

    slot_map = rotations(arrows)
    norm_twins = {slot_map[d]: slot_map[t] for d, t in twins.items()}
    norm_arrows = {slot_map[d]: a for d, a in arrows.items()}
    norm_faces = tuple(raw.walk_faces(norm_twins))
    assert {cycle_key(tuple(slot_map[d] for d in face)) for face in faces} == {
        cycle_key(face) for face in norm_faces
    }, "face cycles under normalization"
    raw_chart, norm_chart = emit(twins, arrows), emit(norm_twins, norm_arrows)
    assert raw.initial(raw_chart) == (twins, arrows), "raw chart round trip"
    assert raw.initial(norm_chart) == (norm_twins, norm_arrows), "normalized chart round trip"
    for raw_cycle, norm_cycle in zip(raw_chart["component_entries_by_live_slot"],
                                     norm_chart["component_entries_by_live_slot"]):
        assert cycle_key(tuple(slot_map[d] for d in pack(raw_cycle))) == cycle_key(pack(norm_cycle)), (
            "oriented component cycles under normalization"
        )

    result = {
        "crossings": crossing_count,
        "faces": len(faces),
        "euler": {"vertices": crossing_count, "edges": edges, "faces": len(faces),
                  "connected_components": 1, "characteristic": 2},
        "component_cycle_lengths": [len(cycle) for cycle in raw_chart["component_entries_by_live_slot"]],
        "endpoint_raw": raw_chart,
        "endpoint_normalized": norm_chart,
        "face_cycles_raw": [show(face) for face in faces],
        "face_cycles_normalized": [show(face) for face in norm_faces],
        "signed_data": signed_data,
        "attaching_coefficients": COEFFICIENTS,
        "pure_projection": projection(twins, arrows, norm_twins, norm_arrows, stage, move, labels),
    }
    if move == 7:
        sides = [raw.side(twins, d, {4 * label for label in labels.values()})[0] for d in TRIANGLE]
        result["side_subedges_raw"] = [show(side) for side in sides]
        result["side_subedges_normalized"] = [show(slot_map[d] for d in side) for side in sides]
    return result


def strand_height(visit):
    return "over" if visit % 2 else "under"


def strands(twins, arrows, child, marks, face):
    """Match the local strands by their two unchanged boundary darts."""
    inside = {d & ~3 for d in face}
    outside = {d & ~3 for d in child} - inside
    old_slots, new_slots = rotations(arrows), rotations(marks)
    roles = []
    recorded = []
    boundary = set()
    for dart in face:
        mate = twins[dart]
        left, right = twins[dart ^ 2], twins[mate ^ 2]
        assert left & ~3 in outside and right & ~3 in outside, "support has six or four exterior ends"
        before = (left, dart, mate ^ 2)
        after, end = raw.side(child, left, outside)
        assert end == right and arrows[right] == marks[right], "same exterior mate and arrow"
        assert all(arrows[d] == arrows[left] for d in before), "source strand arrow"
        assert all(marks[d] == arrows[left] for d in after), "target strand arrow"
        visits = (dart ^ 2, mate)
        new_visits = tuple(child[d] for d in after[:-1])
        heights = tuple(strand_height(d) for d in visits)
        if len(face) == 3:
            assert [d // 4 for d in visits[::-1]] == [d // 4 for d in new_visits], "III strand order"
            assert tuple(strand_height(d) for d in new_visits) == heights[::-1], "III strand heights"
        else:
            assert len(after) == 1, "II concatenation"
        roles.append(heights.count("over"))
        boundary.update((left, right))
        recorded.append({
            "signed_component": arrows[left],
            "heights_before": heights,
            "heights_after": [strand_height(d) for d in new_visits],
            "boundary_raw": show((left, right)),
            "path_before_raw": [show((d, twins[d])) for d in before],
            "path_after_raw": [show((d, child[d])) for d in after],
            "path_before_normalized": [show((old_slots[d], old_slots[twins[d]])) for d in before],
            "path_after_normalized": [show((new_slots[d], new_slots[child[d]])) for d in after],
        })
    assert len(boundary) == 2 * len(face), "distinct local boundary ends"
    assert sorted(roles) == ([0, 2] if len(face) == 2 else [0, 1, 2]), "height ordering"
    for dart in child:
        if dart & ~3 not in inside:
            assert marks[dart] == arrows[dart], f"unchanged exterior arrow at {raw.display(dart)}"
            if dart not in boundary:
                assert child[dart] == twins[dart], f"unchanged exterior edge at {raw.display(dart)}"
    return recorded


def replay_step(twins, arrows, kind, face, labels):
    pure_bases = {4 * label for label in labels.values()}
    sides = tuple(tuple(raw.side(twins, d, pure_bases)[0]) for d in TRIANGLE)
    inner, _, _ = neighborhood(twins, sides)
    assert cycle_key(face) in {cycle_key(f) for f in inner}, "support is an interior face"
    assert all(twins[raw.rotate(d, 1)] == face[(i + 1) % len(face)]
               for i, d in enumerate(face)), "support face incidence"
    bases = tuple(d & ~3 for d in face)
    participants = {abs(arrows[base + i]) for base in bases for i in (0, 1)}
    signs = [raw.crossing_sign(arrows, b) for b in bases]
    if kind == "mixed RII deletion":
        assert sides == INITIAL_SIDES, "initial pure-side subdivisions"
        assert {cycle_key(f) for f in inner} == {cycle_key(f) for f in (PENTAGON, BIGON)}, "initial interior"
        assert not set(bases) & pure_bases and participants == {1, 3}, "mixed II components"
        assert signs == [-1, 1], "II crossing signs"
        assert all((d & 1) == (twins[d] & 1) for d in face), "II preserves each strand height"
        child, marks = raw.delete_two(twins, arrows, face)
        assert set(twins) - set(child) == {b + i for b in bases for i in range(4)}, "only II labels erased"
        assert set(child) <= set(twins), "II introduced unexpected darts"
    else:
        assert sides == tuple((d,) for d in face), "III is the unsubdivided pure triangle"
        assert len(inner) == 1 and set(bases) <= pure_bases and participants == {1, 2}, "pure III support"
        assert raw.normalize_triangle(face) == face, "III engine support ordering"
        child, marks = raw.type_three(twins, arrows, face)
        assert child.keys() == twins.keys(), "III crossing labels"
    assert all(raw.crossing_sign(arrows, d) == raw.crossing_sign(marks, d)
               for d in child if d % 4 == 0), "all retained crossing signs"
    local_strands = strands(twins, arrows, child, marks, face)
    info = {
        "kind": kind,
        "support_face_raw": show(face),
        "support_face_normalized": show(raw.normalized_slot(arrows, d) for d in face),
        "support_is_interior": True,
        "interior_faces_raw": [show(f) for f in inner],
        "side_lengths_before": [len(side) for side in sides],
        "participating_slots": sorted(component - 1 for component in participants),
        "crossing_signs_before": [[b // 4, sign] for b, sign in zip(bases, signs)],
        "crossing_signs_after": [[b // 4, raw.crossing_sign(marks, b)] for b in bases if b in marks],
        "strands": local_strands,
    }
    return child, marks, info


def replay():
    for name, expected in INPUTS.items():
        assert digest(HERE.parent / name) == expected, f"frozen input {name}"
    source = raw.read(HERE.parent / "row1_move7_faces/word.json")
    stage = raw.read(HERE.parent / "row1_movie/stage_1.json")["search"]["moves"]
    source_level = source["certificate"]["levels"][4]
    assert source["success"] and len(stage) == 17, "movie start and length"
    assert stage[7]["move"] == ["RIII", SAVED_TRIANGLE], "saved move-8 instruction"
    label_rows = source_level["pure_projection"]["stage_to_raw_chart"]
    assert all(offset == 0 for _, _, offset in label_rows), "move-7 pure slot offsets"
    labels = {saved: full for saved, full, _ in label_rows}
    assert pack((labels[c], slot) for c, slot in SAVED_TRIANGLE) == TRIANGLE, "translated pure support"
    twins, arrows = raw.initial(source_level["endpoint_raw"])
    baseline = level(twins, arrows, stage[6]["diagram"], 7, labels, 54)
    assert all(baseline[k] == source_level[k] for k in (
        "endpoint_raw", "endpoint_normalized", "signed_data", "attaching_coefficients"
    )), "identified move-7 level"
    assert baseline["pure_projection"]["stage_to_raw_chart"] == label_rows, "move-7 pure label map"

    levels, moves, steps = [baseline], [], []
    first_discrepancy = None
    for index, (kind, face, move) in enumerate((
        ("mixed RII deletion", BIGON, 7), ("pure RIII", TRIANGLE, 8)
    ), start=1):
        try:
            child, marks, support = replay_step(twins, arrows, kind, face, labels)
            current = level(child, marks, stage[move - 1]["diagram"], move, labels, 52)
        except AssertionError as error:
            first_discrepancy = {"step": index, "kind": kind, "check": str(error)}
            break
        moves.append([kind, show(face)])
        steps.append(support)
        levels.append(current)
        twins, arrows = child, marks

    endpoint = levels[-1]
    certificate = {
        "moves": moves,
        "endpoint": endpoint["endpoint_raw"],
        "endpoint_normalized": endpoint["endpoint_normalized"],
        "signed_data": endpoint["signed_data"],
        "component_map": [[i, 1] for i in range(4)],
        "stage_to_endpoint_chart": endpoint["pure_projection"]["stage_to_raw_chart"],
        "saved_pure_move8_face": SAVED_TRIANGLE,
        "replay_steps": steps,
        "levels": levels,
    }
    if first_discrepancy:
        certificate["first_discrepancy"] = first_discrepancy
    return {
        "task": "SSR-E03ah",
        "success": first_discrepancy is None,
        "input_sha256": INPUTS,
        "replay_dependencies_sha256": {
            name: digest(HERE.parent / name) for name in (ENGINE_PATH, RAW_ENGINE_PATH, REQUEST_PATH)
        },
        "ordered_components": COMPONENTS,
        "attaching_coefficients": COEFFICIENTS,
        "certificate": certificate,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--replay", type=Path, help="verify the generated word against a saved word")
    parser.add_argument("--word-file", type=Path, help="save the word instead of printing it")
    parser.add_argument("--receipt-file", type=Path, help="save a run receipt for the word file")
    args = parser.parse_args()
    if args.receipt_file and not args.word_file:
        parser.error("--receipt-file requires --word-file")
    word = replay()
    result = json.dumps(word, indent=1) + "\n"
    if args.replay:
        assert raw.read(args.replay) == json.loads(result), "saved certificate differs from replay"
    if args.word_file:
        args.word_file.write_text(result)
    else:
        print(result, end="")
    if args.receipt_file:
        levels = word["certificate"]["levels"]
        receipt = {
            "task": "SSR-E03ah",
            "date": "2026-11-30",
            "timezone": "America/New_York",
            "intended_author": "Edward B. Baker III",
            "assistance": "OpenAI Codex",
            "execution_checkout": "01ac1ed919b0488496fafc68fc53fa846051aaf8",
            "requested_dispatch": "gpt-6.2-sol/ultra",
            "actual_serving_model_and_effort": "unavailable",
            "python": python_version(),
            "source": "replay.py",
            "source_sha256": digest(Path(__file__)),
            "word": "word.json",
            "word_sha256": digest(args.word_file),
            "success": word["success"],
            "verified_levels": len(levels),
            "crossing_counts": [item["crossings"] for item in levels],
            "face_counts": [item["faces"] for item in levels],
            "checked_pure_darts": [item["pure_projection"]["checked_darts"] for item in levels],
            "evidence_scope": "Production replay of the frozen mixed II and pure III at saved move 8.",
        }
        args.receipt_file.write_text(json.dumps(receipt, indent=1) + "\n")
    return int(not word["success"])


if __name__ == "__main__":
    raise SystemExit(main())
