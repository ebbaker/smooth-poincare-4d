"""Compare the four disk punctures between the two selected foot points."""

from collections import defaultdict
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent
COMPUTATIONS = HERE.parent.parent
INPUTS = {
    "row1_cap2_upper_disk/transport/receipt.json":
        "a3a4f783caed6af63a36755867eadb3441734c7a093db134781133cf77c1e680",
    "row1_move5_faces/receipt.json":
        "f9790f892d59d9d601d064a8771c8e2a385e8c17897f0804cf770d88627b6606",
    "row1_move5_check/receipt.json":
        "7c4c05ac0c9cde12475205736cdb70c6a35565e0cdf6eadbce6b84bed8159253",
    "row1_move5_feet/receipt.json":
        "bfab4a753c0f9e07f18ed24b48f98560eb64552311fa7211461ebeb6eae96f0d",
    "row1_curl6/receipt.json":
        "44a645a2db19e3dbb0ecf5ddb38f629807c64050bc8040ea15124e4272cc6e78",
    "row1_movie/stage_1.json":
        "af35b3abf265d7931dd1b65b21033444e5a32b6dadfd0fbb295d71b5005b726f",
}


def load():
    contents = []
    for name, expected in INPUTS.items():
        data = (COMPUTATIONS / name).read_bytes()
        assert sha256(data).hexdigest() == expected, name
        contents.append(json.loads(data))
    return contents


def across(dart):
    return rotate(dart, 2)


def rotate(dart, offset):
    return dart[0], (dart[1] + offset) % 4


def mates(chart):
    groups = defaultdict(list)
    for label, row in zip(chart["crossing_labels"], chart["pd"], strict=True):
        for i, edge in enumerate(row):
            groups[edge].append((label, i))
    return {d: e for a, b in groups.values() for d, e in ((a, b), (b, a))}


def read_i0(chart, twins):
    cycle = list(map(tuple, chart["component_entries_by_live_slot"][0]))
    directed_edges = [(across(entry), twins[across(entry)]) for entry in cycle]
    assert [e for _, e in directed_edges] == cycle[1:] + cycle[:1]
    assert len(set(directed_edges)) == len(cycle)
    return cycle, {edge: index for index, edge in enumerate(directed_edges)}


def foot_path(twins, kept, anchor, terminal):
    edges = []
    old_dart = anchor
    while True:
        following = twins[old_dart]
        assert (old_dart, following) not in edges
        edges.append((old_dart, following))
        if following[0] in kept:
            assert following == terminal
            return edges
        old_dart = across(following)


def rational(value):
    return [value.numerator, value.denominator]


def mark_foot(pure_foot, twins, joint_labels, lengths, indices):
    raw_edge = (tuple(pure_foot["dart"]), tuple(pure_foot["mate"]))
    anchor, terminal = tuple((joint_labels[label], slot) for label, slot in raw_edge)
    path = foot_path(twins, set(joint_labels.values()), anchor, terminal)
    lengths = tuple(Fraction(n) for n in lengths)
    assert len(path) == len(lengths) and sum(lengths) == 1
    center = Fraction(pure_foot["normalized_subedge_position"])
    left = Fraction(0)
    found = []
    for edge, length in zip(path, lengths, strict=True):
        edge_index = indices[edge]
        if left < center < left + length:
            found.append((edge, (center - left) / length, edge_index))
        left += length
    (dart, mate), parameter, index = found.pop()
    assert not found
    return {
        "pure_dart_then_pure_mate": raw_edge,
        "pure_direction_agreement_with_printed_I0": 1,
        "pure_direction_agreement_with_disk_induced_I0": -1,
        "normalized_joint_subedges_printed_order": path,
        "subedge_lengths_from_named_dart": list(map(rational, lengths)),
        "fraction_along_pure_edge_from_named_dart": rational(center),
        "dart": dart,
        "mate": mate,
        "fraction_from_dart_to_mate": rational(parameter),
        "cycle_edge_index": index,
    }


def read_puncture(row, indices):
    assert row["kind"] == "puncture" and row["signed_component"] == -1
    dart, mate = tuple(row["dart_normalized"]), tuple(row["mate_normalized"])
    fraction = Fraction(*row["fraction"])
    assert 0 < fraction < 1 and row["intersection_sign"] in (-1, 1)
    return dict(mark=row["mark"], intersection_sign=row["intersection_sign"],
                dart=dart, mate=mate, fraction_from_dart_to_mate=rational(fraction),
                cycle_edge_index=indices[dart, mate])


