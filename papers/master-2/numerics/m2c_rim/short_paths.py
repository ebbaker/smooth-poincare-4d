"""Exhaust the E23 paths of length at most four in the marked meridians."""

from collections import Counter
from hashlib import sha256
from itertools import combinations
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent
SOURCES = {
    "three_dots.json": "35c2c0e3a0d2238d978b42f91b40c97e42fa55def746e7029c3a1c93d27cd0dd",
    "whitehead.json": "b08b59deab1d719a99b7d0abf25b701f46a9ec81614bded0488168010292f1c6",
}
GENERATORS = (1, 2, 3)
LETTERS = (-3, -2, -1, 1, 2, 3)
OMITTED = {"retain_U0": 3, "retain_R": 2}


def read(name):
    data = (HERE / name).read_bytes()
    assert sha256(data).hexdigest() == SOURCES[name], name
    return json.loads(data)


def inverse(word):
    return tuple(-x for x in reversed(word))


def reduce_word(word):
    result = []
    for x in word:
        if result and result[-1] == -x:
            result.pop()
        else:
            result.append(x)
    return tuple(result)


def cyclic_reduce(word):
    word = reduce_word(word)
    start, end = 0, len(word)
    while end - start > 1 and word[start] == -word[end - 1]:
        start += 1
        end -= 1
    return word[start:end]


def substitute(word, images):
    return reduce_word(y for x in word for y in (images[x] if x > 0 else inverse(images[-x])))


def forget(word, generator):
    return reduce_word(x for x in word if abs(x) != generator)


def slide(m, band, lower):
    return reduce_word(m + band + lower + inverse(band))


def reduced_paths(length, prefix=()):
    if len(prefix) == length:
        yield prefix
        return
    for x in LETTERS:
        if not prefix or prefix[-1] != -x:
            yield from reduced_paths(length, prefix + (x,))


def whitehead_cuts():
    for multiplier in LETTERS:
        optional = [x for x in LETTERS if abs(x) != abs(multiplier)]
        for size in range(len(optional) + 1):
            for selection in combinations(optional, size):
                yield multiplier, frozenset(selection) | {multiplier}


CUTS = tuple(whitehead_cuts())


def whitehead_images(multiplier, side):
    images = {abs(multiplier): (abs(multiplier),)}
    for x in GENERATORS:
        if x in images:
            continue
        left = (-multiplier,) if -x in side else ()
        right = (multiplier,) if x in side else ()
        images[x] = left + (x,) + right
    return images


def whitehead_minimum(word):
    word = cyclic_reduce(word)
    stages = []
    assert len(CUTS) == len(set(CUTS)) == 96
    while True:
        edges = Counter(tuple(sorted((x, -y))) for x, y in zip(word, word[1:] + word[:1], strict=True))
        lengths = []
        for multiplier, side in CUTS:
            boundary = sum(count for (x, y), count in edges.items() if (x in side) != (y in side))
            degree = sum(count for edge, count in edges.items() if multiplier in edge)
            lengths.append(len(word) + boundary - degree)
        least = min(lengths)
        assert least <= len(word)
        stage = {"cyclic_word": word, "length": len(word), "Whitehead_type_II_image_lengths": lengths}
        stages.append(stage)
        if least == len(word):
            return {"stages": stages, "orbit_minimum": least, "primitive": least == 1}
        index = lengths.index(least)
        multiplier, side = CUTS[index]
        images = whitehead_images(multiplier, side)
        back = whitehead_images(-multiplier, (side - {multiplier}) | {-multiplier})
        assert all(substitute(images[x], back) == (x,) for x in GENERATORS)
        stage["chosen_type_II_index"] = index
        stage["chosen_basis_images"] = images
        word = cyclic_reduce(substitute(word, images))
        assert len(word) == least


def main():
    source = read("three_dots.json")
    controls = read("whitehead.json")
    assert controls["input_sha256"] == SOURCES["three_dots.json"]
    assert source["basis"] == {"u": 1, "a": 2, "q": 3}
    assert [source["marks"][var]["arc"] for var in ("u", "a", "q", "r")] == [19, 29, 4, 38]
    marked_images = {i: tuple(source["marks"][var]["word"]) for i, var in enumerate(("u", "a", "r"), 1)}
    assert marked_images == {1: (1,), 2: (2,), 3: (3, 2, 3, -2, -3)}
    m, lower = (tuple(source["words"][key]) for key in ("M", "L"))
    exponent_vector = tuple((m + lower).count(x) - (m + lower).count(-x) for x in GENERATORS)
    assert exponent_vector == (1, 0, 0)
    assert slide(m, (), lower) == tuple(source["words"]["positive_slide"])

    projected = {}
    for name, deleted in OMITTED.items():
        receipt_key = name.removeprefix("retain_")
        traces = source["two_dot_projections"][receipt_key]["raw"]["attachment_traces"]
        words = tuple(tuple(trace["word"]) for trace in traces)
        assert words == (forget(m, deleted), forget(lower, deleted))
        projected[name] = words
    checked_controls = {}
    for label, record in controls["controls"].items():
        verdict = whitehead_minimum(record["based_input"])
        assert verdict["orbit_minimum"] == record["terminal_length"]
        assert verdict["primitive"] == record["primitive"]
        checked_controls[label] = verdict

    counts, survivors = [], []
    for length in range(5):
        count = {"length": length, "total": 0, "retain_U0": 0, "retain_R": 0, "both": 0, "primitive": 0}
        for itinerary in reduced_paths(length):
            count["total"] += 1
            band = substitute(itinerary, marked_images)
            word = slide(m, band, lower)
            projections = {}
            for name, deleted in OMITTED.items():
                projected_band = forget(band, deleted)
                projected_m, projected_lower = projected[name]
                based = slide(projected_m, projected_band, projected_lower)
                assert based == forget(word, deleted)
                core = cyclic_reduce(based)
                count[name] += core == (1,)
                projections[name] = {"band": projected_band, "based_slide": based, "cyclic_slide": core}
            if all(row["cyclic_slide"] == (1,) for row in projections.values()):
                count["both"] += 1
                verdict = whitehead_minimum(word)
                count["primitive"] += verdict["primitive"]
                survivors.append({"physical_itinerary": itinerary, "band_in_u_a_q": band, "based_slide": word,
                                  "projections": projections, "Whitehead": verdict})
        assert count["total"] == (6 * 5**(length - 1) if length else 1)
        counts.append(count)

    prior_comparison = {}
    for label, prior in controls["trials"].items():
        itinerary = tuple(source["trials"][label]["marked_itinerary"])
        match, = [row for row in survivors if row["physical_itinerary"] == itinerary]
        assert match["based_slide"] == tuple(prior["based_input"])
        assert match["Whitehead"]["orbit_minimum"] == prior["terminal_length"]
        assert match["Whitehead"]["primitive"] == prior["primitive"]
        prior_comparison[label] = {"physical_itinerary": itinerary, "minimum": prior["terminal_length"]}

    receipt = {"task": "SP4-M2C E23", "inputs_sha256": SOURCES, "physical_letters": {"u": 1, "a": 2, "r": 3},
               "free_basis": source["basis"], "physical_images_in_free_basis": marked_images,
               "common_full_slide_exponent_vector": exponent_vector,
               "type_II_cut_order": [(multiplier, sorted(side)) for multiplier, side in CUTS],
               "counts_by_physical_length": counts, "controls": checked_controls,
               "both_projection_survivors": survivors, "E22_comparison": prior_comparison}
    print(json.dumps(receipt, separators=(",", ":")))


if __name__ == "__main__":
    main()
