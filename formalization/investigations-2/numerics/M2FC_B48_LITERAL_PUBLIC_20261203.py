"""Check the B48 peripheral words and all signed filled relators in Lean."""

import argparse
from pathlib import Path
import subprocess
import tempfile

from M2FC_B46_LITERAL_PUBLIC_20261203 import FORMAL, lean_word, render, require
from M2FC_B48_FRAMED_LONGITUDE_20261203 import E87_FRAMED_WORD, framed_word
from M2FC_B48_LITERAL_20261203 import extract_witness
from m2c_e80_replay import INDEX, PALETTE, digest, word_image

TEMPLATE = Path(__file__).with_suffix(".lean.in")
LONGITUDE_MARKER = "-- GENERATED B48 FRAMED LONGITUDE"
CHUNK_SIZE = 256


def render_framed_word(word, lift):
    require(len(word) == 14561 and digest(word) == E87_FRAMED_WORD,
            "B48 framed longitude changed")
    require(all(0 < abs(letter) <= len(lift) for letter in word),
            "invalid one-based generator index in the framed longitude")
    values = {i: PALETTE[color] for i, color in enumerate(lift, 1)}
    names = []
    for start in range(0, len(word), CHUNK_SIZE):
        chunk = word[start:start + CHUNK_SIZE]
        name = f"framedChunk{len(names)}"
        names.append(name)
        color = INDEX[word_image(chunk, values)]
        yield f"""set_option maxRecDepth 20000 in
set_option maxHeartbeats 40000000 in
private def {name} : CheckedFramedChunk :=
  checkedFramedChunk {lean_word(chunk)} (palette[{color}]?.getD 1) (by decide +kernel)
"""
    yield "private def framedChunks : List CheckedFramedChunk := [\n  " + ",\n  ".join(names) + "]\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--emit", type=Path, help="write the generated audit without running Lean")
    args = parser.parse_args()
    movie, slopes, lift = extract_witness()
    generated = render(TEMPLATE, "-- GENERATED LITERAL B48 INPUT", movie, slopes, lift)
    require(generated.count(LONGITUDE_MARKER) == 1, "ambiguous framed longitude marker in Lean audit")
    generated = generated.replace(LONGITUDE_MARKER, "\n".join(render_framed_word(framed_word(), lift)))
    if args.emit:
        args.emit.write_text(generated)
        return
    with tempfile.TemporaryDirectory() as scratch:
        path = Path(scratch) / TEMPLATE.with_suffix("").name
        path.write_text(generated)
        subprocess.run(["lake", "env", "lean", "-DwarningAsError=true", path],
                       cwd=FORMAL, check=True)


if __name__ == "__main__":
    main()
