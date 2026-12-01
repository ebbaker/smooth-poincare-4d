"""Replay the selected SSR-E03by word as exact signed affine material maps."""

from collections import Counter
from hashlib import sha256
from itertools import permutations, product
import argparse
import json
from pathlib import Path
import runpy

import search as S

HERE, BASE = S.HERE, S.BASE
M, raw = S.M, S.raw
show, pack = S.show, S.pack
MARKED = runpy.run_path(str(BASE / "row1_move9_marks/replay.py"))
ATTACHMENT = runpy.run_path(str(BASE / "row1_move12_marks/replay.py"))
MATERIAL = runpy.run_path(str(BASE / "row1_move8_marks/replay.py"))
BANDS = runpy.run_path(str(BASE / "row1_move5_feet/replay.py"))
DIGESTS = (
    "row1_move16_preparation/prepare.py", "row1_move15_marks/replay.py", "row1_move9_faces/search.py",
    "row1_move3_search/search.py", "row1_move8_marks/replay.py", "row1_move9_marks/replay.py",
    "row1_move12_marks/replay.py", "row1_move5_feet/replay.py",
)
Piece = MARKED["Piece"]
ratio, edge = MARKED["ratio"], MARKED["edge"]
conventions = ("raw", "normalized")


def marked_material(state, final):
    chart, points, bounds = state
    slots, normalized = M["normalized"](chart)
    views = {"raw": chart, "normalized": normalized}
    reindex = {"raw": {d: d for d in chart[0]}, "normalized": slots}
    rows = []
    for original, (dart, t) in zip(S.origin["marks"], points, strict=True):
        row = dict(original, fraction_from_dart_to_mate=ratio(t))
        for key, view in views.items():
            d = reindex[key][dart]
            row.update({f"dart_{key}": show(d), f"mate_{key}": show(view[0][d])})
            assert view[1][d] == original["signed_component"]
        rows.append(row)
    assert all(M["inventory"](view, rows, key) == S.inventory_reference for key, view in views.items())
    assert Counter(row["kind"] for row in rows) == {"port": 12, "puncture": 7, "foot": 2}
    kept, lookup = (S.surviving_bases, S.surviving) if final else (S.bases, S.lookup)
    intervals = {}
    for name, idx, ref, limits in zip(S.foot_names, S.foot_ids, S.references[final], bounds, strict=True):
        dart, t = points[idx]
        start, finish = (lookup[pack(ref[k])] for k in ("dart", "mate"))
        path, end = raw.side(chart[0], start, kept)
        assert end == finish and dart in path and all(chart[1][d] == -1 for d in path)
        assert 2*t == sum(limits)
        row = {"pure_edge_in_printed_direction": [ref["dart"], ref["mate"]]}
        for key, view in views.items():
            ids = reindex[key]
            row[key] = [{
                "directed_joint_edge": edge(view, ids[dart]),
                "closed_joint_interval": list(map(ratio, limits)),
                "closed_pure_interval": [[5, 12], [7, 12]],
            }]
            row[f"{key}_receiving_path"] = [edge(view, ids[d]) for d in path]
        intervals[name] = row
    assert S.receiving(state, final)
    return views, reindex, rows, intervals


