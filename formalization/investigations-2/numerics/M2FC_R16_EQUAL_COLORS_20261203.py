"""Bounded equal fourth-rail search on the physical station-four unit group.

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
Fixed 19 R09 E02 packet at 2bf2fe8f26d5, after E92 and the commuting gate.
Actual serving and effort telemetry unavailable.
"""

import argparse
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import tempfile

from M2FC_B48_LITERAL_20261203 import SCIENCE, indexed_values
from M2FC_R16_FIXED_RAILS_20261203 import MARKED, add_gate, incoming_rail_readback, pair_type
from M2FC_R16_MATERIAL_20261203 import audit_candidate, marked_presentation, read_candidate
from M2FC_R16_SEARCH_20261203 import (
    BASE_SOLVER, BASE_SOLVER_SHA256, INVERSE, SECONDS_PER_SEED, TRANSITIONS_PER_SEED,
    build, check_station_caps, direct_input, limited_source, read_charts,
)
from m2c_e80_replay import INDEX, digest, order

HERE = Path(__file__).resolve().parent
MASTER_SEED = (1, 0, 4)
SKIPPED = {(1, 4, 0), (1, 2, 0), (1, 0, 2)}
ORBITS = SCIENCE / "m2c_b46_orbits.json"


def seed_order():
    ks = [row["k"] for row in json.loads(ORBITS.read_text())["rows"] if row["h"] == 1]
    assert ks == [1, 2, 3, 4, 5, 12, 15, 16, 17, 30, 31, 32]
    all_seeds = {(1, a, b) for k in ks for a, b in ((k, 0), (0, k))}
    earlier = json.loads((HERE / "M2FC_R16_SEARCH_20261203.json").read_text())["attempts"]
    commuting = json.loads((HERE / "M2FC_R16_FIXED_RAILS_20261203.json").read_text())
    assert all(row["status"] == "complete_no_witness" for row in [*earlier, commuting])
    assert {tuple(row["seed"]) for row in [*earlier, commuting]} == SKIPPED
    assert all(row["counts"]["limit"] == row["counts"]["time_limit"] == 0
               for row in [*earlier, commuting])
    seeds = [MASTER_SEED]
    seeds.extend(seed for k in ks for seed in ((1, k, 0), (1, 0, k))
                 if seed not in SKIPPED and seed != MASTER_SEED)
    assert len(seeds) == len(set(seeds)) == 21 and set(seeds) | SKIPPED == all_seeds
    return seeds


def equal_gate(source):
    """Retain exactly q=p^-1 on edge four, before the state is returned."""
    source = add_gate(limited_source(source))
    old = """            if(product[p][opposite_q]!=product[opposite_q][p]) return false;
            if(p==opposite_q) ++gate_equal;
            else {
                assert(p==q);
                ++gate_inverse;
            }
"""
    assert source.count(old) == 1
    return source.replace(old, """            if(p!=opposite_q) return false;
            ++gate_equal;
""")


def checked_witness(marked, colors, seed):
    """Verify a hit on the indexed rows, both true slopes and both rail pairs."""
    assert tuple(colors[i] for i in (0, 30, 31)) == seed
    assert colors[3] == INVERSE[colors[4]]
    report, _ = audit_candidate(marked, colors)
    assert report["failed_movie_relators_1_based"] == []
    assert report["inverse_product_longitudes"] == [0, 0] and report["positive_meridian_order"] == 3
    values = indexed_values(marked, colors)
    incoming = [INDEX[values[g]] for g in (1348, 1349)]
    outgoing = [INDEX[values[g]] for g in (1350, 1351)]
    assert incoming == outgoing and pair_type(incoming) == "equal"
    assert order(values[1348]) == 3 and report["axis_order"] == 3
    controls = {}
    for turn in (0, -1):
        other, _ = audit_candidate(marked_presentation(turn), colors)
        assert not other["failed_movie_relators_1_based"] and other["inverse_product_longitudes"] == [0, 0]
        assert other["positive_meridian_order"] == 3
        controls[str(turn)] = other
    return report | {"incoming_page_rails": incoming, "outgoing_page_rails": outgoing,
                     "other_turns": controls}


