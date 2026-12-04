"""Bounded preflight of the negative unit at the untied fourth station.

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
Fixed formal 03 R16 and owner 19 E02, checkout 2bf2fe8f26d5 with the
master's B50 decision. Actual serving and effort telemetry unavailable.
"""

import argparse
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys
import tempfile

from M2FC_R16_MATERIAL_20261203 import (
    DISK_WORD, FIRST_INSERTED, FIRST_INSERTED_ROW, SIGNED_ROWS, audit_candidate,
    framed_word, marked_presentation, read_candidate,
)
from M2FC_R16_OTHER_COLORS_20261203 import (
    BASE_SOLVER, BASE_SOLVER_SHA256, SECONDS_PER_SEED, TRANSITIONS_PER_SEED,
    build, direct_input, limited_source, read_charts,
)
from M2FC_B48_LITERAL_20261203 import SCIENCE
from M2FC_R16_SEARCH_20261203 import check_station_caps, tape_parts
from m2c_b46_orbits import freeze
from m2c_e80_replay import IDENTITY, INDEX, PALETTE, digest, word_image

MARKED = "00663c72b62f4ec39d5a1edfbbeb946d48c21146d5a38d7f360145e5cf6c7ec3"
SLOPES = ["42758330bcb1d6619a7da04e0f14e0ede52a202cbdabffc77a7226157498ce1d",
          "f1cbd0d9af5eca9d25d915332c30db05e1795e1e1796c911e240c0abce09ec23"]
FRAMED = "f92086db9714d91a81a178ca750e7f8f99103dea54e2f475ca3d2b5dc383e518"
PRIORITY = [(1, 4, 0), (1, 0, 4), (1, 2, 0), (1, 0, 2)]


def seeds():
    ks = [r["k"] for r in freeze()["rows"] if r["h"] == 1]
    assert ks == [1, 2, 3, 4, 5, 12, 15, 16, 17, 30, 31, 32]
    schedule = PRIORITY + [seed for k in ks for seed in ((1, k, 0), (1, 0, k)) if seed not in PRIORITY]
    assert len(schedule) == len(set(schedule)) == 24
    return schedule


def literal_witness(marked, colors, seed):
    report, lift = audit_candidate(marked, colors)
    assert tuple(report["seed"]) == seed and report["image_order"] == 60
    assert not report["failed_movie_relators_1_based"] and report["inverse_product_longitudes"] == [0, 0]
    assert report["positive_meridian_order"] == 3 and report["knot_peripherals_commute"]
    images = dict(enumerate((PALETTE[i] for i in lift), 1))
    a, b = 1348, 1349
    w_inverse = [-a, -b]
    w = DISK_WORD
    assert images[1351] == word_image(w_inverse + [a] + w, images)
    assert images[1350] == word_image(w_inverse + [b] + w, images)
    report["incoming_page_rails"] = [INDEX[images[g]] for g in (a, b)]
    report["outgoing_page_rails"] = [INDEX[images[g]] for g in (1351, 1350)]
    report["drilling_meridian_rank"] = INDEX[word_image(DISK_WORD, images)]
    previous = lift[FIRST_INSERTED - 1]
    changed = (previous + 1) % len(PALETTE)
    images[FIRST_INSERTED] = PALETTE[changed]
    failures = [i for i, word in enumerate(marked["movie_relators"], 1) if word_image(word, images) != IDENTITY]
    assert FIRST_INSERTED_ROW in failures
    report["mutated_generator"] = {
        "name": FIRST_INSERTED, "before": previous, "after": changed, "failed_rows": failures,
        "slope_values": [INDEX[word_image(word, images)] for word in marked["inverse_product_longitudes"]],
        "ordered_lift_sha256": digest([INDEX[color] for color in images.values()]),
    }
    return report


def run_seed(binary, tape_lines, seed, marked):
    lines = tape_lines.copy()
    lines[60] = (" ".join(map(str, seed)) + "\n").encode()
    tape = b"".join(lines)
    result = {"seed": seed, "tape_sha256": sha256(tape).hexdigest()}
    try:
        data = subprocess.check_output([binary, "1"], input=tape, timeout=SECONDS_PER_SEED + 5)
    except subprocess.TimeoutExpired as error:
        lines = (error.stdout or b"").splitlines(keepends=True)
        transcript = [line.decode().rstrip("\n") for line in lines if line.endswith(b"\n")]
        return result | {"status": "watchdog_interrupted", "transcript": transcript}
    output = data.decode().splitlines()
    (footer,) = (line.split() for line in output if line.startswith("seed "))
    assert tuple(map(int, footer[1:4])) == seed
    counts = dict(zip(footer[4::2], map(int, footer[5::2]), strict=True))
    assert counts["transitions"] <= TRANSITIONS_PER_SEED
    result.update(counts=counts, transcript=output)
    if counts["witness"]:
        (colors,) = (list(map(int, line.split()[1:])) for line in output if line.startswith("witness "))
        return result | {"status": "verified_witness", "assignment": colors,
                         "assignment_sha256": digest(colors), "literal": literal_witness(marked, colors, seed)}
    if counts["time_limit"] or counts["limit"]:
        assert any(line.startswith("frontier_stage ") for line in output)
        return result | {"status": "time_limit" if counts["time_limit"] else "transition_limit"}
    assert counts["rows"] == counts["prefixes"] * 60
    return result | {"status": "complete_no_witness"}


