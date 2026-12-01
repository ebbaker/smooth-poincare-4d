"""Verify the finite crossing-germ itinerary for the all-over strip end collars."""

from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
READ = {}


def load(name):
    path = BASE / name
    data = path.read_bytes()
    READ[name] = sha256(data).hexdigest()
    return json.loads(data)


def receipt(folder, name="receipt"):
    return load(f"row1_{folder}/{name}.json")


def opposite(d):
    return d[0], (d[1] + 2) % 4


def chart_tables(chart):
    edge_ends = {}
    for crossing, row in zip(chart["crossing_labels"], chart["pd"], strict=True):
        for slot, edge in enumerate(row):
            edge_ends.setdefault(edge, []).append((crossing, slot))
    twin = {d: e for a, b in edge_ends.values() for d, e in ((a, b), (b, a))}
    component = {}
    for i, visits in enumerate(chart["component_entries_by_live_slot"]):
        for dart in map(tuple, visits):
            component[dart] = component[opposite(dart)] = i
    assert set(component) == set(twin)
    return twin, component


def original_rays(germs):
    source = receipt("move4_faces")["witness"]["endpoint"]
    normalized = receipt("move4_face_replay")
    shifts = dict(normalized["raw_to_spherogram_slot_rotations"])
    disk = receipt("cap2_upper_disk")["full"]
    lobe = {tuple(d): region["normal"] for region in disk["lobes"]
            for face in region["faces"] for d in face}
    heights = {tuple(d): h for d, h in disk["witnesses"][0]["heights"]}
    edges = {key: tuple(visit) for a, b, _, _ in disk["edges"]
             for key, visit in ((opposite(a), a), (tuple(b), b))}
    twin, component = chart_tables(source)
    result = []
    for d in germs:
        n = d[0], (d[1] + shifts.get(d[0], 0)) % 4
        mate = twin[d]
        e = mate[0], (mate[1] + shifts.get(mate[0], 0)) % 4
        assert lobe.get(n) == lobe.get(e) and component[d] != 1
        if n in edges:
            assert lobe[n] == 1 and heights[edges[n]] == 2 and heights[edges[e]] == 1
            where = {"lobe_normal": 1, "endpoint_heights": [2, 1]}
        else:
            assert n not in lobe and e not in lobe and e not in edges
            where = {"outside_both_lobes": True}
        result.append({"raw_germ": d, "joint_component_slot": component[d], **where})
    return result


def core_vertices(move):
    kind, data = move
    if kind == "inverse mixed RII":
        return set(data["new_labels"])
    if kind == "birth":
        assert len(data) == 4
        return {c for c, _ in data[2:]}
    return {c for c, _ in data}


def static_stars():
    levels7 = receipt("move7_faces", "word")["certificate"]["levels"]
    marks7 = receipt("move7_marks")["levels"]
    levels13 = receipt("move13_faces", "word")["certificate"]["levels"]
    marks13 = receipt("move13_marks")["levels"]
    prep16 = receipt("move16_prefix_check")["levels"][3]
    rot = dict(prep16["raw_to_normalized_slot_rotations"])
    norm = prep16["normalized_chart"]
    raw = dict(norm, pd=[[row[(s + rot[c]) % 4] for s in range(4)]
                         for c, row in zip(norm["crossing_labels"], norm["pd"], strict=True)],
               component_entries_by_live_slot=[[(c, (s - rot[c]) % 4) for c, s in cycle]
                                                for cycle in norm["component_entries_by_live_slot"]])
    return {
        ("7", 2): (levels7[2]["endpoint_raw"], marks7[2]["marks"]),
        **{("13", j): (levels13[j]["endpoint_raw"], marks13[j]["marks"]) for j in (1, 2, 17)},
        ("16p", 3): (raw, prep16["marks"]),
    }


# Routes are read along whole open subedges and through arbitrarily small crossing balls.
# At the two undercrossings the preceding route in the same row supplies the upper access.
STARS = {
    ("7", 2): ([(17, 2), (56, 1)], [(17, 1), (56, 2), (56, 0)]),
    ("13", 1): ([(56, 0), (51, 3)], [(52, 0), (51, 2), (51, 0)]),
    ("13", 2): ([(51, 0), (70, 1), (70, 3)],),
    ("13", 17): ([(70, 3), (4, 1), (4, 3), (36, 2)],),
    ("16p", 3): ([(36, 2), (70, 3)],),
}


