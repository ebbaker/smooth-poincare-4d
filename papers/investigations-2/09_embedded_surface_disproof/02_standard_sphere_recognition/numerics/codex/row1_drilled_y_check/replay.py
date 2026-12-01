"""Reconstruct the single-Y tongue, preferred longitude and projected RII."""

from collections import Counter, defaultdict
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import runpy


BASE = Path(__file__).resolve().parents[1]
CHART = "row1_move4_face_replay/receipt.json"
DISK = "row1_cap2_upper_disk/receipt.json"
POSTBAND = "row1_lower_strip/receipt.json"
REQUEST = "../../../research-progress/handoffs/REQUEST_SSR_E03_DRILLED_Y_20261201.md"
SOURCES = {
    CHART: "0c3df4ff655b9d172f6e03c5a3ab18542faa1b2c0ef473b92f64791a6132e06e",
    DISK: "9ff4512c258daf0510030e440303b305bf6f8099a2aba63a8ae7b17a55214e96",
    POSTBAND: "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd",
    REQUEST: "fa9bc70889f30372e4396404a064d4a97aca6718986a8a3770ce75f7c2e5a7f4",
    "row1_cap2_upper_disk/transport/receipt.json": "a3a4f783caed6af63a36755867eadb3441734c7a093db134781133cf77c1e680",
    "row1_move17_signed/preparation.json": "17b5f983938251d520562b7cd650d11d680c071ab9719abf8ca4680479e9c13b",
    "row1_dot_curtain_check/replay.py": "f0353f57fdcfbfee0a5727b66bc6572275590e2803fec1ce672451012ff32d16",
}


def read(relative):
    return json.loads((BASE / relative).read_bytes())


def interval(word, start, stop, direction=1):
    first = word.index(start)
    distance = (direction * (word.index(stop) - first)) % len(word)
    return [word[(first + direction * step) % len(word)] for step in range(distance + 1)]


def build(chart, disk):
    old, rim, m, _ = [list(map(tuple, word)) for word in chart["component_entries_by_live_slot"]]
    signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    points = {j: tuple(map(tuple, disk["witnesses"][0]["punctures"][j - 1]["edge"]))
              for j in (2, 3, 5, 6)}
    alpha = interval(old, points[2][1], points[3][0])
    reverse = interval(rim, (4, 0), (11, 1), -1)
    negative_arc = interval(m, points[5][1], points[6][0])
    positive_arc = interval(m, points[6][1], points[5][0])
    assert (len(alpha), len(reverse)) == (8, 18)
    assert set(negative_arc).isdisjoint(positive_arc)
    assert len(negative_arc + positive_arc) == len(m)
    assert points[6] == ((20, 3), (3, 0))
    assert (reverse[:4], signs[3]) == ([(4, 0), (20, 0), (3, 3), (13, 3)], 1)
    heights = {tuple(dart): h for dart, h in disk["witnesses"][0]["heights"]}
    assert tuple(heights[dart] for dart in points[6]) == (1, -1)
    interior = {(tuple(a), tuple(b)): normal for a, b, name, normal in disk["edges"] if name == "m"}
    assert interior[points[6]] == -1

    rm = {n for n, _ in rim} & {n for n, _ in m}
    am = {n for n, _ in alpha} & {n for n, _ in m}
    self_m = {n for n, count in Counter(n for n, _ in m).items() if count == 2}
    collar_m = rm & {n for n, _ in reverse} - {3}
    assert am == {5, 8, 17, 18} and self_m == {10, 16, 21}

    k_word = [(str(n), slot % 2, signs[n]) for n, slot in alpha if n in am | {4, 11}]
    for n, slot in reverse[1:-1]:
        if n == 3:
            k_word.append(("T", 0, 1))
        elif n == 0:
            k_word.extend([("S", 1, -1), ("O", 0, 1)])
        elif n in collar_m:
            k_word.append((str(n), slot % 2, -signs[n]))
    m_word, local_order = [], {}
    for i, (n, slot) in enumerate(m):
        rm_visit = (f"r{n}", slot % 2, signs[n])
        km_visit = (str(n), slot % 2, -signs[n])
        if n in collar_m:
            entering = ((n, slot), m[(i + 1) % len(m)]) in interior
            leaving = (m[i - 1], (n, slot)) in interior
            assert entering != leaving
            pair = (rm_visit, km_visit) if entering else (km_visit, rm_visit)
            local_order[str(n)] = [x[0] for x in pair]
            m_word.extend(pair)
        elif n == 3:
            # Insert T in the preceding edge, before the midpoint puncture.
            m_word.extend([("T", 1, 1), rm_visit])
        elif n in rm:
            m_word.append(rm_visit)
        elif n in am | self_m:
            m_word.append((str(n), slot % 2, signs[n]))

    r_word = []
    for n, slot in rim:
        if n == 0:
            r_word.extend([("0", slot % 2, -1), ("O", 1, 1) if slot % 2 else ("S", 0, -1)])
        elif n in (4, 11):
            r_word.append((str(n), slot % 2, signs[n]))
        elif n in rm:
            r_word.append((f"r{n}", slot % 2, signs[n]))

    return (k_word, m_word, r_word), {
        "alpha": alpha,
        "reverse_collar": reverse,
        "positive_arc": positive_arc,
        "negative_arc": negative_arc,
        "puncture_6": points[6],
        "collar_positions_along_m": local_order,
    }


