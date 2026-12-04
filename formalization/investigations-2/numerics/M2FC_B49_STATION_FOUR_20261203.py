"""Station-four preflight on the B43 restoration, before any new ribbon.

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
Fixed formal E packet on 2bf2fe8f26d5. Serving variant and realized effort
are unavailable. Geometric marking: E88, Four old disk words, stations 1–4.

At the midpoint of edge two the disk encloses the two rails. Its positive
page product is B A, with the common lower stem and decreasing abscissa.
In chronological order the preceding events are B/R, A/L, B/L with sign -1.
If h=q0, p=q(j-1), q=qj are positive roots, their inputs are A=p, B=q^-1,
L=h^-1 and R=q. The first event fixes B. The next two conjugate both rails
by h. Thus the physical disk word has value h q^-1 p h^-1 and is killed
exactly when p=q, on arbitrary groups satisfying these signed movie words.
The solver enforces this at station 4 before any descendant-state merge.
"""

import argparse
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import tempfile

from M2FC_B48_LITERAL_20261203 import LEAD_RECEIPT, SCIENCE, audit, old_export, read_assignment
from m2c_b44_exterior import read_charts
from m2c_b45_replay import read_literal
from m2c_b48_twist import direct_input
from m2c_e80_replay import INDEX, PALETTE, digest, one_line, order, word_image

SEEDS = [(1, 2, 0), (1, 0, 2)]
SECONDS_PER_SEED = 180
TRANSITIONS_PER_SEED = 5_000_000
DISK_WORDS = [[36, 35], [523, 522], [1102, 1101], [1349, 1348]]
BASE_SOLVER = SCIENCE / "m2c_b45_seed_rows.cpp"
BASE_SOLVER_SHA256 = "3e7d915483167c799446a947921cf889b8d38539558d15a99d4e5edd32ac94be"
INSERTION = "        auto e=table.at(i,s.root,q,s.x,s.y);\n"
FILTER = "        if(i==3 && s.root!=q) return false;\n"


def disk_markings(marked, charts):
    """Check the four physical words against the actual indexed crossing rows."""
    rows = {-word[0]: word for word in marked["movie_relators"] if len(word) == 4}
    cups = [i for i, name in enumerate(marked["generator_names"], 1) if name.startswith("cup ")]
    assert marked["root_meridian"] == cups[0] == 32
    result = []
    for station, disk_word in enumerate(DISK_WORDS, 1):
        band = charts["bands"][station - 1]
        assert band["vertices_xy"][:3] == [[0, -65536], [0, -32768], [-16384, -32768]]
        edge_count = len(band["vertices_xy"]) - 1
        (offset,) = (i for i, row in enumerate(marked["movie"])
                     if row[:2] == ["crossings", f"station {station}"])
        assert marked["movie"][offset - 2:offset] == [["rename", "R", "A"], ["cup", "R", "B"]]
        crossings = marked["movie"][offset][2]
        assert crossings[:3] == [["B", "R", -1], ["A", "L", -1], ["B", "L", -1]]
        b, a = disk_word
        raw_cup = cups[station]
        initial_a = cups[0] if station == 1 else -cups[station - 1]
        assert (a, b) == (raw_cup + 2, raw_cup + 3)
        signed_rows = [rows[i] for i in range(raw_cup + 1, raw_cup + 4)]
        assert signed_rows == [
            [-raw_cup - 1, raw_cup, raw_cup, -raw_cup],
            [-a, 32, initial_a, -32],
            [-b, 32, raw_cup + 1, -32],
        ]
        time = (2 * station + Fraction(3, 2 * edge_count)) / 256
        result.append({"station": station, "midpage_time": str(time), "word": disk_word,
                       "preceding_signed_rows": signed_rows})
    return result


