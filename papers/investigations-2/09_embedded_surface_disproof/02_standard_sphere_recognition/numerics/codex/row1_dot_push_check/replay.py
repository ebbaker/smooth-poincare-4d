"""SSR-E03cm: independently read the based paths and evaluate the endpoint push."""

from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
PATHS = {
    "lobe_chart": "row1_move4_face_replay/receipt.json",
    "lobe_disk": "row1_cap2_upper_disk/receipt.json",
    "material_transport": "row1_dot_curtain_check/receipt.json",
    "chart_reader": "row1_dot_curtain_check/replay.py",
    "strip": "row1_lower_strip/receipt.json",
    "belt": "row1_lower_strip_check/receipt.json",
    "access": "row1_lower_access_check/receipt.json",
    "request": "../../../research-progress/handoffs/REQUEST_SSR_E03_DOT_POINT_PUSH_20261130.md",
}
CHART = runpy.run_path(str(BASE / PATHS["chart_reader"]))
pack, show, Chart = (CHART[k] for k in ("pack", "show", "Chart"))
FRAMED = ("m", "gamma_u")
GENERATOR = {10: "B", 16: "A", 21: "C"}
IDENTITY = (1, 0, 0, 1)


def inverse(word):
    return [(name, -power) for name, power in word[::-1]]


def reduce_free(word):
    result = []
    for name, power in word:
        if result and result[-1] == (name, -power):
            result.pop()
        else:
            result.append((name, power))
    return result


def multiply(first, second):
    a, b, c, d = first
    e, f, g, h = second
    return a*e + b*g, a*f + b*h, c*e + d*g, c*f + d*h


def evaluate(word, matrices):
    value = IDENTITY
    for name, power in word:
        a, b, c, d = matrices[name]
        assert a*d - b*c == 1 and abs(power) == 1
        factor = (a, b, c, d) if power == 1 else (d, -b, -c, a)
        value = multiply(value, factor)
    return value


