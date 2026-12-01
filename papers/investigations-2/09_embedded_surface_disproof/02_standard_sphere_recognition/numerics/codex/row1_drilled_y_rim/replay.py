"""Drill both marked tunnels and read the band-sum word in the graph exterior."""
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
from runpy import run_path


BASE = Path(__file__).resolve().parent.parent
SOURCES = {
    "row1_move4_face_replay/receipt.json": "0c3df4ff655b9d172f6e03c5a3ab18542faa1b2c0ef473b92f64791a6132e06e",
    "row1_cap2_upper_disk/receipt.json": "9ff4512c258daf0510030e440303b305bf6f8099a2aba63a8ae7b17a55214e96",
    "row1_lower_strip/receipt.json": "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd",
    "row1_dot_curtain_check/receipt.json": "9dbb1f4247b31be43a3b7dd7a5ee3c81689528a5c9a33eb08c417a53300362bf",
}
LOWER_CONTACT, UPPER_CONTACT = 200, 201


def between(cycle, start, end, direction):
    initial = cycle.index(start)
    count = direction * (cycle.index(end) - initial) % len(cycle)
    return [cycle[(initial + step * direction) % len(cycle)] for step in range(1, count)]


def signed_link(chart, upper_kept):
    old, rim, trefoil, upper = [list(map(tuple, c)) for c in chart["component_entries_by_live_slot"]]
    material = between(old, (6, 0), (13, 0), 1)
    collar = between(rim, (4, 0), (11, 1), -1)
    signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    geometry = run_path(str(BASE / "row1_dot_curtain_check/replay.py"))
    model = geometry["Chart"](chart, geometry["UPPER"])
    lobes = geometry["projection_lobes"](model)
    assert lobes[4*3] == -1  # incoming m edge is on the negative-normal lobe
    spectators = [trefoil, upper] if upper_kept else [trefoil]
    originals = Counter(label for cycle in [rim, *spectators] for label, _ in cycle)
    outside = {label for cycle in spectators for label, _ in cycle}
    trial = []
    for label, slot in material:
        if label in originals:
            trial.append((100 + label, slot % 2))
            signs[100 + label] = signs[label]
    for label, slot in collar:
        if label == 0:
            trial.extend([(LOWER_CONTACT, 1), (UPPER_CONTACT, 0)])
            signs[LOWER_CONTACT], signs[UPPER_CONTACT] = -1, 1
        elif label in outside:
            trial.append((100 + label, (slot % 2) ^ (label == 3)))
            signs[100 + label] = signs[label] if label == 3 else -signs[label]
    trial_labels = {label for label, _ in trial}
    rim_cycle = []
    for label, slot in rim:
        if originals[label] == 2:
            rim_cycle.append((label, slot % 2))
        if label in [11, 4]:
            rim_cycle.append((100 + label, slot % 2))
        if label == 0:
            rim_cycle.append((LOWER_CONTACT, 0) if slot == 0 else (UPPER_CONTACT, 1))
    cycles = {"K": trial, "rim": rim_cycle}
    for name, cycle in zip(["m", "upper"], spectators):
        new = []
        for label, slot in cycle:
            original = [(label, slot % 2)] if originals[label] == 2 else []
            copy = []
            if 100 + label in trial_labels:
                copy = [(100 + label, (slot % 2) ^ (label == 3))]
            # An inward collar crosses an outgoing spectator before the rim.
            if lobes[4*label + slot]:
                new.extend(copy + original)
            else:
                new.extend(original + copy)
        cycles[name] = new
    return cycles, signs


def check_sphere(cycles, signs):
    twins = {}
    for visits in cycles.values():
        darts = [(j, (3 if signs[j] > 0 else 1) if over else 0) for j, over in visits]
        for (j, k), end in zip(darts, darts[1:] + darts[:1]):
            start = (j, k ^ 2)
            assert start not in twins and end not in twins
            twins[start], twins[end] = end, start
    free = set(twins)
    faces = 0
    while free:
        start = next(iter(free))
        d = start
        while d in free:
            free.remove(d)
            j, k = twins[d]
            d = j, (k+1) % 4
        assert d == start
        faces += 1
    vertices = len(twins)//4
    assert faces == vertices + 2
    return {"crossings": vertices, "faces": faces}


