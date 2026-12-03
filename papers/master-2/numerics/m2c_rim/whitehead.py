"""Exact Whitehead minimization of single oriented cyclic words for M2C E22."""

from collections import Counter
from hashlib import sha256
from itertools import permutations, product
import json
from pathlib import Path


BASIS = (1, 2, 3)  # u=x19, a=x29, q=x4
LETTERS = (1, -1, 2, -2, 3, -3)
# Only in these itineraries does letter 3 mean the marked r=x38.
MARKED_ITINERARIES = {"b1": (-1, 2, 2, -3), "b2": (-1, -3, 2, 2)}
MARKED_R = (3, 2, 3, -2, -3)
TYPE_I_COUNT = 48
INPUT_SHA256 = "35c2c0e3a0d2238d978b42f91b40c97e42fa55def746e7029c3a1c93d27cd0dd"


def inverse(word):
    return tuple(-letter for letter in reversed(word))


def freely_reduce(word):
    reduced = []
    for letter in word:
        if reduced and reduced[-1] == -letter:
            reduced.pop()
        else:
            reduced.append(letter)
    return tuple(reduced)


def cyclic_word(word):
    reduced = freely_reduce(word)
    first, last = 0, len(reduced)
    while last - first > 1 and reduced[first] == -reduced[last - 1]:
        first += 1
        last -= 1
    core = reduced[first:last]
    return min((core[index:] + core[:index] for index in range(len(core))), default=())


def substitute(word, images):
    signed_images = {**images, **{-letter: inverse(image) for letter, image in images.items()}}
    return freely_reduce(letter for original in word for letter in signed_images[original])


def type_two_images(multiplier, side):
    # A contains the multiplier and excludes its inverse. The multiplier is fixed.
    images = {}
    for letter in BASIS:
        if letter == abs(multiplier):
            images[letter] = (letter,)
        else:
            left = (-multiplier,) if -letter in side else ()
            right = (multiplier,) if letter in side else ()
            images[letter] = left + (letter,) + right
    return images


def type_two_moves():
    for multiplier in LETTERS:
        others = [letter for letter in LETTERS if abs(letter) != abs(multiplier)]
        for mask in range(1 << len(others)):
            side = {multiplier} | {letter for bit, letter in enumerate(others) if mask & (1 << bit)}
            images = type_two_images(multiplier, side)
            reverse_side = (side - {multiplier}) | {-multiplier}
            reverse = type_two_images(-multiplier, reverse_side)
            for letter in BASIS:
                assert substitute(images[letter], reverse) == (letter,)
                assert substitute(reverse[letter], images) == (letter,)
            yield multiplier, mask, tuple(letter for letter in LETTERS if letter in side), images


def all_stage_moves(word, moves):
    # Signed permutations preserve cyclic length. Check this on each recorded word.
    type_one_count = 0
    for order in permutations(BASIS):
        for signs in product((1, -1), repeat=len(BASIS)):
            images = {x: (sign * y,) for x, y, sign in zip(BASIS, order, signs, strict=True)}
            assert len(cyclic_word(substitute(word, images))) == len(word)
            type_one_count += 1
    assert type_one_count == TYPE_I_COUNT

    # The gaps computed by direct substitution also have a Whitehead graph check.
    graph_edges = [(left, -right) for left, right in zip(word, word[1:] + word[:1], strict=True)]
    lengths = {multiplier: [] for multiplier in LETTERS}
    best_move = None
    best_word = word
    for multiplier, mask, side, images in moves:
        image = cyclic_word(substitute(word, images))
        cut = sum((left in side) != (right in side) for left, right in graph_edges)
        degree = sum(abs(letter) == abs(multiplier) for letter in word)
        assert len(image) == len(word) + cut - degree
        assert mask == len(lengths[multiplier])
        lengths[multiplier].append(len(image))
        if len(image) < len(best_word):
            best_word = image
            best_move = {"multiplier": multiplier, "mask": mask, "side": side, "images": images}

    all_lengths = [value for row in lengths.values() for value in row]
    return best_word, {
        "cyclic_word": word,
        "length": len(word),
        "type_i_count": type_one_count,
        "type_ii_length_by_multiplier_and_mask": lengths,
        "type_ii_length_histogram": dict(sorted(Counter(all_lengths).items())),
        "chosen_reducing_map": best_move,
    }


