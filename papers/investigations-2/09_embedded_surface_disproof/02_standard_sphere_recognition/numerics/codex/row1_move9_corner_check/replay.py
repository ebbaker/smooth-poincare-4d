"""Reconstruct the two corner controls and replay the selected SSR-E03aq words."""

import argparse
from fractions import Fraction
from importlib.metadata import version
import json
from pathlib import Path
import runpy

from spherogram.links import simplify


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REQUEST = BASE.parents[2] / "research-progress/handoffs/REQUEST_SSR_E03_MOVE9_CORNER_TEST_20261130.md"
PRODUCER = BASE / "row1_move9_corner_search"
INPUTS = {
    "row1_move9_faces/word.json": "2fd2f232ce7fad5bf6954982b0d678c4b0fa149be0d59888010e8d5275e32205",
    "row1_move9_check/receipt.json": "d612d8759dc0c83bf89a907f885532f48de30aff7d76385f9d93f997b2598292",
    "row1_move9_marks/receipt.json": "4422f7e6dc5711ea7a28644127ec7673971a7b9ca1500358d526424f45845413",
    "row1_movie/stage_1.json": "af35b3abf265d7931dd1b65b21033444e5a32b6dadfd0fbb295d71b5005b726f",
    "row1_movie/stage_2.json": "dccdff45f69396cf5ff58a24ecf2fc833f83b72af1302b88afe95c354c697a9f",
    "row1_move5_feet/receipt.json": "bfab4a753c0f9e07f18ed24b48f98560eb64552311fa7211461ebeb6eae96f0d",
}
PRIOR = runpy.run_path(str(BASE / "row1_move9_check/replay.py"))
reader = PRIOR["reader"]
read, digest, label, cycle = (PRIOR[key] for key in ("read", "digest", "label", "cycle"))
rename, edge_map, arrow_map = (PRIOR[key] for key in ("rename", "edge_map", "arrow_map"))
compare_chart, invariants = PRIOR["compare_chart"], PRIOR["invariants"]
COMPONENTS, ATTACHING = PRIOR["COMPONENTS"], PRIOR["ATTACHING"]

FIRST_A = ["inverse mixed RII", {"face": [[0, 1], [25, 0], [39, 1], [40, 3], [35, 2]],
                               "ports": [[40, 3], [25, 0]], "new_labels": [61, 62]}]
FIRST_B = ["mixed RIII", [[25, 1], [44, 1], [39, 0]]]


def material_rows(marks, *names):
    return [row for row in marks if row["mark"] in names]


def crossing_signs(link):
    return {c.label: c.sign for c in link.crossings}


def height(dart):
    return "over" if dart[1] % 2 else "under"


def side_counts(sides, pure_labels, arrows, edges, signs):
    """Count all interposed visits and split upper-circle signs by pure-side height."""
    report = []
    for side in sides:
        visits = []
        signed = dict(over=0, under=0)
        for edge in side[:-1]:
            entry = edges[label(edge)]
            c, slot = entry
            assert c not in pure_labels and abs(arrows[entry]) in (1, 2)
            other_component = abs(arrows[c, (slot + 1) % 4]) - 1
            assert other_component in (2, 3)
            row = dict(crossing=c, sign=signs[c], normalized_visit=entry,
                       pure_component=abs(arrows[entry]) - 1,
                       pure_height=height(entry), spectator_component=other_component)
            visits.append(row)
            if other_component == 3:
                signed[row["pure_height"]] += row["sign"]
        report.append(dict(unsigned_intervening=len(visits), signed_upper_height_columns=signed, visits=visits))
    return report


def flux(sides, counts, arrows):
    multipliers = []
    for side in sides:
        direction, = {(1 if arrows[label(d)] < 0 else -1) for d in side}
        multipliers.append(direction)
    assert multipliers == [-1, 1, -1]
    above = [side["signed_upper_height_columns"]["under"] for side in counts]
    value = sum(multiplier * sign for multiplier, sign in zip(multipliers, above, strict=True))
    return dict(boundary_multipliers=multipliers, upper_above_sums=above,
                recorded_boundary=value, reversed_boundary=-value)


