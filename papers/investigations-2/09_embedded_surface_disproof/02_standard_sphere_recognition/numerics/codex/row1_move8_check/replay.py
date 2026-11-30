"""Independently execute the frozen SSR-E03ai word with Spherogram."""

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
REQUEST = CASE / "research-progress/handoffs/REQUEST_SSR_E03_MOVE8_20261130.md"
SOURCE = BASE / "row1_move7_faces/word.json"
MARKS = BASE / "row1_move7_marks/receipt.json"
INDEPENDENT = BASE / "row1_move7_check/receipt.json"
STAGE = BASE / "row1_movie/stage_1.json"
CAPS = BASE / "row1_movie/stage_2.json"
FEET = BASE / "row1_move5_feet/receipt.json"
WORD = BASE / "row1_move8_faces/word.json"
EXPECTED_HASHES = (
    (SOURCE, "33e6c22278ff61d2e0c6dfc5d59d3223bd1151485f1336be49128dd4c3b4938e"),
    (MARKS, "3836ecd7ab5b290046cf31f0dc72fa414f4f110c7b15c0678ce2e8737dbbdfd3"),
    (INDEPENDENT, "dcc7fb21cdc873242b92b4dbdf2c6a7c424153d342c4f4b025cf120f7f4ca682"),
    (STAGE, "af35b3abf265d7931dd1b65b21033444e5a32b6dadfd0fbb295d71b5005b726f"),
    (CAPS, "dccdff45f69396cf5ff58a24ecf2fc833f83b72af1302b88afe95c354c697a9f"),
    (FEET, "bfab4a753c0f9e07f18ed24b48f98560eb64552311fa7211461ebeb6eae96f0d"),
)
PRIOR = runpy.run_path(str(BASE / "row1_move7_check/replay.py"))
reader, movie = PRIOR["reader"], PRIOR["movie"]
read, digest = PRIOR["read"], PRIOR["digest"]
arrow_map, edge_map, label = PRIOR["arrow_map"], PRIOR["edge_map"], PRIOR["label"]
cycle, shift = PRIOR["cycle"], PRIOR["shift"]
compare_chart, invariants = PRIOR["compare_chart"], PRIOR["invariants"]
anchors, reorient = PRIOR["PRIOR"]["anchors"], PRIOR["PRIOR"]["reorient"]
mapped_projection, triangle_region = PRIOR["mapped_projection"], PRIOR["triangle_region"]
COMPONENTS, ATTACHING = PRIOR["COMPONENTS"], PRIOR["ATTACHING"]

BIGON = [(8, 3), (50, 0)]
OTHER_FACE = [(8, 0), (29, 3), (35, 2), (13, 3), (50, 3)]
TRIANGLE = [(29, 3), (35, 2), (13, 3)]
BIGON_MARKS = ("disk-3", "disk-6")


def rename(dart, offsets, norm_to_raw=False):
    crossing, slot = dart
    rotation = offsets[crossing]
    return crossing, (slot + (-rotation if norm_to_raw else rotation)) % 4


def edge_row(dart, edges, offsets, arrows):
    mate = edges[dart]
    assert arrows[dart] == -arrows[mate]
    return dict(dart_normalized=dart, mate_normalized=mate,
                dart_raw=rename(dart, offsets, True), mate_raw=rename(mate, offsets, True),
                signed_component=arrows[dart])


def mark_rows(link, offsets, marks, input_rows):
    edges, arrows = edge_map(link), arrow_map(link)
    rows = []
    for source in input_rows:
        name = source["mark"]
        dart, fraction = marks[name]
        assert 0 < fraction < 1 and arrows[dart] == source["signed_component"]
        rows.append(dict(source, **edge_row(dart, edges, offsets, arrows),
                         fraction_from_dart_to_mate=[fraction.numerator, fraction.denominator]))
    return rows


