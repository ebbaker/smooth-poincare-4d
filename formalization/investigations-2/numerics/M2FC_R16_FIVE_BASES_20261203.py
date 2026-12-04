"""Check the five signed station-four base presentations in the Lean kernel."""

import argparse
from concurrent.futures import ThreadPoolExecutor, as_completed
import json
from pathlib import Path
import subprocess
import tempfile

from M2FC_B46_LITERAL_PUBLIC_20261203 import FORMAL, render, require
from M2FC_B48_LITERAL_20261203 import indexed_values
from M2FC_R16_ALL_INDICES_20261203 import witnesses
from M2FC_R16_PAIRED_PERIPHERAL_20261203 import changed_movie
from m2c_e80_replay import INDEX, digest, order, word_image

TEMPLATE = Path(__file__).with_suffix(".lean.in")
RECEIPT = TEMPLATE.with_name("M2FC_R16_ALL_INDICES_20261203.json")
MARKER = "-- GENERATED R16 BASE INPUT"
BASES = {-2: "MinusTwo", -1: "MinusOne", 0: "Restored", 1: "PlusOne", 2: "PlusTwo"}
AXIOMS = "[propext, Classical.choice, Quot.sound]"
AUDITED = ("relator_count", "relators_satisfied", "positive_value", "disk_order",
           "literal_base_witness")


def render_base(index, colors, receipt):
    marked = changed_movie([0, 0, 0, index])
    require(digest(marked) == receipt["marked_sha256"], f"marked movie changed at {index}")
    movie = marked["movie_relators"]
    holes = marked["inverse_product_longitudes"]
    generator_count = len(marked["generator_names"])
    filled_count = len(movie) + len(holes)
    require(len(movie) == generator_count == 16281 + 2 * abs(index)
            and filled_count == receipt["filled_relators"] and marked["root_meridian"] == 32,
            f"literal counts or meridian changed at {index}")
    require(len(holes) == 2 and list(map(len, holes)) == [1494, 193]
            and list(map(digest, holes)) == receipt["hole_word_hashes"], f"hole words changed at {index}")
    require([colors[i] for i in (0, 30, 31)] == receipt["seed"], f"seed changed at {index}")
    values = indexed_values(marked, colors)
    lift = [INDEX[values[i]] for i in range(1, generator_count + 1)]
    require(digest(lift) == receipt["indexed_lift_sha256"] and lift[31] == 1,
            f"literal lift or positive meridian changed at {index}")
    disk = word_image([1349, 1348], values)
    require(INDEX[disk] == receipt["disk"] and order(disk) == receipt["disk_order"] == 5,
            f"fourth disk value changed at {index}")
    point = next(i for i, image in enumerate(disk) if image != i)

    generated = render(TEMPLATE, MARKER, movie, holes, lift)
    replacements = {
        "BASE_NAMESPACE": "M2FCR16FiveBases" + BASES[index],
        "GENERATOR_COUNT": str(generator_count),
        "FILLED_COUNT": str(filled_count),
        "MOVED_POINT": str(point),
    }
    for placeholder, data in replacements.items():
        require(placeholder in generated, f"missing template value {placeholder}")
        generated = generated.replace(placeholder, data)
    return generated


def run_audit(index, colors, receipt, scratch):
    name = "M2FCR16FiveBases" + BASES[index]
    path = scratch / f"{name}.lean"
    path.write_text(render_base(index, colors, receipt))
    completed = subprocess.run(["lake", "env", "lean", "-DwarningAsError=true", path],
                               cwd=FORMAL, capture_output=True, text=True)
    print(f"Base {index:+d} (strict Lean exit {completed.returncode})\n"
          f"{completed.stdout}{completed.stderr}", flush=True)
    completed.check_returncode()
    require(all(f"'{name}.{check}' depends on axioms: {AXIOMS}" in completed.stdout
                for check in AUDITED), f"unexpected axiom audit at {index}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--jobs", type=int, choices=(1, 2, 3), default=3)
    parser.add_argument("--index", type=int, choices=tuple(BASES), action="append",
                        help="check only a particular source index, repeatable")
    args = parser.parse_args()
    indices = list(dict.fromkeys(args.index)) if args.index else list(BASES)
    vectors = witnesses()
    receipt = {row["index"]: row for row in json.loads(RECEIPT.read_text())["signed_examples"]}
    with tempfile.TemporaryDirectory() as work:
        scratch = Path(work)
        with ThreadPoolExecutor(max_workers=args.jobs) as pool:
            checks = [pool.submit(run_audit, index, vectors[index], receipt[index], scratch)
                      for index in indices]
            for check in as_completed(checks):
                check.result()


if __name__ == "__main__":
    main()