def literal(marked, colors):
    result, lift = audit(marked, colors)
    assert not result["failed_movie_relators_1_based"] and result["inverse_product_longitudes"] == [0, 0]
    assert result["positive_meridian_order"] == 3 and result["image_order"] == 60
    values = dict(enumerate((PALETTE[i] for i in lift), 1))
    result["disk_words"] = []
    for station, word in enumerate(DISK_WORDS, 1):
        image = word_image(word, values)
        assert (INDEX[image] == 0) == (colors[station - 1] == colors[station])
        result["disk_words"].append({"word": word, "value": one_line(image),
                                     "palette_index": INDEX[image], "order": order(image)})
    return result, lift


def terminal_readback(marked, output, seed):
    """Read emitted representatives on the full indexed presentation and literal disk."""
    terminals = [list(map(int, row.split()[1:])) for row in output if row.startswith("terminal ")]
    summary = [row for row in output if not row.startswith("terminal ")]
    assert all(len(row) == 61 and tuple(row[i] for i in (0, 30, 31)) == seed for row in terminals)
    rows = marked["movie_relators"]
    seam_count = 31
    caps = sum(len(word) == 2 for word in rows[:-seam_count])
    crossings = sum(len(word) == 4 for word in rows[:-seam_count])
    assert (crossings, caps, seam_count) == (16220, 30, 31)
    disk = DISK_WORDS[3]
    flipped_disk = [disk[0], -disk[1]]
    readback = {
        "terminal_representatives": len(terminals),
        "ordered_terminals_sha256": digest(terminals),
        "crossing_rows_per_lift": crossings,
        "cap_rows_per_lift": caps,
        "seam_rows_per_lift": seam_count,
        "literal_station_four_word": disk,
        "sign_flipped_station_four_control_word": flipped_disk,
    }
    if not terminals:
        readback.update(dict.fromkeys(("all_crossings", "all_caps", "all_seams", "all_movie",
                                       "x_slope", "y_slope", "both_slopes", "all_filled",
                                       "station_four_word_identity", "all_quotient_relators",
                                       "sign_flipped_station_four_control_failures"), 0))
        return summary, readback

    # The inherited reader asserts all defining crossings and caps for each lift.
    # It counts seams separately and calculates each appended word on the indexed lift.
    augmented = marked | {"inverse_product_longitudes": marked["inverse_product_longitudes"]
                          + [disk, flipped_disk]}
    counts, (x, y, axis, flipped) = read_literal(augmented, terminals)
    assert len(terminals) == counts["lifts"]
    assert all((color == 0) == (row[3] == row[4]) for color, row in zip(axis, terminals, strict=True))
    assert (axis == 0).all() and (flipped != 0).all()
    readback.update({
        "all_crossings": len(terminals),
        "all_caps": len(terminals),
        "all_seams": counts["all_movie"],
        "all_movie": counts["all_movie"],
        "x_slope": int((x == 0).sum()),
        "y_slope": int((y == 0).sum()),
        "both_slopes": counts["both_slopes"],
        "all_filled": counts["all_filled"],
        "station_four_word_identity": int((axis == 0).sum()),
        "all_quotient_relators": counts["all_filled"],
        "sign_flipped_station_four_control_failures": int((flipped != 0).sum()),
    })
    return summary, readback


