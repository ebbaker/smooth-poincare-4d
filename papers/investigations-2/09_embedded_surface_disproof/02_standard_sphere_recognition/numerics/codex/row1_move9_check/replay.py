"""Replay the SSR-E03al word with Spherogram from the frozen move-8 endpoint."""

import argparse
from fractions import Fraction
from importlib.metadata import version
import json
from pathlib import Path
import runpy

from spherogram.links import simplify


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
CASE = BASE.parents[2]
REQUEST = CASE / "research-progress/handoffs/REQUEST_SSR_E03_MOVE9_20261130.md"
WORD = BASE / "row1_move9_faces/word.json"
INPUTS = {
    "row1_move8_faces/word.json": "7d61476164d41b93a281d75dc19db1744617da44b174050d9e9e418c3ea12580",
    "row1_move8_check/receipt.json": "67797d4319d76d9b9fe89fdf0345e0676b22867b0c466e5bee0efb7d204f4fea",
    "row1_move8_marks/receipt.json": "46607669aeefaa6e7e918b55145b58de7b75940614e8fefe894d6fc8d1cfc7cd",
    "row1_movie/stage_1.json": "af35b3abf265d7931dd1b65b21033444e5a32b6dadfd0fbb295d71b5005b726f",
    "row1_movie/stage_2.json": "dccdff45f69396cf5ff58a24ecf2fc833f83b72af1302b88afe95c354c697a9f",
    "row1_move5_feet/receipt.json": "bfab4a753c0f9e07f18ed24b48f98560eb64552311fa7211461ebeb6eae96f0d",
}
PRIOR = runpy.run_path(str(BASE / "row1_move8_check/replay.py"))
MOVES = PRIOR["PRIOR"]["PRIOR"]
reader, movie = PRIOR["reader"], PRIOR["movie"]
rename, update_offsets = PRIOR["rename"], PRIOR["update_offsets"]
arrow_map, edge_map, label = PRIOR["arrow_map"], PRIOR["edge_map"], PRIOR["label"]
cycle, shift, read, digest = (PRIOR[k] for k in ("cycle", "shift", "read", "digest"))
compare_chart, invariants = PRIOR["compare_chart"], PRIOR["invariants"]
mapped_projection, triangle_region = PRIOR["mapped_projection"], PRIOR["triangle_region"]
central_chains, trace_strands = PRIOR["central_chains"], PRIOR["trace_strands"]
FIRST = [(25, 1), (44, 1), (39, 0)]
COMPONENTS, ATTACHING = PRIOR["COMPONENTS"], PRIOR["ATTACHING"]


def material_data(link, offsets, marks, sources, signs):
    rows = PRIOR["mark_rows"](link, offsets, marks, sources)
    edges, arrows = edge_map(link), arrow_map(link)
    forward = {name: (d, t) if arrows[d] < 0 else (edges[d], 1 - t)
               for name, (d, t) in marks.items()}
    orders = {}
    for name, component in zip(COMPONENTS, link.link_components, strict=True):
        indices = {label(c.rotate(2)): i for i, c in enumerate(component)}
        groups = {}
        for mark, (dart, fraction) in forward.items():
            if dart in indices:
                groups.setdefault(indices[dart] + fraction, []).append(mark)
        order = [groups[i] for i in sorted(groups)]
        orders[name] = min(order[i:] + order[:i] for i in range(len(order)))
    assert len(forward) == 21 and len(set(forward.values())) == 19
    expected = [("Rminus", "disk-2"), ("Pminus", "disk-5")]
    assert all(forward[a] == forward[b] for a, b in expected)
    intervals = PRIOR["PRIOR"]["oriented_intervals"](link, marks, signs)
    assert [row["ordered_marks"] for row in intervals] == [["disk-2", "disk-3"], ["disk-4", "disk-1"]]
    assert [row["signs"] for row in intervals] == [[-1, 1], [1, -1]]
    return dict(marks=rows, ordered_open_intervals=intervals, cyclic_orders=orders)


