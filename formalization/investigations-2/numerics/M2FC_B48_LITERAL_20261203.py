"""Reconstruct and audit the signed B48 twist on the full physical presentation.

3 December 2026, prepared for Edward B. Baker III with OpenAI Codex assistance.
Fixed M2F-C R15 E packet on 2bf2fe8f26d5. Serving variant and realized effort
are unavailable. The signed geometric input is the master B48 material freeze.
"""

import argparse
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys

SCIENCE = Path(__file__).resolve().parents[3] / "papers" / "master-2" / "numerics"
sys.path.insert(0, str(SCIENCE))

from m2c_e64_peripheral import diagram_and_tape, presentation, reduce_text
from m2c_e80_replay import (
    IDENTITY,
    INDEX,
    MARKED,
    PALETTE,
    chronological_lift,
    compose,
    digest,
    generated_group,
    inverse,
    one_line,
    order,
    word_image,
)

OLD_LIFT_FILE = "3e1eb0a161cb341a21f5461a8194302de4013a9482d915fdd1de5679dcc86422"
LEAD_RECEIPT = SCIENCE / "m2c_b48_twist.json"
LEAD_ASSIGNMENT = "be30b7c8e4bde59262eb1a5420592010954048528fb8b8fb8a4d5bcdd92781bc"
LEAD_LIFT = "83b4f2ff330193aa35a304ea5463e19957f18b63efe35e3d330b02255a203d51"
B48_MARKED = "f02d76acdf5bbf20240c3c0297bcf56e26b863a673e045f222fca0c507693a9d"
STATION_PREFIX = [["B", "R", -1], ["A", "L", -1], ["B", "L", -1]]
TWIST_ROWS = {
    1: [[-37, 36, 35, -36], [-38, 37, 36, -37]],
    -1: [[-37, -35, 36, 35], [-38, -37, 35, 37]],
}


def old_export():
    raw = subprocess.check_output([sys.executable, "-B", SCIENCE / "m2c_b44_exterior.py", "--export"])
    exported = json.loads(raw)
    assert digest(exported["marked"]) == MARKED
    return exported


def signed_splice(movie, turn):
    """Use the two quarter-turn crossings, ordering their high rails and signs."""
    # For theta=-2*pi*turn*s, eta=u*sin(theta) and d(xi)/ds=2*pi*turn*eta.
    # At each crossing the high rail has eta=+b, so its exponent is turn.
    first, second = ("A", "B") if turn == 1 else ("B", "A")
    splice = [[first, second, turn], [second, first, turn]]
    (index,) = (i for i, event in enumerate(movie) if event[:2] == ["crossings", "station 1"])
    kind, name, crossings = movie[index]
    assert crossings[:3] == STATION_PREFIX and crossings[3:5] == [[0, "A", 1], [0, "B", 1]]
    return movie[:index] + [[kind, name, crossings[:3] + splice + crossings[3:]]] + movie[index + 1:]


def reconstruct(exported, turn=1):
    assert turn in TWIST_ROWS
    old = exported["marked"]
    tracks = range(31)
    old_relators, old_slopes, old_root, _ = presentation(old["movie"], tracks)
    assert (old_relators, old_slopes, old_root) == (
        old["movie_relators"], old["inverse_product_longitudes"], old["root_meridian"]
    )
    movie = signed_splice(old["movie"], turn)
    rows, slopes, root, refilling = presentation(movie, tracks)
    assert root == old_root == 32
    assert old["initial_holes"] == [1, 2]
    assert len(rows) == len(refilling) == 16283 and list(map(len, slopes)) == [1494, 193]
    assert rows[:3] == old_relators[:3] and rows[3:5] == TWIST_ROWS[turn]
    rail_a, rail_b = (37, 38) if turn == 1 else (38, 37)
    assert rows[5:7] == [[-39, rail_a, 1, -rail_a], [-40, rail_b, 39, -rail_b]]
    assert old_slopes[0][-2:] == [36, 35] and slopes[0][-2:] == [rail_b, rail_a]
    names = old["generator_names"]
    inserted_names = ["crossing A/B", "crossing B/A"]
    marked = {
        "initial_holes": [1, 2],
        "root_meridian": root,
        "generator_names": names[:36] + inserted_names[::turn] + names[36:],
        "movie_relators": rows,
        "inverse_product_longitudes": slopes,
        "movie": movie,
    }
    if turn == 1:
        assert digest(marked) == B48_MARKED
    assert refilling[1] == "x" and refilling[2] == "y" and refilling[root] == ""
    pd, hole_edges, root_edge, tape, _ = diagram_and_tape(movie, tracks)
    _, _, _, old_tape, _ = diagram_and_tape(old["movie"], tracks)
    assert len(pd) == 16222 and len(tape) == 1687 and tape == old_tape and reduce_text(tape) == "y"
    geometry = {
        "pd_sha256": digest(pd),
        "hole_edges_xy": hole_edges,
        "root_edge": root_edge,
        "based_ambient_longitude": reduce_text(tape),
        "ambient_longitude_tape_sha256": sha256(tape.encode()).hexdigest(),
    }
    return marked, geometry


