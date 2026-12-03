"""Read the second-band relator in the actual based E42 quotient."""

from collections import Counter
from hashlib import sha256

from e29_band_word import (
    RELATORS,
    annotated_lifts,
    expand,
    free_reduce,
    inverse,
    multiply,
    read_earlier_rows,
)
from e42_band_basis import rank_preserving_rose, substitute


def ambient_image(word, labels):
    return free_reduce("".join(
        labels[index - 1] if index > 0 else labels[-index - 1].upper()
        for index in word
    ))


def cyclic_reduce(word):
    first, last = 0, len(word)
    while first < last and word[first] == -word[last - 1]:
        first += 1
        last -= 1
    return word[:first], word[first:last]


def serialize(word):
    return ",".join(map(str, word)).encode("ascii")


def main():
    rows = read_earlier_rows()
    images = [
        free_reduce(whisker + RELATORS[index - 1] + whisker[::-1].swapcase())
        for index, whisker in rows
    ]
    _, labels, petals = rank_preserving_rose(images)
    g1, g3, g4 = (petals[row - 1] for row in (1, 3, 4))
    assert [rows[row - 1][0] for row in (1, 3, 4)] == [1, 1, 1]
    assert [ambient_image(petal, labels) for petal in petals] == images
    assert labels[0] == "x" and labels[2] == "y"

    root_whiskers = [whisker for _, whisker in rows]
    section = {"x": 1, "X": -1, "y": 3, "Y": -3}
    transports = {}
    for start, finish in ((1, 3), (3, 4), (1, 4)):
        outgoing = root_whiskers[start - 1]
        returning = root_whiskers[finish - 1][::-1].swapcase()
        ambient = free_reduce(outgoing + returning)
        lifted = tuple(section[letter] for letter in ambient)
        assert ambient_image(lifted, labels) == ambient
        transports[start, finish] = lifted
        print(f"d{start}{finish} = {ambient}, D{start}{finish} = {lifted}")
    d13, d34, d14 = (transports[pair] for pair in ((1, 3), (3, 4), (1, 4)))
    assert multiply(d13, d34) == d14

    (old_x, old_y), _, _ = annotated_lifts(images)
    assert substitute(old_x, petals) == (1,) and substitute(old_y, petals) == (3,)
    old_d13 = multiply(old_x * 4, old_y, inverse(old_x) * 4)
    old_d34 = multiply(old_x * 4, old_y * 3, old_x, inverse(old_y), inverse(old_x) * 4)
    assert substitute(old_d13, petals) == d13
    assert substitute(old_d34, petals) == d34
    assert expand(old_d34, images) == ambient_image(d34, labels)
    row_hash = sha256(serialize(old_d34)).hexdigest()
    assert row_hash == "ad9501a21124c72cc0b6a8e3e1ede039df5e70231c606412972985ced8d57790"
    family_counts = Counter(rows[abs(index) - 1][0] for index in old_d34)
    assert len(old_d34) == 52229 and family_counts == {1: 45530, 2: 6699}
    print(f"D34 in old rows: {len(old_d34)} letters, {sorted(family_counts.items())}, {row_hash}")

    first = multiply(g1, d13, inverse(g3), inverse(d13))
    assert len(first) == 56 and first.count(8) == 1 and -8 not in first
    split = first.index(8)
    replacement = multiply(inverse(first[:split]), inverse(first[split + 1:]))
    assert len(replacement) == 49 and ambient_image(replacement, labels) == labels[7]
    basis = [(index,) for index in range(1, 24)]
    projection = basis.copy()
    projection[7] = replacement
    assert not substitute(first, projection)

    second = multiply(g3, d34, inverse(g4), inverse(d34))
    via_row1 = multiply(g1, d14, inverse(g4), inverse(d14))
    second_quotient = substitute(second, projection)
    via_row1_quotient = substitute(via_row1, projection)
    assert second_quotient == multiply(
        substitute(g3, projection), d34, inverse(substitute(g4, projection)), inverse(d34)
    )
    assert len(second) == 60 and len(via_row1) == 64
    assert len(second_quotient) == 102 and len(via_row1_quotient) == 100
    assert via_row1_quotient == multiply(d13, second_quotient, inverse(d13))
    assert ambient_image(second_quotient, labels) == ambient_image(via_row1_quotient, labels) == ""
    conjugator, cyclic = cyclic_reduce(second_quotient)
    assert conjugator == (1,) * 4 and len(cyclic) == 94
    assert len(cyclic_reduce(via_row1_quotient)[1]) == len(cyclic)
    assert Counter(map(abs, cyclic)) == {1: 16, 2: 8, 3: 51, 4: 15, 5: 3, 9: 1}
    assert 9 in cyclic and -9 not in cyclic
    assert all(abs(index) != 8 for index in second_quotient)

    split = second_quotient.index(9)
    forward, backward = basis.copy(), basis.copy()
    forward[8] = second_quotient
    backward[8] = multiply(inverse(second_quotient[:split]), (9,),
                           inverse(second_quotient[split + 1:]))
    assert [substitute(word, backward) for word in forward] == basis
    assert [substitute(word, forward) for word in backward] == basis

    for row, petal in zip((1, 3, 4), (g1, g3, g4)):
        print(f"g{row}: {petal}")
        print(f"q(g{row}): {substitute(petal, projection)}")
    print(f"q(p8): {replacement}")
    print(f"q(R34): {second_quotient}")
    print(f"cyclic q(R34): {cyclic}")
    print("Verified unique positive p9 and explicit basis automorphism")
    print("Verified ambient null image and exact conjugacy to q(R14) via D13")


if __name__ == "__main__":
    main()
