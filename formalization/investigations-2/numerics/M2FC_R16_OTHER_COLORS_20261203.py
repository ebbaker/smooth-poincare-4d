"""Follow-up on the frozen physical station-four group, 3 December 2026.

For Edward B. Baker III with OpenAI Codex assistance. Input and bounds in
REQUEST_19_R09_OTHER_COLORS_20261203.md. Serving and effort telemetry unavailable.
"""

from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys
import tempfile

from M2FC_R16_SEARCH_20261203 import (
    BASE_SOLVER, BASE_SOLVER_SHA256, SECONDS_PER_SEED, TRANSITIONS_PER_SEED,
    SEEDS, build, direct_input, limited_source, literal, read_charts,
)
from m2c_b46_orbits import freeze
from m2c_e80_replay import digest

MARKED = "d3066e93b3f49e0f9c2c9d411e9823bde1bc82a13a4f66a7b0e406c07fb22a34"


def other_seeds():
    seeds = [(1, 0, 0)]
    for row in freeze()["rows"]:
        if row["h"] == 1:
            k = row["k"]
            seeds.extend(seed for seed in [(1, k, 0), (1, 0, k)] if seed not in SEEDS)
    assert len(set(seeds)) == len(seeds) == 23
    return seeds


def search():
    charts = read_charts()
    marked, _ = build(charts)
    tape = direct_input(charts, marked)
    assert digest(marked) == MARKED
    source = BASE_SOLVER.read_bytes()
    assert sha256(source).hexdigest() == BASE_SOLVER_SHA256
    bounded = limited_source(source.decode())
    seeds = other_seeds()
    receipt = dict(marked_sha256=MARKED, solver_sha256=sha256(bounded.encode()).hexdigest(),
                   compiled_tape_sha256=sha256(tape).hexdigest(), seed_order=seeds,
                   seconds_per_seed=SECONDS_PER_SEED, transitions_per_seed=TRANSITIONS_PER_SEED,
                   attempts=[])
    with tempfile.TemporaryDirectory() as temp:
        src = Path(temp) / "census.cpp"
        binary = Path(temp) / "census"
        src.write_text(bounded)
        subprocess.run(["c++", "-std=c++17", "-O3", src, "-o", binary], check=True)
        for seed in seeds:
            lines = tape.splitlines(keepends=True)
            lines[60] = (" ".join(map(str, seed)) + "\n").encode()
            out = subprocess.check_output([binary, "1"], input=b"".join(lines),
                                          timeout=SECONDS_PER_SEED + 10).decode().splitlines()
            (footer,) = (line.split() for line in out if line.startswith("seed "))
            assert tuple(map(int, footer[1:4])) == seed
            counts = dict(zip(footer[4::2], map(int, footer[5::2]), strict=True))
            attempt = dict(seed=seed, counts=counts, output=out)
            receipt["attempts"].append(attempt)
            if counts["witness"]:
                (vector,) = (line.split()[1:] for line in out if line.startswith("witness "))
                colors = list(map(int, vector))
                check = literal(marked, colors)
                assert check["seed"] == list(seed) and check["image_order"] == 60
                assert not check["failed_movie_relators_1_based"]
                assert check["inverse_product_longitudes"] == [0, 0]
                attempt.update(assignment=colors, literal=check, status="verified_witness")
                break
            limited = counts["limit"] or counts["time_limit"]
            assert limited or counts["rows"] == counts["prefixes"] * 60
            attempt["status"] = "frontier" if limited else "complete_no_witness"
            print(seed, attempt["status"], file=sys.stderr, flush=True)
    return receipt


if __name__ == "__main__":
    print(json.dumps(search(), indent=2))
