"""Restore the upper saddle to the capped old-dot comparison."""

from hashlib import sha256
from itertools import combinations
import json
from pathlib import Path
import runpy


BASE = Path(__file__).resolve().parents[1]
SOURCES = {
    "row1_drilled_y_dot/receipt.json":
        "d1192998da8e9d7819de03e6877ae4720b9c6c0fb07b23d88580b49ea10b785f",
    "row1_drilled_y_dot/replay.py":
        "be97aedfc82c39fdf4db8d38c047565d42b50228d31512544c95baae888cc9dc",
    "row1_move4_face_replay/receipt.json":
        "0c3df4ff655b9d172f6e03c5a3ab18542faa1b2c0ef473b92f64791a6132e06e",
    "row1_cap2_upper_disk/receipt.json":
        "9ff4512c258daf0510030e440303b305bf6f8099a2aba63a8ae7b17a55214e96",
}
PRIMES = (2, 3, 5, 7, 11, 13)


def build(sources, helpers):
    old = sources["row1_drilled_y_dot/receipt.json"]
    chart = sources["row1_move4_face_replay/receipt.json"]["spherogram_endpoint"]
    disk = sources["row1_cap2_upper_disk/receipt.json"]["full"]
    printed_signs = dict(zip(chart["crossing_labels"], chart["crossing_signs"], strict=True))
    original = [list(map(tuple, cycle)) for cycle in chart["component_entries_by_live_slot"]]
    dot, rim, _, upper = original
    assert upper == [(39,0),(40,3),(43,0),(42,1),(41,0),(44,0)]
    assert [(j,s) for j,s in old["old_positive_arc"] if j in (39,40)] == [(40,0)]
    assert [(j,s) for j,s in old["cap_reverse_rim"] if j in (43,44)] == [(44,1)]
    assert [(j,s) for j,s in old["reverse_rim"] if j in (43,44)] == [(43,3),(44,1)]
    old_puncture = disk["witnesses"][0]["punctures"][0]
    assert old_puncture["edge"] == [[40,0],[39,3]]
    heights = {tuple(visit): h for visit, h in disk["witnesses"][0]["heights"]}
    assert all(heights[visit] == -1 for visit in [(39,0),(40,3),(43,0),(44,0)])
    assert heights[40,0] == -2
    assert [[44,2],[43,3],[40,1],[39,3]] in disk["lobes"][0]["faces"]
    edges = {(tuple(a),tuple(b),name,normal) for a,b,name,normal in disk["edges"]}
    assert ((40,3),(43,0),"gamma_u",-1) in edges
    assert ((44,0),(39,0),"gamma_u",-1) in edges
    assert (39,3) in dot and (40,0) in dot
    assert [(j,s) for j,s in rim if j in (41,42,43,44)] == [(44,1),(43,3),(41,1),(42,0)]

    signs = {int(j): sign for j, sign in old["signs"].items()}
    signs.update({j: printed_signs[j] for j in (40,41,42,43,44)})
    signs.update({144: -signs[44], 243: -signs[43], 244: -signs[44]})
    base = {name: [tuple(visit) for visit in cycle]
            for name, cycle in old["diagram_component_cycles"]["trial"].items()}
    insert = helpers["insert"]
    upper = [(40,3),(243,0),(43,0),(42,1),(41,0),(44,0),(244,0),(144,0)]
    trial = {
        **base,
        "C": insert(base["C"], {(235,0): ([],[(40,0),(144,3)])}),
        "R": insert(base["R"], {(35,1): ([(44,1),(43,3)],[]),
                                  (45,3): ([(41,1),(42,0)],[])}),
        "K": insert(base["K"], {(235,3): ([],[(243,1),(244,3)])}),
        "G": upper,
    }
    normal_cycles = helpers["normal_cycles"]
    trial = normal_cycles(trial, signs)
    assert trial["G"] == upper
    assert len(trial["C"]) == len(base["C"])+2
    assert len(trial["K"]) == len(base["K"])+2
    assert len(trial["R"]) == len(base["R"])+4

    # Delete trial K, then insert the positive Hopf pair in the gap at
    # its former crossing 17. Its removed crossing on m was over.
    m = trial["m"]
    slot = m.index((17,3))
    assert m[slot-1:slot+2] == [(48,0),(17,3),(54,0)]
    control = normal_cycles({name: cyc for name,cyc in trial.items() if name != "K"}, signs)
    control["m"] = insert(control["m"], {(48,0): ([],[(301,3),(302,0)])})
    control["K"] = [(301,0),(302,3)]
    return trial, control, signs


