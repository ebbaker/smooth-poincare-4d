"""SSR-E03ch: exact chart and material audit for the inherited U1 longitude."""

from collections import Counter, defaultdict
from fractions import Fraction as Q
from hashlib import sha256
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
HASHES = {}
UPPER = ("I0", "I1", "m", "gamma_u")
LOWER = ("U0", "U1", "U2", "m", "gamma_u", "gamma_l")
ZERO, ONE = Q(0), Q(1)
FULL = (ZERO, ONE)
THIRDS = (Q(1, 3), Q(2, 3))


def read(relative):
    data = (BASE / relative).read_bytes()
    HASHES[relative] = sha256(data).hexdigest()
    return json.loads(data)


def load(relative):
    HASHES[relative] = sha256((BASE / relative).read_bytes()).hexdigest()
    return runpy.run_path(str(BASE / relative))


def pack(dart):
    return 4 * dart[0] + dart[1]


def show(dart):
    return divmod(dart, 4)


def ratio(q):
    return q.numerator, q.denominator


def shift(d, delta):
    return (d & ~3) + (d + delta) % 4


def walk(d, successor):
    initial = d
    result = [d]
    while (d := successor(d)) != initial:
        assert d not in result
        result.append(d)
    return result


class Chart:
    def __init__(self, data, names):
        self.names = names
        self.sign = dict(zip(data["crossing_labels"], data["crossing_signs"], strict=True))
        edges = defaultdict(list)
        for label, row in zip(self.sign, data["pd"], strict=True):
            for slot, edge in enumerate(row):
                edges[edge].append(4 * label + slot)
        self.twin = {d: e for a, b in edges.values() for d, e in ((a, b), (b, a))}
        self.arrow = {}
        self.cycles = {}
        for i, (name, entries) in enumerate(zip(names, data["component_entries_by_live_slot"], strict=True), 1):
            cycle = list(map(pack, entries))
            assert cycle == walk(cycle[0], lambda d: self.twin[d ^ 2])
            self.cycles[name] = cycle
            for d in cycle:
                assert d not in self.arrow and d ^ 2 not in self.arrow
                self.arrow[d], self.arrow[d ^ 2] = i, -i
        assert self.twin.keys() == self.arrow.keys()
        assert all(self.arrow[e] == -self.arrow[d] for d, e in self.twin.items())
        assert all(sign == (-1 if self.arrow[4 * c] * self.arrow[4 * c + 1] > 0 else 1)
                   for c, sign in self.sign.items())

    def name(self, d):
        return self.names[abs(self.arrow[d]) - 1]

    def edge(self, d):
        return show(d), show(self.twin[d])

    def visits(self, start, finish):
        d, result = self.twin[start], []
        while d not in result:
            result.append(d)
            if d ^ 2 == finish:
                return result
            d = self.twin[d ^ 2]
        raise AssertionError("endpoint lies outside directed arc")

    def crossing(self, d):
        other, = (shift(d, k) for k in (1, -1) if self.arrow[shift(d, k)] > 0)
        return {"entry": show(d), "over": bool(d % 2), "sign": self.sign[d // 4],
                "other_entry": show(other), "other_component": self.name(other)}


def chart_faces(twin):
    pending = set(twin)
    face = {}
    sizes = {}
    while pending:
        start = min(pending)
        cycle = walk(start, lambda d: twin[shift(d, 1)])
        pending.difference_update(cycle)
        face.update((d, start) for d in cycle)
        sizes[start] = len(cycle)
    assert len(sizes) == 2 + len(twin) // 4
    return face, sizes


def projection_lobes(chart):
    twin = chart.twin
    face, sizes = chart_faces(twin)
    adj = defaultdict(set)
    for d, e in twin.items():
        if chart.name(d) != "I1":
            adj[face[d]].add(face[e])

    def flood(start):
        queue, seen = [start], {start}
        for f in queue:
            new = adj[f] - seen
            queue.extend(sorted(new))
            seen.update(new)
        return seen

    cap = chart.cycles["I1"]
    curl, = (c for c, visits in Counter(d // 4 for d in cap).items() if visits == 2)
    assert (curl, chart.sign[curl]) == (0, -1)
    incoming = [d for d in cap if d // 4 == curl]
    smoothing = [(incoming[0], incoming[1] ^ 2), (incoming[1], incoming[0] ^ 2)]
    sectors = [a if shift(a, 1) == b else b for a, b in smoothing]
    assert sorted(sectors) == [1, 3]
    inside = [flood(face[d]) for d in sectors]
    assert not inside[0] & inside[1]
    outside = sizes.keys() - inside[0] - inside[1]
    assert outside == flood(min(outside))

    normals = {}
    for lobe in inside:
        # A face on the left of the cap arrow gives the positive height normal.
        rim_sides = set()
        for d in cap:
            depart = d ^ 2
            arrive = twin[depart]
            if face[depart] in lobe:
                assert face[arrive] in outside
                rim_sides.add(1)
            if face[arrive] in lobe:
                assert face[depart] in outside
                rim_sides.add(-1)
        normal, = rim_sides
        normals.update((f, normal) for f in lobe)
    assert Counter(normals.values()) == {-1: 7, 1: 18}
    return {d: normals.get(f, 0) for d, f in face.items()}


def read_marks(rows, convention):
    return {r["mark"]: (pack(r[f"dart_{convention}"]),
                        pack(r[f"mate_{convention}"]),
                        Q(*r.get("fraction", r.get("fraction_from_dart_to_mate"))))
            for r in rows}


def original_disk(chart, disk, initial):
    normals = projection_lobes(chart)
    levels = {pack(d): h for d, h in disk["full"]["witnesses"][0]["heights"]}
    for label in chart.sign:
        d, e = [4 * label + s for s in range(4) if chart.arrow[4 * label + s] > 0]
        if "I1" in (chart.name(d), chart.name(e)):
            spectator = [p for p in (d, e) if chart.name(p) != "I1"]
            for p in spectator:
                assert levels[p] == (1 if p % 2 else -1)
        elif d in levels or e in levels:
            assert levels[d] < levels[e]
        else:
            # Choose an explicit admissible exterior lift for incidence calculations.
            levels[d], levels[e] = -2, -1
    hits = {}
    edges_inside = 0
    for name in ("I0", "m", "gamma_u"):
        for visit in chart.cycles[name]:
            start = visit ^ 2
            end = chart.twin[start]
            normal = normals[start]
            assert normals[end] == normal
            if not normal:
                continue
            edges_inside += 1
            h0, h1 = levels[visit], levels[end]
            if h0 * h1 < 0:
                hits[start, end, Q(-h0, h1 - h0)] = (name, normal * (1 if h1 > h0 else -1))
    marks = read_marks(initial, "normalized")
    punctures = {r["mark"]: (r["component"], r["intersection_sign"])
                 for r in initial if r["kind"] == "puncture"}
    assert hits == {marks[name]: value for name, value in punctures.items()}
    assert edges_inside == 35
    assert Counter(c for c, _ in hits.values()) == {"I0": 4, "m": 2, "gamma_u": 1}

    d, e, t = marks["disk-2"]
    f, g, u = marks["disk-3"]
    visits = chart.visits(d, f)
    crossings = [chart.crossing(v) for v in visits]
    selected_edges = [d, *(v ^ 2 for v in visits)]
    ranges = [(t, ONE), *([FULL] * (len(visits) - 1)), (ZERO, u)]
    walk_data = [{"edge": chart.edge(s), "parameters": list(map(ratio, bounds)),
                  "normal_or_exterior_zero": normals[s]}
                 for s, bounds in zip(selected_edges, ranges, strict=True)]
    assert [r["normal_or_exterior_zero"] for r in walk_data] == [1, *([0] * 7), -1]
    assert visits[0] == e and chart.twin[visits[-1] ^ 2] == g
    assert len(visits) == len({v // 4 for v in visits})
    boundary, piercings = [], []
    for visit, crossing in zip(visits, crossings, strict=True):
        other = pack(crossing["other_entry"])
        other_height = 0 if chart.name(other) == "I1" else levels[other]
        arc_height = levels[visit]
        crossing.update(height=arc_height, other_height=other_height)
        if other_height == 0:
            boundary.append(visit // 4)
        elif min(0, arc_height) < other_height < max(0, arc_height):
            piercings.append(visit // 4)
    assert boundary == [11, 4] and piercings == [18, 17]
    return {"disk_punctures": {name: {"edge": list(map(show, marks[name][:2])),
                                    "parameter": ratio(marks[name][2]),
                                    "component": c, "sign": s}
                              for name, (c, s) in punctures.items()},
            "interior_projected_edges": edges_inside, "arc_edges": walk_data, "crossings": crossings,
            "zero_height_rim_contacts": boundary,
            "exterior_piercings_in_explicit_lift": piercings,
            "first_failure": "at 11.0 the longitude passes beneath the I1 rim, then leaves the positive lobe",
            "projected_self_identifications": 0}


def split_edge(twins, after, d, cuts):
    e = twins[d]
    first = after[d] ^ 2
    last = after[first] ^ 2
    assert after[last] == e
    forward = list(zip((d, first, last), (ZERO, *cuts), (*cuts, ONE), strict=True))
    reverse = [(after[f], 1 - b, 1 - a) for f, a, b in reversed(forward)]
    return {d: forward, e: reverse}


def transport(transport_record, endpoint):
    library = load("row1_lower_foot_access/replay.py")
    raw = library["RAW"]
    (twins, arrows), feet = library["initial_state"]()
    marks = read_marks(transport_record["initial"]["marks"], "raw")
    for i, (d, low, mid, high) in enumerate(feet, 1):
        for suffix, t in zip(("low", "", "high"), (low, mid, high), strict=True):
            marks[f"foot-{i}" + (f"-{suffix}" if suffix else "")] = d, twins[d], t
    count = 0
    checkpoints = {}
    prefix_files = {"16 preparation": "row1_move16_preparation/word.json",
                    "16 nested 13": "row1_move16_nested13/word.json",
                    "17": "row1_move17_preparation/word.json"}
    for stage, operations in library["lineage"]().items():
        for index, (move, check, chart_check) in enumerate(operations, 1):
            kind, support = move
            count += 1
            if "birth" in kind or "inverse" in kind:
                if isinstance(support, dict):
                    ports = list(map(pack, support["ports"]))
                    new_labels = [4 * c for c in support["new_labels"]]
                else:
                    ports, new_labels = list(map(pack, support[:2])), list(map(pack, support[2:]))
                after, directions = raw["insert_two"](twins, arrows, *ports, *new_labels)
                if stage == "5":
                    cuts = [(Q(3, 4), Q(7, 8)), (Q(1, 2), Q(3, 4))]
                elif stage in prefix_files:
                    row = read(prefix_files[stage])["steps"][index - 1]
                    inverse = row.get("inverse", row.get("inverse_raw"))
                    field = ("undo_merge_uses_forward_port_cuts" if stage == "17"
                             else "cuts_from_each_forward_port")
                    cuts = [[Q(*q) if isinstance(q, list) else Q(q) for q in inverse[field]]] * 2
                else:
                    path = f"row1_move{stage}_marks/receipt.json"
                    if stage == "9 B":
                        path = "row1_move9_corner_marks/arm_b.json"
                    supports = read(path)["levels"][index]["local_strand_maps"]
                    rows = (supports["birth_supports_raw"] if "birth_supports_raw" in supports
                            else supports["raw"])
                    if "birth_supports_raw" in supports:
                        pairs = {(pack(r["old_directed_edge"][0])): r["birth_sites"] for r in rows}
                    else:
                        pairs = {(pack(r["before_ordered_edge"][0])):
                                 r["birth_sites_from_ordered_dart"] for r in rows}
                    cuts = [[Q(*q) for q in pairs[d]] for d in ports]
                splits = {}
                for port, pair in zip(ports, cuts, strict=True):
                    splits.update(split_edge(twins, after, port, pair))
                moved = {}
                for name, (d, e, t) in marks.items():
                    if d in splits:
                        (f, low, high), = [p for p in splits[d] if p[1] < t < p[2]]
                        moved[name] = f, after[f], (t - low) / (high - low)
                    else:
                        assert after[d] == e
                        moved[name] = d, e, t
            elif len(support) == 3:
                (after, directions), mapping, _ = library["triangle"]((twins, arrows), support)
                moved = {}
                for name, (d, e, t) in marks.items():
                    f, g = mapping.get(d, d), mapping.get(e, e)
                    assert after[f] == g
                    moved[name] = f, g, t
            else:
                labels = {pack(d) & ~3 for d in support}
                gone = {d + s for d in labels for s in range(4)}
                kept = twins.keys() - gone
                after = {d: twins[d] for d in kept}
                directions = {d: arrows[d] for d in kept}
                pieces = {}
                for start in kept:
                    if twins[start] not in gone:
                        continue
                    strand = [start]
                    while twins[strand[-1]] in gone:
                        strand.append(twins[strand[-1]] ^ 2)
                    assert len(strand) == 3
                    after[start] = twins[strand[-1]]
                    pieces.update((d, (start, i)) for i, d in enumerate(strand))
                moved = {}
                for name, (d, e, t) in marks.items():
                    if d in pieces:
                        f, i = pieces[d]
                        moved[name] = f, after[f], (i + t) / 3
                    else:
                        assert after[d] == e
                        moved[name] = d, e, t
            assert all(arrows[d] == directions[moved[name][0]] for name, (d, _, _) in marks.items())
            marks, twins, arrows = moved, after, directions
            raw["check_arrows"](twins, arrows)
            if stage in ("5", "6"):
                check = transport_record["series"][count - 1]["marks"]
            if check:
                expected = read_marks(check, "raw")
                assert all(marks[name] == value for name, value in expected.items()), (stage, index)
            if chart_check:
                assert (twins, arrows) == raw["initial"](chart_check)
        checkpoints[stage] = {"operations": len(operations), "crossings": len(twins) // 4,
                              "selected_endpoints": [format_mark(marks[f"disk-{i}"]) for i in (2, 3)]}
    original = {pack(d): pack(e) for d, e, _ in endpoint["joint_signed_darts"]["raw"]}
    expected_arrows = {pack(d): a for d, _, a in endpoint["joint_signed_darts"]["raw"]}
    assert (twins, arrows) == (original, expected_arrows)
    expected = read_marks(endpoint["marks"], "raw")
    assert len(expected) == 21 and all(marks[name] == value for name, value in expected.items())
    assert count == 132
    for i in (1, 2):
        row, = endpoint["attaching_intervals"][f"foot-{i}"]["raw"]
        d, e = map(pack, row["directed_joint_edge"])
        for suffix, q in zip(("low", "high"), row["closed_joint_interval"], strict=True):
            assert marks[f"foot-{i}-{suffix}"] == (d, e, Q(*q))
    HASHES.update(library["HASHES"])
    return marks, twins, arrows, checkpoints


def format_mark(mark):
    d, e, q = mark
    return {"edge": [show(d), show(e)], "parameter": ratio(q)}


def rail(chart, start, finish):
    edges = []
    while start not in [d for d, _ in edges]:
        end = chart.twin[start]
        edges.append((start, end))
        if end == finish:
            return edges
        start = end ^ 2
    raise AssertionError("rail does not reach other foot")


def terminal(chart, pre, arrows, marks, record, access):
    seams = {}
    rail_endpoints = []
    assert access["operations_checked"] == 132
    for i in (1, 2):
        name = f"foot-{i}"
        d, e, low = marks[name + "-low"]
        mid = marks[name][2]
        high = marks[name + "-high"][2]
        assert low < mid < high and pre[d] == e
        assert list(map(list, (show(d), show(e)))) == access["terminal_clear_edges"][i - 1]
        seams[name] = {"original_edge": [show(d), show(e)], "closed_interval": [ratio(low), ratio(high)],
                       "original_center": ratio(mid), "center_on_inverse_seam": ratio((mid-low)/(high-low)),
                       "low_join": chart.edge(d), "high_join": chart.edge(e)}
        rail_endpoints.append((d, e))
    (d, e), (f, g) = rail_endpoints
    rails = {"U0": rail(chart, d, g), "U1": rail(chart, e, f)}
    assert {chart.name(d) for d, _ in rails["U0"]} == {"U0"}
    assert {chart.name(d) for d, _ in rails["U1"]} == {"U1"}
    assert all(chart.name(a) == name for name, es in rails.items() for edge in es for a in edge)
    for name, es in rails.items():
        assert [[list(show(d)), list(show(e))] for d, e in es] == record["rails_from_foot1_to_foot2_including_belt_crossings"][name]
    assert all((chart.arrow[d] > 0) == (a > 0) for d, a in arrows.items())
    assert len(pre) == 436 and len(chart.twin) == 512

    rail_crossings = {}
    for name, es in rails.items():
        visits = [chart.crossing(d) for _, d in es[:-1]]
        assert Counter(r["other_component"] for r in visits) == {
            "m": 5, "gamma_u": 2, "gamma_l": 2, "U1" if name == "U0" else "U0": 1,
        }
        assert all(r["over"] for r in visits[:7])
        rail_crossings[name] = visits
    # Erase the new crossings from the old spectators, then restore the two feet.
    old_foot_edges = {p for ds in rail_endpoints for p in ds}
    recovered = {}
    for dart in pre:
        if dart in old_foot_edges:
            recovered[dart] = pre[dart]
            continue
        target = chart.twin[dart]
        while target not in pre:
            target = chart.twin[target ^ 2]
        recovered[dart] = target
    assert recovered == pre

    # Read the old cut edges directly from each pair of new rail crossings.
    old_faces, _ = chart_faces(pre)
    cell = old_faces[d]
    cells = [cell]
    route_cuts = []
    for (_, left), (_, right) in zip(rails["U0"][:7], rails["U1"][:7], strict=True):
        slots = sorted((left & ~3, right & ~3))
        ends = []
        for base in slots:
            for slot in (0, 2):
                end = chart.twin[base + slot]
                if end in pre:
                    ends.append(end)
        assert len(ends) == 2
        depart, = [end for end in ends if old_faces[end] == cell]
        arrive = pre[depart]
        assert set(ends) == {depart, arrive}
        assert abs(arrows[depart]) in (3, 4)
        cell = old_faces[arrive]
        cells.append(cell)
        route_cuts.append((depart, arrive))
    assert cell == old_faces[g] and len(set(cells)) == 8

    post = {}
    old_marks = {k: v for k, v in marks.items() if k not in
                 {"foot-1-low", "foot-1-high", "foot-2-low", "foot-2-high"}}
    seam_by_dart = {p: (f"foot-{i}", ds) for i, ds in enumerate(rail_endpoints, 1) for p in ds}
    signed_hits = {}
    for name, mark in old_marks.items():
        d, e, q = mark
        if d in seam_by_dart:
            seam, (first, second) = seam_by_dart[d]
            low = marks[seam + "-low"][2]
            high = marks[seam + "-high"][2]
            t = q if d == first else 1 - q
            assert low <= t <= high
            s = (t - low) / (high - low)
            assert low + s * (high - low) == t
            row = {"inverse_seam": seam, "seam_parameter": ratio(s)}
            if s in (ZERO, ONE):
                adjacent = first if s == 0 else second
                row.update(edge=chart.edge(adjacent), parameter=(1, 2), component=chart.name(adjacent))
        else:
            assert chart.twin[d] == e
            row = {**format_mark(mark), "component": chart.name(d)}
        comment = next(r for r in record["material"] if r["name"] == name)
        if "component" in row:
            assert row["component"] == comment["output_component"]
        if "inverse_seam" in row:
            assert row["inverse_seam"] == comment["seam"]
            assert row["seam_parameter"] == tuple(comment["seam_fraction"])
            if row["seam_parameter"] in ((0, 1), (1, 1)):
                assert row["edge"] == tuple(map(tuple, comment["edge_from_old_germ"]))
        else:
            assert row["edge"] == list(map(tuple, comment["edge"]))
            assert row["parameter"] == tuple(comment["fraction_from_first_dart"])
        post[name] = row
        if name.startswith("disk-"):
            signed_hits[name] = row["component"]
    assert post["Lminus"] == {"inverse_seam": "foot-2", "seam_parameter": (1, 1),
                              "edge": ((70, 3), (137, 1)), "parameter": (1, 2), "component": "U0"}
    for port, puncture in (("Rminus", "disk-2"), ("Pminus", "disk-5")):
        assert post[port] == post[puncture]
    assert len(post) == 21 and len(signed_hits) == 7

    selected = {name: (*old_marks[name], chart.name(old_marks[name][0])) for name in signed_hits}
    orders = {}
    anchors = {"U0": rail_endpoints[1][1], "U1": rail_endpoints[0][1],
               "m": selected["disk-5"][0] ^ 2}
    for name in LOWER:
        along = []
        cycle = chart.cycles[name]
        if name in anchors:
            start = cycle.index(anchors[name])
            cycle = cycle[start:] + cycle[:start]
        for visit in cycle:
            for mark, (d, _, q, component) in selected.items():
                if name == component and visit ^ 2 == d:
                    along.append(mark)
        orders[name] = along
    assert orders == {"U0": ["disk-4", "disk-1"], "U1": ["disk-2", "disk-3"],
                      "U2": [], "m": ["disk-5", "disk-6"], "gamma_u": ["disk-7"], "gamma_l": []}
    start, end = marks["disk-2"][0], marks["disk-3"][0]
    selected_visits = chart.visits(start, end)
    alternate_visits = chart.visits(end, start)
    assert len(selected_visits) == len({d // 4 for d in selected_visits}) == 36
    assert set(d // 4 for d in selected_visits).isdisjoint(
        d // 4 for es in rails.values() for edge in es for d in edge if d not in pre)
    assert set(d // 4 for d in selected_visits).isdisjoint(d // 4 for d in chart.cycles["gamma_l"])
    assert {d // 4 for d in alternate_visits} & {d // 4 for d, _ in rails["U1"]}
    selected_edges = {start, *(v ^ 2 for v in selected_visits)}
    assert all(p not in old_foot_edges for p in selected_edges)
    assert all(p not in {a for edge in route_cuts for a in edge} for p in selected_edges)
    assert marks["disk-7"][0] not in selected_edges
    return {"crossings": len(chart.sign),
            "core_cells_minimum_darts": list(map(show, cells)),
            "core_cuts": [list(map(show, edge)) for edge in route_cuts], "seams": seams, "marks": post, "rails_crossings_foot1_to_foot2": rail_crossings,
            "ordered_disk_punctures": orders,
            "selected_route": [chart.crossing(d) for d in selected_visits],
            "complementary_route": [chart.crossing(d) for d in alternate_visits],
            "projected_selected_arc_meets_rails_or_lower_belt": False,
            "old_darts_recovered": len(recovered)}


def main():
    request_path = "../../../research-progress/handoffs/REQUEST_SSR_E03_DOT_BIGON_20261130.md"
    request = (BASE / request_path).read_bytes()
    assert b"SSR-E03ch" in request and b"31ec30b9b93e" in request
    HASHES[request_path] = sha256(request).hexdigest()
    original = Chart(read("row1_move4_face_replay/receipt.json")["spherogram_endpoint"], UPPER)
    disk = read("row1_cap2_upper_disk/receipt.json")
    early = read("row1_cap2_upper_disk/transport/receipt.json")
    result = original_disk(original, disk, early["initial"]["marks"])
    incoming = read("row1_move17_signed/preparation.json")
    marks, pre, arrows, checkpoints = transport(early, incoming["endpoint"])
    strip = read("row1_lower_strip/receipt.json")
    access = read("row1_lower_access_check/receipt.json")
    lower = Chart(strip["chart_in_raw_slots_and_inherited_printed_arrows"], LOWER)
    final = terminal(lower, pre, arrows, marks, strip, access)
    sign = {name: row["sign"] for name, row in result["disk_punctures"].items()}
    post_counts = [[len(final["ordered_disk_punctures"][c]),
                    sum(sign[name] for name in final["ordered_disk_punctures"][c])]
                   for c in ("U0", "U1", "m", "gamma_u", "gamma_l")]
    assert post_counts == [[2, 0], [2, 0], [2, 0], [1, -1], [0, 0]]
    stage1 = read("row1_movie/stage_1.json")
    stage2 = read("row1_movie/stage_2.json")
    collar = read("row1_75/replay.json")
    assert collar["lift_framing"] == 3
    assert incoming["ordered_components"] == list(UPPER)
    assert incoming["handle_framings"] == strip["framed_attaching_curves"] == [
        ["m", 3], ["gamma_u", 0], ["gamma_l", 0]]
    assert strip["closing_4_handle"] and strip["handle_counts"] == [1, 3, 3, 0, 1]
    assert all(collar[k] == v for k, v in strip["signed_gluing"].items() if k not in ("source", "friend"))
    bands = stage1["input"]["bands"]
    assert bands == strip["retained_lineage"]["inherited"]["band_data"]
    assert len(bands) == 2 and all(b["half_twists"] == 1 for b in bands)
    moves = strip["retained_lineage"]["inherited"]["interstage_moves"]
    assert moves == [r["move"] for r in stage1["search"]["moves"]] and len(moves) == 17
    closures = [(i, stage2["search"]["moves"][i-1]["isolated_components"]) for i in (5, 8, 9)]
    assert closures == [(5, [1]), (8, [1, 2]), (9, [1, 2, 0])]
    print(json.dumps({
        "packet": "SSR-E03ch", "date": "2026-11-30", "baseline": "31ec30b9b93e",
        "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
        "input_sha256": dict(sorted(HASHES.items())), "move4": result, "point_transport": checkpoints,
        "postband": final, "same_disk_count_and_printed_sum_U0_U1_m_gamma_u_gamma_l": post_counts,
        "retained_handles": {"counts_by_index": strip["handle_counts"],
                             "dotted": LOWER[:3], "framed_curves": strip["framed_attaching_curves"],
                             "closing_4_handle": strip["closing_4_handle"]},
        "ribbon_movie": {"bands_with_half_twists": [(b["spec"], b["half_twists"]) for b in bands],
                         "interstage_moves": len(moves), "cap_closures": closures},
        "signed_gluing": strip["signed_gluing"],
    }, indent=2))


if __name__ == "__main__":
    main()
