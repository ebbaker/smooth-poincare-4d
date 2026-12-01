"""SSR-E03cc. Projected contacts with the two complete attaching feet."""

from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import runpy


BASE = Path(__file__).resolve().parents[1]
ENGINE = "row1_move3_search/search.py"
RAW = runpy.run_path(str(BASE / ENGINE))
HASHES = {ENGINE: sha256((BASE / ENGINE).read_bytes()).hexdigest()}
COMPONENTS = ("I0", "I1", "m", "gamma_u")


def read(relative):
    data = (BASE / relative).read_bytes()
    HASHES[relative] = sha256(data).hexdigest()
    return json.loads(data)


def pack(dart):
    return 4 * dart[0] + dart[1]


def show_edge(twins, dart):
    return [RAW["display"](d) for d in (dart, twins[dart])]


def triangle(chart, support):
    face = RAW["normalize_triangle"](tuple(map(pack, support)))
    twins, arrows = chart
    assert any(set(face) == set(f) for f in RAW["walk_faces"](twins))
    a, b, c = face
    rotate = RAW["rotate"]
    source = [rotate(u, n) for u in (c, a, b) for n in (-1, -2)]
    target = [a, rotate(b, 1), b, rotate(c, 1), c, rotate(a, 1)]
    mapping = dict(zip(source, target, strict=True))
    mapping.update({d ^ 2: e ^ 2 for d, e in list(mapping.items())})
    central = set(face) | {twins[d] for d in face}
    return RAW["type_three"](*chart, face), mapping, central


def deletion(chart, support):
    twins, arrows = chart
    face = tuple(map(pack, support))
    assert any(set(face) == set(f) for f in RAW["walk_faces"](twins))
    bases = {d & ~3 for d in face}
    interior = {b + i for b in bases for i in range(4)}
    exterior = {twins[d] for d in interior} - interior
    after = {d: e for d, e in twins.items() if d not in interior}
    parts = {}
    for start in exterior:
        path = [start]
        while twins[path[-1]] in interior:
            path.append(twins[path[-1]] ^ 2)
            assert len(path) <= 3
        assert len(path) == 3
        after[start] = twins[path[-1]]
        parts.update({d: (start, i) for i, d in enumerate(path)})
    return (after, {d: arrows[d] for d in after}), parts


def describe(crossing, dart, arrows):
    other = (dart & ~3) + (1 if dart % 2 == 0 else 0)
    return {
        "label": crossing,
        "other_component": COMPONENTS[abs(arrows[other]) - 1],
        "other_over_foot": other % 2 == 1,
        "crossing_sign": RAW["crossing_sign"](arrows, dart & ~3),
    }


