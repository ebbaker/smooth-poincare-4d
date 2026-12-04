"""Paired native colors and four-disk sample movies, formal R16 (3 December 2026).

For Edward B. Baker III with OpenAI Codex assistance. B49 inputs are pinned
by the full indexed lifts. Actual serving/effort telemetry unavailable.
"""
from collections import deque
import json
from pathlib import Path

from M2FC_R16_MATERIAL_20261203 import SCIENCE, audit_candidate, marked_presentation, read_candidate
from M2FC_B48_LITERAL_20261203 import indexed_values
from M2FC_B48_FRAMED_LONGITUDE_20261203 import build_word
from m2c_b44_exterior import Presentation
from m2c_b47_band import elementary, pack
from m2c_e80_replay import IDENTITY, INDEX, PALETTE, compose, digest, order, word_image

HERE = Path(__file__).resolve().parent
SOURCES = [HERE / "M2FC_R16_OTHER_COLORS_20261203.json", SCIENCE / "m2c_b49_fourth.json"]
LIFTS = ["7c998458deb15493c6e900c7c372198c9686970d7d71a6d992d08b4c5e190447",
         "8fa6d878e213062823becf825a079ee72d8db788fd32384d70e2a64f897f7f32"]


def closure_size(pairs):
    """Enumerate the finite product subgroup by right multiplication."""
    start = (IDENTITY, IDENTITY)
    queue, seen = deque([start]), {start}
    while queue:
        u, v = queue.popleft()
        for a, b in pairs:
            nxt = (compose(u, a), compose(v, b))
            if nxt not in seen:
                seen.add(nxt)
                queue.append(nxt)
    return len(seen)


def changed_movie(turns):
    movie = []
    group = Presentation(range(31))
    station_turns = dict(zip([f"station {j}" for j in range(1, 5)], turns, strict=True))
    for kind, name, data in marked_presentation(0)["movie"]:
        if kind == "crossings" and name in station_turns:
            n = station_turns[name]
            assert data[:3] == [["B", "R", -1], ["A", "L", -1], ["B", "L", -1]]
            unit = [["A", "B", 1], ["B", "A", 1]] if n > 0 else [["B", "A", -1], ["A", "B", -1]]
            data = data[:3] + unit * abs(n) + data[3:]
        event = [kind, name, data]
        for command, *args in elementary(event):
            getattr(group, command)(*args)
        movie.append(event)
    group.finish()
    return pack(group, movie)


def sample(turns, colors):
    marked = changed_movie(turns)
    values = indexed_values(marked, colors)
    rows = marked["movie_relators"] + marked["inverse_product_longitudes"]
    assert all(word_image(word, values) == IDENTITY for word in rows)
    longitude, writhe = build_word(marked)
    return dict(turns=turns, marked_sha256=digest(marked), filled_relations=len(rows),
                positive_meridian=INDEX[values[32]], framed_longitude=INDEX[word_image(longitude, values)],
                blackboard_degree=writhe, framed_word_sha256=digest(longitude))


def pair_period(a, b):
    w = compose(b, a)
    power = IDENTITY
    for n in range(1, order(w) + 1):
        power = compose(power, w)
        if all(compose(power, c) == compose(c, power) for c in (a, b)):
            return n
    raise AssertionError("the disk order must fix both rails")


def main():
    marked = marked_presentation()
    assert digest(changed_movie([0, 0, 0, 1])) == digest(marked)
    lifts, vectors, periods = [], [], []
    for path, expected in zip(SOURCES, LIFTS, strict=True):
        vector = read_candidate(path)
        checks, lift = audit_candidate(marked, vector)
        assert checks["image_order"] == 60 and digest(lift) == expected
        lifts.append([PALETTE[c] for c in lift])
        vectors.append(vector)
        periods.append([pair_period(PALETTE[lift[j-2]], PALETTE[lift[j-1]])
                        for j in [36, 523, 1102, 1349]])
    assert periods == [[1, 2, 1, 5], [2, 1, 2, 5]]
    def paired(i):
        return tuple(lift[i - 1] for lift in lifts)

    short_size = closure_size([paired(i) for i in [1, 2, 6, 32]])
    indices = [32]
    pairs = [paired(32)]
    size = closure_size(pairs)
    for i in range(1, 32):
        trial = closure_size(pairs + [paired(i)])
        if trial > size:
            indices.append(i)
            pairs.append(paired(i))
            size = trial
        if size == 3600:
            break
    assert size == 3600
    a = PALETTE[1]
    assert closure_size([(a, a), (IDENTITY, a)]) == 9
    samples = [sample([1, 2, -1, -4], vectors[0]), sample([2, -1, -2, 6], vectors[1])]
    print(json.dumps(dict(indexed_digests=LIFTS, knot_peripheral_image_size=9,
                          full_paired_image_size=size, generating_indices=indices,
                          subgroup_on_1_2_6_32=short_size,
                          generating_color_pairs=[[INDEX[g] for g in p] for p in pairs],
                          outside_pair_periods=periods, simultaneous_signed_samples=samples), indent=2))


if __name__ == "__main__":
    main()
