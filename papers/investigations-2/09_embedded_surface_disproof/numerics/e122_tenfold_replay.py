"""Replay the tenfold filling witnesses with the frozen E107 raw parser."""

from hashlib import sha256
import json
from pathlib import Path
import runpy


HERE = Path(__file__).resolve().parent
READER = "e107_fivefold.py"
WITNESS = "e122_tenfold.json"
FROZEN = {
    READER: "1bcc8fd6c219f87e5e1dea00c7eb1b82efe7d43693d068df8b0b7a7acf1a78fd",
    WITNESS: "ca934665f7634611e7674a605c84017fb5e6a65a4ba8aa7f7c18264119ca25f1",
}
DEGREE = 10
IDENTITY = (0, 1, 2)


def lift(word, start, shift):
    sheet = start
    edges = []
    for arc, sign in word:
        assert sign in (-1, 1)
        if sign == -1:
            sheet = (sheet - shift[arc]) % DEGREE
        edges.append((arc, sheet, sign))
        if sign == 1:
            sheet = (sheet + shift[arc]) % DEGREE
    assert sheet == start
    return edges


def replay():
    contents = {}
    for name, digest in FROZEN.items():
        contents[name] = (HERE / name).read_bytes()
        assert sha256(contents[name]).hexdigest() == digest
    reader = runpy.run_path(str(HERE / READER))
    raw = reader["read"](reader["CHART"])
    sign, owner, cycles, incoming, over, shift = reader["raw_incidence"](raw)
    phases, linking, _ = reader["phase_data"](sign, owner, cycles, shift)
    witness = json.loads(contents[WITNESS])
    assert witness["chart_sha256"] == reader["FROZEN"][reader["CHART"]]
    assert witness["degree"] == DEGREE and witness["field"] == 3
    assert witness["axis"] == "U1" and witness["rim"] == "U2"
    assert witness["initial_outgoing_arcs"] == reader["STARTS"]
    assert witness["digit_rule"] == "t + 3*bit for x -> (-1)^bit x+t over F3"
    assert witness["positive_generator_index"] == "sheet before traversing the positive meridian"
    arcs = witness["arc_order"]
    assert len(arcs) == len(set(arcs)) == 128 and set(arcs) == set(sign)
    equations = [lift(((over[k], -e), (incoming[k], 1), (over[k], e), (k, -1)), j, shift)
                 for k, e in sign.items() for j in range(DEGREE)]
    rim_word = [(over[k], sign[k])
                for k, s in reader["successive_visits"](cycles["U2"], reader["STARTS"]["U2"])
                if s % 2 == 0]
    longitude = lift(rim_word, 0, shift)
    assert len(equations) == 1280 and len(longitude) == 13
    tree = {(reader["STARTS"]["U1"], j) for j in range(DEGREE - 1)}
    records = []
    possibilities = {(0, 4), (0, 9), (4, 5), (5, 9)}
    for case in witness["cases"]:
        rows = case["arc_images"]
        assert len(rows) == len(arcs) and all(len(row) == DEGREE for row in rows)
        table = {}
        for arc, row in zip(arcs, rows):
            for j, encoded in enumerate(row):
                bit, offset = divmod(int(encoded), 3)
                assert bit in (0, 1)
                table[arc, j] = tuple(((-1) ** bit * x + offset) % 3 for x in IDENTITY)
        image = reader["image"]
        assert all(image(word, table) == IDENTITY for word in equations)
        assert all(table[edge] == IDENTITY for edge in tree)
        old_dots = tuple(case["old_dot_fill"])
        assert old_dots in possibilities and case["trefoil_middle"] == 0
        possibilities.remove(old_dots)
        fills = {"U0": old_dots, "m": (9, 0, 1), "gamma_u": (0,)}
        filled_edges = {(arc, (phase + j) % DEGREE)
                        for name, sheets in fills.items() for j in sheets
                        for arc, phase in phases[name].items()}
        assert len(filled_edges) == 202 and filled_edges.isdisjoint(tree)
        assert all(table[edge] == IDENTITY for edge in filled_edges)
        output = image(longitude, table)
        epsilon, translation = case["longitude"]
        assert epsilon == 1 and translation in (1, 2)
        assert output == tuple((x + translation) % 3 for x in IDENTITY)
        records.append({"filled_sheets": fills, "longitude_permutation_on_0_1_2": output,
                        "relators_checked": len(equations), "tree_edges_checked": len(tree),
                        "filled_edges_checked": len(filled_edges)})
    assert possibilities == {(0, 9)}
    return {"packet": "E122 independent replay", "baseline": "726be8d23549", "date": "2026-12-01",
            "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
            "actual_serving_model_and_effort": "unavailable",
            "input_sha256": FROZEN | {reader["CHART"]: witness["chart_sha256"]},
            "degree": DEGREE, "signed_intersection_ledger_of_R0_by_lift": linking,
            "witnesses": records, "remaining_old_dot_pair_modulo_10": sorted(possibilities)}


if __name__ == "__main__":
    print(json.dumps(replay(), indent=2, sort_keys=True))
