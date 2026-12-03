"""Freeze material portal switches above the original attaching arcs of E31."""

from fractions import Fraction
from hashlib import sha256
from itertools import combinations
import json
from pathlib import Path

from build_charts import E144, ESD, marked_edges, pin
from e111_joint_replay import rotate, words_from
from e132_portal_replay import canonical_chart, shift, signs_of

HERE = Path(__file__).resolve().parent
PARENT_HASH = "8b6776b02aaa265fbe8d9c7842fabd04985274545f9c0d3d1383540418b25a57"


def changed_chart(parent, labels):
    """Turn the four half-edges together at each selected crossing."""
    selected = set(labels)
    words = words_from(parent["component_entries_by_live_slot"])
    child = tuple(tuple(rotate(d, 1) if d[0] in selected else d for d in w) for w in words)
    signs, old_signs = signs_of(child), signs_of(words)
    assert selected <= old_signs.keys()
    assert all(s == (-old_signs[c] if c in selected else old_signs[c]) for c, s in signs.items())
    return canonical_chart(child, signs)


def boxes(parent, marked):
    chart = parent["full_chart"]
    words = words_from(chart["component_entries_by_live_slot"])
    w = shift(words[3], (70, 0))
    bodies = {"m": w[:w.index((51, 3)) + 1],
              "parallel": w[w.index((144, 1)):w.index((143, 0)) + 1]}
    protected = {frozenset(e) for e in marked_edges(marked)}
    cut = {}
    for item in parent["edge_subdivisions"]:
        edge = tuple(map(tuple, item["old_edge"]))
        for lo, hi, (x, y) in item["segments"][:-1]:
            c, s = y
            cut[c, s] = edge, Fraction(*hi)

    result = {}
    for i, name in [(1, "R"), (0, "U0")]:
        station = parent["stations"][i]
        walks = [set(map(tuple, lane)) for lane in station["walks"]]
        choices = []
        for division, gate in enumerate(station["gate_paths"]):
            gate_start = min(d[0] for d in (gate["gate_crossings"] if division == len(station["gate_paths"])-1
                                             else gate["gate_crossings"][0]))
            start = gate_start - 4*len(gate["portal_darts"])
            for step, dart in enumerate(gate["portal_darts"]):
                first = start + 4*step
                labels = tuple(range(first, first+4))
                for lane, label in enumerate(labels):
                    assert any((label, s) in walks[lane] for s in (1, 3))
                for part, body in bodies.items():
                    # The target must be four successive points on one untouched body interval.
                    for pos, visit in enumerate(body):
                        if visit[0] not in (first, first+3):
                            continue
                        strip = body[pos:pos+4]
                        order = tuple(c for c, _ in strip)
                        if order not in (labels, labels[::-1]) or any(s%2 for _, s in strip):
                            continue
                        subdivisions = [cut[d] for d in strip]
                        edge, = {e for e, _ in subdivisions}
                        if frozenset(edge) in protected:
                            continue
                        parameters = [f for _, f in subdivisions]
                        assert sorted(parameters) == parameters
                        choices.append(dict(labels=labels, raw_body=part, E142_edge=edge,
                            original_parameters=[[n.numerator,n.denominator] for n in parameters],
                            whisker_letter=division+1, portal=step+1, parent_face_dart=dart,
                            directed_old_visits=strip))
        choices.sort(key=lambda b: b["labels"][0])
        assert len(set(c for row in choices for c in row["labels"])) == 4*len(choices)
        result[name] = choices

    intervals = [(r["E142_edge"], tuple(Fraction(*n) for n in r["original_parameters"]))
                 for choices in result.values() for r in choices]
    for (e, a), (f, b) in combinations(intervals, 2):
        if e == f:
            assert a[-1] < b[0] or b[-1] < a[0]
    return result


def main():
    parent = pin(HERE / "outgoing_chart.json", PARENT_HASH)
    marked = pin(ESD / "e144_marked_gate.json", E144)
    result = boxes(parent, marked)
    print(json.dumps(dict(task="M2C-R35", E31_file_sha256=PARENT_HASH,
        old_chart_sha256=parent["full_chart_sha256"], feet=parent["framed_inverse"]["raw_trefoil_reclosure"],
        parallel_foot=parent["framed_inverse"]["parallel_reclosure"],
        stations=[dict(source=s["source_darts"], cap=s["cap_letter"], whisker=s["whisker"],
                       rail_sha256=sha256(json.dumps(s["rails"],separators=(",",":")).encode()).hexdigest())
                  for s in parent["stations"]],
        switch="At the four listed labels add one modulo four to EVERY slot; all other darts fixed.",
        combinations="All one- and two-box subsets of the indicated single whisker. The empty set is the old control.",
        **result), indent=2))


if __name__ == "__main__":
    main()