def check_flux(before, after, event):
    if "upper_circle_flux" not in after:
        assert all(row["unsigned_intervening"] == 0 for row in before["side_counts"])
        assert before["upper_circle_flux"]["recorded_boundary"] == 0
        return
    before_value, after_value = (row["upper_circle_flux"]["recorded_boundary"] for row in (before, after))
    changed = event is not None and len({row["upper_height"] for row in event["branches"]}) == 2
    assert abs(after_value - before_value) == int(changed)
    if event is not None:
        event["flux_change_recorded_boundary"] = after_value - before_value
        event["flux_change_reversed_boundary"] = before_value - after_value


def corner_event(face, pure_labels, signs, arrows, edges, offsets):
    """Read upper-circle height against each incident pure branch separately."""
    selected = {label(d)[0] for d in face} & pure_labels
    if len(selected) != 1 or selected.isdisjoint({0, 25, 35}):
        return None
    corner, = selected
    branches = []
    for edge in face:
        dart = label(edge)
        pair = dart, edges[dart]
        if corner not in {d[0] for d in pair}:
            continue
        corner_dart, mixed_entry = sorted(pair, key=lambda d: d[0] != corner)
        c, slot = mixed_entry
        if abs(arrows[c, (slot + 1) % 4]) != 4:
            return None
        assert abs(arrows[corner_dart]) == abs(arrows[mixed_entry]) in (1, 2)
        branches.append(dict(raw_corner_dart=rename(corner_dart, offsets, True),
                             pure_component=abs(arrows[mixed_entry]) - 1,
                             upper_height="under" if height(mixed_entry) == "over" else "over",
                             upper_crossing=c, sign=signs[c]))
    assert len(branches) == 2
    return dict(corner=corner, branches=sorted(branches, key=lambda row: row["raw_corner_dart"]))