def rotation(words):
    pd = {}
    component = {}
    edge = 0
    for i, word in enumerate(words):
        for j, (label, over, sign) in enumerate(word):
            slot = 0 if not over else 1 if sign < 0 else 3
            row = pd.setdefault(label, [None] * 4)
            assert row[slot] is None
            for dart, e in ((slot, j), ((slot + 2) % 4, (j + 1) % len(word))):
                row[dart] = edge + e
                component[label, dart] = i
        edge += len(word)
    ends = defaultdict(list)
    for label, row in pd.items():
        assert None not in row
        for slot, edge in enumerate(row):
            ends[edge].append((label, slot))
    twins = {a: b for p, q in ends.values() for a, b in ((p, q), (q, p))}
    face_of, faces = {}, []
    for start in sorted(twins):
        if start in face_of:
            continue
        dart, face = start, []
        while dart not in face_of:
            face_of[dart] = len(faces)
            face.append(dart)
            dart = twins[dart[0], (dart[1] + 1) % 4]
        assert dart == start
        faces.append(face)
    assert len(faces) == len(pd) + 2
    return {"pd": pd, "faces": faces, "face_of": face_of, "twins": twins, "component": component}


def presentation(words):
    arcs, relations = {}, {}
    for word in words:
        start = next(i for i, (_, over, _) in enumerate(word) if not over)
        incoming = word[start][0]
        for label, over, sign in word[start + 1:] + word[:start + 1]:
            if over:
                arcs[label] = incoming
            else:
                relations[label] = (incoming, sign, label)
                incoming = label
    return arcs, {label: (i, sign, arcs[label], o)
                  for label, (i, sign, o) in relations.items()}


def reduce_word(word):
    result = []
    for generator, sign in word:
        if result and result[-1] == (generator, -sign):
            result.pop()
        else:
            result.append((generator, sign))
    return result


def longitude(words, with_rim):
    arcs, relations = presentation(words)
    under = [(label, sign) for label, over, sign in words[0] if not over]
    names = [label for label, _ in under]
    expected = ["11", "18", "17", "20", "T", "O", "2"] if with_rim else ["18", "17", "20", "T", "2"]
    assert names == expected
    assert arcs["20"] == arcs["T"]
    preferred = [(arcs[label], sign) for label, sign in under]
    based = preferred[:names.index("17")]
    target = based + [(arcs["17"], 1)] + [(g, -s) for g, s in reversed(based)]
    relation = None
    if with_rim:
        assert arcs["11"] == arcs["O"] == arcs["r46"]
        assert arcs["18"] == "r46"
        relation = relations["r46"]
        assert relation == (arcs["2"], -1, arcs["11"], arcs["18"])
        x, _, b, e = relation

        def rewrite(word):
            expanded = []
            for generator, sign in word:
                if generator == e:
                    expanded.extend([(b, 1), (x, sign), (b, -1)])
                else:
                    expanded.append((generator, sign))
            return reduce_word(expanded)
    else:
        assert arcs["18"] == arcs["2"]
        rewrite = reduce_word
    assert rewrite(preferred) == rewrite(target)
    return {"undercrossing_overmeridians": preferred, "access_prefix": based,
            "r46_relation_in_sign_over_out": relation, "reduced_preferred_longitude": rewrite(preferred),
            "reduced_based_meridian_at_17": rewrite(target)}


