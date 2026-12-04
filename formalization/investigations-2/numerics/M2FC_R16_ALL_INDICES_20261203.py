"""Read signed movies at thirty consecutive fourth-station indices.

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance. R16
uses five restrictions at -2 through 2. The infinite family follows from
the signed filling theorem. Actual serving/effort telemetry unavailable.
"""
import json
from pathlib import Path

from M2FC_B48_FRAMED_LONGITUDE_20261203 import build_word
from M2FC_B48_LITERAL_20261203 import indexed_values
from M2FC_R16_MATERIAL_20261203 import SCIENCE, marked_presentation, read_candidate
from m2c_e64_peripheral import inverse_text, presentation, reduce_text
from m2c_e80_replay import IDENTITY, INDEX, digest, generated_group, order, word_image

HERE = Path(__file__).resolve().parent


def witnesses():
    doubles = json.loads((HERE / "M2FC_R16_ORDER_FIVE_20261203.json").read_text())
    return {
        -2: doubles["outcomes"]["-2"]["attempts"][-1]["assignment"],
        -1: read_candidate(HERE / "M2FC_R16_OPPOSITE_UNIT_20261203.json"),
        0: json.loads((SCIENCE / "m2c_b46_two_lifts.json").read_text())["assignment"],
        1: read_candidate(HERE / "M2FC_R16_OTHER_COLORS_20261203.json"),
        2: doubles["outcomes"]["2"]["attempts"][-1]["assignment"],
    }


def read_index(old, n, colors, source_index, disk_order):
    movie = []
    unit = [["A", "B", 1], ["B", "A", 1]] if n >= 0 else [["B", "A", -1], ["A", "B", -1]]
    extra = unit * abs(n)
    for kind, name, body in old["movie"]:
        if (kind, name) == ("crossings", "station 4"):
            assert body[:3] == [["B", "R", -1], ["A", "L", -1], ["B", "L", -1]]
            body = body[:3] + extra + body[3:]
        movie.append([kind, name, body])
    rows, holes, root, ambient = presentation(movie, range(31))
    old_names = old["generator_names"]
    names = old_names[:1349] + [f"crossing {a}/{b}" for a, b, _ in extra] + old_names[1349:]
    marked = dict(initial_holes=[1, 2], root_meridian=root, generator_names=names,
                  movie_relators=rows, inverse_product_longitudes=holes, movie=movie)
    assert root == 32 and list(map(len, holes)) == [1494, 193]
    assert len(names) == len(rows) == 16281 + 2 * abs(n)
    values = indexed_values(marked, colors)
    assert all(word_image(w, values) == IDENTITY for w in rows + holes)
    w4 = word_image([1349, 1348], values)
    assert INDEX[values[root]] == 1 and order(w4) == disk_order
    assert len(generated_group(set(values.values()))) == 60
    longitude, writhe = build_word(marked)
    assert writhe == -28 + 2 * n and len(longitude) == 14533 + 2 * abs(n) + abs(writhe)
    tape = "".join(ambient[j] if j > 0 else inverse_text(ambient[-j]) for j in longitude)
    assert reduce_text(tape) == "y"
    return dict(index=n, source_index=source_index, seed=[colors[i] for i in (0, 30, 31)],
                marked_sha256=digest(marked), filled_relators=len(rows)+2,
                hole_word_hashes=list(map(digest, holes)), native_meridian=INDEX[values[root]],
                native_longitude=INDEX[word_image(longitude, values)], native_longitude_sha256=digest(longitude),
                disk=INDEX[w4], disk_order=order(w4),
                indexed_lift_sha256=digest([INDEX[values[j]] for j in range(1, len(names)+1)]))


def main():
    old, vectors = marked_presentation(0), witnesses()
    result = []
    for n in range(-15, 15):
        r = (n + 2) % 5 - 2
        result.append(read_index(old, n, vectors[r], r, 5))
    prefixes = {-2: "1321f0d7281d", -1: "00663c72b62f", 0: "dddc5892c991",
                1: "d3066e93b3f4", 2: "5b07b489e06e"}
    for row in result:
        n = row["index"]
        if n in prefixes:
            assert row["marked_sha256"].startswith(prefixes[n])
    print(json.dumps(dict(station=4, other_three=[0, 0, 0], signed_examples=result), indent=2))


if __name__ == "__main__":
    main()
