#!/usr/bin/env python3
"""Independently check a frozen Move 16 corner word with Spherogram."""

import argparse
from collections import Counter
from fractions import Fraction
from importlib.metadata import version
from itertools import product
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REQUEST = BASE.parents[2] / "research-progress/handoffs/REQUEST_SSR_E03_MOVE16_CORNERS_20261130.md"
INPUTS = {
    "row1_move16_preparation/word.json": "9a9e7f56f285243fa221401510a77209c2fabb1ca3344a0b9338062e93443a60",
    "row1_move16_prefix_check/receipt.json": "9493dd08b50483c29aa09455e4168f984b3a0853c35ad6290385e4263829abce",
    "row1_move16_rim_audit/receipt.json": "2ce82c5485c55c7d9a78d1c2a55bee6f121ab4fa8126c693cab740f90aac8f97",
    "row1_move5_feet/receipt.json": "bfab4a753c0f9e07f18ed24b48f98560eb64552311fa7211461ebeb6eae96f0d",
    "row1_movie/stage_1.json": "af35b3abf265d7931dd1b65b21033444e5a32b6dadfd0fbb295d71b5005b726f",
}
OLD = runpy.run_path(str(BASE / "row1_move16_prefix_check/replay.py"))
FIRST, AFFINE, MOVE15, MOVES, EIGHT, REGION = (
    OLD[key] for key in ("FIRST", "AFFINE", "MOVE15", "MOVES", "EIGHT", "REGION")
)
reader, simplify, read, digest, label, cycle, canonical = (
    OLD[key] for key in ("reader", "simplify", "read", "digest", "label", "cycle", "canonical")
)
rename, edge_map, arrow_map, crossing_signs, invariants, compare_chart = (
    OLD[key] for key in ("rename", "edge_map", "arrow_map", "crossing_signs", "invariants", "compare_chart")
)
PREFIX = OLD["Replay"]
COMPONENTS = FIRST["COMPONENTS"]
COLUMNS = (("m", "I1"), ("m", "m"), ("gamma_u", "I1"), ("gamma_u", "gamma_u"))
KINDS = {"birth", "delete", "III", "pure"}


def known_stage_map(link, target, labels, offsets):
    """Use unchanged pure crossing names and determine even slot rotations from the arrows."""
    joint = reader.retain(link, [0, 1])
    joint_arrows = arrow_map(joint)
    saved_arrows = arrow_map(target)
    raw_to_stage = {}
    for saved, (crossing, _) in labels.items():
        rotation, = [r for r in (0, 2)
                     if all(joint_arrows[crossing, slot] == saved_arrows[saved, (slot + r) % 4]
                            for slot in range(4))]
        raw_to_stage[saved] = (crossing, (rotation - offsets[crossing]) % 4)
    MOVES["mapped_projection"](link, target, raw_to_stage, offsets)
    return raw_to_stage


def face_cycles(link, offsets):
    normalized = sorted(cycle(map(label, f)) for f in link.faces())
    raw = sorted(FIRST["raw_cycle"](f, offsets) for f in normalized)
    assert len(raw) == len(normalized) == 2 + len(link.crossings)
    assert sum(map(len, normalized)) == 4 * len(link.crossings)
    return {"raw": raw, "normalized": normalized}


def canonical_face(darts):
    return canonical(cycle(map(tuple, darts)))


def affected_empty(paths, marks, intervals):
    hit = {tuple(row[f"{end}_normalized"]) for branch in paths
           for row in branch for end in ("dart", "mate")}
    assert all(d not in hit for d, _ in marks.values()), "II affects a named point"
    assert all(tuple(d) not in hit
               for feet in intervals.values() for row in feet["normalized"]
               for d in row["directed_joint_edge"]), "II affects a complete attaching foot"


