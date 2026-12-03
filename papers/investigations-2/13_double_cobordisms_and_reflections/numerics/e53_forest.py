"""Exact E42-basis reductions of the frozen R21 forest."""

import argparse
from collections import Counter
from hashlib import sha256
from itertools import combinations, pairwise

from e29_band_word import RELATORS, annotated_lifts, free_reduce, inverse, multiply
from e29_band_word import read_earlier_rows
from e42_band_basis import rank_preserving_rose, substitute


SECTION = dict(x=1, X=-1, y=3, Y=-3)
FIXED_ORDER = (8, 9, 10, 6, 7, 13)
WHITEHEAD_STEPS = (
    (-3, (-3, 2, 4, 5)), (3, (-4, 3)), (-1, (-2, -1)), (-4, (-4, 2)),
    (-3, (-3, -2, 5)), (-4, (-4, 2)), (1, (-5, 1, 2, 5)),
    (2, (-5, -4, 2)), (-3, (-5, -3, 5)), (-3, (-5, -3)),
    (-3, (-5, -3)), (4, (4, 5)), (-4, (-4, -2)), (-3, (-3, 5)),
    (1, (-2, 1, 4)),
)


def cyclic(word):
    left, right = 0, len(word)
    while right - left >= 2 and word[left] == -word[right - 1]:
        left += 1
        right -= 1
    return word[left:right]


def presentation():
    rows = read_earlier_rows()
    images = [free_reduce(w + RELATORS[i - 1] + w[::-1].swapcase()) for i, w in rows]
    _, labels, old_generators = rank_preserving_rose(images)
    assert labels[0] == "x" and labels[2] == "y"
    relations = {}
    for family in (1, 2):
        family_rows = [j for j, (i, _) in enumerate(rows, 1) if i == family]
        for a, b in pairwise(family_rows):
            wa, wb = rows[a - 1][1], rows[b - 1][1]
            connector = tuple(SECTION[x] for x in free_reduce(wa + wb[::-1].swapcase()))
            relations[a, b] = multiply(old_generators[a - 1], connector,
                                       inverse(old_generators[b - 1]), inverse(connector))
    assert len(relations) == 21 and next(iter(relations)) == (1, 3)
    return images, labels, old_generators, relations


def check_first_band(images, old_generators, first_relation):
    (old_x, old_y), _, _ = annotated_lifts(images)
    old_d = multiply(old_x * 4, old_y, inverse(old_x) * 4)
    assert substitute(old_x, old_generators) == (1,)
    assert substitute(old_y, old_generators) == (3,)
    actual = multiply((1,), old_d, (-3,), inverse(old_d))
    assert substitute(actual, old_generators) == first_relation


def eligible(word):
    return sorted(p for p, count in Counter(map(abs, word)).items()
                  if count == 1 and p not in (1, 3))


def eliminate(relators, edge, petal):
    word = relators[edge]
    assert petal in eligible(word)
    position = next(i for i, letter in enumerate(word) if abs(letter) == petal)
    solution = multiply(inverse(word[:position]), inverse(word[position + 1:]))
    if word[position] < 0:
        solution = inverse(solution)
    images = [(i,) for i in range(1, 24)]
    images[petal - 1] = solution
    assert substitute(word, images) == ()
    remainder = {key: cyclic(substitute(relator, images))
                 for key, relator in relators.items() if key != edge}
    assert all(petal not in map(abs, w) for w in remainder.values())
    return solution, remainder


def ordered_reduction(relators):
    remaining = relators.copy()
    for petal in FIXED_ORDER:
        edge = next(iter(remaining))
        solution, remaining = eliminate(remaining, edge, petal)
        print("ordered:", edge, petal, len(solution))
        if petal == 8:
            print("first p8 solution:", *solution)
    assert next(iter(remaining)) == (8, 9)
    assert not eligible(remaining[8, 9])
    return remaining


def whitehead_images(multiplier, subset):
    result = []
    for petal in range(1, 24):
        if petal == abs(multiplier):
            result.append((petal,))
            continue
        prefix = (-multiplier,) if -petal in subset else ()
        suffix = (multiplier,) if petal in subset else ()
        result.append(prefix + (petal,) + suffix)
    return result


def check_nonprimitive(word):
    lengths = [len(word)]
    for multiplier, subset in WHITEHEAD_STEPS:
        images = whitehead_images(multiplier, subset)
        assert images[0] == (1,) and images[2] == (3,)
        word = cyclic(substitute(word, images))
        lengths.append(len(word))
    assert lengths[0] == 158 and lengths[-1] == 31
    assert all(a > b for a, b in pairwise(lengths))
    support = set(map(abs, word))
    assert support == {1, 2, 3, 4, 5}
    letters = sorted(support | {-i for i in support})
    lengths_at_end = Counter()
    for multiplier in letters:
        optional = [letter for letter in letters if abs(letter) != abs(multiplier)]
        for size in range(len(optional) + 1):
            for subset in combinations(optional, size):
                images = whitehead_images(multiplier, subset + (multiplier,))
                lengths_at_end[len(cyclic(substitute(word, images)))] += 1
    assert sum(lengths_at_end.values()) == 2560 and min(lengths_at_end) == 31
    print("Whitehead lengths:", *lengths)
    print("Whitehead terminal:", *word)
    print("Whitehead terminal length census:", sorted(lengths_at_end.items()))


def alternate_reduction(relators):
    _, remaining = eliminate(relators, (1, 3), 8)
    eliminated = [8]
    while True:
        candidates = []
        for edge, word in remaining.items():
            for petal in eligible(word):
                solution, trial = eliminate(remaining, edge, petal)
                eligible_count = sum(bool(eligible(w)) for w in trial.values())
                score = (-eligible_count, sum(map(len, trial.values())), edge, petal)
                candidates.append((score, len(solution), trial))
        if not candidates:
            break
        score, length, remaining = min(candidates, key=lambda record: record[0])
        _, _, edge, petal = score
        eliminated.append(petal)
        print("alternate:", edge, petal, length)
    assert len(eliminated) == 16
    assert all(not eligible(w) for w in remaining.values())
    print("alternate surviving petals:", *sorted(set(range(1, 24)) - set(eliminated)))
    return remaining


def show_words(relators, show_full):
    for edge, word in relators.items():
        encoded = ",".join(map(str, word))
        print(edge, len(word), sha256(encoded.encode("ascii")).hexdigest())
        if show_full:
            print(encoded)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--words", action="store_true",
                        help="emit the signed initial and remaining cyclic words")
    args = parser.parse_args()
    images, labels, old_generators, relations = presentation()
    check_first_band(images, old_generators, relations[1, 3])
    relators = {edge: cyclic(word) for edge, word in relations.items()}
    assert all(free_reduce("".join(labels[p - 1] if p > 0 else labels[-p - 1].upper()
                                   for p in word)) == "" for word in relators.values())
    print("Initial lengths:", *(len(word) for word in relators.values()))
    if args.words:
        show_words(relators, True)
    ordered = ordered_reduction(relators)
    check_nonprimitive(ordered[8, 9])
    print("Ordered remaining:")
    show_words(ordered, args.words)
    alternate = alternate_reduction(relators)
    print("Alternate remaining:")
    show_words(alternate, args.words)


if __name__ == "__main__":
    main()
