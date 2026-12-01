"""Independent rotation and character replay of the E130 portal slide family."""

from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path

from e111_joint_replay import check_chart, rotate
from e123_both_dots import DIGEST, SOURCE, input_chart, twisted_h1, wirtinger

NAMES = ("U0", "U1", "U2", "slide", "gamma_u", "gamma_l")
SIGN = {name: -1 for name in NAMES}
RECEIPT = Path(__file__).with_name("e130_one_dot_portal.json")
RECEIPT_DIGEST = "e7fe4d57a535a8cd8666a3eaae10b940392daef0c49d7af1eb13c1013be49c54"


def shift(word, first):
    i = word.index(first)
    return word[i:] + word[:i]


def directions(words):
    inward = {d for w in words for d in w}
    owners = {e: i for i, word in enumerate(words) for d in word for e in (d, rotate(d, 2))}
    return inward, owners


def signs_of(words):
    inward, _ = directions(words)
    return {c: 1 if ((c, 0) in inward) != ((c, 1) in inward) else -1 for c, _ in inward}


def owner_linking(words, signs):
    _, owner = directions(words)
    pairings = [[0] * len(words) for _ in words]
    writhe = [0] * len(words)
    for c, value in signs.items():
        a, b = owner[c, 0], owner[c, 1]
        if a != b:
            pairings[a][b] += value
            pairings[b][a] += value
        else:
            writhe[a] += value
    assert all(n % 2 == 0 for row in pairings for n in row)
    return [[n // 2 for n in row] for row in pairings], writhe


def canonical_chart(words, signs):
    mates, _ = check_chart(words, signs)
    labels = sorted(signs)
    pairs = sorted((a, b) for a, b in mates.items() if a < b)
    numbers = {d: i for i, pair in enumerate(pairs) for d in pair}
    return dict(crossing_labels=labels, crossing_signs=[signs[c] for c in labels],
                pd=[[numbers[c, slot] for slot in range(4)] for c in labels],
                component_entries_by_live_slot=words)


def all_triples(words, signs):
    mates, face_list = check_chart(words, signs)
    inward, owners = directions(words)
    incident = {d: i for i, face in enumerate(face_list) for d in face}
    routes = []
    for i, face in enumerate(face_list):
        for m in (d for d in face if owners[d] == 3):
            for gate in (d for d in face if owners[d] == 0):
                j = incident[mates[gate]]
                if j == i:
                    continue
                for u in (d for d in face_list[j] if owners[d] == 4):
                    if (m in inward) != (u in inward):
                        routes.append((m, gate, u, face, face_list[j]))
    return mates, inward, routes


def expanded_rotation(words, signs, m, gate, u, mates, inward):
    # At an upper incoming slot the tangent is opposite the radial vector.
    # The normal to its right is the ray one positive slot from that radial.
    right = u in inward
    labels = {d[0]: max(signs) + 1 + i for i, d in enumerate(words[4])}
    insertions = {}
    for upper_dart in words[4]:
        side = rotate(upper_dart, 1 if right else -1)
        other = side if side in inward else rotate(side, 2)
        copied_visit = labels[upper_dart[0]], other[1]
        pre, post = ((copied_visit,), ()) if other == side else ((), (copied_visit,))
        insertions[other] = pre, post

    def old_visit(d):
        pre, post = insertions.get(d, ((), ()))
        return pre + (d,) + post

    def arrival(d):
        return d if d in inward else mates[d]

    def after_center(d):
        # The center is separated from old crossings, so any duplicate
        # before its arriving end lies beyond that center.
        return old_visit(arrival(d))[0]

    expanded = tuple(tuple(e for d in w for e in old_visit(d)) for w in words)
    normal_upper = tuple((labels[c], slot) for c, slot in words[4])
    assert len(labels) == len(words[4]) == 26
    with_copy = expanded + (normal_upper,)
    copy_signs = signs_of(with_copy)
    check_chart(with_copy, copy_signs)
    assert all(copy_signs[c] == copy_signs[labels[c]] == sign
               for c, sign in signs.items() if c in labels)

    m_from_port = shift(expanded[3], after_center(m))
    # Reverse the parallel, preserving the exact cut on the original upper edge.
    reversed_upper = tuple(rotate(d, 2) for d in reversed(normal_upper))
    u_before_port = mates[arrival(u)]
    reversed_from_port = shift(reversed_upper, (labels[u_before_port[0]], u_before_port[1]))
    first_gate_label = max(copy_signs) + 1
    low, high = first_gate_label, first_gate_label + 1
    # On a left-to-right center crossing the outbound tangent is a right
    # normal to the gate orientation. The m foot fixes longitudinal order.
    outbound, back = (low, high) if m in inward else (high, low)
    dot_along_gate = gate not in inward
    rail_crossings = (low, high) if dot_along_gate else (high, low)
    dot_slot = 1 if dot_along_gate else 3
    dot_from_gate = tuple((c, dot_slot) for c in rail_crossings) + (
        shift(expanded[0], after_center(gate))
    )
    slide_word = m_from_port + ((outbound, 0),) + reversed_from_port + ((back, 2),)
    child = (dot_from_gate, expanded[1], expanded[2], slide_word, expanded[4], expanded[5])
    child_signs = signs_of(child)
    child_mates, _ = check_chart(child, child_signs)
    assert len(child_signs) == 156
    assert child_signs[outbound] == (-1 if dot_along_gate else 1)
    assert child_signs[back] == -child_signs[outbound]
    _, owners = directions(child)
    assert all(owners[c, 0] == 3 and owners[c, 1] == 0 for c in rail_crossings)
    assert child_mates[rotate(m_from_port[-1], 2)] == (outbound, 0)
    assert child_mates[outbound, 2] == reversed_from_port[0]
    assert child_mates[rotate(reversed_from_port[-1], 2)] == (back, 2)
    assert child_mates[back, 0] == m_from_port[0]

    # Undo the two band edges, close both cut circles, erase the auxiliary
    # parallel and meridional rail pair, and check every original cycle.
    restored = list(child)
    restored[0] = tuple(d for d in restored[0] if d[0] not in rail_crossings)
    restored[3] = m_from_port
    restored = tuple(tuple(d for d in w if d[0] in signs) for w in restored)
    assert all(shift(w, old[0]) == old for w, old in zip(restored, words, strict=True))
    assert signs_of(restored) == signs
    return child, child_signs, (outbound, back), right


def measured_comparison(child, signs):
    cycles = dict(zip(NAMES, child, strict=True))
    actual_owner, actual_words = wirtinger(cycles, signs, NAMES[:4])
    base_owner, base_words = wirtinger(cycles, signs, ("U0", "U1", "slide"))
    target_meridian = next(k for k, v in base_owner.items() if v == "slide")
    base = twisted_h1(base_owner, base_words, SIGN, 3)
    a = twisted_h1(actual_owner, actual_words, SIGN, 3)
    base_owner["meridian_of_R"] = "U2"
    e = "meridian_of_R"
    base_words.append(((e, 1), (target_meridian, 1), (e, -1), (target_meridian, -1)))
    c = twisted_h1(base_owner, base_words, SIGN, 3)
    assert c["h1_dimension"] == base["h1_dimension"]
    assert len(c["pivot_arcs"]) == len(base["pivot_arcs"]) + 1
    return dict(row_sizes=[len(a["ordered_arcs"]), len(c["ordered_arcs"])],
                d2_ranks=[len(a["pivot_arcs"]), len(c["pivot_arcs"])],
                dimensions=[a["h1_dimension"], c["h1_dimension"]],
                base_meridian=target_meridian)


def clear_regular_centers(data, mates, ports, fractions):
    known = []
    for site in data["material"]:
        if "edge" in site:
            known.append((site["edge"], site["fraction_from_first_dart"]))
        if "edge_from_old_germ" in site:
            known.append((site["edge_from_old_germ"], site["fraction"]))
    for foot in data["feet"]:
        for junction in foot["junctions"]:
            if "edge_from_old_germ" in junction:
                known.append((junction["edge_from_old_germ"], junction["fraction"]))
    for port, fraction in zip(ports, fractions, strict=True):
        q = Fraction(*fraction)
        assert 0 < q < 1
        for edge, values in known:
            a, b = map(tuple, edge)
            value = Fraction(*values)
            if (a, b) == (port, mates[port]):
                assert q != value
            if (b, a) == (port, mates[port]):
                assert q != 1 - value
    rails = data["rails_from_foot1_to_foot2_including_belt_crossings"]
    g = ports[1]
    stored_rail_edges = {frozenset(map(tuple, edge)) for edge in rails["U0"]}
    return frozenset((g, mates[g])) in stored_rail_edges


def main():
    raw_receipt = RECEIPT.read_bytes()
    assert sha256(raw_receipt).hexdigest() == RECEIPT_DIGEST
    record = json.loads(raw_receipt)
    read, signs = input_chart()
    words = tuple(tuple(w) for w in read.values())
    source = json.loads(SOURCE.read_bytes())
    original_linking, original_writhe = owner_linking(words, signs)
    assert original_linking == source["raw_printed_linking_matrix"]
    assert original_writhe == source["raw_printed_self_writhes"]
    mates, inward, routes = all_triples(words, signs)
    assert len(routes) == len(record["trials"]) == 12
    result = []
    for i, ((m, g, u, mf, uf), row) in enumerate(zip(routes, record["trials"], strict=True)):
        assert tuple(map(tuple, row["ports"])) == (m, g, u)
        assert tuple(tuple(map(tuple, f)) for f in row["faces"]) == (mf, uf)
        rail = clear_regular_centers(source, mates, (m, g, u), row["center_parameters"])
        child, child_signs, pair, right = expanded_rotation(words, signs, m, g, u, mates, inward)
        assert row["parallel_side_to_printed_upper"] == ("right" if right else "left")
        crossings = row["portal_crossings"]
        assert pair == (crossings["outbound"][0], crossings["returning"][0])
        assert [child_signs[c] for c in pair] == crossings["signs"]
        linking, writhe = owner_linking(child, child_signs)
        expected = [r[:] for r in original_linking]
        for j in (0, 1, 2, 4, 5):
            expected[3][j] = expected[j][3] = original_linking[3][j] - original_linking[4][j]
        assert linking == expected == row["linking"]
        assert writhe == original_writhe == row["writhe"]
        serialized = json.dumps(canonical_chart(child, child_signs), separators=(",", ":")).encode()
        assert sha256(serialized).hexdigest() == row["full_chart_sha256"]
        if i == 0:
            saved = record["first_charts"]["full_slide"]
            assert json.loads(serialized) == saved
            control = record["first_charts"]["literal_meridian_control"]
            control_words = tuple(tuple(map(tuple, w)) for w in control["component_entries_by_live_slot"])
            control_signs = dict(zip(control["crossing_labels"], control["crossing_signs"], strict=True))
            a, b = wirtinger(dict(zip(NAMES[:4], control_words)), control_signs, NAMES[:4])
            literal = twisted_h1(a, b, SIGN, 3)
            assert literal["h1_dimension"] == row["comparison"]["dimensions"][1]
            assert len(a) == 88 and len(literal["pivot_arcs"]) == 87
        cmp = measured_comparison(child, child_signs)
        assert cmp["dimensions"][0] != cmp["dimensions"][1]
        assert row["comparison"]["values"] == [2] * 4
        assert row["comparison"]["prime"] == 3
        assert cmp["dimensions"] == row["comparison"]["dimensions"]
        assert cmp["row_sizes"] == row["comparison"]["generators"]
        result.append(dict(ports=(m, g, u), gate_on_saved_lower_rail=rail,
                           crossing_signs=[child_signs[c] for c in pair], **cmp))
    print(json.dumps(dict(raw_sha256=DIGEST, producer_sha256=sha256(raw_receipt).hexdigest(),
                          recovered_routes=len(routes), sign_character=[-1] * 4,
                          prime=3, replay=result), indent=2))


if __name__ == "__main__":
    main()
