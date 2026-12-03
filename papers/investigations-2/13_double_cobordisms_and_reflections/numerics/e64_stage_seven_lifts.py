"""Check the 30 R26 stage-seven prefixes using seven Whitehead certificates."""

from e29_band_word import inverse, multiply
from e56_changed_lift import SECTION, ambient, forest, relation
from e62_primitive import (ELIMINATE, cyclic_reduce, moves, signed_digest,
                           substitute, support, verify_inverse)


def stage_seven():
    labels, generators, edges = forest()
    relators = [relation(edge, generators) for edge in edges[:7]]
    assert (edges[6].left, edges[6].right) == (8, 9)
    for stage, petal in enumerate(ELIMINATE):
        word = relators[stage]
        (j,) = (j for j, letter in enumerate(word) if abs(letter) == petal)
        left, right = word[:j], word[j + 1:]
        replacement = (multiply(inverse(left), inverse(right)) if word[j] > 0
                       else multiply(right, left))
        assert substitute(word, petal, replacement) == ()
        generators = [substitute(word, petal, replacement) for word in generators]
        relators[stage + 1:] = [substitute(word, petal, replacement)
                                for word in relators[stage + 1:]]
    connector = edges[6].connector
    left = generators[7]
    right = multiply(connector, inverse(generators[8]), inverse(connector))
    assert (len(left), len(generators[8]), len(right)) == (39, 135, 133)
    assert support(left) == support(right) == [1, 2, 3, 4, 5]
    assert multiply(left, right) == relators[6]
    digest = signed_digest(cyclic_reduce(relators[6]))
    assert digest == "5997a5d70ef4a414689789b3cd0965cb10bb9b6e11ff796817f1aba6ced49bf4"
    return labels, left, right


def preferred_move(word):
    outcomes = list(moves(word))
    multiplier, members, after = min(outcomes, key=lambda item: len(item[2]))
    if len(after) == len(word):
        return None, len(outcomes), sum(len(w) == len(word) for _, _, w in outcomes)
    verify_inverse(word, multiplier, members, after)
    return (multiplier, members, after), len(outcomes), 0


def reduce_and_report(petal, sign, word):
    word = cyclic_reduce(word)
    start = len(word)
    lengths = [start]
    print(f"\np{petal}, sign {sign:+d}")
    while len(word) > 1:
        move, count, ties = preferred_move(word)
        if move is None:
            print("Lengths:", lengths)
            print("Terminal support:", support(word))
            print(f"Terminal moves: {count}, preserving length: {ties}")
            print("Terminal signed word:", *word)
            print("Terminal digest:", signed_digest(word))
            return len(word)
        multiplier, members, after = move
        print(f"{len(word)} -> {len(after)}: multiplier {multiplier}, subset {sorted(members)}")
        word = after
        lengths.append(len(word))
    print("Reached a basis letter:", *word)
    return len(word)


def main():
    labels, left, right = stage_seven()
    active = set(support(left))
    available = set(range(1, 24)) - set(ELIMINATE) - {1, 3}
    core_petals = sorted(available & active)
    outside_petals = sorted(available - active)
    assert (core_petals, len(outside_petals)) == ([2, 4, 5], 12)
    prefixes = {j: (j, -SECTION[labels[j - 1]]) for j in available}
    candidates = {}
    for j in sorted(available):
        assert ambient(prefixes[j], labels) == ""
        for sign in (-1, 1):
            prefix = prefixes[j] if sign > 0 else inverse(prefixes[j])
            word = multiply(left, prefix, right, inverse(prefix))
            assert ambient(word, labels) == ""
            candidates[j, sign] = word

    minima = {}
    for j in core_petals:
        for sign in (-1, 1):
            minima[j, sign] = reduce_and_report(j, sign, candidates[j, sign])
    representative = outside_petals[0]
    representative_word = candidates[representative, 1]
    outside_minimum = reduce_and_report(representative, 1, representative_word)
    for j in outside_petals:
        for sign in (-1, 1):
            prefix = prefixes[j] if sign > 0 else inverse(prefixes[j])
            # In the complementary basis z_j, send z_representative to z_j^sign.
            # The corresponding image of p_representative is z_j^sign times
            # its own section letter. No other complementary letter is in the word.
            image = multiply(prefix, (SECTION[labels[representative - 1]],))
            assert substitute(representative_word, representative, image) == candidates[j, sign]
            minima[j, sign] = outside_minimum

    assert len(minima) == 30
    print("\nComplete trial (petal, sign, initial cyclic length, minimum):")
    for key, value in minima.items():
        print(*key, len(cyclic_reduce(candidates[key])), value)


if __name__ == "__main__":
    main()
