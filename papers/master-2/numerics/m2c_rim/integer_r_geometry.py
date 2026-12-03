"""Rebuild the signed integer R gate from the oriented frozen crossing words."""

from collections import Counter
from fractions import Fraction
import json

from physical_determinants import (
    ESD, HERE, compare, digest, edges, face_data, read_pin, turn, validate_chart,
)


R_PIN = "541f32ad3784c65f53a1b332c4d1c04b8c9e2b1bddab355f4cc4f0b1e5c6e486"
E43_PIN = "520f37fae157876d93b45e4a70a864463a704b69714e24c3138fc5678b1ad795"
E42_PIN = "5c39901b7df7427c7b7ee2cd4ba5e2b0d7c002fff1be95e33f39d21d45024439"
RAW_PIN = "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd"
GATE = frozenset(range(1814, 1822))
SLOTS = (1, 2, 3)
CASES = {0: "control", 1: "plus", -1: "minus"}


def reverse_strand(word):
    return tuple(turn(dart, 2) for dart in reversed(word))


def outside(cycles, labels):
    return tuple(tuple(dart for dart in word if dart[0] not in labels) for word in cycles)


def canonical_chart(cycles):
    paired = edges(cycles)
    pairs = sorted((dart, mate) for dart, mate in paired.items() if dart < mate)
    numbering = {dart: index for index, pair in enumerate(pairs) for dart in pair}
    labels = sorted({label for word in cycles for label, _ in word})
    incoming = {dart for word in cycles for dart in word}
    signs = [1 if ((label, 0) in incoming) != ((label, 1) in incoming) else -1
             for label in labels]
    return dict(crossing_labels=labels, crossing_signs=signs,
                pd=[[numbering[label, slot] for slot in range(4)] for label in labels],
                component_entries_by_live_slot=cycles)


def cut_gate(cycles):
    """Read maximal local blocks and their neighbors in actual component directions."""
    hits = [index for index, word in enumerate(cycles) if any(c in GATE for c, _ in word)]
    assert hits == [3]
    word = cycles[3]
    pieces = {}
    for start, previous in enumerate(word[-1:] + word[:-1]):
        if previous[0] in GATE or word[start][0] not in GATE:
            continue
        end = start
        while word[end % len(word)][0] in GATE:
            end += 1
        following = word[end % len(word)]
        actual = (previous, *(word[i % len(word)] for i in range(start, end)), following)
        assert len(actual) in (4, 10)
        along_gluing = previous[0] in (145, 1810, 1811, 1812, 1813)
        directed = actual if along_gluing else reverse_strand(actual)
        index = directed[0][0]
        assert index not in pieces
        pieces[index] = (along_gluing, (actual[0], actual[-1]), directed[1:-1])
    assert sorted(pieces) == [145, 1810, 1811, 1812, 1813]
    return tuple(pieces[key] for key in sorted(pieces))


def stack(exterior, pieces, exponent):
    """Stack in gluing directions, then orient each block as its exterior component."""
    last_exterior = max(c for word in exterior for c, _ in word)
    copies = [tuple(sorted(GATE))]
    for index in range(max(1, abs(exponent)) - 1):
        first = last_exterior + 1 + index * len(GATE)
        copies.append(tuple(range(first, first + len(GATE))))
    relabelings = [dict(zip(sorted(GATE), copy, strict=True)) for copy in copies]
    inserts = {}
    for along_gluing, endpoints, word in pieces:
        directed = tuple((labels[c], slot) for labels in relabelings for c, slot in word)
        inserts[endpoints] = directed if along_gluing else reverse_strand(directed)
    words = tuple(tuple(d for a, b in zip(word, word[1:] + word[:1])
                        for d in (a, *inserts.get((a, b), ()))) for word in exterior)
    fresh = set().union(*copies)
    assert outside(words, fresh) == exterior
    assert {c: count for c, count in Counter(c for c, _ in words[3]).items()
            if c in fresh} == dict.fromkeys(fresh, 2)
    return words, fresh


def multiply(*words):
    result = []
    for word in words:
        for letter in word:
            if result and result[-1] == -letter:
                result.pop()
            else:
                result.append(letter)
    return tuple(result)


def inverse(word):
    return tuple(-letter for letter in reversed(word))


def conjugate(word, by):
    return multiply(inverse(by), word, by)