def verify_material(link, level, offsets, marks, input_rows, signs, mapping, foot_trajectory):
    rows = mark_rows(link, offsets, marks, input_rows)
    assert len(rows) == 21
    edges, arrows = edge_map(link), arrow_map(link)
    coordinates = {name: (d, t) if arrows[d] < 0 else (edges[d], 1 - t)
                   for name, (d, t) in marks.items()}
    coincidences = [[a, b] for i, a in enumerate(marks) for b in list(marks)[i + 1:]
                    if coordinates[a] == coordinates[b]]
    assert sorted(coincidences) == [["Pminus", "disk-5"], ["Rminus", "disk-2"]], coincidences
    intervals = PRIOR["oriented_intervals"](link, marks, signs)
    assert [i["ordered_marks"] for i in intervals] == [["disk-2", "disk-3"], ["disk-4", "disk-1"]]
    assert [i["signs"] for i in intervals] == [[-1, 1], [1, -1]]
    for i, foot in enumerate(foot_trajectory[str(level)], start=1):
        first, last = (PRIOR["lift_dart"](foot[k], link, mapping) for k in ("dart", "mate"))
        side = PRIOR["joint_side"](first, mapping)
        assert side[-1].opposite() == last
        dart, fraction = marks[f"foot-{i}"]
        lengths = [Fraction(1)] if i == 1 else [Fraction(1, 3), Fraction(1, 2), Fraction(1, 6)]
        assert len(side) == len(lengths)
        index = list(map(label, side)).index(dart)
        assert sum(lengths[:index]) + fraction * lengths[index] == Fraction(foot["normalized_subedge_position"])
    cyclic_orders = {}
    for component, entry_cycle in zip(COMPONENTS, link.link_components, strict=True):
        by_point = {}
        for i, entry in enumerate(entry_cycle):
            start = label(entry.rotate(2))
            for name, (d, t) in coordinates.items():
                if d == start:
                    by_point.setdefault(i + t, []).append(name)
        order = [by_point[p] for p in sorted(by_point)]
        cyclic_orders[component] = min(order[i:] + order[:i] for i in range(len(order)))
    return dict(marks=rows, coincidences=coincidences, ordered_open_intervals=intervals,
                cyclic_orders=cyclic_orders)


def record_level(link, offsets, mapping, saved, expected, material):
    crossings = len(link.crossings)
    plane_faces = PRIOR["verify_planar"](link)
    assert plane_faces == crossings + 2
    assert invariants(link) == expected
    return dict(crossings=crossings, plane_faces=plane_faces,
                checked_darts=4 * crossings, signed_invariants=expected,
                attaching_coefficients=ATTACHING, saved_pure_move=saved,
                checked_pure_darts=4 * len(mapping),
                ordered_pure_arrows=[[0, 1], [1, 1]],
                stage_to_normalized_chart=sorted([d.label, c.label, -r % 4]
                                                 for c, (d, r) in mapping.items()),
                stage_to_raw_chart=sorted([d.label, c.label, (-r - offsets[c.label]) % 4]
                                          for c, (d, r) in mapping.items()),
                raw_to_normalized_slot_rotations=sorted(offsets.items()),
                normalized_chart=movie.diagram(link), **material)


def height_row(dart):
    return ["over" if d.strand_index % 2 else "under" for d in (dart, dart.opposite())]


def across_crossing(dart):
    c, slot = dart
    return c, (slot + 2) % 4


def central_chains(face, edges, offsets, arrows):
    chains = []
    for corner in face:
        dart = label(corner)
        end_stub = across_crossing(edges[dart])
        start = edges[across_crossing(dart)]
        chains.append([edge_row(d, edges, offsets, arrows) for d in (start, dart, end_stub)])
    return chains


def trace_strands(link, chains, corners, offsets):
    edges, arrows = edge_map(link), arrow_map(link)
    result = []
    for old_chain in chains:
        start = rename(old_chain[0]["dart_raw"], offsets)
        end = rename(old_chain[-1]["mate_raw"], offsets)
        dart = start
        trail = [edge_row(dart, edges, offsets, arrows)]
        while edges[dart][0] in corners:
            dart = across_crossing(edges[dart])
            trail.append(edge_row(dart, edges, offsets, arrows))
            assert len(trail) <= 3
        assert edges[dart] == end
        assert {row["signed_component"] for row in trail + old_chain} == {arrows[start]}
        result.append(dict(before=old_chain, after=trail))
    return result


