"""Reconstruct the full E127 slide first, then its marked deletion and ranks."""

from collections import Counter
from hashlib import sha256
import json
from pathlib import Path

BRANCH = Path(__file__).resolve().parents[1]
SOURCE = BRANCH / "02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json"
DIGEST = "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd"
QUAD = ((3, 2), (95, 2), (97, 3), (43, 1))
DOTS = ("U0", "U1", "U2")
QUARTET = DOTS + ("slide",)


def pack(entries):
    return tuple(4 * label + slot for label, slot in entries)


def display(darts):
    return [divmod(dart, 4) for dart in darts]


def shift(dart, amount):
    return (dart & ~3) + ((dart + amount) % 4)


def edge_pairs(words):
    result = {}
    for word in words.values():
        for before, after in zip(word, word[1:] + word[:1]):
            departure = before ^ 2
            assert departure not in result and after not in result
            result[departure] = after
            result[after] = departure
    return result


def face_count(words):
    mates = edge_pairs(words)
    reached, queue = set(), [min(mates)]
    while queue:
        dart = queue.pop()
        if dart not in reached:
            reached.add(dart)
            queue.extend((mates[dart], shift(dart, 1)))
    assert reached == mates.keys()
    pending = set(mates)
    count = 0
    while pending:
        first = dart = next(iter(pending))
        while True:
            pending.remove(dart)
            dart = shift(mates[dart], -1)
            if dart == first:
                break
        count += 1
    assert count == 2 + len(mates) // 4
    return count


