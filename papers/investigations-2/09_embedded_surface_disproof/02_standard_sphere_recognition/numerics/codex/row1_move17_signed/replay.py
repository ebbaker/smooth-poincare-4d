#!/usr/bin/env python3
"""Signed Spherogram replay from the retained nested-13 chart."""

from collections import Counter
from fractions import Fraction
from importlib.metadata import version
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
HANDOFFS = BASE.parents[2] / "research-progress/handoffs"
FIRST_REQUEST = HANDOFFS / "REQUEST_SSR_E03_MOVE17_MARKED_20261130.md"
PREP_REQUEST = HANDOFFS / "REQUEST_SSR_E03_MOVE17_PREP_20261130.md"
ARCHIVE = BASE / "row1_move16_corner_check/nested13.json"
MOVIE = BASE / "row1_movie/stage_1.json"
FEET = BASE / "row1_move5_feet/receipt.json"
INPUTS = {
    ARCHIVE: "f7b673821a367bf709c9913baf4bd9e1b39afe05e5a2d5ec99b7a79e8968b0c5",
    MOVIE: "af35b3abf265d7931dd1b65b21033444e5a32b6dadfd0fbb295d71b5005b726f",
    FEET: "bfab4a753c0f9e07f18ed24b48f98560eb64552311fa7211461ebeb6eae96f0d",
    FIRST_REQUEST: "7f4b97e8e6dc5a1213e620e1cd0ef57e3b06e9c00c817e10207c7611f403dd99",
}
PRIOR = runpy.run_path(str(BASE / "row1_move16_corner_check/replay.py"))
FIRST, AFFINE, MOVES, EIGHT, REGION, OLD = (
    PRIOR[k] for k in ("FIRST", "AFFINE", "MOVES", "EIGHT", "REGION", "OLD")
)
reader, simplify, read, digest, label, cycle, canonical = (
    PRIOR[k] for k in ("reader", "simplify", "read", "digest", "label", "cycle", "canonical")
)
rename, edge_map, arrow_map, crossing_signs, invariants, compare_chart = (
    PRIOR[k] for k in ("rename", "edge_map", "arrow_map", "crossing_signs", "invariants", "compare_chart")
)
PREFIX = PRIOR["PREFIX"]
COMPONENTS = PRIOR["COMPONENTS"]
FIRST_FACE = [[11, 2], [47, 3], [18, 3]]
SAVED_FACE = [[10, 3], [8, 2]]
COLUMNS = (("m", "pure"), ("m", "spectator"),
           ("gamma_u", "pure"), ("gamma_u", "spectator"))


def component(signed_arrow):
    return COMPONENTS[abs(signed_arrow) - 1]


def recorded_edges(link, offsets, mapping):
    """Trace all projected edges and attach the two unreversed saved arrows."""
    pure = reader.retain(link, [0, 1])
    edges, arrows = edge_map(pure), arrow_map(pure)
    to_saved = {c.label: (d.label, r) for c, (d, r) in mapping.items()}
    result = {key: [] for key in ("normalized", "raw")}
    for d, mate in edges.items():
        c, r = to_saved[d[0]]
        saved = (c, (d[1] + r) % 4)
        result["normalized"].append((saved, d, mate, arrows[d]))
        result["raw"].append((saved, rename(d, offsets, True), rename(mate, offsets, True), arrows[d]))
    assert len(edges) == 4 * len(mapping)
    by_label = {c.label: item for c, item in mapping.items()}
    pure_mapping = {c: by_label[c.label] for c in pure.crossings}
    assert reader.compare_arrows(pure, pure_mapping) == [[0, 1], [1, 1]]
    return canonical({key: sorted(rows) for key, rows in result.items()})


def incident_sites(edge, level):
    """Give all points and closed interval pieces relative to the indicated dart."""
    source = tuple(map(tuple, edge))
    names, feet = [], []
    for mark in level["marks"]:
        actual = tuple(tuple(mark[f"{endpoint}_normalized"]) for endpoint in ("dart", "mate"))
        if actual in (source, source[::-1]):
            q = Fraction(*mark["fraction_from_dart_to_mate"])
            names.append(dict(mark, fraction_from_path_start=str(q if actual == source else 1 - q)))
    for name, interval in level["attaching_intervals"].items():
        for piece in interval["normalized"]:
            actual = tuple(map(tuple, piece["directed_joint_edge"]))
            if actual in (source, source[::-1]):
                lo, hi = [Fraction(*q) for q in piece["closed_joint_interval"]]
                bounds = (lo, hi) if actual == source else (1 - hi, 1 - lo)
                feet.append(dict(piece, foot=name, closed_interval_from_path_start=list(map(str, bounds))))
    return dict(names=names, closed_interval_pieces=feet)


def local_material(level, paths, where):
    return [
        [
            dict(subedge=place, edge=row, **incident_sites((row["dart_normalized"], row["mate_normalized"]), level))
            for place, row in zip(("first", "central", "last"), arm[where], strict=True)
        ]
        for arm in paths
    ]


