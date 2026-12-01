"""Reconstruct the surviving lower slide, its pair reduction and graph diagnostics."""
from collections import Counter
from hashlib import sha256
from itertools import pairwise, product
from math import comb
import json
from pathlib import Path
import runpy

import networkx as nx


HERE = Path(__file__).resolve().parent
E130 = runpy.run_path(str(HERE / "e130_one_dot_portal.py"))
E133 = runpy.run_path(str(HERE / "e133_all_face_pairs.py"))
E106 = runpy.run_path(str(HERE / "e106_joint_redraw/replay.py"))
Diagram, rotate = E130["Diagram"], E130["rotate"]
SOURCE = E130["SOURCE"]
SOURCE_HASH = E130["SOURCE_HASH"]
M_FOOT, LOWER_FOOT = (51, 1), (140, 2)
NAMES = ("U0", "R", "U1", "slide", "gamma_u", "gamma_l")
PAIR_WORD = (
    ((91, 1), (93, 0)), ((92, 3), (94, 2)), ((63, 2), (64, 3)),
    ((95, 2), (96, 3)), ((65, 2), (66, 3)), ((101, 2), (102, 3)),
    ((107, 2), (108, 3)), ((117, 2), (118, 3)), ((55, 1), (140, 2)),
    ((115, 2), (116, 3)), ((111, 2), (112, 3)), ((99, 2), (100, 3)),
    ((123, 0), (125, 3)), ((131, 0), (133, 3)),
)
QUARTET_WORD = (
    ((3, 3), (73, 0)), ((20, 0), (76, 1)), ((91, 1), (93, 0)), ((95, 2), (96, 3)),
    ("detour", 0, ((38, 1), (31, 3), (30, 1), (27, 3), (124, 3), (126, 3), (132, 3), (134, 3), (136, 3)),
                  ((59, 0), (78, 0), (92, 2), (36, 2))),
    ("detour", 1, ((110, 1), (114, 1), (120, 1), (119, 3), (113, 3), (109, 3)), ((117, 2), (55, 1))),
    ("detour", 1, ((60, 1), (59, 3), (35, 1), (45, 3), (46, 1), (33, 3), (47, 3), (34, 3), (48, 1), (12, 1)),
                  ((78, 1), (143, 1), (4, 1), (55, 0), (56, 2), (100, 0))),
    ((29, 0), (37, 2), (66, 3)), ((37, 2), (142, 3)), ((65, 2), (66, 3)),
    ("detour", 0, ((58, 2), (57, 2), (29, 0), (149, 0)), ((144, 2), (143, 2))),
    ((63, 3), (94, 0)), ((64, 3), (92, 0)), ((70, 3), (137, 0), (140, 2)),
    ((70, 3), (138, 2)), ((51, 0), (137, 0), (141, 1)), ((51, 0), (139, 1)),
    ((86, 1), (117, 2), (146, 1)), ((117, 2), (118, 3)),
    ((85, 1), (115, 2), (146, 1)), ((115, 2), (116, 3)),
    ((77, 1), (111, 2), (146, 1)), ((111, 2), (112, 3)),
    ("detour", 1, ((148, 3), (150, 3), (151, 3), (152, 1), (153, 1)),
                  ((82, 1), (133, 1), (146, 3), (146, 2))),
    ("detour", 0, ((143, 1), (144, 1), (145, 3), (137, 3), (87, 1), (89, 1), (6, 3), (4, 3), (90, 3), (88, 3)),
                  ((55, 0), (56, 2))),
)


def trim(diagram, keep, rename=None):
    rename = rename or {}
    visits = tuple(w if i in keep else () for i, w in enumerate(diagram.words))
    counts = Counter(c for word in visits for c, _ in word)
    signs = {rename.get(c, c): s for c, s in diagram.signs.items() if counts[c] == 2}
    words = [tuple((rename.get(c, c), slot) for c, slot in word if counts[c] == 2)
             for word in visits]
    return diagram.rebuild(words, signs)