# Each entry splits its old Wirtinger arc immediately before the named
# visit. Both tunnels themselves project without crossings.
VERTICES = {
    "K": {117: "K17", 147: "Kface"},
    "m": {21: "M17"},
    "rim": {34: "Rface"},
}
# 21 occurs on m twice. The M17 vertex is immediately after the visit at
# 117, i.e. before 21-under in the reduced m diagram.
def scan(cycles, signs, with_tunnels):
    incoming, outgoing, over_arc = {}, {}, {}
    for name, cycle in cycles.items():
        first = next(i for i, (_, over) in enumerate(cycle) if not over)
        ordered = cycle[first+1:] + cycle[:first+1]
        current = cycle[first][0]
        for visit in ordered:
            j, over = visit
            cut = VERTICES.get(name, {}).get(j)
            if with_tunnels and cut and (cut != "M17" or not over):
                current = cut
            if over:
                over_arc[j] = current
            else:
                incoming[j] = current
                outgoing[j] = j
                current = j
    relations = {j: (incoming[j], over_arc[j], outgoing[j], signs[j]) for j in incoming}
    return relations


def words(upper_kept, with_tunnels, chart):
    cycles, signs = signed_link(chart, upper_kept)
    sphere = check_sphere(cycles, signs)
    relations = scan(cycles, signs, with_tunnels)
    if with_tunnels:
        m = cycles["m"]
        k = m.index((117, 1))
        assert m[k+1] == (21, 0)
        assert cycles["K"][cycles["K"].index((147, 1))-1] == (134, 1)
        assert cycles["rim"][cycles["rim"].index((34, 1))-1] == (47, 1)
    trace = []
    for j, high in cycles["K"]:
        if high:
            continue
        # The core undercrossing and its right longitude lie on opposite
        # sides of the m-tunnel foot. The target meridian uses the latter.
        letter = "M17" if with_tunnels and j == 117 else relations[j][1]
        trace.append((j, letter, signs[j]))
    a = relations[201][1]
    b = relations[111][1]
    x = relations[102][1]
    e = relations[118][1]
    assert relations[46] == (x, b, e, -1)
    assert relations[120][1] == relations[103][1]
    if upper_kept:
        i, u, j, sign = relations[42]
        assert (i, j, sign) == (a, b, -1)
        assert relations[41] == (u, a, 41, -1)
        go = relations[143][1]
        rim = relations[43][1]
        assert relations[44] == (41, rim, 44, -1)
        assert relations[144] == (44, go, 144, 1)
        assert relations[143] == (144, go, 143, -1)
        assert relations[43] == (143, rim, u, 1)
    else:
        assert a == b
    assert [j for j, _, _ in trace] == [111,118,117,120,103,201,102]
    assert [s for _, _, s in trace] == [-1,-1,1,-1,1,1,1]
    return {"projected_link": sphere, "trial_underpasses": trace, "used_relations": {
        j: relations[j] for j in ([46,41,42,43,44,143,144] if upper_kept else [46])},
        "access_prefix": [(b,-1),(e,-1)], "target_in_this_presentation": trace[2][1],
        "core_meridian_at_17": relations[117][1],
        "vertex_splits_before_visits": VERTICES if with_tunnels else {}}


def run():
    data = {}
    for file, digest in SOURCES.items():
        raw = (BASE / file).read_bytes()
        assert sha256(raw).hexdigest() == digest
        data[file] = json.loads(raw)
    chart = data["row1_move4_face_replay/receipt.json"]["spherogram_endpoint"]
    strip = data["row1_lower_strip/receipt.json"]
    carried = data["row1_dot_curtain_check/receipt.json"]
    assert strip["with_belt_crossing_count"] == 128 and len(strip["material"]) == 21
    physical = carried["same_disk_count_and_printed_sum_U0_U1_m_gamma_u_gamma_l"]
    assert physical == [[2,0],[2,0],[2,0],[1,-1],[0,0]]
    return {"task": "SSR-E03de", "input_revision": "6945e9e9c890", "date":"2026-12-01",
            "source_sha256": SOURCES,
            "rim_and_trefoil": words(False, False, chart),
            "upper_also_drilled": words(True, False, chart),
            "two_tunnels_and_upper": words(True, True, chart),
            "physical_disk_counts_and_signs": physical,
            "physical_seams": carried["postband"]["seams"], "physical_marks": carried["postband"]["marks"],
            "band_and_move_reference": strip["retained_lineage"]["inherited"],
            "cap_slots": strip["cap_slots"], "handle_inventory": carried["retained_handles"]}


if __name__ == "__main__":
    print(json.dumps(run(), indent=2))