def faces_on_right(rotation_data):
    face_of = rotation_data["face_of"]
    component = rotation_data["component"]
    twin = rotation_data["twins"]
    adjacent = defaultdict(set)
    for d, e in twin.items():
        if component[d] != 0:
            adjacent[face_of[d]].add(face_of[e])
    first = face_of["18", 0]  # face on the right of the incoming K arc
    seen, queue = {first}, [first]
    for face in queue:
        next_faces = sorted(adjacent[face] - seen)
        queue.extend(next_faces)
        seen.update(next_faces)
    return seen


def graph_sides(words, rotation_data):
    k = {label for label, _, _ in words[0]}
    face_of, right = rotation_data["face_of"], faces_on_right(rotation_data)
    result = []
    for word in words[1:]:
        visits = []
        for label, over, sign in word:
            if label not in k:
                continue
            dart = (label, 0 if not over else 1 if sign < 0 else 3)
            visits.append((dart, "above" if over else "below"))
        for i, (a, gap_a) in enumerate(visits):
            b, gap_b = visits[(i + 1) % len(visits)]
            # At a mixed crossing the sector on either side of the spectator
            # ray belongs to the same K-side.
            side_a = face_of[a[0], (a[1] + 2) % 4] in right
            side_b = face_of[b] in right
            assert side_a == side_b
            result.append({"arc": [a[0], b[0]], "side": "right" if side_a else "left",
                           "signs": [gap_a, gap_b]})
    return result


def erase(words, labels):
    return tuple([visit for visit in word if visit[0] not in labels] for word in words)


def retained_graph_crossings(words, sides):
    checks = defaultdict(list)
    for word in words[1:]:
        labels = {n for n, _, _ in word}
        for row in sides:
            a, b = row["arc"]
            if row["side"] != "right" or not {a, b} <= labels:
                continue
            start, = (i for i, visit in enumerate(word) if visit[0] == a)
            stop, = (i for i, visit in enumerate(word) if visit[0] == b)
            middle = (word + word)[start + 1:start + (stop - start) % len(word)]
            # The exceptional 17-to-22 excursion switches before its first
            # recorded interior crossing, at the pinned point before 21.
            for label, over, _ in middle:
                checks[label].append((over, row["signs"][1]))
    assert checks == {
        "r46": [(0, "above"), (1, "above")],
        "10": [(1, "below"), (0, "below")],
        "16": [(0, "below"), (1, "below")],
        "r20": [(1, "below"), (0, "below")],
        "r3": [(0, "below"), (1, "below")],
        "21": [(1, "below"), (0, "below")],
        "r45": [(0, "below"), (1, "above")],
    }
    for visits in checks.values():
        gap = {over: sign for over, sign in visits}
        assert gap != {0: "above", 1: "below"}
    return dict(checks)


