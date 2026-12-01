"""E110 five-component underpass, exact heights and marked cover sheets."""
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
E100 = runpy.run_path(str(HERE.parent / "e100_redraw/replay.py"))
E106 = runpy.run_path(str(HERE.parent / "e106_joint_redraw/replay.py"))
ROTATE = E106["rotate"]
INTERVAL = ((129, 0), (130, 0), (84, 0), (67, 0))
ROUTE = ((6, 3), (40, 0))


def erase_trefoil(full):
    visits = tuple(word if i != 3 else () for i, word in enumerate(full.words))
    totals = Counter(label for word in visits for label, _ in word)
    retained = {label: sign for label, sign in full.signs.items() if totals[label] == 2}
    words = [tuple(dart for dart in word if dart[0] in retained) for word in visits]
    reduced = full.rebuild(words, retained)
    assert len(reduced.signs) == 41 and E106["connected"](reduced.mate)
    assert all(bool(w) == (i != 3) for i, w in enumerate(reduced.words))
    return reduced


def axis_levels(chart, component, base):
    """High-basing advances along the component in the printed direction."""
    words = chart.words
    owners = chart.slots()
    word = words[component]
    start = word.index(base)
    rotated = word[start:] + word[:start]
    level = 0
    levels = {}
    events = []
    for dart in rotated[1:] + rotated[:1]:
        if dart[1] % 2 == 0 and owners[ROTATE(dart, 1)] == 1:
            level += chart.signs[dart[0]]
            events.append((dart, chart.signs[dart[0]], level))
        levels[ROTATE(dart, 2)] = level
    assert level == 0
    return levels, events


def main():
    source, original = E100["start"]()
    full = E100["diagram"](*original)
    before = erase_trefoil(full)
    after, move = E106["detour"](before, 4, INTERVAL, ROUTE)
    assert len(after.signs) == 39 and len(after.faces(-1)) == 41
    assert E100["linking"](before) == E100["linking"](after)
    assert all(after.words[i] for i in (0, 1, 2, 4, 5)) and not after.words[3]
    assert all(before.slots()[dart] == 0 for dart in ROUTE)
    graph = E100["cert_graph"](after, next(f for f in E100["pin_data"](after)
                                          if f[:3] == ("left", 0, 0)))
    assert graph["counts"] == [4, 0, 0, 0, 1, 0]
    assert graph["signed"] == [0, 0, 0, 0, -1, 0]
    by_name = {"U0": 0, "gamma_u": 4}
    # U0's retained 4.3 and its raw 52.0 high basing have identical phase.
    raw_bases = {"U0": (52, 0), "gamma_u": (39, 0)}
    surviving_bases = {"U0": (4, 3), "gamma_u": (39, 0)}
    ledgers = {}
    support = {}
    for name, component in by_name.items():
        inherited, raw_events = axis_levels(full, component, raw_bases[name])
        levels, events = axis_levels(after, component, surviving_bases[name])
        for d, level in levels.items():
            if d in inherited:
                assert inherited[d] == level
        rows = [dict(outward=d, inward=e, edge_fraction=t, sign=sign,
                     initial_phase=levels[d], lift_mod_5=(-levels[d]) % 5)
                for comp, d, e, t, sign in graph["hits"] if comp == name]
        ledgers[name] = dict(inherited_basing=raw_bases[name], reduced_basing=surviving_bases[name],
                             raw_axis_events=raw_events, reduced_axis_events=events, hits=rows)
        support[name] = Counter((row["lift_mod_5"], row["sign"]) for row in rows)
    assert support["U0"] == {(0, -1): 1, (0, 1): 1, (4, -1): 1, (4, 1): 1}
    assert support["gamma_u"] == {(0, -1): 1}
    edges = {}
    for name, entry in E100["source_edges"](source).items():
        if not entry:
            continue
        pair = tuple(tuple(E100["DISPLAY"](d)) for d in entry)
        if pair[0] in before.mate and before.mate[pair[0]] == pair[1]:
            edges[name] = pair
    touched = [name for name, (a, b) in edges.items() if after.mate.get(a) != b]
    print(json.dumps(dict(task="E110", date="2026-12-01", baseline="726be8d",
                          assistance="OpenAI Codex", actual_model_and_effort="unavailable",
                          raw_source_sha256=E100["INPUT_HASH"],
                          component_order=E100["COMPONENTS"], excluded="m",
                          retained_sublink_before=before.words,
                          retained_sublink_after=after.words,
                          before_signs=before.signs, after_signs=after.signs,
                          detour=move, inverse_erasure_verified=True,
                          both_lower_components_below=True,
                          graph=graph, marked_sheets=ledgers,
                          original_edges_surviving_trefoil_erasure=len(edges),
                          detour_touched_surviving_named_or_rail_edges=touched),
                     indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