def full_slide(data, original):
    face, = (face for face in original.faces(-1) if M_FOOT in face and LOWER_FOOT in face)
    assert M_FOOT not in original.inwards() and LOWER_FOOT not in original.inwards()
    swapped = original.rebuild((*original.words[:4], original.words[5], original.words[4]))
    spread, labels, insert = E130["add_upper_parallel"](swapped, False)
    a, b = original.mate[M_FOOT], original.mate[LOWER_FOOT]
    first = E130["rotate_to"](spread.words[3], E130["interval_arrival"](a, insert))
    copy = E130["rotate_to"](spread.words[6], (labels[b[0]], b[1]))
    moved = original.rebuild((*spread.words[:3], first + copy, spread.words[5], spread.words[4]), spread.signs)
    assert len(moved.signs) == 132 and len(moved.faces(-1)) == 134
    link, writhe = E130["linking_and_writhe"](moved)
    expected = [row[:] for row in data["raw_printed_linking_matrix"]]
    for i in (0, 1, 2, 4, 5):
        expected[3][i] = expected[i][3] = expected[3][i] + expected[5][i]
    assert link == expected and writhe == data["raw_printed_self_writhes"]
    assert [link[3][i] for i in range(3)] == [0, 1, 0]
    for now, old in zip(moved.words, original.words, strict=True):
        restored = tuple(d for d in now if d[0] in original.signs)
        assert E130["rotate_to"](restored, old[0]) == old
    reduced = trim(moved, (0, 1, 2, 3), {new: old for old, new in labels.items()})
    cmp, signed = E133["quartet"](data, original, 3, 5, M_FOOT, LOWER_FOOT, 1)
    assert signed == [0, 1, 0]
    subtree = cmp["chart_in_raw_slots_and_inherited_printed_arrows"]
    assert {c: s for c, s in zip(subtree["crossing_labels"], subtree["crossing_signs"])} == reduced.signs
    assert all(E130["rotate_to"](w, tuple(v[0])) == tuple(map(tuple, v))
               for w, v in zip(reduced.words[:4], subtree["component_entries_by_live_slot"], strict=True))
    reduced = reduced.rebuild((reduced.words[0], reduced.words[2], reduced.words[1],
                               reduced.words[3], (), ()))
    meta = dict(face=face, first_foot=(M_FOOT, a), lower_foot=(LOWER_FOOT, b),
                center_parameters=[E130["avoid_mark"](data, original, d) for d in (M_FOOT, LOWER_FOOT)],
                parallel_slots=labels, source_framings=data["framed_attaching_curves"],
                linking=link, framing=3, old_cycles_recovered_after_unbanding=True,
                graph_matches_E133_signed_quartet=True)
    return meta, moved, reduced


def certify_movie(start, word):
    row, diagram = [], start
    for op in word:
        if op[0] == "detour":
            _, slot, interval, route = op
            diagram, move = E106["detour"](diagram, slot, interval, route)
            kind = "detour"
        else:
            diagram, move = E106["reidemeister"](diagram, op)
            kind = {2: "II", 3: "III"}[len(op)]
        assert len(diagram.faces(-1)) == len(diagram.signs) + 2
        row.append(dict(kind=kind, move=move, crossings=len(diagram.signs)))
    return diagram, row


def cert_graph(diagram, side):
    sides, sizes = E106["cut_sides"](diagram)
    rim = {c for c, _ in diagram.words[2]}
    edges = [(i, a, b) for i, w in enumerate(diagram.words) if i != 2
             for a, b in pairwise(w + w[:1]) if sides[rotate(a, 2)] == side]
    used = {d for _, a, b in edges for d in (a, b)}
    by_label = {}
    for d in sorted(used):
        by_label.setdefault(d[0], []).append(d)
    rigid = len(edges) + 1
    graph = nx.DiGraph()
    graph.add_nodes_from(("hi", "lo"))

    def add(a, b, weight):
        graph.add_edge(a, b, capacity=graph.get_edge_data(a, b, {}).get("capacity", 0) + weight)

    for i, a, b in edges:
        weight = 1 if i == 3 else rigid
        add(a, b, weight)
        add(b, a, weight)
    for label, nodes in by_label.items():
        if label in rim:
            d, = nodes
            add("hi", d, rigid) if d[1] % 2 else add(d, "lo", rigid)
        else:
            a, b = sorted(nodes, key=lambda d: d[1] % 2)
            add(a, b, rigid)
    residual = nx.algorithms.flow.edmonds_karp(graph, "hi", "lo")
    cut = residual.graph["flow_value"]
    if cut >= rigid:
        rigidity = nx.DiGraph((a, b) for a, b, data in graph.edges(data=True)
                               if data["capacity"] >= rigid)
        return dict(side=side, feasible=False, incompatible_pins=nx.shortest_path(rigidity, "hi", "lo"))
    hi = {"hi"}
    new = ["hi"]
    while new:
        a = new.pop()
        for b, data in residual[a].items():
            if b not in hi and data["flow"] < data["capacity"]:
                hi.add(b)
                new.append(b)
    assert "lo" not in hi
    flow = []
    balance = Counter()
    for a, b, data in graph.edges(data=True):
        n = max(residual[a][b]["flow"], 0)
        assert n <= data["capacity"]
        balance[a] -= n
        balance[b] += n
        if n:
            flow.append((a, b, n))
    assert balance == Counter({"hi": -cut, "lo": cut})
    heights = {}
    for label, nodes in by_label.items():
        if label in rim:
            d, = nodes
            heights[d] = 1 if d[1] % 2 else -1
        else:
            a, b = sorted(nodes, key=lambda d: d[1] % 2)
            heights[a], heights[b] = {
                (False, False): (-2, -1), (False, True): (-1, 1), (True, True): (1, 2),
            }[a in hi, b in hi]
    hits = []
    for i, a, b in edges:
        if (a in hi) != (b in hi):
            assert i == 3
            sign = (1 if side == "left" else -1) * (1 if b in hi else -1)
            hits.append((NAMES[i], rotate(a, 2), b, sign))
    assert len(hits) == cut and sum(row[-1] for row in hits) == 1
    return dict(side=side, feasible=True, faces=sizes, slide_hits=cut, hits=hits,
                height_levels=sorted(heights.items()), integral_flow=flow)