def delete_inverse(link, offsets, step, before):
    """Read two fused edges and recover the deleted signed local chart at their germs."""
    source = before["normalized_chart"]
    crossing_signs_before = dict(zip(source["crossing_labels"], source["crossing_signs"], strict=True))
    original_offsets = dict(before["raw_to_normalized_slot_rotations"])
    support = [tuple(d) for d in step["normalized_support"]]
    removed = [d[0] for d in support]
    chart = MOVES["movie"].diagram(link)
    assert all(c not in crossing_signs(link) for c in removed)
    arms = {path["before"][1]["dart_normalized"][1] % 2: path
            for path in step["strand_paths"]}
    assert set(arms) == {0, 1}
    choices = []
    for over_end, under_end, reverse_labels in product(("dart", "mate"), ("dart", "mate"), (False, True)):
        ports = [tuple(arms[h]["after"][0][f"{end}_normalized"])
                 for h, end in ((1, over_end), (0, under_end))]
        current = reader.diagram(chart)
        face = next((f for f in current.faces() if set(ports) <= set(map(label, f))), None)
        if face is None:
            continue
        pdarts = {label(d): d for d in face}
        labels = removed[::-1] if reverse_labels else removed
        obtained, _, _ = MOVES["move_birth"](current, offsets, {}, [pdarts[d] for d in ports], labels)
        if crossing_signs(current) != crossing_signs_before:
            continue
        try:
            compare_chart(current, source, {})
        except AssertionError:
            continue
        assert all(obtained[c] == original_offsets[c] for c in offsets)
        choices.append((current, original_offsets, dict(
            ports_raw=[rename(d, offsets, True) for d in ports], restored_labels=labels,
            raw_slot_rotations_relative_to_birth=[[c, (original_offsets[c] - obtained[c]) % 4] for c in labels],
            normalized_chart_matches=True, local_inverse_affine_cuts=["1/3", "2/3"],
        )))
    assert choices, "deleted signed bigon does not reconstruct from its two fused exterior edges"
    return choices[0]


