"""Audit the inherited right disk's station, material, and lifted punctures."""

from collections import Counter, defaultdict
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent.parent / "02_standard_sphere_recognition/numerics/codex"
FILES = {
    "chart": ("row1_lower_strip/receipt.json",
              "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd"),
    "station": ("row1_lower_strip_check/receipt.json",
                "1c2e7635a89da3ef77c6bd88149fbf4360c94550c74a0643e03d5192d9332f8e"),
    "graph": ("row1_dot_graph/receipt.json",
              "427f9e519395c8eab7ff0b5c1c5178eccaf0fe47866f577fa5e5a126f1d66b9e"),
    "graph_check": ("row1_dot_graph_check/receipt.json",
                    "ed5005abafc8d190f7b8d99eebf0f59b4af8b13cdf5bddc65d9c51457c809bca"),
    "marks": ("row1_drilled_y_rim/receipt.json",
              "c467e4128661ab6785af9f215edba493f209699c8231aa60042be0338aeba1fb"),
    "cover": ("row1_drilled_y_global/receipt.json",
              "affb426b6a64090af0b3cb1fb2379f0ccc9e244110624466805fd7565419c3e2"),
}
SOURCES = {
    "row1_cap2_upper_disk/independent/replay.py":
        "f9017832a9446c041b164ec45faeb12533d4c699927a3047f885fa8a2af9cda4",
    "row1_dot_graph_check/replay.py":
        "eb7ffe1fcd4af536cb2ad31d9e3620db5262379f31c0f73fea29e60f349981b8",
}