def move_triangle(link, offsets, marks, face):
    edges, arrows = edge_map(link), arrow_map(link)
    before = central_chains(face, edges, offsets, arrows)
    corners = {d.crossing.label for d in face}
    _, rotations = MOVES["triangle"](link, face, [])
    new_offsets = update_offsets(offsets, rotations)
    marks = PRIOR["PRIOR"]["transport_through_stubs"](link, edges, arrows, face, offsets, new_offsets, marks)
    return new_offsets, marks, trace_strands(link, before, corners, new_offsets)


def support(link, stage, mapping, offsets, rows):
    sides, _, interior, exterior = triangle_region(link, stage, mapping)
    result = PRIOR["PRIOR"]["support_report"](link, sides, interior, exterior, offsets, stage["move"])
    edges = edge_map(link)
    boundary = {label(d) for side in sides for a in side for d in (a, a.opposite())}
    inside = {d for face in interior for d in face}
    involved = {d[0] for d in inside}
    hits = {}
    for row in rows:
        d = row["dart_normalized"]
        mate = edges[d]
        if d in boundary:
            region = "boundary"
        elif d in inside and mate in inside:
            region = "interior"
        elif d[0] in involved or mate[0] in involved:
            region = "incident exterior"
        else:
            continue
        hits[row["mark"]] = dict(row, region=region)
    return dict(result, marks_at_support=hits)


def record_level(link, offsets, mapping, saved, expected, marks, sources, signs):
    material = material_data(link, offsets, marks, sources, signs)
    return PRIOR["record_level"](link, offsets, mapping, saved, expected, material)


def replay_first():
    for path, expected in INPUTS.items():
        assert digest(BASE / path) == expected, path
    initial = read(BASE / "row1_move8_check/receipt.json")["levels"][-1]
    initial_raw = read(BASE / "row1_move8_faces/word.json")["certificate"]["levels"][-1]
    material = read(BASE / "row1_move8_marks/receipt.json")["levels"][-1]
    stages = read(BASE / "row1_movie/stage_1.json")["search"]["moves"]
    link = reader.diagram(initial["normalized_chart"])
    offsets = dict(initial["raw_to_normalized_slot_rotations"])
    compare_chart(link, initial_raw["endpoint_raw"], offsets)
    compare_chart(link, initial_raw["endpoint_normalized"], {})
    expected = invariants(link)
    assert expected == initial["signed_invariants"] == initial_raw["signed_data"]
    assert initial_raw["attaching_coefficients"] == ATTACHING and len(stages) == 17
    pure8, pure9 = (reader.diagram(stages[i]["diagram"]) for i in (7, 8))
    initial_map = reader.match(reader.retain(link, [0, 1]), pure8)
    pure_to_raw = {d.label: (c.label, (r - offsets[c.label]) % 4)
                   for c, (d, r) in initial_map.items()}
    mapping = mapped_projection(link, pure8, pure_to_raw, offsets)
    sources = material["marks"]
    marks = {r["mark"]: (tuple(r["dart_normalized"]), Fraction(*r["fraction_from_dart_to_mate"]))
             for r in sources}
    signs = {r["mark"]: r["intersection_sign"] for r in sources if r["kind"] == "puncture"}
    initial_level = record_level(link, offsets, mapping, 8, expected, marks, sources, signs)
    assert json.loads(json.dumps(initial_level["marks"])) == sources
    assert initial_level["cyclic_orders"] == material["cyclic_orders"]
    initial_support = support(link, stages[8], mapping, offsets, initial_level["marks"])
    assert initial_support["side_lengths"] == [1, 4, 2]
    _, _, interior, exterior = triangle_region(link, stages[8], mapping)
    normal = cycle(rename(d, offsets) for d in FIRST)
    assert normal not in interior and normal in exterior
    choices = {cycle(map(label, f)): f for f in simplify.possible_type_III_moves(link)}
    face = choices[normal]
    slots = sorted({abs(arrow_map(link)[label(d)]) - 1 for d in face})
    assert any(slot >= 2 for slot in slots)
    crossings_before = {c.label: c.sign for c in link.crossings}
    offsets, marks, strands = move_triangle(link, offsets, marks, face)
    assert {c.label: c.sign for c in link.crossings} == crossings_before
    mapping = mapped_projection(link, pure8, pure_to_raw, offsets)
    first_level = record_level(link, offsets, mapping, 8, expected, marks, sources, signs)
    assert initial_level["crossings"] == first_level["crossings"] == 52
    after_first = support(link, stages[8], mapping, offsets, first_level["marks"])
    changed = {a["mark"]: dict(before=a, after=b)
               for a, b in zip(initial_level["marks"], first_level["marks"], strict=True) if a != b}
    first_move = dict(kind="mixed RIII", raw_support=FIRST, normalized_support=normal,
                      region="side-adjacent exterior", participating_slots=slots,
                      crossing_signs_before=sorted((c, crossings_before[c]) for c, _ in FIRST),
                      strand_paths=strands, changed_marks=changed,
                      support_before=initial_support, support_after=after_first)
    result = dict(task="SSR-E03al", date="2026-11-30", timezone="America/New_York",
                  intended_author="Edward B. Baker III", assistance="OpenAI Codex",
                  requested_dispatch="gpt-6.2-sol/ultra", exact_serving_telemetry="unavailable",
                  request_baseline="2fe7e3148bd4", spherogram=version("spherogram"),
                  snappy=version("snappy"), components=COMPONENTS, attaching_coefficients=ATTACHING,
                  input_sha256=dict(INPUTS, request=digest(REQUEST)),
                  moves=[first_move], levels=[initial_level, first_level])
    return result, (link, offsets, marks, stages, pure8, pure9, pure_to_raw, expected, sources, signs)