def heights_and_signs(paths, arrows, signs):
    rows = []
    for path in paths:
        entry = tuple(path["before"][1]["dart_normalized"])
        exit_ = tuple(path["before"][1]["mate_normalized"])
        vertices = [entry[0], exit_[0]]
        heights = [d[1] % 2 for d in (entry, exit_)]
        signed_arrow = arrows[entry]
        assert signed_arrow < 0 and arrows[exit_] == -signed_arrow
        after = path["after"][1]
        assert [d[0] for d in (after["dart_normalized"], after["mate_normalized"])] == vertices[::-1]
        assert [d[1] % 2 for d in (after["dart_normalized"], after["mate_normalized"])] == heights[::-1]
        rank = {(0, 0): "bottom", (1, 1): "top", (0, 1): "middle", (1, 0): "middle"}
        rows.append(dict(component=component(signed_arrow), signed_arrow=signed_arrow,
                         height=rank[tuple(heights)], over_at=heights, crossing_labels=vertices,
                         crossing_signs=[signs[c] for c in vertices]))
    assert {row["height"] for row in rows} == {"bottom", "middle", "top"}
    return rows


class Replay(PREFIX):
    def __init__(self):
        for path, expected in INPUTS.items():
            assert digest(path) == expected, path
        self.archive = read(ARCHIVE)
        self.start = self.archive["levels"][-1]
        self.stages = read(MOVIE)["search"]["moves"]
        assert len(self.stages) == 17 and self.stages[16]["supporting_faces"] == [SAVED_FACE]
        self.saved = 15
        self.link = reader.diagram(self.start["normalized_chart"])
        compare_chart(self.link, self.start["normalized_chart"], {})
        self.offsets = dict(self.start["raw_to_normalized_slot_rotations"])
        self.sources = self.start["marks"]
        self.marks = {r["mark"]: (tuple(r["dart_normalized"]), Fraction(*r["fraction_from_dart_to_mate"]))
                      for r in self.sources}
        self.intervals = self.start["attaching_intervals"]
        self.expected = self.start["signed_invariants"]
        self.signs = {r["mark"]: r["intersection_sign"] for r in self.sources if r["kind"] == "puncture"}
        self.entry_pure_map = {s: (j, r) for s, j, r in self.start["stage_to_raw_chart"]}
        self.targets = {i: reader.diagram(self.stages[i]["diagram"]) for i in (15, 16)}
        self.foot_trajectory = read(FEET)["inverse_levels_17_through_5"]
        self.set_stage(15)
        initial = self.level()
        assert initial["marks"] == self.start["marks"]
        assert initial["receiving_feet"] == self.start["receiving_feet"]
        assert initial["pure_projected_directed_twins"] == self.archive["endpoint_pure_projected_directed_twins"]
        for key in ("side_lengths", "raw_interior_faces", "raw_side_neighbor_faces", "material"):
            assert initial["bigon"][key] == self.archive["terminal_support"][key]

    def set_stage(self, index):
        self.saved = index
        self.target = self.targets[index]
        labels = reader.labels(self.target)
        self.pure_to_raw = {s: value for s, value in self.entry_pure_map.items() if s in labels}
        self.pure_labels = {j for j, _ in self.pure_to_raw.values()}
        if index == 16:
            self.pure_to_raw = PRIOR["known_stage_map"](self.link, self.target, self.pure_to_raw, self.offsets)
        self.foot_paths = [
            dict(mark=f"foot-{i}", pure_dart_then_pure_mate=[r["dart"], r["mate"]],
                 fraction_along_pure_edge_from_named_dart=[1, 2])
            for i, r in enumerate(self.foot_trajectory[str(index + 1)], 1)
        ]

    def support(self):
        assert self.saved == 15
        mapping = self.mapping()
        sides = [REGION["joint_side"](REGION["lift_dart"](d, self.link, mapping), mapping) for d in SAVED_FACE]
        assert all(a[-1].opposite() == b[0].rotate(1) for a, b in zip(sides, sides[::-1], strict=True))
        return sides, *REGION["face_region"](self.link, sides)

    def audit(self, level):
        sides, _, inside, collar = self.support()
        report = FIRST["inventory"](self.link, self.offsets, sides, level, self.intervals, self.pure_labels)
        signs, arrows = crossing_signs(self.link), arrow_map(self.link)
        visits_by_side = []
        for side in sides:
            visits = []
            for d in side[:-1]:
                visit = label(d.opposite())
                c, slot = visit
                pure_branch = component(arrows[visit])
                spectator = component(arrows[c, (slot + 1) % 4])
                assert c not in self.pure_labels and pure_branch in COMPONENTS[:2] and spectator in COMPONENTS[2:]
                through = "pure" if slot % 2 else "spectator"
                visits.append(dict(crossing=c, pure=pure_branch, spectator=spectator, sign=signs[c],
                                   higher_strand=through, higher_component=pure_branch if slot % 2 else spectator,
                                   incoming_pure_dart_raw=rename(visit, self.offsets, True),
                                   incoming_pure_dart_normalized=visit))
            visits_by_side.append(dict(
                visits=visits, signed_counts=[sum(v["sign"] for v in visits if
                    (v["spectator"], v["higher_strand"]) == column) for column in COLUMNS],
            ))
        return dict(report, saved_pure_face=SAVED_FACE, signed_visit_columns=COLUMNS,
                    side_signed_visits=visits_by_side, distinct_exterior_count=len(collar),
                    interior_count=len(inside))

    def level(self):
        mapping = self.mapping()
        level = MOVES["record_level"](self.link, self.offsets, mapping, self.saved + 1, self.expected,
                                      self.marks, self.sources, self.signs)
        for key in ("cyclic_orders", "ordered_open_intervals", "ordered_pure_arrows"):
            assert canonical(level[key]) == self.start[key]
        disk = [r for r in level["marks"] if r["kind"] == "puncture"]
        assert Counter(r["component"] for r in disk) == {"I0": 4, "m": 2, "gamma_u": 1}
        assert [sum(r["intersection_sign"] for r in disk if r["component"] == name)
                for name in ("I0", "m", "gamma_u")] == [0, 0, -1]
        level.update(
            stage_1_index=self.saved, attaching_intervals=self.intervals, receiving_feet=self.foot_report(mapping),
            pure_projected_directed_twins=recorded_edges(self.link, self.offsets, mapping),
            joint_signed_darts=FIRST["signed_darts"](self.link, self.offsets),
            joint_face_cycles=PRIOR["face_cycles"](self.link, self.offsets),
        )
        if self.saved == 15:
            level["bigon"] = self.audit(level)
        return canonical(level)

    def apply_triangle(self, raw):
        offsets = self.offsets
        edges, arrows, signs = edge_map(self.link), arrow_map(self.link), crossing_signs(self.link)
        _, _, inside, collar = self.support()
        face = cycle(rename(tuple(d), offsets) for d in raw)
        assert face in inside | collar and any(abs(arrows[d]) >= 3 for d in face)
        self.offsets, induced, paths, inv = OLD["move_triangle"](self.link, offsets, face)
        step = dict(kind="mixed RIII", strand_paths=paths, raw_support=FIRST["raw_cycle"](face, offsets),
                    normalized_support=face, raw_inverse_support=FIRST["raw_cycle"](inv, self.offsets),
                    normalized_inverse_support=inv, region="interior" if face in inside else "whole-edge exterior collar",
                    signed_heights=heights_and_signs(paths, arrows, signs),
                    corner_signs=[signs[c] for c, _ in face])
        new_marks = AFFINE["transport_marks"](self.marks, step, edges, offsets, self.offsets)
        assert new_marks == {name: (induced[d], q) for name, (d, q) in self.marks.items()}
        self.marks = new_marks
        self.intervals = AFFINE["transport_intervals"](self.intervals, step, offsets, self.offsets)
        step["full_local_dart_map_normalized"] = sorted((d, induced[d]) for d in induced if d != induced[d])
        step["full_local_dart_map_raw"] = sorted(
            (rename(d, offsets, True), rename(e, self.offsets, True)) for d, e in induced.items()
            if rename(d, offsets, True) != rename(e, self.offsets, True)
        )
        return canonical(step)


