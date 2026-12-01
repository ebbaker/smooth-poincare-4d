"""E118: compose the two certified height-slab detours in both orders."""
from collections import Counter, defaultdict, deque
from hashlib import sha256
from itertools import pairwise
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
UPPER = runpy.run_path(str(HERE.parent / "e114_restored_trefoil/replay.py"))
E100, E106, E110 = (UPPER[k] for k in ("E100", "E106", "E110"))
ROTATE, START, END = (UPPER[k] for k in ("ROTATE", "START", "END"))
SUCCESSFUL_REVERSE = ((59, 2), (62, 0), (35, 0), (81, 0))


def segment(word, first, last):
    start = word.index(first)
    rotated = word[start:] + word[:start]
    return rotated[1:rotated.index(last)]


def project(diagram, dropped):
    words = tuple(word if i != dropped else () for i, word in enumerate(diagram.words))
    counts = Counter(d[0] for word in words for d in word)
    signs = {c: s for c, s in diagram.signs.items() if counts[c] == 2}
    return diagram.rebuild([tuple(d for d in word if d[0] in signs) for word in words], signs)


def projected_port(d, big, small):
    while d not in small:
        d = big[ROTATE(d, 2)]
    return d


def reverse_routes(before, old_interval, original_mid, m_interval, m_route):
    reduced = project(original_mid, 4)
    projected_before = project(before, 4)
    assert projected_before.mate == reduced.mate and projected_before.signs == reduced.signs
    _, small_mates, _, _ = E106["erase"](reduced, 3, tuple(d for d in m_interval if d[0] in reduced.signs))
    orig_words, orig_mates, _, _ = E106["erase"](original_mid, 3, m_interval)
    upper_darts = {d for e in orig_words[4] for d in (e, ROTATE(e, 2))}
    rule = tuple(projected_port(d, orig_mates, small_mates) for d in m_route if d not in upper_darts)
    words, mates, _, faces = E106["erase"](before, 3, old_interval)
    upper_darts = {d for e in words[4] for d in (e, ROTATE(e, 2))}
    adj = defaultdict(list)
    for d, mate in sorted(mates.items()):
        if d in (START, END) or mate in (START, END) or faces[d] == faces[mate]:
            continue
        image = None if d in upper_darts else projected_port(d, mates, small_mates)
        if image is None or image in rule:
            adj[faces[d]].append((faces[mate], d, image))
    queue = deque([(faces[START], 0, (), frozenset((faces[START],)))])
    found = []
    visited = 0
    while queue:
        face, stage, trail, seen = queue.popleft()
        if len(trail) > 13:
            break
        visited += 1
        if face == faces[END] and stage == len(rule):
            found.append(trail)
            continue
        for next_face, d, image in adj[face]:
            if next_face in seen or (image is not None and (stage == len(rule) or image != rule[stage])):
                continue
            queue.append((next_face, stage + int(image is not None), trail + (d,), seen | {next_face}))
    return rule, found, visited


def certify_conditional_pins(diagram):
    sides, _ = E100["GRAPH"]["cut_sides"](diagram)
    edges = [(i, a, b) for i, word in enumerate(diagram.words) if i != 2
             for a, b in pairwise(word + word[:1]) if sides[ROTATE(a, 2)] == "left"]
    owners = diagram.slots()
    rim = {label for label, _ in diagram.words[2]}
    used = {d for _, a, b in edges for d in (a, b)}
    single = (42, 1), (41, 0)
    assert (4, *single) in edges
    assert all(d[0] in rim for d in single) and [d[1] % 2 for d in single] == [1, 0]
    implies, implied_by = defaultdict(set), defaultdict(set)

    def add(a, b):
        implies[a].add(b)
        implied_by[b].add(a)

    positive, negative = set(), set()
    for d in sorted(used):
        if d[0] in rim:
            (positive if d[1] % 2 else negative).add(d)
        elif d[1] % 2 == 0:
            over, = (e for e in used if e[0] == d[0] and e != d)
            add(d, over)
        if owners[d] in (1, 5):
            negative.add(d)
    for i, a, b in edges:
        if i == 4 and (a, b) != single:
            add(a, b)
            add(b, a)

    def propagate(seed, paths):
        proofs = {d: (d,) for d in sorted(seed)}
        queue = deque(proofs)
        while queue:
            d = queue.popleft()
            for nxt in sorted(paths[d]):
                if nxt not in proofs:
                    proofs[nxt] = proofs[d] + (nxt,)
                    queue.append(nxt)
        return proofs

    high = propagate(positive, implies)
    low = propagate(negative, implied_by)
    assert not high.keys() & low.keys()
    word = diagram.words[3]
    rim_indices = [i for i, d in enumerate(word) if d[0] in rim]
    transitions = []
    for i, j in pairwise(rim_indices + [rim_indices[0] + len(word)]):
        if sides[ROTATE(word[i], 2)] != "left":
            continue
        pins = [d for d in (word + word)[i:j + 1] if d in high or d in low]
        for a, b in pairwise(pins):
            if (a in high) != (b in high):
                transitions.append((a, b, int(a in high), int(b in high)))
    assert len(transitions) == 8
    used_pins = {d for a, b, _, _ in transitions for d in (a, b)}
    return dict(unique_upper_hit_edge=(ROTATE(single[0], 2), single[1]),
                m_intervals=transitions,
                forcing_paths=[(d, 1, high[d]) if d in high else (d, 0, low[d])
                               for d in sorted(used_pins)])