def move_birth(link, offsets, marks, ports, new_labels):
    edges_before = edge_map(link)
    arrows_before = arrow_map(link)
    anchors = MOVES["anchors"](link, set())
    old_ports = [label(port) for port in ports]
    assert len(new_labels) == len(set(new_labels)) == 2
    assert not set(new_labels) & set(reader.labels(link))
    assert old_ports[1] not in (old_ports[0], edges_before[old_ports[0]])
    simplify.reverse_type_II(link, *ports, *new_labels, rebuild=False)
    rotations = MOVES["reorient"](link, anchors)
    new_offsets = update_offsets(offsets | dict.fromkeys(new_labels, 0), rotations)
    edges, arrows = edge_map(link), arrow_map(link)
    assert all(arrows[shift(d, rotations)] == signed for d, signed in arrows_before.items())
    placed = {name: (shift(d, rotations), t) for name, (d, t) in marks.items()}
    paths = []
    for d in old_ports:
        mate = edges_before[d]
        on_edge = [(name, old_d, t if old_d == d else 1 - t)
                   for name, (old_d, t) in marks.items() if old_d in (d, mate)]
        last = max((t for _, _, t in on_edge), default=Fraction(0))
        cuts = [last + (1 - last) / 2, last + 3 * (1 - last) / 4]
        start = shift(d, rotations)
        chain = [start]
        for _ in new_labels:
            chain.append(PRIOR["across_crossing"](edges[chain[-1]]))
        assert edges[chain[-1]] == shift(mate, rotations)
        assert all(arrows[dart] == arrows_before[d] for dart in chain)
        for name, old_d, t in on_edge:
            fraction = t / cuts[0]
            placed[name] = ((start, fraction) if old_d == d else (edges[start], 1 - fraction))
        paths.append(dict(before=PRIOR["edge_row"](d, edges_before, offsets, arrows_before),
                          after=[PRIOR["edge_row"](dart, edges, new_offsets, arrows)
                                 for dart in chain], cuts=list(map(str, cuts))))
    new_signs = [reader.labels(link)[c].sign for c in new_labels]
    assert sorted(new_signs) == [-1, 1]
    return new_offsets, placed, paths


