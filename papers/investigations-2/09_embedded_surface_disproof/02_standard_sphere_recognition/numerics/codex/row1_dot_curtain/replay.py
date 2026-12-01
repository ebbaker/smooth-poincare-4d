"""Check the prescribed vertical curtain on the marked #75 daughter."""

from collections import Counter
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import runpy


BASE = Path(__file__).resolve().parent.parent
INPUTS = {
    "row1_move4_face_replay/receipt.json":
        "0c3df4ff655b9d172f6e03c5a3ab18542faa1b2c0ef473b92f64791a6132e06e",
    "row1_cap2_upper_disk/receipt.json":
        "9ff4512c258daf0510030e440303b305bf6f8099a2aba63a8ae7b17a55214e96",
    "row1_cap2_upper_disk/independent/replay.py":
        "f9017832a9446c041b164ec45faeb12533d4c699927a3047f885fa8a2af9cda4",
    "row1_lower_strip/receipt.json":
        "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd",
    "row1_lower_strip_check/replay.py":
        "022eb1195daa23295e161bc8f183821045bf2a5abf60d857b26e971b9a030708",
    "row1_lower_access/receipt.json":
        "954aaf5ba6ce449c87529e71fb04abc00787ed5a5dcd0503ca75a6e3807a8220",
}


def opposite(dart):
    return dart[0], (dart[1] + 2) % 4


def interval(twins, cycle, start_edge, finish_edge):
    """Find the ordered entries between two interior points of different edges."""
    outgoing, arrival = start_edge
    departure, terminal = finish_edge
    assert twins[outgoing] == arrival and twins[departure] == terminal
    start = cycle.index(arrival)
    finish = cycle.index(opposite(departure))
    entries = (cycle + cycle)[start:start + (finish - start) % len(cycle) + 1]
    assert entries[0] == arrival and twins[opposite(entries[-1])] == terminal
    return entries


def crossing_visits(chart, cycles, entries):
    signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    all_entries = {dart: name for name, cycle in cycles.items() for dart in cycle}
    visits = []
    for dart in entries:
        label, slot = dart
        other, = (d for d in all_entries if d[0] == label and d[1] % 2 != slot % 2)
        visits.append(dict(entry=dart, crossing_sign=signs[label],
                           passage="over" if slot % 2 else "under",
                           other_entry=other, other_component=all_entries[other]))
    return visits


def original_chart(chart, full, checker):
    twins, arrows, cycles = checker["chart_darts"](chart)
    curl, corners, lobes, interior = checker["lobe_geometry"](twins, arrows, cycles)
    assert curl == [0, -1] and corners == [1, 3]
    witnesses = full["witnesses"]
    assert witnesses[0]["heights"] == witnesses[1]["heights"]
    heights = {tuple(d): z for d, z in witnesses[0]["heights"]}
    hits = {n: hit for n, hit in enumerate(witnesses[0]["punctures"], 1)}
    assert [hits[n]["component"] for n in (2, 3, 7)] == ["I0", "I0", "gamma_u"]
    points = {}
    for n in (2, 3, 7):
        begin, end = map(tuple, hits[n]["edge"])
        normal = interior[begin, end][1]
        z0, z1 = heights[begin], heights[end]
        fraction = Fraction(-z0, z1 - z0)
        slope_sign = 1 if z1 > z0 else -1
        assert fraction == Fraction(*hits[n]["parameter"])
        assert 0 < fraction < 1 and slope_sign * normal == hits[n]["sign"]
        points[str(n)] = dict(
            edge=(opposite(begin), end), fraction=(fraction.numerator, fraction.denominator),
            heights=(z0, z1), lobe_normal=normal, component=hits[n]["component"], sign=hits[n]["sign"]
        )

    start, finish = points["2"], points["3"]
    entries = interval(twins, cycles["I0"], start["edge"], finish["edge"])
    visits = crossing_visits(chart, cycles, entries)
    route = (opposite(start["edge"][0]), *entries, finish["edge"][1])
    projected_edges = []
    for first, second in zip(route, route[1:]):
        assert twins[opposite(first)] == second
        normal = interior.get((first, second), ("I0", 0))[1]
        projected_edges.append(dict(edge=(opposite(first), second), lobe_normal=normal))
    assert [r["lobe_normal"] for r in projected_edges] == [1, 0, 0, 0, 0, 0, 0, 0, -1]
    assert (visits[0]["entry"], visits[0]["other_entry"], visits[0]["passage"]) == (
        (11, 0), (11, 1), "under")
    assert (visits[-1]["entry"], visits[-1]["other_entry"], visits[-1]["passage"]) == (
        (4, 3), (4, 0), "over")
    assert len({d[0] for d in entries}) == len(entries) and all(d[0] != 0 for d in entries)
    assert all(v["other_component"] != "gamma_u" for v in visits)
    return dict(crossings=len(chart["crossing_labels"]), lobe_faces={
                    str(lobe["normal"]): len(lobe["faces"]) for lobe in lobes},
                points=points, visits=visits, projected_edges_in_order=projected_edges,
                first_boundary_contact=dict(entry=(11, 0), cap_entry=(11, 1),
                    strand_height=heights[11, 0], cap_height=0,
                    outgoing_exterior_edge=projected_edges[1]["edge"]),
                reentry=dict(entry=(4, 3), cap_entry=(4, 0),
                    strand_height=heights[4, 3], cap_height=0),
                projected_self_identifications_in_trial=0)