def action(pieces, values):
    """Read the over and under strands in longitudinal order from the local slots."""
    local = [piece[2] for piece in pieces]
    ends = list(values)
    encounters = [[] for _ in local]
    rows = []
    for label, copy_slot in local[0]:
        lane, lane_slot = next((i, slot) for i, word in enumerate(local[1:], 1)
                               for c, slot in word if c == label)
        assert copy_slot % 2 != lane_slot % 2
        under, over = (lane, 0) if copy_slot % 2 else (0, lane)
        u, o = (lane_slot, copy_slot) if under else (copy_slot, lane_slot)
        outward_sign = 1 if (o - u) % 4 == 3 else -1
        actual_sign = outward_sign if pieces[lane][0] else -outward_sign
        # Use positive K meridians with actual component orientation. If
        # a reverse lane is under, its Wirtinger update is traversed backward.
        exponent = outward_sign if under else actual_sign
        by = ends[over] if exponent == 1 else inverse(ends[over])
        ends[under] = conjugate(ends[under], by)
        for strand, slot in ((0, copy_slot), (lane, lane_slot)):
            encounters[strand].append((label, slot))
        rows.append(dict(crossing=label, outward_lane=lane - 1, copy_slot=copy_slot,
                         lane_slot=lane_slot, under="lane" if under else "copy",
                         outward_sign=outward_sign, actual_sign=actual_sign,
                         wirtinger_exponent=exponent))
    assert tuple(map(tuple, encounters)) == tuple(local)
    return tuple(ends), rows


def check_actions(pieces):
    a, x0, x1, x2, x3 = generators = tuple((i,) for i in range(1, 6))
    lanes = generators[1:]
    l = multiply(inverse(x0), x1, inverse(x2), x3)
    ap = conjugate(a, l)
    predicted_plus = (ap, *(conjugate(x, ap) for x in lanes))
    lm = conjugate(l, inverse(a))
    predicted_minus = (conjugate(a, inverse(lm)), *(conjugate(x, inverse(a)) for x in lanes))
    replay = {exponent: action(local, generators) for exponent, local in pieces.items()}
    assert replay[0][0] == generators
    assert replay[1][0] == predicted_plus and replay[-1][0] == predicted_minus
    for first in (-1, 1):
        assert action(pieces[-first], replay[first][0])[0] == generators
    return {n: dict(images=images, crossing_replay=rows) for n, (images, rows) in replay.items()}


def based(word, at):
    start = word.index(at)
    return word[start:] + word[:start]


def sign_sums(words):
    chart = canonical_chart(words)
    visits = {}
    for owner, word in enumerate(words):
        for label, _ in word:
            visits.setdefault(label, []).append(owner)
    sums = Counter()
    for label, sign in zip(chart["crossing_labels"], chart["crossing_signs"], strict=True):
        sums[tuple(visits[label])] += sign
    return sums


def raw_inverse(words, raw, feet, copies):
    (m_start, m_end), (parallel_start, parallel_end), stationary = feet
    slide = based(words[3], m_end)
    first_rail = slide.index(turn(m_start, 2)) + 1
    parallel_body = slide.index(parallel_end)
    last_rail = slide.index(turn(parallel_start, 2)) + 1
    assert first_rail < parallel_body < last_rail
    rail_labels = {c for c, _ in (*slide[first_rail:parallel_body], *slide[last_rail:])}
    detached = outside((*words[:3], slide[:first_rail], *words[4:],
                        slide[parallel_body:last_rail]), rail_labels)
    paired = edges(detached)
    assert all(paired[a] == b for a, b in feet)
    assert detached[-1] == tuple((copies[c], s) for c, s in based(raw[5], stationary[1]))
    restored = outside(detached[:-1], set(copies.values()))
    assert tuple(based(word, ref[0]) for word, ref in zip(restored, raw, strict=True)) == raw
    return dict(raw_crossings=len({c for word in restored for c, _ in word}),
                cut_strip_labels=len(rail_labels), oriented_copy=detached[-1])


