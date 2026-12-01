"""Read the single-turn return with the upper saddle and audit its local detour."""

from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import runpy


BASE = Path(__file__).resolve().parents[1]
INPUTS = {
    "row1_move4_face_replay/receipt.json":
        "0c3df4ff655b9d172f6e03c5a3ab18542faa1b2c0ef473b92f64791a6132e06e",
    "row1_cap2_upper_disk/receipt.json":
        "9ff4512c258daf0510030e440303b305bf6f8099a2aba63a8ae7b17a55214e96",
    "row1_cap2_upper_disk/independent/replay.py":
        "f9017832a9446c041b164ec45faeb12533d4c699927a3047f885fa8a2af9cda4",
    "row1_lower_access/receipt.json":
        "954aaf5ba6ce449c87529e71fb04abc00787ed5a5dcd0503ca75a6e3807a8220",
    "row1_lower_access/replay.py":
        "6d23e1732d4f184f36496b66f998934b08b53f0eefeab1fede532da1efc45cbf",
    "row1_lower_strip/receipt.json":
        "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd",
}


def read(name):
    return json.loads((BASE / name).read_bytes())


def interval(cycle, first, last, direction=1):
    """Open diagram interval with first and last crossing visits omitted."""
    start = cycle.index(first)
    stop = cycle.index(last)
    length = direction * (stop - start) % len(cycle)
    assert length > 0
    return tuple(cycle[(start + direction * i) % len(cycle)] for i in range(1, length))


def inverse(word):
    return [-entry for entry in reversed(word)]


def reduce_word(word):
    reduced = []
    for entry in word:
        if reduced and reduced[-1] == -entry:
            reduced.pop()
        else:
            reduced.append(entry)
    return reduced


def joint_generators(cycles, signs):
    owners = {d: name for name, cycle in cycles.items() for d in cycle}
    retained = {j for j in signs
                if sum(d[0] == j and name != "I0" for d, name in owners.items()) == 2}
    incoming, over, after = {}, {}, {}
    for name, cycle in cycles.items():
        if name == "I0":
            continue
        current = next(j for j, s in reversed(cycle) if j in retained and s % 2 == 0)
        for j, s in cycle:
            incoming[j, s] = current
            if s % 2:
                over[j] = current
            elif j in retained:
                current = j
            after[j, s] = current
    relations = {}
    for j, s in incoming:
        if j in retained and s % 2 == 0:
            relations[j] = (incoming[j, s], over[j], signs[j])
    return owners, retained, incoming, over, after, relations


