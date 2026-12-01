"""Independently reconstruct the two selected E118 movies and conditional pins."""

from collections import Counter
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
MOVIE = "e118_composed_detours/receipt.json"
READER = "e117_full_replay.py"
FROZEN = {
    MOVIE: "f5e84238ee163fed66da8a85440e7005d886f044f10e4abdeecbd62306e4df0e",
    READER: "ccef2659bcb6927fb7be883348995589da5d21e5a78494bfd53d632f36d91f2f",
}
for file, digest in FROZEN.items():
    assert sha256((HERE / file).read_bytes()).hexdigest() == digest
COMMON = runpy.run_path(str(HERE / READER))
Diagram, rotate, edges, faces, pair = (
    COMMON[key] for key in ("Diagram", "rotate", "edges", "face_regions", "pair")
)
NAMES = COMMON["COMPONENTS"]
START, END = COMMON["START"], COMMON["END"]


def opened(chart, component, moving):
    i = NAMES.index(component)
    cycle = chart.words[i]
    cut = cycle.index(moving[0])
    rotated = cycle[cut:] + cycle[:cut]
    assert rotated[:len(moving)] == moving
    labels = {l for l, slot in moving}
    assert len(labels) == len(moving) and len({s % 2 for l, s in moving}) == 1
    assert rotated[len(moving)][0] not in labels and rotated[-1][0] not in labels
    words = tuple(tuple(d for d in word if d[0] not in labels)
                  for word in chart.words[:i] + (rotated,) + chart.words[i + 1:])
    stubs = rotate(words[i][-1]), words[i][0]
    rest = [(rotate(a), b) for word in words for a, b in edges(word) if (rotate(a), b) != stubs]
    return words, stubs, pair(rest + [(stubs[0], START), (stubs[1], END)])


def move_detour(chart, packet):
    name = packet["component"]
    old = tuple(map(tuple, packet["inverse_restores_old_interval"]))
    height = int(packet["level"] == "over")
    assert {s % 2 for _, s in old} == {height}
    words, stubs, mates = opened(chart, name, old)
    assert stubs == tuple(map(tuple, packet["fixed_ends"]))
    face_of, _ = faces(mates)
    route = [face_of[START]]
    outgoing = {rotate(d) for w in words for d in w}
    inserts, moving, crossed = {}, [], []
    for label, port in enumerate(map(tuple, packet["dual_path"]), max(chart.signs) + 1):
        opposite = mates[port]
        assert port[0] >= 0 and opposite[0] >= 0
        assert face_of[port] == route[-1] and face_of[opposite] not in route
        route.append(face_of[opposite])
        tail = port if port in outgoing else opposite
        assert tail in outgoing and tail not in inserts
        inserts[tail] = (label, 1 - height)
        moving_slot = (1 - height + (-1 if tail == port else 1)) % 4
        moving.append((label, moving_slot))
        crossed.append((tail, mates[tail]))
    assert route[-1] == face_of[END]
    assert moving == list(map(tuple, packet["new_interval"]))
    rebuilt = []
    for cname, word in zip(NAMES, words):
        visits = []
        for entry in word:
            visits.append(entry)
            if rotate(entry) in inserts:
                visits.append(inserts[rotate(entry)])
        if cname == name:
            visits.extend(moving)
        rebuilt.append(visits)
    endpoint = Diagram(rebuilt)
    assert opened(endpoint, name, tuple(moving)) == (words, stubs, mates)
    return endpoint, {"component": name, "level": packet["level"], "old_visits": old,
                      "new_visits": moving, "fixed_stubs": stubs,
                      "erased_face_track": route, "stationary_edges_crossed": crossed}


def conditional_pins(chart, sides):
    left_edges = [(name, a, b) for name, word in zip(NAMES, chart.words)
                  for a, b in edges(word) if name != "U2" and sides[rotate(a)] == "left"]
    rim_labels = {label for label, _ in chart.words[2]}
    mandatory = (42, 1), (41, 0)
    assert ("gamma_u", *mandatory) in left_edges
    assert all(label in rim_labels for label, _ in mandatory)
    assert [s % 2 for _, s in mandatory] == [1, 0]
    visits = {d for _, a, b in left_edges for d in (a, b)}
    groups = {d: d for d in visits}

    def root(d):
        while groups[d] != d:
            d = groups[d]
        return d

    # A second upper sign change would add another upper passage.
    for name, a, b in left_edges:
        if name == "gamma_u" and (a, b) != mandatory:
            groups[root(a)] = root(b)
    high = {root(d) for d in visits if d[0] in rim_labels and d[1] % 2}
    low = {root(d) for d in visits if (d[0] in rim_labels and d[1] % 2 == 0)
           or chart.entries[d] in ("U1", "gamma_l")}
    pairs = []
    for under in visits:
        if under[0] not in rim_labels and under[1] % 2 == 0:
            over, = [d for d in (rotate(under, 1), rotate(under, -1)) if d in visits]
            pairs.append((root(under), root(over)))
    while True:
        new_high = high | {b for a, b in pairs if a in high}
        new_low = low | {a for a, b in pairs if b in low}
        if (new_high, new_low) == (high, low):
            break
        high, low = new_high, new_low
    assert high.isdisjoint(low)
    word = chart.words[NAMES.index("m")]
    indices = [i for i, (label, _) in enumerate(word) if label in rim_labels]
    transitions = []
    for i, j in edges(tuple(indices)):
        if j < i:
            j += len(word)
        if sides[rotate(word[i])] != "left":
            continue
        pins = [(d, int(root(d) in high)) for d in (word + word)[i:j + 1] if root(d) in high | low]
        transitions.extend((a, b, p, q) for (a, p), (b, q) in zip(pins, pins[1:]) if p != q)
    assert len(transitions) == 8
    return transitions