class Replay:
    def __init__(self):
        restart = read(BASE / "row1_move9_check/receipt.json")["levels"][-1]
        self.link = reader.diagram(restart["normalized_chart"])
        self.offsets = dict(restart["raw_to_normalized_slot_rotations"])
        marks = read(BASE / "row1_move9_marks/receipt.json")["levels"][-1]
        self.sources = marks["marks"]
        assert self.sources == restart["marks"]
        self.marks = {row["mark"]: (tuple(row["dart_normalized"]),
                                  Fraction(*row["fraction_from_dart_to_mate"])) for row in self.sources}
        self.intersection_signs = {row["mark"]: row["intersection_sign"] for row in self.sources
                                   if row["kind"] == "puncture"}
        self.expected = invariants(self.link)
        assert self.expected == restart["signed_invariants"]
        self.initial_orders = restart["cyclic_orders"]
        self.stages = read(BASE / "row1_movie/stage_1.json")["search"]["moves"]
        assert len(self.stages) == 17 and restart["saved_pure_move"] == 8
        self.pure = {i: reader.diagram(self.stages[i - 1]["diagram"]) for i in (8, 9)}
        initial_map = reader.match(reader.retain(self.link, [0, 1]), self.pure[8])
        self.pure_to_raw = {d.label: (c.label, (-r - self.offsets[c.label]) % 4)
                            for c, (d, r) in initial_map.items()}
        assert [[k, *v] for k, v in sorted(self.pure_to_raw.items())] == restart["stage_to_raw_chart"]
        self.pure_labels = {c for c, _ in self.pure_to_raw.values()}
        self.saved = 8
        self.used_labels = set(reader.labels(self.link))
        prior_word = read(BASE / "row1_move9_faces/word.json")["certificate"]["levels"]
        self.used_labels.update(c for row in prior_word for c in row["endpoint_raw"]["crossing_labels"])
        self.initial = self.level()
        assert self.initial["marks"] == restart["marks"]
        assert self.initial["support"]["side_lengths"] == [1, 3, 1]
        assert self.middle_columns(self.initial) == (1, 1)
        punctures = material_rows(self.initial["marks"], "disk-1", "disk-6")
        assert [(r["dart_raw"], r["mate_raw"], r["fraction_from_dart_to_mate"]) for r in punctures] == [
            ([40, 2], [39, 3], [2, 3]), ([37, 2], [59, 2], [1, 2])]

    def mapping(self):
        return PRIOR["mapped_projection"](self.link, self.pure[self.saved], self.pure_to_raw, self.offsets)

    def region(self, mapping):
        return PRIOR["triangle_region"](self.link, self.stages[8], mapping)

    def level(self):
        mapping = self.mapping()
        level = PRIOR["record_level"](self.link, self.offsets, mapping, self.saved, self.expected,
                                      self.marks, self.sources, self.intersection_signs)
        assert level["cyclic_orders"] == self.initial_orders
        if self.saved == 8:
            sides, _, _, _ = self.region(mapping)
            level["support"] = PRIOR["support"](self.link, self.stages[8], mapping, self.offsets, level["marks"])
            arrows = arrow_map(self.link)
            level["side_counts"] = side_counts(sides, self.pure_labels, arrows,
                                               edge_map(self.link), crossing_signs(self.link))
            level["upper_circle_flux"] = flux(sides, level["side_counts"], arrows)
        else:
            level["next_pure_support"] = PRIOR["support"](self.link, self.stages[9], mapping,
                                                         self.offsets, level["marks"])
        return json.loads(json.dumps(level))

    @staticmethod
    def middle_columns(level):
        columns = level["side_counts"][1]["signed_upper_height_columns"]
        return columns["over"], columns["under"]

    def step(self, move):
        kind, raw = move
        raw_face = raw["face"] if kind == "inverse mixed RII" else raw
        norm = cycle(rename(tuple(d), self.offsets) for d in raw_face)
        mapping = self.mapping()
        assert self.saved == 8
        sides, faces, interior, exterior = self.region(mapping)
        assert norm in interior | exterior
        face = faces[norm]
        signs_before = crossing_signs(self.link)
        arrows, edges = arrow_map(self.link), edge_map(self.link)
        pure = kind == "pure RIII"
        event = None
        removed, inserted = set(), set()
        if kind == "inverse mixed RII":
            ports_norm = [rename(tuple(d), self.offsets) for d in raw["ports"]]
            darts = {label(d): d for d in face}
            ports = [darts[d] for d in ports_norm]
            participants = {abs(arrows[d]) - 1 for d in ports_norm}
            assert participants in ({0, 3}, {1, 3})
            assert ports_norm[0] != ports_norm[1] and edges[ports_norm[0]] != ports_norm[1]
            inserted = set(raw["new_labels"])
            assert len(inserted) == 2 and inserted.isdisjoint(self.used_labels)
            self.used_labels.update(inserted)
            self.offsets, self.marks, paths = PRIOR["move_birth"](self.link, self.offsets, self.marks,
                                                                ports, raw["new_labels"])
            for strand, expected_height in zip(paths, ("over", "under"), strict=True):
                assert [height(row["mate_normalized"]) for row in strand["after"][:-1]] == [expected_height] * 2
            support_crossings = inserted
        else:
            support_crossings = {d[0] for d in norm}
            participants = {abs(arrows[c, slot]) - 1 for c in support_crossings for slot in (0, 1)}
            assert (max(participants) < 2) == pure
            if kind == "mixed RII deletion":
                assert len(norm) == len(support_crossings) == 2
                assert sorted(signs_before[c] for c in support_crossings) == [-1, 1]
                assert sorted((height(d), height(edges[d])) for d in norm) == [
                    ("over", "over"), ("under", "under")]
                rotations, self.marks, old_paths = PRIOR["PRIOR"]["delete_bigon"](
                    self.link, face, self.offsets, self.marks)
                self.offsets = PRIOR["update_offsets"](self.offsets, rotations)
                paths = PRIOR["trace_strands"](self.link, old_paths, set(), self.offsets)
                removed = support_crossings
            else:
                assert kind in ("mixed RIII", "pure RIII")
                choices = {cycle(map(label, row)): row for row in simplify.possible_type_III_moves(self.link)}
                if pure:
                    assert all(len(side) == 1 for side in sides)
                    assert norm == cycle(label(side[0]) for side in sides)
                    self.saved = 9
                else:
                    event = corner_event(face, self.pure_labels, signs_before, arrows, edges, self.offsets)
                self.offsets, self.marks, paths = PRIOR["move_triangle"](
                    self.link, self.offsets, self.marks, choices[norm])
        signs_after = crossing_signs(self.link)
        assert signs_after.keys() == (signs_before.keys() - removed) | inserted
        assert all(signs_before[c] == signs_after[c] for c in signs_before.keys() - removed)
        step = dict(kind=kind, raw_support=cycle(map(tuple, raw_face)), normalized_support=norm,
                    region="interior" if norm in interior else "side-adjacent exterior",
                    participating_slots=sorted(participants),
                    crossing_signs_before=sorted((c, signs_before[c]) for c in support_crossings if c in signs_before),
                    crossing_signs_after=sorted((c, signs_after[c]) for c in support_crossings if c in signs_after),
                    strand_paths=paths, upper_circle_corner_event=event)
        return step, self.level()