def signs(words):
    entries = {dart for word in words.values() for dart in word}
    all_labels = Counter(dart // 4 for word in words.values() for dart in word)
    assert len(entries) == sum(all_labels.values())
    assert set(all_labels.values()) == {2}
    return {j: 1 if (4*j in entries) != (4*j+1 in entries) else -1 for j in all_labels}


def source():
    assert sha256(SOURCE.read_bytes()).hexdigest() == DIGEST
    data = json.loads(SOURCE.read_bytes())
    raw = data["chart_in_raw_slots_and_inherited_printed_arrows"]
    cycles = dict(zip(data["ordered_components"], map(pack, raw["component_entries_by_live_slot"]), strict=True))
    assert signs(cycles) == dict(zip(raw["crossing_labels"], raw["crossing_signs"], strict=True))
    mates = edge_pairs(cycles)
    edges = {4*j+s: edge for j, row in zip(raw["crossing_labels"], raw["pd"], strict=True)
             for s, edge in enumerate(row)}
    assert len(edges) == 512
    assert all(edges[a] == edges[b] for a, b in mates.items())
    assert Counter(edges.values()) == dict.fromkeys(edges.values(), 2)
    return data, cycles


def rotate_to(word, first):
    at = word.index(first)
    return word[at:] + word[:at]


def slide_chart(cycles):
    original = edge_pairs(cycles)
    corners = pack(QUAD)
    assert all(shift(original[a], -1) == b for a, b in zip(corners, corners[1:] + corners[:1]))
    m_port, upper_port = corners[::2]
    assert m_port ^ 2 in cycles["m"] and upper_port in cycles["gamma_u"]
    assert display((original[m_port], original[upper_port])) == [(95, 3), (43, 2)]
    upper_entries = dict(map(lambda d: divmod(d, 4), cycles["gamma_u"]))
    assert len(upper_entries) == len(cycles["gamma_u"]) == 26
    assert not (upper_entries.keys() & {d // 4 for d in cycles["m"]})
    shadows = dict(zip(upper_entries, range(142, 168), strict=True))
    parallel = tuple(4*shadows[d // 4] + ((d % 4) ^ 2) for d in reversed(cycles["gamma_u"]))

    widened = {}
    for name, word in cycles.items():
        expanded = []
        for dart in word:
            label, entry = divmod(dart, 4)
            if name == "gamma_u" or label not in shadows:
                expanded.append(dart)
                continue
            offset = (entry - upper_entries[label]) % 4
            assert offset in (1, 3)
            copy = 4*shadows[label] + entry
            expanded.extend((copy, dart) if offset == 1 else (dart, copy))
        widened[name] = tuple(expanded)

    m = rotate_to(widened["m"], original[m_port])
    upper_head = original[upper_port]
    shadow_head = 4*shadows[upper_head // 4] + upper_head % 4
    push = rotate_to(parallel, shadow_head)
    assert m[-1] ^ 2 == m_port
    assert push[-1] ^ 2 == 4*shadows[upper_port // 4] + upper_port % 4

    result = {("slide" if n == "m" else n): (m + push if n == "m" else word)
              for n, word in widened.items()}
    # Cut the two new edges and rejoin the old ones. Removing the copy then
    # recovers all old signed cycles, up to a harmless cyclic start.
    unbanded = {**result, "slide": result["slide"][:len(m)], "copy": result["slide"][len(m):]}
    assert unbanded["copy"] == push and unbanded["slide"] == m
    assert edge_pairs(unbanded)[m_port] == original[m_port]
    assert edge_pairs(unbanded)[push[-1] ^ 2] == shadow_head
    for n, word in cycles.items():
        restored = tuple(d for d in unbanded["slide" if n == "m" else n] if d // 4 < 142)
        assert rotate_to(restored, word[0]) == word

    before, after = signs(cycles), signs(result)
    assert all(after[j] == e for j, e in before.items())
    assert all(after[copied] == -before[j] for j, copied in shadows.items())
    assert len(after) == 154 and face_count(result) == 156
    return result, shadows, ((m_port, push[0]), (push[-1] ^ 2, m[0]))


def linking(words, name, other):
    shared = {d // 4 for d in words[name]} & {d // 4 for d in words[other]}
    mixed = sum(signs(words)[j] for j in shared)
    assert mixed % 2 == 0
    return mixed // 2


def self_writhe(words, name):
    labels = Counter(dart // 4 for dart in words[name])
    crossing_signs = signs(words)
    return sum(crossing_signs[j] for j, n in labels.items() if n == 2)


def retain(words, names):
    counts = Counter(d // 4 for name in names for d in words[name])
    return {n: tuple(d for d in words[n] if counts[d // 4] == 2) for n in names}


def presentation(words, crossing_signs):
    owners, incoming, over = {}, {}, {}
    for idx, (name, word) in enumerate(words.items(), 1):
        arc = next((d // 4 for d in reversed(word) if not d % 2), -idx)
        if arc < 0:
            owners[arc] = name
        for dart in word:
            j = dart // 4
            if dart % 2:
                over[j] = arc
            else:
                incoming[j] = arc
                arc = j
                owners[arc] = name
    assert incoming.keys() == over.keys()
    relations = {}
    for j in sorted(incoming):
        e = crossing_signs[j]
        relations[j] = ((over[j], -e), (incoming[j], 1), (over[j], e), (j, -1))
    return owners, relations


def twisted_rank(presentation, character, prime):
    owners, relations = presentation
    order = sorted(owners)
    values = {j: character[n] % prime for j, n in owners.items()}
    boundary_one = [values[j] - 1 for j in order]
    pivots = {}
    for j, word in relations.items():
        row = dict.fromkeys(order, 0)
        prefix = 1
        for arc, exponent in word:
            if exponent == 1:
                row[arc] = (row[arc] + prefix) % prime
                prefix = prefix * values[arc] % prime
            else:
                prefix = prefix * pow(values[arc], -1, prime) % prime
                row[arc] = (row[arc] - prefix) % prime
        assert prefix == 1
        work = [row[arc] for arc in order]
        assert sum(a*b for a, b in zip(work, boundary_one)) % prime == 0
        while (k := next((i for i, x in enumerate(work) if x), None)) is not None:
            if k not in pivots:
                inverse = pow(work[k], -1, prime)
                pivots[k] = j, [inverse*x % prime for x in work]
                break
            coefficient = work[k]
            work = [(a - coefficient*b) % prime for a, b in zip(work, pivots[k][1])]
    return {
        "generators": len(order),
        "rank_d1": int(any(boundary_one)),
        "rank_d2": len(pivots),
        "H1_dimension": len(order) - len(pivots) - int(any(boundary_one)),
        "pivots_generator_and_relator": [(order[i], j) for i, (j, _) in pivots.items()],
    }


def main():
    data, cycles = source()
    moved, shadows, bands = slide_chart(cycles)
    incidence = {curve: [linking(words, curve, dot) for dot in DOTS]
                 for words, curve in ((cycles, "m"), (cycles, "gamma_u"), (moved, "slide"))}
    assert incidence == {"m": [1, 0, 0], "gamma_u": [1, 0, -1], "slide": [0, 0, 1]}
    assert linking(cycles, "m", "gamma_u") == 0
    assert linking(moved, "slide", "gamma_u") == 0
    framings = {curve: self_writhe(words, curve)
                for words, curve in ((cycles, "m"), (cycles, "gamma_u"), (moved, "slide"))}
    assert framings == {"m": 3, "gamma_u": 0, "slide": 3}

    quartet = retain(moved, QUARTET)
    base = retain(moved, ("U0", "U1", "slide"))
    new_signs = signs(moved)
    actual = presentation(quartet, new_signs)
    deletion = presentation(base, new_signs)
    target = next(j for j, n in sorted(deletion[0].items()) if n == "slide")
    assert target == 5
    new = max(new_signs) + 1
    control = ({**deletion[0], new: "U2"},
               {**deletion[1], new: ((new, 1), (target, 1), (new, -1), (target, -1))})
    calculations = []
    for entries, dimensions in (((1, 2, 2, 2), (2, 1, 1)), ((2, 2, 2, 2), (0, 1, 1))):
        character = dict(zip(QUARTET, entries, strict=True))
        rows = [twisted_rank(p, character, 3) for p in (actual, deletion, control)]
        assert [r["generators"] for r in rows] == [124, 84, 85]
        assert tuple(r["H1_dimension"] for r in rows) == dimensions
        calculations.append({"character": character, "actual": rows[0], "deletion": rows[1],
                             "control": rows[2]})

    source_edges, final_edges = edge_pairs(cycles), edge_pairs(moved)
    marked_edges = {}
    for mark in data["material"]:
        edge = mark.get("edge", mark.get("edge_from_old_germ"))
        if edge:
            a, b = pack(edge)
            assert source_edges[a] == b
            if final_edges[a] != b:
                marked_edges[mark["name"]] = edge
    assert set(marked_edges) == {"Hminus", "Rplus"}
    for foot in data["feet"]:
        for join in foot["junctions"]:
            a, b = pack(join["edge_from_old_germ"])
            assert source_edges[a] == final_edges[a] == b
    rail_splits = {}
    for name, edges in data["rails_from_foot1_to_foot2_including_belt_crossings"].items():
        rail_splits[name] = [edge for edge in edges if final_edges[pack(edge)[0]] != pack(edge)[1]]
        assert len(rail_splits[name]) == 2
    print(json.dumps({
        "chart_sha256": DIGEST,
        "band_face": QUAD,
        "shadow_labels": shadows,
        "new_band_edges": [display(pair) for pair in bands],
        "full_counts": {"before": face_count(cycles)-2, "after": len(new_signs), "faces_after": face_count(moved)},
        "new_full_cycles": {n: display(w) for n, w in moved.items()},
        "signed_quartet_cycles": {n: display(w) for n, w in quartet.items()},
        "dot_linking": incidence,
        "blackboard_framings": framings,
        "inverse_old_cycles": True,
        "material_edges_with_new_projected_crossing": marked_edges,
        "rail_edges_with_new_projected_crossing": rail_splits,
        "base_target_arc": target,
        "field": 3,
        "rank_comparisons": calculations,
    }, separators=(",", ":")))


if __name__ == "__main__":
    main()
