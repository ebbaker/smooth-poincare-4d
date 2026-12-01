"""SSR-E03ck. Replay the two frozen collar circles in the trefoil exterior."""

from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import runpy


BASE = Path(__file__).resolve().parent.parent
HANDOFFS = "../../../research-progress/handoffs"
CHART = "row1_move4_face_replay/receipt.json"
DISK = "row1_cap2_upper_disk/independent/receipt.json"
DISK_READER = "row1_cap2_upper_disk/independent/replay.py"
POSTBAND = "row1_lower_strip/receipt.json"
INPUTS = {
    f"{HANDOFFS}/REQUEST_SSR_E03_DOT_COLLARS_20261130.md":
        "cfed717820429073cf6a954ed3f2869b8648f912de0e404d5c02f363e13a85b5",
    f"{HANDOFFS}/REQUEST_SSR_E03_DOT_LONGITUDES_20261130.md":
        "fdb8313e47c762cf8def73765a2b54e0b095399102e205cb33cbb4993d258d40",
    CHART: "0c3df4ff655b9d172f6e03c5a3ab18542faa1b2c0ef473b92f64791a6132e06e",
    DISK: "b2122253b6b8c0348f15c16a4e9d69b8afd9dc1464dde0228c1c9b709d63a62e",
    DISK_READER: "f9017832a9446c041b164ec45faeb12533d4c699927a3047f885fa8a2af9cda4",
    POSTBAND: "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd",
}


def read(path):
    return json.loads((BASE / path).read_bytes())


def segment(word, first, last):
    start = word.index(first)
    shifted = word[start:] + word[:start]
    return shifted[:shifted.index(last) + 1]


def compose(outer, inner):
    """Compose permutations given as the successive images of 1, 2, 3."""
    return tuple(outer[index - 1] for index in inner)


