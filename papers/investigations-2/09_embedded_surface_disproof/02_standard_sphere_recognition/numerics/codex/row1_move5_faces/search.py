"""Bounded production and exact signed replay for the SSR-E03w face word."""

import argparse
from hashlib import sha256
import importlib.util
from itertools import permutations
import json
from pathlib import Path
from time import monotonic

HERE = Path(__file__).resolve().parent
INPUTS = (
    "row1_move4_faces/receipt.json",
    "row1_movie/stage_1.json",
    "row1_move4_face_replay/receipt.json",
    "row1_move4_faces/search.py",
    "row1_move3_search/search.py",
)
LIMITS = {"moves": 24, "admitted_states": 20_000, "seconds": 240,
          "inverse_pairs": 4, "ranked_inverse_choices_per_expansion": 24}
CORNERS = [[13, 1], [14, 0], [4, 3]]
SIDES = [[[13, 1], [3, 1], [20, 2]],
         [[14, 0], [51, 0], [23, 3], [50, 1]],
         [[4, 3], [8, 1]]]
COMPONENTS = ["I0", "I1", "m", "gamma_u"]
SIGNED_DATA = {"self_writhes": [3, -1, 3, 0],
               "linking_matrix": [[0, 0, 1, 1], [0, 0, 0, -1],
                                  [1, 0, 0, 0], [1, -1, 0, 0]]}

spec = importlib.util.spec_from_file_location("move4_faces", HERE.parent / INPUTS[3])
engine = importlib.util.module_from_spec(spec)
spec.loader.exec_module(engine)
raw = engine.raw


def packed(darts):
    return tuple(4 * label + slot for label, slot in darts)