def advance(chart, feet, move):
    twins, arrows = chart
    kind, support = move
    contacts = []
    if "birth" in kind or "inverse" in kind:
        if isinstance(support, dict):
            ports = list(map(pack, support["ports"]))
            labels = [4 * c for c in support["new_labels"]]
        else:
            ports, labels = list(map(pack, support[:2])), list(map(pack, support[2:]))
        assert all(d not in ports and twins[d] not in ports for d, *_ in feet)
        target = RAW["insert_two"](*chart, *ports, *labels)
        return target, feet, contacts
    is_triangle = len(support) == 3
    result = triangle(chart, support) if is_triangle else deletion(chart, support)
    target, mapping = result[:2]
    moved = []
    for i, (dart, low, mid, high) in enumerate(feet, 1):
        if dart not in mapping and twins[dart] not in mapping:
            assert target[0][dart] == twins[dart], (move, show_edge(twins, dart))
            moved.append((dart, low, mid, high))
            continue
        if is_triangle:
            next_dart = mapping.get(dart, dart)
            central = dart in result[2]
        else:
            next_dart, part = mapping[dart]
            central = part == 1
            low, mid, high = ((part + value) / 3 for value in (low, mid, high))
        moved.append((next_dart, low, mid, high))
        record = {
            "foot": i,
            "position_in_support": "central" if central else "exterior_germ",
            "before": show_edge(twins, dart),
            "after": show_edge(target[0], next_dart),
        }
        if central:
            record["crossings"] = [
                describe(d // 4, d, arrows) for d in (dart, twins[dart])
            ]
        contacts.append(record)
    RAW["check_arrows"](*target)
    return target, moved, contacts


def verify_feet(chart, feet, rows):
    for (dart, _, mid, _), i in zip(feet, (1, 2), strict=True):
        row, = (r for r in rows if r["mark"] == f"foot-{i}")
        assert show_edge(chart[0], dart) == [row["dart_raw"], row["mate_raw"]]
        assert mid == Fraction(*row["fraction_from_dart_to_mate"])


def lineage():
    stages = {}
    moves5 = read("row1_move5_faces/word.json")["certificate"]["moves"]
    curl = read("row1_curl6/receipt.json")
    stages["5"] = [(m, None, None) for m in moves5]
    stages["6"] = [
        (("mixed RIII", curl["mixed_III_raw"]), None, None),
        (("pure RI", curl["pure_RI_raw"]), None, curl["endpoint_raw"]),
    ]
    for i in range(7, 15):
        levels = read(f"row1_move{i}_marks/receipt.json")["levels"]
        stages[str(i)] = [(s["move"], s["marks"], s.get("endpoint_raw")) for s in levels[1:]]
        if i == 9:
            levels = read("row1_move9_corner_marks/arm_b.json")["levels"]
            stages["9 B"] = [(s["move"], s["marks"], None) for s in levels[1:]]
    fifteen = read("row1_move15_marks/receipt.json")
    target15 = fifteen["levels"][1]
    stages["15"] = [(("pure RIII", fifteen["faces"]["raw"]["forward"]),
                     target15["marks"], target15["endpoint_raw"])]
    for label, path in (
        ("16 preparation", "row1_move16_preparation/word.json"),
        ("16 nested 13", "row1_move16_nested13/word.json"),
        ("17", "row1_move17_preparation/word.json"),
    ):
        source = read(path)
        stages[label] = [(step["move"], None, None) for step in source["steps"]]
        last = source["endpoint"]
        move, _, _ = stages[label][-1]
        stages[label][-1] = (move, last.get("marks"), last.get("endpoint_raw"))
    return stages


def initial_state():
    source = read("row1_move4_faces/receipt.json")["witness"]["endpoint"]
    return RAW["initial"](source), [
        (pack([27, 1]), Fraction(5, 12), Fraction(1, 2), Fraction(7, 12)),
        (pack([51, 2]), Fraction(1, 6), Fraction(1, 3), Fraction(1, 2)),
    ]


def main():
    chart, feet = initial_state()
    assert show_edge(chart[0], feet[1][0])[1] == [14, 0]
    normalized = read("row1_move4_face_replay/receipt.json")["spherogram_endpoint"]
    disk = read("row1_cap2_upper_disk/receipt.json")["full"]
    start = RAW["initial"](normalized)
    lobes = {i: {tuple(d) for f in lobe["faces"] for d in f}
             for i, lobe in enumerate(disk["lobes"])}
    initial_access = []
    heights = {pack(d): h for d, h in disk["witnesses"][0]["heights"]}
    for dart, low, _, high in feet:
        d = RAW["normalized_slot"](chart[1], dart)
        e = start[0][d]
        incident = [
            [i for i, lobe in lobes.items() if tuple(RAW["display"](q)) in lobe]
            for q in (d, e)
        ]
        assert incident[0] == incident[1]
        result = {"edge": show_edge(chart[0], dart), "lobe_faces_on_both_sides": incident}
        if incident[0]:
            i, = incident[0]
            result["lobe_normal"] = disk["lobes"][i]["normal"]
            h0, h1 = heights[d ^ 2], heights[e]
            result["edge_endpoint_heights"] = [h0, h1]
            result["foot_heights"] = [str(h0 + (h1 - h0) * t) for t in (low, high)]
        initial_access.append(result)
    reports = []
    for stage, operations in lineage().items():
        contacts = []
        for index, (move, marked, signed) in enumerate(operations, 1):
            chart, feet, case = advance(chart, feet, move)
            if signed is not None:
                assert chart == RAW["initial"](signed), (stage, index)
            if marked is not None:
                verify_feet(chart, feet, marked)
            if case:
                contacts.append({"step": index, "move": move, "contacts": case})
        reports.append({"stage": stage, "operations_checked": len(operations),
                        "feet_touched_by_selected_strands": contacts})
    finish = read("row1_move17_band_slots/receipt.json")
    actual = []
    for (dart, low, mid, high), witness in zip(feet, finish["feet"], strict=True):
        edge = show_edge(chart[0], dart)
        assert edge == witness["joint_edge_in_printed_direction"]
        assert mid == Fraction(*witness["joint_printed_center"])
        assert (low, high) == tuple(map(lambda q: Fraction(*q),
                                        witness["joint_printed_closed_interval"]))
        actual.append({"edge": edge, "interval": [str(low), str(high)]})
    return {"task": "SSR-E03cc", "initial_access": initial_access, "terminal_feet": actual,
            "stages": reports, "input_sha256": HASHES}


if __name__ == "__main__":
    print(json.dumps(main(), indent=1))
