"""E51: reconstruct the changed R access and its signed, relative material."""

from collections import defaultdict
from fractions import Fraction
from itertools import pairwise
import json

from integer_r_geometry import (
    CASES, GATE, R_PIN, canonical_chart, check_actions, cut_gate, inverse, material_check,
    multiply, outside, stack,
)
from physical_material import (
    HERE, PARALLEL, STATIONARY, canonical_digest, case_checks, contacts_from,
    marked_reference, station_geometry, transport, width_certificate,
)
from outgoing_chart import Station
from outgoing_material import edge, interval
from projected_material import dotted_word, old_body_visits, protected_edges, sewing
from three_dots import presentation, read_chart
from e111_joint_replay import check_chart, pin, remove, rotate, words_from
from e132_portal_replay import signs_of
from physical_determinants import digest, face_data, validate_chart


FREEZE = "b07620766095e6ec3b0af1fb19659fc0968b74f100b2dbf22c3fafe309aa8404"
M_EDGE = ((112, 1), (146, 1))
RESTORED = (1518, 1519, 1520, 1521)
LOWERED = (1522, 1523, 1524, 1525)


def high_chords(station):
    """Recover the ordered internal visits from the rational face drawings."""
    walks = words_from(station["walks"])
    hits, termini = defaultdict(list), defaultdict(list)
    for face in station["projection_faces"]:
        points = {}
        for dart, value in zip(face["boundary_slots"], face["parabola_parameters"], strict=True):
            u = Fraction(*value)
            points[tuple(dart)] = (u, u * u)
        chords = [(step, lane, tuple(start), tuple(end), kind)
                  for step, lane, start, end, kind in face["chords"]]
        for step, lane, _, end, _ in chords:
            if lane >= 0:
                termini[lane].append((step, end[0]))
        for (step, lane, t), (later, other, u), handedness in Station.face_crossings(chords, points):
            hits[step, lane].append((t, (step, lane, later, other), 0))
            hits[later, other].append((u, (step, lane, later, other), handedness % 4))

    crossing_labels = {}
    terminal_labels = {label for lane in termini.values() for _, label in lane}
    for lane, visits in enumerate(walks):
        start = 0
        for step, label in sorted(termini[lane]):
            stop = next(i for i in range(start, len(visits)) if visits[i][0] == label)
            for (_, key, slot), dart in zip(sorted(hits[step, lane]), visits[start:stop], strict=True):
                assert dart[1] == slot and dart[0] not in terminal_labels
                assert crossing_labels.setdefault(key, dart[0]) == dart[0]
            start = stop + 1
        assert start == len(visits)
    assert len(set(crossing_labels.values())) == len(crossing_labels)
    return sorted(crossing_labels.values())


def stations(record, old, outgoing, protected):
    case = record["cases"]["control"]
    common = tuple(tuple(rotate(d, -1) if d[0] in case["switches"] else d for d in word)
                   for word in words_from(case["full_chart"]["component_entries_by_live_slot"]))
    checked, inner_crossings = [], []
    parent, end = old, max(signs_of(old))
    for index, (station, reference) in enumerate(zip(record["stations"], outgoing["stations"], strict=True)):
        end += station["station_crossings"]
        child = remove(common, {c for c in signs_of(common) if c > end})
        assert remove(child, signs_of(child).keys() - signs_of(parent).keys()) == parent
        assert station["source_order_along_forward"] == index + 1
        assert station["source_darts"] == reference["source_darts"]
        assert station["cap_letter"] == reference["cap_letter"]
        assert station["whisker"] == reference["whisker"] + ([4] if index else [])
        assert [item["letter"] for item in station["gate_paths"]] == [*station["whisker"], station["cap_letter"]]
        assert station["gate_paths"][-1]["gate_box"] == reference["gate_paths"][-1]["gate_box"]
        checked.append(station_geometry(station, parent, child, contacts_from(record), protected))
        geometric_crossings = high_chords(station)
        assert len(geometric_crossings) == checked[-1]["encounters"]
        inner_crossings.append(geometric_crossings)
        parent = child
    assert parent == common
    return common, checked, inner_crossings


