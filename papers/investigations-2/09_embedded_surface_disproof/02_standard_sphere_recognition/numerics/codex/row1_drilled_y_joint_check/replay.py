"""Independently restore the upper visits and compare the joint-link colors."""
from collections import Counter, defaultdict
from hashlib import sha256
import json
from pathlib import Path

BASE = Path(__file__).resolve().parents[1]
SOURCES = {
    "row1_move4_face_replay/receipt.json":
        "0c3df4ff655b9d172f6e03c5a3ab18542faa1b2c0ef473b92f64791a6132e06e",
    "row1_cap2_upper_disk/receipt.json":
        "9ff4512c258daf0510030e440303b305bf6f8099a2aba63a8ae7b17a55214e96",
    "row1_drilled_y_dot/receipt.json":
        "d1192998da8e9d7819de03e6877ae4720b9c6c0fb07b23d88580b49ea10b785f",
}


def source(path):
    blob = (BASE / path).read_bytes()
    assert sha256(blob).hexdigest() == SOURCES[path]
    return json.loads(blob)


def join_edges(chart):
    edges = defaultdict(list)
    for crossing, edge_labels in zip(chart["crossing_labels"], chart["pd"], strict=True):
        for slot, label in enumerate(edge_labels):
            edges[label].append((crossing, slot))
    twins = {}
    for first, second in edges.values():
        twins[first], twins[second] = second, first
    return twins


def interval(cycle, first, last):
    shift = cycle.index(first)
    rotated = cycle[shift:] + cycle[:shift]
    return rotated[1:rotated.index(last)]


def after(cycle, anchor, inserted):
    index = cycle.index(anchor) + 1
    return cycle[:index] + inserted + cycle[index:]


def before(cycle, anchor, inserted):
    index = cycle.index(anchor)
    return cycle[:index] + inserted + cycle[index:]


def face_count(cycles, signs):
    twins, crossing_visits = {}, defaultdict(set)
    for cycle in cycles.values():
        for (crossing, slot), target in zip(cycle, cycle[1:] + cycle[:1], strict=True):
            assert slot in (0, 3 if signs[crossing] == 1 else 1)
            crossing_visits[crossing].add(slot % 2)
            start = crossing, (slot + 2) % 4
            assert start not in twins and target not in twins
            twins[start], twins[target] = target, start
    assert set(map(frozenset, crossing_visits.values())) == {frozenset((0, 1))}
    root = min(twins)
    reached, pending = {root}, [root]
    while pending:
        crossing, slot = pending.pop()
        for adjacent in (twins[crossing, slot], (crossing, (slot + 1) % 4)):
            if adjacent not in reached:
                reached.add(adjacent)
                pending.append(adjacent)
    assert reached == twins.keys()
    remaining = set(twins)
    faces = 0
    while remaining:
        dart = first = min(remaining)
        faces += 1
        while True:
            remaining.remove(dart)
            j, s = dart
            dart = twins[j, (s + 1) % 4]
            if dart == first:
                break
    crossings = len(crossing_visits)
    assert len(twins) == 4 * crossings and faces == crossings + 2
    return crossings, faces


