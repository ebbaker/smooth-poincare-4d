"""SSR-E03ao static crossing visits and corner parity on the move-9 prefix."""

from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import runpy


BASE = Path(__file__).resolve().parent.parent
INPUTS = {
    "row1_move9_faces/word.json":
        "2fd2f232ce7fad5bf6954982b0d678c4b0fa149be0d59888010e8d5275e32205",
    "row1_move9_check/receipt.json":
        "d612d8759dc0c83bf89a907f885532f48de30aff7d76385f9d93f997b2598292",
    "row1_move3_search/search.py":
        "271706d4a23455759b84ee9d0766addd78b32debf25deb28245e8f1803e07249",
}
SIDES = ((25, 0, 0, 2), (35, 2, 25, 1), (0, 1, 35, 3))
# Each pair lists the full slots on the two sides at that corner.
INCIDENCE = {25: ((1, 0), (2, 1)), 35: ((2, 2), (3, 3)), 0: ((3, 1), (1, 2))}
TOGGLES = {label: [int(i in {x for x, _ in pairs}) for i in (1, 2, 3)]
           for label, pairs in INCIDENCE.items()}
HEIGHTS = ("under", "over")
GAMMA = 4


def read_inputs():
    source = {}
    for file, expected in INPUTS.items():
        content = (BASE / file).read_bytes()
        assert sha256(content).hexdigest() == expected, file
        if file.endswith(".json"):
            source[file] = json.loads(content)
    return source


def show(dart):
    return list(divmod(dart, 4))


def pack(dart):
    return 4 * dart[0] + dart[1]


def gamma_visit(raw, arrows, dart):
    other_branch = raw["rotate"](dart, 1)
    if abs(arrows[other_branch]) != GAMMA:
        return None
    return {
        "side_visit": show(dart),
        "gamma_signed_crossing": raw["crossing_sign"](arrows, dart & ~3),
        "gamma_height": HEIGHTS[other_branch % 2],
    }


def side_count(raw, level, convention, pure):
    twins, arrows = raw["initial"](level[f"endpoint_{convention}"])
    projection = level["pure_projection"][f"stage_to_{convention}_chart"]
    assert {label for _, label, _ in projection} == pure
    assert all(offset == 0 for _, _, offset in projection)
    retained = {4 * label for label in pure}
    sides = []
    for i, ((c, s, d, t), subedges) in enumerate(zip(
            SIDES, level[f"side_subedges_{convention}"], strict=True)):
        start, finish = 4 * c + s, 4 * d + t
        path, last = raw["side"](twins, start, retained)
        assert last == finish and list(map(show, path)) == subedges
        color = (2, -1, 2)[i]
        assert all(arrows[x] == color for x in path)
        gamma = []
        for subedge in path[:-1]:
            visit = gamma_visit(raw, arrows, twins[subedge])
            if visit is not None:
                gamma.append(visit)
        heights = {height: sum(x["gamma_signed_crossing"] for x in gamma if x["gamma_height"] == height)
                   for height in HEIGHTS}
        sides.append({"visits": gamma, "count": len(gamma), "parity": len(gamma) % 2,
                      "signed_sum": sum(heights.values()), "signed_by_gamma_height": heights})
    for label, incidences in INCIDENCE.items():
        darts = [4 * label + slot for _, slot in incidences]
        assert {d % 2 for d in darts} == {0, 1}
        components = {abs(arrows[d]) for d in darts}
        assert components == ({2} if label == 0 else {1, 2})
    return sides


def height_cases(raw, chart, final):
    _, arrows = raw["initial"](chart)
    start = [final[1]["signed_by_gamma_height"][height] for height in HEIGHTS]
    assert start == [1, 1]
    answer = {}
    for corner, i1_side in ((25, 0), (35, 2)):
        assert final[i1_side]["signed_by_gamma_height"] == {"under": 0, "over": 0}
        i0_is_over = abs(arrows[4 * corner + 1]) == 1
        placements = [(0, 0), (1, 1), (0, 1) if i0_is_over else (1, 0)]
        possibilities = set()
        for (a, b), (c, d) in product(placements, repeat=2):
            # Each side receives a signed increment of magnitude one per event.
            for delta_a, delta_b, delta_c, delta_d in product((-1, 1), repeat=4):
                i0 = start.copy()
                i1 = [0, 0]
                i0[a] += delta_a
                i0[c] += delta_c
                i1[b] += delta_b
                i1[d] += delta_d
                if i0 == i1 == [0, 0]:
                    possibilities.add(tuple(sorted(((HEIGHTS[a], HEIGHTS[b]),
                                                    (HEIGHTS[c], HEIGHTS[d])))))
        pair, = possibilities
        required = "over" if corner == 25 else "under"
        assert all(i1 == required for _, i1 in pair)
        answer[corner] = {"I0_is_over_I1": i0_is_over, "gamma_heights_vs_I0_then_I1": pair}
    return answer