def single_turn(cycles, signs, disk):
    witness = disk["witnesses"][0]
    owners, retained, incoming, over, after, relations = joint_generators(cycles, signs)
    dot, rim, m = (cycles[k] for k in ("I0", "I1", "m"))
    assert relations[0] == (2, 20, -1)
    assert relations[41] == (43, 20, -1)
    assert relations[42] == (20, 43, -1)
    assert relations[43] == (44, 0, 1)
    assert relations[44] == (41, 0, -1)
    assert relations[46] == (22, 42, -1)

    def mixed_path(cycle, name, direction):
        rows = []
        for j, s in cycle:
            other, = (d for d in owners if d[0] == j and d[1] % 2 != s % 2)
            if owners[other] == "I0":
                continue
            rows.append({"visit": (j, s), "other": other, "other_component": owners[other],
                         "sign_in_path_direction": signs[j] * direction,
                         "under_letter": (signs[j] * direction * over[j]
                                          if s % 2 == 0 else None)})
        return {"name": name, "visits": cycle, "mixed_crossings": rows,
                "word": [row["under_letter"] for row in rows
                         if row["under_letter"] is not None]}

    a = mixed_path(interval(dot, (6, 0), (13, 0)), "a: old material 2 to 3", 1)
    b = mixed_path(interval(rim, (4, 0), (11, 1), -1), "b: reverse collar 3 to 2", -1)
    stem = mixed_path(interval(rim, (11, 1), (3, 3)), "stem of Y: 2 to 6", 1)
    assert a["word"] == [-42, -46, 48]
    assert b["word"] == [-12, 20, 22]
    assert stem["word"] == [-22, -20]
    assert all(row["under_letter"] is None for path in (a, b, stem)
               for row in path["mixed_crossings"] if row["other_component"] == "gamma_u")
    p6 = witness["punctures"][5]
    assert p6 == {"edge": [[20, 3], [3, 0]], "component": "m",
                  "sign": 1, "parameter": [1, 2]}
    assert dict((tuple(d), h) for d, h in witness["heights"])[3, 0] == -1
    assert incoming[3, 0] == 12 and after[20, 3] == 12
    w = a["word"] + b["word"]
    y = stem["word"] + [incoming[3, 0]] + inverse(stem["word"])
    reduced = reduce_word(w + y)
    assert reduced == [-42, -46, 48, 20, 22]

    # g43=g41 from 43 and 44. Then 41 makes g43 commute with g20 and
    # 42 gives g42=g20. Before using the upper equations, retain both letters.
    substitute_46 = {-46: [42, -22, -42]}
    with_46 = reduce_word([letter for entry in reduced
                           for letter in substitute_46.get(entry, [entry])])
    assert with_46 == [-22, -42, 48, 20, 22]
    with_upper = [42 if entry == 20 else entry for entry in with_46]
    assert with_upper == inverse([42, 22]) + [48] + [42, 22]
    positive_m_arc = interval(m, (20, 3), (46, 0))
    assert (48, 0) in positive_m_arc and after[48, 0] == 48
    assert (17, 3) in positive_m_arc and incoming[17, 3] == 48
    assert all(d[0] != 17 for lobe in disk["lobes"] for face in lobe["faces"] for d in face)
    prefix = [row["under_letter"] for row in a["mixed_crossings"]
              if row["visit"] in ((11, 0), (18, 0))]
    assert prefix == [-42, -46]
    prefix_46 = reduce_word([letter for entry in prefix
                             for letter in substitute_46.get(entry, [entry])])
    assert prefix_46 == inverse([42, 22])
    assert with_upper == prefix_46 + [48] + inverse(prefix_46)
    assert [(hit["component"], hit["sign"]) for hit in witness["punctures"][4:]] == [
        ("m", -1), ("m", 1), ("gamma_u", -1),
    ]
    return {"joint_under_relations_incoming_over_sign": relations,
            "retained_crossings": sorted(retained), "paths": [a, b, stem],
            "W": w, "Y": y, "freely_reduced_WY": reduced,
            "WY_after_relation_46": with_46, "WY_after_upper_relations": with_upper,
            "positive_face_trefoil_material": positive_m_arc,
            "positive_meridian_after": (48, 0),
            "positive_meridian_access_crossing": {"over": (17, 3), "under": (17, 0),
                                                   "in_exterior_of_lobes": True,
                                                   "old_arc_word_before_access": prefix,
                                                   "old_arc_prefix_after_46": prefix_46}}


def detour(twins, arrows, cycles, signs, disk, independent):
    rotate = independent["rotate"]
    _, boundaries = independent["faces"](twins)
    face_key = independent["face_key"]
    lobe = next(lobe for lobe in disk["lobes"] if lobe["normal"] == -1)
    negative_faces = {face_key(face) for face in lobe["faces"]}
    quadrilateral = face_key(((44, 2), (43, 3), (40, 1), (39, 3)))
    bigon = face_key(((40, 2), (39, 2)))
    assert {quadrilateral, bigon} <= negative_faces
    assert {quadrilateral, bigon} <= {face_key(face) for face in boundaries}
    divider = ((40, 2), (39, 3))
    assert twins[divider[0]] == divider[1]
    assert set(quadrilateral).intersection(divider) == {divider[1]}
    assert set(bigon).intersection(divider) == {divider[0]}
    rim_side = ((44, 3), (43, 3))
    upper_visits = ((44, 0), (39, 0), (40, 3), (43, 0))
    upper_side = tuple((rotate(a), b) for a, b in zip(upper_visits, upper_visits[1:]))
    edges = ((twins[d], d) for d in quadrilateral + bigon if d not in divider)
    assert {frozenset(edge) for edge in edges} == {frozenset(edge) for edge in (*upper_side, rim_side)}
    assert all(twins[a] == b for a, b in (*upper_side, rim_side))
    assert [arrows[d][0] for d in divider] == ["I0", "I0"]
    assert [signs[j] for j in (39, 40, 43, 44)] == [1, 1, 1, -1]
    assert [d[1] % 2 for d in upper_visits] == [0, 0, 1, 0]

    witness = disk["witnesses"][0]
    p1 = witness["punctures"][0]
    assert p1 == {"edge": [[40, 0], [39, 3]], "component": "I0",
                  "sign": -1, "parameter": [2, 3]}
    h = dict((tuple(d), height) for d, height in witness["heights"])
    assert [h[d] for d in upper_visits] == [-1, -1, -1, -1]
    assert [h[(40, 0)], h[(39, 3)]] == [-2, 1]
    assert sum(signs[j] for j in (39, 40)) == 2

    # With I0 erased, the two regions merge to the empty projected RII bigon.
    kept, _, kept_cycles = independent["retain"](twins, arrows, cycles, {"I1", "m", "gamma_u"})
    assert kept[(44, 2)] == (43, 0)
    assert interval(kept_cycles["gamma_u"], (44, 0), (43, 0)) == ()
    _, kept_boundaries = independent["faces"](kept)
    reduced_face = face_key(((44, 2), (43, 3)))
    assert reduced_face in {face_key(face) for face in kept_boundaries}

    # One height choice, with the continuous family of closer choices in the proof.
    example_hit = Fraction(19, 30)
    graph_height = -2 + 3 * example_hit
    assert Fraction(1, 3) < example_hit < Fraction(*p1["parameter"])
    assert Fraction(-1) < graph_height < 0
    return {"occupied_faces_on_negative_lobe": [quadrilateral, bigon],
            "empty_face_after_erasing_I0": reduced_face, "rim_side": rim_side,
            "upper_side": upper_side, "I0_divider": divider, "puncture_1": p1,
            "I0_divider_heights": [-2, 1], "upper_side_heights": [-1] * 4,
            "oriented_linking_detour_I0": 1,
            "example_graph_hit_on_divider": str(example_hit),
            "example_graph_hit_height": str(graph_height)}


