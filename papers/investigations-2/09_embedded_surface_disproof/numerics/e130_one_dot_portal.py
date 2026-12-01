"""Signed full-chart slide over a reversed upper parallel through one U0 portal."""
from collections import Counter
from fractions import Fraction
from hashlib import sha256
from pathlib import Path
import json
import runpy


HERE = Path(__file__).resolve().parent
E126 = runpy.run_path(str(HERE / "e126_framed_slide.py"))
SOURCE = E126["SOURCE"]
SOURCE_HASH = "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd"
Diagram, rotate = (E126["read"][name] for name in ("Diagram", "rotate"))
LIMIT = 13  # First route and at most twelve subsequent routes.


def routes(diagram):
    faces = diagram.faces(-1)
    indices = {dart: i for i, face in enumerate(faces) for dart in face}
    owners = diagram.slots()
    entries = diagram.inwards()
    for number, first in enumerate(faces):
        for first_foot in first:
            if owners[first_foot] != 3:
                continue
            for portal in first:
                if owners[portal] != 0:
                    continue
                target = indices[diagram.mate[portal]]
                if target == number:
                    continue
                second = faces[target]
                for second_foot in second:
                    if (owners[second_foot] == 4
                            and (first_foot in entries) != (second_foot in entries)):
                        yield first, second, first_foot, portal, second_foot


def chart_record(diagram):
    labels = sorted(diagram.signs)
    edges = sorted((a, b) for a, b in diagram.mate.items() if a < b)
    edge_numbers = {d: i for i, edge in enumerate(edges) for d in edge}
    return dict(crossing_labels=labels, crossing_signs=[diagram.signs[c] for c in labels],
                pd=[[edge_numbers[c, slot] for slot in range(4)] for c in labels],
                component_entries_by_live_slot=diagram.words)