class Replay(PREFIX):
    def __init__(self):
        for file, expected in INPUTS.items():
            assert digest(BASE / file) == expected, file
        self.archive = read(BASE / "row1_move16_prefix_check/receipt.json")
        start = self.archive["levels"][-1]
        word = read(BASE / "row1_move16_preparation/word.json")
        endpoint = word["endpoint"]
        self.saved = 14
        self.link = reader.diagram(start["normalized_chart"])
        self.offsets = dict(start["raw_to_normalized_slot_rotations"])
        compare_chart(self.link, endpoint["endpoint_raw"], self.offsets)
        compare_chart(self.link, endpoint["endpoint_normalized"], {})
        self.sources = start["marks"]
        assert self.sources == endpoint["marks"]
        self.marks = {row["mark"]: (tuple(row["dart_normalized"]), Fraction(*row["fraction_from_dart_to_mate"]))
                      for row in self.sources}
        self.intervals = start["attaching_intervals"]
        for name, foot in self.intervals.items():
            assert all(foot[key] == endpoint["lower_attaching_intervals"][name][key] for key in ("raw", "normalized"))
        self.expected = invariants(self.link)
        self.pure_to_raw = {p: (j, r) for p, j, r in start["stage_to_raw_chart"]}
        self.entry_pure_map = self.pure_to_raw.copy()
        self.pure_labels = {j for j, _ in self.pure_to_raw.values()}
        self.stage_1 = read(BASE / "row1_movie/stage_1.json")["search"]["moves"]
        self.targets = {i: reader.diagram(self.stage_1[i]["diagram"]) for i in (14, 15)}
        self.target = self.targets[self.saved]
        self.stage = self.stage_1[15]
        self.pure = self.archive["projected_directed_twins_at_every_level"]
        assert self.pure == MOVE15["projected_twins"](self.link, self.offsets, self.mapping())
        self.foot_trajectory = read(BASE / "row1_move5_feet/receipt.json")["inverse_levels_17_through_5"]
        self.foot_paths = self.foot_paths_at(14)
        self.start = start
        self.old_audit = read(BASE / "row1_move16_rim_audit/receipt.json")
        assert self.link and len(self.link.crossings) == 79
        entry = self.level()
        assert entry["rim_lengths"] == [9, 1, 1]
        assert entry["long_side_signed_counts"] == [1, 1, 1, 1]
        assert {(r["spectator"], r["higher_component"]): r["signed_count"]
                for r in self.old_audit["signed_counts_on_long_side"]} == dict(
            zip(COLUMNS, entry["long_side_signed_counts"], strict=True))

    def foot_paths_at(self, index):
        feet = self.foot_trajectory[str(index + 1)]
        assert len(feet) == 2
        result = []
        for i, foot in enumerate(feet, 1):
            assert foot["component"] == 0
            assert foot["printed_arrow_sign_toward_dart"] == -1
            assert foot["induced_arrow_sign_toward_dart"] == 1
            assert Fraction(foot["normalized_subedge_position"]) == Fraction(1, 2)
            result.append(dict(mark=f"foot-{i}", pure_dart_then_pure_mate=[foot["dart"], foot["mate"]],
                               fraction_along_pure_edge_from_named_dart=[1, 2]))
        return result

    def set_stage(self, index):
        self.saved = index
        self.target = self.targets[index]
        self.pure_to_raw = self.entry_pure_map if index == 14 else known_stage_map(
            self.link, self.target, self.entry_pure_map, self.offsets)
        self.foot_paths = self.foot_paths_at(index)
        assert len(self.foot_paths) == 2

    def support(self):
        if self.saved == 14:
            return super().support()
        step = self.stage_1[self.saved + 1]
        assert step["move"][0] == "RII"
        face, = step["supporting_faces"]
        mapping = self.mapping()
        sides = [REGION["joint_side"](REGION["lift_dart"](d, self.link, mapping), mapping) for d in face]
        assert all(a[-1].opposite() == b[0].rotate(1) for a, b in zip(sides, sides[::-1], strict=True))
        return sides, *REGION["face_region"](self.link, sides)

    def rim_counts(self, sides):
        signs, arrows = crossing_signs(self.link), arrow_map(self.link)
        assert self.saved == 14
        rows = []
        for side in sides:
            visits = []
            for edge in side[:-1]:
                c, s = label(edge.opposite())
                spectator = COMPONENTS[abs(arrows[c, (s + 1) % 4]) - 1]
                pure = COMPONENTS[abs(arrows[c, s]) - 1]
                assert (pure in COMPONENTS[:2]) and (spectator in COMPONENTS[2:])
                visits.append(dict(crossing=c, pure=pure, spectator=spectator,
                                   higher_component=pure if s % 2 else spectator, sign=signs[c],
                                   pure_dart_raw=rename((c, s), self.offsets, True)))
            rows.append(visits)
        counts = [sum(row["sign"] for row in rows[0] if (row["spectator"], row["higher_component"]) == pair)
                  for pair in COLUMNS]
        return rows, counts

    def level(self):
        mapping = self.mapping()
        projected = MOVE15["projected_twins"](self.link, self.offsets, mapping)
        if self.saved == 14:
            assert projected == self.pure
        assert len(projected["raw"]) == len(projected["normalized"]) == 48
        signs = {r["mark"]: r["intersection_sign"] for r in self.sources if r["kind"] == "puncture"}
        level = canonical(MOVES["record_level"](
            self.link, self.offsets, mapping, self.saved + 1, self.expected, self.marks, self.sources, signs))
        for key in ("cyclic_orders", "ordered_open_intervals", "ordered_pure_arrows"):
            assert level[key] == self.start[key]
        disk = [r for r in level["marks"] if r["kind"] == "puncture"]
        assert Counter(r["component"] for r in disk) == {"I0": 4, "m": 2, "gamma_u": 1}
        assert [sum(r["intersection_sign"] for r in disk if r["component"] == c)
                for c in ("I0", "m", "gamma_u")] == [0, 0, -1]
        sides, _, interior, exterior = self.support()
        visits, counts = self.rim_counts(sides) if self.saved == 14 else (None, None)
        assert len(self.foot_paths) == 2
        return canonical(dict(
            level, stage_1_index=self.saved, attaching_intervals=self.intervals,
            receiving_feet=self.foot_report(mapping), rim_lengths=list(map(len, sides)),
            interior_faces=len(interior), whole_edge_collar_faces=len(exterior),
            rim_side_visits=visits, long_side_signed_counts=counts,
        ))

    def execute_triangle(self, raw):
        offsets, edges, arrows = self.offsets, edge_map(self.link), arrow_map(self.link)
        old_marks = self.marks
        sides, _, inside, exterior = self.support()
        face = cycle(rename(tuple(d), offsets) for d in raw)
        assert face in inside | exterior, "III lies outside the permitted neighborhood"
        signed_components = {abs(arrows[d]) - 1 for d in face}
        pure = max(signed_components) < 2
        if pure:
            assert list(map(len, sides)) == [1, 1, 1], "literal pure III has subdivided support"
            assert face == cycle(label(side[0]) for side in sides), "pure III is a different face"
        normalized_signs = crossing_signs(self.link)
        self.offsets, correspondence, paths, inverse = OLD["move_triangle"](self.link, offsets, face)
        assert crossing_signs(self.link) == normalized_signs
        step = dict(kind="pure RIII" if pure else "mixed RIII", strand_paths=paths)
        self.marks = MOVE15["transport_marks"](old_marks, correspondence)
        assert self.marks == AFFINE["transport_marks"](old_marks, step, edges, offsets, self.offsets)
        self.intervals = AFFINE["transport_intervals"](self.intervals, step, offsets, self.offsets)
        if pure:
            self.set_stage(15)
        return canonical(dict(step,
                              raw_support=FIRST["raw_cycle"](face, offsets), normalized_support=face,
                              raw_inverse_support=FIRST["raw_cycle"](inverse, self.offsets),
                              normalized_inverse_support=inverse,
                              corner_signs=[normalized_signs[c] for c, _ in face],
                              region="interior" if face in inside else "whole-edge exterior collar"))

    def execute_delete(self, raw):
        offsets = self.offsets
        edges, arrows, signs = edge_map(self.link), arrow_map(self.link), crossing_signs(self.link)
        _, faces, inside, exterior = self.support()
        face = cycle(rename(tuple(d), offsets) for d in raw)
        assert face in inside | exterior, "II deletion lies outside the permitted neighborhood"
        assert len(face) == 2 and len({d[0] for d in face}) == 2
        assert any(abs(arrows[d]) >= 3 for d in face), "II deletion is pure"
        assert {signs[c] for c, _ in face} == {-1, 1}, "II deletion requires opposite signs"
        assert {tuple(d[1] % 2 for d in (a, edges[a])) for a in face} == {(0, 0), (1, 1)}
        chains = EIGHT["central_chains"](faces[face], edges, offsets, arrows)
        affected_empty(chains, self.marks, self.intervals)
        rotations, post, checked_chains = EIGHT["delete_bigon"](self.link, faces[face], offsets, self.marks)
        assert chains == checked_chains
        self.offsets = MOVES["update_offsets"](offsets, rotations)
        paths = EIGHT["trace_strands"](self.link, chains, set(), self.offsets)
        assert all(len(row["after"]) == 1 for row in paths)
        assert crossing_signs(self.link) == {c: sign for c, sign in signs.items() if c not in {d[0] for d in face}}
        step = dict(kind="mixed RII deletion", strand_paths=paths)
        assert post == AFFINE["transport_marks"](self.marks, step, edges, offsets, self.offsets)
        self.marks = post
        self.intervals = AFFINE["transport_intervals"](self.intervals, step, offsets, self.offsets)
        return canonical(dict(step, raw_support=FIRST["raw_cycle"](face, offsets), normalized_support=face,
                              corner_signs=[signs[c] for c, _ in face],
                              region="interior" if face in inside else "whole-edge exterior collar"))

    def apply(self, kind, raw):
        assert self.saved == 14, "selected word continues after the saved pure III"
        assert kind in KINDS, f"unrecognized operation: {kind}"
        if kind in ("III", "pure"):
            step = self.execute_triangle(raw)
            assert kind != "pure" or self.saved == 15, "labelled pure move has a spectator"
            return step
        if kind == "delete":
            return self.execute_delete(raw)
        return super().operation(raw, kind)

    def undo(self, step, before):
        if step["kind"] == "mixed RII deletion":
            edges = edge_map(self.link)
            after = self.offsets
            self.link, self.offsets, inverse_ports = delete_inverse(self.link, after, step, before)
            self.marks = AFFINE["transport_marks"](self.marks, step, edges, self.offsets, after, inverse=True)
            self.intervals = AFFINE["transport_intervals"](self.intervals, step, self.offsets, after, inverse=True)
            step["inverse_birth"] = canonical(inverse_ports)
            return
        if step["kind"] == "pure RIII":
            PREFIX.inverse(self, dict(step, kind="mixed RIII"))
            self.set_stage(14)
        else:
            super().inverse(step)

    def snapshot(self, level):
        return FIRST["signed_darts"](self.link, self.offsets), face_cycles(self.link, self.offsets), level

    def endpoint_inventory(self, level):
        sides, _, _, _ = self.support()
        info = FIRST["inventory"](self.link, self.offsets, sides, level, self.intervals, self.pure_labels)
        info["saved_stage_index"] = self.saved + 1
        info["saved_operation"] = self.stage_1[self.saved + 1]["move"]
        return info