def global_corner_faces(replay):
    """Inspect all gamma-corner triangles, independently of the search support."""
    legal_faces = {cycle(map(label, f)) for f in simplify.possible_type_III_moves(replay.link)}
    signs, arrows, edges = crossing_signs(replay.link), arrow_map(replay.link), edge_map(replay.link)
    found = []
    for face in replay.link.faces():
        if len(face) != 3 or len({label(d)[0] for d in face}) != 3:
            continue
        event = corner_event(face, replay.pure_labels, signs, arrows, edges, replay.offsets)
        if event is None:
            continue
        norm = cycle(map(label, face))
        raw = cycle(rename(d, replay.offsets, True) for d in norm)
        found.append(dict(raw_face=raw, normalized_face=norm, legal=norm in legal_faces, **event))
    return sorted(found, key=lambda row: row["raw_face"])


def shortest_word_controls():
    replay = Replay()
    initial = global_corner_faces(replay)
    assert len(initial) == 1 and initial[0]["legal"]
    assert initial[0]["raw_face"] == cycle(map(tuple, FIRST_B[1]))
    replay.step(FIRST_B)
    following = global_corner_faces(replay)
    legal, = [face for face in following if face["legal"]]
    assert legal["raw_face"] == ((25, 3), (44, 3), (39, 2))
    replay.step(["mixed RIII", legal["raw_face"]])
    assert replay.level()["normalized_chart"] == replay.initial["normalized_chart"]
    return dict(restart=initial, after_forced_exterior_III=following,
                inverse_returns_full_signed_chart=True)


def metadata():
    for name, wanted in INPUTS.items():
        assert digest(BASE / name) == wanted, name
    return dict(task="SSR-E03aq", date="2026-11-30", timezone="America/New_York",
                intended_author="Edward B. Baker III", assistance="OpenAI Codex",
                requested_dispatch="gpt-6.2-sol/ultra", exact_serving_telemetry="unavailable",
                request_baseline="801ea1905e83", spherogram=version("spherogram"), snappy=version("snappy"),
                components=COMPONENTS, attaching_coefficients=ATTACHING,
                input_sha256=dict(INPUTS, request=digest(REQUEST)))


def control(move):
    replay = Replay()
    step, level = replay.step(move)
    check_flux(replay.initial, level, step["upper_circle_corner_event"])
    for record in (replay.initial, level):
        record["directed_puncture_positions"] = material_rows(record["marks"], "disk-1", "disk-6")
    return dict(move=move, step=step, level=level), replay.initial


def controls():
    result = metadata()
    a, initial = control(FIRST_A)
    b, again = control(FIRST_B)
    assert again == initial
    assert a["step"]["region"] == "interior"
    assert b["step"]["region"] == "side-adjacent exterior"
    assert a["step"]["upper_circle_corner_event"] is None
    assert b["step"]["upper_circle_corner_event"]["corner"] == 25
    assert [v["upper_height"] for v in b["step"]["upper_circle_corner_event"]["branches"]] == ["under", "under"]
    return dict(result, restart=initial, arm_a_pentagon_birth=a, arm_b_exterior_triangle=b)