def footprints(record, previous, checked, old, marked):
    trefoil = old_body_visits(old, marked)["m"]
    m_edges = {(rotate(a, 2), b) for a, b in pairwise(trefoil)}
    assert M_EDGE in m_edges
    assert frozenset(M_EDGE) not in protected_edges(marked)
    shifted = [width_certificate(checked, set(labels), "R", m_edges)[0]
               for labels in (RESTORED, LOWERED)]
    subdivisions, = [row for row in record["edge_subdivisions"] if edge(row["old_edge"]) == M_EDGE]
    arrivals = [(Fraction(*hi), tuple(dart)) for _, hi, (_, dart) in subdivisions["segments"][:-1]]
    assert [d[0] for _, d in arrivals] == [153, 152, 151, 150, 1521, 1520, 1519, 1518, *LOWERED]
    assert [x for x, _ in arrivals] == [*(Fraction(i, 5) for i in range(1, 5)),
                                        *(Fraction(i, 45) for i in range(37, 45))]
    for forecast, labels, group in zip(shifted, (RESTORED, LOWERED), (arrivals[4:8], arrivals[8:]), strict=True):
        assert forecast["edge"] == M_EDGE and forecast["labels"] == labels
        archive = previous if labels == RESTORED else record
        box, = archive["old_m_boxes"]
        assert box["raw_body"] == "m" and box["whisker_letter"] == 1
        assert box["portal"] == (1 if labels == RESTORED else 2)
        path = record["stations"][1]["gate_paths"][0]["portal_darts"]
        assert path[box["portal"] - 1] == box["parent_face_dart"]
        assert [(Fraction(*t), tuple(d)) for t, d in
                zip(box["original_parameters"], box["directed_old_visits"], strict=True)] == group
        assert tuple(Fraction(x) for x in forecast["interval"]) == (group[0][0], group[-1][0])
    earlier, = [row for row in checked[0]["footprints"] if row[0] == M_EDGE]
    assert earlier[1:3] == (Fraction(1, 5), Fraction(4, 5))
    (a, b), (c, d) = [tuple(Fraction(i, 180) for i in pair) for pair in record["support_intervals_over_180"]]
    assert earlier[2] < a < arrivals[4][0] < arrivals[7][0] < b < c < arrivals[8][0] < arrivals[-1][0] < d < 1
    assert edge(record["parallel"]) == PARALLEL and edge(record["stationary"]) == STATIONARY
    return dict(old_edge=M_EDGE, arrivals=[(str(t), dart) for t, dart in arrivals],
                earlier_interval=list(map(str, earlier[1:3])), quartets=shifted,
                support_intervals=[[str(a), str(b)], [str(c), str(d)]])