def run_seed(binary, tape_lines, seed, marked):
    lines = tape_lines.copy()
    lines[60] = (" ".join(map(str, seed)) + "\n").encode()
    tape = b"".join(lines)
    result = {"seed": seed, "selected_tape_sha256": sha256(tape).hexdigest()}
    try:
        data = subprocess.check_output([binary, "1"], input=tape, timeout=SECONDS_PER_SEED + 5)
    except subprocess.TimeoutExpired as error:
        lines = (error.stdout or b"").splitlines(keepends=True)
        output = [line.decode().rstrip("\n") for line in lines if line.endswith(b"\n")]
        return result | {"status": "watchdog_interrupted", "transcript": output}
    output = data.decode().splitlines()
    (footer,) = (line.split() for line in output if line.startswith("seed "))
    assert tuple(map(int, footer[1:4])) == seed
    counts = dict(zip(footer[4::2], map(int, footer[5::2]), strict=True))
    assert counts["transitions"] <= TRANSITIONS_PER_SEED
    assert counts["gate_inverse"] == 0 and counts["gate_equal"] <= counts["gate_attempts"]
    result.update(counts=counts, transcript=output)
    if counts["witness"]:
        (assignment,) = (list(map(int, line.split()[1:])) for line in output if line.startswith("witness "))
        return result | {"status": "verified_witness", "assignment": assignment,
                         "assignment_sha256": digest(assignment),
                         "literal": checked_witness(marked, assignment, seed)}
    if counts["limit"] or counts["time_limit"]:
        assert any(line.startswith("frontier_stage ") for line in output)
        return result | {"status": "time_limit" if counts["time_limit"] else "transition_limit"}
    assert counts["rows"] == counts["prefixes"] * 60
    assert counts["gate_attempts"] == 20 * counts["eligible"]
    assert counts["gate_equal"] == counts["eligible"]
    return result | {"status": "complete_no_witness"}


def search():
    seeds = seed_order()
    charts = read_charts()
    marked, _ = build(charts)
    assert digest(marked) == MARKED
    check_station_caps(charts, marked)
    master = read_candidate(SCIENCE / "m2c_b49_fourth.json")
    assert tuple(master[i] for i in (0, 30, 31)) == MASTER_SEED
    (pair,) = incoming_rail_readback(marked, [master])
    assert pair_type(pair) == "noncommuting"
    control, _ = audit_candidate(marked, master)
    assert not control["failed_movie_relators_1_based"] and control["inverse_product_longitudes"] == [0, 0]
    tape = direct_input(charts, marked)
    lines = tape.splitlines(keepends=True)
    assert lines[60] == b"1 0 2\n"
    source = BASE_SOLVER.read_bytes()
    assert sha256(source).hexdigest() == BASE_SOLVER_SHA256
    filtered = equal_gate(source.decode())
    attempts = []
    with tempfile.TemporaryDirectory() as work:
        copy, binary = Path(work) / "equal_colors.cpp", Path(work) / "equal_colors"
        copy.write_text(filtered)
        subprocess.run(["c++", "-std=c++17", "-O3", "-Wall", "-Wextra", "-Werror", copy, "-o", binary],
                       check=True)
        for seed in seeds:
            outcome = run_seed(binary, lines, seed, marked)
            attempts.append(outcome)
            if outcome["status"] == "verified_witness":
                break
    return {
        "physical_marked_sha256": MARKED,
        "filled_word_sha256": digest(marked["movie_relators"] + marked["inverse_product_longitudes"]),
        "slope_words_sha256": list(map(digest, marked["inverse_product_longitudes"])),
        "inherited_solver_sha256": BASE_SOLVER_SHA256,
        "filtered_solver_sha256": sha256(filtered.encode()).hexdigest(),
        "tape_sha256_before_seed_selection": sha256(tape).hexdigest(),
        "seed_order": seeds,
        "previously_exhausted_seeds": sorted(SKIPPED),
        "unvisited_seeds": seeds[len(attempts):],
        "seconds_per_seed": SECONDS_PER_SEED,
        "transitions_per_seed": TRANSITIONS_PER_SEED,
        "ungated_master_control": {"seed": MASTER_SEED, "incoming_page_rails": pair,
                                   "assignment_sha256": digest(master), "disk_order": control["axis_order"]},
        "attempts": attempts,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--verify", type=Path, help="compare a fresh replay with its saved receipt")
    args = parser.parse_args()
    result = search()
    if args.verify and digest(result) != digest(json.loads(args.verify.read_text())):
        parser.exit(1, "Fresh equal-color search differs from the saved receipt.\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