def compare_control(independent, produced):
    certificate = produced["certificate"]
    assert certificate["moves"] == [independent["move"]]
    initial, endpoint = certificate["levels"]
    compare_level(initial, independent["restart"])
    compare_level(endpoint, independent["level"])
    compare_step(certificate["replay_steps"][0], independent["step"])


def compare_step(produced, independent):
    participating = sorted({abs(row["signed_component"]) - 1 for row in produced["strands"]})
    PRIOR["check_move"](independent, dict(produced, participating_slots=participating))
    if "affine_birth_sites" in produced:
        for slots in ("raw", "normalized"):
            birth_sites = produced["affine_birth_sites"][slots]
            for row, path in zip(birth_sites, independent["strand_paths"], strict=True):
                dart, mate = (f"{key}_{slots}" for key in ("dart", "mate"))
                assert row["before_ordered_edge"] == [list(path["before"][dart]), list(path["before"][mate])]
                assert row["after_ordered_subedges"] == [[list(e[dart]), list(e[mate])] for e in path["after"]]
                cuts = [Fraction(*f) for f in row["birth_sites_from_ordered_dart"]]
                assert cuts == list(map(Fraction, path["cuts"]))
                assert [Fraction(*f) for f in row["birth_sites_from_mate_in_reverse_order"]] == [
                    1 - f for f in cuts[::-1]]
    event = independent["upper_circle_corner_event"]
    if event is None:
        assert produced.get("gamma_corner_event") is None
    else:
        contacts = [dict(pure_component=f'I{row["pure_component"]}',
                         raw_pure_corner_slot=row["raw_corner_dart"][1], gamma_height=row["upper_height"])
                    for row in event["branches"]]
        assert produced["gamma_corner_event"]["corner"] == event["corner"]
        assert sorted(produced["gamma_corner_event"]["contacts"], key=lambda r: r["raw_pure_corner_slot"]) == contacts


def compare_level(produced, independent):
    PRIOR["check_level"](independent, produced, independent["saved_pure_move"], independent.get("support"))
    assert produced["pure_projection"].get("component_map", [[0, 1], [1, 1]]) == [[0, 1], [1, 1]]
    if "side_signed_counts" in produced:
        rotations = dict(independent["raw_to_normalized_slot_rotations"])
        for actual, wanted in zip(produced["side_signed_counts"], independent["side_counts"], strict=True):
            columns = wanted["signed_upper_height_columns"]
            assert actual["signed_by_gamma_height"] == dict(over=columns["under"], under=columns["over"])
            assert actual["signed_gamma_sum"] == sum(columns.values())
            assert actual["unsigned_intervening_crossings"] == wanted["unsigned_intervening"]
            assert actual["gamma_visits"] == [
                dict(raw_pure_visit=list(rename(row["normalized_visit"], rotations, True)),
                     normalized_pure_visit=row["normalized_visit"], crossing_sign=row["sign"],
                     gamma_height="over" if row["pure_height"] == "under" else "under")
                for row in wanted["visits"] if row["spectator_component"] == 3]
    if "next_pure_support" in produced:
        support = produced["next_pure_support"]
        reconstructed = independent["next_pure_support"]
        assert support["executed"] is False
        assert support["saved_pure_move"] == reconstructed["pure_move"]
        PRIOR["check_level"](independent, dict(produced, **support), independent["saved_pure_move"], reconstructed)


def compare_marked(independent, transport):
    by_name = {row["mark"]: row for row in transport["marks"]}
    assert len(by_name) == len(independent["marks"])
    for row in independent["marks"]:
        for key, value in row.items():
            assert by_name[row["mark"]][key] == value, row["mark"]
    assert independent["cyclic_orders"] == transport["cyclic_orders"]
    for a, b in zip(independent["ordered_open_intervals"], transport["ordered_open_intervals"], strict=True):
        assert a == {key: b[key] for key in a}


