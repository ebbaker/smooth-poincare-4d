"""Replay the selected SSR-E03bs corner-4 word on the fixed marked chart."""

import argparse
from hashlib import sha256
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
S = runpy.run_path(str(HERE / "search.py"))
P, M, raw = (S[k] for k in ("P", "M", "raw"))
pack, show = S["pack"], S["show"]
CLOSURE = "row1_move16_interior_marks/receipt.json"
CLOSURE_SHA256 = "ed77d0efedd0655609d8e00f0deb8803050e27d066dbe74b756c46d4a8e15019"
LEDGER_KEYS = (("m", "over"), ("m", "under"), ("gamma_u", "over"), ("gamma_u", "under"))


def long_side(chart):
    twins, arrows = chart
    walk, end = raw.side(twins, P["corner"][0], P["bases"])
    assert P["corner"][0] // 4 == 13 and end // 4 == 4
    visits = []
    sums = {k: 0 for k in LEDGER_KEYS}
    for d in walk[:-1]:
        pure = twins[d]
        spectator = P["M"]["COMPONENTS"][abs(arrows[pure ^ 1]) - 1]
        height = "over" if pure % 2 == 0 else "under"
        assert abs(arrows[pure]) == 2 and spectator in ("m", "gamma_u")
        sign = M["sign"](arrows, pure // 4)
        sums[spectator, height] += sign
        visits.append(dict(pure_dart=show(pure), spectator=spectator, spectator_height=height, sign=sign))
    return dict(visits=visits, signed_sums=list(sums.values()))


def chart_summary(state, final=False):
    summary = P["summary"](state, final)
    chart = state[0]
    rows, intervals = summary["marks"], summary["lower_attaching_intervals"]
    charts = {"raw": chart, "normalized": M["normalized"](chart)[1]}
    pure = P["pure"][int(final)]
    projected, lookups = {}, {}
    for k, c in charts.items():
        lookup, _ = M["projection"](c, pure, P["labels"])
        assert len(lookup) == 48 and {abs(a) for a in pure[1].values()} == {1, 2}
        assert {abs(a) for a in c[1].values()} == {1, 2, 3, 4}
        assert M["parse"](summary[f"endpoint_{k}"]) == c
        lookups[k] = lookup
        projected[k] = [[show(d), show(lookup[d]), show(lookup[pure[0][d]]), pure[1][d]] for d in sorted(lookup)]
    identity = {k: {d: d for d in c[0]} for k, c in charts.items()}
    references = P["feet"][str(15 + final)]
    intervals_checked, contacts = M["attachments"](intervals, rows, charts, identity, pure, lookups, references)
    assert intervals == intervals_checked
    assert {(r["foot"], r["endpoint"], r["mark"]) for r in contacts} == {("foot-2", "upper", "Lminus")}
    data = M["inventory"](chart, rows, "raw")
    return dict(**summary, **data, projected_directed_darts=projected, closed_endpoint_contacts=contacts,
                joint_dart_count=len(chart[0]), joint_arrows=4, ordered_pure_darts=48, ordered_pure_arrows=2,
                signed_invariants=M["invariants"](chart[1]))


def triangle_receipt(state, target, op):
    charts, endpoints = ({"raw": s[0], "normalized": M["normalized"](s[0])[1]} for s in (state, target))
    slots, _ = M["normalized"](state[0])
    results = {}
    for k in ("raw", "normalized"):
        face = op[1] if k == "raw" else tuple(slots[d] for d in op[1])
        new, branches, germs, transfers = M["triangle"](charts[k], face)
        assert new == endpoints[k]
        crossings = {d // 4 for d in face}
        inverse, = [f for f in M["faces"](new[0]) if len(f) == 3 and {d // 4 for d in f} == crossings]
        prior, inverse_branches, inverse_germs, back = M["triangle"](new, inverse)
        assert prior == charts[k] and all(back[image] == d for d, image in transfers.items())
        results[k] = dict(forward_face=list(map(show, face)), inverse_face=list(map(show, inverse)),
                          branches=branches, exterior_germs=germs,
                          inverse_branches=inverse_branches, inverse_exterior_germs=inverse_germs)
    return results


def next_support(state, summary):
    chart = state[0]
    saved = P["stages"][16]
    face, = saved["supporting_faces"]
    assert saved["move"] == ["RII", 8, [8, 10]] and face == [[10, 3], [8, 2]]
    supports = {}
    for convention, c in (("raw", chart), ("normalized", M["normalized"](chart)[1])):
        lookup, _ = M["projection"](c, P["pure"][1], P["labels"])
        info = M["inspect_support"](c, lookup, face, summary["marks"], summary["lower_attaching_intervals"], convention)
        assert info["lifted_corners"] == [[13, 3], [11, 2]]
        assert info["side_lengths"] == [22, 6] and len(info["interior_faces"]) == 14 and len(info["exterior_faces"]) == 27
        info["rim_material"] = sorted(
            row["mark"] for row in summary["marks"]
            if row[f"dart_{convention}"] in [d for side in info["sides"] for edge in side for d in edge])
        assert info["rim_material"] == ["Hplus", "Rminus", "disk-2"] and not info["interior_names"]
        info["exterior_collar_material_off_rim"] = sorted(
            {name for face in info["exterior_faces"] for name in face["names"]} - set(info["rim_material"]))
        info["exterior_collar_feet"] = sorted({name for f in info["exterior_faces"] for name in f["attaching_intervals"]})
        assert info["exterior_collar_feet"] == ["foot-1", "foot-2"]
        carries = c[1]
        compared_state = c, tuple(pack(row[f"dart_{convention}"]) for row in summary["marks"])
        nonbirth = []
        for scope in ("interior_faces", "exterior_faces"):
            for f in info[scope]:
                face_darts = tuple(map(pack, f["face"]))
                if len(face_darts) != 2 and len(face_darts) != 3:
                    continue
                signed = [M["sign"](carries, d // 4) for d in face_darts]
                entry = {"scope": scope, "face": f["face"], "signs": signed}
                entry["eligible_mixed_moves"] = S["encode"](S["fixed_ops"](compared_state, [face_darts]))
                nonbirth.append(entry)
        info["short_faces"] = nonbirth
        supports[convention] = info
    return dict(saved_stage_1_index=16, saved_operation=saved["move"], saved_face=face, executed=False, **supports)


def replay(candidate_path):
    S["origin_check"]()
    candidate_bytes = candidate_path.read_bytes()
    candidate = json.loads(candidate_bytes)
    ops = S["decode"](candidate["selected"])
    assert candidate["success"] and len(ops) == 13 and ops[-1][0] == "pure"
    assert sum(k == "birth" for k, _ in ops) == 4
    prefixed = P["replay"](S["decode"]([step["move"] for step in S["SOURCE"]["steps"]]) + ops)
    steps = prefixed["steps"][-len(ops):]
    state = S["START"]
    charts = [chart_summary(state)]
    ledgers = [long_side(state[0])]
    assert ledgers[0]["signed_sums"] == [1, 1, 1, 1]
    visited = [state]
    for step, op in zip(steps, ops, strict=True):
        before, state = state, S["advance"](state, op)
        kind = op[0]
        final = kind == "pure"
        charts.append(chart_summary(state, final))
        visited.append(state)
        paths = charts[-1]["lower_attaching_intervals"]
        assert paths["foot-1"]["pure_edge_in_printed_direction"] == [[0, 1], [12, 0]]
        assert paths["foot-2"]["pure_edge_in_printed_direction"] == [[16, 2], [2, 3] if final else [4, 3]]
        assert all(paths[name]["raw"][0]["directed_joint_edge"] == initial["raw"][0]["directed_joint_edge"]
                   for name, initial in charts[0]["lower_attaching_intervals"].items())
        if final:
            assert ledgers[-1]["signed_sums"] == [0, 0, 0, 0]
        else:
            new = long_side(state[0])
            before_counts, after_counts = ledgers[-1]["signed_sums"], new["signed_sums"]
            delta = [b - a for a, b in zip(before_counts, after_counts, strict=True)]
            if kind == "birth":
                assert delta == [0, 0, 0, 0]
                step["birth_cuts_from_each_port"] = ["1/2", "3/4"]
                step["protected_material_support_empty"] = True
            else:
                assert S["vertices"](op) & P["corners"] == {4}
                assert S["spectator_below_short"](before[0], op)
                assert len(new["visits"]) + 1 == len(ledgers[-1]["visits"])
                assert sum(map(abs, delta)) == 1
            new["change"] = delta
            ledgers.append(new)
        if kind in ("III", "pure"):
            step["local_correspondence"] = triangle_receipt(before, state, op)
        if not final:
            step["outgoing_rim"] = S["neighborhood"](state[0])[0]
    assert prefixed["endpoint"] == {key: charts[-1][key] for key in prefixed["endpoint"]}
    for expected, step in zip(reversed(visited[:-1]), reversed(steps), strict=True):
        inverse = step["inverse"]
        assert inverse["kind"] in ("III", "delete")
        op = (inverse["kind"], tuple(map(pack, inverse["face"])))
        state = S["transition"](state, op)
        assert state == expected
    assert state == S["START"]
    closure_bytes = (S["BASE"] / CLOSURE).read_bytes()
    assert sha256(closure_bytes).hexdigest() == CLOSURE_SHA256
    closure = json.loads(closure_bytes)["retained_movie_context"]
    assert len(closure["interstage_moves"]) == 17
    assert closure["signed_endpoint_darts_checked"] == 40 and len(closure["cap_closures"]) == 3
    return dict(packet="SSR-E03bs", date="2026-11-30", timezone="America/New_York",
                intended_author="Edward B. Baker III", assistance="OpenAI Codex",
                dispatch_requested="gpt-6.2-sol/ultra", exact_serving_telemetry="unavailable",
                baseline="fa997b9bb68c", inputs=S["INPUT_SHA256"] | {CLOSURE:CLOSURE_SHA256},
                candidate_sha256=sha256(candidate_bytes).hexdigest(),
                object="oriented smooth regular three-sphere of the K13n3162 row-1 disk on signed #75 B",
                steps=steps, ledger_order=LEDGER_KEYS, long_side_ledger_through_preparation=ledgers,
                stages=[14] * len(ops) + [15], exact_inverse_round_trip=True,
                retained_movie_context=closure, levels=charts, next_saved_support=next_support(visited[-1], charts[-1]),
                lower_geometry_outstanding=["both framed strip sides", "zero-framed lower attaching circle"])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("candidate", type=Path, nargs="?", default=HERE / "candidate.json")
    args = parser.parse_args()
    M["print_receipt"](replay(args.candidate))