def postband():
    path = BASE / "row1_lower_access/replay.py"
    lower = runpy.run_path(str(path))
    old = read("row1_lower_access/receipt.json")
    strip = read("row1_lower_strip/receipt.json")
    assert json.loads(json.dumps(lower["replay"]())) == old
    rays = old["initial_access"]
    assert sum(ray.get("outside_both_lobes", False) for ray in rays) == 3
    assert [ray["lobe_normal"] for ray in rays if "lobe_normal" in ray] == [1]
    stars = lower["static_stars"]()
    checks = []
    for row in old["local_transfers"]:
        key = (row["stage"], row["step"])
        chart, marks = stars[key]
        twins, components = lower["chart_tables"](chart)
        p1, = (p for p in marks if p["mark"] == "disk-1")
        puncture_edge = {tuple(p1["dart_raw"]), tuple(p1["mate_raw"])}
        paths = lower["STARS"][key]
        assert all(components[d] in (0, 2) for route in paths for d in route)
        traversed = [d for route in paths for a, b in zip(route, route[1:])
                     if twins[a] == b for d in (a, b)]
        assert not puncture_edge.intersection(traversed)
        upper_germs = [tuple(value["upper_germ"])
                       for value in row["through_lower_branch"].values()]
        assert all(components[germ] in (0, 2) for germ in upper_germs)
        checks.append({"stage": key, "puncture_1_edge": sorted(puncture_edge),
                       "traversed_transfer_edge_ends": traversed, "upper_germs": upper_germs})
    p1, = (p for p in strip["material"] if p["name"] == "disk-1")
    assert p1["output_component"] == "U0"
    assert 0 < Fraction(*p1["fraction_from_first_dart"]) < 1
    final_feet = old["final_feet"]
    end = lower["receipt"]("move17_preparation", "word")["endpoint"]
    p1_pre, = (p for p in end["marks"] if p["mark"] == "disk-1")
    p1_pre_edge = {tuple(p1_pre["dart_raw"]), tuple(p1_pre["mate_raw"])}
    assert all(p1_pre_edge.isdisjoint(map(tuple, foot["joint_edge_in_band_side_direction"]))
               for foot in final_feet)
    assert strip["with_belt_crossing_count"] == 128 and len(strip["material"]) == 21
    assert strip["closing_4_handle"] == 1 and strip["handle_counts"] == [1, 3, 3, 0, 1]
    return {"initial_rays": rays, "transfer_puncture_1_clearance": checks,
            "preband_puncture_1_edge": sorted(p1_pre_edge), "postband_puncture_1": p1,
            "detour_counts_for_common_extension": dict(U0=1, U1=0, m=0, new_rails=0, gamma_l=0),
            "detour_linking_U0": 1, "framed_curves": strip["framed_attaching_curves"],
            "handle_counts": strip["handle_counts"], "retained_markings": len(strip["material"])}


def main():
    assert all(sha256((BASE / name).read_bytes()).hexdigest() == value
               for name, value in INPUTS.items())
    chart = read("row1_move4_face_replay/receipt.json")["spherogram_endpoint"]
    disk = read("row1_cap2_upper_disk/receipt.json")["full"]
    signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    independent = runpy.run_path(str(BASE / "row1_cap2_upper_disk/independent/replay.py"))
    twins, arrows, cycles = independent["chart_darts"](chart)
    return {"task": "SSR-E03cy", "baseline": "6945e9e9c890", "date": "2026-12-01",
            "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
            "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
            "inputs_sha256": INPUTS,
            "group": single_turn(cycles, signs, disk),
            "detour": detour(twins, arrows, cycles, signs, disk, independent),
            "postband": postband()}


if __name__ == "__main__":
    print(json.dumps(main(), indent=2))
