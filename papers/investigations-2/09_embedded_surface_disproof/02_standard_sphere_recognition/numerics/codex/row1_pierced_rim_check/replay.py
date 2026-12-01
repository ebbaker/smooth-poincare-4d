"""SSR-E03cx: rebuild the relative rim words and enumerate S_1 through S_5."""

from collections import Counter
from hashlib import sha256
from itertools import permutations
import json
from pathlib import Path
import runpy


BASE = Path(__file__).resolve().parent.parent
INPUTS = {
    "chart": "row1_move4_face_replay/receipt.json",
    "disk": "row1_cap2_upper_disk/receipt.json",
    "parser": "row1_cap2_upper_disk/independent/replay.py",
    "transport": "row1_lower_strip/receipt.json",
    "request": "../../../research-progress/handoffs/REQUEST_SSR_E03_PIERCED_GROUP_20261201.md",
    "track": "../../../research-progress/handoffs/REQUEST_SSR_E03_PIERCED_20261201.md",
}
RETAINED = {"I1", "m"}


def segment(cycle, start, end, direction=1):
    if direction == -1:
        cycle = cycle[::-1]
    i = cycle.index(start)
    shifted = cycle[i:] + cycle[:i]
    return shifted[:shifted.index(end) + 1]


def inverse_word(word):
    return [(label, -power) for label, power in reversed(word)]


def reduce_word(word):
    reduced = []
    for label, power in word:
        if reduced and reduced[-1] == (label, -power):
            reduced.pop()
        else:
            reduced.append((label, power))
    return reduced


def compose(p, q):
    return tuple(p[i] for i in q)


def cycle_type(p):
    unseen = set(range(len(p)))
    lengths = []
    while unseen:
        i = min(unseen)
        length = 0
        while i in unseen:
            unseen.remove(i)
            length += 1
            i = p[i]
        lengths.append(length)
    return tuple(sorted(lengths))


def enumerate_images(n, relations, word, meridian):
    perms = list(permutations(range(n)))
    index = {p: i for i, p in enumerate(perms)}
    mul = [[index[compose(p, q)] for q in perms] for p in perms]
    inv = [row.index(0) for row in mul]
    types = list(map(cycle_type, perms))

    def outgoing(triple, assignment):
        incoming, over, sign = triple
        i, o = assignment[incoming], assignment[over]
        if sign == -1:
            o = inv[o]
        return mul[mul[inv[o]][i]][o]

    def evaluate(assignment):
        value = 0
        for label, power in word:
            p = assignment[label]
            value = mul[value][p if power == 1 else inv[p]]
        return value

    first_witness = None
    counts = Counter()
    forced = (2, 0, 46, 47, 3, 34, 10, 16, 48, 21, 45)
    assert set(relations) - set(forced) == {12, 20, 22}
    for rim, row in enumerate(mul):
        centralizer = [c for c in range(len(perms)) if row[c] == mul[c][rim]]
        for x in range(len(perms)):
            q = row[x]
            for c in centralizer:
                assignment = {20: rim, 22: x, 12: mul[q][c]}
                for label in forced:
                    assignment[label] = outgoing(relations[label], assignment)
                assert outgoing(relations[20], assignment) == rim
                if any(outgoing(relations[label], assignment) != assignment[label]
                       for label in (12, 22)):
                    continue
                loop = evaluate(assignment)
                target = assignment[meridian]
                same_type = types[loop] == types[target]
                counts["homomorphisms"] += 1
                counts["different_cycle_types"] += not same_type
                if not same_type and first_witness is None:
                    def one_line(p):
                        return [i + 1 for i in perms[p]]
                    first_witness = {
                        "all_generator_images": {
                            str(label): one_line(p) for label, p in sorted(assignment.items())},
                        "loop_image": one_line(loop), "loop_cycle_type": types[loop],
                        "meridian_image": one_line(target), "meridian_cycle_type": types[target],
                    }
    return {
        "degree": n,
        "homomorphisms": counts["homomorphisms"],
        "different_cycle_types": counts["different_cycle_types"],
        "first_witness": first_witness,
    }