def read_basis(case, record, stage):
    """Read the positive over meridian at each lifted passage from the full arcs."""
    words, signs = read_chart(case["full_chart"])
    mates, _ = check_chart(words, signs)
    full = presentation(words, signs, tuple(range(6)))
    relations = {row[0]: row for row in full["relations"]}

    def rail_transport(piece, parent_labels, targets=()):
        transport_rows, approach = [], {}
        current = start = full["outgoing"][piece[0]]
        steps = interval(mates, piece, parent_labels)
        for _, visit in steps[:-1]:
            label, slot = visit
            if label in targets and slot % 2 == 0:
                approach[label] = dict(letters=len(transport_rows), incoming_meridian=current)
            if slot % 2 == 0:
                out, incoming, over, sign = relations[label]
                assert incoming == current and full["owners"][current] == 3
                transport_rows.append((label, over, sign))
                current = out
            assert current == full["outgoing"][rotate(visit, 2)]
        assert current == full["outgoing"][steps[-1][0]]
        return dict(ends=piece, start_meridian=start, end_meridian=current,
                    positive_meridian_conjugator=[[over, sign] for _, over, sign in transport_rows],
                    undercrossings=[label for label, _, _ in transport_rows], target_approaches=approach)

    arc_marks = []
    for slots in (tuple(range(6)), (1, 2, 3), (2, 3)):
        group = presentation(words, signs, slots)
        marks = []
        for slot, visit in zip((1, 3), map(tuple, record["based_after"]), strict=True):
            if slot in slots:
                end = rotate(visit, 2)
                generator = group["outgoing"][end]
                assert group["owners"][generator] == slot
                assert generator == visit[0]
                marks.append(dict(under_visit=visit, outgoing_edge=(end, mates[end]), generator=generator))
        arc_marks.append(dict(slots=slots, marks=marks))

    switches = set(case["switches"])
    for geometry, low_visits in zip(stage, case["outward_low_visits"], strict=True):
        # Verify independently that all the low parent events follow the
        # physical forward rail in their marked order, including its cap return.
        rail = tuple(transport(d, switches) for d in geometry["rails"][0])
        low_darts = [next(d for d in rail if d[0] == label and d[1] % 2 == 0)
                     for label, _, _ in low_visits]
        indices = [rail.index(d) for d in low_darts]
        assert indices == sorted(set(indices))
        assert all(relations[label][3] == sign for label, sign, _ in low_visits)

    low_rows = [[dict(crossing=label, sign=sign, over_meridian=relations[label][2],
                      incoming_under_meridian=relations[label][1], outgoing_under_meridian=label,
                      old_edge=source[0], parameter=source[1], parent_departure=source[2])
                 for label, sign, source in visits] for visits in case["outward_low_visits"]]
    actual_signs = tuple(signs[c] for c in RESTORED + LOWERED)
    assert actual_signs == (1, -1, 1, -1) * 2
    assert [entry["crossing"] for entry in low_rows[1] if entry["old_edge"] == [list(d) for d in M_EDGE]] == [1525]
    actual_rails = []
    parent_end = max(signs) - sum(s["station_crossings"] for s in record["stations"])
    for station in record["stations"]:
        parent = {label for label in signs if label <= parent_end}
        source = tuple(map(tuple, station["source_darts"]))
        actual_rails.append([rail_transport(pair, parent, (1525,)) for pair in (source[:2], source[2:])])
        parent_end += station["station_crossings"]
    parent = {label for label in signs if label < 150}
    m_arc = rail_transport(M_EDGE, parent)
    assert m_arc["undercrossings"][-4:] == list(reversed(RESTORED)) and m_arc["end_meridian"] == 1518
    mark = tuple(record["based_after"][1])
    based_k = rail_transport((rotate(mark, 2), mark), set(), {*RESTORED, *LOWERED, 490, 1849, 1817, 1821})
    assert based_k["start_meridian"] == 10
    assert based_k["target_approaches"][1525]["incoming_meridian"] == 1193
    assert actual_rails[1][0]["target_approaches"][1525] == dict(letters=0, incoming_meridian=1193)
    return dict(meridian_marks=arc_marks, low_parent_visits=low_rows,
                both_quartets=[relations[c] for c in RESTORED + LOWERED],
                intact_rail_transport=actual_rails, old_m_edge_transport=m_arc, based_K_transport=based_k)