def indexed_values(marked, colors):
    """Seed signed cups, then solve each literal defining crossing equation."""
    assert len(colors) == 61 and all(type(i) is int and 0 <= i < 60 for i in colors)
    names = marked["generator_names"]
    cups = [i for i, name in enumerate(names, 1) if name.startswith("cup ")]
    assert cups[:2] == [32, 33] and len(cups) == 30
    values = {i: PALETTE[color] for i, color in enumerate(colors[30:], 1)}
    values[32] = PALETTE[colors[0]]
    values.update((i, inverse(PALETTE[color])) for i, color in zip(cups[1:], colors[1:30], strict=True))
    for word in marked["movie_relators"]:
        if len(word) == 4:
            new, by, old, undo = word
            assert by == -undo and new < 0 and -new not in values
            values[-new] = word_image((by, old, undo), values)
    assert set(values) == set(range(1, len(names) + 1))
    return values


def audit(marked, colors):
    rows = marked["movie_relators"]
    slopes = marked["inverse_product_longitudes"]
    values = indexed_values(marked, colors)
    roots, tracks = ([PALETTE[i] for i in part] for part in (colors[:30], colors[30:]))
    assert values == chronological_lift(marked, roots, tracks)
    lift = [INDEX[values[i]] for i in range(1, len(values) + 1)]
    fails = [i for i, word in enumerate(rows, 1) if word_image(word, values) != IDENTITY]
    fillings = [INDEX[word_image(word, values)] for word in slopes]
    report = {
        "seed": [lift[i - 1] for i in (32, 1, 2)],
        "positive_meridian": one_line(values[32]),
        "positive_meridian_order": order(values[32]),
        "axis": one_line(word_image([36, 35], values)),
        "axis_order": order(word_image([36, 35], values)),
        "movie_relations_checked": len(rows),
        "failed_movie_relators_1_based": fails,
        "inverse_product_longitudes": fillings,
        "filled_relations_checked": len(rows) + len(slopes),
        "ordered_lift_sha256": digest(lift),
    }
    if not fails and fillings == [0, 0]:
        report["image_order"] = len(generated_group(set(values.values())))
    return report, lift


def q1_only_repair(marked, seed_rows):
    """Vary exactly q1 in its 20-element class, leaving all other entries fixed."""
    rows = marked["movie_relators"]
    slopes = marked["inverse_product_longitudes"]
    report = []
    for colors in seed_rows:
        h = PALETTE[colors[0]]
        conjugates = {INDEX[compose(compose(by, h), inverse(by))] for by in PALETTE}
        assert len(conjugates) == 20
        first_cap_pass = []
        filled_pass = []
        first_cap = next(word for word in rows if len(word) == 2)
        for q1 in sorted(conjugates):
            candidate = colors[:1] + [q1] + colors[2:]
            values = indexed_values(marked, candidate)
            if word_image(first_cap, values) == IDENTITY:
                first_cap_pass.append(q1)
                if all(word_image(word, values) == IDENTITY for word in rows + slopes):
                    filled_pass.append(q1)
        report.append({"q1_choices": len(conjugates), "first_cap_pass": first_cap_pass,
                       "filled_pass": filled_pass})
    return report