def delete_bigon(link, face, offsets, marks):
    """Read and parameterize both oriented three-edge chains before deleting."""
    edges, arrows = edge_map(link), arrow_map(link)
    removed = {a.crossing.label for a in face}
    entries = anchors(link, removed)
    chains = central_chains(face, edges, offsets, arrows)
    moved, stitched = {}, {}
    for rows in chains:
        chain = [row["dart_normalized"] for row in rows]
        start, _, end_stub = chain
        assert start[0] not in removed and edges[end_stub][0] not in removed
        assert len({arrows[d] for d in chain}) == 1
        for i, d in enumerate(chain):
            moved[d] = (start, i)
            moved[edges[d]] = (edges[end_stub], 2 - i)
        stitched[start] = edges[end_stub]
        stitched[edges[end_stub]] = start
    assert len(moved) == 12
    taken, _ = simplify.reidemeister_I_and_II(link, face[0].crossing)
    assert {c.label for c in taken} == removed
    rotations = reorient(link, entries)
    actual = edge_map(link)
    expected = {shift(d, rotations): shift(stitched.get(d, e), rotations)
                for d, e in edges.items() if d[0] not in removed}
    assert actual == expected, "literal II kept all other edge incidences"
    new_arrows = arrow_map(link)
    assert all(new_arrows[shift(d, rotations)] == _arrow
               for d, _arrow in arrows.items() if d[0] not in removed)
    transported = {}
    for name, (dart, t) in marks.items():
        if dart in moved:
            start, index = moved[dart]
            transported[name] = shift(start, rotations), (index + t) / 3
        else:
            assert dart[0] not in removed
            transported[name] = shift(dart, rotations), t
    return rotations, transported, chains


def update_offsets(offsets, rotations):
    return {c: (offsets[c] + k) % 4 for c, k in rotations.items()}


def check_words(proposed, result):
    assert proposed["success"]
    assert proposed["ordered_components"] == COMPONENTS
    assert proposed["attaching_coefficients"] == ATTACHING
    cert = proposed["certificate"]
    assert cert["moves"] == [["mixed RII deletion", list(map(list, BIGON))],
                             ["pure RIII", [list(x) for x in TRIANGLE]]]
    assert len(cert["levels"]) == 3
    for level, new in zip(result["levels"], cert["levels"], strict=True):
        link = reader.diagram(level["normalized_chart"])
        offsets = dict(level["raw_to_normalized_slot_rotations"])
        compare_chart(link, new["endpoint_raw"], offsets)
        compare_chart(link, new["endpoint_normalized"], {})
        assert new["crossings"] == level["crossings"] and new["faces"] == level["plane_faces"]
        assert new["signed_data"] == level["signed_invariants"]
        assert new["attaching_coefficients"] == level["attaching_coefficients"]
        projection = new["pure_projection"]
        assert projection["stage_to_normalized_chart"] == level["stage_to_normalized_chart"]
        assert projection["stage_to_raw_chart"] == level["stage_to_raw_chart"]
        assert projection["checked_darts"] == level["checked_pure_darts"]
        assert projection["saved_chart"] == f"row1_movie/stage_1.json:search.moves[{level['saved_pure_move'] - 1}].diagram"
    for step, new in zip(result["moves"], cert["replay_steps"], strict=True):
        assert cycle(map(tuple, new["support_face_raw"])) == cycle(step["raw_support"])
        assert cycle(map(tuple, new["support_face_normalized"])) == cycle(step["normalized_support"])
        assert new["support_is_interior"]
        assert sorted(map(tuple, new["crossing_signs_before"])) == sorted(map(tuple, step["crossing_signs"]))
        for paths in step["strand_paths"]:
            before, after = paths["before"], paths["after"]
            match, = [s for s in new["strands"] if s["boundary_raw"] == [
                list(before[0]["dart_raw"]), list(before[-1]["mate_raw"])]]
            assert match["signed_component"] == before[0]["signed_component"]
            for when in ("before", "after"):
                for convention in ("raw", "normalized"):
                    assert match[f"path_{when}_{convention}"] == [
                        [list(row[f"dart_{convention}"]), list(row[f"mate_{convention}"])]
                        for row in paths[when]]
                expected_heights = ["over" if row["mate_normalized"][1] % 2 else "under"
                                    for row in paths[when][:-1]]
                assert match[f"heights_{when}"] == expected_heights
    link = reader.diagram(result["levels"][-1]["normalized_chart"])
    compare_chart(link, cert["endpoint"], dict(result["levels"][-1]["raw_to_normalized_slot_rotations"]))
    compare_chart(link, cert["endpoint_normalized"], {})


