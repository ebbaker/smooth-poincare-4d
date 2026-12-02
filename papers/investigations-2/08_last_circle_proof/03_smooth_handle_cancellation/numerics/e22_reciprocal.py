"""Replay the frozen reciprocal factorization checks in BS(2,3)."""

from itertools import product


MERIDIAN = "XyyxYYY"
TARGET = "y"
NINE_FACTORS = (
    (-1, "YYYYXyyXXXXYYx"),
    (1, "YYYY"),
    (1, "YYXXyXXXXYY"),
    (-1, "YYXXyXXXXyxxxYYx"),
    (1, "XXXXYY"),
    (-1, "XXXXyxxxYYx"),
    (-1, "YXyyXXXXYYx"),
    (1, "Y"),
    (-1, "XYYx"),
)


def inverse(word):
    return word[::-1].swapcase()


def factor(sign, conjugator):
    meridian = MERIDIAN if sign == 1 else inverse(MERIDIAN)
    return conjugator + meridian + inverse(conjugator)


def normal_form(word):
    """Use left coset residues before each stable letter."""
    prefix = []
    exponent = 0
    for letter in word:
        if letter in "xX":
            exponent += 1 if letter == "x" else -1
            continue

        divisor, multiplier = (3, 2) if letter == "y" else (2, 3)
        quotient, residue = divmod(exponent, divisor)
        exponent = multiplier * quotient
        if prefix and prefix[-1][1] != letter and residue == 0:
            previous_residue, _ = prefix.pop()
            exponent += previous_residue
        else:
            prefix.append((residue, letter))
    return tuple(prefix), exponent


def britton_identity(word):
    """Check identity independently by removing adjacent stable-letter pinches."""
    stable_letters = []
    exponents = [0]
    for letter in word:
        if letter in "xX":
            exponents[-1] += 1 if letter == "x" else -1
        else:
            stable_letters.append(letter)
            exponents.append(0)

    index = 0
    while index + 1 < len(stable_letters):
        left, right = stable_letters[index:index + 2]
        divisor, multiplier = (2, 3) if left == "y" else (3, 2)
        quotient, residue = divmod(exponents[index + 1], divisor)
        if left == right or residue:
            index += 1
            continue

        del stable_letters[index:index + 2]
        exponent = exponents[index] + multiplier * quotient + exponents[index + 2]
        exponents[index:index + 3] = [exponent]
        index = max(0, index - 1)
    return not stable_letters and exponents == [0]


def conjugators(bound):
    layer = [""]
    words = layer.copy()
    for _ in range(bound):
        layer = [
            word + letter
            for word in layer
            for letter in "xXyY"
            if word[-1:] != letter.swapcase()
        ]
        words.extend(layer)
    return words


def distinct_factors(sign, words):
    representatives = {}
    for word in words:
        expression = factor(sign, word)
        representatives.setdefault(normal_form(expression), (word, expression))
    return list(representatives.values())


def search(count, bound):
    words = conjugators(bound)
    factors = {sign: distinct_factors(sign, words) for sign in (1, -1)}
    print(f"Count {count}, bound {bound}, free conjugators {len(words)}, "
          f"distinct factors +{len(factors[1])}/-{len(factors[-1])}")
    split = count // 2
    for signs in product((1, -1), repeat=count):
        if sum(signs) != -1:
            continue
        left_targets = {}
        for left in product(*(factors[sign] for sign in signs[:split])):
            expression = "".join(word for _, word in left)
            required = normal_form(inverse(expression) + TARGET)
            left_targets.setdefault(required, left)

        tested = 0
        for right in product(*(factors[sign] for sign in signs[split:])):
            expression = "".join(word for _, word in right)
            tested += 1
            match = left_targets.get(normal_form(expression))
            if match is None:
                continue
            direct_word = "".join(word for _, word in match) + expression
            assert britton_identity(direct_word + inverse(TARGET))
            witness = tuple(word for word, _ in match + right)
            print(f"Matched {signs} with {witness}")
            return witness
        print(f"{signs}: {len(left_targets)} left targets, {tested} right tuples, no match")
    return None


def main():
    relation = "yxxYXXX"
    assert britton_identity(relation)
    assert normal_form(relation) == ((), 0)
    assert sum(sign for sign, _ in NINE_FACTORS) == -1
    witness = "".join(factor(sign, word) for sign, word in NINE_FACTORS)
    assert britton_identity(witness + inverse(TARGET))
    assert normal_form(witness) == normal_form(TARGET)
    print("Nine-factor identity checked by both reductions.")

    if search(3, 4) is None:
        search(5, 3)


if __name__ == "__main__":
    main()
