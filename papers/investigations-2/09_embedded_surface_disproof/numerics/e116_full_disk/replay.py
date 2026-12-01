"""Verify the full six-component nine-hit graph of E116."""

from collections import Counter
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import runpy

HERE = Path(__file__).resolve().parent
MOVIE = runpy.run_path(str(HERE.parent / "e106_joint_redraw/replay.py"))
NAMES = MOVIE["NAMES"]
SOURCE, DIGEST = MOVIE["SOURCE"], MOVIE["DIGEST"]
start_charts, reidemeister, detour, connected, cut_sides, rotate = (
    MOVIE[name] for name in ("start_charts", "reidemeister", "detour", "connected", "cut_sides", "rotate")
)


def directed_edge(diagram, raw):
    a, b = tuple(map(tuple, raw))
    assert diagram.mate[a] == b
    return (b, a) if a in diagram.inwards() else (a, b)


def marked_transport(source, charts):
    original, after_bigon, final = charts
    assert len(source["material"]) == source["inverse_on_named_sites"] == 21
    marks = []
    for row in source["material"]:
        name = row["name"]
        raw_edge = row.get("edge", row.get("edge_from_old_germ"))
        if raw_edge is None:
            marks.append({"name": name, "carried_seam": row["seam"], "coordinate": row["seam_fraction"]})
            continue
        a, b = tuple(map(tuple, raw_edge))
        fraction = Fraction(*row.get("fraction_from_first_dart", row.get("fraction")))
        assert original.mate[a] == after_bigon.mate[a] == b
        if final.mate[a] != b:
            assert name == "disk-1" and (a, b) == ((29, 2), (35, 0))
            # Place the new projection crossing at the old midpoint.
            middle = final.mate[a]
            a = rotate(middle, 2)
            assert final.mate[a] == b and fraction > Fraction(1, 2)
            fraction = 2 * fraction - 1
        marks.append({"name": name, "final_edge": [a, b], "fraction": [fraction.numerator, fraction.denominator]})
    assert {m["name"] for m in marks} == {m["name"] for m in source["material"]}
    rails = {}
    for name, edges in source["rails_from_foot1_to_foot2_including_belt_crossings"].items():
        assert all(directed_edge(chart, edge) == directed_edge(original, edge)
                   for chart in charts[1:] for edge in edges)
        rails[name] = [directed_edge(final, edge) for edge in edges]
    for foot in source["feet"]:
        for junction in foot["junctions"]:
            edge = junction["edge_from_old_germ"]
            assert all(directed_edge(chart, edge) == directed_edge(original, edge) for chart in charts[1:])
    return marks, rails


def verify_disk(diagram, levels, rails):
    sides, sizes = cut_sides(diagram)
    rim = {label for label, _ in diagram.words[2]}
    assert len(rim) == len(diagram.words[2])
    edges = [(i, a, b) for i, word in enumerate(diagram.words) if i != 2
             for a, b in zip(word, word[1:] + word[:1])
             if sides[rotate(a, 2)] == "left"]
    vertices = {d for _, a, b in edges for d in (a, b)}
    assert set(levels) == vertices and all(levels.values())
    for dart, level in levels.items():
        label, slot = dart
        if label in rim:
            assert (level > 0) == bool(slot % 2)
        else:
            other, = (e for e in vertices if e[0] == label and e != dart)
            assert (level > levels[other]) == bool(slot % 2)
    hits = [(NAMES[i], rotate(a, 2), b, 1 if levels[b] > 0 else -1)
            for i, a, b in edges if levels[a] * levels[b] < 0]
    assert Counter(kind for kind, _, _, _ in hits) == {"U0": 2, "m": 4, "gamma_u": 3}
    assert sorted(s for kind, _, _, s in hits if kind == "U0") == [-1, 1]
    assert sorted(s for kind, _, _, s in hits if kind == "m") == [-1, -1, 1, 1]
    assert sorted(s for kind, _, _, s in hits if kind == "gamma_u") == [-1, -1, 1]
    assert all((a, b) in rails[name] for name, a, b, _ in hits if name == "U0")
    assert all(sides[rotate(d, 2)] == "left" for i in (1, 5) for d in diagram.words[i])
    return {"faces_by_side": sizes, "side": "left", "signed_hits_departure_to_arrival": hits,
            "U0_hits_both_on_original_rail": True, "U1_and_gamma_l_hits": [0, 0]}


def main():
    raw_source = SOURCE.read_bytes()
    raw_witness = (HERE / "witness.json").read_bytes()
    assert sha256(raw_source).hexdigest() == DIGEST
    source = json.loads(raw_source)
    witness = json.loads(raw_witness)
    original, _ = start_charts()
    assert len(original.signs) == 128 and all(original.words)
    deletion, raw_detour = witness["moves"]
    after_bigon, first = reidemeister(original, tuple(map(tuple, deletion)))
    assert len(after_bigon.signs) == 126
    kind, slot, interval, route = raw_detour
    assert kind == "detour" and slot == 3
    final, second = detour(after_bigon, slot, tuple(map(tuple, interval)), tuple(map(tuple, route)))
    assert len(final.signs) == 126 and all(final.words)
    for chart in (original, after_bigon, final):
        assert connected(chart.mate) and len(chart.faces(-1)) == len(chart.signs) + 2
    assert final.words == tuple(tuple(map(tuple, w)) for w in witness["final_words"])
    assert source["framed_attaching_curves"] == [["m", 3], ["gamma_u", 0], ["gamma_l", 0]]
    assert source["handle_counts"] == [1, 3, 3, 0, 1]
    assert {row["component"]: row["crossing_free_at_saved_move"]
            for row in source["cap_slots"]} == {"U0": 9, "U1": 5, "U2": 8}
    marks, rails = marked_transport(source, (original, after_bigon, final))
    disk = verify_disk(final, {tuple(d): z for d, z in witness["height_levels_on_left"]}, rails)
    receipt = {
        "task": "E116", "date": "2026-12-01", "baseline": "726be8d",
        "intended_author": "Edward B. Baker III", "assistance": "OpenAI Codex",
        "actual_serving_model_and_effort": "unavailable", "source_sha256": DIGEST,
        "witness_sha256": sha256(raw_witness).hexdigest(), "components": NAMES,
        "movie": [{"move": "II", **first}, {"move": "detour", **second}],
        "crossings": [128, 126, 126], "material": marks,
        "rails_in_printed_direction": rails, "seams": source["feet"],
        "framed_attaching_curves": source["framed_attaching_curves"],
        "cap_slots": source["cap_slots"], "handle_counts": source["handle_counts"],
        "closing_4_handle": source["closing_4_handle"], "left_disk": disk,
    }
    print(json.dumps(receipt, separators=(",", ":")))


if __name__ == "__main__":
    main()