def verify_next(link, next_stage, mapping, offsets, mark_data):
    sides, faces, interior, exterior = triangle_region(link, next_stage, mapping)
    edges = edge_map(link)
    boundary = {d for side in sides for step in side for d in (label(step), label(step.opposite()))}
    inside = {d for face in interior for d in face}
    inner_crossings = {d[0] for d in inside}
    mark_hits = {}
    corner_labels = {label(s[0])[0] for s in sides}
    for row in mark_data:
        dart = row["dart_normalized"]
        mate = edges[dart]
        if dart in boundary:
            region = "boundary"
        elif dart in inside and mate in inside:
            region = "interior"
        elif dart[0] in corner_labels or mate[0] in corner_labels:
            region = "exterior edge at pure corner"
        elif dart[0] in inner_crossings or mate[0] in inner_crossings:
            region = "exterior edge at subdividing crossing"
        else:
            continue
        mark_hits[row["mark"]] = dict(row, region=region)
    report = PRIOR["support_report"](link, sides, interior, exterior, offsets, next_stage["move"])
    assert report["side_lengths"] == [1, 4, 2]
    eligible_triangles = {cycle(map(label, face)) for face in simplify.possible_type_III_moves(link)}
    small_faces = []
    for key in sorted(interior):
        if len(key) not in (2, 3):
            continue
        face = faces[key]
        heights = [(label(d), height_row(d)) for d in face]
        signs = sorted((a.crossing.label, a.crossing.sign) for a in face)
        allowed = (len({a.crossing.label for a in face}) == 2
                   and sorted(h for _, h in heights) == [["over", "over"], ["under", "under"]]
                   and sorted(sign for _, sign in signs) == [-1, 1]
                   if len(face) == 2 else key in eligible_triangles)
        face_edges = set(key) | {edges[d] for d in key}
        incident_marks = [r["mark"] for r in mark_data if r["dart_normalized"] in face_edges]
        small_faces.append(dict(kind="RII" if len(face) == 2 else "RIII",
                                raw_face=cycle(rename(d, offsets, True) for d in key),
                                normalized_face=key, directed_heights=sorted(heights),
                                crossing_signs=signs, eligible=allowed,
                                incident_marks=incident_marks))
    return dict(**report, marks_at_support=mark_hits, small_interior_faces=small_faces)


