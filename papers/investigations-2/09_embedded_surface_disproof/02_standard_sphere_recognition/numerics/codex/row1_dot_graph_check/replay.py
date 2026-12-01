"""Verify the three graph witnesses and derive their forced upper passages."""

from collections import Counter, defaultdict
from hashlib import sha256
import json
from pathlib import Path
import runpy


BASE = Path(__file__).resolve().parent.parent
HANDOFFS = "../../../research-progress/handoffs"
CHART = "row1_lower_strip/receipt.json"
PARSER = "row1_cap2_upper_disk/independent/replay.py"
CERTIFICATES = "row1_dot_graph/receipt.json"
INPUTS = {
    f"{HANDOFFS}/REQUEST_SSR_E03_DOT_FOUR_20261130.md":
        "56915a7c776eddaa83e962a452b70a94af211318d45ec069340bcb7c826901b4",
    f"{HANDOFFS}/REQUEST_SSR_E03_DOT_GRAPH_LEFT_20261130.md":
        "c8074ff9aa2356b12d37b311fcb4eab102c31ac61265eae10adff758afddd002",
    f"{HANDOFFS}/REQUEST_SSR_E03_DOT_UPPER_PINS_20261130.md":
        "7a85d9df1ed0839f04c8065242bc24549651becbce67a2b0f0cdeb7d30f5c847",
    CHART: "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd",
    PARSER: "f9017832a9446c041b164ec45faeb12533d4c699927a3047f885fa8a2af9cda4",
    CERTIFICATES: "427f9e519395c8eab7ff0b5c1c5178eccaf0fe47866f577fa5e5a126f1d66b9e",
}


def read(name):
    return json.loads((BASE / name).read_bytes())


def region_by_corner(twins, arrows, cap, parser):
    face_of, faces = parser["faces"](twins)
    parent = list(range(len(faces)))

    def root(face):
        while face != parent[face]:
            face = parent[face]
        return face

    for dart, twin in twins.items():
        if arrows[dart][0] != "U2":
            parent[root(face_of[dart])] = root(face_of[twin])
    rotate = parser["rotate"]
    assert len({entry[0] for entry in cap}) == len(cap) == 40
    roots = {}
    for cap_entry in cap:
        cap_departure = rotate(cap_entry)
        for side, corner in (("left", cap_departure), ("right", twins[cap_departure])):
            current = root(face_of[corner])
            assert roots.setdefault(current, side) == side
    assert set(roots.values()) == {"left", "right"} and len(roots) == 2
    assert set(roots) == {root(i) for i in range(len(faces))}
    counts = dict(Counter(roots[root(i)] for i in range(len(faces))))
    return {dart: roots[root(face)] for dart, face in face_of.items()}, counts


def excursion_pins(word, side, dot_height, rim, by_corner, arrows, rotate):
    cuts = [index for index, entry in enumerate(word) if entry[0] in rim]
    assert cuts
    result = []
    for i, j in zip(cuts, cuts[1:] + [cuts[0] + len(word)]):
        if by_corner[rotate(word[i])] != side:
            continue
        excursion = (word + word)[i:j + 1]
        pins = []
        for entry in excursion:
            is_over = entry[1] % 2
            other = arrows[rotate(entry, 1)][0]
            if entry[0] in rim or (
                other == "U1" and ((dot_height == "high" and is_over) or
                                  (dot_height == "low" and not is_over))
            ):
                pins.append([entry, is_over])
        result.append(pins)
    return result


def alternations(pin_rows):
    return [[a, b] for pins in pin_rows for a, b in zip(pins, pins[1:]) if a[1] != b[1]]