def full_chart_checks(chart, disk, paths):
    old, rim, m, _ = [list(map(tuple, word)) for word in chart["component_entries_by_live_slot"]]
    twin = {}
    for word in (old, rim, m, list(map(tuple, chart["component_entries_by_live_slot"][3]))):
        for (label, slot), b in zip(word, word[1:] + word[:1]):
            a = (label, slot ^ 2)
            twin[a], twin[b] = b, a
    face_of = {}
    for first in sorted(twin):
        if first in face_of:
            continue
        dart = first
        while dart not in face_of:
            face_of[dart] = first
            dart = twin[dart[0], (dart[1] + 1) % 4]
        assert dart == first
    lens = [(3, 0), (20, 0)]
    assert {d for d, f in face_of.items() if f == face_of[3, 0]} == set(lens)
    assert twin[3, 1] == (20, 0) and twin[20, 1] == (3, 0)

    # The projected raw right domain agrees away from the lens and its thin
    # approach along the chord. This leaves the shown old dot excursion intact.
    a, b = paths["alpha"], paths["reverse_collar"]
    arrivals = a[1:] + [(n, s ^ 2) for n, s in b[1:]]
    departures = [(n, s ^ 2) for n, s in a[:-1]] + b[:-1]
    assert all(twin[d] == e for d, e in zip(arrivals, departures, strict=True))
    boundary = set(arrivals + departures)
    adjacent = defaultdict(set)
    for d, e in twin.items():
        if d not in boundary:
            adjacent[face_of[d]].add(face_of[e])
    right = {face_of[arrivals[0]]}
    queue = list(right)
    for f in queue:
        new = sorted(adjacent[f] - right)
        queue.extend(new)
        right.update(new)
    assert all(face_of[d] in right for d in arrivals)
    assert all(face_of[d] not in right for d in departures)
    dot = interval(old, (33, 0), (1, 3))
    assert all(face_of[d] in right and face_of[n, slot ^ 2] in right
               for (n, slot), d in zip(dot[:-1], dot[1:]))
    assert (33, 3) in b and (1, 0) in b
    p4 = disk["witnesses"][0]["punctures"][3]
    assert p4["edge"] == [[33, 0], [6, 3]] and p4["parameter"] == [1, 3] and p4["sign"] == 1
    heights = {tuple(dart): h for dart, h in disk["witnesses"][0]["heights"]}
    assert (heights[33, 0], heights[6, 3], heights[1, 3]) == (-1, 2, 1)
    assert [(n, slot) for n, slot in rim if n in (1, 33)] == [(33, 3), (1, 0)]
    exterior_hit = ((53, 0), (21, 0))
    arc = paths["positive_arc"]
    assert arc.index((17, 3)) < arc.index(exterior_hit[0]) < arc.index(exterior_hit[1]) < arc.index((22, 0))
    assert twin[53, 2] == (21, 0)
    return {
        "empty_RII_lens_in_full_53_crossing_chart": lens,
        "raw_right_domain_cells": len(right),
        "dot_excursion_raw_entries": dot,
        "dot_puncture_on_excursion": p4,
        "forced_dot_segment_in_chart": {"edge": [[33, 2], [6, 3]], "fraction_range": [[0, 1], [1, 3]]},
        "recommended_trefoil_hit": {"edge": [[53, 2], [21, 0]], "fraction": [1, 2], "sign": 1},
    }


def transport_example():
    source = read("row1_cap2_upper_disk/transport/receipt.json")
    saved = read("row1_move17_signed/preparation.json")
    chart_record = read(CHART)
    rotation = dict(chart_record["raw_to_spherogram_slot_rotations"])
    # Include the initial edge-end germ and two distinct interior probes.
    edge = [(n, (s - rotation.get(n, 0)) % 4) for n, s in ((33, 2), (6, 3))]
    probes = {"initial-dot-edge-end": (0, 1), "trial-dot-hit": (1, 6), "near-dot-4": (341, 1024)}
    for name, fraction in probes.items():
        source["initial"]["marks"].append({
            "mark": name,
            "dart_raw": edge[0],
            "mate_raw": edge[1],
            "fraction": fraction,
        })
    audit = runpy.run_path(str(BASE / "row1_dot_curtain_check/replay.py"))
    transported, pre, _, checkpoints = audit["transport"](source, saved["endpoint"])
    assert sum(row["operations"] for row in checkpoints.values()) == 132
    strip = read(POSTBAND)
    lower = audit["Chart"](strip["chart_in_raw_slots_and_inherited_printed_arrows"], audit["LOWER"])
    cuts = {frozenset(map(audit["pack"], row["from_to_raw"]))
            for row in strip["fourteen_actual_rail_crossings"]}
    result = {}
    for name, fraction in probes.items():
        d, e, t = transported[name]
        assert pre[d] == lower.twin[d] == e and lower.name(d) == "U0"
        assert frozenset((d, e)) not in cuts
        assert t == Fraction(*fraction)
        result[name] = audit["format_mark"](transported[name])
    p4, = [mark for mark in strip["material"] if mark["name"] == "disk-4"]
    assert p4["edge"] == [[15, 2], [33, 0]] and p4["fraction_from_first_dart"] == [1, 3]
    assert all(list(map(tuple, row["edge"])) == list(map(tuple, p4["edge"])) for row in result.values())
    return result


