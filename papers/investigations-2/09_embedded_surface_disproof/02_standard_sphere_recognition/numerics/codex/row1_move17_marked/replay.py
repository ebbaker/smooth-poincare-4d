"""SSR-E03bw. Replay one marked triangle at the terminal saved bigon."""

from collections import Counter
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE17_MARKED_20261130.md"
RAW_INPUT = "row1_move16_nested13/word.json"
SIGNED_INPUT = "row1_move16_corner_check/nested13.json"
STAGE = "row1_movie/stage_1.json"
FEET = "row1_move5_feet/receipt.json"
INPUTS = {
    REQUEST: "7f4b97e8e6dc5a1213e620e1cd0ef57e3b06e9c00c817e10207c7611f403dd99",
    RAW_INPUT: "488ba37948582a3bb68768652e46fbca9fd28796c2c9e5447d5ad9aaca726db2",
    SIGNED_INPUT: "f7b673821a367bf709c9913baf4bd9e1b39afe05e5a2d5ec99b7a79e8968b0c5",
    STAGE: "af35b3abf265d7931dd1b65b21033444e5a32b6dadfd0fbb295d71b5005b726f",
    FEET: "bfab4a753c0f9e07f18ed24b48f98560eb64552311fa7211461ebeb6eae96f0d",
}
SOURCES = (
    "row1_move15_faces/replay.py", "row1_move15_marks/replay.py",
    "row1_move16_rim_audit/audit.py",
)
PRIOR = runpy.run_path(str(BASE / SOURCES[0]))
MARKED = runpy.run_path(str(BASE / SOURCES[1]))
REGION = runpy.run_path(str(BASE / SOURCES[2]))
raw = PRIOR["raw"]
pack, show, cycle = (MARKED[key] for key in ("pack", "show", "cycle"))
COMPONENTS = MARKED["COMPONENTS"]
CONVENTIONS = MARKED["CONVENTIONS"]
FACE = tuple(map(pack, ((11, 2), (47, 3), (18, 3))))


def read_inputs():
    for name, digest in INPUTS.items():
        assert sha256((BASE / name).read_bytes()).hexdigest() == digest, name
    return [json.loads((BASE / name).read_bytes()) for name in (RAW_INPUT, SIGNED_INPUT, STAGE, FEET)]


def charts_and_slots(chart):
    slots, normalized = MARKED["normalized"](chart)
    return {"raw": chart, "normalized": normalized}, {"raw": {d: d for d in chart[0]}, "normalized": slots}


def edge_material(chart, dart, marks, intervals, convention):
    twins, _ = chart
    mate = twins[dart]
    sites, closed = [], []
    for row in marks:
        named = pack(row[f"dart_{convention}"])
        if named in (dart, mate):
            t = Fraction(*row["fraction_from_dart_to_mate"])
            along = t if named == dart else 1 - t
            sites.append({
                "mark": row["mark"], "t": MARKED["rational"](along),
                **({"intersection_sign": row["intersection_sign"]} if row["kind"] == "puncture" else {}),
            })
    for name, parts in intervals.items():
        for part in parts[convention]:
            start, end = map(pack, part["directed_joint_edge"])
            if (start, end) == (dart, mate):
                bounds = part["closed_joint_interval"]
            elif (start, end) == (mate, dart):
                bounds = [MARKED["rational"](1 - Fraction(*end)) for end in reversed(part["closed_joint_interval"])]
            else:
                continue
            closed.append({"foot": name, "closed_interval": bounds})
    return {"sites": sites, "closed_feet": closed}


def branch_paths(chart, face):
    """Return first, central and last subedges in the printed arrow direction."""
    twins, arrows = chart
    strands = []
    for dart in face:
        mate = twins[dart]
        tail, head = (dart, mate) if arrows[dart] < 0 else (mate, dart)
        path = (twins[tail ^ 2], tail, head ^ 2)
        assert all(arrows[d] == arrows[tail] for d in path)
        assert all(twins[d] ^ 2 == e for d, e in zip(path, path[1:]))
        strands.append((arrows[tail], (dart & 1) + (mate & 1), path))
    return strands