def point_position(row):
    return row["cycle_edge_index"] + Fraction(*row["fraction_from_dart_to_mate"])


def intervals(feet, punctures, modulus):
    assert len({point_position(mark) for mark in feet + punctures}) == 6
    result = []
    for start, finish in ((0, 1), (1, 0)):
        base = point_position(feet[start])
        length = (point_position(feet[finish]) - base) % modulus
        distances = [(point_position(row) - base) % modulus for row in punctures]
        ordered = [row for d, row in sorted(zip(distances, punctures)) if 0 < d < length]
        signs = [row["intersection_sign"] for row in ordered]
        result.append(dict(from_foot=start + 1, to_foot=finish + 1,
                           ordered_marks=[row["mark"] for row in ordered],
                           signs=signs, unsigned=len(signs), algebraic=sum(signs)))
    assert sum(row["unsigned"] for row in result) == 4
    return result


def read_level(move, chart, puncture_rows, feet, pure_chart, joint_labels):
    twins = mates(chart)
    pure_twins = mates(pure_chart)
    assert all(pure_twins[tuple(f["dart"])] == tuple(f["mate"]) for f in feet)
    cycle, indices = read_i0(chart, twins)
    foot_marks = [mark_foot(foot, twins, joint_labels, lengths, indices)
                  for foot, lengths in zip(feet, ((1,), ("1/3", "1/2", "1/6")), strict=True)]
    first_path, second_path = [set(foot["normalized_joint_subedges_printed_order"])
                               for foot in foot_marks]
    assert first_path.isdisjoint(second_path)
    punctures = [read_puncture(row, indices) for row in puncture_rows]
    assert [row["mark"] for row in punctures] == [f"disk-{i}" for i in range(1, 5)]
    foot_punctures = []
    for foot in foot_marks:
        path = foot["normalized_joint_subedges_printed_order"]
        assert [(indices[path[0]] + i) % len(cycle) for i in range(len(path))] == [
            indices[edge] for edge in path
        ]
        foot_punctures.append([row["mark"] for row in punctures
                               if (row["dart"], row["mate"]) in path])
    assert foot_punctures == [[], []]
    return dict(move=move, crossings=len(chart["crossing_labels"]),
                printed_i0_entry_cycle=cycle, selected_feet=foot_marks, punctures=punctures,
                punctures_on_entire_pure_foot_edges=foot_punctures,
                ordered_open_intervals=intervals(foot_marks, punctures, len(cycle)))


def i0_punctures(rows):
    return [row for row in rows if row.get("component") == "I0" and row["kind"] == "puncture"]


def puncture_edge(row):
    return tuple(row["dart_normalized"]), tuple(row["mate_normalized"])


def check_middle(before_marks, middle_marks, middle_mates, ab, removed_label):
    assert all(middle_mates[dart] == mate for dart, mate in map(puncture_edge, middle_marks))
    changed, = [(a, b) for a, b in zip(before_marks, middle_marks, strict=True) if a != b]
    p, q = changed
    assert p["mark"] == q["mark"] == "disk-3"
    assert p["intersection_sign"] == q["intersection_sign"] == 1
    assert p["signed_component"] == q["signed_component"] == -1
    assert p["fraction"] == q["fraction"] == [1, 2]
    a, b, c = map(tuple, ab["mixed_III_normalized"])
    old_ports = (rotate(c, -1), across(c), rotate(a, -1), across(a), rotate(b, -1), across(b))
    new_ports = (a, rotate(b, 1), b, rotate(c, 1), c, rotate(a, 1))
    boundary = dict(zip(old_ports, new_ports, strict=True))
    assert tuple(boundary[d] for d in puncture_edge(p)) == puncture_edge(q)
    surviving = {d[0] for d in middle_mates} - {removed_label}
    merged = foot_path(middle_mates, surviving, *puncture_edge(p))
    assert len(merged) == 3 and merged[1] == puncture_edge(q)
    assert (1 + Fraction(*q["fraction"])) / 3 == Fraction(*p["fraction"])
    return dict(mark=q["mark"], intersection_sign=q["intersection_sign"],
                dart=puncture_edge(q)[0], mate=puncture_edge(q)[1],
                fraction_from_dart_to_mate=q["fraction"],
                path_joined_in_equal_thirds_by_RI=merged)


