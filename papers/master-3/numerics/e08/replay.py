#!/usr/bin/env python3
"""Replay the specified prism relator moves without searching a word graph."""

from pathlib import Path
from runpy import run_path


ROOT = Path(__file__).resolve().parents[4]
ACS_REPLAY = (
    ROOT / "papers/investigations-2/14_andrews_curtis_and_handle_presentations"
    / "02_six_product_paths/numerics/e02_native_replay.py"
)


def main():
    owner = run_path(str(ACS_REPLAY))
    owner["main"]()
    invert = owner["inv"]
    reduce_word = owner["reduce_word"]

    # Owner's literal rank-two replay uses zero-based slots.
    pair = ["xY", "X"]
    path = [("invert", 0), ("invert", 1), ("right_multiply", 0, 1)]
    endpoint = pair
    for move in path:
        endpoint = owner["act"](endpoint, move)
    assert endpoint == ["y", "x"]
    for move in owner["undo"](path):
        endpoint = owner["act"](endpoint, move)
    assert endpoint == pair
    print("Rank-two based ledger: xY,X -> yX,X -> yX,x -> y,x; reverse passed")

    def step(words, move):
        op, slot, argument, sign = move
        if op == "product":
            other = words[argument]
            factor = other if sign == 1 else invert(other)
            words[slot] = reduce_word(words[slot] + factor)
        elif op == "conjugate":
            whisker = argument if sign == 1 else invert(argument)
            words[slot] = reduce_word(whisker + words[slot] + invert(whisker))
        else:
            assert op == "invert"
            words[slot] = invert(words[slot])

    for order in (3, 5, 7, 9, 11):
        # Set the stable letter to 1 by eliminating it with its own relator.
        start = ["aaBB", "baBa", "c" * order, "acAC", "bcBC", "aB", "A", "cc"]
        k = (order - 1) // 2
        moves = [("product", 2, 7, -1)] * k + [("product", 7, 2, -1)] * 2
        moves += [
            ("invert", 6, None, 1),
            ("product", 5, 6, -1),
            ("conjugate", 5, "A", 1),
            ("invert", 5, None, 1),
        ]
        unit_slot = {"a": 6, "b": 5, "c": 2}
        for slot in (0, 1, 3, 4):
            for letter in reversed(start[slot]):
                sign = -1 if letter.islower() else 1
                moves.append(("product", slot, unit_slot[letter.lower()], sign))
        words = start.copy()
        for move in moves:
            step(words, move)
        assert words == ["", "", "c", "", "", "b", "a", ""]
        for op, slot, argument, sign in reversed(moves):
            step(words, (op, slot, argument, -sign))
        assert words == start
        print(f"n={order}: k={k}, {len(moves)} relator moves each way, endpoints passed")


if __name__ == "__main__":
    main()