def material_check(freeze, exterior, checks):
    material = read_pin(HERE / "physical_material.json", E42_PIN)
    source = ESD.parent / "02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json"
    raw_receipt = read_pin(source, RAW_PIN)
    raw_chart = raw_receipt["chart_in_raw_slots_and_inherited_printed_arrows"]
    raw = tuple(tuple(map(tuple, word)) for word in raw_chart["component_entries_by_live_slot"])
    raw_edge_numbers = {(c, slot): value
                        for c, row in zip(raw_chart["crossing_labels"], raw_chart["pd"], strict=True)
                        for slot, value in enumerate(row)}
    assert all(raw_edge_numbers[a] == raw_edge_numbers[b] for a, b in edges(raw).items())
    assert canonical_chart(raw)["crossing_signs"] == raw_chart["crossing_signs"]
    copy_receipt = read_pin(ESD / "e139_survivor_replay.json",
                            material["archive_inputs"]["e139_survivor_replay"])
    copies = {int(c): image for c, image in copy_receipt["full_lower_copy_map"].items()}
    parallel, held = (tuple(map(tuple, freeze[name])) for name in ("parallel", "stationary"))
    assert tuple((copies[c], slot) for c, slot in held) == parallel
    feet = tuple(tuple(map(tuple, pair)) for pair in freeze["feet"])
    copy_rows, = [row for row in freeze["edge_subdivisions"] if row["old_edge"] == freeze["parallel"]]
    contacts = [(hi, arrival) for _, hi, (_, arrival) in copy_rows["segments"][:-1]]
    gate = freeze["stations"][1]["gate_paths"][-2]
    window_start, window_end = (Fraction(*bound) for bound in gate["gate_box"])
    assert all(window_start < Fraction(*at) < window_end for at, _ in contacts)
    assert {c for _, (c, _) in contacts} == GATE
    assert not any(row["old_edge"] == freeze["stationary"] for row in freeze["edge_subdivisions"])
    lane_labels = {c for station in freeze["stations"] for lane in station["walks"] for c, _ in lane}
    assert lane_labels.isdisjoint(c for c, _ in exterior[5])

    inherited = material["cases"]["R"]["inherited_material"]
    marks = freeze["cases"]["control"]["marked_material"]
    assert len(marks) == 21 and all(case["marked_material"] == marks for case in freeze["cases"].values())
    mark_edges = [row["outgoing_edge"] for row in marks.values() if "outgoing_edge" in row]
    seam_edges = [edge for seam in inherited["seam_junctions"].values() for join in seam.values() for edge in join]
    rail_edges = [edge for rail in inherited["old_rails"].values() for edge in rail]
    assert len(seam_edges) == 4 and len(rail_edges) == 26
    retained_edges = [tuple(map(tuple, pair)) for pair in mark_edges + seam_edges + rail_edges]
    retained_edges.append(held)
    exterior_mates = edges(exterior)
    for after in map(tuple, freeze["based_after"]):
        start = turn(after, 2)
        retained_edges.append((start, exterior_mates[start]))
    assert all(exterior_mates[a] == b for a, b in retained_edges)
    reference_sums = sign_sums(exterior)
    assert sign_sums(raw)[3, 5] == 0 and freeze["framings"] == [3, 0, 0]
    inverses = {}
    for n, words in checks.items():
        mates = edges(words)
        assert all(mates[a] == b for a, b in retained_edges)
        assert words[5] == exterior[5] and sign_sums(words) == reference_sums
        inverses[n] = raw_inverse(words, raw, feet, copies)
    return dict(E42_receipt_sha256=E42_PIN, raw_source_sha256=RAW_PIN,
                fixed_parallel=parallel, stationary_lower=held, copy_contacts=contacts,
                window=gate["gate_box"], marked_material=len(marks), seam_joins=len(seam_edges),
                inherited_rail_pieces=len(rail_edges), disk_1=marks["disk-1"],
                framings=freeze["framings"], original_feet=feet, raw_inverses=inverses,
                inherited_sewing=material["signed_sewing"])


def main():
    freeze = read_pin(HERE / "physical_R_freeze.json", R_PIN)
    e43 = read_pin(HERE / "physical_determinants.json", E43_PIN)["trials"]["R"]["cases"]
    archived = {n: freeze["cases"][name] for n, name in CASES.items()}
    cycles = {n: validate_chart(record["full_chart"], 6) for n, record in archived.items()}
    pieces = {n: cut_gate(words) for n, words in cycles.items()}
    exterior = outside(cycles[0], GATE)
    assert all(outside(words, GATE) == exterior for words in cycles.values())
    boundary = tuple((along, endpoints) for along, endpoints, _ in pieces[0])
    assert [along for along, _ in boundary] == [True, False, True, False, True]
    assert all(tuple((along, endpoints) for along, endpoints, _ in local) == boundary
               for local in pieces.values())
    words_and_labels = {n: stack(exterior, pieces[n], n) for n in CASES}
    checks = {}
    for n, (words, labels) in words_and_labels.items():
        chart = canonical_chart(words)
        assert words == cycles[n] and labels == GATE
        assert digest(chart) == archived[n]["full_chart_sha256"]
        comparison = compare(words, SLOTS)
        assert all(digest(comparison[k]) == digest(e43[CASES[n]][k])
                   for k in ("d", "e", "drilled", "deleted"))
        checks[n] = dict(chart_sha256=digest(chart), determinants=comparison)
    actions = check_actions(pieces)
    identity = compare(exterior, SLOTS)
    assert (identity["d"], identity["e"]) == (checks[0]["determinants"]["d"], checks[0]["determinants"]["e"])
    for n in (2, -2, 3, -3):
        words, labels = stack(exterior, pieces[1 if n > 0 else -1], n)
        words_and_labels[n] = words, labels
        chart = canonical_chart(words)
        validate_chart(chart, 6)
        _, colors = face_data(chart["crossing_labels"], words)
        checks[n] = dict(chart_sha256=digest(chart), crossings=len(chart["crossing_labels"]),
                         faces=len(colors), local_labels=sorted(labels), determinants=compare(words, SLOTS))
    print(json.dumps(dict(task="SP4-M2C E47", R_freeze_sha256=R_PIN, E43_sha256=E43_PIN,
                          exterior_sha256=digest(canonical_chart(exterior)), boundary=boundary,
                          action_words=actions, checks=checks, empty_identity=identity,
                          material=material_check(freeze, exterior, {n: w for n, (w, _) in words_and_labels.items()})),
                     indent=2))


if __name__ == "__main__":
    main()