def color_summary(cycles, keep, signs, helpers):
    sublink = helpers["normal_cycles"]({k: cycles[k] for k in keep}, signs)
    signs = dict(signs)
    for i, cycle in enumerate(sublink.values(), 1):
        if not any(not slot % 2 for _,slot in cycle):
            # Install a harmless type-I curl to give an over-only or
            # isolated component a Wirtinger generator.
            signs[400+i] = 1
            cycle[:0] = [(400+i,0), (400+i,3)]
    relations, _ = helpers["wirtinger"](sublink, signs)
    matrix = helpers["fox_matrix"](relations, dict.fromkeys(keep, -1))
    nullities = [helpers["modular_nullity"](matrix, p) for p in PRIMES]
    cofactor = helpers["determinant"]([row[:-1] for row in matrix[:-1]])
    return {"matrix_size": len(matrix), "absolute_fox_cofactor": cofactor,
            "nullities": nullities, "colorings": [p**n for p,n in zip(PRIMES,nullities)]}


def reflection_word(word, colors):
    """Compose the affine maps x -> -x+color over F_5."""
    translation, unit = 0, 1
    for j in word:
        translation = (translation + unit*colors[abs(j)]) % 5
        unit = -unit
    return [translation, unit]


def run():
    sources = {}
    for path, expected in SOURCES.items():
        blob = (BASE / path).read_bytes()
        assert sha256(blob).hexdigest() == expected
        if path.endswith(".json"):
            sources[path] = json.loads(blob)
    helpers = runpy.run_path(str(BASE / "row1_drilled_y_dot/replay.py"))
    trial, control, signs = build(sources, helpers)
    rotation = [helpers["rotation"](diagram) for diagram in (trial, control)]
    assert rotation == [[59,61],[39,41]]
    links = [helpers["linking"](diagram, signs) for diagram in (trial, control)]
    assert all(links[0].get(k, links[0].get(k[::-1])) == v for k,v in links[1].items())
    assert links[0]["mK"] == links[0]["CG"] == 1 and links[0]["RG"] == -1
    relations, _ = helpers["wirtinger"](trial, signs)
    word = [relations[j][1][0]*signs[j] for j,slot in trial["K"] if not slot % 2]
    assert word == [-42,-46,48,-8,8,4,60,22,-26]
    assert helpers["reduce_word"](word) == [-42,-46,48,4,60,22,-26]
    assert relations[17][1] == (48,"m")
    assert relations[46] == ((9,"m"),(42,"R"),-1)
    # Retain exactly the four cap-tail relations that gave g_9 before
    # restoring the upper curve. The relation at 46 now has g_42.
    old = sources["row1_drilled_y_dot/receipt.json"]["trial_relations"]
    for j in (9,26,101,102):
        assert json.loads(json.dumps(relations[j])) == old[str(j)]
    based_meridian = [-42,-46,48,46,42]

    colors = dict(zip(relations, [
        4,0,1,4,2,2,1,3,4,3,3,2,2,0,2,0,3,3,3,1,0,4,3,1,0,1,4,0,2,4,
        3,1,1,1,3,0,3,3,4,4,3,3,1,2,0,2,4,4,2,2,4,0,4,3,0,1,4,0,1,
    ], strict=True))
    assert all((2*colors[o]-colors[i]-colors[j]) % 5 == 0
               for j,((i,_),(o,_),_) in relations.items())
    peripheral_images = [reflection_word(w, colors) for w in (word,based_meridian)]
    assert peripheral_images == [[4,-1],[0,-1]]

    comparisons = {}
    for count in range(4):
        for spectator in combinations("CRG", count):
            for suffix in ("mK","K"):
                keep = "".join(spectator)+suffix
                a, b = [color_summary(d,keep,signs,helpers) for d in (trial,control)]
                match = (a["nullities"] == b["nullities"]
                         and a["absolute_fox_cofactor"] == b["absolute_fox_cofactor"])
                assert match == (keep != "CRGmK")
                comparisons[keep] = {"trial": a, "control": b}
    main = comparisons["CRGmK"]
    assert [main[k]["absolute_fox_cofactor"] for k in ("trial","control")] == [80,336]
    assert [main[k]["colorings"][2] for k in ("trial","control")] == [25,5]
    used = {j for diagram in (trial,control) for cy in diagram.values() for j,_ in cy}
    return {
        "packet": "SSR-E03dg", "baseline": "6945e9e9c890", "source_sha256": SOURCES,
        "diagram_component_cycles": {"trial": trial, "control": control},
        "signs": {j: signs[j] for j in sorted(used)}, "crossings_and_faces": rotation,
        "linking": links[0], "trial_relations": relations, "preferred_longitude": word,
        "physically_based_meridian_at_17": based_meridian,
        "mod5_d5_coloring": colors, "mod5_longitude_and_based_meridian_images": peripheral_images,
        "color_primes": PRIMES, "spectator_deletion_comparison": comparisons,
    }


if __name__ == "__main__":
    print(json.dumps(run(), indent=2))
