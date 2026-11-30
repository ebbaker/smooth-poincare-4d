"""SSR-E03bb. Replay the move-12 material on both signed joint charts."""

import argparse
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE12_20261130.md"
INPUTS = {
    REQUEST: "2787975a957e020ef4bb39933c34f0dc91187d0a40df10a7dd2e72d6902acf2d",
    "row1_move11_faces/word.json":
        "c60a8c6369b3e774ff36b102f123854392d2f708e69b96b1b2698762ee6d3042",
    "row1_move11_check/receipt.json":
        "bbc317077338ef74ed950c66380817a0a065592f977dfa900bcd4e49c11d709c",
    "row1_move11_marks/receipt.json":
        "883d70165fcdeec60325721116ba3d924fc4a183b74555dddf6675840ee26e26",
    "row1_move11_marks/replay.py":
        "06ab1235d3cd77966bfa6f078310c16a6dc55cdc1536d38b1a083e28daa1531b",
}
FIRST = ["mixed RIII", [[29, 1], [58, 2], [64, 1]]]
BIRTH, DELETION = "inverse mixed RII", "mixed RII deletion"
MIXED_III, PURE_III = "mixed RIII", "pure RIII"
FULL = (Fraction(0), Fraction(1))


def read_inputs():
    detached = {}
    for relative, expected in INPUTS.items():
        contents = (BASE / relative).read_bytes()
        assert sha256(contents).hexdigest() == expected, relative
        if relative.endswith(".json"):
            detached[relative] = json.loads(contents)
    move11 = runpy.run_path(str(BASE / "row1_move11_marks/replay.py"))
    move10, prior = move11["verified_inputs"]()
    return move11, move10, prior | detached