def run():
    raw = {k: (BASE / path).read_bytes() for k, path in INPUTS.items()}
    data = {k: json.loads(raw[k]) for k in ("chart", "disk", "transport")}
    parser = runpy.run_path(str(BASE / INPUTS["parser"]))
    rotate = parser["rotate"]
    twins, arrows, cycles = parser["chart_darts"](data["chart"]["spherogram_endpoint"])
    curl, corners, _, lobe_edges = parser["lobe_geometry"](twins, arrows, cycles)
    assert len(twins) == 212 and curl == [0, -1] and corners == [1, 3]

    def other(dart):
        return next(rotate(dart, k) for k in (1, -1) if arrows[rotate(dart, k)][1] == 1)

    def sign(label):
        return -arrows[label, 0][1] * arrows[label, 1][1]

    generators = {}
    relations = {}
    for name in sorted(RETAINED):
        entries = cycles[name]
        breaks = [d for d in entries if not d[1] % 2 and arrows[other(d)][0] in RETAINED]
        for d in segment(entries, breaks[0], entries[entries.index(breaks[0]) - 1]):
            if d in breaks:
                label = d[0]
            generators[d] = label
    for name in sorted(RETAINED):
        for predecessor, d in zip(cycles[name][-1:] + cycles[name][:-1], cycles[name]):
            if d[1] % 2 or arrows[other(d)][0] not in RETAINED:
                continue
            relations[d[0]] = generators[predecessor], generators[other(d)], sign(d[0])
    assert len(relations) == len(set(generators.values())) == 14

    disk = data["disk"]["full"]["witnesses"][0]
    height = {tuple(d): h for d, h in disk["heights"]}
    p = {}
    for number in (2, 3, 5, 6):
        hit = disk["punctures"][number - 1]
        a, b = map(tuple, hit["edge"])
        assert twins[rotate(a)] == b and hit["parameter"] == [1, 2]
        assert (height[a], height[b]) == (1, -1)
        component, normal = lobe_edges[a, b]
        assert hit["component"] == component and hit["sign"] == -normal
        assert arrows[other(b if number != 3 else a)][0] == "I1"
        p[number] = {"edge": (a, b), "component": component,
                     "lobe_normal": normal, "intersection_sign": -normal}
    assert [p[i]["intersection_sign"] for i in (2, 3, 5, 6)] == [-1, 1, -1, 1]

    for number, component in ((2, "U1"), (3, "U1"), (5, "m"), (6, "m")):
        carried, = [row for row in data["transport"]["material"]
                    if row["name"] == f"disk-{number}"]
        assert carried["output_component"] == component
        assert carried["inherited_disk_intersection_sign"] == p[number]["intersection_sign"]

    def rows(visits, direction):
        result = []
        for d in visits:
            o = other(d)
            if arrows[o][0] in RETAINED and not d[1] % 2:
                result.append({
                    "visit": d, "over_visit": o, "spectator": arrows[o][0],
                    "letter": (generators[o], direction * sign(d[0])),
                })
        return result

    cap = cycles["I1"]
    # These cap indices at the anchors describe inward collar/spoke junctions.
    # The spokes stop on the disk before reaching the projected rim.
    material = segment(cycles["I0"], p[2]["edge"][1], p[3]["edge"][0])
    return_arc = segment(cap, (4, 0), (11, 1), -1)
    stem_x = segment(cap, (11, 1), (46, 1), -1)
    stem_y = segment(cap, (11, 1), (3, 3))
    material_rows, return_rows = rows(material, 1), rows(return_arc, -1)
    x_rows, y_rows = rows(stem_x, -1), rows(stem_y, 1)
    old = [r["letter"] for r in material_rows + return_rows]
    assert old == [(20, -1), (46, -1), (48, 1), (12, -1), (20, 1), (22, 1)]
    assert [r["visit"] for r in material_rows] == [(11, 0), (18, 0), (17, 0)]
    assert [r["visit"] for r in return_rows] == [(20, 0), (0, 0), (2, 0)]
    assert not x_rows and [r["visit"] for r in y_rows] == [(2, 0), (0, 0)]

    def based_positive_meridian(stem_rows, hit):
        approach = [r["letter"] for r in stem_rows]
        first, last = hit["edge"]
        assert first in generators and last[1] % 2 == 0
        before = generators[first]
        # The mark is before the rim underpass. Its chart arc is the incoming one.
        assert before == relations[last[0]][0] != generators[last]
        return approach + [(before, 1)] + inverse_word(approach)

    x = based_positive_meridian(x_rows, p[5])
    y = based_positive_meridian(y_rows, p[6])
    assert x == [(22, 1)] and y == [(22, -1), (20, -1), (12, 1), (20, 1), (22, 1)]
    track = y + y + inverse_word(x) + inverse_word(y) + x
    proposed = reduce_word(old + track)

    assert relations[46] == (22, 20, -1)
    # Expand g46^-1 using g46 = g20 g22 g20^-1, then freely reduce.
    substitute = [(20, 1), (22, -1), (20, -1)]
    wy = reduce_word(old[:1] + substitute + old[2:] + y)
    assert wy == [(22, -1), (20, -1), (48, 1), (20, 1), (22, 1)]
    positive_material = segment(cycles["m"], p[6]["edge"][1], p[5]["edge"][0])
    assert (48, 0) in positive_material

    finite = [enumerate_images(n, relations, proposed, x[0][0]) for n in range(1, 6)]
    assert [result["different_cycle_types"] > 0 for result in finite] == [
        False, False, False, False, True]
    return {
        "task": "SSR-E03cx", "date": "2026-12-01", "baseline": "6945e9e9c890",
        "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
        "input_sha256": {k: sha256(v).hexdigest() for k, v in raw.items()},
        "relations_incoming_over_sign_by_outgoing": relations, "punctures": p,
        "material_visits": material, "reverse_collar_visits": return_arc,
        "stem_X_visits": stem_x, "stem_Y_visits": stem_y,
        "material_underpasses": material_rows, "return_underpasses": return_rows,
        "X_underpasses": x_rows, "Y_underpasses": y_rows,
        "old_word": old, "X": x, "Y": y,
        "ordered_track": ["Y", "Y", "X^-1", "Y^-1", "X"], "reduced_pushed_word": proposed,
        "WY_reduced_using_crossing_46": wy, "positive_material_visits": positive_material,
        "finite_symmetric_groups": finite,
    }


if __name__ == "__main__":
    print(json.dumps(run(), indent=2))
