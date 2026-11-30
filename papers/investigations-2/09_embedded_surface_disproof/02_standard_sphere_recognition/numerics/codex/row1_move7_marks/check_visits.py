"""Cross-check the four pointed III moves using cyclic crossing visits alone."""

from collections import defaultdict
from fractions import Fraction
import json
from pathlib import Path


BASE = Path(__file__).resolve().parent.parent


def read(path):
    return json.loads((BASE / path).read_bytes())


def rotate(dart, slots):
    label, slot = dart
    return label, (slot + slots) % 4


def visits(chart):
    return [[tuple(dart) for dart in strand] for strand in
            chart["component_entries_by_live_slot"]]


def directors(cycles):
    """Index an edge from both ends by its printed component and position."""
    positions = {}
    for component, strand in enumerate(cycles):
        for i, visit in enumerate(strand):
            tail = rotate(visit, 2)
            head = strand[(i + 1) % len(strand)]
            positions[tail] = (component, i, True)
            positions[head] = (component, i, False)
    return positions


def read_points(cycles):
    disk = read("row1_cap2_upper_disk/transport/receipt.json")
    rows = disk["series"][-1]["marks"]
    feet = read("row1_cap2_upper_disk/intervals/receipt.json")["levels"][-1]
    assert feet["move"] == 6
    for i, foot in enumerate(feet["selected_feet"], 1):
        # Both normalized foot darts and their mates equal their raw labels at move 6.
        rows.append(dict(mark=f"foot-{i}", dart_raw=foot["dart"], mate_raw=foot["mate"],
                         fraction=foot["fraction_from_dart_to_mate"]))
    positions = directors(cycles)
    points = {}
    for row in rows:
        tail, head = map(tuple, (row["dart_raw"], row["mate_raw"]))
        c, i, forward = positions[tail]
        assert positions[head] == (c, i, not forward)
        t = Fraction(*row["fraction"])
        points[row["mark"]] = c, i, forward, t
    assert len(points) == 21
    return points


def swap_visits(cycles, corners):
    """Each edge bounding a III exchanges its two consecutive crossing visits."""
    old = directors(cycles)
    new = [strand.copy() for strand in cycles]
    used = set()
    for a, b in zip(corners, corners[1:] + corners[:1]):
        c, i, forward = old[rotate(a, 1)]
        assert old[tuple(b)] == (c, i, not forward)
        j = (i + 1) % len(cycles[c])
        assert (c, i) not in used and (c, j) not in used
        used.update(((c, i), (c, j)))
        new[c][i], new[c][j] = cycles[c][j], cycles[c][i]
    return new


def marked_edges(cycles, points):
    result = {}
    for name, (c, i, forward, t) in points.items():
        strand = cycles[c]
        tail, head = rotate(strand[i], 2), strand[(i + 1) % len(strand)]
        if not forward:
            tail, head = head, tail
        result[name] = tail, head, t
    return result


def normalized_cycles(cycles):
    entries = {dart for strand in cycles for dart in strand}
    return [[dart if (dart[0], 0) in entries else rotate(dart, 2) for dart in strand]
            for strand in cycles]


def check_partition(points):
    sites = defaultdict(set)
    for name, (c, i, forward, t) in points.items():
        sites[c, i, t if forward else 1 - t].add(name)
    assert len(sites) == 19
    assert {frozenset(names) for names in sites.values() if len(names) == 2} == {
        frozenset(("Rminus", "disk-2")), frozenset(("Pminus", "disk-5"))}
    order = [name for (c, _, _), group in sorted(sites.items()) if c == 0
             for name in group if name.startswith(("disk-", "foot-"))]
    k = order.index("foot-1")
    assert order[k:] + order[:k] == [
        "foot-1", "disk-2", "disk-3", "foot-2", "disk-4", "disk-1"]


def check_chart(cycles, chart):
    assert len(cycles) == len(chart["component_entries_by_live_slot"])
    for ours, other in zip(cycles, visits(chart), strict=True):
        k = other.index(ours[0])
        assert ours == other[k:] + other[:k]
    edges = {}
    for label, row in zip(chart["crossing_labels"], chart["pd"], strict=True):
        for i, edge in enumerate(row):
            edges[label, i] = edge
    for strand in cycles:
        for a, b in zip(strand, strand[1:] + strand[:1]):
            assert edges[rotate(a, 2)] == edges[b]


def trace(certificate):
    source = read("row1_curl6/receipt.json")["endpoint_raw"]
    cycles = visits(source)
    check_chart(cycles, source)
    points = read_points(cycles)
    check_partition(points)
    levels = []
    for i, recorded in enumerate(certificate["levels"]):
        if i:
            kind, face = certificate["moves"][i - 1]
            assert kind == ("pure RIII" if i == 4 else "mixed RIII")
            cycles = swap_visits(cycles, face)
        normalized = normalized_cycles(cycles)
        check_chart(cycles, recorded["endpoint_raw"])
        check_chart(normalized, recorded["endpoint_normalized"])
        # The index and parameter of each open interval along its strand
        # persist under the chosen boundary and central matching.
        levels.append((marked_edges(cycles, points), marked_edges(normalized, points)))
    assert len(levels) == 5 and len(certificate["moves"]) == 4
    check_chart(cycles, certificate["endpoint"])
    return levels


def main():
    certificate = read("row1_move7_faces/word.json")["certificate"]
    expected = trace(certificate)
    reported = read("row1_move7_marks/receipt.json")["levels"]
    for (raw, normalized), level in zip(expected, reported, strict=True):
        rows = {p["mark"]: p for p in level["marks"]}
        assert rows.keys() == raw.keys()
        for chart, positions in (("raw", raw), ("normalized", normalized)):
            for name, (tail, head, t) in positions.items():
                p = rows[name]
                assert tuple(p["dart_" + chart]) == tail
                assert tuple(p["mate_" + chart]) == head
                assert Fraction(*p["fraction_from_dart_to_mate"]) == t
    print("All 21 named positions agree in both chart conventions at all five levels.")


if __name__ == "__main__":
    main()
