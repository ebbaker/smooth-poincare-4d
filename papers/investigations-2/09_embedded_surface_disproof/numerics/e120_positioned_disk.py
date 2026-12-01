"""Audit the rational two-hit relocation on the original signed #75 old dot."""
from fractions import Fraction
from hashlib import sha256
import json
from math import floor
from pathlib import Path

HERE = Path(__file__).resolve().parent
SOURCE = HERE.parent / "02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json"
E116 = HERE / "e116_full_disk"
INPUTS = {
    SOURCE: "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd",
    E116 / "receipt.json": "cf84260ebef3f9e639983082c8837c26e818dc83b54c4be07fadaad1c5cabeaa",
    E116 / "witness.json": "e0e32e47fb49a8ace38fd36e4871f6afbbba0e61e4efe481f0059957727e4262",
}


def opposite(dart):
    return dart[0], (dart[1] + 2) % 4


def directed_edges(word):
    return [(opposite(first), second) for first, second in zip(word, word[1:] + word[:1])]


def fractional_height(a, b):
    assert a * b < 0
    return Fraction(abs(a), abs(b - a))


def fraction(value):
    return Fraction(*value)


def q(value):
    return [value.numerator, value.denominator]


def levels_for(words, component, start):
    incoming = {(label, slot % 2): (name, slot)
                for name, word in words.items() for label, slot in word}
    cycle = words[component]
    index = cycle.index(start) + 1
    levels, advances = {}, []
    running = 0
    for label, slot in cycle[index:] + cycle[:index]:
        over, over_slot = incoming[label, 1]
        if slot % 2 == 0 and over == "U1":
            change = 1 if (over_slot - slot) % 4 == 3 else -1
            running += change
            advances.append(((label, slot), change))
        levels[(label, slot)] = running
    assert running == 0
    return levels, advances