def compare_slices(negative):
    positive = marked_presentation(1)
    restored = marked_presentation(0)
    here = Path(__file__).resolve().parent
    controls = [read_candidate(here / "M2FC_R16_OTHER_COLORS_20261203.json"),
                read_candidate(SCIENCE / "m2c_b49_fourth.json")]
    details = []
    for assignment in controls:
        reports = [audit_candidate(m, assignment)[0] for m in (restored, positive, negative)]
        old, good, opposite = reports
        assert good["image_order"] == 60 and good["positive_meridian_order"] == 3
        assert not good["failed_movie_relators_1_based"] and good["inverse_product_longitudes"] == [0, 0]
        assert all(r["failed_movie_relators_1_based"] or r["inverse_product_longitudes"] != [0, 0]
                   for r in (old, opposite))
        details.append({"assignment_sha256": digest(assignment), "restoration": old,
                        "positive_unit": good, "opposite_unit": opposite})
    return restored, positive, details


def search():
    charts = read_charts()
    marked, pd = build(charts, turn=-1)
    check_station_caps(charts, marked)
    rows, slopes = marked["movie_relators"], marked["inverse_product_longitudes"]
    assert digest(marked) == MARKED and marked["root_meridian"] == 32
    assert list(map(digest, slopes)) == SLOPES and len(rows) == 16283
    assert list(map(len, slopes)) == [1494, 193]
    assert rows[FIRST_INSERTED_ROW - 1:FIRST_INSERTED_ROW + 1] == SIGNED_ROWS[-1]
    assert digest(marked_presentation(-1)) == MARKED and digest(framed_word(-1)) == FRAMED
    restored, positive, controls = compare_slices(marked)
    tape = direct_input(charts, marked)
    stations, late = tape_parts(tape)
    positive_stations, positive_late = tape_parts(direct_input(charts, positive))
    assert [i for i, (a, b) in enumerate(zip(stations, positive_stations, strict=True), 1) if a != b] == [4]
    assert late == positive_late and len(late) == 34
    lines = tape.splitlines(keepends=True)
    assert lines[60] == b"1 0 2\n"
    source = BASE_SOLVER.read_bytes()
    assert sha256(source).hexdigest() == BASE_SOLVER_SHA256
    bounded = limited_source(source.decode())
    schedule = seeds()
    attempts = []
    with tempfile.TemporaryDirectory() as work:
        src, binary = Path(work) / "opposite.cpp", Path(work) / "opposite"
        src.write_text(bounded)
        subprocess.run(["c++", "-std=c++17", "-O3", src, "-o", binary], check=True)
        for seed in schedule:
            attempt = run_seed(binary, lines, seed, marked)
            attempts.append(attempt)
            print(seed, attempt["status"], file=sys.stderr, flush=True)
            if attempt["status"] == "verified_witness":
                assignment = attempt["assignment"]
                attempt["comparison_with_same_compact_inputs"] = {
                    "restoration": audit_candidate(restored, assignment)[0],
                    "positive_unit": audit_candidate(positive, assignment)[0],
                }
                break
    return {"marked_sha256": MARKED, "PD_sha256": digest(pd), "generators": len(marked["generator_names"]),
            "root_meridian": marked["root_meridian"], "negative_rows": SIGNED_ROWS[-1],
            "slope_sha256": SLOPES, "framed_longitude_sha256": FRAMED,
            "filled_relator_sha256": digest(rows + slopes),
            "solver_sha256": sha256(bounded.encode()).hexdigest(), "compiled_tape_sha256": sha256(tape).hexdigest(),
            "seed_order": schedule, "unvisited_seeds": schedule[len(attempts):],
            "seconds_per_seed": SECONDS_PER_SEED, "transitions_per_seed": TRANSITIONS_PER_SEED,
            "prior_positive_controls": controls, "attempts": attempts}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--verify", type=Path, help="compare with a filed receipt")
    args = parser.parse_args()
    receipt = search()
    if args.verify and digest(receipt) != digest(json.loads(args.verify.read_text())):
        parser.exit(1, "Fresh search differs from the opposite-unit receipt.\n")
    print(json.dumps(receipt, indent=2))


if __name__ == "__main__":
    main()