def check_level(level, produced, expected_saved, region):
    link = reader.diagram(level["normalized_chart"])
    compare_chart(link, produced["endpoint_raw"], dict(level["raw_to_normalized_slot_rotations"]))
    compare_chart(link, produced["endpoint_normalized"], {})
    assert (produced["crossings"], produced["faces"]) == (level["crossings"], level["plane_faces"])
    assert produced["signed_data"] == level["signed_invariants"]
    assert produced["attaching_coefficients"] == level["attaching_coefficients"]
    pure = produced["pure_projection"]
    assert pure["saved_chart"] == f"row1_movie/stage_1.json:search.moves[{expected_saved - 1}].diagram"
    for key in ("stage_to_normalized_chart", "stage_to_raw_chart"):
        assert pure[key] == level[key]
    assert pure["checked_darts"] == level["checked_pure_darts"]
    if region is None:
        return
    assert produced["side_lengths"] == region["side_lengths"]
    for names in ("raw", "normalized"):
        assert produced[f"side_edges_{names}"] == [
            [[list(row[names]), list(row[f"mate_{names}"])] for row in side]
            for side in region["side_subedges"]]
        assert sorted(cycle(map(tuple, face)) for face in produced[f"interior_faces_{names}"]) == sorted(
            cycle(map(tuple, face)) for face in region[f"{names}_interior_faces"])
        assert sorted(cycle(map(tuple, face)) for face in produced[f"exterior_faces_{names}"]) == sorted(
            cycle(map(tuple, face)) for face in region[f"{names}_side_neighbor_faces"])


def foot_report(link, mapping, offsets, marks, saved):
    expected = read(BASE / "row1_move5_feet/receipt.json")["inverse_levels_17_through_5"][str(saved)]
    records = []
    for i, foot in enumerate(expected, start=1):
        start, end = (MOVES["lift_dart"](foot[key], link, mapping) for key in ("dart", "mate"))
        route = MOVES["joint_side"](start, mapping)
        assert route[-1].opposite() == end
        dart, fraction = marks[f"foot-{i}"]
        subedges = list(map(label, route))
        assert dart in subedges
        lengths = [Fraction(1)] if i == 1 else [Fraction(1, 3), Fraction(1, 2), Fraction(1, 6)]
        j = subedges.index(dart)
        assert len(lengths) == len(subedges)
        pure_fraction = sum(lengths[:j]) + lengths[j] * fraction
        assert pure_fraction == Fraction(foot["normalized_subedge_position"])
        records.append(dict(pure_edge=[foot["dart"], foot["mate"]],
                            reference_pure_fraction=foot["normalized_subedge_position"],
                            marked_segment_index=j,
                            material_subedge_lengths=list(map(str, lengths)),
                            reconstructed_pure_fraction=str(pure_fraction),
                            marked_subedge_fraction=str(fraction),
                            joint_subedges=MOVES["signed_side"](route, arrow_map(link), offsets)))
    return records


def compare_strands(independent, producing_paths):
    for name in ("raw", "normalized"):
        for when in ("before", "after"):
            key = f"path_{when}_{name}"
            if key not in producing_paths:
                continue
            rows = independent[when]
            assert producing_paths[key] == [[list(row[f"dart_{name}"]), list(row[f"mate_{name}"])]
                                             for row in rows]
            if f"heights_{when}" in producing_paths:
                assert producing_paths[f"heights_{when}"] == [
                    "over" if row["mate_normalized"][1] % 2 else "under" for row in rows[:-1]]