def main():
    for path, digest in INPUTS.items():
        assert sha256(path.read_bytes()).hexdigest() == digest
    chart = json.loads(SOURCE.read_bytes())
    receipt = json.loads((E116 / "receipt.json").read_bytes())
    witness = json.loads((E116 / "witness.json").read_bytes())
    names = receipt["components"]
    raw_entries = chart["chart_in_raw_slots_and_inherited_printed_arrows"]["component_entries_by_live_slot"]
    raw = dict(zip(names, [list(map(tuple, word)) for word in raw_entries], strict=True))
    moved = dict(zip(names, [list(map(tuple, word)) for word in witness["final_words"]], strict=True))
    heights = {tuple(d): h for d, h in witness["height_levels_on_left"]}
    assert all(heights[d] < 0 for d in moved["U1"])

    u0 = raw["U0"]
    origin = u0.index((27, 3))
    u0 = u0[origin:] + u0[:origin]
    u0_edges = directed_edges(u0)
    assert len(u0_edges) == 46
    rail = [tuple(map(tuple, edge)) for edge in chart["rails_from_foot1_to_foot2_including_belt_crossings"]["U0"]]
    assert u0_edges[:11] == rail
    joins = {}
    for foot in chart["feet"]:
        row, = (r for r in foot["junctions"] if r["output_component"] == "U0")
        edge = tuple(map(tuple, row["edge_from_old_germ"]))
        parameter = fraction(row["fraction"])
        if edge not in u0_edges:
            edge, parameter = edge[::-1], 1 - parameter
        joins[foot["foot"]] = u0_edges.index(edge) + parameter
    assert joins == {"foot-1": Fraction(1, 2), "foot-2": Fraction(21, 2)}

    starts = {"U0": (52, 0), "m": (123, 0), "gamma_u": (39, 0)}
    sheets = {name: levels_for(moved, name, start)[0] for name, start in starts.items()}
    _, u0_advances = levels_for(raw, "U0", starts["U0"])
    assert u0_advances == [((7, 0), 1), ((29, 0), -1)]
    axis_coordinates = [(u0.index(dart), change) for dart, change in u0_advances]
    old, fixed = {}, []
    for name, first, last, sign in receipt["left_disk"]["signed_hits_departure_to_arrival"]:
        edge = tuple(first), tuple(last)
        entry, last = opposite(edge[0]), edge[1]
        assert edge in directed_edges(raw[name]) and edge in directed_edges(moved[name])
        a, b = heights[entry], heights[last]
        parameter = fractional_height(a, b)
        assert sign == (1 if b > a else -1)
        row = {"component": name, "edge": edge, "fraction": q(parameter),
               "paired_heights": [a, b], "sign": sign, "rim_zero_sheet": -sheets[name][entry]}
        if name == "U0":
            old[sign] = u0_edges.index(edge) + parameter, row
        else:
            fixed.append(row)
    assert [(r["component"], r["sign"], r["rim_zero_sheet"]) for r in fixed] == [
        ("m", 1, 0), ("m", -1, -1), ("m", -1, 0), ("m", 1, 1),
        ("gamma_u", -1, -1), ("gamma_u", 1, -1), ("gamma_u", -1, 0),
    ]
    assert old[-1][0] == Fraction(15, 2) and old[1][0] == Fraction(26, 3)
    assert old[-1][1]["rim_zero_sheet"] == old[1][1]["rim_zero_sheet"] == 0
    marks = {row["name"]: row for row in chart["material"]}
    assert fixed[-1]["edge"] == tuple(map(tuple, marks["disk-7"]["edge"]))
    assert fixed[-1]["fraction"] == marks["disk-7"]["fraction_from_first_dart"]

    windows = {}
    choices = (
        (-1, "disk-1", Fraction(-11, 2), Fraction(31, 4), -46, "foot-1"),
        (1, "disk-4", Fraction(17, 2), Fraction(43, 2), 0, "foot-2"),
    )
    for sign, mark, low, high, shift, foot in choices:
        source, hit = old[sign]
        row = marks[mark]
        edge = tuple(map(tuple, row["edge"]))
        assert row["output_component"] == "U0" and row["inherited_disk_intersection_sign"] == sign
        assert edge not in rail
        target = u0_edges.index(edge) + fraction(row["fraction_from_first_dart"]) + shift
        assert low < min(source, target) < max(source, target) < high
        assert min(target, source) < joins[foot] < max(target, source)
        assert all(not min(target, source) < other < max(target, source)
                   for name, other in joins.items() if name != foot)
        assert all(not min(target, source) < point + offset < max(target, source)
                   for point, _ in axis_coordinates for offset in (-46, 0))
        time = (joins[foot] - source) / (target - source)
        assert 0 < time < 1
        slopes = (target - low) / (source - low), (high - target) / (high - source)
        assert all(slope > 0 for slope in slopes)
        windows[mark] = {
            "original_hit": hit, "target_edge": edge, "target_fraction": row["fraction_from_first_dart"],
            "pl_knots_input": list(map(q, (low, source, high))),
            "pl_knots_output": list(map(q, (low, target, high))),
            "pl_slopes": list(map(q, slopes)),
            "crossed_join": foot, "crossing_time": q(time),
            "raw_edge_indices_met_in_order": [edge_index % 46 for edge_index
                                              in range(floor(source), floor(target) + sign, sign)],
        }
    assert windows["disk-1"]["crossing_time"] == [6, 11]
    assert windows["disk-4"]["crossing_time"] == [11, 76]
    assert windows["disk-1"]["pl_slopes"] == [[1, 78], [157, 3]]
    assert windows["disk-4"]["pl_slopes"] == [[77, 1], [1, 77]]
    assert marks["Lplus"]["edge"] == [[33, 0], [15, 2]]
    assert marks["Lplus"]["fraction_from_first_dart"] == [1, 2]
    assert u0_edges.index(((15, 2), (33, 0))) + Fraction(1, 2) == Fraction(43, 2)
    print(json.dumps({
        "date": "2026-12-01", "task": "E120", "baseline": "726be8d",
        "input_sha256": list(INPUTS.values()), "edge_period": len(u0_edges),
        "old_dot_directed_edges": u0_edges,
        "rail_closed_coordinates": [q(joins["foot-1"]), q(joins["foot-2"])],
        "axis_underpasses_on_old_dot": u0_advances, "axis_advances_at_coordinates": axis_coordinates,
        "material_windows": windows, "fixed_hits_original_chart": fixed,
        "geometric_counts": [2, 0, 4, 3, 0], "signed_counts": [0, 0, 0, -1, 0],
    }, indent=2))


if __name__ == "__main__":
    main()
