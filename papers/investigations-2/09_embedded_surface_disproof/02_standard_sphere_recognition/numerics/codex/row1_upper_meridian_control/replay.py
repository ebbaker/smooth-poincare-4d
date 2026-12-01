"""Integral Fox tests of the marked meridian model, before any handle slide."""
from hashlib import sha256
import json
from pathlib import Path

from sympy import ZZ, zeros
from sympy.matrices.normalforms import smith_normal_form


HERE = Path(__file__).resolve().parent
SOURCE = HERE.parent / "row1_lower_strip/receipt.json"


def reduced_group(chart, keep):
    # The equality relations identify old edge colors along every overpass and
    # across crossings erased by deletion. Each surviving underpass gives one
    # Fox relation. Components free of underpasses retain a color generator.
    active = {}
    for slot in keep:
        for label, s in chart["component_entries_by_live_slot"][slot]:
            active[label, s] = active[label, (s + 2) % 4] = slot
    parents = {}
    rows = []
    def root(x):
        parents.setdefault(x, x)
        while parents[x] != x:
            x = parents[x]
        return x

    for label, edges in zip(chart["crossing_labels"], chart["pd"], strict=True):
        over = (label, 1) in active
        under = (label, 0) in active
        if over:
            parents[root(edges[3])] = root(edges[1])
        if under and not over:
            parents[root(edges[2])] = root(edges[0])
        if under and over:
            rows.append((edges[0], edges[1], edges[2]))
            root(edges[0])
            root(edges[2])
    gens = sorted({root(g) for g in parents})
    assert gens
    # Kill one color to split off the constant-color free summand.
    reduced = zeros(len(rows), len(gens) - 1)
    cols = {g: j for j, g in enumerate(gens[1:])}
    for i, (a, b, c) in enumerate(rows):
        for g, coeff in ((a, 1), (b, -2), (c, 1)):
            k = root(g)
            if k in cols:
                reduced[i, cols[k]] += coeff
    diagonal = smith_normal_form(reduced, domain=ZZ)
    factors = [abs(int(diagonal[i,i])) for i in range(min(diagonal.shape)) if diagonal[i,i]]
    return {"retained_crossings": len(rows), "color_arcs": len(gens),
            "reduced_free_rank": reduced.cols - len(factors),
            "torsion_invariant_factors": [x for x in factors if x > 1]}


def controls():
    # Two closed strands of a 2-braid with two equal crossings, then its mirror.
    negative = {"crossing_labels": [0,1], "pd": [[0,3,1,2],[2,1,3,0]],
                "component_entries_by_live_slot": [[[0,0],[1,1]],[[0,1],[1,0]]]}
    positive = dict(negative, pd=[r[1:]+r[:1] for r in negative["pd"]],
                    component_entries_by_live_slot=[[(c,(s-1)%4) for c,s in comp]
                                                    for comp in negative["component_entries_by_live_slot"]])
    # Two disjoint one-crossing unknot curls retain their respective colors.
    unlink = {"crossing_labels": [0,1], "pd": [[0,0,1,1],[2,2,3,3]],
              "component_entries_by_live_slot": [[[0,0],[0,1]],[[1,0],[1,1]]]}
    out = {k:reduced_group(data,(0,1)) for k,data in
           (("Hopf", positive), ("mirror_Hopf", negative), ("two_split_unknots", unlink))}
    for k in ("Hopf","mirror_Hopf"):
        assert out[k]["torsion_invariant_factors"] == [2] and not out[k]["reduced_free_rank"]
    assert not out["two_split_unknots"]["torsion_invariant_factors"] and out["two_split_unknots"]["reduced_free_rank"] == 1
    return out


if __name__ == "__main__":
    record = json.loads(SOURCE.read_bytes())
    assert record["ordered_components"] == ["U0","U1","U2","m","gamma_u","gamma_l"]
    chart = record["chart_in_raw_slots_and_inherited_printed_arrows"]
    print(json.dumps({"task": "SSR-E03cf", "intended_author": "Edward B. Baker III",
                      "assistance": "OpenAI Codex", "date": "2026-11-30",
                      "actual_serving_telemetry": "unavailable", "baseline": "8b71c689c1c9",
                      "source_sha256": sha256(SOURCE.read_bytes()).hexdigest(), "controls": controls(),
                      "with_U2": reduced_group(chart,(0,1,2,4)),
                      "without_U2": reduced_group(chart,(0,1,4))}, indent=2))