def record_branches(chart, face, views, slots, marks, intervals):
    paths = branch_paths(chart, face)
    result = []
    for arrow, height, path in paths:
        row = {"component": COMPONENTS[abs(arrow) - 1], "signed_component": arrow,
               "height": ("bottom", "middle", "top")[height]}
        for convention in CONVENTIONS:
            view, mapping = views[convention], slots[convention]
            row[convention] = [
                {"role": role, "directed_edge": [show(mapping[d]), show(view[0][mapping[d]])],
                 **edge_material(view, mapping[d], marks, intervals, convention)}
                for role, d in zip(("first", "central", "last"), path, strict=True)
            ]
        result.append(row)
    return result


def checked_flip(chart, face):
    twins, arrows = chart
    assert cycle(face) in {cycle(row) for row in raw.walk_faces(twins)}
    assert sorted(height for _, height, _ in branch_paths(chart, face)) == [0, 1, 2]
    triangle = raw.normalize_triangle(face)
    target = raw.type_three(twins, arrows, triangle)
    local, _ = PRIOR["MARKS"]["triangle_map"](vars(raw), triangle, chart, target)
    assert len(local) == 12 and set(local) == set(local.values())
    mapped = {d: local.get(d, d) for d in twins}
    assert {mapped[d]: mapped[e] for d, e in twins.items()} == target[0]
    assert {mapped[d]: a for d, a in arrows.items()} == target[1]
    assert all(raw.crossing_sign(arrows, d) == raw.crossing_sign(target[1], d) for d in twins if d % 4 == 0)
    return target, mapped