def stage_two_reference(engine, stage):
    """Replay the nine signed moves, recording components as they lose their last darts."""
    raw, pack, cycle = (engine[k] for k in ("raw", "pack", "rotate_cycle"))
    chart = raw["initial"](stage["start"])
    live, isolated = [0, 1, 2], []
    records = []
    for index, step in enumerate(stage["search"]["moves"], 1):
        twins, arrows = chart
        kind = step["move"][0]
        faces = [tuple(map(pack, face)) for face in step["supporting_faces"]]
        face_cycles = {cycle(f) for f in raw["walk_faces"](twins)}
        assert faces and all(cycle(face) in face_cycles for face in faces)
        if kind == "RIII":
            face, = faces
            assert face == raw["normalize_triangle"](face)
            chart = raw["type_three"](twins, arrows, face)
            assert len(chart[0]) == len(twins)
        else:
            assert kind in ("RI", "RII")
            _, pivot, labels = step["move"]
            assert pivot in labels
            assert all({d // 4 for d in face} == set(labels) for face in faces)
            if kind == "RII":
                assert all(len(face) == 2 and (face[0] ^ face[1]) & 1 for face in faces)
                assert all((dart & 1) == (twins[dart] & 1) for face in faces for dart in face)
                assert sum(raw["crossing_sign"](arrows, 4 * c) for c in labels) == 0
                chart = raw["delete_two"](twins, arrows, faces[0])
            else:
                # This terminal monogon is the whole remaining component.
                assert all(len(face) == 1 for face in faces)
                assert {d // 4 for d in twins} == set(labels)
                chart = {}, {}
            assert set(twins) - set(chart[0]) == {4 * c + i for c in labels for i in range(4)}
        assert all(raw["crossing_sign"](arrows, d) == raw["crossing_sign"](chart[1], d)
                   for d in chart[0] if d % 4 == 0)
        current = {abs(v) - 1 for v in chart[1].values()}
        isolated += [c for c in live if c not in current]
        live = [c for c in live if c in current]
        assert live == step["live_components"] and isolated == step["isolated_components"]
        expected_twins, expected_arrows = raw["initial"](step["diagram"])
        remapped = {d: (live[abs(v) - 1] + 1) * (1 if v > 0 else -1)
                    for d, v in expected_arrows.items()}
        assert chart == (expected_twins, remapped)
        assert step["diagram"]["isolated_unknots"] == len(isolated)
        records.append({"operation": index, "move": step["move"], "checked_live_darts": len(chart[0]),
                        "live_slots": live, "isolated_slots": isolated.copy()})
    assert len(records) == 9
    assert chart == ({}, {}) and isolated == [1, 2, 0]
    assert stage["search"]["endpoint"] == step["diagram"]
    return records


def replay_operation(engine, chart, neighborhood, move):
    if move[0] != BIRTH:
        return engine["replay_operation"](chart, neighborhood, move)
    raw, pack, cycle = (engine[k] for k in ("raw", "pack", "rotate_cycle"))
    twins, arrows = chart
    support = move[1]
    face = tuple(map(pack, support["face"]))
    assert cycle(face) in {cycle(f) for f in neighborhood[1] + neighborhood[2]}
    over, under = map(pack, support["ports"])
    assert over in face and under in face and over != under and twins[over] != under
    assert {abs(arrows[over]), abs(arrows[under])} in ({1, 3}, {2, 3}, {1, 4}, {2, 4})
    first, second = [4 * label for label in support["new_labels"]]
    assert first != second and first not in twins and second not in twins
    after = raw["insert_two"](twins, arrows, over, under, first, second)
    new_twins, new_arrows = after
    assert raw["crossing_sign"](new_arrows, first) == -raw["crossing_sign"](new_arrows, second)
    old_bases = {d for d in twins if d % 4 == 0}
    for port, height in ((over, 1), (under, 0)):
        path, mate = raw["side"](new_twins, port, old_bases)
        assert mate == twins[port] and len(path) == 3
        assert all(d % 2 == height for d in path[1:])
    assert all(new_arrows[d] == arrow for d, arrow in arrows.items())
    inverses = [f for f in raw["walk_faces"](new_twins)
                if len(f) == 2 and {d & ~3 for d in f} == {first, second}
                and raw["delete_two"](*after, f) == chart]
    assert inverses
    return after


def open_birth_segment(protected):
    """Use the terminal free interval when possible, then the longest earlier gap."""
    end = FULL[0]
    gaps = []
    for low, high in sorted(protected):
        if end < low:
            gaps.append((end, low))
        end = max(end, high)
    if end < 1:
        return end, FULL[1]
    if not gaps:
        raise ValueError("closed material covers the entire birth edge")
    return max(gaps, key=lambda gap: gap[1] - gap[0])


def birth_map(engine, before, after, move, points, attachments):
    """Refine the oriented edge using two insertion sites in one unmarked open interval."""
    pack, marked = engine["pack"], engine["marked"]
    Piece, ratio, edge, complement = (marked[k] for k in ("Piece", "ratio", "edge", "complement"))
    mapping = {d: [Piece(FULL, d, FULL)] for d in before[0]}
    support = move[1]
    added = {4 * c for c in support["new_labels"]}
    reports = []
    for port in map(pack, support["ports"]):
        mate = before[0][port]
        names = {name: t if d == port else 1 - t
                 for name, (d, _, t) in points.items() if d in (port, mate)}
        closed = []
        for name, interval in attachments.items():
            for segment in interval["raw"]:
                dart, end = map(pack, segment["directed_joint_edge"])
                if dart in (port, mate):
                    assert before[0][dart] == end
                    fractions = tuple(Fraction(*r) for r in segment["closed_joint_interval"])
                    closed.append((name, fractions if dart == port else complement(fractions)))
        protected = [(t, t) for t in names.values()] + [fractions for _, fractions in closed]
        low, high = open_birth_segment(protected)
        cuts = (FULL[0], low + (high - low) / 2, low + 3 * (high - low) / 4, FULL[1])
        assert low < cuts[1] < cuts[2] < high
        assert all(b < cuts[1] or cuts[2] < a for a, b in protected)
        path = [port]
        for _ in range(2):
            visit = after[0][path[-1]]
            assert visit & ~3 in added
            path.append(visit ^ 2)
        assert {after[0][d] & ~3 for d in path[:2]} == added
        assert after[0][path[-1]] == mate
        mapping[port] = [Piece((cuts[i], cuts[i + 1]), d, FULL) for i, d in enumerate(path)]
        mapping[mate] = [Piece(complement(p.source), after[0][p.dart], FULL)
                         for p in reversed(mapping[port])]
        reports.append({
            "old_directed_edge": edge(before, port),
            "named_sites_in_support_direction": {name: ratio(t) for name, t in names.items()},
            "closed_attachments_in_support_direction": [
                {"foot": name, "closed_interval": list(map(ratio, bounds))} for name, bounds in closed],
            "free_open_interval": list(map(ratio, (low, high))),
            "birth_sites": list(map(ratio, cuts[1:3])),
            "after_directed_subedges": [edge(after, d) for d in path],
        })
    return mapping, reports


def affine_report(marked, before, after, mapping):
    edge, ratio = marked["edge"], marked["ratio"]
    return [
        {"old_edge": edge(before, d), "old_interval": list(map(ratio, p.source)),
         "new_edge": edge(after, p.dart), "new_interval": list(map(ratio, p.target))}
        for d, pieces in sorted(mapping.items()) for p in pieces
        if len(pieces) > 1 or p.target != FULL or edge(before, d) != edge(after, p.dart)
    ]


def maps_for_step(engine, move11, move10, before, after, slots, old_slots, points, attachments, move):
    raw, marked, inventory, previous = (engine[k] for k in ("raw", "marked", "mark_engine", "previous"))
    if move[0] == BIRTH:
        mapping, support = birth_map(engine, before["raw"], after["raw"], move, points["raw"], attachments)
        maps = {"raw": mapping, "normalized": move11["normalized_map"](engine, mapping, old_slots, slots)}
        report = {"birth_supports_raw": support}
    else:
        maps, report = marked["step_maps"](
            raw, inventory, previous, (before, after), (old_slots, slots), points, move)
    if move[0] in (MIXED_III, PURE_III):
        report["normalized"] = move10["normalized_triangle_maps"](engine, report["raw"], old_slots, slots)
        possible = (raw["normalize_triangle"](f) for f in raw["walk_faces"](after["raw"][0]))
        inverse_face, = (f for f in possible if f is not None
                         and {d // 4 for d in f} == {c for c, _ in move[1]}
                         and raw["type_three"](*after["raw"], f) == before["raw"])
        report["inverse_face_raw"] = list(map(engine["show"], inverse_face))
        report["inverse_face_normalized"] = [engine["show"](slots[d]) for d in inverse_face]
    inverse = {c: marked["inverse_map"](before[c], after[c], maps[c]) for c in before}
    if move[0] in (BIRTH, DELETION):
        report["affine_pieces"] = {
            c: affine_report(marked, before[c], after[c], maps[c]) for c in before}
        report["inverse_affine_pieces"] = {
            c: affine_report(marked, after[c], before[c], inverse[c]) for c in before}
    return maps, inverse, report


def bounds(record, field):
    return tuple(Fraction(*r) for r in record[field])


def transfer_attachments(engine, targets, maps, old):
    """Carry the marked closed pieces and the affine pure labels on those pieces."""
    pack, marked = engine["pack"], engine["marked"]
    interpolate, ratio, edge = (marked[k] for k in ("interpolate", "ratio", "edge"))
    transferred = {}
    for name, old_interval in old.items():
        transferred[name] = {}
        for convention, mapping in maps.items():
            moved = []
            for part in old_interval[convention]:
                dart, _ = map(pack, part["directed_joint_edge"])
                old_bounds = bounds(part, "closed_joint_interval")
                old_labels = bounds(part, "closed_pure_interval")
                for piece in sorted(mapping[dart], key=lambda p: p.source):
                    low = max(old_bounds[0], piece.source[0])
                    high = min(old_bounds[1], piece.source[1])
                    if low >= high:
                        continue
                    image = tuple(interpolate(t, piece.source, piece.target) for t in (low, high))
                    labels = tuple(interpolate(t, old_bounds, old_labels) for t in (low, high))
                    if moved:
                        prev_dart, prev_image, prev_labels = moved[-1]
                        same_slope = ((prev_labels[1] - prev_labels[0]) * (image[1] - image[0])
                                      == (labels[1] - labels[0]) * (prev_image[1] - prev_image[0]))
                        if (prev_dart == piece.dart and prev_image[1] == image[0]
                                and prev_labels[1] == labels[0] and same_slope):
                            moved[-1] = (piece.dart, (prev_image[0], image[1]), (prev_labels[0], labels[1]))
                            continue
                    moved.append((piece.dart, image, labels))
            assert moved
            transferred[name][convention] = [
                {"directed_joint_edge": edge(targets[convention], dart),
                 "closed_joint_interval": list(map(ratio, image)),
                 "closed_pure_interval": list(map(ratio, labels))}
                for dart, image, labels in moved
            ]
    return transferred


def verify_attachment_locations(engine, charts, projection, points, references, intervals):
    """Check the same protected material lies on the corresponding signed receiving edge."""
    raw, pack, marked = (engine[k] for k in ("raw", "pack", "marked"))
    edge, interpolate = (marked[k] for k in ("edge", "interpolate"))
    paths = []
    for i, reference in enumerate(references, 1):
        name = f"foot-{i}"
        pure_edge = [reference["dart"], reference["mate"]]
        pure_start, pure_finish = map(pack, pure_edge)
        assert reference["printed_arrow_sign_toward_dart"] == -1
        assert reference["induced_arrow_sign_toward_dart"] == 1
        interval = intervals[name]
        interval["pure_edge_in_printed_direction"] = pure_edge
        report = {
            "mark": name,
            "pure_dart_then_pure_mate": pure_edge,
            "pure_direction_agreement_with_printed_I0": 1,
            "pure_direction_agreement_with_disk_induced_I0": -1,
        }
        for convention, chart in charts.items():
            lookup = projection[convention]
            retained = {dart & ~3 for dart in lookup.values()}
            path, finish = raw["side"](chart[0], lookup[pure_start], retained)
            assert finish == lookup[pure_finish] and all(chart[1][d] == -1 for d in path)
            joint_dart, mate, joint_t = points[convention][name]
            assert joint_dart in path and chart[0][joint_dart] == mate
            pure_cursor = engine["ATTACHMENT_INTERVAL"][0]
            locations = []
            center_images = set()
            for part in interval[convention]:
                dart, end = map(pack, part["directed_joint_edge"])
                assert chart[0][dart] == end
                a, b = bounds(part, "closed_joint_interval")
                u, v = bounds(part, "closed_pure_interval")
                assert 0 <= a < b <= 1 and pure_cursor == u < v
                position = path.index(dart)
                if locations:
                    last_position, last_b = locations[-1]
                    if position == last_position:
                        assert last_b == a
                    else:
                        assert position == last_position + 1 and last_b == 1 and a == 0
                locations.append((position, b))
                pure_cursor = v
                if dart == joint_dart and a <= joint_t <= b:
                    center_images.add(interpolate(joint_t, (a, b), (u, v)))
            assert pure_cursor == engine["ATTACHMENT_INTERVAL"][1]
            assert center_images == {Fraction(reference["normalized_subedge_position"])} == {Fraction(1, 2)}
            report[f"{convention}_joint_subedges_printed_order"] = [edge(chart, d) for d in path]
            report[f"{convention}_foot_subedge_index"] = path.index(joint_dart)
        report["fraction_along_pure_edge_from_named_dart"] = [1, 2]
        paths.append(report)
    return paths


def first_move_checks(initial, first, engine):
    raw, pack, marked = (engine[k] for k in ("raw", "pack", "marked"))
    chart = raw["initial"](initial["endpoint_raw"])
    after = raw["initial"](first["endpoint_raw"])
    first_support = first["next_pure_support"]
    assert initial["next_pure_support"]["side_lengths"] == [5, 3, 3]
    assert first_support["side_lengths"] == [4, 3, 2]
    assert first["changed_mark_rows"] == ["disk-3"]
    assert first["lower_attaching_intervals"] == initial["lower_attaching_intervals"]
    assert initial["next_pure_support"]["raw"]["boundary_marks"] == ["disk-3"]
    assert first_support["raw"]["boundary_marks"] == []
    assert initial["next_pure_support"]["raw"]["interior_marks"] == ["disk-6"]
    assert first_support["raw"]["interior_marks"] == ["disk-6"]
    for side in first_support["raw"]["crossing_visits_on_open_sides"]:
        assert {r["crossing"] for r in side}.isdisjoint({58, 64})
    legacy = engine["previous"]["coordinates"]
    puncture = legacy(initial, "raw")["disk-3"]
    image = legacy(first, "raw")["disk-3"]
    assert puncture == (pack([64, 2]), pack([29, 1]), Fraction(1, 3))
    assert image == (pack([29, 3]), pack([64, 0]), Fraction(1, 3))
    new_edge = {image[0], image[1]}
    sides = first_support["raw"]["directed_sides"]
    interior = first_support["raw"]["interior_faces"]
    interior_edges = [{d, after[0][d]} for face in interior for d in map(pack, face)]
    assert new_edge not in interior_edges
    assert all(new_edge != set(map(pack, e)) for side in sides for e in side)
    exterior = first_support["raw"]["side_adjacent_exterior_faces"]
    assert any(new_edge == {d, after[0][d]} for f in exterior for d in map(pack, f))
    face = tuple(map(pack, FIRST[1]))
    matching, _ = engine["mark_engine"]["triangle_map"](raw, face, chart, after)
    assert matching[puncture[0]] == image[0] and matching[puncture[1]] == image[1]
    return {"name": "disk-3", "sign": 1,
            "raw_edge_before": marked["edge"](chart, puncture[0]),
            "raw_edge_after": marked["edge"](after, image[0]),
            "fraction_from_directed_start": marked["ratio"](image[2]),
            "location_before": "side 3", "location_after": "exterior collar",
            "other_marks_moved": [], "birth_or_deletion": False}


def starting_charts(engine, inputs):
    raw, previous, inventory = (engine[k] for k in ("raw", "previous", "mark_engine"))
    material = inputs["row1_move11_marks/receipt.json"]
    inherited = material["levels"][-1]
    production = inputs["row1_move11_faces/word.json"]["certificate"]["levels"][-1]
    independent = inputs["row1_move11_check/receipt.json"]["levels"][-1]
    chart = raw["initial"](production["endpoint_raw"])
    assert len(chart[0]) == 4 * 59
    inventory["compare_chart"](raw, chart, production)
    slots, normalized = previous["normalize"](raw, chart)
    assert normalized == raw["initial"](independent["normalized_chart"])
    assert inherited["marks"] == independent["marks"] == production["marks"]
    for convention in ("raw", "normalized"):
        key = f"stage_to_{convention}_chart"
        assert inherited["pure_projection"][key] == independent[key] == production["pure_projection"][key]
    for c, full in (("raw", chart), ("normalized", normalized)):
        assert full == raw["initial"](inherited[f"endpoint_{c}"])
    assert inherited["lower_attaching_intervals"] == production["lower_attaching_intervals"]
    return material, inherited, {"raw": chart, "normalized": normalized}, slots


def terminal_contacts(level):
    """Record marks on each rim side and names coincident with closed interval endpoints."""
    support = level["next_pure_support"]["raw"]
    points = level["marks"]
    rim_marks = []
    for side in support["directed_sides"]:
        edges = {frozenset(map(tuple, edge)) for edge in side}
        rim_marks.append([row["mark"] for row in points
                          if frozenset((tuple(row["dart_raw"]), tuple(row["mate_raw"]))) in edges])
    contacts = []
    for name, interval in level["lower_attaching_intervals"].items():
        parts = interval["raw"]
        for i, part in ((0, parts[0]), (1, parts[-1])):
            edge = part["directed_joint_edge"]
            coordinate = bounds(part, "closed_joint_interval")[i]
            for row in points:
                directed = [row["dart_raw"], row["mate_raw"]]
                fraction = Fraction(*row["fraction_from_dart_to_mate"])
                if (directed == edge and fraction == coordinate
                        or directed == edge[::-1] and 1 - fraction == coordinate):
                    contacts.append({"foot": name, "endpoint": ["lower", "upper"][i],
                                     "mark": row["mark"], "directed_joint_edge": edge,
                                     "joint_coordinate": part["closed_joint_interval"][i]})
    return {"names_by_side_in_saved_order": rim_marks, "interior_names": support["interior_marks"],
            "named_attaching_interval_endpoints": contacts}


def read_word(path, cycle, pack):
    if path is None:
        return [FIRST], False, None, None
    contents = path.read_bytes()
    word = json.loads(contents)
    moves, complete = word["certificate"]["moves"], word["success"]
    levels = word["certificate"]["levels"]
    assert 1 <= len(moves) <= 16
    assert len(levels) == len(moves) + 1
    assert sum(kind == BIRTH for kind, _ in moves) <= 3
    assert len(moves) - int(complete) <= 15
    assert all(kind in (BIRTH, DELETION, MIXED_III) for kind, _ in moves[:-1])
    assert complete == (moves[-1][0] == PURE_III)
    assert moves[0][0] == FIRST[0]
    assert cycle(tuple(map(pack, moves[0][1]))) == cycle(tuple(map(pack, FIRST[1])))
    return moves, complete, levels, sha256(contents).hexdigest()


def replay(move11, move10, inputs, word_path=None):
    engine = runpy.run_path(str(BASE / "row1_move9_corner_marks/replay.py"))
    raw, marked, previous, inventory, local, pack = (
        engine[k] for k in ("raw", "marked", "previous", "mark_engine", "local", "pack"))
    material, inherited, charts, slots = starting_charts(engine, inputs)
    pure_labels = inherited["pure_projection"]["stage_to_raw_chart"]
    stage1, stage2 = (inputs[f"row1_movie/stage_{i}.json"] for i in (1, 2))
    pure = stage1["search"]["moves"]
    assert pure[10]["move"] == ["RI", 7, [7]]
    corners = {11: pure[11]["move"][1], 12: pure[12]["move"][1]}
    assert corners == {11: [[1, 1], [4, 0], [3, 1]], 12: [[4, 1], [1, 0], [16, 3]]}
    assert all(pure[i]["move"][0] == "RIII" and pure[i]["supporting_faces"] == [corners[i]]
               for i in corners)
    movie = material["retained_movie_context"]
    references = move11["check_bands"](engine, move10, inputs, movie)
    assert references == material["reference_checks"]
    references["signed_stage_two_moves_and_caps"] = stage_two_reference(engine, stage2)
    a, _, a_charts, _, a_points, a_support = move10["start_arm"](engine, inputs, "a", stage1)
    assert a["retained_movie_context"] == movie
    assert all(a_charts[c] != charts[c] for c in charts)
    assert all(p["disk-1"] == (pack([39, 1]), pack([25, 1]), Fraction(2, 3))
               for p in a_points.values())
    assert a["levels"][-1]["lower_attaching_intervals"] == material["static_move_9_A"]["closed_attaching_intervals"]
    assert a_support == material["static_move_9_A"]["support_for_pure_move_10"]
    moves, success, production, digest = read_word(word_path, engine["rotate_cycle"], pack)

    points = {c: previous["coordinates"](inherited, c) for c in charts}
    metadata = {row["mark"]: {k: row[k] for k in ("kind", "signed_component", "intersection_sign")
                              if k in row} for row in inherited["marks"]}
    pure_feet = inputs["row1_move5_feet/receipt.json"]["inverse_levels_17_through_5"]
    Piece = marked["Piece"]
    old_level = inherited
    first_chart = charts["raw"]
    levels, undo = [], []
    for index, move in enumerate([None] + moves):
        local_maps = None
        if move is None:
            maps = {c: {d: [Piece(FULL, d, FULL)] for d in chart[0]} for c, chart in charts.items()}
        else:
            before, old_slots, old_points = charts, slots, points
            if index == 1:
                triangle = tuple(map(pack, move[1]))
                assert triangle in {raw["normalize_triangle"](face) for face in neighborhood[1]}
            chart = replay_operation(engine, charts["raw"], neighborhood, move)
            if index == 2 and move[0] == MIXED_III:
                assert chart != first_chart
            slots, normalized = previous["normalize"](raw, chart)
            charts = {"raw": chart, "normalized": normalized}
            maps, inverse, local_maps = maps_for_step(
                engine, move11, move10, before, charts, slots, old_slots, points,
                old_level["lower_attaching_intervals"], move)
            undo.append((before, charts, old_points, inverse))
            points = {c: marked["map_points"](before[c], charts[c], maps[c], points[c]) for c in charts}

        level_number = 12 if move and move[0] == PURE_III else 11
        chart = charts["raw"]
        raw["check_arrows"](*chart)
        assert len(tuple(raw["walk_faces"](chart[0]))) == len(chart[0]) // 4 + 2
        projection, lookup = move11["signed_projection"](
            engine, charts, slots, pure_labels, pure[level_number - 1]["diagram"], level_number)
        assert projection["checked_darts_per_convention"] == 56
        level = previous["checked_report"](
            inventory, raw, chart, points, metadata, move, inherited, old_level["marks"])
        attachments = transfer_attachments(engine, charts, maps, old_level["lower_attaching_intervals"])
        feet = verify_attachment_locations(
            engine, charts, lookup, points, pure_feet[str(level_number)], attachments)
        invariants = local["invariants"](chart[1])
        assert invariants == inherited["signed_invariants"]
        for key in ("disk_unsigned_intersections", "disk_algebraic_intersections"):
            assert level[key] == inherited[key]
        support, neighborhood = move11["local_faces"](
            engine, charts, slots, lookup, points, attachments, corners[level_number])
        support.update(saved_pure_move=pure[level_number]["move"], executed=False)
        level.update(
            attaching_coefficients=[3, 0],
            signed_invariants=invariants,
            pure_projection=projection,
            lower_foot_paths=feet,
            lower_attaching_intervals=attachments,
            next_pure_support=support,
            local_strand_maps=local_maps,
            endpoint_raw=local["emit"](*chart),
            endpoint_normalized=local["emit"](*charts["normalized"]),
        )
        level = move11["json_values"](level)
        if index == 0:
            for key in ("marks", "lower_attaching_intervals", "next_pure_support"):
                assert level[key] == inherited[key], key
        levels.append(level)
        old_level = level

    first = first_move_checks(levels[0], levels[1], engine)
    attachments = levels[-1]["lower_attaching_intervals"]
    for index, (before, after, old_points, inverse) in reversed(list(enumerate(undo, 1))):
        points = {c: marked["map_points"](after[c], before[c], inverse[c], points[c]) for c in after}
        assert points == old_points
        attachments = transfer_attachments(engine, before, inverse, attachments)
        expected = levels[index - 1]["lower_attaching_intervals"]
        for name, interval in attachments.items():
            interval["pure_edge_in_printed_direction"] = expected[name]["pure_edge_in_printed_direction"]
        assert attachments == expected
    comparison = compare_producer(production, levels, engine) if production is not None else None
    contacts = terminal_contacts(levels[-1])
    if success:
        assert contacts["names_by_side_in_saved_order"] == [["Lminus", "Rplus", "disk-3", "foot-2"], [], []]
        assert contacts["interior_names"] == ["disk-6"]
        assert contacts["named_attaching_interval_endpoints"] == [
            {"foot": "foot-2", "endpoint": "upper", "mark": "Lminus",
             "directed_joint_edge": [[23, 1], [51, 0]], "joint_coordinate": [1, 2]}]
    return {
        "packet": "SSR-E03bb",
        "kind": "bounded E execution",
        "date": "2026-11-30 America/New_York",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra",
        "exact_serving_telemetry": "unavailable",
        "request_baseline": "55f7b9737ede",
        "input_sha256": move10["INPUTS"] | move11["NEW_INPUTS"] | INPUTS,
        "production_word_sha256": digest,
        "production_comparison": comparison,
        "ordered_components": material["ordered_components"],
        "coefficients_of_m_gamma_u_gamma_l": [3, 0, 0],
        "disk_boundary": material["disk_boundary"],
        "static_move_9_A": material["static_move_9_A"],
        "retained_movie_context": movie,
        "reference_checks": references,
        "first_marked_central_side": first,
        "terminal_marked_support": contacts,
        "moves_applied": len(moves),
        "literal_pure_move_12_completed": success,
        "exact_round_trip_of_all_21_rows_and_both_closed_attaching_intervals": True,
        "round_trip_conventions": list(charts),
        "levels": levels,
    }


def compare_producer(production, levels, engine):
    raw = engine["raw"]
    cycle, pack = (engine[k] for k in ("rotate_cycle", "pack"))
    matched_marks = []
    for index, (observed, expected) in enumerate(zip(levels, production, strict=True)):
        for convention in ("raw", "normalized"):
            field = f"endpoint_{convention}"
            chart = raw["initial"](observed[field])
            assert chart == raw["initial"](expected[field]), field
            faces = {cycle(tuple(map(pack, f))) for f in expected[f"face_cycles_{convention}"]}
            assert faces == {cycle(f) for f in raw["walk_faces"](chart[0])}
            key = f"stage_to_{convention}_chart"
            assert observed["pure_projection"][key] == expected["pure_projection"][key]
        assert observed["signed_invariants"] == expected["signed_data"]
        assert observed["attaching_coefficients"] == expected["attaching_coefficients"]
        if "marks" in expected:
            matched_marks.append(index)
        for field in ("marks", "lower_attaching_intervals", "ordered_open_intervals",
                      "cyclic_orders", "coincidences"):
            if field in expected:
                assert observed[field] == expected[field], field
        support = observed["next_pure_support"]
        source_support = expected.get("next_pure_support", expected)
        engine["compare_support"](support, source_support)
    return {"full_raw_and_normalized_charts_and_supports_agree": True,
            "compared_all_face_cycles_and_signed_projection_maps": True,
            "producer_marks_checked_at_levels": matched_marks,
            "darts_per_convention_by_level": [4 * row["crossings"] for row in levels]}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("word", nargs="?", type=Path,
                        help="selected production word, or omit for the prescribed first III alone")
    options = parser.parse_args()
    print(json.dumps(replay(*read_inputs(), options.word), indent=1))
