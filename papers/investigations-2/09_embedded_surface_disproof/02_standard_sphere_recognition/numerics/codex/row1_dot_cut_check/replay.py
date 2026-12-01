"""SSR-E03cn. Independently reconstruct the signed opposite-face linking sum."""

from hashlib import sha256
import json
from pathlib import Path
import runpy


BASE = Path(__file__).resolve().parent.parent
REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_DOT_CUT_20261130.md"
CHART = "row1_move4_face_replay/receipt.json"
DISK = "row1_cap2_upper_disk/receipt.json"
PARSER = "row1_cap2_upper_disk/independent/replay.py"
POSTBAND = "row1_lower_strip/receipt.json"
INPUTS = {
    REQUEST: "bfcc7e19b9d07b9a69de08b5e469d83ad93dc7c48a7d4a5ba94126a5c28825d7",
    CHART: "0c3df4ff655b9d172f6e03c5a3ab18542faa1b2c0ef473b92f64791a6132e06e",
    DISK: "9ff4512c258daf0510030e440303b305bf6f8099a2aba63a8ae7b17a55214e96",
    PARSER: "f9017832a9446c041b164ec45faeb12533d4c699927a3047f885fa8a2af9cda4",
    POSTBAND: "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd",
}


def read(name):
    return json.loads((BASE / name).read_bytes())


def segment(word, start, end):
    i = word.index(start)
    shifted = word[i:] + word[:i]
    return shifted[:shifted.index(end) + 1]


def main():
    for path, expected in INPUTS.items():
        assert sha256((BASE / path).read_bytes()).hexdigest() == expected, path
    parser = runpy.run_path(str(BASE / PARSER))
    rotate = parser["rotate"]
    chart = read(CHART)["spherogram_endpoint"]
    twins, arrows, words = parser["chart_darts"](chart)
    assert len(twins) == 212
    curl, corners, lobes, interior = parser["lobe_geometry"](twins, arrows, words)
    assert curl == [0, -1] and corners == [1, 3]

    disk = read(DISK)["full"]["witnesses"][0]
    heights = {tuple(entry): value for entry, value in disk["heights"]}
    hit_ids = (2, 3, 5, 6)
    punctures = {}
    for i in hit_ids:
        row = disk["punctures"][i - 1]
        edge = tuple(map(tuple, row["edge"]))
        start, end = (heights[d] for d in edge)
        assert (start, end) == (1, -1)
        component, normal = interior[edge]
        assert row["parameter"] == [1, 2]
        assert row["component"] == component and row["sign"] == -normal
        punctures[i] = {**row, "lobe_normal": normal, "height_pair": (start, end)}
    assert [punctures[i]["sign"] for i in hit_ids] == [-1, 1, -1, 1]

    def material(name, start, end):
        departure, arrival = punctures[start], punctures[end]
        assert departure["component"] == arrival["component"] == name
        initial, final = tuple(departure["edge"][1]), tuple(arrival["edge"][0])
        arc = segment(words[name], initial, final)
        all_hit_edges = [tuple(map(tuple, row["edge"])) for row in disk["punctures"]]
        assert all((a, b) not in all_hit_edges for a, b in zip(arc, arc[1:]))
        return arc

    a_material, b_material = material("I0", 2, 3), material("m", 6, 5)
    cap = words["I1"]
    a_collar = segment(cap, (4, 0), (11, 1))
    b_collar = segment(cap, (46, 1), (3, 3))
    overlap = tuple(a for a in a_collar if a in b_collar)
    assert overlap == ((46, 1), (11, 1))
    assert twins[rotate(overlap[0])] == overlap[1]
    # On the shared cap edge the up-facing lobe is on the left.
    face_of, boundaries = parser["faces"](twins)
    up_lobe, = [lobe for lobe in lobes if lobe["normal"] == 1]
    assert boundaries[face_of[rotate(overlap[0])]] in up_lobe["faces"]

    def mixed(a_word, b_word):
        return [
            {
                "crossing": a[0],
                "negative_loop_entry": a,
                "positive_loop_entry": b,
                "negative_loop_height": "over" if a[1] % 2 else "under",
                "sign": -arrows[a[0], 0][1] * arrows[a[0], 1][1],
            }
            for a in a_word for b in b_word
            if a[0] == b[0] and (a[1] - b[1]) % 2 == 1
        ]

    crossing_groups = {
        "both_material_arcs": mixed(a_material, b_material),
        "negative_collar_positive_material": mixed(a_collar, b_material),
        "negative_material_positive_collar": mixed(a_material, b_collar),
        "both_collars_near_distinct_rim_branches": mixed(a_collar, b_collar),
    }
    assert [[(r["crossing"], r["negative_loop_height"], r["sign"]) for r in group]
            for group in crossing_groups.values()] == [
                [(5, "over", 1), (17, "under", 1)], [(45, "over", 1)],
                [(11, "under", -1)], [(0, "over", -1)],
            ]
    # At 11 the negative spoke goes inwards across the positive collar, with
    # the direction reversed relative to the outward material passage.
    at_11, = crossing_groups["negative_material_positive_collar"]
    assert heights[(11, 0)] == -1 and heights[(45, 0)] == -1
    spoke = {
        "near_crossing": 11, "negative_loop_height": "under", "sign": -at_11["sign"],
        "negative_loop_direction": "inward along the p2 spoke opposite the material direction",
    }
    assert (46, 0) not in b_material
    total = sum(row["sign"] for group in crossing_groups.values() for row in group) + spoke["sign"]
    assert total == 2

    postband = read(POSTBAND)
    site_names = {f"disk-{i}" for i in hit_ids}
    carried = {mark["name"]: mark for mark in postband["material"] if mark["name"] in site_names}
    for i, component in ((2, "U1"), (3, "U1"), (5, "m"), (6, "m")):
        row = carried[f"disk-{i}"]
        assert row["output_component"] == component
        assert row["inherited_disk_intersection_sign"] == punctures[i]["sign"]
    print(json.dumps({
        "task": "SSR-E03cn",
        "date": "2026-11-30",
        "timezone": "America/New_York",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "exact_serving_telemetry": "unavailable",
        "request_baseline": "31ec30b9b93e",
        "input_sha256": INPUTS,
        "move4_crossings": len(twins) // 4,
        "move4_punctures": punctures,
        "negative_face_loop": {
            "material_direction": [2, 3], "material_word": a_material, "cap_return": a_collar,
        },
        "positive_face_loop": {
            "material_direction": [6, 5], "material_word": b_material, "cap_return": b_collar,
        },
        "common_cap_edge_of_projected_collars": [rotate(overlap[0]), overlap[1]],
        "negative_collar_closer_to_rim_on_shared_cap_edge": True,
        "positive_spoke_at_46_does_not_cross_negative_collar": True,
        "mixed_crossings_before_spoke_correction": crossing_groups,
        "one_extra_mixed_spoke_crossing": spoke,
        "mixed_sign_sum": total,
        "linking_two_opposite_face_loops": total // 2,
        "postband_marked_endpoints": carried,
        "postband_framed_attaching_curves": postband["framed_attaching_curves"],
        "postband_handle_counts": postband["handle_counts"],
        "closing_4_handle": postband["closing_4_handle"],
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