def audit():
    for file, expected in SOURCES.items():
        assert sha256((BASE / file).read_bytes()).hexdigest() == expected, file
    data = {}
    for name, (file, expected) in FILES.items():
        content = (BASE / file).read_bytes()
        assert sha256(content).hexdigest() == expected, file
        data[name] = json.loads(content)
    raw, station, inherited_marks = (data[name] for name in ("chart", "station", "marks"))
    ordered = raw["ordered_components"]
    chart = raw["chart_in_raw_slots_and_inherited_printed_arrows"]
    parser = runpy.run_path(str(BASE / "row1_cap2_upper_disk/independent/replay.py"))
    checker = runpy.run_path(str(BASE / "row1_dot_graph_check/replay.py"))
    parser["chart_darts"].__globals__["COMPONENTS"] = tuple(ordered)
    mate, arrows, words = parser["chart_darts"](chart)
    rotate = parser["rotate"]
    side, face_counts = checker["region_by_corner"](mate, arrows, words["U2"], parser)
    assert len(mate) == 512 and face_counts == {"left": 102, "right": 28}

    rim = {dart[0] for dart in words["U2"]}
    axis = {dart[0] for dart in words["U1"]}
    assert len(rim) == len(words["U2"]) == 40 and len(axis) == len(words["U1"]) == 50
    assert rim.isdisjoint(axis)
    assert all(side[dart] == side[rotate(dart)] == "left" for dart in words["U1"])
    graph = data["graph"][0]
    assert (graph["side"], graph["dot_height"]) == ("right", None)
    control = checker["verify"](graph, ordered, rim, words, arrows, side, face_counts,
                                rotate, raw["raw_printed_linking_matrix"][2])
    assert json.loads(json.dumps(control)) == data["graph_check"]["results"][0]

    def clear_left(edge):
        a, b = map(tuple, edge)
        assert mate[a] == b and side[a] == side[b] == "left"
        assert a[0] not in rim and b[0] not in rim

    for drawer in raw["eight_face_disks"]:
        assert all(tuple(dart)[0] not in rim and side[tuple(dart)] == "left"
                   for dart in drawer)
    rails = {}
    for name, part in raw["rails_from_foot1_to_foot2_including_belt_crossings"].items():
        assert len(part) == 11
        for edge in part:
            clear_left(edge)
            assert arrows[tuple(edge[0])][0] == name
        rails[name] = {
            "foot_1_to_foot_2_edges": part,
            "printed_direction": station["raw_rail_direction_and_foot_endpoints"][name],
            "side": "left",
        }
    belt = words["gamma_l"]
    assert belt == ((138, 0), (140, 0), (141, 1), (139, 1))
    belt_corners = {dart[0]: [side[dart[0], i] for i in range(4)] for dart in belt}
    assert all(choices == ["left"] * 4 for choices in belt_corners.values())
    for a, b in zip(belt, belt[1:] + belt[:1]):
        clear_left((rotate(a), b))
    section_hits = {"U0": (((139, 2), (138, 1)), -1),
                    "U1": (((140, 1), (141, 2)), 1)}
    assert [sign for edge, sign in section_hits.values()] == (
        station["belt_sections"]["before"]["raw_intersection_signs_U0_U1_U2_m_gamma_u"][:2]
    )
    for name, ((a, b), _) in section_hits.items():
        assert mate[a] == b and arrows[a] == (name, -1) and arrows[b] == (name, 1)
    graph_inverse_seams = inherited_marks["physical_seams"]
    for foot, raw_foot in zip(graph_inverse_seams.values(), raw["feet"]):
        assert foot["closed_interval"] == raw_foot["input_closed_interval"]
        assert foot["original_edge"] == raw_foot["input_edge"]
        assert [foot[name] for name in ("low_join", "high_join")] == [
            loc["edge_from_old_germ"] for loc in raw_foot["junctions"]
        ]
        for edge in (foot["low_join"], foot["high_join"]):
            clear_left(edge)
        lower, upper = (Fraction(*p) for p in foot["closed_interval"])
        assert Fraction(*foot["original_center"]) == (lower + upper) / 2
        assert Fraction(*foot["center_on_inverse_seam"]) == Fraction(1, 2)

    # The high basing of the degree-zero component lies just after the named visit.
    signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"]))
    basings = data["cover"]["zero_sheet_outgoing_arcs"]
    underpass_levels, levels = {}, {}
    for name in ("U0", "U2", "m", "gamma_u"):
        word = words[name]
        start, = [i for i, entry in enumerate(word) if entry[0] == basings[name]]
        level = 0
        underpass_levels[name] = []
        for entry in word[start + 1:] + word[:start + 1]:
            label, slot = entry
            if label in axis and slot % 2 == 0:
                level += signs[label]
                underpass_levels[name].append((entry, signs[label], level))
            levels[entry] = level
        assert level == 0

    hits, hit_locations = [], {}
    counts_by_sheet = defaultdict(Counter)
    for name, entry, next_entry, num, denom, sign in graph["hits"]:
        edge = rotate(tuple(entry)), tuple(next_entry)
        assert mate[edge[0]] == edge[1] and side[edge[1]] == "right"
        assert arrows[edge[0]] == (name, -1) and arrows[edge[1]] == (name, 1)
        sheet = -levels[tuple(entry)]
        location = Fraction(num, denom)
        hits.append(dict(component=name, edge=edge, parameter=(num, denom), sign=sign,
                         based_spectator_level=levels[tuple(entry)], spectator_lift_at_disk_0=sheet))
        hit_locations[edge, location] = sign
        hit_locations[edge[::-1], 1 - location] = sign
        counts_by_sheet[name][sheet, sign] += 1
    assert len(hits) == 11
    assert counts_by_sheet == {
        "U0": Counter({(0, 1): 1, (0, -1): 1}),
        "m": Counter({(-1, -1): 2, (-1, 1): 1, (0, -1): 1, (0, 1): 1, (1, 1): 1}),
        "gamma_u": Counter({(-1, -1): 1, (-1, 1): 1, (0, -1): 1}),
    }

    marks = {}
    assert len(inherited_marks["physical_marks"]) == raw["inverse_on_named_sites"] == 21
    for name, mark in inherited_marks["physical_marks"].items():
        if "edge" not in mark:
            placement = "inverse seam center"
        else:
            a, b = map(tuple, mark["edge"])
            position = Fraction(*mark["parameter"])
            assert mate[a] == b and arrows[a][0] == mark["component"]
            if mark["component"] == "U2":
                placement = "boundary"
                assert {side[a], side[b]} == {"left", "right"}
            else:
                assert side[a] == side[b]
                assert ((a, b), position) not in hit_locations
                placement = f"{side[a]}, missed"
        marks[name] = dict(mark, disk_placement=placement)
    assert {n for n, m in marks.items() if m["disk_placement"] == "right, missed"} == {
        "Lplus", "Tminus", "disk-4"
    }
    retained = inherited_marks["band_and_move_reference"]
    assert retained["bands"] == ["23160407_2_1", "0a05_0_1"]
    assert [band["half_twists"] for band in retained["band_data"]] == [1, 1]
    assert len(retained["interstage_moves"]) == 17
    assert inherited_marks["cap_slots"] == raw["cap_slots"]
    assert raw["handle_counts"] == [1, 3, 3, 0, 1]

    return {
        "task": "E101",
        "baseline": "726be8d23549",
        "date": "2026-12-01",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra",
        "exact_serving_telemetry": "unavailable",
        "source_sha256": SOURCES | {file: digest for file, digest in FILES.values()},
        "component_order": ordered,
        "graph": control,
        "graph_punctures_in_printed_edge_coordinates": hits,
        "defined_zero_sheet_outgoing_arcs": basings,
        "axis_underpasses_entry_sign_and_accumulated_level": underpass_levels,
        "old_route_cells_all_left": raw["eight_face_disks"],
        "pre_twist_belt_corners": belt_corners,
        "section_rail_hits_in_printed_order": {
            name: {"edge": edge, "sign": sign} for name, (edge, sign) in section_hits.items()
        },
        "pre_and_post_station_reference": station["belt_sections"],
        "rails": rails,
        "complete_seams": graph_inverse_seams,
        "pure_foot_parameter_data": [foot["pure_attachment"] for foot in raw["feet"]],
        "all_transport_marks": marks,
        "band_and_move_reference": retained,
        "cap_slots": raw["cap_slots"],
        "inventory": inherited_marks["handle_inventory"],
    }


if __name__ == "__main__":
    print(json.dumps(audit(), indent=2, sort_keys=True))