def levels_and_inverse(operations):
    replay = Replay()
    levels = [replay.level()]
    snapshots = [replay.snapshot(levels[0])]
    steps, ledger = [], []
    births = 0
    for i, (kind, raw) in enumerate(operations, 1):
        assert i <= 45 and births + (kind == "birth") <= 12
        try:
            step = replay.apply(kind, raw)
            level = replay.level()
        except (AssertionError, ValueError) as err:
            raise AssertionError(f"operation {i} {kind} {raw}: {err or type(err).__name__}") from err
        births += kind == "birth"
        a, b = levels[-1]["long_side_signed_counts"], level["long_side_signed_counts"]
        delta = [y - x for x, y in zip(a, b, strict=True)] if b is not None else None
        corners = sorted({r[0] for r in raw} & {4, 13}) if kind in ("III", "pure") else []
        if delta is not None and any(delta):
            assert len(corners) == 1 and sum(map(abs, delta)) == 1
        if level["stage_1_index"] == 15:
            assert a == [0, 0, 0, 0]
        ledger.append(dict(step=i, long_side_corner_crossings=corners, before=a, after=b, delta=delta))
        levels.append(level)
        snapshots.append(replay.snapshot(level))
        steps.append(step)
    endpoint = replay.endpoint_inventory(levels[-1])
    endpoint_stage = replay.saved
    endpoint_projection = MOVE15["projected_twins"](replay.link, replay.offsets, replay.mapping())
    for i, step, expected in reversed(list(zip(range(1, len(steps) + 1), steps, snapshots[:-1], strict=True))):
        try:
            replay.undo(step, expected[2])
            level = replay.level()
            compare_chart(replay.link, expected[2]["normalized_chart"], {})
            actual = replay.snapshot(level)
            assert actual[:2] == expected[:2], "joint twin/arrow maps or faces fail inverse"
            assert {k: v for k, v in actual[2].items() if k != "normalized_chart"} == {
                k: v for k, v in expected[2].items() if k != "normalized_chart"
            }, "inverse material, offsets or pure mapping disagrees"
        except (AssertionError, ValueError) as err:
            raise AssertionError(f"inverse of operation {i}: {err or type(err).__name__}") from err
    return dict(steps=steps, levels=levels, corner_ledger=ledger, long_side_signed_columns=COLUMNS,
                literal_saved_move16=endpoint_stage == 15, terminal_support=endpoint,
                endpoint_pure_projected_directed_twins=endpoint_projection,
                inverse_replays=len(steps), retained_lineage=replay.archive["lineage"])