def check_move(step, produced):
    assert produced["kind"] == step["kind"]
    assert cycle(map(tuple, produced["support_face_raw"])) == cycle(step["raw_support"])
    assert cycle(map(tuple, produced["support_face_normalized"])) == cycle(step["normalized_support"])
    assert produced["support_is_interior"] == (step["region"] == "interior")
    assert produced["participating_slots"] == step["participating_slots"]
    for k in ("crossing_signs_before", "crossing_signs_after"):
        if k in step:
            assert sorted(map(tuple, produced[k])) == step[k]
    assert len(step["strand_paths"]) == len(produced["strands"])
    for paths in step["strand_paths"]:
        independent = dict(paths)
        if isinstance(independent["before"], dict):
            independent["before"] = [independent["before"]]
        start = independent["before"][0]
        match, = [s for s in produced["strands"] if s["path_before_raw"][0][0] == list(start["dart_raw"])]
        assert match["signed_component"] == start["signed_component"]
        compare_strands(independent, match)


def inspect_next(link, stage, mapping, offsets, rows):
    report = support(link, stage, mapping, offsets, rows)
    sides, faces, interior, _ = triangle_region(link, stage, mapping)
    assert report["side_lengths"] == list(map(len, sides))
    eligible = {cycle(map(label, f)) for f in simplify.possible_type_III_moves(link)}
    edges = edge_map(link)
    small = []
    for key in sorted(interior):
        if len(key) not in (2, 3):
            continue
        face = faces[key]
        row = dict(raw_face=cycle(rename(d, offsets, True) for d in key),
                   normalized_face=key,
                   crossing_signs=[d.crossing.sign for d in face],
                   directed_heights=[PRIOR["height_row"](d) for d in face])
        if len(key) == 2:
            row["eligible"] = (len({d.crossing.label for d in face}) == 2
                               and sorted(row["crossing_signs"]) == [-1, 1]
                               and sorted(row["directed_heights"]) == [["over", "over"], ["under", "under"]])
        else:
            row["eligible"] = key in eligible
        row["incident_marks"] = [r["mark"] for r in rows
                                 if r["dart_normalized"] in key or edges[r["dart_normalized"]] in key]
        small.append(row)
    report["small_interior_faces"] = small
    return report