def marked_agreement():
    geometry, controls_path = (HERE / f"{name}.json" for name in ("receipt", "controls"))
    material = BASE / "row1_move9_corner_marks"
    independent, frozen = read(geometry), read(controls_path)
    levels = {arm: independent[arm]["levels"] for arm in ("arm_a", "arm_b")}
    levels.update(control_a=[frozen["restart"], frozen["arm_a_pentagon_birth"]["level"]],
                  first_b=[frozen["restart"], frozen["arm_b_exterior_triangle"]["level"]])
    summary = {}
    for name, charts in levels.items():
        path = material / f"{name}.json"
        for chart, marked in zip(charts, read(path)["levels"], strict=True):
            compare_marked(chart, marked)
        summary[name] = dict(levels=len(charts), marks_per_level=21, exact_directed_mark_agreement=True,
                             cyclic_orders_agree=True, ordered_disk_intervals_agree=True)
    paths = [geometry, controls_path] + [material / f"{name}.json" for name in levels]
    return dict(task="SSR-E03aq", input_sha256={str(p.relative_to(BASE)): digest(p) for p in paths},
                marked_comparisons=summary)


def check_arm_a(events):
    changed_columns = set()
    vertex = None
    for event, deltas in events:
        corner = event["corner"]
        assert corner in (25, 35)
        assert corner == vertex or vertex is None
        vertex = corner
        i1_height, = (r["upper_height"] for r in event["branches"] if r["pure_component"] == 1)
        assert i1_height == ("over" if corner == 25 else "under")
        assert sorted(deltas) == [-1, 0]
        decreased = deltas.index(-1)
        assert decreased not in changed_columns
        changed_columns.add(decreased)


def word_replay(path, arm):
    produced = read(path)
    certificate = produced["certificate"]
    assert produced["ordered_components"] == COMPONENTS
    assert produced["attaching_coefficients"] == ATTACHING
    assert certificate["component_map"] == [[i, 1] for i in range(4)]
    moves = certificate["moves"]
    assert 1 <= len(moves) <= 10
    assert sum(kind == "inverse mixed RII" for kind, _ in moves) <= 1
    assert (moves[-1][0] == "pure RIII") == produced["success"]
    if arm == "a":
        assert moves[0][0] == "inverse mixed RII"
    else:
        assert moves[0][0] == FIRST_B[0]
        assert cycle(map(tuple, moves[0][1])) == cycle(map(tuple, FIRST_B[1]))

    replay = Replay()
    levels = [replay.initial]
    steps, events = [], []
    feet = [PRIOR["foot_report"](replay.link, replay.mapping(), replay.offsets, replay.marks, replay.saved)]
    for index, move in enumerate(moves):
        assert move[0] != "pure RIII" or index == len(moves) - 1
        step, level = replay.step(move)
        event = step["upper_circle_corner_event"]
        prior = levels[-1]
        check_flux(prior, level, event)
        if event is not None:
            change = tuple(new - old for old, new in zip(replay.middle_columns(prior), replay.middle_columns(level),
                                                         strict=True))
            event["middle_column_changes"] = change
            events.append((event, change))
        if arm == "b" and index == 1:
            assert level["normalized_chart"] != replay.initial["normalized_chart"]
        levels.append(level)
        steps.append(step)
        feet.append(PRIOR["foot_report"](replay.link, replay.mapping(), replay.offsets, replay.marks, replay.saved))
        assert feet[-1] == feet[0]

    if arm == "a":
        assert len(events) <= 2
        check_arm_a(events)
        if produced["success"]:
            assert len(events) == 2
    else:
        assert len(events) <= 5
        if produced["success"]:
            assert len(events) >= 3
            if len(events) == 3:
                assert {event["corner"] for event, _ in events} == {0, 25, 35}

    for checked, expected in zip(levels, certificate["levels"], strict=True):
        compare_level(expected, checked)
    for checked, expected in zip(steps, certificate["replay_steps"], strict=True):
        compare_step(expected, checked)
    endpoint = levels[-1]
    compare_chart(replay.link, certificate["endpoint"], replay.offsets)
    compare_chart(replay.link, certificate["endpoint_normalized"], {})
    assert certificate["stage_to_endpoint_chart"] == endpoint["stage_to_raw_chart"]
    return dict(success=produced["success"], exact_production_chart_agreement=True,
                moves=moves, levels=levels, steps=steps,
                feet_at_each_level_identical=True, foot_paths=feet[0])