def verify(certificate, ordered, rim, words, arrows, by_corner, face_counts, rotate, linking):
    side, dot_height = certificate["side"], certificate["dot_height"]
    assert certificate["faces"] == face_counts
    edges = []
    for name in ordered:
        if name == "U2":
            continue
        word = words[name]
        for a, b in zip(word, word[1:] + word[:1]):
            assert by_corner[rotate(a)] == by_corner[b]
            if by_corner[b] == side:
                edges.append((name, a, b))
    assert len(edges) == certificate["side_edges"]
    assert certificate["component_order"] == ordered
    visits = Counter(dart for _, a, b in edges for dart in (a, b))
    heights = {tuple(dart): h for dart, h in certificate["heights"]}
    assert set(heights) == set(visits) and len(heights) == len(certificate["heights"])
    assert all(type(h) is int and h != 0 for h in heights.values())

    priorities = ("m", "gamma_u", "U0", "gamma_l")
    assert tuple(ordered[i] for i in certificate["priorities"]) == priorities
    base = len(edges) + 1
    assert base == certificate["weight_base"]
    cost = {name: base ** power for power, name in enumerate(reversed(priorities))}
    rigid = base ** len(priorities)
    capacities = Counter()
    counts, signed, hits = Counter(), Counter(), []
    normal = 1 if side == "left" else -1
    for name, a, b in edges:
        h, k = heights[a], heights[b]
        if name == "U1":
            assert dot_height in ("high", "low")
            want_high = dot_height == "high"
            assert (h > 0) == want_high and (k > 0) == want_high
        else:
            capacities[a, b] += cost[name]
            capacities[b, a] += cost[name]
        if h * k < 0:
            sign = normal if k > h else -normal
            hits.append([name, list(a), list(b), abs(h), abs(h - k), sign])
            counts[name] += 1
            signed[name] += sign

    for d, occurrences in visits.items():
        label, slot = d
        if arrows[d][0] == "U1":
            capacities[("high", d) if dot_height == "high" else (d, "low")] += rigid * occurrences
        if label in rim:
            assert (heights[d] > 0) == bool(slot % 2)
            capacities[("high", d) if slot % 2 else (d, "low")] += rigid
        elif slot % 2 == 0:
            other, = [rotate(d, x) for x in (1, -1) if rotate(d, x) in heights]
            assert heights[d] < heights[other]
            capacities[d, other] += rigid

    assert hits == certificate["hits"]
    assert [counts[n] for n in ordered] == certificate["geometric_counts"]
    assert [signed[n] for n in ordered] == certificate["signed_counts"] == linking
    cut = sum(counts[n] * cost[n] for n in priorities)
    assert cut == certificate["cut"] < rigid
    cut_set = {d for d, h in heights.items() if h > 0} | {"high"}
    assert sum(cap for (a, b), cap in capacities.items() if a in cut_set and b not in cut_set) == cut
    balance = defaultdict(int)
    used_arcs = set()
    for a, b, amount in certificate["flow"]:
        a = tuple(a) if isinstance(a, list) else a
        b = tuple(b) if isinstance(b, list) else b
        assert (a, b) not in used_arcs and type(amount) is int
        assert 0 < amount <= capacities[a, b]
        balance[a] -= amount
        balance[b] += amount
        used_arcs.add((a, b))
    assert {d: f for d, f in balance.items() if f} == {"high": -cut, "low": cut}

    upper_pins = excursion_pins(words["gamma_u"], side, dot_height, rim, by_corner, arrows, rotate)
    upper_changes = alternations(upper_pins)
    assert json.loads(json.dumps(upper_pins)) == certificate["upper_excursion_pins"]
    assert len(upper_changes) == certificate["upper_forced_sign_changes"] == counts["gamma_u"]
    trefoil_pins = excursion_pins(words["m"], side, dot_height, rim, by_corner, arrows, rotate)
    trefoil_changes = alternations(trefoil_pins)
    return {
        "side": side,
        "U1_height": dot_height,
        "side_edges": len(edges),
        "geometric_counts": [counts[n] for n in ordered],
        "signed_counts": [signed[n] for n in ordered],
        "checked_positive_flow_arcs": len(used_arcs),
        "equal_cut_and_flow": cut,
        "upper_pins_by_excursion": upper_pins,
        "upper_changes_forced_by_pins": upper_changes,
        "trefoil_changes_forced_by_pins": trefoil_changes,
    }


def main():
    for name, sha in INPUTS.items():
        assert sha256((BASE / name).read_bytes()).hexdigest() == sha, name
    parser = runpy.run_path(str(BASE / PARSER))
    source = read(CHART)
    ordered = source["ordered_components"]
    assert ordered == ["U0", "U1", "U2", "m", "gamma_u", "gamma_l"]
    parser["chart_darts"].__globals__["COMPONENTS"] = tuple(ordered)
    twins, arrows, words = parser["chart_darts"](source["chart_in_raw_slots_and_inherited_printed_arrows"])
    by_corner, face_counts = region_by_corner(twins, arrows, words["U2"], parser)
    rim = {entry[0] for entry in words["U2"]}
    assert all(d[0] not in rim and by_corner[d] == "left" for d in words["U1"])
    linking = source["raw_printed_linking_matrix"][2]
    receipts = read(CERTIFICATES)
    assert all(r["source_sha256"] == INPUTS[CHART] for r in receipts)
    assert [(r["side"], r["dot_height"]) for r in receipts] == [
        ("right", None), ("left", "high"), ("left", "low"),
    ]
    results = [verify(r, ordered, rim, words, arrows, by_corner, face_counts, parser["rotate"], linking)
               for r in receipts]
    assert len(results[0]["trefoil_changes_forced_by_pins"]) == 6
    print(json.dumps({
        "tasks": ["SSR-E03cp", "SSR-E03cq", "SSR-E03cr"],
        "date": "2026-11-30",
        "timezone": "America/New_York",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "exact_serving_telemetry": "unavailable",
        "request_baseline": "31ec30b9b93e",
        "input_sha256": INPUTS,
        "component_order": ordered,
        "face_counts": face_counts,
        "results": results,
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