def main():
    record = pin(HERE / "second_r_freeze.json", FREEZE)
    previous = pin(HERE / "physical_R_freeze.json", R_PIN)
    outgoing, originals, _, inherited = marked_reference()
    positive, = [t["full_chart"] for t in originals["e142_trefoil_gate"]["turns"] if t["core_turn"] == 1]
    old, _ = read_chart(positive)
    marked = originals["e144_marked_gate"]
    assert record["R39_file_sha256"] == R_PIN
    for key in ("stations", "edge_subdivisions", "parallel", "stationary", "common_geometry_sha256",
                "components", "feet", "framings", "based_after"):
        assert record[key] == previous[key]
    assert canonical_digest(record["stations"]) == record["common_geometry_sha256"]

    common, checked, internal = stations(record, old, outgoing, protected_edges(marked))
    boxes = footprints(record, previous, checked, old, marked)
    cases, pieces, cycles = {}, {}, {}
    for n, name in CASES.items():
        case, old_case = record["cases"][name], previous["cases"][name]
        switches, old_switches = set(case["switches"]), set(old_case["switches"])
        assert switches - old_switches == set(LOWERED) and old_switches - switches == set(RESTORED)
        assert all(switches.isdisjoint(labels) for labels in internal)
        assert switches - set(LOWERED) <= GATE
        old_words, old_signs = read_chart(old_case["full_chart"])
        cycles[n], signs = read_chart(case["full_chart"])
        assert {c for c in signs if signs[c] != old_signs[c]} == set(RESTORED + LOWERED)
        for first, second in zip(old_words, cycles[n], strict=True):
            assert tuple(rotate(d, -1 if d[0] in RESTORED else int(d[0] in LOWERED))
                         for d in first) == second
        lane_slots = [[transport(next(d for d in lane if d[0] == c), switches)[1]
                       for lane, c in zip(checked[1]["walks"], labels, strict=True)]
                      for labels in (RESTORED, LOWERED)]
        assert [slot % 2 for slot in lane_slots[0]] == [1] * 4
        assert [slot % 2 for slot in lane_slots[1]] == [0] * 4
        receipt, lifted = case_checks(record, name, case, common, checked, positive, inherited,
                                      outgoing["full_chart"])
        dot = dotted_word(case["full_chart"], record | {
            "reduced_two_detour_word": outgoing["reduced_two_detour_word"]}, lambda d: transport(d, switches))
        for station, rails in zip(record["stations"], dot["rails"], strict=True):
            whisker = tuple(letter for letter in station["whisker"] if abs(letter) != 4)
            forward = multiply(whisker, (station["cap_letter"],), inverse(whisker))
            assert rails == (forward, inverse(forward))
        actual = read_basis(case, record, checked)
        assert actual["low_parent_visits"][1][0]["over_meridian"] == 1518
        assert actual["low_parent_visits"][1][0]["sign"] == -1
        old_group = presentation(old_words, old_signs, tuple(range(6)))
        assert old_group["over"][1521] == 150
        assert case["outward_low_visits"][0] == old_case["outward_low_visits"][0]
        assert case["outward_low_visits"][1][1:] == old_case["outward_low_visits"][1][1:]
        pieces[n] = cut_gate(cycles[n])
        assert pieces[n] == cut_gate(old_words)
        cases[n] = dict(chart_sha256=case["full_chart_sha256"], crossings=receipt["crossings"],
                        faces=receipt["crossings"] + 2, lane_slots=lane_slots, based_read=actual,
                        lifted_paths=lifted, dotted_products=dot, inverse_sha256=case["inverse_sha256"],
                        self_writhes=receipt["self_writhes"], linking=receipt["linking"])

    exterior = outside(cycles[0], GATE)
    assert all(outside(words, GATE) == exterior for words in cycles.values())
    boundary = tuple((along, ends) for along, ends, _ in pieces[0])
    assert [along for along, _ in boundary] == [True, False, True, False, True]
    assert all(tuple((along, ends) for along, ends, _ in p) == boundary for p in pieces.values())
    stack_checks, rebuilt = {}, {}
    for n in (0, 1, -1, 2, -2, 3, -3):
        words, labels = stack(exterior, pieces[(n > 0) - (n < 0)], n)
        chart = canonical_chart(words)
        assert validate_chart(chart, 6) == words
        _, face_colors = face_data(chart["crossing_labels"], words)
        if n in CASES:
            assert words == cycles[n] and labels == GATE
            assert canonical_digest(chart) == cases[n]["chart_sha256"]
        rebuilt[n] = words
        stack_checks[n] = dict(chart_sha256=canonical_digest(chart), local_labels=sorted(labels),
                               crossings=len(chart["crossing_labels"]), faces=len(face_colors))
    rebuilt["empty"] = exterior
    chart = canonical_chart(exterior)
    assert validate_chart(chart, 6) == exterior
    _, face_colors = face_data(chart["crossing_labels"], exterior)
    stack_checks["empty"] = dict(chart_sha256=canonical_digest(chart), local_labels=[],
                                 crossings=len(chart["crossing_labels"]), faces=len(face_colors))
    material = material_check(record, exterior, rebuilt)
    assert sewing() == material["inherited_sewing"]
    print(json.dumps(dict(task="SP4-M2C E51", checkout="54ac9cca2b03", freeze_sha256=FREEZE,
                          R39_sha256=R_PIN, station_footprints=boxes, cases=cases,
                          internal_high_crossings=[dict(count=len(rows), sha256=digest(rows)) for rows in internal],
                          boundary=boundary, local_action=check_actions(pieces), rebuilt_stacks=stack_checks,
                          preserved_material=material), separators=(",", ":")))


if __name__ == "__main__":
    main()