def main():
    source, state = E100["start"]()
    original = E100["diagram"](*state)
    witness = (HERE.parent / "e116_full_disk/witness.json").read_bytes()
    pair, move = json.loads(witness)["moves"]
    bigon = tuple(map(tuple, pair))
    kind, slot, old, ports = move
    assert (kind, slot) == ("detour", 3)
    old, ports = tuple(map(tuple, old)), tuple(map(tuple, ports))

    mid, i = E106["reidemeister"](original, bigon)
    over_first, over_movie = E106["detour"](mid, 3, old, ports)
    upper_interval = segment(over_first.words[4], (106, 3), (40, 3))
    assert upper_interval == ((129, 0), (130, 0), (84, 0), (145, 0), (67, 0))
    assert all(d[1] % 2 == 0 for d in upper_interval)
    reduced = E110["erase_trefoil"](original)
    paths, _, _, checked = UPPER["shortest_lifts"](over_first, upper_interval, reduced)
    assert len(paths) == 3 and all(len(path) == 7 for path in paths)
    above_route = ((108, 1), (107, 1), (112, 1), (70, 3), (58, 2), (58, 1), (37, 0))
    assert above_route in paths
    results = []
    for path in paths:
        advanced, upper_movie = E106["detour"](over_first, 4, upper_interval, path)
        assert len(advanced.signs) == 128 and E100["linking"](advanced) == source["raw_printed_linking_matrix"]
        options = UPPER["full_graphs"](advanced)
        graph = options[1]
        assert graph["counts"] == [4, 0, 0, 8, 1, 0]
        assert all(not r["feasible"] or r is graph or r["counts"][4] >= 3 for r in options)
        results.append(dict(path=path, counts=graph["counts"], cut=graph["cut"]))
        if path == above_route:
            forward = advanced
            forward_upper = upper_movie

    under_first, under_movie = E106["detour"](original, 4, E110["INTERVAL"], UPPER["ROUTE"])
    after_bigon, ii = E106["reidemeister"](under_first, bigon)
    m_interval = segment(after_bigon.words[3], (60, 2), (82, 2))
    assert m_interval == ((20, 3), (76, 1), (94, 3), (57, 3), (148, 1), (63, 3))
    assert all(d[1] % 2 for d in m_interval)
    rule, candidates, reverse_checked = reverse_routes(after_bigon, m_interval, mid, old, ports)
    assert candidates == [SUCCESSFUL_REVERSE]
    reverse, reverse_over = E106["detour"](after_bigon, 3, m_interval, SUCCESSFUL_REVERSE)
    assert len(reverse.signs) == 128 and E100["linking"](reverse) == source["raw_printed_linking_matrix"]
    mapping, = forward.match(reverse)
    assert all(d == e for d, e in mapping.items() if d[0] < 142)
    assert all(d[1] == e[1] for d, e in mapping.items())
    report = UPPER["full_graphs"](reverse)[1]
    assert report["counts"] == [4, 0, 0, 8, 1, 0]
    assert report["signed"] == [0, 0, 0, 0, -1, 0]
    print(json.dumps(dict(task="E118", date="2026-12-01", baseline="726be8d",
                          actual_model_and_effort="unavailable",
                          source_sha256=E100["INPUT_HASH"],
                          e116_witness_sha256=sha256(witness).hexdigest(),
                          trefoil_first=dict(II=i, trefoil=over_movie, upper=forward_upper,
                                             path_states=checked, shortest_lifts=results),
                          upper_first=dict(upper=under_movie, II=ii, trefoil=reverse_over,
                                           projected_port_rule=rule, path_states=reverse_checked),
                          same_signed_chart_after_renaming=[(d, e) for d, e in sorted(mapping.items()) if d != e],
                          graph=report, lift_ledgers=UPPER["sheets"](reverse, report),
                          forcing=certify_conditional_pins(reverse)),
                     indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