def ordered_strands(before, after, face, forward, old_views, new_views, old_slots, new_slots, old, new):
    incoming = record_branches(before, face, old_views, old_slots, old["marks"], old["lower_attaching_intervals"])
    inverse_face = tuple(d ^ 2 for d in face)
    outgoing = record_branches(after, inverse_face, new_views, new_slots, new["marks"], new["lower_attaching_intervals"])
    old_twins, _ = before
    new_twins, _ = after
    germs, result = [], []
    for (_, _, path), (_, _, other), a, b in zip(
        branch_paths(before, face), branch_paths(after, inverse_face), incoming, outgoing, strict=True
    ):
        assert tuple(forward[d] for d in path) == other
        assert path[0] == other[0] and old_twins[path[2]] == new_twins[other[2]]
        for germ in (path[0], old_twins[path[2]]):
            germs.append({
                "signed_arrow": before[1][germ],
                **{key: {"exterior_dart": show(old_slots[key][germ]),
                         "before_incidence": show(old_slots[key][old_twins[germ]]),
                         "after_incidence": show(new_slots[key][new_twins[germ]])} for key in CONVENTIONS},
            })
        assert (a["component"], a["height"]) == (b["component"], b["height"])
        for key in CONVENTIONS:
            for prev, nxt in zip(a[key], b[key], strict=True):
                assert (prev["sites"], prev["closed_feet"]) == (nxt["sites"], nxt["closed_feet"])
        result.append({"component": a["component"], "signed_component": a["signed_component"], "height": a["height"],
                       **{key: {"before": a[key], "after": b[key]} for key in CONVENTIONS}})
    assert len({tuple(germ["raw"]["exterior_dart"]) for germ in germs}) == 6
    assert all(pack(germ["raw"]["exterior_dart"]) // 4 not in {d // 4 for d in face} for germ in germs)
    return result, germs


def support(chart, lookup, saved_face, views, slots, marks, intervals):
    twins, arrows = chart
    kept = {d & ~3 for d in lookup.values()}
    corners = [lookup[pack(d)] for d in saved_face]
    side_rows = [raw.side(twins, d, kept) for d in corners]
    sides = [path for path, _ in side_rows]
    assert all(finish == raw.rotate(corners[1 - i], 1) for i, (_, finish) in enumerate(side_rows))
    all_faces = list(raw.walk_faces(twins))
    inside, outside, internal, internal_crossings = REGION["disk_faces"](twins, sides, all_faces)
    assert len(all_faces) == len(twins) // 4 + 2
    assert all(len({d // 4 for d in path}) == len(path) for path in sides)
    for key in CONVENTIONS:
        faces = {cycle(f) for f in raw.walk_faces(views[key][0])}
        assert faces == {cycle(tuple(slots[key][d] for d in f)) for f in all_faces}
    near_faces = {}
    for region, faces in (("interior", inside), ("whole_edge_collar", outside)):
        rows = []
        for face in sorted(faces):
            row = {key: MARKED["face_contacts"](tuple(slots[key][d] for d in face),
                                               views[key], marks, intervals, key) for key in CONVENTIONS}
            if len(face) in (2, 3):
                participants = {abs(arrows[raw.rotate(d, i)]) for d in face for i in (0, 1)}
                mixed = max(participants) >= 3
                legal_ii = PRIOR["PRIOR"]["PRIOR"]["admissible_deletion"](twins, arrows, face)
                legal_iii = raw.normalize_triangle(face) is not None
                row.update({
                    "crossing_signs": [raw.crossing_sign(arrows, d & ~3) for d in face],
                    "edge_height_parities": [[d & 1, twins[d] & 1] for d in face],
                    "components": [COMPONENTS[i - 1] for i in sorted(participants)],
                    "legal_mixed_III": mixed and legal_iii, "legal_mixed_II": mixed and legal_ii,
                })
                if len(face) == 3:
                    row["incident_strands"] = record_branches(chart, face, views, slots, marks, intervals)
            rows.append(row)
        near_faces[region] = rows
    rim, all_visits, ends, counts = {}, [], [], []
    for key in CONVENTIONS:
        view, mapping = views[key], slots[key]
        rim[key] = [[{"directed_edge": [show(mapping[d]), show(view[0][mapping[d]])],
                      **edge_material(view, mapping[d], marks, intervals, key)} for d in path] for path in sides]
    for path in sides:
        visits, columns = [], Counter()
        for d in path[:-1]:
            mate = twins[d]
            end, = {raw.rotate(mate, 1), raw.rotate(mate, -1)} & internal
            ends.append(end)
            pure, spectator = (COMPONENTS[abs(arrows[x]) - 1] for x in (mate, end))
            assert pure in COMPONENTS[:2] and spectator in COMPONENTS[2:]
            condition = "below" if mate & 1 else "above"
            sign = raw.crossing_sign(arrows, mate & ~3)
            columns[spectator, condition] += sign
            visits.append({
                "crossing": mate // 4, "sign": sign, "pure_component": pure, "spectator_component": spectator,
                "spectator_relative_to_pure": condition,
                **{key: {"incoming_pure_dart": show(slots[key][mate]), "interior_spectator_dart": show(slots[key][end])}
                   for key in CONVENTIONS},
            })
        all_visits.append(visits)
        counts.append([columns[c, h] for c in COMPONENTS[2:] for h in ("above", "below")])
    arcs = REGION["arc_paths"](twins, arrows, internal, ends)
    return {
        "saved_stage_index": 16, "saved_pure_face": saved_face,
        "corners": {key: [show(slots[key][d]) for d in corners] for key in CONVENTIONS},
        "corner_signs": [raw.crossing_sign(arrows, c & ~3) for c in corners],
        "side_lengths": list(map(len, sides)), "rim": rim, "rim_visits": all_visits,
        "signed_visit_columns": ["m above", "m below", "gamma_u above", "gamma_u below"],
        "signed_visit_sums": counts, "literal_pure_II_exposed": cycle(tuple(corners)) in inside,
        "interior_crossings": internal_crossings, "interior_spectator_arcs_raw": arcs,
        **near_faces,
    }


def level(chart, views, slots, marks, intervals, stage, pure_lookup, saved_face, labels):
    for key in CONVENTIONS:
        raw.check_arrows(*views[key])
    inventory = MARKED["inventory"](chart, marks, "raw")
    assert inventory == MARKED["inventory"](views["normalized"], marks, "normalized")
    return {
        "stage_index": 15, "joint_crossings": len(chart[0]) // 4, "joint_darts": len(chart[0]),
        "pure_projection": PRIOR["PRIOR"]["projection"](chart, labels, stage, 15),
        **{f"endpoint_{key}": MARKED["emit"](view) for key, view in views.items()},
        "raw_to_normalized_slot_rotations": [[d // 4, slots["normalized"][d] % 4] for d in sorted(chart[0]) if d % 4 == 0],
        "raw_to_pure": [[show(d), show(p)] for p, d in sorted(pure_lookup.items())],
        "marks": marks, "lower_attaching_intervals": intervals, **inventory,
        "signed_invariants": MARKED["invariants"](chart[1]),
        "move17_support": support(chart, pure_lookup, saved_face, views, slots, marks, intervals),
    }


def replay():
    word, signed_word, movie, feet = read_inputs()
    incoming, signed = word["endpoint"], signed_word["levels"][-1]
    assert incoming["stage_index"] == signed["stage_1_index"] == 15
    assert incoming["marks"] == signed["marks"]
    assert all(incoming["lower_attaching_intervals"][name][key] == signed["attaching_intervals"][name][key]
               for name in incoming["lower_attaching_intervals"] for key in CONVENTIONS)
    before = raw.initial(incoming["endpoint_raw"])
    old_views, old_slots = charts_and_slots(before)
    assert old_views["normalized"] == raw.initial(incoming["endpoint_normalized"]) == raw.initial(signed["normalized_chart"])
    stages = movie["search"]["moves"]
    stage = stages[15]["diagram"]
    saved_face, = stages[16]["supporting_faces"]
    assert len(stages) == 17 and stages[16]["move"] == ["RII", 8, [8, 10]]
    pure = MARKED["parse"](stage)
    pure_lookup = {pack(p): pack(d) for d, p in incoming["raw_to_pure"]}
    cross_map = signed["stage_to_raw_chart"]
    labels = {old: new for old, new, _ in cross_map}
    assert MARKED["projection"](before, pure, cross_map)[0] == pure_lookup
    previous = level(before, old_views, old_slots, incoming["marks"], incoming["lower_attaching_intervals"],
                     stage, pure_lookup, saved_face, labels)
    support_before = previous["move17_support"]
    assert support_before["side_lengths"] == [14, 6]
    assert {cycle(tuple(map(pack, f["raw"]["face"]))) for f in support_before["interior"]} == {
        cycle(tuple(map(pack, f))) for f in signed_word["terminal_support"]["raw_interior_faces"]
    }
    assert {cycle(tuple(map(pack, f["raw"]["face"]))) for f in support_before["whole_edge_collar"]} == {
        cycle(tuple(map(pack, f))) for f in signed_word["terminal_support"]["raw_side_neighbor_faces"]
    }
    assert cycle(FACE) in {cycle(tuple(map(pack, row["raw"]["face"]))) for row in support_before["interior"]}
    first_local = record_branches(before, FACE, old_views, old_slots, previous["marks"], previous["lower_attaching_intervals"])
    assert [(row["component"], row["height"]) for row in first_local] == [
        ("I0", "bottom"), ("I1", "top"), ("m", "middle"),
    ]
    assert [raw.crossing_sign(before[1], d & ~3) for d in FACE] == [-1, 1, -1]
    assert [site["mark"] for row in first_local for edge in row["raw"] for site in edge["sites"]] == [
        "Rminus", "disk-2", "Pplus",
    ]
    assert not any(edge["closed_feet"] for row in first_local for edge in row["raw"])

    after, forward = checked_flip(before, FACE)
    inverse_face = tuple(d ^ 2 for d in FACE)
    recovered, inverse = checked_flip(after, inverse_face)
    assert recovered == before and all(inverse[e] == d for d, e in forward.items())
    new_views, new_slots = charts_and_slots(after)
    maps, inverses, map_rows, inverse_rows = {}, {}, {}, {}
    for key in CONVENTIONS:
        maps[key] = {old_slots[key][d]: new_slots[key][e] for d, e in forward.items()}
        inverses[key] = {new_slots[key][d]: old_slots[key][e] for d, e in inverse.items()}
        face = tuple(old_slots[key][d] for d in FACE)
        reverse_face = tuple(new_slots[key][d] for d in inverse_face)
        assert checked_flip(old_views[key], face) == (new_views[key], maps[key])
        assert checked_flip(new_views[key], reverse_face) == (old_views[key], inverses[key])
        map_rows[key] = [[show(d), show(e)] for d, e in sorted(maps[key].items()) if d != e]
        inverse_rows[key] = [[show(d), show(e)] for d, e in sorted(inverses[key].items()) if d != e]
    assert MARKED["projection"](after, pure, cross_map)[0] == pure_lookup
    assert previous["pure_projection"]["stage_to_raw_chart"] == cross_map
    lookups = [{key: {p: slots[key][d] for p, d in pure_lookup.items()} for key in CONVENTIONS}
               for slots in (old_slots, new_slots)]
    marks = MARKED["move_rows"](incoming["marks"], old_views, new_views, maps)
    assert MARKED["move_rows"](marks, new_views, old_views, inverses) == incoming["marks"]
    refs = feet["inverse_levels_17_through_5"]["16"]
    intervals, contacts = MARKED["attachments"](incoming["lower_attaching_intervals"], marks, new_views, maps, pure, lookups[1], refs)
    restored, restored_contacts = MARKED["attachments"](intervals, incoming["marks"], old_views, inverses, pure, lookups[0], refs)
    assert restored == intervals == incoming["lower_attaching_intervals"]
    assert contacts == restored_contacts and {r["mark"] for r in contacts} == {"Lminus"}
    current = level(after, new_views, new_slots, marks, intervals, stage, pure_lookup, saved_face, labels)
    for key in ("joint_crossings", "joint_darts", "pure_projection", "signed_invariants", "cyclic_orders", "coincidences",
                "ordered_open_intervals", "disk_unsigned_intersections", "disk_algebraic_intersections"):
        assert current[key] == previous[key], key
    assert current["joint_crossings"] == 87 and current["joint_darts"] == 348
    assert current["pure_projection"]["checked_darts"] == 48 and current["pure_projection"]["matched_both_arrows"]
    support_after = current["move17_support"]
    assert support_after["side_lengths"] == [13, 5]
    assert (len(support_after["interior"]), len(support_after["whole_edge_collar"])) == (9, 18)
    assert not support_after["literal_pure_II_exposed"]
    assert len(support_after["interior_spectator_arcs_raw"]) == 8 and not support_after["interior_crossings"]
    strands, germs = ordered_strands(before, after, FACE, forward, old_views, new_views, old_slots, new_slots, previous, current)
    changed = [old["mark"] for old, new in zip(incoming["marks"], marks, strict=True) if old != new]
    assert changed == ["Pplus", "Rminus", "disk-2"]
    return {
        "task": "SSR-E03bw", "date": "2026-11-30", "timezone": "America/New_York",
        "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
        "request_baseline": "9e102441525e", "source_sha256": sha256(Path(__file__).read_bytes()).hexdigest(),
        "input_sha256": INPUTS,
        "helper_sha256": {name: sha256((BASE / name).read_bytes()).hexdigest() for name in SOURCES},
        "ordered_components": COMPONENTS, "handle_framings": [["m", 3], ["gamma_u", 0], ["gamma_l", 0]],
        "retained_lineage": signed_word["retained_lineage"],
        "operation": {
            "kind": "mixed RIII", "region": "interior",
            "support": {k: [show(old_slots[k][d]) for d in FACE] for k in CONVENTIONS},
            "inverse_support": {k: [show(new_slots[k][d]) for d in inverse_face] for k in CONVENTIONS},
            "crossing_signs_in_support_order": [-1, 1, -1],
            "strand_subedge_correspondences": strands, "fixed_exterior_germs": germs,
            "directed_affine_parameter": "t -> t in printed direction; the mate reads 1-t",
            "forward_dart_map_nonidentity_rows": map_rows, "inverse_dart_map_nonidentity_rows": inverse_rows,
            "exact_inverse_on_both_joint_conventions_and_material": True,
            "changed_names": changed, "foot_endpoint_contacts": contacts,
        },
        "levels": [previous, current],
    }


if __name__ == "__main__":
    print(json.dumps(replay(), sort_keys=True, separators=(",", ":")))