def original_hit_edges(original, hits, sheets):
    # Reuse the earlier underpass split choices for U0. Choose midpoints
    # on unnamed trefoil edges of this witness for the inverse parameters.
    split = {
        ((36, 3), (58, 2)): ((146, 1), Fraction(1, 2)),
        ((137, 1), (70, 3)): ((145, 1), Fraction(1, 4)),
        ((133, 0), (107, 1)): ((143, 1), Fraction(1, 2)),
        ((108, 1), (131, 0)): ((142, 1), Fraction(1, 2)),
        ((65, 2), (37, 0)): ((149, 1), Fraction(1, 2)),
        ((112, 1), (135, 0)): ((144, 1), Fraction(1, 2)),
        ((64, 3), (58, 1)): ((147, 1), Fraction(1, 2)),
    }
    before, after = {}, {}
    for (d, e), (crossing, t) in split.items():
        assert original.mates[d] == e
        before[d, crossing] = ((d, e), t)
        after[rotate(crossing), e] = ((d, e), t)
    data = []
    for (name, d, e, sign, t), sheet in zip(hits, sheets):
        if (d, e) in before:
            (d, e), split_location = before[d, e]
            t *= split_location
        elif (d, e) in after:
            (d, e), split_location = after[d, e]
            t = split_location + t * (1 - split_location)
        assert original.mates[d] == e
        data.append((name, d, e, (t.numerator, t.denominator), sign, sheet))
    return data


def check():
    raw = COMMON["read"](COMMON["CHART"])
    original = Diagram(raw["chart_in_raw_slots_and_inherited_printed_arrows"]["component_entries_by_live_slot"])
    assert original.linking() == raw["raw_printed_linking_matrix"]
    return_data = json.loads((HERE / MOVIE).read_bytes())
    endpoints, reports = {}, {}
    for order, movers in (("trefoil_first", ("trefoil", "upper")),
                          ("upper_first", ("upper", "trefoil"))):
        itinerary = return_data[order]
        bigon = tuple(map(tuple, itinerary["II"]["face"]))
        chart = COMMON["reidemeister"](original, bigon) if order == "trefoil_first" else original
        steps = []
        for j, move in enumerate(movers):
            chart, details = move_detour(chart, itinerary[move])
            assert chart.linking() == original.linking()
            steps.append(details)
            if j == 0 and order == "upper_first":
                chart = COMMON["reidemeister"](chart, bigon)
                assert chart.linking() == original.linking()
        endpoints[order] = chart
        reports[order] = steps
    first, second = (endpoints[order] for order in ("trefoil_first", "upper_first"))
    changed = {tuple(d): tuple(e) for d, e in return_data["same_signed_chart_after_renaming"]}
    match = {d: changed.get(d, d) for d in first.mates}
    assert len(set(match.values())) == 512 and set(match.values()) == second.mates.keys()
    assert all(d == e or d[0] >= 142 for d, e in match.items())
    assert all(d[1] == e[1] and match[first.mates[d]] == second.mates[e] and
               first.owners[d] == second.owners[e] and (d in first.entries) == (e in second.entries)
               for d, e in match.items())
    graph = return_data["graph"]
    hits, height, sides, face_count = COMMON["graph_hits"](second, graph["heights"], "left")
    assert face_count == graph["faces"] == {"left": 103, "right": 27}
    assert [Counter(h[0] for h in hits)[name] for name in NAMES] == graph["counts"] == [4, 0, 0, 8, 1, 0]
    assert all(sides[rotate(d)] == "left" and height[d] < 0
               for name in ("U1", "gamma_l") for d in second.words[NAMES.index(name)])
    pins = conditional_pins(second, sides)
    assert {tuple(map(tuple, item[:2])) + tuple(item[2:]) for item in return_data["forcing"]["m_intervals"]} == set(pins)
    sheets = COMMON["sheet_reads"](second, hits)
    actual = Counter((h[0], h[3], j) for h, j in zip(hits, sheets))
    assert actual == Counter({
        ("U0", -1, -1): 1, ("U0", 1, -1): 1, ("U0", -1, 0): 1, ("U0", 1, 0): 1,
        ("m", -1, -1): 1, ("m", -1, 0): 3, ("m", 1, 0): 3, ("m", 1, 1): 1,
        ("gamma_u", -1, 0): 1,
    })
    inverse = original_hit_edges(original, hits, sheets)
    as_raw_hits = [(name, d, e, sign, Fraction(*t)) for name, d, e, t, sign, _ in inverse]
    assert COMMON["sheet_reads"](original, as_raw_hits) == sheets
    assert inverse[-1] == ("gamma_u", (42, 3), (41, 0), (1, 2), -1, 0)
    return {
        "task": "E118 independent replay", "date": "2026-12-01", "baseline": "726be8d23549",
        "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
        "actual_serving_model_and_effort": "unavailable", "sha256": FROZEN,
        "detours": reports, "isomorphism_darts_checked": len(match),
        "left_face_counts": face_count, "eight_forced_trefoil_intervals": pins,
        "original_hits_component_edge_parameter_sign_sheet": inverse,
    }


if __name__ == "__main__":
    print(json.dumps(check(), indent=2, sort_keys=True))