def endpoint_triangles(raw, level, pure):
    twins, arrows = raw["initial"](level["endpoint_raw"])
    faces = {frozenset(face) for face in raw["walk_faces"](twins)}
    legal = []
    for face in level["exterior_faces_raw"]:
        darts = tuple(map(pack, face))
        assert frozenset(darts) in faces
        if raw["normalize_triangle"](darts) is None:
            continue
        labels = {d // 4 for d in darts}
        if labels <= pure:
            continue
        heights = {}
        for label in labels:
            base = 4 * label
            colors = [abs(arrows[base + parity]) for parity in range(2)]
            if GAMMA in colors:
                other = colors[1 - colors.index(GAMMA)]
                heights[other] = HEIGHTS[colors.index(GAMMA)]
        legal.append({"raw_face": face, "gamma_heights_by_component_code": heights})
    assert legal == [{"raw_face": [[25, 1], [44, 1], [39, 0]],
                      "gamma_heights_by_component_code": {1: "under", 2: "under"}}]
    return legal


def main():
    inputs = read_inputs()
    raw = runpy.run_path(str(BASE / "row1_move3_search/search.py"))
    producer = inputs["row1_move9_faces/word.json"]["certificate"]
    independent = inputs["row1_move9_check/receipt.json"]
    assert independent["exact_production_chart_agreement"]
    levels = producer["levels"]
    pure = {label for _, label, _ in levels[0]["pure_projection"]["stage_to_raw_chart"]}
    rows = []
    for i, (level, other) in enumerate(zip(levels, independent["levels"], strict=True)):
        assert raw["initial"](other["normalized_chart"]) == raw["initial"](level["endpoint_normalized"])
        counts = {chart: side_count(raw, level, chart, pure) for chart in ("raw", "normalized")}
        for a, b in zip(counts["raw"], counts["normalized"], strict=True):
            assert {k: v for k, v in a.items() if k != "visits"} == {
                k: v for k, v in b.items() if k != "visits"}
        rows.append({"level": i, "crossings": level["crossings"], "sides": counts})
    assert len(rows) == 8
    visits = [[side["count"] for side in row["sides"]["raw"]] for row in rows]
    assert visits == [[0, 2, 0], [1, 1, 0], [1, 1, 0], [1, 1, 0],
                      [0, 2, 0], [0, 2, 0], [0, 2, 0], [0, 2, 0]]

    # Any future clean triangle has zero side parity. Check every possible
    # parity triple of the three retained corner event totals.
    valid = []
    for counts in product((0, 1), repeat=3):
        delta = [sum(count * toggle[i] for count, toggle in zip(counts, TOGGLES.values(), strict=True)) % 2
                 for i in range(3)]
        if delta == [0, 0, 0]:
            valid.append(counts)
    assert valid == [(0, 0, 0), (1, 1, 1)]
    print(json.dumps({
        "packet": "SSR-E03ao",
        "request_checkout": "2fe7e3148bd4",
        "input_sha256": INPUTS,
        "component_codes": {"I0": 1, "I1": 2, "m": 3, "gamma_u": 4},
        "incident_sides_and_slots_at_corner": INCIDENCE,
        "gamma_corner_parity_toggles": TOGGLES,
        "possible_corner_event_parities": valid,
        "same_corner_two_event_height_constraints": height_cases(
            raw, levels[-1]["endpoint_raw"], rows[-1]["sides"]["raw"]),
        "eligible_endpoint_exterior_triangles": endpoint_triangles(raw, levels[-1], pure),
        "visits_by_level": visits,
        "levels": rows,
    }, indent=1))


if __name__ == "__main__":
    main()