def signed_stage_inputs():
    marked, stage, reader = [raw.read(HERE.parent / name) for name in INPUTS[:3]]
    before, after = stage["search"]["moves"][3:5]
    endpoint = marked["witness"]
    rename = {pure: joint for pure, joint, rotation in endpoint["stage_to_endpoint_chart"]}
    rotations = {pure: rotation for pure, _, rotation in endpoint["stage_to_endpoint_chart"]}
    twins, arrows = raw.initial(endpoint["endpoint"])
    before_twins, before_arrows = raw.initial(before["diagram"], rename)
    after_twins, after_arrows = raw.initial(after["diagram"], rename)
    pure_bases = frozenset(d & ~3 for d in before_twins)
    source_key = raw.pure_key(before_twins, before_arrows, pure_bases)
    target_key = raw.pure_key(after_twins, after_arrows, pure_bases)
    assert raw.pure_key(twins, arrows, pure_bases) == source_key
    assert engine.invariants(arrows) == SIGNED_DATA == endpoint["signed_data"]
    assert len(twins) == 4 * 53
    literal = tuple(4 * rename[c] + (slot + rotations[c]) % 4 for c, slot in after["move"][1])
    assert after["move"][0] == "RIII" and engine.show(literal) == CORNERS
    triangle = tuple(raw.normalized_slot(arrows, d) for d in literal)
    sides = raw.support_sides(twins, arrows, pure_bases, triangle)
    assert [engine.show(side) for side in sides] == SIDES
    offsets = dict(reader["raw_to_spherogram_slot_rotations"])
    def normalized(dart):
        return raw.rotate(dart, offsets.get(dart // 4, 0))

    normalized_twins, normalized_arrows = raw.initial(reader["spherogram_endpoint"])
    assert {normalized(d): normalized(e) for d, e in twins.items()} == normalized_twins
    assert {normalized(d): sign for d, sign in arrows.items()} == normalized_arrows
    normalized_sides = raw.support_sides(normalized_twins, normalized_arrows, pure_bases, triangle)
    assert [[normalized(d) for d in side] for side in sides] == normalized_sides
    inner, outer, _ = engine.neighborhood(twins, sides)
    initial = {"triangle": CORNERS, "side_subedges": SIDES,
               "normalized_side_subedges": [engine.show(side) for side in normalized_sides],
               "interior_faces": [engine.show(f) for f in inner],
               "immediately_incident_exterior_faces": [engine.show(f) for f in outer],
               "signed_data": SIGNED_DATA}
    return twins, arrows, pure_bases, triangle, source_key, target_key, rename, after_arrows, initial


def ranked_births(deadline):
    """Keep the move-4 order and rank all allowed local births, including zero new IIIs."""
    def choices(twins, arrows, internal, external, boundary):
        first = max(twins) + 1
        near = {d & ~3 for d in boundary}
        candidates = []
        for interior, faces in ((True, internal), (False, external)):
            for face in faces:
                for over, under in permutations(face, 2):
                    if monotonic() >= deadline:
                        return
                    if twins[over] == under or not any(
                            engine.is_spectator(arrows, d) for d in (over, under)):
                        continue
                    child, marks = raw.insert_two(twins, arrows, over, under, first, first + 4)
                    new_darts = range(first, first + 8)
                    nearby = sum(raw.normalize_triangle(f) is not None and
                                 any(v in new_darts for v in f)
                                 for f in raw.walk_faces(child) if len(f) == 3)
                    incidence = sum(d & ~3 in near for d in (over, under))
                    direct = sum(d in boundary for d in (over, under))
                    priority = (-nearby, -int(interior), -incidence, -direct, over, under)
                    certificate = {"face": engine.show(face), "ports": engine.show((over, under)),
                                   "new_labels": [first // 4, first // 4 + 1]}
                    candidates.append((priority, certificate, child, marks))
        for _, certificate, child, marks in sorted(candidates, key=lambda row: row[0])[
                :LIMITS["ranked_inverse_choices_per_expansion"]]:
            if monotonic() >= deadline:
                return
            yield ["inverse mixed RII", certificate], (child, marks), True
    return choices


def run_search(twins, arrows, pure_bases, triangle, source_key, target_key):
    engine.MAX_DEPTH = LIMITS["moves"]
    engine.MAX_STATES = LIMITS["admitted_states"]
    engine.MAX_SECONDS = LIMITS["seconds"]
    engine.MAX_INSERTIONS = LIMITS["inverse_pairs"]
    deadline = monotonic() + LIMITS["seconds"]
    engine.inverse_choices = ranked_births(deadline)
    old_fixed = engine.fixed_choices

    def fixed_choices(new, marks, faces):
        for entry in old_fixed(new, marks, faces):
            if monotonic() >= deadline:
                return
            yield entry

    engine.fixed_choices = fixed_choices
    result, _ = engine.explore(twins, arrows, pure_bases, triangle, source_key, target_key)
    if result["termination"] == "180-second time cap":
        result["termination"] = "240-second time cap"
    elif result["termination"] == "18,000-state cap":
        result["termination"] = "20,000-state cap"
    return result


def replay(twins, arrows, pure_bases, triangle, source_key, target_key, moves, success):
    assert len(moves) <= LIMITS["moves"]
    assert sum(kind == "inverse mixed RII" for kind, _ in moves) <= LIMITS["inverse_pairs"]
    steps = []
    for index, (kind, support) in enumerate(moves):
        sides = raw.support_sides(twins, arrows, pure_bases, triangle)
        inner, outer, _ = engine.neighborhood(twins, sides)
        if kind == "inverse mixed RII":
            face = packed(support["face"])
            assert face in inner + outer
            over, under = packed(support["ports"])
            assert over in face and under in face and over != under and twins[over] != under
            participants = sorted({abs(arrows[d]) - 1 for d in (over, under)})
            assert max(participants) >= 2
            first, second = (4 * label for label in support["new_labels"])
            assert first != second and first not in twins and second not in twins
            twins, arrows = raw.insert_two(twins, arrows, over, under, first, second)
            assert raw.crossing_sign(arrows, first) == -raw.crossing_sign(arrows, second)
        else:
            face = packed(support)
            participants = sorted({abs(arrows[d ^ i]) - 1 for d in face for i in (0, 1)})
            if kind.endswith("RIII"):
                assert kind in ("pure RIII", "mixed RIII")
                inner, outer = ([raw.normalize_triangle(f) for f in faces] for faces in (inner, outer))
                assert face in inner + outer
                if kind == "pure RIII":
                    assert success and index == len(moves) - 1 and max(participants) < 2
                    assert face == raw.normalize_triangle(tuple(side[0] for side in sides))
                    assert all(len(side) == 1 for side in sides)
                else:
                    assert max(participants) >= 2
                twins, arrows = raw.type_three(twins, arrows, face)
            else:
                assert kind == "mixed RII deletion" and face in inner + outer and len(face) == 2
                first, second = (d & ~3 for d in face)
                assert first != second and (face[0] & 1) != (face[1] & 1)
                assert max(participants) >= 2
                assert raw.crossing_sign(arrows, first) == -raw.crossing_sign(arrows, second)
                twins, arrows = raw.delete_two(twins, arrows, face)
        raw.check_arrows(twins, arrows)
        assert len(tuple(raw.walk_faces(twins))) == len(twins) // 4 + 2
        assert engine.invariants(arrows) == SIGNED_DATA
        expected = target_key if kind == "pure RIII" else source_key
        assert raw.pure_key(twins, arrows, pure_bases) == expected
        step = {"participating_slots": participants, "support_is_interior": face in inner,
                "crossings": len(twins) // 4}
        if kind != "pure RIII":
            step["remaining_side_lengths"] = [len(side) for side in
                raw.support_sides(twins, arrows, pure_bases, triangle)]
        steps.append(step)
    assert bool(moves and moves[-1][0] == "pure RIII") == success
    return twins, arrows, steps


def certify_candidate(arguments, rename, after_arrows, candidate, success):
    twins, arrows, steps = replay(*arguments, candidate["moves"], success)
    endpoint = engine.emit(twins, arrows)
    assert endpoint == candidate["endpoint" if success else "diagram"]
    candidate["replay_steps"] = steps
    if success:
        assert candidate["component_map"] == [[slot, 1] for slot in range(4)]
        candidate["stage_to_endpoint_chart"] = [[pure, joint,
            (raw.normalized_slot(after_arrows, 4 * joint) - raw.normalized_slot(arrows, 4 * joint)) % 4]
            for pure, joint in sorted(rename.items())]
    else:
        pure_bases, triangle = arguments[2:4]
        sides = [engine.show(s) for s in raw.support_sides(twins, arrows, pure_bases, triangle)]
        assert sides == candidate["obstructing_subedges"]
        candidate["first_missing_support"] = next((side for side in sides if len(side) > 1), CORNERS)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--replay", type=Path, help="verify a saved standalone word")
    parser.add_argument("--word-file", type=Path, help="write the replayable word or verified prefix")
    args = parser.parse_args()
    *arguments, rename, after_arrows, initial = signed_stage_inputs()
    hashes = {name: sha256((HERE.parent / name).read_bytes()).hexdigest() for name in INPUTS}
    if args.replay:
        word = raw.read(args.replay)
        assert word["input_sha256"] == hashes
        candidate = word["certificate"]
        expected = json.dumps(candidate, sort_keys=True)
        certify_candidate(arguments, rename, after_arrows, candidate, word["success"])
        assert json.dumps(candidate, sort_keys=True) == expected
        print(json.dumps(word, indent=1))
        return
    result = run_search(*arguments)
    success = result["witness"] is not None
    candidate = result["witness"] if success else result["best_preparatory_state"]
    certify_candidate(arguments, rename, after_arrows, candidate, success)
    source_path = HERE.relative_to(HERE.parents[3])
    word = {"task": "SSR-E03w", "success": success, "input_sha256": hashes,
            "ordered_components": COMPONENTS, "attaching_coefficients": [3, 0],
            "certificate": candidate}
    if args.word_file:
        args.word_file.write_text(json.dumps(word, indent=1) + "\n")
    print(json.dumps({"task": "SSR-E03w", "baseline": "024650ca71a7", "date": "2026-11-30",
        "source": str(source_path / "search.py"), "input_sha256": hashes, "limits": LIMITS,
        "ordered_components": COMPONENTS, "attaching_coefficients": [3, 0],
        "initial": initial, **result}, indent=1))


if __name__ == "__main__":
    main()