def run_seed(binary, tape_lines, seed, marked):
    lines = tape_lines.copy()
    lines[60] = (" ".join(map(str, seed)) + "\n").encode()
    try:
        run = subprocess.run([binary, "1", "--leaves"], input=b"".join(lines), capture_output=True,
                             timeout=SECONDS_PER_SEED, check=True)
    except subprocess.TimeoutExpired as timeout:
        output = (timeout.stdout or b"").decode().splitlines()
        # Only complete lines can be replayed from interrupted output.
        if not (timeout.stdout or b"").endswith(b"\n"):
            output = output[:-1]
        output, readback = terminal_readback(marked, output, seed)
        return {"seed": seed, "status": "time_limit", "solver_output": output, "terminal_readback": readback}

    output = run.stdout.decode().splitlines()
    footer, = (row.split() for row in output if row.startswith("seed "))
    assert tuple(map(int, footer[1:4])) == seed
    counts = dict(zip(footer[4::2], map(int, footer[5::2]), strict=True))
    assert counts["transitions"] <= TRANSITIONS_PER_SEED
    output, readback = terminal_readback(marked, output, seed)
    assert readback["terminal_representatives"] == counts["leaves"]
    assert readback["all_quotient_relators"] == counts["witness"]
    detail = {"seed": seed, "counts": counts, "solver_output": output, "terminal_readback": readback}
    if counts["witness"]:
        row, = (line.split()[1:] for line in output if line.startswith("witness "))
        colors = list(map(int, row))
        checked, _ = literal(marked, colors)
        assert tuple(checked["seed"]) == seed and colors[3] == colors[4]
        assert checked["disk_words"][3]["palette_index"] == 0
        detail.update(status="verified_witness", assignment=colors, assignment_sha256=digest(colors),
                      checked_quotient_relators=checked["filled_relations_checked"] + 1, literal=checked)
    else:
        detail["status"] = "transition_limit" if counts["limit"] else "complete_no_witness"
        if not counts["limit"]:
            assert counts["rows"] == counts["prefixes"] * 60
    return detail


def search():
    marked = old_export()["marked"]
    charts = read_charts()
    disks = disk_markings(marked, charts)
    tape = direct_input(charts, marked)
    lines = tape.splitlines(keepends=True)
    assert lines[60] == b"1 0 2\n"
    source = BASE_SOLVER.read_bytes()
    assert sha256(source).hexdigest() == BASE_SOLVER_SHA256
    original = source.decode()
    assert original.count(INSERTION) == 1 and f"budget={TRANSITIONS_PER_SEED:_}".replace("_", "'") in original
    filtered = original.replace(INSERTION, FILTER + INSERTION)
    controls = json.loads((SCIENCE / "m2c_b46_two_lifts.json").read_text())
    prior = [controls["assignment"], controls["independent_lift"]["assignment"], read_assignment(LEAD_RECEIPT)]
    prior_disks = [literal(marked, colors)[0]["disk_words"] for colors in prior]
    assert [row[3]["order"] for row in prior_disks] == [5, 5, 3]

    attempts = []
    with tempfile.TemporaryDirectory() as work:
        work = Path(work)
        source_copy, binary = work / "station_four.cpp", work / "station_four"
        source_copy.write_text(filtered)
        subprocess.run(["c++", "-std=c++17", "-O3", source_copy, "-o", binary], check=True)
        for seed in SEEDS:
            outcome = run_seed(binary, lines, seed, marked)
            attempts.append(outcome)
            if outcome["status"] == "verified_witness":
                break
    return {
        "old_marked_sha256": digest(marked),
        "quotient_words_sha256": digest(marked["movie_relators"] + marked["inverse_product_longitudes"]
                                        + [DISK_WORDS[3]]),
        "slope_words_sha256": list(map(digest, marked["inverse_product_longitudes"])),
        "solver_source_sha256": BASE_SOLVER_SHA256,
        "terminal_reader_sha256": sha256((SCIENCE / "m2c_b45_replay.py").read_bytes()).hexdigest(),
        "filtered_solver_sha256": sha256(filtered.encode()).hexdigest(),
        "compiled_tape_sha256_before_seed_selection": sha256(tape).hexdigest(),
        "physical_disks": disks,
        "prior_disk_values": prior_disks,
        "seed_order": SEEDS,
        "seconds_per_seed": SECONDS_PER_SEED,
        "transitions_per_seed": TRANSITIONS_PER_SEED,
        "attempts": attempts,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--verify", type=Path, help="compare a fresh bounded run with an existing receipt")
    args = parser.parse_args()
    report = search()
    if args.verify:
        if digest(report) != digest(json.loads(args.verify.read_text())):
            parser.exit(1, "Fresh replay differs from the saved receipt.\n")
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
