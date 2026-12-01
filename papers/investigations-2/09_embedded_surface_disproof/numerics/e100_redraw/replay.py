"""E100 signed six-component Reidemeister redraw and graph-disk certificates."""
from array import array
from collections import Counter
from itertools import pairwise
from hashlib import sha256
import json
from pathlib import Path
import runpy

import networkx as nx


HERE = Path(__file__).resolve().parent
SSR = HERE.parents[1] / "02_standard_sphere_recognition/numerics/codex"
INPUT = SSR / "row1_lower_strip/receipt.json"
INPUT_HASH = "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd"
RAW = runpy.run_path(str(SSR / "row1_move3_search/search.py"))
GRAPH = runpy.run_path(str(SSR / "row1_dot_boundary/replay.py"))
DISPLAY = RAW["display"]
ROTATE = RAW["rotate"]
COMPONENTS = ("U0", "U1", "U2", "m", "gamma_u", "gamma_l")

REDRAW = (
    ("II", ((91, 1), (93, 0))),
    ("III", ((15, 1), (33, 0), (47, 3))),
    ("II", ((46, 2), (47, 3))),
    ("III", ((36, 0), (28, 2), (64, 1))),
    ("II", ((28, 2), (58, 1))),
    ("III", ((41, 1), (39, 0), (38, 1))),
    ("II", ((41, 1), (61, 0))),
    ("III", ((79, 0), (27, 2), (30, 3))),
    ("II", ((30, 3), (124, 2))),
    ("III", ((80, 2), (27, 2), (31, 1))),
    ("II", ((31, 1), (126, 2))),
    ("III", ((83, 0), (27, 2), (39, 1))),
    ("II", ((39, 1), (128, 2))),
)


def start():
    raw = INPUT.read_bytes()
    assert sha256(raw).hexdigest() == INPUT_HASH
    source = json.loads(raw)
    assert tuple(source["ordered_components"]) == COMPONENTS
    twins, arrows = RAW["initial"](source["chart_in_raw_slots_and_inherited_printed_arrows"])
    assert len(twins) == 512
    return source, (twins, arrows)


def legal_moves(twins, arrows):
    """Faces in the raw convention d -> twin(rotate(d,+1))."""
    decreases, triangles = [], []
    for face in RAW["walk_faces"](twins):
        crossings = {d & ~3 for d in face}
        if len(face) == 1:
            decreases.append(("I", face))
        if len(face) == 2 and len(crossings) == 2 and face[0] % 2 != face[1] % 2:
            if sum(RAW["crossing_sign"](arrows, b) for b in crossings) == 0:
                decreases.append(("II", face))
        triangle = RAW["normalize_triangle"](face)
        if triangle:
            triangles.append(("III", triangle))
    return sorted(decreases), sorted(triangles)