def replay(word_path):
    for path, expected_hash in EXPECTED_HASHES:
        assert digest(path) == expected_hash, path
    source = read(SOURCE)["certificate"]["levels"][-1]
    independent = read(INDEPENDENT)["endpoint"]
    material = read(MARKS)["levels"][-1]
    foot_trajectory = read(FEET)["inverse_levels_17_through_5"]
    stages = read(STAGE)["search"]["moves"]
    assert len(stages) == 17
    link = reader.diagram(independent["normalized_chart"])
    offsets = dict(independent["raw_to_normalized_rotations"])
    compare_chart(link, source["endpoint_normalized"], {})
    compare_chart(link, source["endpoint_raw"], offsets)
    signs_by_crossing = {c.label: c.sign for c in link.crossings}
    expected = invariants(link)
    assert expected == independent["signed_invariants"] == source["signed_data"]
    assert expected["self_writhes"] == [2, -1, 3, 0]
    assert source["attaching_coefficients"] == ATTACHING
    pure7, pure8 = [reader.diagram(stages[i]["diagram"]) for i in (6, 7)]
    initial_map = reader.match(reader.retain(link, [0, 1]), pure7)
    pure_to_raw = {d.label: (c.label, (r - offsets[c.label]) % 4)
                   for c, (d, r) in initial_map.items()}
    mapping = mapped_projection(link, pure7, pure_to_raw, offsets)
    sides, faces, interior, exterior = triangle_region(link, stages[7], mapping)
    assert list(map(len, sides)) == [3, 1, 1]
    assert PRIOR["named_faces"](interior, offsets) == sorted(map(cycle, (BIGON, OTHER_FACE)))

    marks = {row["mark"]: (tuple(row["dart_normalized"]), Fraction(*row["fraction_from_dart_to_mate"]))
             for row in material["marks"]}
    mark_signs = {row["mark"]: row["intersection_sign"] for row in material["marks"]
                  if row["kind"] == "puncture"}
    from_chart = verify_material(link, 7, offsets, marks, material["marks"], mark_signs, mapping, foot_trajectory)
    assert json.loads(json.dumps(from_chart["marks"])) == material["marks"]
    assert from_chart["cyclic_orders"] == material["cyclic_orders"]
    levels = [record_level(link, offsets, mapping, 7, expected, from_chart)]
    assert levels[0]["crossings"] == 54
    moves = []

    normal = cycle(rename(d, offsets) for d in BIGON)
    assert normal in faces and normal in interior
    face = faces[normal]
    heights = [height_row(d) for d in face]
    assert sorted(heights) == [["over", "over"], ["under", "under"]]
    assert {abs(arrow_map(link)[label(d)]) for d in face} == {1, 3}
    assert sorted(d.crossing.sign for d in face) == [-1, 1]
    for name, raw in zip(BIGON_MARKS, BIGON, strict=True):
        assert marks[name] == (rename(raw, offsets), Fraction(1, 2)) and mark_signs[name] == 1
    rotations, marks, chains = delete_bigon(link, face, offsets, marks)
    assert {c.label: c.sign for c in link.crossings} == {
        k: v for k, v in signs_by_crossing.items() if k not in (8, 50)}
    offsets = update_offsets(offsets, rotations)
    mapping = mapped_projection(link, pure7, pure_to_raw, offsets)
    sides, _, interior, _ = triangle_region(link, stages[7], mapping)
    assert list(map(len, sides)) == [1, 1, 1]
    assert PRIOR["named_faces"](interior, offsets) == [cycle(TRIANGLE)]
    after_ii = verify_material(link, 7, offsets, marks, material["marks"], mark_signs, mapping, foot_trajectory)
    levels.append(record_level(link, offsets, mapping, 7, expected, after_ii))
    assert levels[1]["crossings"] == 52
    for name in BIGON_MARKS:
        assert marks[name][1] == Fraction(1, 2)
    moves.append(dict(kind="mixed RII deletion", raw_support=BIGON, normalized_support=normal,
                      crossing_signs=[[c, signs_by_crossing[c]] for c in (8, 50)],
                      strand_paths=trace_strands(link, chains, set(), offsets)))

    normal = cycle(rename(d, offsets) for d in TRIANGLE)
    choices = {cycle(map(label, f)): f for f in simplify.possible_type_III_moves(link)}
    assert normal in choices and interior == {normal}
    face = choices[normal]
    heights = [height_row(d) for d in face]
    assert sorted(tuple(sorted(h)) for h in heights) == [
        ("over", "over"), ("over", "under"), ("under", "under")]
    edges, arrows = edge_map(link), arrow_map(link)
    assert {abs(arrows[label(d)]) for d in face} <= {1, 2}
    chains = central_chains(face, edges, offsets, arrows)
    rotations = PRIOR["PRIOR"]["triangle"](link, face, [])[1]
    new_offsets = update_offsets(offsets, rotations)
    marks = PRIOR["transport_through_stubs"](link, edges, arrows, face, offsets, new_offsets, marks)
    offsets = new_offsets
    assert {c.label: c.sign for c in link.crossings} == {
        k: v for k, v in signs_by_crossing.items() if k not in (8, 50)}
    mapping = mapped_projection(link, pure8, pure_to_raw, offsets)
    after_iii = verify_material(link, 8, offsets, marks, material["marks"], mark_signs, mapping, foot_trajectory)
    levels.append(record_level(link, offsets, mapping, 8, expected, after_iii))
    assert levels[2]["crossings"] == 52
    moves.append(dict(kind="pure RIII", raw_support=TRIANGLE, normalized_support=normal,
                      crossing_signs=[[c, signs_by_crossing[c]] for c, _ in TRIANGLE],
                      strand_paths=trace_strands(link, chains, {c for c, _ in TRIANGLE}, offsets)))
    assert all(lev["cyclic_orders"] == from_chart["cyclic_orders"] for lev in levels)

    result = dict(task="SSR-E03ai", date="2026-11-30", timezone="America/New_York",
                  intended_author="Edward B. Baker III", assistance="OpenAI Codex",
                  requested_dispatch="gpt-6.2-sol/ultra", exact_serving_telemetry="unavailable",
                  request_baseline="01ac1ed919b0", spherogram=version("spherogram"),
                  snappy=version("snappy"), components=COMPONENTS,
                  input_sha256={str(p.relative_to(CASE)): digest(p) for p in
                                (REQUEST, *(p for p, _ in EXPECTED_HASHES))},
                  moves=moves, levels=levels,
                  next_support=verify_next(link, stages[8], mapping, offsets, after_iii["marks"]))
    if word_path is not None:
        check_words(read(word_path), result)
        result["input_sha256"][str(word_path.resolve().relative_to(CASE))] = digest(word_path)
        result["exact_production_chart_agreement"] = True
    return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--without-comparison", action="store_true")
    parser.add_argument("--word", type=Path, default=WORD)
    args = parser.parse_args()
    print(json.dumps(replay(None if args.without_comparison else args.word), indent=1))