def a_bracket(diagram):
    """Exact bracket state sum with A resolving adjacent pairs 01 and 23."""
    labels = sorted(diagram.signs)
    result = Counter()
    for state in product((0, 1), repeat=len(labels)):
        parent = dict(zip(diagram.mate, diagram.mate))

        def root(d):
            while parent[d] != d:
                d = parent[d]
            return d

        for d, e in diagram.mate.items():
            parent[root(d)] = root(e)
        for label, kind in zip(labels, state, strict=True):
            for k in (0, 2):
                d, e = (label, (k + kind) % 4), (label, (k + kind + 1) % 4)
                parent[root(d)] = root(e)
        extra_loops = len({root(d) for d in parent}) - 1
        a_power = len(labels) - 2 * sum(state)
        for i in range(extra_loops+1):
            result[a_power + 2*extra_loops - 4*i] += (-1)**extra_loops * comb(extra_loops, i)
    support = sorted((degree, coefficient) for degree, coefficient in result.items() if coefficient)
    bound = support[0][0], support[-1][0]
    span = bound[1] - bound[0]
    assert span % 4 == 0
    return dict(A_terms=support, A_bounds=bound, A_span=span, t_breadth=span//4,
                states=2**len(labels), writhe=sum(diagram.signs.values()))


def pair_meridian_control(pair):
    core = trim(pair, (1,))
    h = core.words[1]
    a, b = max(pair.signs)+1, max(pair.signs)+2
    control = core.rebuild((((a, 2), (b, 3)), h[:1] + ((a, 1), (b, 0)) + h[1:]),
                           {**core.signs, a: 1, b: 1})
    assert len(control.signs) == 5 and len(control.faces(-1)) == 7
    assert trim(control, (1,)) == core
    return control


def main():
    original_bytes = SOURCE.read_bytes()
    assert sha256(original_bytes).hexdigest() == SOURCE_HASH
    data = json.loads(original_bytes)
    original = Diagram.read(data["chart_in_raw_slots_and_inherited_printed_arrows"])
    slide, moved, quartet = full_slide(data, original)
    pair = trim(quartet, (2, 3))
    pair_end, pair_movie = certify_movie(pair, PAIR_WORD)
    quad_end, quad_movie = certify_movie(quartet, QUARTET_WORD)
    assert (len(pair.signs), len(pair_end.signs)) == (37, 9)
    assert (len(quartet.signs), len(quad_end.signs)) == (102, 52)
    self_visits = [d for d in pair_end.words[3] if d[0] in (10, 16, 21)]
    assert [d[1] % 2 for d in self_visits] == [0, 1, 0, 1, 0, 1]
    assert all(pair_end.signs[i] == 1 for i in (10, 16, 21))
    pair_graphs = [cert_graph(pair_end, side) for side in ("right", "left")]
    quad_graphs = [cert_graph(quad_end, side) for side in ("right", "left")]
    assert [g.get("slide_hits") for g in pair_graphs] == [3, 3]
    assert quad_graphs[0]["slide_hits"] == 5
    chart = E130["chart_record"]
    actual_pair = pair_end.rebuild(pair_end.words[2:4])
    control = pair_meridian_control(actual_pair)
    spans = dict(actual=a_bracket(actual_pair), positive_meridian_control=a_bracket(control))
    assert (spans["actual"]["A_span"], spans["positive_meridian_control"]["A_span"]) == (28, 20)
    print(json.dumps(dict(
        task="E135", date="2026-12-01", baseline="726be8d", assistance="OpenAI Codex",
        actual_model_and_effort="unavailable", source_sha256=SOURCE_HASH,
        full_slide=slide, full_chart=chart(moved), component_order_of_raw_full_chart=[
            "U0", "U1", "R", "slide", "gamma_u", "gamma_l"], movie_component_order=NAMES,
        pair=dict(initial=chart(pair.rebuild(pair.words[2:4])), endpoint=chart(actual_pair),
                  positive_meridian_control=chart(control), bracket_spans=spans,
                  component_order=["U1", "slide"], movie=pair_movie,
                  graphs=pair_graphs, isolated_slide_trefoil_word=self_visits),
        quartet=dict(initial=chart(quartet), endpoint=chart(quad_end), movie=quad_movie,
                     initial_graphs=[cert_graph(quartet, side) for side in ("right", "left")],
                     endpoint_graphs=quad_graphs)),
                     indent=2))


if __name__ == "__main__":
    main()
