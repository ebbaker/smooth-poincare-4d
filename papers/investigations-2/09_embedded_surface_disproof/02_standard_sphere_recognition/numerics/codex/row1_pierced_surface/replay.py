"""Reconstruct the fixed right reverse-cap fan and transport two local hits."""

from collections import Counter, defaultdict
from hashlib import sha256
import json
from pathlib import Path
import runpy


BASE = Path(__file__).resolve().parents[1]
SOURCES = {
    "../../../research-progress/handoffs/REQUEST_SSR_E03_PIERCED_20261201.md":
        "b86b17e782399444782188bce49d3200f755833db889e7f48475ac18ff662bd1",
    "row1_move4_face_replay/receipt.json":
        "0c3df4ff655b9d172f6e03c5a3ab18542faa1b2c0ef473b92f64791a6132e06e",
    "row1_dot_curtain_check/receipt.json":
        "9dbb1f4247b31be43a3b7dd7a5ee3c81689528a5c9a33eb08c417a53300362bf",
    "row1_dot_curtain_check/replay.py":
        "f0353f57fdcfbfee0a5727b66bc6572275590e2803fec1ce672451012ff32d16",
    "row1_dot_push_check/receipt.json":
        "785d6af75b813959b4413db5680a0efdfe3978f85174a502e035b42fa886f5ee",
    "row1_lower_strip/receipt.json":
        "ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd",
}


def cyclic_interval(cycle, first, last):
    i = cycle.index(first)
    j = cycle.index(last)
    return (cycle + cycle)[i:i + (j - i) % len(cycle) + 1]