def linkings(cycles, signs):
    mixed_sums = Counter()
    visits = defaultdict(list)
    for name, cycle in cycles.items():
        for crossing, _ in cycle:
            visits[crossing].append(name)
    for crossing, names in visits.items():
        first, second = sorted(names)
        if first != second:
            mixed_sums[first, second] += signs[crossing]
    assert all(total % 2 == 0 for total in mixed_sums.values())
    return {"-".join(pair): total // 2 for pair, total in sorted(mixed_sums.items()) if total}


def fox_rows(cycles):
    above, below = {}, {}
    for cycle in cycles.values():
        generator = next(j for j, slot in reversed(cycle) if slot == 0)
        for j, slot in cycle:
            if slot:
                above[j] = generator
            else:
                below[j], generator = generator, j
    assert above.keys() == below.keys()
    return {j: (below[j], above[j], j) for j in sorted(above)}


def fox_solve(rows, prime):
    # For x -> -x+c, either signed conjugation gives in+out=2 over.
    pivots = {}
    for low_in, high, low_out in rows.values():
        row = Counter((low_in, low_out))
        row[high] -= 2
        for col, pivot in sorted(pivots.items()):
            factor = row[col] % prime
            for j, value in pivot.items():
                row[j] = (row[j] - factor * value) % prime
        support = {j: value % prime for j, value in row.items() if value % prime}
        if support:
            col = min(support)
            inverse = pow(support[col], -1, prime)
            pivots[col] = {j: value * inverse % prime for j, value in support.items()}
    missing = sorted(rows.keys() - pivots.keys())
    assert missing
    coloring = None
    if len(missing) > 1:
        colors = dict.fromkeys(missing, 0)
        colors[missing[1]] = 1
        for col, row in reversed(sorted(pivots.items())):
            colors[col] = -sum(value * colors[j] for j, value in row.items() if j != col) % prime
        assert all((colors[i] + colors[o] - 2*colors[h]) % prime == 0 for i, h, o in rows.values())
        assert len(set(colors.values())) > 1
        coloring = sorted(colors.items())
    return {
        "rank": len(pivots), "nullity": len(missing), "coloring_count": prime**len(missing),
        "free_arc_indices": missing, "nonconstant_coloring": coloring,
    }


def run():
    inputs = [source(path) for path in SOURCES]
    move, disk, dot = inputs[0]["spherogram_endpoint"], inputs[1]["full"], inputs[2]
    old, rim, trefoil, upper = [list(map(tuple, cycle)) for cycle in move["component_entries_by_live_slot"]]
    signs = dict(zip(move["crossing_labels"], move["crossing_signs"], strict=True))
    twins = join_edges(move)
    assert upper == [(39, 0), (40, 3), (43, 0), (42, 1), (41, 0), (44, 0)]
    assert interval(old, (33, 0), (39, 3))[-1] == (40, 0)
    assert (39, 3) not in interval(old, (33, 0), (39, 3))
    assert interval(rim, (44, 1), (43, 3)) == []
    assert interval(trefoil, (48, 0), (54, 0)) == [(52, 1), (17, 3)]
    point_1 = disk["witnesses"][0]["punctures"][0]
    point_4 = disk["witnesses"][0]["punctures"][3]
    cut_upper = disk["witnesses"][0]["punctures"][6]
    assert point_1["edge"] == [[40, 0], [39, 3]] and point_1["parameter"] == [2, 3]
    assert point_4["edge"] == [[33, 0], [6, 3]] and point_4["parameter"] == [1, 3]
    assert cut_upper["edge"] == [[42, 1], [41, 0]] and cut_upper["parameter"] == [1, 2]
    quad = [(44, 2), (43, 3), (40, 1), (39, 3)]
    quad_edges = []
    for (crossing, slot), successor in zip(quad, quad[1:] + quad[:1]):
        dart = crossing, (slot + 1) % 4
        assert twins[dart] == successor
        quad_edges.append((dart, successor))
    assert list(quad_edges) == [
        ((44, 3), (43, 3)), ((43, 0), (40, 1)),
        ((40, 2), (39, 3)), ((39, 0), (44, 2)),
    ]
    assert disk["lobes"][0]["normal"] == -1
    assert [list(dart) for dart in quad] in disk["lobes"][0]["faces"]
    height = {tuple(entry): z for entry, z in disk["witnesses"][0]["heights"]}
    upper_heights = [(dart, height[dart]) for dart in upper if dart[0] in (39, 40, 43, 44)]
    assert all(z == -1 for _, z in upper_heights)
    assert height[40, 0] == -2

    signs.update({int(label): sign for label, sign in dot["signs"].items()})
    signs.update({243: -signs[43], 244: -signs[44], 144: -signs[44]})
    assert {j: signs[j] for j in (40, 41, 42, 43, 44, 144, 243, 244)} == {
        40: 1, 41: -1, 42: -1, 43: 1, 44: -1, 144: 1, 243: -1, 244: 1,
    }
    records = {}
    for variant in ("trial", "control"):
        cycles = {name: list(map(tuple, cycle)) for name, cycle in
                  dot["diagram_component_cycles"][variant].items()}
        trial = variant == "trial"
        cycles["R"] = after(cycles["R"], (160, 0) if trial else (0, 0), [(44, 1), (43, 3)])
        cycles["R"] = after(cycles["R"], (161, 3) if trial else (0, 1), [(41, 1), (42, 0)])
        cycles["C"] = after(cycles["C"], (235, 0) if trial else (35, 0), [(40, 0), (144, 3)])
        cycles["gamma_u"] = after(upper[1:], (44, 0), [(144, 0)])
        if trial:
            cycles["K"] = after(cycles["K"], (235, 3), [(243, 1), (244, 3)])
            cycles["gamma_u"] = before(cycles["gamma_u"], (43, 0), [(243, 0)])
            cycles["gamma_u"] = after(cycles["gamma_u"], (44, 0), [(244, 0)])
        else:
            assert interval(cycles["m"], (48, 0), (54, 0)) == [(301, 3), (302, 0)]
            assert cycles["K"] == [(301, 0), (302, 3)]
        size = face_count(cycles, signs)
        rows = fox_rows(cycles)
        records[variant] = {
            "component_cycles": cycles,
            "crossings_faces": size,
            "nonzero_pairwise_linking_numbers": linkings(cycles, signs),
            "fox_arcs_in_over_out": rows,
            "color_results": {p: fox_solve(rows, p) for p in (3, 5)},
        }

    assert [result["crossings_faces"] for result in records.values()] == [(59, 61), (39, 41)]
    assert [result["color_results"][3]["nullity"] for result in records.values()] == [1, 2]
    assert [result["color_results"][5]["nullity"] for result in records.values()] == [2, 1]
    assert records["trial"]["nonzero_pairwise_linking_numbers"] == records["control"]["nonzero_pairwise_linking_numbers"]
    used = {j for result in records.values() for cycle in result["component_cycles"].values() for j, _ in cycle}
    return {
        "packet": "SSR-E03dh", "baseline": "6945e9e9c890", "date": "2026-12-01 America/New_York",
        "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
        "source_sha256": SOURCES, "shared_lower_component_diagram_packet": "SSR-E03db",
        "independent_reconstruction": "new upper crossings, cap quadrilateral and Fox equations",
        "original_punctures_1_4_and_upper": [point_1, point_4, cut_upper],
        "cap_anchor_quad_normal": -1, "cap_anchor_quad_edges": quad_edges,
        "upper_negative_lobe_heights": upper_heights, "old_C_at_40_height": height[40, 0],
        "crossing_signs": {j: signs[j] for j in sorted(used)},
        "records": records,
    }


if __name__ == "__main__":
    print(json.dumps(run(), indent=2))