def read_assignment(path):
    path = Path(path)
    candidate = json.loads(path.read_text())
    pinned_receipt = path.resolve() == LEAD_RECEIPT.resolve()
    if pinned_receipt or (isinstance(candidate, dict) and "followup" in candidate):
        (row,) = (row for row in candidate["followup"] if row["seed"] == [1, 2, 0] and "assignment" in row)
        if pinned_receipt:
            assert digest(row["assignment"]) == LEAD_ASSIGNMENT
            assert row["check"]["indexed_lift_sha256"] == LEAD_LIFT
        return row["assignment"]
    return candidate["assignment"] if isinstance(candidate, dict) else candidate


def extract(candidate):
    """Return signed movie words, two slope words and the ordered palette lift."""
    if isinstance(candidate, (str, Path)):
        candidate = read_assignment(candidate)
    marked, _ = reconstruct(old_export())
    report, lift = audit(marked, candidate)
    if report["failed_movie_relators_1_based"] or report["inverse_product_longitudes"] != [0, 0]:
        raise ValueError("Candidate fails the complete filled B48 presentation")
    if digest(candidate) == LEAD_ASSIGNMENT:
        assert report["ordered_lift_sha256"] == LEAD_LIFT
        assert report["positive_meridian_order"] == 3 and report["image_order"] == 60
    return marked["movie_relators"], marked["inverse_product_longitudes"], lift


def extract_witness():
    """Return the pinned lead witness in the public B46 audit input format."""
    return extract(LEAD_RECEIPT)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--candidate", type=Path, default=LEAD_RECEIPT,
                        help="JSON array or object with the 61-color assignment (default: pinned lead witness)")
    parser.add_argument("--export", action="store_true", help="emit the full marked presentation and candidate lift")
    args = parser.parse_args()
    exported = old_export()
    marked, geometry = reconstruct(exported)
    witness_file = (SCIENCE / "m2c_b46_two_lifts.json").read_bytes()
    assert sha256(witness_file).hexdigest() == OLD_LIFT_FILE
    b46 = json.loads(witness_file)
    seed_rows = [b46["assignment"], b46["independent_lift"]["assignment"]]
    old_audits = [audit(exported["marked"], colors)[0] for colors in seed_rows]
    assert all(row.get("image_order") == 60 for row in old_audits)
    changed_audits = [audit(marked, colors)[0] for colors in seed_rows]

    colors = read_assignment(args.candidate)
    candidate, lift = audit(marked, colors)
    mutated = {i: PALETTE[color] for i, color in enumerate(lift, 1)}
    mutated[37] = PALETTE[(lift[36] + 1) % len(PALETTE)]
    assert word_image(TWIST_ROWS[1][0], mutated) != IDENTITY
    negative, negative_geometry = reconstruct(exported, turn=-1)
    assert negative_geometry["ambient_longitude_tape_sha256"] == geometry["ambient_longitude_tape_sha256"]
    on_restoration, _ = audit(exported["marked"], colors)
    on_negative, _ = audit(negative, colors)
    if digest(colors) == LEAD_ASSIGNMENT:
        assert candidate["ordered_lift_sha256"] == LEAD_LIFT
        for row in (candidate, on_restoration, on_negative):
            assert not row["failed_movie_relators_1_based"] and row["inverse_product_longitudes"] == [0, 0]
            assert row["axis_order"] == 1 and row["positive_meridian_order"] == 3 and row["image_order"] == 60
    output = {
        "old_marked_sha256": MARKED,
        "new_marked_sha256": digest(marked),
        "new_generator_count": len(marked["generator_names"]),
        "signed_splice_rows": TWIST_ROWS[1],
        "slope_word_lengths": list(map(len, marked["inverse_product_longitudes"])),
        "slope_word_sha256": list(map(digest, marked["inverse_product_longitudes"])),
        "changed_generator_37_breaks_row": 4,
        "native_marking": geometry,
        "old_b46_controls": old_audits,
        "same_assignments_on_twist": changed_audits,
        "q1_only_repair": q1_only_repair(marked, seed_rows),
        "candidate": {
            "assignment_sha256": digest(colors),
            "on_positive_twist": candidate,
            "on_restoration": on_restoration,
            "on_negative_twist": on_negative,
            "negative_marked_sha256": digest(negative),
            "negative_slope_word_sha256": list(map(digest, negative["inverse_product_longitudes"])),
        },
    }
    if args.export:
        output.update(marked=marked, lift=lift)
    print(json.dumps(output, separators=(",", ":") if args.export else None,
                     indent=None if args.export else 2))


if __name__ == "__main__":
    main()