def postband_chart(strip, access, checker):
    chart = strip["chart_in_raw_slots_and_inherited_printed_arrows"]
    twins, raw_cycles = checker["read_pd"](chart)
    cycles = dict(zip(strip["ordered_components"], raw_cycles, strict=True))
    points = {p["name"]: p for p in strip["material"]}
    start, finish = points["disk-2"], points["disk-3"]
    assert start["output_component"] == finish["output_component"] == "U1"
    assert start["inherited_disk_intersection_sign"] == -1
    assert finish["inherited_disk_intersection_sign"] == 1
    assert points["Rminus"]["edge"] == start["edge"]
    assert points["Rminus"]["fraction_from_first_dart"] == start["fraction_from_first_dart"]
    start_edge, finish_edge = (tuple(map(tuple, point["edge"])) for point in (start, finish))
    assert (start_edge, Fraction(*start["fraction_from_first_dart"])) == (((18, 2), (5, 3)),
                                                                        Fraction(1, 2))
    assert (finish_edge, Fraction(*finish["fraction_from_first_dart"])) == (((64, 2), (36, 0)),
                                                                          Fraction(1, 3))
    selected = interval(twins, cycles["U1"], start_edge, finish_edge)
    complementary = interval(twins, cycles["U1"], finish_edge, start_edge)
    assert len(selected) + len(complementary) == len(cycles["U1"])
    visits = crossing_visits(chart, cycles, selected)
    rail_edges = {name: tuple(tuple(map(tuple, edge)) for edge in edges)
                  for name, edges in strip["rails_from_foot1_to_foot2_including_belt_crossings"].items()}
    for edges in rail_edges.values():
        assert all(twins[a] == b for a, b in edges)
    rail_labels = {d[0] for edges in rail_edges.values() for edge in edges for d in edge}
    assert not rail_labels.intersection(d[0] for d in selected)
    complementary_edges = tuple((opposite(a), b) for a, b in zip(complementary, complementary[1:]))
    reverse_u1_rail = tuple((b, a) for a, b in reversed(rail_edges["U1"]))
    rail_start = complementary_edges.index(reverse_u1_rail[0])
    assert complementary_edges[rail_start:rail_start + len(reverse_u1_rail)] == reverse_u1_rail
    count = Counter(v["other_component"] for v in visits)
    assert dict(count) == {"m": 26, "gamma_u": 8, "U0": 2}
    assert len({d[0] for d in selected}) == len(selected)
    postband = access["postband"]
    actual_counts = Counter(p["output_component"] for p in points.values()
                            if "inherited_disk_intersection_sign" in p)
    actual_signs = Counter()
    for point in points.values():
        if "inherited_disk_intersection_sign" in point:
            actual_signs[point["output_component"]] += point["inherited_disk_intersection_sign"]
    assert postband["new_disk_incidence_by_geometric_construction"] == {
        "U0_rail": 0, "U1_rail": 0, "gamma_l_rim": 0}
    names = postband["component_order"]
    counts = [actual_counts[name] for name in names]
    assert counts == postband["unsigned_counts_for_this_extension"] == [2, 2, 2, 1, 0]
    assert [actual_signs[name] for name in names] == [0, 0, 0, -1, 0]
    assert points["disk-7"]["output_component"] == "gamma_u"
    assert points["Lminus"]["edge_from_old_germ"] == strip["feet"][1]["junctions"][1]["edge_from_old_germ"]
    assert points["Lminus"]["output_component"] == "U0"
    assert postband["handle_counts"] == strip["handle_counts"] == [1, 3, 3, 0, 1]
    assert strip["closing_4_handle"] and len(points) == 21
    return dict(crossings=len(chart["crossing_labels"]), points={
                    name: points[name] for name in ("disk-2", "disk-3", "disk-7", "Lminus")},
                visits=visits, visit_counts=count, selected_rail_or_belt_crossings=0,
                complementary_uses_u1_rail=True, retained_seams=strip["feet"],
                number_of_named_sites=len(points), count_order=names, disk_counts=counts,
                disk_signed_counts=[actual_signs[name] for name in names],
                framed_curves=postband["framed_curves"], handle_counts=strip["handle_counts"],
                closing_4_handle=strip["closing_4_handle"])


def main():
    for name, expected in INPUTS.items():
        assert sha256((BASE / name).read_bytes()).hexdigest() == expected, name
    chart, disk, strip, access = [
        json.loads((BASE / name / "receipt.json").read_bytes()) for name in
        ("row1_move4_face_replay", "row1_cap2_upper_disk", "row1_lower_strip", "row1_lower_access")
    ]
    checker = runpy.run_path(str(BASE / "row1_cap2_upper_disk/independent/replay.py"))
    raw_checker = runpy.run_path(str(BASE / "row1_lower_strip_check/replay.py"))
    return dict(packet="SSR-E03cg", author="Edward B. Baker III", assistance="OpenAI Codex",
                date="2026-11-30 America/New_York", checkout="31ec30b9b93e",
                requested_dispatch="gpt-6.2-sol/ultra", exact_serving_telemetry="unavailable",
                input_sha256=INPUTS,
                convention="printed arrows, even slots under and odd slots over",
                move4=original_chart(chart["spherogram_endpoint"], disk["full"], checker),
                postband=postband_chart(strip, access, raw_checker))


if __name__ == "__main__":
    print(json.dumps(main(), indent=2))