def minimize(word, moves):
    initial = cyclic_word(word)
    current = initial
    stages = []
    while True:
        image, stage = all_stage_moves(current, moves)
        stages.append(stage)
        if stage["chosen_reducing_map"] is None:
            return {
                "based_input": word,
                "initial_cyclic_word": initial,
                "stages": stages,
                "terminal_cyclic_word": current,
                "terminal_length": len(current),
                "primitive": len(current) == 1,
            }
        current = image


def main():
    moves = tuple(type_two_moves())
    assert len(moves) == 96
    controls = {
        "basis_generator": (1,),
        # Apply u->ua, then a->ar, then r->ru to u. Finally conjugate by r^-1 a.
        "disguised_primitive": (-3, 2, 1, 2, 3, 1, -2, 3),
        "nonprimitive_with_coprime_exponents": (1, 1, 2, 2, 2),
    }
    checked_controls = {label: minimize(word, moves) for label, word in controls.items()}
    assert checked_controls["basis_generator"]["terminal_length"] == 1
    assert checked_controls["disguised_primitive"]["terminal_length"] == 1
    assert len(checked_controls["disguised_primitive"]["stages"]) > 1
    assert checked_controls["nonprimitive_with_coprime_exponents"]["terminal_length"] == 5

    input_path = Path(__file__).with_name("three_dots.json")
    data = input_path.read_bytes()
    assert sha256(data).hexdigest() == INPUT_SHA256
    source = json.loads(data)
    basis = {"u": 1, "a": 2, "q": 3}
    assert source["basis"] == basis
    assert tuple(source["marks"]["r"]["word"]) == MARKED_R
    m = tuple(source["words"]["M"])
    lower = tuple(source["words"]["L"])
    results = {}
    for label, itinerary in MARKED_ITINERARIES.items():
        row = source["trials"][label]
        band = substitute(itinerary, {1: (1,), 2: (2,), 3: MARKED_R})
        assert tuple(row["marked_itinerary"]) == itinerary
        assert tuple(row["band"]) == band
        based_word = tuple(row["word"])
        assert set(based_word) <= set(LETTERS)
        assert freely_reduce(m + band + lower + inverse(band)) == based_word
        assert cyclic_word(row["cyclic"]) == cyclic_word(based_word)
        exponents = tuple(based_word.count(letter) - based_word.count(-letter) for letter in BASIS)
        assert exponents == (1, 0, 0)
        projections = {
            "omit_U0": cyclic_word(letter for letter in based_word if abs(letter) != 2),
            "omit_R": cyclic_word(letter for letter in based_word if abs(letter) != 3),
        }
        assert projections == {"omit_U0": (1,), "omit_R": (1,)}
        results[label] = minimize(based_word, moves)
        results[label]["band"] = band
        results[label]["marked_itinerary"] = itinerary
        results[label]["two_dot_cyclic_words"] = projections
    receipt = {
        "task": "SP4-M2C E22",
        "input": input_path.name,
        "input_sha256": sha256(data).hexdigest(),
        "basis": basis,
        "marked_r": MARKED_R,
        "signed_letter_order": LETTERS,
        "mask_order": "Bit positions follow signed_letter_order after deleting the multiplier and its inverse.",
        "cyclic_normalization": "Rotate to the lexicographically first signed-integer tuple after cyclic reduction. Do not invert.",
        "controls": checked_controls,
        "trials": results,
    }
    print(json.dumps(receipt, separators=(",", ":")))


if __name__ == "__main__":
    main()
