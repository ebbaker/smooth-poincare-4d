"""Replay the two sides of the fixed single-Y tongue graph."""

from fractions import Fraction as Q
from hashlib import sha256
import json
from pathlib import Path
import runpy


BASE = Path(__file__).resolve().parents[1]
AUDIT = runpy.run_path(str(BASE / "row1_dot_curtain_check/replay.py"))
FAN = runpy.run_path(str(BASE / "row1_pierced_surface/replay.py"))
pack = AUDIT["pack"]
show = AUDIT["show"]
read = AUDIT["read"]
interval = FAN["cyclic_interval"]
SPOKE = ((20, 1), (3, 0))
TIP = Q(3, 8)


def marked_edge(edge, parameter):
    return {"edge": list(edge), "parameter": (parameter.numerator, parameter.denominator)}


def excursions(chart, faces, normals, right, boundary, name, visits, closed):
    pins = [v for v in visits if v // 4 in boundary and boundary[v // 4] != v]
    ends = pins[1:] + (pins[:1] if closed else [])
    rows = {}
    for a, b in zip(pins, ends):
        route = interval(visits, a, b)
        if not closed:
            assert visits.index(a) < visits.index(b)
        edges = [(d ^ 2, e) for d, e in zip(route, route[1:])]
        side = "R" if faces[a ^ 2] in right else "L"
        assert all(chart.twin[d] == e and (faces[d] in right) == (faces[e] in right) == (side == "R")
                   for d, e in edges)
        assert (faces[a] in right) != (side == "R") and (faces[b ^ 2] in right) != (side == "R")
        heights = tuple(1 if v % 2 or (name == "m" and v == pack((3, 0))) else -1 for v in (a, b))
        disk_normal = -1 if side == "R" else 1
        sign = disk_normal * (heights[1] - heights[0]) // 2
        projected_edges = [
            {"edge": tuple(map(show, (d, e))), "lobe_normal": normals[d]} for d, e in edges
        ]
        if name == "m" and a == pack((3, 0)):
            projected_edges.insert(0, {"edge": SPOKE, "lobe_normal": -1,
                                       "interval": [(3, 8), (1, 1)]})
        if name == "m" and b == pack((3, 0)):
            assert projected_edges[-1] == {"edge": SPOKE, "lobe_normal": -1}
            projected_edges[-1]["interval"] = [(0, 1), (3, 8)]
        key = f"{name}:{a // 4}-{b // 4}"
        rows[key] = {"side": side, "pins_in_order": list(map(show, (a, b))),
                     "pin_gaps_in_order": heights, "forced_sign_if_one_crossing": sign,
                     "projected_edges_in_order": projected_edges}
    return rows


def main():
    sources = (
        "../../../research-progress/handoffs/REQUEST_SSR_E03_DRILLED_Y_20261201.md",
        "row1_pierced_surface/replay.py",
        "row1_dot_curtain_check/replay.py",
    )
    hashes = {p: sha256((BASE / p).read_bytes()).hexdigest() for p in sources}
    normal = read("row1_move4_face_replay/receipt.json")
    chart = AUDIT["Chart"](normal["spherogram_endpoint"], AUDIT["UPPER"])
    faces, sizes = AUDIT["chart_faces"](chart.twin)
    normals = AUDIT["projection_lobes"](chart)
    fan = FAN["fan"](chart, normals, faces, show, pack)
    old = list(map(pack, fan["old_entries_in_projection"]))
    cap = list(map(pack, fan["reverse_cap_entries_in_printed_slots"]))
    boundary = {d // 4: d for d in old[1:-1] + cap[1:-1]}
    right = set(map(pack, fan["right_domain_face_minima"]))
    assert len(right) == 35 and len(sizes) - len(right) == 20
    assert show(boundary[3]) == (3, 3)
    spoke_start, spoke_end = map(pack, SPOKE)
    assert chart.twin[spoke_start] == spoke_end
    assert normals[spoke_start] == normals[spoke_end] == -1
    assert faces[spoke_start] not in right and faces[spoke_end] not in right
    assert normals[spoke_end ^ 2] == 0 and faces[spoke_end ^ 2] in right
    assert [normals[4 * 3 + s] for s in (0, 3)] == [-1, -1]
    lens = AUDIT["walk"](pack((3, 0)), lambda d: chart.twin[AUDIT["shift"](d, 1)])
    assert list(map(show, lens)) == [(3, 0), (20, 0)]
    assert [chart.name(d) for d in lens] == ["m", "I1"]
    assert [normals[d] for d in lens] == [-1, -1]
    assert chart.twin[pack((20, 0))] == pack((3, 1))
    assert chart.sign[20] == chart.sign[3] == 1
    initial = read("row1_cap2_upper_disk/transport/receipt.json")
    disk = read("row1_cap2_upper_disk/receipt.json")
    levels = {pack(d): h for d, h in disk["full"]["witnesses"][0]["heights"]}
    marks = AUDIT["read_marks"](initial["initial"]["marks"], "normalized")
    assert marks["disk-6"] == (spoke_start, spoke_end, Q(1, 2))
    assert (levels[spoke_start ^ 2], levels[spoke_end]) == (1, -1)
    collar_height = Q(1, 32)
    assert 0 < collar_height < 1 - 2 * TIP
    d, e, _ = marks["disk-3"]
    f, g, _ = marks["disk-2"]
    complement = chart.visits(d, f)
    assert complement[0] == e and chart.twin[complement[-1] ^ 2] == g
    rows = {}
    for name, visits, closed in (("m", chart.cycles["m"], True),
                                 ("gamma_u", chart.cycles["gamma_u"], True),
                                 ("I0", complement, False)):
        rows.update(excursions(chart, faces, normals, right, boundary, name, visits, closed))

    given = {
        "m:8-20": (((8, 2), (20, 3)), Q(1, 2), "R", -1),
        "m:3-5": (SPOKE, Q(7, 16), "R", 1),
        "m:17-22": (((17, 1), (54, 0)), Q(1, 16), "R", 1),
        "m:18-47": (((15, 1), (47, 0)), Q(1, 2), "L", -1),
        "m:48-17": (((52, 3), (17, 3)), Q(15, 16), "L", 1),
        "m:22-2": (((22, 2), (2, 1)), Q(1, 2), "L", 1),
        "I0:33-1": (((33, 2), (6, 3)), Q(1, 4), "R", -1),
        "I0:1-29": (((28, 2), (36, 1)), Q(1, 2), "L", -1),
        "I0:35-25": (((40, 2), (39, 3)), Q(3, 4), "L", 1),
    }
    assert {key for key, row in rows.items() if row["forced_sign_if_one_crossing"]} == given.keys()
    assert rows["m:20-3"]["pin_gaps_in_order"] == (1, 1)
    merged = ("m:8-20", "m:20-3", "m:3-5")
    assert [rows[name]["side"] for name in merged] == ["R", "L", "R"]
    merged_right_gaps = tuple(rows[name]["pin_gaps_in_order"][i] for i, name in enumerate(merged[::2]))
    assert merged_right_gaps == (-1, -1)
    forced_after_lens = {
        side: sorted(name for name, row in rows.items()
                     if row["side"] == side and row["forced_sign_if_one_crossing"] and name not in merged)
        for side in ("R", "L")
    }
    assert forced_after_lens["R"] == ["I0:33-1", "m:17-22"]
    upper_pins = rows["gamma_u:43-44"]
    assert upper_pins["side"] == "R" and upper_pins["pin_gaps_in_order"] == (-1, -1)
    upper_edges = [((43, 2), (42, 1)), ((42, 3), (41, 0)), ((41, 2), (44, 0))]
    assert [row["edge"] for row in upper_pins["projected_edges_in_order"]] == upper_edges
    assert [row["lobe_normal"] for row in upper_pins["projected_edges_in_order"]] == [0, 1, 0]
    upper_edge = upper_edges[1]
    assert marks["disk-7"] == (*map(pack, upper_edge), Q(1, 2))
    assert (levels[pack((42, 1))], levels[pack((41, 0))]) == (1, -1)
    lobe_path = [(31, 3), (0, 3), (2, 2)]
    path_edges = [((31, 3), (38, 3)), ((31, 2), (22, 0))]
    assert faces[pack(upper_edge[1])] == pack(lobe_path[0])
    for edge, u, v in zip(path_edges, lobe_path, lobe_path[1:]):
        d, e = map(pack, edge)
        assert chart.twin[d] == e and (faces[d], faces[e]) == (pack(u), pack(v))
        assert normals[d] == normals[e] == 1 and {faces[d], faces[e]} <= right
    collar_edge = ((22, 1), (2, 2))
    d, e = map(pack, collar_edge)
    assert chart.twin[d] == e and e ^ 2 in cap and d in cap
    assert normals[e] == 1 and faces[e] == pack(lobe_path[-1])
    assert TIP < given["m:3-5"][1] < marks["disk-6"][2]
    assert 0 < given["I0:33-1"][1] < marks["disk-4"][2]
    assert marks["disk-1"][2] < given["I0:35-25"][1] < 1
    assert marks["disk-4"][0] ^ 2 in chart.cycles["I0"]
    opposite_dot = chart.visits(marks["disk-4"][0], marks["disk-1"][0])
    i, j = map(opposite_dot.index, map(pack, ((1, 3), (29, 0))))
    assert interval(chart.cycles["I0"], pack((1, 3)), pack((29, 0))) == opposite_dot[i:j + 1]

    rotations = dict(normal["raw_to_spherogram_slot_rotations"])
    for key, (edge, t, side, sign) in given.items():
        row = rows[key]
        assert row["side"] == side and row["forced_sign_if_one_crossing"] == sign
        support, = [r for r in row["projected_edges_in_order"] if r["edge"] == edge]
        low, high = map(lambda p: Q(*p), support.get("interval", [(0, 1), (1, 1)]))
        assert low < t < high
        row["chosen_graph_hit"] = marked_edge(edge, t)
        raw_first, raw_last = [(c, (s - rotations.get(c, 0)) % 4) for c, s in edge]
        initial["initial"]["marks"].append(
            {"mark": key, "dart_raw": raw_first, "mate_raw": raw_last,
             "fraction": (t.numerator, t.denominator)})

    source = read("row1_move17_signed/preparation.json")
    transported, pre, _, checkpoints = AUDIT["transport"](initial, source["endpoint"])
    strip = read("row1_lower_strip/receipt.json")
    final = AUDIT["Chart"](strip["chart_in_raw_slots_and_inherited_printed_arrows"], AUDIT["LOWER"])
    cut_edges = {frozenset(map(pack, row["from_to_raw"])): row
                 for row in strip["fourteen_actual_rail_crossings"]}
    assert len(final.twin) == 512 and sum(row["operations"] for row in checkpoints.values()) == 132
    probes = {}
    for key in given:
        d, e, t = transported[key]
        assert pre[d] == e
        cut = cut_edges.get(frozenset((d, e)))
        if cut is not None:
            raw_start, raw_end = map(pack, cut["from_to_raw"])
            boundaries = [Q(0), *[Q(*pair) for pair in cut["along_edge_fractions"]], Q(1)]
            if d == raw_end:
                boundaries = [1 - bound for bound in reversed(boundaries)]
            else:
                assert d == raw_start
            pieces = []
            start = d
            for low, high in zip(boundaries, boundaries[1:]):
                end = final.twin[start]
                if low < t < high:
                    pieces.append((start, end, (t - low) / (high - low)))
                start = end ^ 2
            assert end == e
            (d, e, t), = pieces
        assert final.twin[d] == e
        component = final.name(d)
        assert component == ("m" if key.startswith("m:") else "U0")
        probes[key] = {**AUDIT["format_mark"]((d, e, t)), "old_edge_rail_cut": cut is not None,
                       "component": component, "sign": given[key][3]}
    inherited = read("row1_dot_curtain_check/receipt.json")
    assert len(inherited["postband"]["marks"]) == 21
    assert inherited["postband"]["old_darts_recovered"] == 436
    assert inherited["same_disk_count_and_printed_sum_U0_U1_m_gamma_u_gamma_l"] == [
        [2, 0], [2, 0], [2, 0], [1, -1], [0, 0]]
    return {
        "task": "SSR-E03dc",
        "input_head": "6945e9e9c890",
        "date": "2026-12-01 America/New_York",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra",
        "exact_serving_telemetry": "unavailable",
        "input_sha256": {**hashes, **AUDIT["HASHES"]},
        "move4": {
            "original_face_counts_R_L": (35, 20),
            "anchor_reverse_cap_printed_dart": (3, 3),
            "negative_lobe_transferred_from_L_to_R": True,
            "tip_crossing": marked_edge(SPOKE, TIP),
            "tip_height_and_trefoil_height": ((1, 32), (1, 4)),
            "supported_excursions": rows,
            "trefoil_bounds_R_L": (3, 3),
            "dotted_bounds_R_L_excluding_corner_germs": (1, 2),
        },
        "type_II_at_20_and_tip": {
            "full_chart_face_word": list(map(show, lens)),
            "bounding_edge_components": [chart.name(d) for d in lens],
            "lobe_normal": -1,
            "reverse_collar_signs_at_20_and_tip": (-1, 1),
            "m_above_K_at_both_pins": True,
            "merged_right_excursion": {
                "new_name": "m:8-5", "old_excursions": merged,
                "new_pin_gaps": merged_right_gaps,
            },
            "remaining_forced_excursions": forced_after_lens,
        },
        "D_clear_relative_graph_upper_check": {
            "side": "R",
            "gamma_projection_route": upper_edges,
            "puncture_7": marked_edge(upper_edge, Q(1, 2)),
            "lobe_normal": 1,
            "lobe_face_path_from_puncture_7": lobe_path,
            "cross_edges_along_path": path_edges,
            "reverse_collar_edge_at_end_of_path": collar_edge,
            "endpoint_gaps_at_43_and_44": (-1, -1),
            "upper_heights_at_42_puncture_7_41": (1, 0, -1),
            "gaps_at_42_and_puncture_7_if_below_D": (1, 1),
            "required_signs_before_42_and_after_puncture_7": (-1, 1),
            "at_least_two_geometric_upper_passages": True,
        },
        "postband": {
            "chosen_probe_images": probes,
            "probe_edges_cut_by_the_lower_rails": [name for name, row in probes.items() if row["old_edge_rail_cut"]],
            "transported_signed_darts_before_surgery": 436,
            "postband_signed_darts": 512,
            "inherited_mark_names": sorted(inherited["postband"]["marks"]),
            "both_seams": inherited["postband"]["seams"],
            "original_disk_counts_and_printed_sums_U0_U1_m_gamma_u_gamma_l":
                inherited["same_disk_count_and_printed_sum_U0_U1_m_gamma_u_gamma_l"],
            "handles": inherited["retained_handles"],
            "ribbon_movie": inherited["ribbon_movie"],
        },
        "scope": "Lower bounds for the two fixed graph sides. Probe transport is local, "
                 "and neither the full graph nor the rail clearance was replayed.",
    }


if __name__ == "__main__":
    print(json.dumps(main(), indent=2))
