"""Verify the characteristic-two action for the R46 joined-belt relation."""

from hashlib import sha256

from e29_band_word import inverse, multiply
from e112_linear_omission import (
    commutator, completed_actions, digest, fox_translation, saturate, xor_terms,
)
from e53_forest import SECTION, presentation


def marked_words():
    ambient_rows, labels, rows, forest = presentation()
    anchors = [multiply(rows[i], inverse(tuple(SECTION[ch] for ch in ambient_rows[i])))
               for i in (0, 1)]
    cuffs = [commutator(row, anchor) for row in rows for anchor in anchors]
    h = rows[0]
    joined_anchor = multiply(inverse(anchors[0]), anchors[1])
    joined_cuff = commutator(h, joined_anchor)
    assert joined_cuff == multiply(inverse(anchors[0]), inverse(cuffs[0]),
                                   cuffs[1], anchors[0])
    retained = cuffs[2:]
    assert len(forest) == 21 and len(retained) == len(set(retained)) == 44
    assert digest(forest.values()) == (
        "faee5dcfe42251d30b402ee3ae0cd4047e1aa78e11a8ef35cd48cc7a94776d0f"
    )
    assert digest(cuffs[1:]) == (
        "971a762cba2ee0362ded4db58b9d7232aaca02555e0642fecc7af94b85a75f2c"
    )
    assert digest(retained) == (
        "5f13fcfe63b7506b3dd69c0aba3cc5aab320d3f9b33c8d24062210042add04d2"
    )
    assert digest([joined_cuff]) == (
        "554be353bd62e9b697b2192319f1abbeabd63aa6b53aaf12174ffd11e2b44c29"
    )
    print("retained cuffs", len(retained), sum(map(len, retained)), digest(retained))
    for name, word in (("joined cuff", joined_cuff), ("first missing cuff", cuffs[0]),
                       ("second missing cuff", cuffs[1]), ("first anchor", anchors[0]),
                       ("second anchor", anchors[1]), ("joined anchor", joined_anchor)):
        print(name, len(word), digest([word]))
    relations = list(forest.values()) + retained + [joined_cuff]
    tests = dict(zip(("c1", "c2", "a1", "a2", "a1^-1 a2"),
                     cuffs[:2] + anchors + [joined_anchor], strict=True))
    return labels, relations, tests


def affine_replay(bit, normal, edges, labels, relations, tests):
    """Apply the completed matrices and the affine shifts to each literal word."""
    actions = completed_actions(bit, normal, edges)
    shifts = [normal.get(bit.get(((), i)), 0) for i in range(1, 24)]

    def translate(word):
        point = 0
        for petal in reversed(word):
            index = abs(petal) - 1
            letter = SECTION[labels[index]]
            if petal > 0:
                point = actions[letter].apply(point) ^ shifts[index]
            else:
                point = actions[-letter].apply(point ^ shifts[index])
        return point

    # Every word in this replay projects to the identity in the section,
    # which fox_translation verifies. Its action is therefore a translation.
    assert all(translate(word) == 0 for word in relations)
    values = {}
    for name, word in tests.items():
        value = translate(word)
        assert value == xor_terms(fox_translation(word, labels), bit, normal)
        values[name] = value
        width = (len(bit) + 7) // 8
        print(name, "weight", value.bit_count(),
              "sha256", sha256(value.to_bytes(width, "little")).hexdigest())
    assert values["c1"] == values["c2"]
    assert values["a1"] ^ values["a2"] == values["a1^-1 a2"]
    assert [value.bit_count() for value in values.values()] == [30, 30, 24, 9, 15]
    print("direct relation evaluations", len(relations))


def main():
    labels, relations, tests = marked_words()
    translations = [fox_translation(word, labels)
                    for word in relations + list(tests.values())]

    def replay(bit, normal, edges):
        affine_replay(bit, normal, edges, labels, relations, tests)

    size, edges, ranks, values = saturate(translations, len(relations), replay)
    print("symbols", size, "edges x,y", edges[1], edges[3])
    print("relation ranks", *ranks, "quotient dimension", size - ranks[-1])
    print("nonzero", *(f"{name}={bool(value)}"
                       for name, value in zip(tests, values, strict=True)))


if __name__ == "__main__":
    main()