def transfer(star, routes, retained):
    chart, marks = star
    twin, component = chart_tables(chart)
    punctured = {tuple(p[key]) for p in marks if p["kind"] == "puncture"
                 for key in ("dart_raw", "mate_raw")}
    crossing_ports = {}
    for path in routes:
        assert path[0] in retained
        for d, e in zip(path, path[1:]):
            assert component[d] == component[e] != 1
            if twin[d] == e:
                assert d not in punctured and e not in punctured
                # Another retained segment would also pierce the vertical edge rectangle.
                assert e not in retained
            else:
                assert e == opposite(d)
                if d[1] % 2 == 0:
                    upper, = ((d[0], s) for s in (1, 3) if (d[0], s) in retained)
                    assert component[upper] != 1
                    crossing_ports[d[0]] = {"lower_slot": component[d],
                                            "upper_slot": component[upper], "upper_germ": upper}
            retained.remove(d)
            retained.add(e)
    if crossing_ports:
        for record in crossing_ports.values():
            retained.remove(record["upper_germ"])
    return crossing_ports


def itinerary():
    yield "5", receipt("move5_faces")["witness"]["moves"]
    curl = receipt("curl6")
    yield "6", [("mixed RIII", curl["mixed_III_raw"]), ("pure RI", curl["pure_RI_raw"])]
    for stage, folder, file in [
        ("7", "move7_faces", "word"), ("8", "move8_faces", "word"),
        ("9p", "move9_faces", "word"), ("9B", "move9_corner_search", "arm_b"),
        *((str(n), f"move{n}_faces", "word") for n in range(10, 16)),
    ]:
        yield stage, receipt(folder, file)["certificate"]["moves"]
    for label, folder in (("16p", "move16_preparation"), ("16B", "move16_nested13"),
                          ("17", "move17_preparation")):
        yield label, [step["move"] for step in receipt(folder, "word")["steps"]]


def replay():
    retained = {(27, 1), (17, 1), (17, 2), (52, 0)}
    start = original_rays(sorted(retained))
    stars = static_stars()
    visited = {}
    transfers = []
    for label, word in itinerary():
        for j, op in enumerate(word, 1):
            supports = core_vertices(op)
            assert not {c for c, _ in retained} & supports, (label, j)
            key = (label, j)
            if key in STARS:
                before = sorted(retained)
                bypass = transfer(stars[key], STARS[key], retained)
                transfers.append({"stage": label, "step": j, "before": before, "paths": STARS[key],
                                  "through_lower_branch": bypass, "after": sorted(retained)})
        visited[label] = len(word)
    assert sum(visited.values()) == 132 and retained == {(27, 1), (70, 3)}
    end = receipt("move17_preparation", "word")["endpoint"]
    twins, _ = chart_tables(end["endpoint_raw"])
    slots = receipt("move17_band_slots")
    feet = slots["feet"]
    for d, foot in zip(sorted(retained), feet, strict=True):
        assert list(map(tuple, foot["joint_edge_in_band_side_direction"])) == [d, twins[d]]
        assert all(tuple(p["dart_raw"]) not in (d, twins[d]) for p in end["marks"]
                   if p["kind"] == "puncture")
    assert len(end["marks"]) == 21 and sum(visited.values()) - 34 == 98
    assert [Fraction(*x) for x in feet[1]["joint_band_side_closed_interval"]] == [Fraction(1,2), Fraction(11,18)]
    graph = slots["graph"]
    assert (graph["minimum_spectator_cuts"],graph["number_of_shortest_directed_subedge_sequences"]) == (7,1)
    surgery = receipt("lower_strip")
    counts = end["disk_unsigned_intersections"]
    old_arcs = {row["component"]: row["inherited_punctures_in_raw_I0_direction"]
                for row in surgery["cap_slots"][:2]}
    assert sorted(old_arcs["U0"] + old_arcs["U1"]) == [f"disk-{i}" for i in range(1, counts["I0"] + 1)]
    # The slit-rectangle proof and the two terminal foot rectangles give disjoint
    # end collars. All the remaining new material is in the protected high slab.
    additional = {"U0_rail": 0, "U1_rail": 0, "gamma_l_rim": 0}
    measured = [len(old_arcs["U0"]) + additional["U0_rail"],
                len(old_arcs["U1"]) + additional["U1_rail"],
                counts["m"], counts["gamma_u"], additional["gamma_l_rim"]]
    assert measured == [2, 2, 2, 1, 0]
    return {"task": "SSR-B03, supporting replay for SSR-E03ce", "date": "2026-11-30",
            "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
            "input_checkout": "8b71c689c1c9", "exact_serving_telemetry": "unavailable",
            "initial_access": start, "local_transfers": transfers, "checked_supports_by_stage": visited,
            "final_feet": feet, "input_sha256": READ,
            "postband": {"joint_crossings_with_belt": surgery["with_belt_crossing_count"],
                         "component_order": ["U0", "U1", "m", "gamma_u", "gamma_l"],
                         "inherited_dot_punctures_in_printed_direction": old_arcs,
                         "new_disk_incidence_by_geometric_construction": additional,
                         "unsigned_counts_for_this_extension": measured,
                         "framed_curves": surgery["framed_attaching_curves"],
                         "handle_counts": surgery["handle_counts"]},
            "scope": "Finite premises of the slit-rectangle construction for one ambient extension."}


if __name__ == "__main__":
    print(json.dumps(replay(), sort_keys=True, indent=2))
