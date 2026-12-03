"""Read one non-pullback A5 lift on the full canonical B47 marked presentation.

3 December 2026, prepared for Edward B. Baker III with OpenAI Codex assistance.
Fixed M2F-C E14 check. Serving variant and realized effort are unavailable.
The geometry and marked presentations are inputs from master B44 and B47.
"""

import argparse
import json
from pathlib import Path
import subprocess
import sys

SCIENCE = Path(__file__).resolve().parents[3] / "papers" / "master-2" / "numerics"
sys.path.insert(0, str(SCIENCE))

from m2c_b44_exterior import evaluate
from m2c_e80_replay import (
    IDENTITY,
    INDEX,
    MARKED,
    PALETTE,
    compose,
    digest,
    generated_group,
    indexed_lift,
    inverse,
    one_line,
    word_image,
)

MARKED_B47 = "6b0e3dd7a88b1cf921a322e8cc438d5e49f20e7303933e6d6354f5f9b31bd674"
COLLAPSE_B47 = "ba50bf0c6e222cfa16dd6f4c21e9ee094a2e34466022b95f1e4adde689758e0d"
DIRECT_ASSIGNMENT = "1bf31204eafc432b1806a73f3f1188830dba5cea1558e19bed79f09ea70e1709"
DIRECT_LIFT = "1992da64250e8747974a830f4f1ce2b23b08a72985a39fbe5caaa841807727a8"
EXTRA_LIFT = "3f09fae6eaaf8476f5a2a832653923e1ef7f9e7ac8780697359e17327468c111"
AXIS = [36, 35]
SECOND_BLOCK = [-38, -37]
COMMUTATOR = AXIS + SECOND_BLOCK + [-35, -36, 37, 38]
LOCAL_CAPS = [[51, 40], [52, 39], [56, 38], [54, 37]]


def export(name):
    return json.loads(subprocess.check_output([sys.executable, "-B", SCIENCE / name, "--export"]))


def conjugate(by, value):
    return compose(compose(by, value), inverse(by))


def local_cup_colors(rail_a, rail_b):
    """Carry each rail by its macro strand conjugator through the two returns."""
    a, b, c = (tuple(map(int, value)) for value in ("04132", "01423", "02314"))
    assert compose(rail_b, rail_a) == a
    d = conjugate(b, a)
    e = conjugate(inverse(d), c)
    s = conjugate(e, b)
    assert (e, conjugate(inverse(s), d), s) == (a, b, c)
    to_second = compose(inverse(s), b)
    to_third = compose(e, to_second)
    assert compose(inverse(d), to_third) == IDENTITY
    ascending = [conjugate(by, rail) for by in (to_second, to_third) for rail in (rail_a, rail_b)]
    assert compose(ascending[1], ascending[0]) == b
    assert compose(ascending[3], ascending[2]) == c
    # The named ascending track is first in each cup and carries the negative label.
    return [inverse(color) for color in ascending]


def extract():
    """Return the movie words, two physical slope words, and ordered A5 palette lift."""
    old = export("m2c_b44_exterior.py")["marked"]
    new_export = export("m2c_b47_band.py")
    marked = new_export["marked"]
    collapse_list = new_export["new_to_old"]
    assert digest(old) == MARKED and digest(marked) == MARKED_B47
    assert digest(collapse_list) == COLLAPSE_B47
    collapse = dict(enumerate(collapse_list, 1))
    assert evaluate(AXIS, collapse) == evaluate(SECOND_BLOCK, collapse) == AXIS
    assert not evaluate(COMMUTATOR, collapse)

    colors = json.loads((SCIENCE / "m2c_b46_witness.json").read_text())["assignment"]
    assert digest(colors) == DIRECT_ASSIGNMENT
    base = indexed_lift(old, [PALETTE[i] for i in colors[:30]], [PALETTE[i] for i in colors[30:]])
    assert digest([INDEX[base[i]] for i in range(1, len(base) + 1)]) == DIRECT_LIFT
    old_words = old["movie_relators"] + old["inverse_product_longitudes"]
    assert all(word_image(word, base) == IDENTITY for word in old_words)

    names = marked["generator_names"]
    assert len(names) == 16301 and marked["root_meridian"] == 32
    assert marked["initial_holes"] == [1, 2]
    assert names[:36] == old["generator_names"][:36]
    assert names[36:40] == ["cup A2/A2r", "cup B2/B2r", "cup A3/A3r", "cup B3/B3r"]
    assert names[56:] == old["generator_names"][36:]
    values = {i: base[i] for i in range(1, 37)}
    values.update(enumerate(local_cup_colors(base[35], base[36]), 37))
    values.update({i + 20: base[i] for i in range(37, len(base) + 1)})

    movie = marked["movie_relators"]
    slopes = marked["inverse_product_longitudes"]
    assert len(movie) == 16301 and list(map(len, slopes)) == [1494, 193]
    crossing_words = movie[3:19]
    assert [-word[0] for word in crossing_words] == list(range(41, 57))
    assert movie[19:23] == LOCAL_CAPS
    for new, by, prior, undo in crossing_words:
        assert by == -undo and -new not in values
        values[-new] = word_image([by, prior, undo], values)
    assert set(values) == set(range(1, len(names) + 1))
    assert values[46] == base[35] and values[48] == base[36]
    assert all(0 < abs(i) <= len(values) for word in movie + slopes for i in word)
    assert all(word_image(word, values) == IDENTITY for word in movie + slopes)
    assert values[32] == base[32] == PALETTE[1]
    assert len(generated_group([values[32], values[4]])) == 60
    assert word_image(COMMUTATOR, values) != IDENTITY
    lift = [INDEX[values[i]] for i in range(1, len(values) + 1)]
    assert digest(lift) == EXTRA_LIFT
    return movie, slopes, lift


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--export", action="store_true", help="emit the full signed input for verification")
    args = parser.parse_args()
    movie, slopes, lift = extract()
    values = dict(enumerate((PALETTE[i] for i in lift), 1))
    report = {
        "marked_sha256": MARKED_B47,
        "lift_sha256": digest(lift),
        "generators": len(lift),
        "checked_filled_relators": len(movie) + len(slopes),
        "inverse_product_longitude_values": [INDEX[word_image(word, values)] for word in slopes],
        "positive_meridian": {"generator": 32, "value": one_line(values[32])},
        "image_order": 60,
        "incoming_rail_indices": lift[34:36],
        "raw_cup_indices": lift[36:40],
        "local_crossing_indices": lift[40:56],
        "local_cap_words": LOCAL_CAPS,
        "outgoing_rail_indices": [lift[45], lift[47]],
        "axis": {"word": AXIS, "value": one_line(word_image(AXIS, values))},
        "second_block": {"word": SECOND_BLOCK, "value": one_line(word_image(SECOND_BLOCK, values))},
        "commutator": {
            "word": COMMUTATOR,
            "collapsed_free_word": [],
            "value": one_line(word_image(COMMUTATOR, values)),
            "palette_index": INDEX[word_image(COMMUTATOR, values)],
        },
    }
    if args.export:
        report.update(movie_relators=movie, inverse_product_longitudes=slopes, lift=lift)
    print(json.dumps(report, separators=(",", ":") if args.export else None,
                     indent=None if args.export else 2))


if __name__ == "__main__":
    main()