def first_and_inverse(replay):
    before = replay.level()
    step = replay.apply_triangle(FIRST_FACE)
    after = replay.level()
    assert step["region"] == "interior"
    assert step["corner_signs"] == [-1, 1, -1]
    assert before["pure_projected_directed_twins"] == after["pure_projected_directed_twins"]
    assert before["receiving_feet"] == after["receiving_feet"]
    assert before["attaching_intervals"] == after["attaching_intervals"]
    step["material_before"] = local_material(before, step["strand_paths"], "before")
    step["material_after"] = local_material(after, step["strand_paths"], "after")
    assert {row["mark"] for strand in step["material_before"] for edge in strand for row in edge["names"]} == {
        "Rminus", "disk-2", "Pplus"
    }
    assert all(not edge["closed_interval_pieces"] for strand in step["material_before"] for edge in strand)
    replay.inverse(step)
    assert replay.level() == before
    return dict(operations=[["III", FIRST_FACE]], steps=[step], levels=[before, after],
                inverse_replays=1, inverse_on_all_saved_fields=True)


def metadata(replay):
    return dict(task="SSR-E03bx", date="2026-11-30", timezone="America/New_York",
                request_baseline="9e102441525e", intended_author="Edward B. Baker III",
                assistance="OpenAI Codex", exact_serving_telemetry="unavailable",
                requested_dispatch="gpt-6.2-sol/ultra", spherogram=version("spherogram"), snappy=version("snappy"),
                input_sha256={p.name if p != ARCHIVE else "signed_nested13.json": q for p, q in INPUTS.items()},
                ordered_components=COMPONENTS, retained_lineage=replay.archive["retained_lineage"],
                handle_framings=replay.archive["handle_framings"])


def main():
    replay = Replay()
    result = first_and_inverse(replay)
    print(json.dumps(dict(metadata(replay), **result), separators=(",", ":"), sort_keys=True))


if __name__ == "__main__":
    main()