def replay_word(result, state, word_path):
    link, offsets, marks, stages, pure8, pure9, pure_to_raw, expected, sources, signs = state
    proposed = read(word_path)
    cert = proposed["certificate"]
    moves = cert["moves"]
    assert proposed["ordered_components"] == COMPONENTS
    assert proposed["attaching_coefficients"] == ATTACHING
    assert cert["component_map"] == [[i, 1] for i in range(4)]
    assert 1 <= len(moves) <= 24 and len(cert["levels"]) == len(moves) + 1
    assert sum(k == "inverse mixed RII" for k, _ in moves) <= 4
    assert len(cert["replay_steps"]) == len(moves)
    assert moves[0][0] == "mixed RIII" and cycle(map(tuple, moves[0][1])) == cycle(FIRST)
    regions = [result["moves"][0]["support_before"], result["moves"][0]["support_after"]]
    for level, produced, region in zip(result["levels"], cert["levels"][:2], regions, strict=True):
        check_level(level, produced, 8, region)
    check_move(result["moves"][0], cert["replay_steps"][0])
    mapping = mapped_projection(link, pure8, pure_to_raw, offsets)
    first_feet = foot_report(link, mapping, offsets, marks, 8)
    pure = False

    for i, (kind, raw) in enumerate(moves[1:], start=1):
        sides, faces, interior, exterior = triangle_region(link, stages[8], mapping)
        heights_eligible = {cycle(map(label, f)): f for f in simplify.possible_type_III_moves(link)}
        normal = cycle(rename(tuple(d), offsets) for d in (raw["face"] if isinstance(raw, dict) else raw))
        assert normal in interior | exterior
        region = "interior" if normal in interior else "side-adjacent exterior"
        old_signs = {c.label: c.sign for c in link.crossings}
        arrows = arrow_map(link)
        pure = kind == "pure RIII"
        deleted, inserted = set(), set()
        face, corners = faces[normal], {c for c, _ in normal}
        if kind == "inverse mixed RII":
            ports_n = [rename(tuple(d), offsets) for d in raw["ports"]]
            by_address = {label(d): d for d in face}
            ports = [by_address[d] for d in ports_n]
            slots = {abs(arrows[d]) - 1 for d in ports_n}
            inserted = set(raw["new_labels"])
            offsets, marks, paths = move_birth(link, offsets, marks, ports, raw["new_labels"])
            support_crossings = inserted
        else:
            slots = {abs(arrows[label(d)]) - 1 for d in face}
            support_crossings = corners
            if kind == "mixed RII deletion":
                assert len(face) == 2 and len(corners) == 2
                assert sorted(old_signs[c] for c in corners) == [-1, 1]
                assert sorted(PRIOR["height_row"](d) for d in face) == [
                    ["over", "over"], ["under", "under"]]
                rotations, marks, old_paths = PRIOR["delete_bigon"](link, face, offsets, marks)
                offsets = update_offsets(offsets, rotations)
                paths = trace_strands(link, old_paths, set(), offsets)
                deleted = corners
            else:
                assert kind in ("mixed RIII", "pure RIII")
                if pure:
                    assert i == len(moves) - 1 and proposed["success"]
                    assert all(len(s) == 1 for s in sides)
                    assert normal == cycle(label(s[0]) for s in sides)
                offsets, marks, paths = move_triangle(link, offsets, marks, heights_eligible[normal])
        assert (max(slots) < 2) == pure
        new_signs = {c.label: c.sign for c in link.crossings}
        assert new_signs.keys() == (old_signs.keys() - deleted) | inserted
        assert all(old_signs[c] == new_signs[c] for c in old_signs.keys() - deleted)
        if i == 1:
            assert edge_map(link) != edge_map(reader.diagram(result["levels"][0]["normalized_chart"]))
        saved = 9 if pure else 8
        mapping = mapped_projection(link, pure9 if pure else pure8, pure_to_raw, offsets)
        level = record_level(link, offsets, mapping, saved, expected, marks, sources, signs)
        assert level["cyclic_orders"] == result["levels"][0]["cyclic_orders"]
        step = dict(kind=kind, raw_support=cycle(map(tuple, raw["face"] if isinstance(raw, dict) else raw)),
                    normalized_support=normal, region=region, participating_slots=sorted(slots),
                    crossing_signs_before=sorted((c, old_signs[c]) for c in support_crossings if c in old_signs),
                    crossing_signs_after=sorted((c, new_signs[c]) for c in support_crossings if c in new_signs),
                    strand_paths=paths)
        if not pure:
            region_after = support(link, stages[8], mapping, offsets, level["marks"])
            assert foot_report(link, mapping, offsets, marks, saved) == first_feet
        else:
            region_after = None
        check_level(level, cert["levels"][i + 1], saved, region_after)
        check_move(step, cert["replay_steps"][i])
        result["levels"].append(level)
        result["moves"].append(step)
    assert bool(proposed["success"]) == pure
    compare_chart(link, cert["endpoint"], offsets)
    compare_chart(link, cert["endpoint_normalized"], {})
    assert cert["stage_to_endpoint_chart"] == result["levels"][-1]["stage_to_raw_chart"]
    result["input_sha256"][str(word_path.resolve().relative_to(BASE))] = digest(word_path)
    result["exact_production_chart_agreement"] = True
    result["literal_pure_move9_replayed"] = pure
    result["endpoint_support"] = inspect_next(link, stages[9 if pure else 8], mapping, offsets,
                                             result["levels"][-1]["marks"])
    result["initial_after_first_foot_paths"] = first_feet
    result["endpoint_foot_paths"] = foot_report(link, mapping, offsets, marks, 9 if pure else 8)
    return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--first-only", action="store_true")
    parser.add_argument("--word", type=Path, default=WORD)
    args = parser.parse_args()
    result, state = replay_first()
    if not args.first_only:
        replay_word(result, state, args.word)
    print(json.dumps(result, indent=1))