def load_operations(path, key):
    data = read(path)
    if key:
        for field in key.split("."):
            data = data[field]
    if isinstance(data, dict):
        data = next(data[k] for k in ("operations", "selected", "moves", "best_word") if k in data)
    assert isinstance(data, list)
    assert all(isinstance(row, list) and len(row) == 2 and row[0] in KINDS for row in data)
    return data


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("operations", type=Path, nargs="?")
    parser.add_argument("--key", help="optional dotted key for the operation list")
    args = parser.parse_args()
    operations = load_operations(args.operations, args.key) if args.operations else []
    result = levels_and_inverse(operations)
    print(json.dumps(dict(
        task="SSR-E03bu", date="2026-11-30", timezone="America/New_York", request_baseline="fa997b9bb68c",
        intended_author="Edward B. Baker III", assistance="OpenAI Codex", exact_serving_telemetry="unavailable",
        requested_dispatch="gpt-6.2-sol/ultra", spherogram=version("spherogram"), snappy=version("snappy"),
        ordered_components=COMPONENTS, handle_framings=[["m", 3], ["gamma_u", 0], ["gamma_l", 0]],
        input_sha256=dict(INPUTS, request=digest(REQUEST)),
        candidate_sha256=digest(args.operations) if args.operations else None,
        operations=operations, **result), separators=(",", ":"), sort_keys=True))


if __name__ == "__main__":
    main()