def main():
    for name, expected in INPUTS.items():
        assert sha256((BASE / name).read_bytes()).hexdigest() == expected, name
    parser = runpy.run_path(str(BASE / DISK_READER))
    chart = read(CHART)["spherogram_endpoint"]
    twins, arrows, cycles = parser["chart_darts"](chart)
    assert len(twins) == 212
    rotate = parser["rotate"]
    _, _, _, inside = parser["lobe_geometry"](twins, arrows, cycles)
    punctures = read(DISK)["full"]["witnesses"][0]["punctures"]
    p2, p3 = punctures[1:3]
    edge2, edge3 = (tuple(map(tuple, point["edge"])) for point in (p2, p3))
    assert inside[edge2] == ("I0", 1) and inside[edge3] == ("I0", -1)
    assert (p2["sign"], p3["sign"]) == (-1, 1)
    assert p2["parameter"] == p3["parameter"] == [1, 2]
    assert (edge2, edge3) == (((6, 0), (11, 0)), ((4, 3), (13, 0)))
    cap11, cap4 = ((11, 1), (4, 0))
    assert cap11 in cycles["I1"] and cap4 in cycles["I1"]
    assert {edge2[1], edge3[0]} == {(11, 0), (4, 3)}

    m = cycles["m"]
    self_under = [dart for dart in m if dart[1] % 2 == 0 and arrows[rotate(dart, 1)][0] == "m"]
    assert {dart[0] for dart in self_under} == {10, 16, 21}
    cut = {entry: entry[0] for entry in self_under}
    arc_of, relations = {}, []
    for depart, arrive in zip(self_under, self_under[1:] + self_under[:1]):
        for dart in segment(m, depart, arrive)[1:-1]:
            arc_of[dart] = cut[depart]
        over, = (dart for dart in m if dart[0] == arrive[0] and dart[1] % 2)
        sign = -arrows[arrive[0], 0][1] * arrows[arrive[0], 1][1]
        relations.append((cut[depart], over, cut[arrive], sign))
    assert set(arc_of) | cut.keys() == set(m) and set(arc_of).isdisjoint(cut)

    reflections = {21: (2, 1, 3), 10: (1, 3, 2), 16: (3, 2, 1)}
    identity = (1, 2, 3)
    assert len(set(reflections.values())) == 3
    assert all(compose(r, r) == identity for r in reflections.values())
    crossing_relations = []
    for incoming, over, outgoing, sign in relations:
        assert sign == 1
        over_meridian = arc_of[over]
        over_image = reflections[over_meridian]
        conjugate = compose(compose(over_image, reflections[incoming]), over_image)
        assert conjugate == reflections[outgoing]
        crossing_relations.append({
            "incoming_arc": incoming, "over_entry": over, "over_arc": over_meridian,
            "outgoing_arc": outgoing, "crossing_sign": sign,
        })

    def mixed(word, direction):
        rows = []
        for dart in word:
            other, = (rotate(dart, delta) for delta in (-1, 1)
                      if arrows[rotate(dart, delta)][1] == 1)
            spectator = arrows[other][0]
            if spectator not in ("m", "gamma_u"):
                continue
            c, slot = dart
            rows.append({
                "entry_in_traversal": dart if direction == 1 else rotate(dart),
                "over_entry_if_trial_under": other if slot % 2 == 0 else None,
                "spectator": spectator,
                "trial_height": "over" if slot % 2 else "under",
                "sign": -direction * arrows[c, 0][1] * arrows[c, 1][1],
                "trefoil_arc": arc_of[other] if spectator == "m" else None,
            })
        return rows

    longitude = segment(cycles["I0"], edge2[1], edge3[0])
    results = {}
    for direction, key in ((1, "printed_cap_arrow"), (-1, "reverse_cap_arrow")):
        cap_arc = segment(cycles["I1"][::direction], cap4, cap11)
        events = mixed(longitude, 1) + mixed(cap_arc, direction)
        signed, under, word, product = Counter(), Counter(), [], identity
        for event in events:
            spectator, sign = event["spectator"], event["sign"]
            signed[spectator] += sign
            if event["trial_height"] == "under":
                under[spectator] += sign
                if spectator == "m":
                    arc = event["trefoil_arc"]
                    word.append((event["entry_in_traversal"][0], arc, sign))
                    # Every image is an involution, so either exponent gives this factor.
                    product = compose(product, reflections[arc])
        assert all(signed[s] == 2 * under[s] for s in ("m", "gamma_u"))
        assert signed["m"] == 0 and product != identity
        results[key] = {
            "cap_arc_entries_in_traversal": cap_arc if direction == 1 else tuple(map(rotate, cap_arc)),
            "mixed_crossings_in_order": events,
            "linking_m_gamma_u": [signed[s] // 2 for s in ("m", "gamma_u")],
            "trefoil_under_word_crossing_arc_exponent": word,
            "reflection_product_as_images_of_1_2_3": product,
            "trefoil_piercing_lower_bound_for_transverse_spanning_disk": 2,
            "upper_saddle_piercing_lower_bound_for_transverse_spanning_disk": abs(under["gamma_u"]),
        }

    postband = read(POSTBAND)
    carried = {mark["name"]: mark for mark in postband["material"]
               if mark["name"] in ("disk-2", "disk-3")}
    assert all(carried[f"disk-{i}"]["output_component"] == "U1" for i in (2, 3))
    assert [carried[f"disk-{i}"]["inherited_disk_intersection_sign"] for i in (2, 3)] == [-1, 1]
    print(json.dumps({
        "task": "SSR-E03ck",
        "date": "2026-11-30",
        "timezone": "America/New_York",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "exact_serving_telemetry": "unavailable",
        "request_baseline": "31ec30b9b93e",
        "input_sha256": INPUTS,
        "move4_chart_crossings": len(twins) // 4,
        "meridian_arc_named_by_initial_undercut": reflections,
        "checked_self_crossing_relations": crossing_relations,
        "move4_spoke_edges_and_punctures": [p2, p3],
        "longitude_entries_in_printed_direction": longitude,
        "frozen_return_circles": results,
        "postband_marked_endpoints": carried,
        "postband_framed_attaching_curves": postband["framed_attaching_curves"],
        "postband_handle_counts": postband["handle_counts"],
        "closing_4_handle": postband["closing_4_handle"],
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