def marked_inverses(before, after, op):
    kind, support = op
    if kind == "III":
        target, strands, germs, dart_map = M["triangle"](before, support)
        assert target == after
        inverse = tuple(d ^ 2 for d in support)
        restored, _, _, reverse = M["triangle"](after, inverse)
        assert restored == before and all(reverse[e] == d for d, e in dart_map.items())
        maps = {d: [Piece(S.full, e, S.full)] for d, e in dart_map.items()}
        detail = {"first_central_last_subedges": strands, "fixed_exterior_germs": germs}
        return maps, {"kind": "III", "face": list(map(show, inverse))}, detail

    if kind == "birth":
        added = set(support[2:])
        inverses = [f for f in raw.walk_faces(after[0]) if {d & ~3 for d in f} == added
                    and S.R["admissible_deletion"](*after, f) and raw.delete_two(*after, f) == before]
        inverse, = inverses
        maps, ports = MARKED["birth_intervals"](before, after, support[:2], added, {})
        assert all(p["birth_sites_from_ordered_dart"] == [[1, 2], [3, 4]] for p in ports)
        detail = {"ports": ports, "new_signs": [[b // 4, M["sign"](after[1], b // 4)] for b in sorted(added)]}
        assert sum(sign for _, sign in detail["new_signs"]) == 0
        return maps, {"kind": "delete", "face": list(map(show, inverse)),
                      "undo_merge_uses_forward_port_cuts": [[1, 2], [3, 4]]}, detail

    compressed, strands = MATERIAL["deletion_intervals"](before, after, support)
    assert len(strands) == 2
    maps = {d: [Piece(S.full, e, (low, high))] for d, (e, low, high) in compressed.items()}
    removed = sorted({u & ~3 for u in support})
    exterior = {before[0][u] for base in removed for u in range(base, base + 4)
                if before[0][u] & ~3 not in removed}
    for face in raw.walk_faces(after[0]):
        for over, under in permutations([d for d in face if d in exterior], 2):
            if after[0][over] == under:
                continue
            for first, second in permutations(removed):
                restored = raw.insert_two(*after, over, under, first, second)
                for i, j in product((0, 2), repeat=2):
                    ids = {d: d ^ (i if d & ~3 == first else j if d & ~3 == second else 0)
                           for d in restored[0]}
                    if ({ids[d]: ids[e] for d, e in restored[0].items()},
                            {ids[d]: arrow for d, arrow in restored[1].items()}) == before:
                        inverse = {"kind": "birth", "face": list(map(show, face)),
                                   "ports": list(map(show, (over, under))), "labels": [first // 4, second // 4],
                                   "slot_rotations": [i, j], "cuts": [[1, 3], [2, 3]]}
                        detail = {"first_central_last_subedges": [{
                            "before": [edge(before, d) for d in strand], "after": edge(after, dart),
                            "signed_arrow": after[1][dart],
                        } for strand, dart in strands]}
                        return maps, inverse, detail
    raise ValueError("No exact inverse birth for the selected deletion")


def changes(before, after, old_views, new_views, old_ids, new_ids, maps, old_rows, old_intervals, new_rows, new_intervals):
    info = {}
    for key in conventions:
        source, target = old_views[key], new_views[key]
        alternate = {old_ids[key][d]: [Piece(p.source, new_ids[key][p.dart], p.target) for p in ps]
                     for d, ps in maps.items()}
        inverse = MARKED["inverse_map"](source, target, alternate)
        points = [MATERIAL["coordinates"]({"marks": rows}, key) for rows in (old_rows, new_rows)]
        assert MARKED["map_points"](source, target, alternate, points[0]) == points[1]
        assert MARKED["map_points"](target, source, inverse, points[1]) == points[0]
        for departure, arrival, chart, mapping in (
                (old_intervals, new_intervals, target, alternate),
                (new_intervals, old_intervals, source, inverse)):
            result = ATTACHMENT["transfer_attachments"]({"pack": pack, "marked": MARKED},
                                                        {key: chart}, {key: mapping}, departure)
            assert all(result[name][key] == arrival[name][key] for name in result)
        info[key] = {"forward": ATTACHMENT["affine_report"](MARKED, source, target, alternate),
                     "inverse": ATTACHMENT["affine_report"](MARKED, target, source, inverse)}
    return info


def retained_movie():
    current = raw.read(BASE / "row1_move15_marks/receipt.json")["retained_movie_context"]
    two = raw.read(BASE / "row1_movie/stage_2.json")
    assert S.movie["input"] == two["input"]
    assert current["band_data"] == S.movie["input"]["bands"]
    assert current["interstage_moves"] == [m["move"] for m in S.movie["search"]["moves"]]
    assert current["stage_2_moves"] == [m["move"] for m in two["search"]["moves"]]
    assert current["cap_closure_order"] == ["U1", "U2", "U0"]
    assert current["cap_closures"] == [[5, [1]], [8, [2]], [9, [0]]]
    assert current["cap_lineage"]["retained_framings"] == {"m": 3, "gamma_u": 0, "gamma_l": 0}
    assert current["cap_lineage"]["reference_closed_handle_counts"] == [1, 3, 3, 0, 1]
    assert current["signed_endpoint_map"] == S.movie["search"]["endpoint_maps"][0]
    return current


def signed_endpoint(chart, intervals, lineage):
    """Compare every dart and arrow through the saved endpoint map."""
    endpoint = S.movie["search"]["endpoint"]
    stored = S.movie["input"]["stored_intermediate"]
    witness = lineage["signed_endpoint_map"]
    mapped = BANDS["signed_endpoint_map"](BANDS["Diagram"](endpoint), BANDS["Diagram"](stored), witness)
    std = {pack(d): pack(e) for d, e in mapped.items()}
    lookup = S.surviving
    pure_twins, arrows = S.pure[1]
    assert M["parse"](endpoint) == S.pure[1]
    assert set(std) == set(lookup) and len(std) == 40
    stored_twins, stored_arrows = M["parse"](stored)
    assert set(std.values()) == set(stored_twins)
    raw_twins, raw_arrows = chart
    table = []
    for saved, raw_dart in sorted(lookup.items()):
        mapped_mate = std[pure_twins[saved]]
        path, end = raw.side(raw_twins, raw_dart, S.surviving_bases)
        assert end == lookup[pure_twins[saved]] and stored_twins[std[saved]] == mapped_mate
        source_arrow = arrows[saved]
        i, multiplier = witness["component_images_and_arrow_multipliers"][abs(source_arrow)-1]
        assert stored_arrows[std[saved]] == (i + 1) * multiplier * (1 if source_arrow > 0 else -1)
        assert all(raw_arrows[d] == source_arrow for d in path)
        table.append({"raw_joint_dart": show(raw_dart), "stage_1_index_16_dart": show(saved),
                      "stored_intermediate_dart": show(std[saved]), "joint_signed_arrow": source_arrow,
                      "stored_signed_arrow": stored_arrows[std[saved]]})
    saved_slots = witness["band_slotted_path_on_endpoint"]
    assert [show(std[pack(d)]) for d in saved_slots] == lineage["band_data"][1]["slots"]
    feet = []
    for name, expected in zip(S.foot_names, S.reference["lower_band_stored_feet_in_band_top_order"], strict=True):
        pure_edge = intervals[name]["pure_edge_in_printed_direction"]
        top = [show(std[pack(d)]) for d in pure_edge]
        assert top == [expected["dart"], expected["mate"]]
        feet.append({"name": name, "stored_lower_band_slot": top[0], "stored_receiving_edge": top,
                     "stage_1_index_16_receiving_edge": pure_edge, "complete_joint_foot": intervals[name]["raw"],
                     "stored_closed_interval": [[5, 12], [7, 12]]})
    return {"dart_correspondence": table, "checked_darts": len(table), "checked_arrows": 2, "ordered_lower_feet": feet}


def face_inventory(state, area, views, ids, marks, intervals):
    chart = state[0]
    twins, arrows = chart
    result = {}
    for tag, faces in (("interior", area[1]), ("whole_edge_collar", area[2])):
        rows = []
        for f in faces:
            legal = list(S.admissible_existing(state, (area[0], (f,), ())))
            signs = [[d // 4, M["sign"](arrows, d // 4)] for d in f]
            heights = sorted((d % 2) + (twins[d] % 2) for d in f) if len(f) == 3 else None
            rows.append({
                **{k: M["face_contacts"](tuple(ids[k][d] for d in f), views[k], marks, intervals, k)
                   for k in conventions}, "signs": signs, "triangle_strand_heights": heights,
                "admitted_existing_mixed_moves": [k for k, _ in legal],
            })
        result[tag] = rows
    return result | {"rim": [[edge(chart, u) for u in side] for side in area[0]],
                     "rim_lengths": list(map(len, area[0]))}


def snapshot(state, final=False):
    views, ids, rows, intervals = marked_material(state, final)
    for view in views.values():
        raw.check_arrows(*view)
        assert len(list(raw.walk_faces(view[0]))) == len(view[0]) // 4 + 2
    return {
        "stage_1_index": 15 + final, "joint_crossings": len(state[0][0]) // 4,
        **{f"endpoint_{key}": M["emit"](view) for key, view in views.items()},
        "marks": rows, "lower_attaching_intervals": intervals, **S.inventory_reference,
        "raw_to_pure": S.projection(state[0], final), "signed_invariants": S.initial_signed,
        "support": (None if final else face_inventory(state, S.neighborhood(state[0]), views, ids, rows, intervals)),
    }


def replay(word, complete=True):
    assert word[0] == S.first and all(kind != "pure" for kind, _ in word[:-1])
    assert complete == (word[-1][0] == "pure")
    assert len(word) <= 49 and sum(kind == "birth" for kind, _ in word) <= 12
    state = S.initial
    old_views, old_ids, old_rows, old_intervals = marked_material(state, False)
    assert old_rows == S.origin["marks"]
    steps = []
    for index, op in enumerate(word, 1):
        kind, support = op
        chart = state[0]
        area = S.neighborhood(chart)
        if kind == "birth":
            assert op in S.births(state, area)
            support_face, = [f for f in area[1] + area[2] if set(support[:2]) <= set(f)]
        else:
            assert S.cycle(support) in area[1] + area[2]
            support_face = S.cycle(support)
            if kind == "pure":
                assert S.literal(state, area) == op
            else:
                assert (kind, support_face) in S.admissible_existing(state, area)
        child = S.apply(state, op)
        final = kind == "pure"
        S.projection(child[0], final)
        assert M["invariants"](child[0][1]) == S.initial_signed
        maps, inverse_move, local = marked_inverses(chart, child[0], op)
        new_views, new_ids, new_rows, new_intervals = marked_material(child, final)
        affine = changes(chart, child[0], old_views, new_views, old_ids, new_ids, maps,
                         old_rows, old_intervals, new_rows, new_intervals)
        rim = list(map(len, S.neighborhood(child[0])[0])) if not final else None
        steps.append({
            "step": index, "move": S.P["encode"]([op])[0], "support_face_raw": list(map(show, support_face)),
            "support_face_normalized": [show(old_ids["normalized"][d]) for d in support_face],
            "support_region": "interior" if support_face in area[1] else "whole-edge exterior collar",
            "rim_before": list(map(len, area[0])), "rim_after": rim,
            "local_strands": local, "inverse_raw": inverse_move, "affine_maps": affine,
            "crossing_signs_before": [[d // 4, M["sign"](chart[1], d // 4)] for d in support_face]
                                      if kind != "birth" else [],
            "changed_material": [{"old": a, "new": b} for a, b in zip(old_rows, new_rows, strict=True)
                                 if a != b],
            "complete_feet_after": new_intervals, "joint_crossings_after": len(child[0][0]) // 4,
            "checked_projected_darts": 40 if final else 48, "matched_projected_arrows": 2,
            "exact_signed_chart_and_material_inverse": True,
        })
        state = child
        old_views, old_ids, old_rows, old_intervals = new_views, new_ids, new_rows, new_intervals
    lineage = retained_movie()
    return {
        "task": "SSR-E03by", "date": "2026-11-30", "timezone": "America/New_York",
        "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
        "request_baseline": "9e102441525e", "input_sha256": S.INPUTS,
        "source_sha256": {f.name: sha256(f.read_bytes()).hexdigest()
                          for f in (Path(__file__), Path(S.__file__))},
        "helper_sha256": {name: sha256((BASE / name).read_bytes()).hexdigest() for name in DIGESTS},
        "literal_pure_II_completed": complete, "initial": snapshot(S.initial), "steps": steps,
        "endpoint": snapshot(state, complete), "retained_movie": lineage,
        "signed_endpoint": signed_endpoint(state[0], old_intervals, lineage) if complete else None,
        "marked_geometric_scope": "Stage-1 relative Reidemeister isotopy on the regular three-sphere",
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("operations", type=Path)
    parser.add_argument("--prefix", action="store_true")
    args = parser.parse_args()
    record = json.loads(args.operations.read_bytes())
    operations = S.P["decode"](record["selected"] if isinstance(record, dict) else record)
    print(json.dumps(replay(operations, not args.prefix), separators=(",", ":")))
