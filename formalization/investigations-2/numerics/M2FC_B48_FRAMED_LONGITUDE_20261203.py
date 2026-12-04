"""Trace the ordered B48 attaching torus and audit its framed longitude.

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
Fixed M2F-C peripheral check at 2bf2fe8f26d5 against the E87 return.
Independent serving variant and realized effort are unavailable.
"""

import argparse
from collections import defaultdict
from hashlib import sha256
from itertools import count
import json

from M2FC_B48_LITERAL_20261203 import (
    LEAD_RECEIPT,
    audit,
    old_export,
    read_assignment,
    reconstruct,
)
from m2c_e64_peripheral import inverse_text, presentation, reduce_text
from m2c_e80_replay import INDEX, PALETTE, digest, one_line, order, word_image

E87_FRAMED_WORD = "ad55c9d7277662565b9821960bd0a3f20aa119a2623b6006d554de523f193f8f"
AMBIENT_TAPE = "330cd7699be75f452d2fba048a85c6c27bb176733b61ffd4f72ffdf850cd9504"


def trace_blackboard(marked):
    """Follow the physical upward root through the oriented crossing ports."""
    vertices = count()
    tracks = range(31)
    initial = {track: next(vertices) for track in tracks}
    ports = initial.copy()
    labels = dict(enumerate(range(1, 32)))
    generators = count(32)
    edges = defaultdict(list)
    signed_letters = {}
    crossings = []
    root = None

    def join(left, right):
        edges[left].append(right)
        edges[right].append(left)

    for kind, first, second in marked["movie"]:
        if kind == "cup":
            cup, left, right = (next(vertices) for _ in range(3))
            label = next(generators)
            join(cup, left)
            join(cup, right)
            ports[first], ports[second] = left, right
            labels[first], labels[second] = -label, label
            if root is None:
                assert (first, second, label) == ("L", "R", marked["root_meridian"])
                root = (cup, right)
        elif kind == "cap":
            join(ports.pop(first), ports.pop(second))
            labels.pop(first)
            labels.pop(second)
        elif kind == "rename":
            ports[second] = ports.pop(first)
            labels[second] = labels.pop(first)
        else:
            assert kind == "crossings"
            for high, low, power in second:
                high_in, high_out, low_in, low_out = (next(vertices) for _ in range(4))
                join(ports[high], high_in)
                join(ports[low], low_in)
                join(high_in, high_out)
                join(low_in, low_out)
                ports[high], ports[low] = high_out, low_out
                # The common low-Y stem contributes the inverse conjugator in forward time.
                letter = -power * labels[low]
                signed_letters[high_in, high_out] = letter
                signed_letters[high_out, high_in] = -letter
                crossings.append(((high_in, high_out), (low_in, low_out), power))
                labels[high] = next(generators)
    assert initial.keys() == ports.keys() == labels.keys()
    assert next(generators) == 1 + len(marked["generator_names"])
    for track, start in initial.items():
        join(ports[track], start)
    assert all(len(neighbors) == 2 for neighbors in edges.values())

    start, next_vertex = root
    previous, current = start, next_vertex
    walked = set()
    blackboard = []
    while True:
        step = (previous, current)
        assert step not in walked and step[::-1] not in walked
        walked.add(step)
        if step in signed_letters:
            blackboard.append(signed_letters[step])
        if current == start:
            break
        (following,) = (vertex for vertex in edges[current] if vertex != previous)
        previous, current = current, following

    def orientation(edge):
        return int(edge in walked) - int(edge[::-1] in walked)

    writhe = sum(-power * orientation(high) * orientation(low) for high, low, power in crossings)
    return blackboard, writhe


def build_word(marked):
    blackboard, writhe = trace_blackboard(marked)
    meridian = marked["root_meridian"]
    correction = [meridian] * -writhe if writhe <= 0 else [-meridian] * writhe
    return correction + blackboard, writhe


def framed_word():
    """Return the positive B48 framed longitude as a one-based signed word."""
    marked, _ = reconstruct(old_export())
    word, writhe = build_word(marked)
    assert (len(word), writhe, digest(word)) == (14561, -26, E87_FRAMED_WORD)
    return word


def check_turn(marked, colors, turn):
    word, writhe = build_word(marked)
    assert writhe == -28 + 2 * turn
    assert len(word) + writhe == 14533 + 2 * abs(turn)
    _, _, _, refilling = presentation(marked["movie"], range(31))
    tape = "".join(refilling[i] if i > 0 else inverse_text(refilling[-i]) for i in word)
    assert len(tape) == 1687 and sha256(tape.encode()).hexdigest() == AMBIENT_TAPE
    assert reduce_text(tape) == "y"

    checked, lift = audit(marked, colors)
    assert not checked["failed_movie_relators_1_based"] and checked["inverse_product_longitudes"] == [0, 0]
    assert checked["positive_meridian_order"] == 3 and checked["image_order"] == 60
    values = dict(enumerate((PALETTE[i] for i in lift), 1))
    meridian = values[marked["root_meridian"]]
    longitude = word_image(word, values)
    assert word_image([marked["root_meridian"]] + word, values) == word_image(
        word + [marked["root_meridian"]], values
    )
    return {
        "n": turn,
        "marked_sha256": digest(marked),
        "indexed_lift_sha256": digest(lift),
        "blackboard_length": len(word) + writhe,
        "blackboard_meridian_degree": writhe,
        "framed_length": len(word),
        "framed_sha256": digest(word),
        "mu": one_line(meridian),
        "lambda": one_line(longitude),
        "lambda_index": INDEX[longitude],
        "lambda_order": order(longitude),
        "longitude_after_meridional_refilling": reduce_text(tape),
    }, word


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--export", action="store_true", help="include the positive B48 signed framed word")
    args = parser.parse_args()
    restored = old_export()
    positive, _ = reconstruct(restored)
    negative, _ = reconstruct(restored, turn=-1)
    colors = read_assignment(LEAD_RECEIPT)
    tested = [check_turn(marked, colors, turn) for turn, marked in (
        (0, restored["marked"]), (1, positive), (-1, negative)
    )]
    assert tested[1][0]["framed_sha256"] == E87_FRAMED_WORD
    result = {"basis": "positive meridian +g32 and the zero-framed +K pushoff from the same low-Y stem",
              "tests": [row for row, _ in tested]}
    if args.export:
        result["framed_word"] = tested[1][1]
    print(json.dumps(result, separators=(",", ":") if args.export else None,
                     indent=None if args.export else 2))


if __name__ == "__main__":
    main()
