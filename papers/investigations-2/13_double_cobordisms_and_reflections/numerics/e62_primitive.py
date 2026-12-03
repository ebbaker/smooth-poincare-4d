"""E62. First seven canonical relations and a Whitehead certificate."""

from collections import Counter
from hashlib import sha256

from e29_band_word import RELATORS, free_reduce, inverse, multiply, read_earlier_rows
from e42_band_basis import rank_preserving_rose


SECTION = {"x": 1, "X": -1, "y": 3, "Y": -3}
ELIMINATE = (8, 9, 10, 6, 7, 13)


def ambient(word, labels):
    return free_reduce("".join(
        labels[letter - 1] if letter > 0 else labels[-letter - 1].upper()
        for letter in word
    ))


def first_seven():
    rows = read_earlier_rows()
    images = [free_reduce(u + RELATORS[i - 1] + u[::-1].swapcase()) for i, u in rows]
    _, labels, generators = rank_preserving_rose(images)
    assert labels == "xxyyyyyxyxxyyyxxxyyxyxy"
    assert [ambient(g, labels) for g in generators] == images
    family = [j for j, (i, _) in enumerate(rows) if i == 1]
    relators = []
    pairs = []
    for left, right in zip(family[:7], family[1:8]):
        difference = free_reduce(rows[left][1] + rows[right][1][::-1].swapcase())
        lift = tuple(SECTION[letter] for letter in difference)
        relation = multiply(generators[left], lift, inverse(generators[right]), inverse(lift))
        assert ambient(relation, labels) == ""
        relators.append(relation)
        pairs.append((left + 1, right + 1))
    assert pairs == [(1, 3), (3, 4), (4, 5), (5, 6), (6, 7), (7, 8), (8, 9)]
    return labels, pairs, relators


def substitute(word, petal, replacement):
    backward = inverse(replacement)
    return multiply(*(replacement if x == petal else backward if x == -petal else (x,)
                      for x in word))


def signed_digest(word):
    return sha256(",".join(map(str, word)).encode()).hexdigest()


def quotient_word():
    labels, pairs, relators = first_seven()
    for stage, petal in enumerate(ELIMINATE):
        relator = relators[stage]
        (index,) = (j for j, letter in enumerate(relator) if abs(letter) == petal)
        occurrence = relator[index]
        left, right = relator[:index], relator[index + 1:]
        replacement = (multiply(inverse(left), inverse(right)) if occurrence > 0
                       else multiply(right, left))
        assert substitute(relator, petal, replacement) == ()
        assert ambient(replacement, labels) == labels[petal - 1]
        print(f"{stage + 1}: {pairs[stage]} singleton {occurrence}; "
              f"relator length {len(relator)}; substitution length {len(replacement)}; "
              f"digest {signed_digest(replacement)}")
        for j in range(stage + 1, len(relators)):
            relators[j] = substitute(relators[j], petal, replacement)
            assert ambient(relators[j], labels) == ""
    return relators[6]


def cyclic_reduce(word):
    first, last = 0, len(word)
    while first + 1 < last and word[first] == -word[last - 1]:
        first += 1
        last -= 1
    return word[first:last]


def support(word):
    return sorted({abs(letter) for letter in word})


def apply_move(word, multiplier, members):
    images = {}
    for x in set(word):
        if abs(x) == abs(multiplier):
            images[x] = (x,)
        else:
            left = (-multiplier,) if -x in members else ()
            right = (multiplier,) if x in members else ()
            images[x] = left + (x,) + right
    return cyclic_reduce(multiply(*(images[x] for x in word)))


def moves(word):
    alphabet = tuple(letter for j in support(word) for letter in (j, -j))
    for multiplier in alphabet:
        optional = [x for x in alphabet if abs(x) != abs(multiplier)]
        for mask in range(1 << len(optional)):
            members = {multiplier} | {x for j, x in enumerate(optional) if mask & (1 << j)}
            yield multiplier, members, apply_move(word, multiplier, members)


def verify_inverse(word, multiplier, members, after):
    inverse_members = (members - {multiplier}) | {-multiplier}
    back = apply_move(after, -multiplier, inverse_members)
    assert len(back) == len(word)
    assert any(back == word[j:] + word[:j] for j in range(len(word)))


def main():
    relator = quotient_word()
    word = cyclic_reduce(relator)
    print(f"Stage 7 based/cyclic lengths: {len(relator)}/{len(word)}; support {support(word)}")
    print("Stage 7 exponents:", {j: word.count(j) - word.count(-j) for j in support(word)})
    print("Stage 7 cyclic digest:", signed_digest(word))
    while len(word) > 1:
        outcomes = list(moves(word))
        multiplier, members, after = min(outcomes, key=lambda result: len(result[2]))
        if len(after) >= len(word):
            print("Terminal signed word:", *word)
            print("Terminal Type II move count:", len(outcomes))
            print("Terminal length histogram:", sorted(Counter(len(w) for _, _, w in outcomes).items()))
            return
        verify_inverse(word, multiplier, members, after)
        print(f"{len(word)} -> {len(after)}: multiplier {multiplier}, subset {sorted(members)}")
        word = after
    print("Reached one letter:", *word)


if __name__ == "__main__":
    main()
