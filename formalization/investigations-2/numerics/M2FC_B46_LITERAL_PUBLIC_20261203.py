"""Fill the public Lean audit with the pinned indexed B44/B46 input and run it."""

import argparse
import json
from pathlib import Path
import subprocess
import sys
import tempfile
from textwrap import indent

AUDIT = Path(__file__).with_suffix(".lean.in").resolve()
FORMAL = AUDIT.parents[2]
SCIENCE = FORMAL.parent / "papers" / "master-2" / "numerics"
sys.path.insert(0, str(SCIENCE))

from m2c_e80_replay import INDEX, MARKED, PALETTE, digest, indexed_lift

WITNESS = "1bf31204eafc432b1806a73f3f1188830dba5cea1558e19bed79f09ea70e1709"
LIFT = "1992da64250e8747974a830f4f1ce2b23b08a72985a39fbe5caaa841807727a8"
MARKER = "-- GENERATED LITERAL B44 INPUT"
CHECKS_MARKER = "-- GENERATED LITERAL WORD CHECKS"


def require(condition, message):
    if not condition:
        raise ValueError(message)


def extract():
    raw = subprocess.check_output(
        [sys.executable, "-B", SCIENCE / "m2c_b44_exterior.py", "--export"]
    )
    marked = json.loads(raw)["marked"]
    frozen = json.loads((SCIENCE / "m2c_b46_witness.json").read_text())
    require(digest(marked) == MARKED, "B44 marked digest changed")
    colors = frozen["assignment"]
    require(digest(colors) == WITNESS, "B46 witness assignment digest changed")
    require(len(colors) == 61 and all(0 <= c < 60 for c in colors), "bad witness colors")
    require(marked["root_meridian"] == 32, "unexpected marked meridian")
    cups = [i for i, name in enumerate(marked["generator_names"]) if name.startswith("cup ")]
    require(len(cups) == 30 and [cups[i] for i in (0, 1, 28, 29)] == [31, 32, 14967, 15196],
            "station-one or station-29 root indexing changed")
    movie = marked["movie_relators"]
    slopes = marked["inverse_product_longitudes"]
    require(len(movie) == 16281 and list(map(len, slopes)) == [1494, 193], "bad relator lengths")
    values = indexed_lift(marked, [PALETTE[c] for c in colors[:30]],
                          [PALETTE[c] for c in colors[30:]])
    lift = [INDEX[values[i]] for i in range(1, 16282)]
    require(digest(lift) == LIFT, "indexed B46 lift changed")
    require(all(0 < abs(x) <= len(lift) for w in movie + slopes for x in w),
            "invalid one-based generator index")
    return movie, slopes, lift


def palette_value(permutation):
    """Write the one-line permutation as a product of even swap pairs."""
    current = list(permutation)
    swaps = []
    for i in range(len(current)):
        j = current.index(i)
        if i != j:
            swaps.append((i, j))
            current[i], current[j] = current[j], current[i]
    require(len(swaps) % 2 == 0, "odd permutation in A5 palette")
    swaps.reverse()
    pairs = []
    for (a, b), (c, d) in zip(swaps[::2], swaps[1::2], strict=True):
        pairs.append(f"swapPair {a} {b} {c} {d} (by decide) (by decide)")
    return " * ".join(pairs) or "1"


def tree(lift, start=0):
    if len(lift) == 1:
        return f".leaf {lift[0]}"
    middle = len(lift) // 2
    return (f".node {start + middle}\n"
            f"({tree(lift[:middle], start)})\n({tree(lift[middle:], start + middle)})")


def tree_blocks(lift, start=0):
    if len(lift) <= 128:
        return [(f"colors{start}", indent(tree(lift, start), "  "))]
    middle = len(lift) // 2
    left = tree_blocks(lift[:middle], start)
    right = tree_blocks(lift[middle:], start + middle)
    name = f"colors{start}_{len(lift)}"
    return left + right + [(name, f"  .node {start + middle} {left[-1][0]} {right[-1][0]}")]


def lean_word(word):
    return "[" + ", ".join(f"({abs(i) - 1}, {str(i > 0).lower()})" for i in word) + "]"


def insert_input(movie, slopes, lift):
    palette = ",\n  ".join(map(palette_value, PALETTE))
    yield f"private def palette : Array Target := #[\n  {palette}]\n"
    blocks = tree_blocks(lift)
    for name, term in blocks:
        yield f"private def {name} : ColorTree :=\n{term}\n"
    yield f"""def assignment (i : LetterIndex) : Target :=
  palette[{blocks[-1][0]}.lookup i.val]?.getD 1
"""
    batches = [movie[start:start + 128] for start in range(0, len(movie), 128)]
    batches = batches + [[slope] for slope in slopes]
    for index, words in enumerate(batches):
        rows = ",\n  ".join(map(lean_word, words))
        yield f"private def words{index} : List Word := [\n  {rows}]\n"
        yield f"""set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private theorem check{index} : words{index}.all (checkWord assignment) = true := by
  decide +kernel
"""
    entries = ",\n  ".join(f"⟨words{i}, check{i}⟩" for i in range(len(batches)))
    yield f"""private def chunks : List {{ws : List Word // ws.all (checkWord assignment) = true}} := [
  {entries}]
"""


def render(template, data_marker, movie, slopes, lift):
    """Insert the common kernel word checker and one fixed finite assignment."""
    source = template.read_text()
    require(source.count(CHECKS_MARKER) == 1 and source.count(data_marker) == 1,
            "ambiguous input markers in Lean audit")
    checks = (AUDIT.parent / "M2FC_LITERAL_WORD_CHECKS.lean.in").read_text().rstrip()
    return source.replace(CHECKS_MARKER, checks).replace(
        data_marker, "\n".join(insert_input(movie, slopes, lift)))


def run_audit(template, marker, extract_input, description):
    parser = argparse.ArgumentParser(description=description)
    parser.add_argument("--emit", type=Path, help="write the generated audit without running Lean")
    args = parser.parse_args()
    generated = render(template, marker, *extract_input())
    if args.emit:
        args.emit.write_text(generated)
        return
    with tempfile.TemporaryDirectory() as scratch:
        path = Path(scratch) / template.with_suffix("").name
        path.write_text(generated)
        subprocess.run(["lake", "env", "lean", "-DwarningAsError=true", path],
                       cwd=FORMAL, check=True)


if __name__ == "__main__":
    run_audit(AUDIT, MARKER, extract, __doc__)
