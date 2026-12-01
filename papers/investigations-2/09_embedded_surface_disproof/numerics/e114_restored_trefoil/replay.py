"""Replay the full-link lift of E110's upper detour."""
from collections import Counter, defaultdict, deque
from fractions import Fraction
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
E110 = runpy.run_path(str(HERE.parent / "e110_four_old_dot/replay.py"))
E100, E106 = E110["E100"], E110["E106"]
ROTATE = E110["ROTATE"]
START, END = E106["START"], E106["END"]
ROUTE = ((108, 1), (107, 1), (112, 1), (70, 3), (58, 2), (58, 1), (57, 1), (37, 0))


def project_without_trefoil(full, replacement=()):
    visits = tuple(word if i != 3 else () for i, word in enumerate(full.words))
    totals = Counter(label for word in visits for label, _ in word)
    retained = {label: sign for label, sign in full.signs.items() if totals[label] == 2}
    fresh = [label for label, _ in replacement if label in retained]
    rename = dict(zip(fresh, range(142, 142 + len(fresh))))
    mapped = {rename.get(label, label): sign for label, sign in retained.items()}
    return full.rebuild([tuple((rename.get(c, c), d) for c, d in word if c in retained)
                         for word in visits], mapped)


def shortest_lifts(full, interval, reduced):
    erased = E106["erase"](full, 4, interval)
    words, mates, _, faces = erased
    _, small, _, _ = E106["erase"](reduced, 4, E110["INTERVAL"])
    ports = E110["ROUTE"]
    owner = {d: i for i, word in enumerate(words) for entry in word
             for d in (entry, ROTATE(entry, 2))}
    adj = defaultdict(list)
    for d, e in sorted(mates.items()):
        if d in (START, END) or e in (START, END) or faces[d] == faces[e]:
            continue
        if owner[d] == 3:
            adj[faces[d]].append((faces[e], d, None))
        elif owner[d] == 0:
            view = d
            while view not in small:
                view = mates[ROTATE(view, 2)]
            if view in ports:
                adj[faces[d]].append((faces[e], d, view))

    begin, end = faces[START], faces[END]
    queue = deque([(begin, 0, (), frozenset((begin,)))])
    found = []
    states = 0
    while queue:
        face, stage, trail, seen = queue.popleft()
        if (found and len(trail) > len(found[0])) or len(trail) > 12:
            break
        states += 1
        if face == end and stage == len(ports):
            found.append(trail)
            continue
        for other, d, view in adj[face]:
            if other in seen or (view is not None and (stage == len(ports) or view != ports[stage])):
                continue
            queue.append((other, stage + int(view is not None), trail + (d,), seen | {other}))
    return found, erased, owner, states


def full_graphs(chart):
    return [E100["cert_graph"](chart, f, priorities=(4, 0, 3))
            for f in E100["pin_data"](chart)]


def sheets(chart, graph):
    phase_rows = {}
    for name, component, base in (("U0", 0, (52, 0)), ("m", 3, (123, 0)), ("gamma_u", 4, (39, 0))):
        levels, events = E110["axis_levels"](chart, component, base)
        phase_rows[name] = dict(high_basing=base, events=events,
                                signed_sheets=[(d, e, t, sign, -levels[d], -levels[d] % 5)
                                               for n, d, e, t, sign in graph["hits"] if n == name])
    support = Counter((row[-1], row[-3]) for row in phase_rows["U0"]["signed_sheets"])
    assert support == {(0, -1): 1, (0, 1): 1, (4, -1): 1, (4, 1): 1}
    assert [(row[-1], row[-3]) for row in phase_rows["gamma_u"]["signed_sheets"]] == [(0, -1)]
    return phase_rows