def trefoil_presentation(chart):
    cycle = chart.cycles["m"]
    breaks = [p for p in cycle if p % 2 == 0 and chart.crossing(p)["other_component"] == "m"]
    assert {p // 4 for p in breaks} == GENERATOR.keys()
    k = cycle.index(breaks[0])
    labels = {}
    for p in cycle[k:] + cycle[:k]:
        if p in breaks:
            letter = GENERATOR[p // 4]
        labels[p] = letter
    relators = {}
    for d in breaks:
        crossing = chart.crossing(d)
        assert crossing["sign"] == 1
        label = d // 4
        incoming = labels[cycle[cycle.index(d) - 1]]
        outgoing = labels[d]
        over = labels[pack(crossing["other_entry"])]
        relators[label] = dict(incoming=incoming, over=over, outgoing=outgoing,
                               word=[(over, -1), (incoming, 1), (over, 1), (outgoing, -1)])
    assert all(chart.crossing(p)["other_component"] == "I0" or
               chart.crossing(p)["other_component"] == "I1" for p in chart.cycles["gamma_u"])
    return labels, relators


def subpath(chart, name, first, last, arrow):
    cycle = chart.cycles[name]
    i = cycle.index(pack(first))
    d = pack(last)
    rows = []
    for j in range(1, len(cycle)):
        p = cycle[(i + j*arrow) % len(cycle)]
        if p == d:
            return rows
        rows.append(p)
    raise AssertionError("terminal visit absent")


def framed_crossings(chart, visits, direction, generators):
    rows = []
    for p in visits:
        row = chart.crossing(p)
        spectator = row["other_component"]
        if spectator not in FRAMED:
            continue
        other = pack(row["other_entry"])
        letter = generators[other] if spectator == "m" else "G"
        rows.append({**row, "direction": direction, "signed_exponent": direction*row["sign"],
                     "meridian": letter})
    return rows


def word(crossings):
    return [(r["meridian"], r["signed_exponent"]) for r in crossings if not r["over"]]


def lobe_spoke(chart, lobe_side, heights, marks, puncture, expected_mate):
    row = marks[puncture]
    start, end = map(pack, row["edge"])
    assert chart.twin[start] == end == pack(expected_mate)
    assert lobe_side[start] == lobe_side[end] != 0
    assert row["parameter"] == [1, 2]
    assert heights[start ^ 2] == 1 and heights[end] == -1
    assert chart.crossing(end)["other_component"] == "I1"
    return {"edge": row["edge"], "fraction_from_first_dart": row["parameter"],
            "normal": lobe_side[end], "rim_spectator_height": heights[end],
            "loop_orientation_on_oriented_disk_for_positive_m_meridian": row["sign"]}


def run():
    data = {k: (BASE / f).read_bytes() for k, f in PATHS.items()}
    receipts = {k: json.loads(raw) for k, raw in data.items() if PATHS[k].endswith(".json")}
    chart = Chart(receipts["lobe_chart"]["spherogram_endpoint"], CHART["UPPER"])
    disk = receipts["lobe_disk"]["full"]["witnesses"][0]
    height = {pack(d): h for d, h in disk["heights"]}
    lobe_side = CHART["projection_lobes"](chart)
    technical = receipts["material_transport"]
    marks = technical["move4"]["disk_punctures"]
    for visit, other in [((11, 0), (11, 1)), ((4, 3), (4, 0))]:
        info = chart.crossing(pack(visit))
        assert info["other_component"] == "I1" and info["other_entry"] == other
    assert marks["disk-2"]["edge"] == [[6, 2], [11, 0]]
    assert marks["disk-3"]["edge"] == [[4, 1], [13, 0]]
    assert marks["disk-2"]["parameter"] == marks["disk-3"]["parameter"] == [1, 2]

    generators, relations = trefoil_presentation(chart)
    material = subpath(chart, "I0", (11, 0), (4, 3), 1)
    return_arc = subpath(chart, "I1", (4, 0), (11, 1), -1)
    material_rows = framed_crossings(chart, material, 1, generators)
    return_rows = framed_crossings(chart, return_arc, -1, generators)
    old = word(material_rows) + word(return_rows)
    assert old == [("C", -1), ("B", 1), ("A", -1), ("C", 1)]
    assert not [g for g, _ in old if g == "G"]

    stems = {}
    for name, end, direction, puncture, spoke_side in (
        ("X", (46, 1), -1, "disk-5", (46, 0)),
        ("Y", (3, 3), 1, "disk-6", (3, 0)),
    ):
        cap_path = subpath(chart, "I1", (11, 1), end, direction)
        rows = framed_crossings(chart, cap_path, direction, generators)
        approach = word(rows)
        local = [(generators[pack(spoke_side)], 1)]
        assert height[pack(spoke_side)] == -1
        info = lobe_spoke(chart, lobe_side, height, marks, puncture, spoke_side)
        stems[name] = {"rim_entries": list(map(show, cap_path)),
                       "framed_crossings": rows, "approach_word": approach, "spoke": info,
                       "meridian": local[0], "based_word": approach + local + inverse(approach)}
    x, y = (stems[n]["based_word"] for n in ("X", "Y"))
    assert x == [("C", 1)] and y == [("C", -1), ("A", 1), ("C", 1)]
    delta = y + y + inverse(x) + inverse(y)

    # At crossing 21, the positive relation C = A^-1 B A gives B = A C A^-1.
    relation = relations[21]
    assert [relation[k] for k in ("outgoing", "over", "incoming")] == ["C", "A", "B"]
    old_eliminated = reduce_free(old[:1] + [("A", 1), ("C", 1), ("A", -1)] + old[2:])
    new = reduce_free(old_eliminated + delta)
    assert new == []
    assert reduce_free(old_eliminated + inverse(delta)) != []
    matrices = {"A": (1, 1, 0, 1), "B": (1, 0, -1, 1), "G": IDENTITY}
    matrices["C"] = evaluate([("A", -1), ("B", 1), ("A", 1)], matrices)
    assert all(evaluate(r["word"], matrices) == IDENTITY for r in relations.values())
    old_matrix = evaluate(old, matrices)
    assert old_matrix != IDENTITY
    assert evaluate(old + delta, matrices) == IDENTITY

    strip = receipts["strip"]
    post = Chart(strip["chart_in_raw_slots_and_inherited_printed_arrows"], CHART["LOWER"])
    chosen = technical["postband"]["selected_route"]
    arc_labels = {r["entry"][0] for r in chosen}
    belt_entries = post.cycles["gamma_l"]
    belt_labels = {d // 4 for d in belt_entries}
    assert len(belt_labels) == len(belt_entries) == 4
    belt_rows = [post.crossing(p) for p in belt_entries]
    assert Counter(r["other_component"] for r in belt_rows) == {"U0": 2, "U1": 2}
    assert not arc_labels & belt_labels
    lower_disk_signs = [sum(r["sign"] for r in belt_rows if r["other_component"] == dot) // 2
                        for dot in ("U0", "U1")]
    assert lower_disk_signs == [-1, 1]
    assert receipts["belt"]["belt_sections"]["before"]["raw_intersection_signs_U0_U1_U2_m_gamma_u"] == [
        *lower_disk_signs, 0, 0, 0]
    assert receipts["access"]["operations_checked"] == 132
    assert technical["same_disk_count_and_printed_sum_U0_U1_m_gamma_u_gamma_l"] == [
        [2, 0], [2, 0], [2, 0], [1, -1], [0, 0]]
    assert len(technical["postband"]["marks"]) == len(strip["material"]) == 21
    assert strip["handle_counts"] == [1, 3, 3, 0, 1] and strip["closing_4_handle"]

    return {"task": "SSR-E03cm", "baseline": "31ec30b9b93e", "date": "2026-11-30",
            "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
            "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
            "input_sha256": {k: sha256(raw).hexdigest() for k, raw in data.items()},
            "material_framed_crossings": material_rows, "return_framed_crossings": return_rows,
            "trefoil_relations": relations, "old_word": old, "old_word_with_B_eliminated": old_eliminated,
            "stems": stems, "endpoint_track_in_time_order": ["Y", "Y", "X^-1", "Y^-1"],
            "endpoint_track_word": reduce_free(delta), "pushed_reduced_word": new,
            "old_SL2_matrix": old_matrix, "pushed_SL2_matrix": evaluate(old + delta, matrices),
            "lower_belt_rows": belt_rows, "belt_disk_raw_intersections_U0_U1": lower_disk_signs,
            "postband_mark_names": list(technical["postband"]["marks"]),
            "both_inverse_seams": technical["postband"]["seams"],
            "handle_inventory": technical["retained_handles"]}


if __name__ == "__main__":
    print(json.dumps(run(), indent=2))