def diagram(twins, arrows):
    entries = {dart for dart, arrow in arrows.items() if arrow > 0}
    words = []
    for component in range(1, len(COMPONENTS) + 1):
        start = min((d for d in entries if arrows[d] == component), default=None)
        if start is None:
            words.append(())
            continue
        dart, word = start, []
        while dart in entries:
            entries.remove(dart)
            assert arrows[dart] == component
            word.append(tuple(DISPLAY(dart)))
            dart = twins[dart ^ 2]
        assert dart == start
        words.append(tuple(word))
    assert not entries
    return GRAPH["Diagram"].from_edges(
        ((tuple(DISPLAY(d)), tuple(DISPLAY(e))) for d, e in twins.items() if d < e),
        {d // 4: RAW["crossing_sign"](arrows, d) for d in arrows if d % 4 == 0},
        words,
    )


def move(twins, arrows, operation):
    kind, face = operation
    if kind == "III":
        return RAW["type_three"](twins, arrows, face)
    if kind == "II":
        return RAW["delete_two"](twins, arrows, face)
    local = {dart for dart in twins if dart & ~3 == face[0] & ~3}
    a, b = sorted({twins[dart] for dart in local} - local)
    assert {abs(arrows[dart]) for dart in local} == {abs(arrows[a])}
    result = {d: e for d, e in twins.items() if d not in local and e not in local}
    RAW["connect"](result, a, b)
    return result, {d: arrows[d] for d in result}


def usable(twins, arrows, components):
    """Keep every component represented and the projection connected."""
    if set(arrows.values()) != components:
        return False
    root = min(twins)
    seen, stack = {root}, [root]
    while stack:
        dart = stack.pop()
        for n in (twins[dart], ROTATE(dart, 1)):
            if n not in seen:
                seen.add(n)
                stack.append(n)
    return seen == twins.keys()


def saturate(state):
    word = []
    components = set(state[1].values())
    while True:
        decreases, _ = legal_moves(*state)
        for op in decreases:
            child = move(*state, op)
            if usable(*child, components):
                word.append(op)
                state = child
                break
        else:
            return state, tuple(word)


def linking(diag):
    matrix = [[0] * 6 for _ in range(6)]
    owners = diag.slots()
    for label, sign in diag.signs.items():
        a, b = owners[label, 0], owners[label, 1]
        if a != b:
            matrix[a][b] += sign
            matrix[b][a] += sign
    assert all(sum_ % 2 == 0 for row in matrix for sum_ in row)
    return [[sum_ // 2 for sum_ in row] for row in matrix]


def pin_data(diag):
    sides, sizes = GRAPH["cut_sides"](diag)
    labels = [{label for label, _ in word} for word in diag.words]
    rim = labels[2]
    for component in (1, 5):
        assert rim.isdisjoint(labels[component])
    dot_side, = {sides[d] for d in diag.words[1]}
    lower_side, = {sides[d] for d in diag.words[5]}

    for side in ("right", "left"):
        for dot in (0, 1) if dot_side == side else (None,):
            for lower in (0, 1) if lower_side == side else (None,):
                bounds = [0] * len(COMPONENTS)
                intervals = []
                for component in (0, 3, 4):
                    word = diag.words[component]
                    excursions = []
                    rim_indices = [i for i, d in enumerate(word) if d[0] in rim]
                    if rim_indices:
                        for i, j in pairwise(rim_indices + [rim_indices[0] + len(word)]):
                            if sides[GRAPH["rotate"](word[i], 2)] == side:
                                excursions.append(((word + word)[i:j + 1], False))
                    elif word and sides[word[0]] == side:
                        excursions.append((word, True))
                    for excursion, cyclic in excursions:
                        pins = [(d, d[1] % 2) for d in excursion if
                                d[0] in rim or (d[0] in labels[1] and d[1] % 2 == dot)
                                or (d[0] in labels[5] and d[1] % 2 == lower)]
                        if cyclic and pins:
                            pins.append(pins[0])
                        for (a, p), (b, q) in pairwise(pins):
                            if p != q:
                                intervals.append((component, a, p, b, q))
                                bounds[component] += 1
                yield side, dot, lower, bounds, intervals, sizes


def cert_graph(diag, family, priorities=(3, 4, 0)):
    side, dot, lower, bounds, intervals, sizes = family
    sides, _ = GRAPH["cut_sides"](diag)
    edges = []
    for component, word in enumerate(diag.words):
        if component == 2:
            continue
        for a, b in pairwise(word + word[:1]):
            outward = GRAPH["rotate"](a, 2)
            if sides[outward] == side:
                assert sides[b] == side and diag.mate[outward] == b
                edges.append((component, a, b))
    rim = {label for label, _ in diag.words[2]}
    used = {d for _, a, b in edges for d in (a, b)}
    by_label = {}
    for d in sorted(used):
        by_label.setdefault(d[0], []).append(d)
    base = len(edges) + 1
    weight = {component: base**exponent
              for exponent, component in enumerate(reversed(priorities))}
    rigid = base**len(priorities)
    graph = nx.DiGraph()

    def add(a, b, cap):
        graph.add_edge(a, b, capacity=graph.get_edge_data(a, b, {}).get("capacity", 0) + cap)

    for component, a, b in edges:
        if component in weight:
            add(a, b, weight[component])
            add(b, a, weight[component])
    owners = diag.slots()
    for label, darts in by_label.items():
        if label in rim:
            d, = darts
            add("high", d, rigid) if d[1] % 2 else add(d, "low", rigid)
        else:
            under, over = sorted(darts, key=lambda d: d[1] % 2)
            assert (under[1] % 2, over[1] % 2) == (0, 1)
            add(under, over, rigid)
        for d in darts:
            requirement = {1: dot, 5: lower}.get(owners[d])
            if requirement is not None:
                add("high", d, rigid) if requirement else add(d, "low", rigid)

    residual = nx.algorithms.flow.edmonds_karp(graph, "high", "low")
    value = residual.graph["flow_value"]
    if value >= rigid:
        rigid_graph = nx.DiGraph((a, b) for a, b, row in graph.edges(data=True)
                                 if row["capacity"] >= rigid)
        path = nx.shortest_path(rigid_graph, "high", "low")
        return dict(side=side, U1_height=dot, lower_height=lower, forbidden_path=path,
                    pin_bounds=bounds, feasible=False, cut=value, rigid=rigid)
    high = {"high"}
    stack = ["high"]
    while stack:
        start = stack.pop()
        for end, data in residual[start].items():
            if end not in high and data["flow"] < data["capacity"]:
                high.add(end)
                stack.append(end)
    assert "low" not in high
    assert value == sum(data["capacity"] for a, b, data in graph.edges(data=True)
                        if a in high and b not in high)

    flow = []
    balances = Counter()
    for a, b, data in graph.edges(data=True):
        amount = max(0, residual[a][b]["flow"])
        assert amount <= data["capacity"]
        balances[a] -= amount
        balances[b] += amount
        if amount:
            flow.append((a, b, amount))
    assert balances == Counter({"high": -value, "low": value})

    heights = {}
    for label, darts in by_label.items():
        if label in rim:
            d, = darts
            heights[d] = 1 if d[1] % 2 else -1
        else:
            under, over = sorted(darts, key=lambda d: d[1] % 2)
            heights[under], heights[over] = {
                (False, False): (-2, -1),
                (False, True): (-1, 1),
                (True, True): (1, 2),
            }[under in high, over in high]
    assert all((z > 0) == (d in high) for d, z in heights.items())
    counts, signed, hits = [0] * 6, [0] * 6, []
    for component, a, b in edges:
        h, k = heights[a], heights[b]
        if h * k < 0:
            counts[component] += 1
            sign = (1 if side == "left" else -1) * (1 if k > h else -1)
            signed[component] += sign
            hits.append((COMPONENTS[component], GRAPH["rotate"](a, 2), b,
                         (abs(h), abs(h-k)), sign))
    assert signed == linking(diag)[2]
    assert counts[1] == counts[5] == 0
    assert sum(counts[i] * w for i, w in weight.items()) == value
    assert all(a >= b for a, b in zip(counts, bounds))
    return dict(side=side, U1_height=dot, lower_height=lower, faces=sizes, feasible=True,
                counts=counts, signed=signed, pin_bounds=bounds, forced_intervals=intervals,
                heights=sorted(heights.items()), hits=hits, flow=flow, cut=value,
                weight_base=base, priority=priorities)


def key(state):
    twins, arrows = state
    return array("h", (twins.get(d, -1) for d in range(568))).tobytes() + array(
        "b", (arrows.get(d, 0) for d in range(568))
    ).tobytes()


def printed_word(word):
    return [[kind, [DISPLAY(d) for d in face]] for kind, face in word]


def survey(source, initial, seed, prefix, depth, width=None, objectives=()):
    """Enumerate III followed by one deterministic decreasing closure."""
    front = [(seed, prefix)]
    seen = {key(seed)}
    stats = []
    best = min_row = None
    for level in range(depth+1):
        floor_counts = Counter()
        new_front = []
        for state, word in front:
            diag = diagram(*state)
            assert linking(diag) == source["raw_printed_linking_matrix"]
            rows = tuple(pin_data(diag))
            right = tuple(rows[0][3])
            # Jointly track the complete pin counts, including phases of the cleared dots.
            floor_counts[tuple(tuple(row[3]) for row in rows)] += 1
            assert all(row[3][4] >= 3 and row[3][3] >= 6 for row in rows)
            rank = (right[4], right[3], right[0], rows[4][3][3], len(state[0]), len(word))
            if best is None or rank < best[0]:
                best = rank, word
            if min_row is None or len(state[0]) < min_row[0]:
                min_row = len(state[0]), word
            if level < depth:
                for move_ in legal_moves(*state)[1]:
                    child, suffix = saturate(move(*state, move_))
                    child_key = key(child)
                    if child_key not in seen:
                        seen.add(child_key)
                        new_front.append((child, word + (move_,) + suffix))
        stats.append(dict(III_depth=level, checked=len(front),
                          distinct_generated_in_next_layer=len(new_front),
                          pin_distributions=[[floors, count] for floors, count in sorted(floor_counts.items())]))
        if width is not None:
            new_front.sort(key=lambda item: focus(item[0], objectives))
        front = new_front[:width]
    return dict(depth=depth, beam_width=width, objectives=objectives, levels=stats,
                best_right_with_left_trefoil_tie=printed_word(best[1]),
                fewest_crossings=len(initial[0])//4 if min_row is None else min_row[0]//4,
                fewest_crossing_word=printed_word(() if min_row is None else min_row[1])), best[1]


def focus(state, objectives):
    words = diagram(*state).words

    def distance(word, a, b):
        positions = {label: i for i, (label, _) in enumerate(word)}
        if a not in positions and b not in positions:
            return 0
        if (a in positions) != (b in positions):
            return 1000
        gap = abs(positions[a] - positions[b])
        return min(gap, len(word) - gap) - 1

    distances = [distance(words[2], a, b) + distance(words[component], a, b)
                 for component, a, b in objectives]
    return min(distances), sum(distances), len(state[0])


def source_edges(source):
    entries = {m["name"]: m for m in source["material"]}
    for foot in source["feet"]:
        for index, junction in enumerate(foot["junctions"]):
            entries[f"{foot['foot']}-junction-{index}"] = junction
    for rail, edges in source["rails_from_foot1_to_foot2_including_belt_crossings"].items():
        for i, pair in enumerate(edges):
            entries[f"{rail}-rail-edge-{i}"] = {"edge": pair}
    return {name: tuple(4 * c + slot for c, slot in entry.get("edge", entry.get("edge_from_old_germ", [])))
            for name, entry in entries.items()}


def edge_changes(before, after):
    return sorted((DISPLAY(d), DISPLAY(e)) for d, e in before.items()
                  if d < e and after.get(d) != e)


def certificate(source, initial, word):
    state = initial
    edges = source_edges(source)
    changed = {}
    rows, inverse = [], []
    for index, move_ in enumerate(word, 1):
        twins, arrows = state
        kind, face = move_
        decreases, triangles = legal_moves(*state)
        assert move_ in decreases + triangles
        before = diagram(*state)
        child = move(*state, move_)
        after = diagram(*child)
        assert linking(after) == linking(before)
        corners = {d//4 for d in face}
        assert all(after.signs[c] == sign for c, sign in before.signs.items() if c in after.signs)
        if kind == "III":
            reference = before.triangle(tuple(tuple(DISPLAY(d)) for d in face), -1)
            assert reference.mate == after.mate and reference.signs == after.signs
            for a, b in zip(reference.words, after.words, strict=True):
                assert not a and not b or len(a) == len(b) and a == b[b.index(a[0]):] + b[:b.index(a[0])]
            _, allowed = legal_moves(*child)
            backwards, = (candidate for candidate in allowed if {d//4 for d in candidate[1]} == corners
                          and move(*child, candidate) == state)
            inverse.append(backwards)
        else:
            inverse.append(state)
        for name, edge in edges.items():
            if edge and name not in changed and (
                child[0].get(edge[0]) != edge[1] or any(d // 4 in corners for d in edge)
            ):
                changed[name] = index
        removed = edge_changes(twins, child[0])
        inserted = edge_changes(child[0], twins)
        restored = child[0].copy()
        for a, b in inserted:
            for c, slot in (a, b):
                restored.pop(4*c+slot)
        for (c, s), (d, t) in removed:
            RAW["connect"](restored, 4*c+s, 4*d+t)
        assert restored == twins
        local_arrows = {d: a for d, a in arrows.items() if child[1].get(d) != a}
        restored_arrows = {d: a for d, a in child[1].items() if d in arrows}
        restored_arrows.update(local_arrows)
        assert restored_arrows == arrows
        rows.append(dict(move=printed_word((move_,))[0], crossings=len(after.signs),
                         crossing_signs=[[c, before.signs[c]] for c in sorted(corners)],
                         removed_edges=removed, inserted_edges=inserted,
                         old_changed_arrows=[(DISPLAY(d), a) for d, a in sorted(local_arrows.items())],
                         inverse_III_face=(printed_word((inverse[-1],))[0][1] if kind == "III" else None)))
        state = child
    for step, inv in zip(reversed(rows), reversed(inverse)):
        if step["move"][0] == "III":
            state = move(*state, inv)
        else:
            restored_twins, restored_arrows = (part.copy() for part in state)
            for a, b in step["inserted_edges"]:
                for c, slot in (a, b):
                    restored_twins.pop(4*c+slot)
            for (c, s), (d, t) in step["removed_edges"]:
                RAW["connect"](restored_twins, 4*c+s, 4*d+t)
            for (c, s), arrow in step["old_changed_arrows"]:
                restored_arrows[4*c+s] = arrow
            state = restored_twins, restored_arrows
            assert state == inv
    assert state == initial
    return dict(steps=rows, inverse_restores_all_darts_and_arrows=True,
                touched_at_first_step=changed,
                labelled_edges_outside_support=[name for name, edge in edges.items()
                                               if edge and name not in changed],
                seam_interior_material=[name for name, edge in edges.items() if not edge])


def endpoint(initial, word):
    state = initial
    for step in word:
        state = move(*state, step)
    return diagram(*state)


def main():
    source, initial = start()
    seed, prefix = saturate(initial)
    reports = []
    report, _ = survey(source, initial, seed, prefix, depth=4)
    reports.append(report)
    for objectives in (((4, 43, 62),), ((4, 71, 72),), ((3, 85, 86), (3, 77, 78))):
        report, _ = survey(source, initial, seed, prefix, depth=7, width=80, objectives=objectives)
        reports.append(report)
    replay_word = tuple((kind, tuple(4*c+s for c, s in face)) for kind, face in REDRAW)
    assert prefix == replay_word[:1]
    words = {
        "original": (),
        "decreasing_only": prefix,
        "left_improvement": replay_word[:3],
        "114_crossing_redraw": replay_word,
    }
    representative = {}
    for name, word in words.items():
        diag = endpoint(initial, word)
        representative[name] = dict(
            movie=certificate(source, initial, word), crossings=len(diag.signs),
            rechecked_linking_matrix=linking(diag),
            graph_families=[cert_graph(diag, row) for row in pin_data(diag)],
        )
    print(json.dumps(dict(task="E100", baseline="726be8d", raw_input_sha256=INPUT_HASH,
                          component_order=COMPONENTS, priority_components=("m", "gamma_u", "U0"),
                          cases=representative, finite_survey=reports),
                     indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