def markup(source, original, after, graph):
    rails = {tuple(sorted(tuple(d) for d in edge))
             for edge in source["rails_from_foot1_to_foot2_including_belt_crossings"]["U0"]}
    split_on = {(146, 1): (((36, 3), (58, 2)), Fraction(1, 2)),
                (145, 1): (((137, 1), (70, 3)), Fraction(1, 4))}
    original_hits = []
    for name, d, e, fraction, sign in graph["hits"]:
        if name not in ("U0", "gamma_u"):
            continue
        t = Fraction(*fraction)
        if e in split_on:
            edge, split = split_on[e]
            assert edge[0] == d
            t *= split
        elif ROTATE(d, 2) in split_on:
            edge, split = split_on[ROTATE(d, 2)]
            assert edge[1] == e
            t = split + (1 - split) * t
        else:
            edge = d, e
        assert original.mate[edge[0]] == edge[1]
        on_rail = tuple(sorted(edge)) in rails
        original_hits.append(dict(component=name, edge=edge, edge_fraction=(t.numerator, t.denominator),
                                  sign=sign, on_lower_U0_rail=on_rail))
    assert sum(row["on_lower_U0_rail"] for row in original_hits) == 1
    changed = {}
    for name, dart_pair in E100["source_edges"](source).items():
        if dart_pair:
            a, b = (tuple(E100["DISPLAY"](d)) for d in dart_pair)
            if after.mate.get(a) != b:
                changed[name] = a, b
    assert original.mate[(65, 3)] == (67, 1) and original.mate[(67, 3)] == (29, 3)
    assert after.mate[(65, 3)] == (29, 3) and after.mate[(70, 3)] == (145, 3)
    assert set(changed) == {"Lminus", "Rplus", "foot-2-junction-1", "U0-rail-edge-3",
                            "U0-rail-edge-4", "U0-rail-edge-10", "U1-rail-edge-3", "U1-rail-edge-4"}
    moved_coordinates = {"Rplus": (((65, 3), (29, 3)), (2, 5)),
                         "Lminus": (((70, 3), (145, 3)), (2, 3)),
                         "foot-2-junction-1": (((70, 3), (145, 3)), (2, 3))}
    return dict(transported_source_hits=original_hits, source_material_edges_changed_in_projection=changed,
                moved_named_coordinates=moved_coordinates,
                source_seams=source["feet"], split_coordinates=[
                    (new, edge, (t.numerator, t.denominator)) for new, (edge, t) in split_on.items()
                ])


def main():
    source, state = E100["start"]()
    original = E100["diagram"](*state)
    reduced = E110["erase_trefoil"](original)
    interval = E110["INTERVAL"]
    target, _ = E106["detour"](reduced, 4, interval, E110["ROUTE"])
    routes, erased, owners, states = shortest_lifts(original, interval, reduced)
    _, mates, _, faces = erased
    assert len(routes) == 4 and all(len(route) == 8 for route in routes) and ROUTE in routes
    assert faces[START] != faces[E110["ROUTE"][0]]
    summaries = []
    for route in routes:
        after, movie = E106["detour"](original, 4, interval, route)
        assert len(after.signs) == 132 and E100["linking"](after) == E100["linking"](original)
        erase_trefoil = project_without_trefoil(after, movie["new_interval"])
        assert erase_trefoil.mate == target.mate and erase_trefoil.signs == target.signs
        graphs = full_graphs(after)
        graph, = (g for g in graphs if (g["side"], g["U1_height"], g["lower_height"]) == ("left", 0, 0))
        assert graph["counts"] == [4, 0, 0, 10, 1, 0]
        assert graph["signed"] == [0, 0, 0, 0, -1, 0]
        summaries.append(dict(route=route, counts=graph["counts"], cut=graph["cut"],
                              families=[(g["side"], g["U1_height"], g["lower_height"], g.get("counts"))
                                        for g in graphs]))
        if route == ROUTE:
            chosen = after, movie, graph
    after, movie, graph = chosen
    route_ledger = [(d, mates[d], E100["COMPONENTS"][owners[d]], faces[d], faces[mates[d]]) for d in ROUTE]
    print(json.dumps(dict(task="E114", date="2026-12-01", baseline="726be8d",
                          raw_source_sha256=E100["INPUT_HASH"], actual_model_and_effort="unavailable",
                          restored_literal_first_port=(faces[START], E110["ROUTE"][0], faces[E110["ROUTE"][0]]),
                          states_checked=states, shortest_lifts=summaries,
                          exact_trefoil_erasure_recovers_E110=True,
                          detour=movie, lifted_route_ledger=route_ledger,
                          graph=graph, lift_ledgers=sheets(after, graph),
                          material=markup(source, original, after, graph),
                          component_order=E100["COMPONENTS"], before_crossings=128, after_crossings=132,
                          endpoint_words=after.words, endpoint_signs=after.signs),
                     indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