def fan(chart, lobe_normals, faces, show, pack):
    old = cyclic_interval(chart.cycles["I0"], pack((11, 0)), pack((4, 3)))
    cap = cyclic_interval(chart.cycles["I1"], pack((11, 1)), pack((4, 0)))[::-1]
    assert len(old) == 8 and len(cap) == 18
    assert old[0] // 4 == cap[-1] // 4 and old[-1] // 4 == cap[0] // 4
    assert len({d // 4 for d in old + cap}) == len(old) + len(cap) - 2
    departures = [d ^ 2 for d in old[:-1]] + cap[:-1]
    arrivals = old[1:] + [d ^ 2 for d in cap[1:]]
    boundary_darts = set(departures + arrivals)
    assert all(chart.twin[d] == e for d, e in zip(departures, arrivals, strict=True))

    adjacent = defaultdict(set)
    for d, e in chart.twin.items():
        if d not in boundary_darts:
            adjacent[faces[d]].add(faces[e])
    right = {faces[arrivals[0]]}
    queue = sorted(right)
    for cell in queue:
        for neighbor in sorted(adjacent[cell] - right):
            right.add(neighbor)
            queue.append(neighbor)
    assert all(faces[d] in right for d in arrivals)
    assert all(faces[d] not in right for d in departures)
    norm_by_face = {faces[d]: normal for d, normal in lobe_normals.items()}
    assert Counter(norm_by_face[f] for f in right) == {0: 17, 1: 18}

    negative_arc = cyclic_interval(chart.cycles["m"], pack((46, 0)), pack((20, 3)))
    positive_arc = cyclic_interval(chart.cycles["m"], pack((3, 0)), pack((9, 0)))
    assert len(negative_arc) + len(positive_arc) == len(chart.cycles["m"])
    rim_pairs = {d // 4: d for d in old[1:-1] + cap[1:-1]}
    hits = {}
    for key, material, first, last, sample, sign, gaps in (
        ("extra_negative", negative_arc, (8, 0), (20, 3), ((8, 2), (20, 3)), -1, ("below", "above")),
        ("required_positive", positive_arc, (17, 3), (22, 0), ((53, 2), (21, 0)), 1, ("above", "below")),
    ):
        visits = cyclic_interval(chart.cycles["m"], pack(first), pack(last))
        start = material.index(visits[0])
        assert material[start:start + len(visits)] == visits
        assert len({d // 4 for d in visits}) == len(visits)
        assert faces[visits[0]] not in right and faces[visits[-1] ^ 2] not in right
        edges = [(d ^ 2, e) for d, e in zip(visits, visits[1:])]
        assert all(chart.twin[d] == e and faces[d] in right and faces[e] in right for d, e in edges)
        exterior = [lobe_normals[d] == lobe_normals[e] == 0 for d, e in edges]
        assert tuple(map(pack, sample)) in [e for e, ext in zip(edges, exterior, strict=True) if ext]
        chart_pins = []
        for visit, gap in zip((visits[0], visits[-1]), gaps, strict=True):
            rim = rim_pairs[visit // 4]
            assert (visit % 2, rim % 2) == ((1, 0) if gap == "above" else (0, 1))
            chart_pins.append({"m_visit": show(visit), "fan_boundary_entry": show(rim), "gap": gap})
        hits[key] = {"oriented_m_arc": "5 to 6" if sign < 0 else "6 to 5",
                     "excursion_edges": [list(map(show, pair)) for pair in edges],
                     "edges_outside_both_lobes": exterior,
                     "pins": chart_pins, "chosen_edge": sample, "fraction": (1, 2),
                     "intersection_sign": sign}
    return {"old_entries_in_projection": list(map(show, old)),
            "reverse_cap_entries_in_printed_slots": list(map(show, cap)),
            "right_domain_face_minima": list(map(show, sorted(right))),
            "right_domain_faces_by_lobe_normal": dict(sorted(Counter(norm_by_face[f] for f in right).items())),
            "chosen_local_hits": hits}


def main():
    for relative, digest in SOURCES.items():
        assert sha256((BASE / relative).read_bytes()).hexdigest() == digest, relative
    audit = runpy.run_path(str(BASE / "row1_dot_curtain_check/replay.py"))
    read = audit["read"]
    pack, show = audit["pack"], audit["show"]
    normal = read("row1_move4_face_replay/receipt.json")
    chart = audit["Chart"](normal["spherogram_endpoint"], audit["UPPER"])
    projection_faces, _ = audit["chart_faces"](chart.twin)
    geometry = fan(chart, audit["projection_lobes"](chart), projection_faces, show, pack)

    initial = read("row1_cap2_upper_disk/transport/receipt.json")
    upper_marks = {r["mark"]: r for r in initial["initial"]["marks"]}
    for name, edge in (("disk-5", [(9, 2), (46, 0)]), ("disk-6", [(20, 1), (3, 0)])):
        mark = upper_marks[name]
        assert list(map(tuple, (mark["dart_normalized"], mark["mate_normalized"]))) == edge
    rotations = dict(normal["raw_to_spherogram_slot_rotations"])
    for name, row in geometry["chosen_local_hits"].items():
        first, last = [(c, (s - rotations.get(c, 0)) % 4) for c, s in row["chosen_edge"]]
        initial["initial"]["marks"].append(
            {"mark": name, "dart_raw": first, "mate_raw": last, "fraction": row["fraction"]})
    source = read("row1_move17_signed/preparation.json")
    transported, pre, _, checkpoints = audit["transport"](initial, source["endpoint"])
    curtain = read("row1_dot_curtain_check/receipt.json")
    assert all(curtain["input_sha256"][p] == h for p, h in audit["HASHES"].items()
               if p not in SOURCES)
    strip = read("row1_lower_strip/receipt.json")
    lower = audit["Chart"](strip["chart_in_raw_slots_and_inherited_printed_arrows"], audit["LOWER"])
    cuts = {frozenset(map(pack, row["from_to_raw"])) for row in strip["fourteen_actual_rail_crossings"]}
    assert sum(row["operations"] for row in checkpoints.values()) == 132
    post = {}
    for name in geometry["chosen_local_hits"]:
        d, e, _ = transported[name]
        assert pre[d] == lower.twin[d] == e and lower.name(d) == "m"
        assert frozenset((d, e)) not in cuts
        post[name] = audit["format_mark"](transported[name])

    assert post == {"extra_negative": {"edge": [(37, 2), (96, 1)], "parameter": (1, 6)},
                    "required_positive": {"edge": [(90, 2), (21, 0)], "parameter": (1, 2)}}
    source_push = read("row1_dot_push_check/receipt.json")["endpoint_track_in_time_order"]
    track = source_push + ["X"]
    assert track == ["Y", "Y", "X^-1", "Y^-1", "X"]
    return {
        "task": "SSR-E03cv", "input_head": "6945e9e9c890", "date": "2026-12-01 America/New_York",
        "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
        "requested_dispatch": "gpt-6.2-sol/ultra", "exact_serving_telemetry": "unavailable",
        "input_sha256": {**SOURCES, **audit["HASHES"]}, "move4": geometry,
        "point_push_track_in_time_order": track,
        "postband": {"trial_hits": post, "trial_hits_on_rail_cut_edges": 0,
                     "marked_sites": sorted(curtain["postband"]["marks"]),
                     "both_seams": curtain["postband"]["seams"],
                     "original_disk_counts_and_printed_sums_U0_U1_m_gamma_u_gamma_l":
                         curtain["same_disk_count_and_printed_sum_U0_U1_m_gamma_u_gamma_l"],
                     "handles": curtain["retained_handles"], "ribbon_movie": curtain["ribbon_movie"]},
        "scope": "Right reverse-cap graph plus changes confined to the carried disk collar."
    }


if __name__ == "__main__":
    print(json.dumps(main(), indent=2))
