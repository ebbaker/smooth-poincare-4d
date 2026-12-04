"""Replay both physical station-four representations through the public Lean import."""

import argparse
from pathlib import Path
import subprocess
import tempfile
from textwrap import indent

from M2FC_B46_LITERAL_PUBLIC_20261203 import (
    CHECKS_MARKER,
    FORMAL,
    SCIENCE,
    lean_word,
    palette_value,
    require,
    tree_blocks,
)
from M2FC_R16_MATERIAL_20261203 import audit_candidate, framed_word, marked_presentation, read_candidate
from m2c_e80_replay import INDEX, PALETTE, digest, word_image

TEMPLATE = Path(__file__).with_suffix(".lean.in")
MARKED = "d3066e93b3f49e0f9c2c9d411e9823bde1bc82a13a4f66a7b0e406c07fb22a34"
FRAMED = "f22bad8399969d83cf09ff3c15aee5f78b1bf906e38cd10a5a560736dd1ddc56"
FILLED = "aa8f4ba7f72f4ce400cf704d5e97ce26ec1607b393f4c43ce4011318c90fdc08"
RECEIPTS = (
    (TEMPLATE.with_name("M2FC_R16_OTHER_COLORS_20261203.json"), [1, 4, 0], 0, 58,
     "adc19e44de29290f1ba4a44d9473de5868a5dec62a5468a0cad1f239c1ba8b77",
     "7c998458deb15493c6e900c7c372198c9686970d7d71a6d992d08b4c5e190447"),
    (SCIENCE / "m2c_b49_fourth.json", [1, 0, 4], 1, 42,
     "7c188e032f1cece775297868b62538ca2b6eb6bfd44b792e51d205ebde5d3727",
     "8fa6d878e213062823becf825a079ee72d8db788fd32384d70e2a64f897f7f32"),
)
ASSIGNMENTS = "-- GENERATED R16 PAIRED ASSIGNMENTS AND FILLED WORDS"
FRAMED_CHUNKS = "-- GENERATED R16 FRAMED WORD CHUNKS"
LIMITS = "set_option maxRecDepth 20000 in\nset_option maxHeartbeats 40000000 in"


def extract():
    marked = marked_presentation()
    movie = marked["movie_relators"]
    slopes = marked["inverse_product_longitudes"]
    longitude = framed_word()
    require(digest(marked) == MARKED and marked["root_meridian"] == 32,
            "physical station-four presentation or based positive meridian changed")
    require(len(movie) == 16283 and list(map(len, slopes)) == [1494, 193]
            and digest(movie + slopes) == FILLED, "physical filled word tape changed")
    require(len(longitude) == 14561 and digest(longitude) == FRAMED,
            "physical framed longitude changed")
    lifts = []
    for path, seed, framed_rank, disk_rank, colors_digest, lift_digest in RECEIPTS:
        colors = read_candidate(path)
        require(digest(colors) == colors_digest, f"compact assignment changed in {path.name}")
        checked, lift = audit_candidate(marked, colors)
        require(checked["seed"] == seed and len(lift) == 16283 and digest(lift) == lift_digest,
                f"indexed assignment changed in {path.name}")
        require(not checked["failed_movie_relators_1_based"]
                and checked["inverse_product_longitudes"] == [0, 0]
                and checked["positive_meridian_order"] == 3
                and checked["knot_longitude_index"] == framed_rank
                and checked["axis_index"] == disk_rank, f"unexpected literal values on {path.name}")
        lifts.append(lift)
    return movie, slopes, longitude, lifts


def render_assignments(movie, slopes, lifts):
    palette = ",\n  ".join(map(palette_value, PALETTE))
    yield f"private def palette : Array Target := #[\n  {palette}]\n"
    for name, lift in zip(("formal", "master"), lifts, strict=True):
        blocks = tree_blocks(lift)
        # Keep the terms separate while retaining the existing balanced lookup.
        yield f"namespace {name.capitalize()}Colors\n"
        for block, term in blocks:
            yield f"private def {block} : ColorTree :=\n{term}\n"
        yield f"""def assignment (i : LetterIndex) : Target :=
  palette[{blocks[-1][0]}.lookup i.val]?.getD 1

end {name.capitalize()}Colors
"""
    yield """private structure CheckedRelatorChunk where
  words : List Word
  formalCheck : words.all (checkWord FormalColors.assignment) = true
  masterCheck : words.all (checkWord MasterColors.assignment) = true
"""
    batches = [movie[start:start + 128] for start in range(0, len(movie), 128)]
    batches.extend([[slope] for slope in slopes])
    for index, words in enumerate(batches):
        rows = ",\n".join(map(lean_word, words))
        yield f"private def words{index} : List Word := [\n{indent(rows, '  ')}]\n"
        for namespace in ("FormalColors", "MasterColors"):
            yield f"""{LIMITS}
private theorem {namespace.lower()}Check{index} :
    words{index}.all (checkWord {namespace}.assignment) = true := by
  decide +kernel
"""
    entries = ",\n  ".join(f"⟨words{i}, formalcolorsCheck{i}, mastercolorsCheck{i}⟩"
                           for i in range(len(batches)))
    yield f"private def filledChunks : List CheckedRelatorChunk := [\n  {entries}]\n"


def render_framed_chunks(longitude, lifts):
    values = [dict(enumerate((PALETTE[i] for i in lift), 1)) for lift in lifts]
    names = []
    for start in range(0, len(longitude), 256):
        chunk = longitude[start:start + 256]
        name = f"framedChunk{len(names)}"
        names.append(name)
        formal_rank, master_rank = (INDEX[word_image(chunk, value)] for value in values)
        yield f"""{LIMITS}
private def {name} : CheckedFramedChunk :=
  checkedFramedChunk {lean_word(chunk)}
    (palette[{formal_rank}]?.getD 1) (palette[{master_rank}]?.getD 1)
    (by decide +kernel) (by decide +kernel)
"""
    yield "private def framedChunks : List CheckedFramedChunk := [\n  " + ",\n  ".join(names) + "]\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--emit", type=Path, help="write the shared generated audit without running Lean")
    args = parser.parse_args()
    movie, slopes, longitude, lifts = extract()
    source = TEMPLATE.read_text()
    replacements = {
        CHECKS_MARKER: TEMPLATE.with_name("M2FC_LITERAL_WORD_CHECKS.lean.in").read_text().rstrip(),
        ASSIGNMENTS: "\n".join(render_assignments(movie, slopes, lifts)),
        FRAMED_CHUNKS: "\n".join(render_framed_chunks(longitude, lifts)),
    }
    for marker, data in replacements.items():
        require(source.count(marker) == 1, f"ambiguous Lean input marker {marker}")
        source = source.replace(marker, data)
    if args.emit:
        args.emit.write_text(source)
        return
    with tempfile.TemporaryDirectory() as scratch:
        path = Path(scratch) / TEMPLATE.with_suffix("").name
        path.write_text(source)
        subprocess.run(["lake", "env", "lean", "-DwarningAsError=true", path],
                       cwd=FORMAL, check=True)


if __name__ == "__main__":
    main()