def main():
    ac, w, x, y, ab, pure = load()
    check = x["endpoint"]
    normalized_to_pure = check["signed_projection"]
    assert x["series"][-1]["ordered_pure_arrows"] == [[0, 1], [1, 1]]
    assert all(shift == 0 for _, _, shift in normalized_to_pure)
    joint_labels = {p: j for j, p, _ in normalized_to_pure}
    assert sorted((p, j, 0) for p, j in joint_labels.items()) == [
        tuple(row) for row in w["witness"]["stage_to_endpoint_chart"]
    ]
    feet = y["inverse_levels_17_through_5"]["5"]
    assert [row["dart"] for row in feet] == [[0, 1], [10, 2]]
    assert all(row["component"] == 0 and row["printed_arrow_sign_toward_dart"] == -1
               and row["induced_arrow_sign_toward_dart"] == 1 for row in feet)

    before = check["spherogram_endpoint"]
    between = ab["after_III_normalized"]
    after = ab["endpoint_normalized"]
    word = ac["series"][-3:]
    for chart, step in zip((before, between, after), word, strict=True):
        assert sha256(json.dumps(chart, sort_keys=True).encode()).hexdigest() == step["diagram_sha256"]
    i0_after_five = i0_punctures(ac["disk_punctures_after_move5"])
    i0_after_six = i0_punctures(ac["disk_punctures_after_move6"])
    assert (i0_punctures(word[0]["marks"]) == i0_after_five == i0_after_six ==
            i0_punctures(word[2]["marks"]))
    assert word[1]["move"] == ["mixed RIII", ab["mixed_III_raw"]]
    assert word[2]["move"] == ["pure RI", ab["pure_RI_raw"]]
    middle_mates = mates(between)

    pure_moves = pure["search"]["moves"]
    removed, = ab["pure_RI_raw"]
    removed_label = removed[0]
    assert pure_moves[5]["move"] == ["RI", 5, [5]] and joint_labels[5] == removed_label
    middle = check_middle(i0_after_five, i0_punctures(word[1]["marks"]),
                          middle_mates, ab, removed_label)
    five = read_level(5, before, i0_after_five, feet, pure_moves[4]["diagram"], joint_labels)
    six = read_level(6, after, i0_after_six, feet, pure_moves[5]["diagram"],
                     {p: j for p, j in joint_labels.items() if j != removed_label})
    support_labels = {d[0] for d in ab["mixed_III_normalized"]} | {removed_label}
    for first, second in zip(five["selected_feet"], six["selected_feet"], strict=True):
        path = first["normalized_joint_subedges_printed_order"]
        assert path == second["normalized_joint_subedges_printed_order"]
        assert first["fraction_from_dart_to_mate"] == second["fraction_from_dart_to_mate"]
        assert all(d[0] not in support_labels and e[0] not in support_labels
                   and middle_mates[d] == e for d, e in path)
    assert five["ordered_open_intervals"] == six["ordered_open_intervals"]
    assert [r["ordered_marks"] for r in five["ordered_open_intervals"]] == [
        ["disk-2", "disk-3"], ["disk-4", "disk-1"]
    ]
    assert [r["signs"] for r in five["ordered_open_intervals"]] == [[-1, 1], [1, -1]]

    return {
        "packet": "SSR-E03ad",
        "date": "2026-11-30 America/New_York",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "dispatch": "gpt-6.2-sol/ultra",
        "serving_telemetry": "unavailable",
        "request_baseline": "024650ca71a7",
        "execution_checkout": "c74de3a1b7e40846bdc36cdfca3a49886a755389",
        "input_sha256": INPUTS,
        "orientation": "printed upper I0 from the outgoing dart to its mate",
        "cycle_edge_index": "zero-based index of the preceding component entry",
        "checked_material_transitions": [
            dict(move=step["move"], crossings=step["crossings"],
                 diagram_sha256=step["diagram_sha256"]) for step in word
        ],
        "moved_puncture_between_mixed_III_and_pure_RI": middle,
        "same_pure_open_edge_perturbations_preserve_partition": True,
        "scope": "chosen y convention; two marked points and four punctures in each chart",
        "levels": [five, six],
    }


if __name__ == "__main__":
    print(json.dumps(main(), indent=2))