def prior_flux():
    saved = read(BASE / "row1_move9_check/receipt.json")["levels"]
    replay = Replay()
    results = []
    for level in saved:
        replay.link = reader.diagram(level["normalized_chart"])
        replay.offsets = dict(level["raw_to_normalized_slot_rotations"])
        sides, _, _, _ = replay.region(replay.mapping())
        arrows = arrow_map(replay.link)
        counts = side_counts(sides, replay.pure_labels, arrows, edge_map(replay.link), crossing_signs(replay.link))
        results.append(flux(sides, counts, arrows))
    return results


def endpoint_difference(a, b):
    ends = [a["levels"][-1], b["levels"][-1]]
    assert ends[0]["saved_pure_move"] == ends[1]["saved_pure_move"] == 9
    for key in ("stage_to_normalized_chart", "stage_to_raw_chart", "raw_to_normalized_slot_rotations",
                "ordered_pure_arrows", "ordered_open_intervals", "cyclic_orders", "signed_invariants"):
        assert ends[0][key] == ends[1][key]
    links = [reader.diagram(row["normalized_chart"]) for row in ends]
    adjacencies = [{(d, mate) for d, mate in edge_map(link).items() if d < mate} for link in links]
    assert crossing_signs(links[0]) == crossing_signs(links[1])
    unshared_edges = {}
    for arm, end, unique in zip(("a", "b"), ends, (adjacencies[0] - adjacencies[1],
                                                   adjacencies[1] - adjacencies[0]), strict=True):
        offsets = dict(end["raw_to_normalized_slot_rotations"])
        unshared_edges[arm] = [dict(normalized=(d, mate), raw=(rename(d, offsets, True),
                                                             rename(mate, offsets, True)))
                               for d, mate in sorted(unique)]
    changes = {u["mark"]: {"a": u, "b": v}
               for u, v in zip(ends[0]["marks"], ends[1]["marks"], strict=True) if u != v}
    assert set(changes) == {"disk-1"}
    return dict(agrees_in_pure_map=True, agrees_in_labeled_full_chart=not bool(unshared_edges["a"]),
                unshared_edges=unshared_edges, agreeing_mark_rows=21 - len(changes),
                different_mark_rows=changes)


def full_replay(frozen):
    controls_path = HERE / "controls.json"
    assert json.loads(json.dumps(frozen)) == read(controls_path), "first-move receipt differs from independently frozen controls"
    a_control, a_word, b_word = (PRODUCER / f"{name}.json" for name in ("control_a", "arm_a", "arm_b"))
    compare_control(dict(frozen["arm_a_pentagon_birth"], restart=frozen["restart"]), read(a_control))
    a = word_replay(a_word, "a")
    b = word_replay(b_word, "b")
    assert b["levels"][0]["normalized_chart"] == frozen["restart"]["normalized_chart"]
    assert b["levels"][1]["normalized_chart"] == frozen["arm_b_exterior_triangle"]["level"]["normalized_chart"]
    assert b["levels"][1]["marks"] == frozen["arm_b_exterior_triangle"]["level"]["marks"]
    result = {key: value for key, value in frozen.items()
              if key not in ("restart", "arm_a_pentagon_birth", "arm_b_exterior_triangle")}
    result["input_sha256"].update({str(path.relative_to(BASE)): digest(path)
                                  for path in (controls_path, a_control, a_word, b_word)})
    return dict(result, prior_prefix_flux=prior_flux(), global_corner_face_controls=shortest_word_controls(),
                exact_first_control_chart_agreement=True, arm_a=a, arm_b=b,
                endpoint_comparison=endpoint_difference(a, b))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--first-only", action="store_true")
    mode.add_argument("--compare-marks", action="store_true")
    args = parser.parse_args()
    if args.compare_marks:
        result = marked_agreement()
    else:
        independent = controls()
        result = independent if args.first_only else full_replay(independent)
    print(json.dumps(result, indent=1))