def upper_check(triple_words, chart, disk):
    k, m, rim = (word.copy() for word in triple_words)
    rim_chart = list(map(tuple, chart["component_entries_by_live_slot"][1]))
    upper_chart = list(map(tuple, chart["component_entries_by_live_slot"][3]))
    signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    joint = {n for n, _ in rim_chart} & {n for n, _ in upper_chart}
    assert joint == {41, 42, 43, 44}
    r = [(f"r{n}", slot % 2, signs[n]) for n, slot in rim_chart if n in joint]
    rim[rim.index(("r3", 1, 1)):rim.index(("r3", 1, 1))] = r[:2]
    rim[rim.index(("r45", 1, 1)):rim.index(("r45", 1, 1))] = r[2:]
    k[k.index(("S", 1, -1)):k.index(("S", 1, -1))] = [("k43", 1, -1), ("k44", 1, 1)]
    interior = {(tuple(a), tuple(b)) for a, b, name, _ in disk["edges"] if name == "gamma_u"}
    assert ((40, 3), (43, 0)) in interior and ((44, 0), (39, 0)) in interior
    upper = [("k43", 0, -1), ("r43", 0, 1), ("r42", 1, -1),
             ("r41", 0, -1), ("r44", 0, -1), ("k44", 0, 1)]
    words = k, m, rim, upper
    assert len(rotation(words)["pd"]) == 36
    arcs, relations = presentation(words)
    assert arcs["k43"] == arcs["k44"]
    assert arcs["r43"] == arcs["r44"]
    assert arcs["r41"] == arcs["O"]
    assert arcs["r46"] == arcs["11"] == "r42"
    assert relations["r42"] == (arcs["O"], -1, arcs["r42"], arcs["11"])
    # Start with G just after r43. Traversing the rest of upper and back
    # yields G = B0 G B0^-1 after the adjacent conjugations cancel.
    cycle = upper[2:] + upper[:2]
    upper_conjugators = [(arcs[n], sign) for n, over, sign in cycle if not over]
    assert reduce_word(upper_conjugators) == [(arcs["O"], -1)]
    return {"signed_words_K_m_rim_upper": words, "upper_conjugators_in_travel_order": upper_conjugators,
            "reduced_conjugators": reduce_word(upper_conjugators),
            "r42_relation_in_sign_over_out": relations["r42"]}


def main():
    for name, digest in SOURCES.items():
        assert sha256((BASE / name).read_bytes()).hexdigest() == digest, name
    chart = read(CHART)["spherogram_endpoint"]
    disk = read(DISK)["full"]
    words, paths = build(chart, disk)
    triple = rotation(words)
    rim_labels = {n for n, _, _ in words[2]}
    pair_words = erase(words, rim_labels)[:2]
    pair = rotation(pair_words)
    assert len(triple["pd"]) == 30 and len(pair["pd"]) == 15
    assert len(words[0]) == len({n for n, _, _ in words[0]})  # zero self-writhe
    disk_marks = read(POSTBAND)["material"]
    marks = {mark["name"]: mark for mark in disk_marks}
    for name, component, sign in (("disk-2", "U1", -1), ("disk-3", "U1", 1),
                                  ("disk-5", "m", -1), ("disk-6", "m", 1)):
        mark = marks[name]
        assert (mark["output_component"], mark["inherited_disk_intersection_sign"]) == (component, sign)

    bigon = [("20", 2), ("T", 3)]
    assert bigon in pair["faces"] and bigon in triple["faces"]
    after = erase(words, {"20", "T"})
    after_rotation = rotation(after)
    sides_before = graph_sides(words, triple)
    sides_after = graph_sides(after, after_rotation)
    def changes(rows, side):
        return [row["arc"] for row in rows if row["side"] == side and row["signs"][0] != row["signs"][1]]
    assert changes(sides_after, "right") == [["17", "22"]]
    assert changes(sides_after, "left") == [["18", "47"], ["48", "17"], ["22", "2"],
                                            ["4", "O"], ["11", "S"]]
    return {
        "task": "SSR-E03da",
        "baseline": "6945e9e9c890",
        "date": "2026-12-01 America/New_York",
        "intended_author": "Edward B. Baker III",
        "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra",
        "exact_serving_telemetry": "unavailable",
        "input_sha256": SOURCES,
        "source_paths": paths,
        "signed_words_K_m_rim": words,
        "normalized_PD_pair": pair["pd"],
        "normalized_PD_triple": triple["pd"],
        "longitude_pair": longitude(pair_words, False),
        "longitude_triple": longitude(words, True),
        "RII_face_normalized_darts": bigon,
        "excursions_before_RII": sides_before,
        "excursions_after_RII": sides_after,
        "right_graph_reduced_joint_crossing_height_inequalities": retained_graph_crossings(after, sides_after),
        "full_move4_chart": full_chart_checks(chart, disk, paths),
        "directed_edge_probes_on_postband_U0": transport_example(),
        "upper_saddle_group_comparison": upper_check(words, chart, disk),
    }


if __name__ == "__main__":
    print(json.dumps(main(), indent=2))