def linking_and_writhe(diagram):
    owners = diagram.slots()
    linking = [[0] * 6 for _ in range(6)]
    writhe = [0] * 6
    for c, sign in diagram.signs.items():
        a, b = owners[c, 0], owners[c, 1]
        if a == b:
            writhe[a] += sign
        else:
            linking[a][b] += sign
            linking[b][a] += sign
    assert all(s % 2 == 0 for row in linking for s in row)
    return [[s // 2 for s in row] for row in linking], writhe


def avoid_mark(data, diagram, dart):
    mate = diagram.mate[dart]
    blocked = set()
    rows = data["material"] + [point for foot in data["feet"] for point in foot["junctions"]]
    for mark in rows:
        edge = tuple(map(tuple, mark.get("edge", mark.get("edge_from_old_germ", []))))
        if edge == (dart, mate):
            blocked.add(Fraction(*mark.get("fraction_from_first_dart", mark.get("fraction"))))
        elif edge == (mate, dart):
            blocked.add(1 - Fraction(*mark.get("fraction_from_first_dart", mark.get("fraction"))))
    for t in (Fraction(1, 2), Fraction(1, 3), Fraction(2, 3), Fraction(1, 4)):
        if t not in blocked:
            return [t.numerator, t.denominator]
    raise AssertionError("no regular foot")


def add_upper_parallel(diagram, right):
    """As γu has no self crossings, displace its line towards one radial dart."""
    upper = diagram.words[4]
    assert len({c for c, _ in upper}) == len(upper)
    fresh = dict(zip((c for c, _ in upper), range(max(diagram.signs) + 1,
                                                    max(diagram.signs) + 1 + len(upper))))
    entries = diagram.inwards()
    insert = {}
    displacement = -1 if right else 1
    for d in upper:
        # d is incoming and the projected tangent is the negative radial vector.
        side = rotate(d, -displacement)
        partner = side if side in entries else rotate(side, 2)
        insert[partner] = (fresh[d[0]], partner[1]), partner == side
    words = []
    for word in diagram.words:
        lifted = []
        for d in word:
            if d not in insert:
                lifted.append(d)
            else:
                copy, before = insert[d]
                lifted.extend((copy, d) if before else (d, copy))
        words.append(tuple(lifted))
    parallel = tuple((fresh[c], slot) for c, slot in upper)
    signs = dict(diagram.signs)
    signs.update({fresh[c]: signs[c] for c, _ in upper})
    first = diagram.rebuild(words + [parallel], signs)
    assert len(first.faces(-1)) == len(signs) + 2
    return first, fresh, insert


def retain(chart, indices):
    words = [chart.words[i] for i in indices]
    counts = Counter(c for word in words for c, _ in word)
    kept = {c: sign for c, sign in chart.signs.items() if counts[c] == 2}
    return chart.rebuild([tuple(d for d in word if d[0] in kept) for word in words], kept)


def literal_meridian_control(full, quartet, data):
    """Put a positive Hopf meridian on its base's target arc."""
    algebra = E126["K"]
    names = ["U0", "U1", "U2", "slide"]
    ordered_quartet = {**data, "ordered_components": names,
                       "chart_in_raw_slots_and_inherited_printed_arrows": chart_record(quartet)}
    retained = retain(full, (0, 1, 3))
    base, _ = algebra["presentation"](ordered_quartet, ["U0", "U1", "slide"])
    root = min(arc for arc, owner in base.items() if owner == "slide")
    assert root >= 0
    m = retained.words[2]
    before, = (d for d in m if d[0] == root and d[1] % 2 == 0)
    # Two crossings of opposite height order and equal positive sign.
    a, b = max(full.signs) + 1, max(full.signs) + 2
    tail = rotate_to(m, before)
    h = ((a, 2), (b, 3))
    new_m = tail[:1] + ((a, 1), (b, 0)) + tail[1:]
    control = retained.rebuild([*retained.words[:2], h, new_m],
                               {**retained.signs, a: 1, b: 1})
    assert len(control.faces(-1)) == len(control.signs) + 2
    checked = retain(control, (0, 1, 3))
    assert checked.mate == retained.mate and checked.signs == retained.signs
    control_chart = {**data, "ordered_components": names,
                     "chart_in_raw_slots_and_inherited_printed_arrows": chart_record(control)}
    prime = 3
    character = dict.fromkeys(names, 2)
    presentation = algebra["presentation"](control_chart, names)
    dimension = algebra["twisted_dimension"](presentation, character, prime)
    result = dict(target_meridian=root, new_crossings=(a, b), dimensions=dimension,
                  generators=len(presentation[0]), crossing_count=len(control.signs),
                  exact_erasure_recovers_base=True, incoming_visits=(h, ((a, 1), (b, 0))))
    return result, control


def rotate_to(word, visit):
    index = word.index(visit)
    return word[index:] + word[:index]


def insert_portal(original, parallel, insert, portal, outbound_near_first):
    u0 = parallel.words[0]
    dot_along_portal = portal not in original.inwards()
    dot_arrival = original.mate[portal] if dot_along_portal else portal
    u0 = rotate_to(u0, interval_arrival(dot_arrival, insert))
    base = max(parallel.signs) + 1
    labels = (base, base + 1)
    outbound, returning = labels if outbound_near_first else labels[::-1]
    order = labels if dot_along_portal else labels[::-1]
    u0slot = 1 if dot_along_portal else 3
    dot_visits = tuple((c, u0slot) for c in order)
    return dot_visits + u0, (outbound, 0), (returning, 2)


def interval_arrival(original, insert):
    clone, comes_before = insert.get(original, (None, False))
    return clone if comes_before else original


def slide(data, original, route):
    m_face, g_face, m_port, portal, g_port = route
    assert portal in m_face and original.mate[portal] in g_face
    right = g_port in original.words[4]
    parallel, labels, insert = add_upper_parallel(original, right)
    m_arrival = E126["enter_in_printed_order"](original.words[3], m_port, original.mate)
    g_arrival = E126["enter_in_printed_order"](original.words[4], g_port, original.mate)
    m = rotate_to(parallel.words[3], interval_arrival(m_arrival, insert))
    opposite = tuple(rotate(d, 2) for d in reversed(parallel.words[6]))
    g_departure = original.mate[g_arrival]
    g = rotate_to(opposite, (labels[g_departure[0]], g_departure[1]))
    u0, outbound, returning = insert_portal(original, parallel, insert, portal, m_port in original.words[3])
    words = list(parallel.words[:6])
    words[0] = u0
    words[3] = m + (outbound,) + g + (returning,)
    names = ["U0", "U1", "U2", "slide", "gamma_u", "gamma_l"]
    entries = {d for word in words for d in word}
    signs = {label: 1 if ((label, 0) in entries) != ((label, 1) in entries) else -1
             for label in {*parallel.signs, outbound[0], returning[0]}}
    full = Diagram.from_edges([(rotate(a, 2), b) for word in words
                               for a, b in zip(word, word[1:] + word[:1])], signs, words)
    assert len(full.signs) == 156 and len(full.faces(-1)) == 158
    assert signs[outbound[0]] == -signs[returning[0]]
    owners = full.slots()
    for c, _ in (outbound, returning):
        assert owners[c, 1] == 0 and owners[c, 0] == 3
    linking, writhe = linking_and_writhe(full)
    old_linking = data["raw_printed_linking_matrix"]
    expected = [row[:] for row in old_linking]
    for i in (0, 1, 2, 4, 5):
        expected[3][i] = expected[i][3] = old_linking[3][i] - old_linking[4][i]
    assert linking == expected and writhe == data["raw_printed_self_writhes"]
    raw = chart_record(full)
    assert Diagram.read(raw) == full
    for new, old in zip(full.words, original.words, strict=True):
        restored = tuple(d for d in new if d[0] in original.signs)
        assert rotate_to(restored, old[0]) == old
    assert all(full.signs[c] == sign for c, sign in original.signs.items())
    assert all(full.signs[copy] == -original.signs[c] for c, copy in labels.items())
    quartet = retain(full, (0, 1, 2, 3))
    comparison = E126["K"]["compare"]({**data, "ordered_components": names,
                    "chart_in_raw_slots_and_inherited_printed_arrows": raw}, "U2", "slide")
    literal, control = literal_meridian_control(full, quartet, data)
    assert comparison["prime"] == 3 and comparison["values"] == (2, 2, 2, 2)
    assert comparison["dimensions"][1] == literal["dimensions"]
    assert comparison["generators"][1] + 1 == literal["generators"]
    assert len(quartet.faces(-1)) == len(quartet.signs) + 2
    changed = {}
    for mark in data["material"]:
        edge = tuple(map(tuple, mark.get("edge", mark.get("edge_from_old_germ", []))))
        if edge and full.mate.get(edge[0]) != edge[1]:
            changed[mark["name"]] = edge
    for foot in data["feet"]:
        for index, mark in enumerate(foot["junctions"]):
            a, b = map(tuple, mark["edge_from_old_germ"])
            if full.mate.get(a) != b:
                changed[foot["foot"] + "-junction-" + str(index)] = (a, b)
    return dict(ports=(m_port, portal, g_port), faces=(m_face, g_face),
                directed_portal_edge=(portal, original.mate[portal]),
                center_parameters=[avoid_mark(data, original, d) for d in (m_port, portal, g_port)],
                parallel_side_to_printed_upper=("right" if right else "left"),
                portal_crossings=dict(outbound=outbound, returning=returning,
                                      signs=[signs[outbound[0]], signs[returning[0]]]),
                writhe=writhe, linking=linking, comparison=comparison, literal_control=literal,
                source_material_edges_changed_in_projection=changed,
                full_chart_sha256=sha256(json.dumps(raw, separators=(",", ":")).encode()).hexdigest(),
                exact_old_crossings_recovered_on_unbanding_and_erasure=True), (full, quartet, control)


def run():
    raw = SOURCE.read_bytes()
    assert sha256(raw).hexdigest() == SOURCE_HASH
    data = json.loads(raw)
    original = Diagram.read(data["chart_in_raw_slots_and_inherited_printed_arrows"])
    candidates = list(routes(original))
    ledger = []
    for route in candidates[:LIMIT]:
        row, diagrams = slide(data, original, route)
        if not ledger:
            first = {name: chart_record(d) for name, d in
                     zip(("full_slide", "retained_quartet", "literal_meridian_control"), diagrams)}
        ledger.append(row)
    return dict(task="E130", date="2026-12-01", baseline="726be8d",
                actual_model_and_effort="unavailable", assistance="OpenAI Codex",
                source_sha256=SOURCE_HASH,
                total_compatible_oriented_routes=len(candidates), tested=len(ledger),
                component_order=["U0", "U1", "U2", "slide", "gamma_u", "gamma_l"],
                first_charts=first, trials=ledger)


if __name__ == "__main__":
    print(json.dumps(run(), indent=2))
