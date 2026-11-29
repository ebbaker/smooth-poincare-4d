"""Check the outer stabilizers and stored witnesses of the 31 E26 held words."""

from collections import Counter
from itertools import product
import hashlib
import json
from pathlib import Path

from e28_class_two_replay import H, U, V, check_quotient


INPUT = Path(__file__).with_name("e26_held_join_receipt.json")
IDENTITY = ("x", "y")
SWAP = ("y", "x")
INVERT_Y = ("x", "Y")


def inverse(word):
    return word[::-1].swapcase()


def power(word, exponent):
    return word * exponent if exponent >= 0 else inverse(word) * -exponent


def exponent_row(word):
    return (word.count("x") - word.count("X"), word.count("y") - word.count("Y"))


def substitute(word, images):
    x_image, y_image = images
    substitutions = dict(x=x_image, X=inverse(x_image), y=y_image, Y=inverse(y_image))
    image = "".join(substitutions[letter] for letter in word)
    while True:
        for index, (left, right) in enumerate(zip(image, image[1:])):
            if left == right.swapcase():
                image = image[:index] + image[index + 2:]
                break
        else:
            return image


def signed_class(word):
    while len(word) > 1 and word[0] == word[-1].swapcase():
        word = word[1:-1]
    return min((form[i:] + form[:i] for form in (word, inverse(word))
                for i in range(len(form))), default="")


def compose(first, second):
    return tuple(substitute(image, second) for image in first)


def normalization(word):
    a, b = exponent_row(word)
    forward, backward = IDENTITY, IDENTITY
    while a:
        quotient, remainder = divmod(b, a)
        shear = ("x" + power("y", -quotient), "y")
        inverse_shear = ("x" + power("y", quotient), "y")
        forward = compose(compose(forward, shear), SWAP)
        backward = compose(SWAP, compose(inverse_shear, backward))
        a, b = remainder, a
    assert abs(b) == 1
    if b == -1:
        forward = compose(forward, INVERT_Y)
        backward = compose(INVERT_Y, backward)
    assert compose(forward, backward) == compose(backward, forward) == IDENTITY
    normalized = substitute(word, forward)
    assert exponent_row(normalized) == (0, 1)
    return forward, signed_class(normalized)


def shear_bound(word):
    indices = [i for i, letter in enumerate(word) if letter in "xX"]
    assert indices
    alike_gap_lengths = []
    for left, right in zip(indices, indices[1:] + [indices[0] + len(word)]):
        if word[left] == word[right % len(word)]:
            alike_gap_lengths.append(right - left - 1)
        else:
            assert right > left + 1
    if not alike_gap_lengths:
        raise ValueError(f"No finite shear bound from alike signs for {word}")
    y_length = len(word) - len(indices)
    bound = y_length + min(alike_gap_lengths)
    assert bound <= 2 * len(word)
    return bound


def stabilizers(word, bound):
    matched = []
    for epsilon, delta, k in product((1, -1), (1, -1), range(-bound, bound + 1)):
        images = (power("x", epsilon) + power("y", k), power("y", delta))
        if signed_class(substitute(word, images)) == word:
            matched.append((epsilon, delta, k))
    return matched


def permutation_inverse(permutation):
    return [permutation.index(i) for i in range(len(permutation))]


def cycle_type(permutation):
    remaining = set(range(len(permutation)))
    lengths = []
    while remaining:
        point = min(remaining)
        initial_size = len(remaining)
        while point in remaining:
            remaining.remove(point)
            point = permutation[point]
        lengths.append(initial_size - len(remaining))
    return sorted(lengths)


def check_permutation(triple, witness):
    identity = list(range(witness["degree"]))
    x = witness["x_image"]
    y = witness["y_image"]
    assert sorted(x) == sorted(y) == identity
    images = dict(x=x, X=permutation_inverse(x), y=y, Y=permutation_inverse(y))
    computed = []
    for word in triple:
        permutation = identity
        for letter in reversed(word):
            permutation = [images[letter][point] for point in permutation]
        computed.append(permutation)
    held, native, target = computed
    assert held == witness["held_image"] == identity
    assert native == witness["native_partner_image"]
    assert target == witness["target_partner_image"]
    assert witness["method"] == "cycle_type"
    native_type, target_type = cycle_type(native), cycle_type(target)
    assert native_type == witness["native_partner_cycle_type"]
    assert target_type == witness["target_partner_cycle_type"]
    assert native_type != target_type


def main():
    input_bytes = INPUT.read_bytes()
    receipt = json.loads(input_bytes)
    classes = receipt["quotient_tests_through_degree_seven"]
    follow_up = {tuple(case["comparison"]): case["first_witness"]
                 for case in receipt["follow_up_for_degree_seven_survivors"]}
    assert len(classes) == receipt["distinct_held_classes"] == 31
    print("E26 input SHA-256", hashlib.sha256(input_bytes).hexdigest())
    print("held word | normalization x,y | normalized signed class | |k| bound | partner comparisons")
    totals = Counter()
    seen = set()
    for held, details in sorted(classes.items()):
        basis, normalized = normalization(held)
        bound = shear_bound(normalized)
        matched = stabilizers(normalized, bound)
        assert matched == [(1, 1, 0)], (held, matched)
        totals["lifts"] += 4 * (2 * bound + 1)
        totals["comparisons"] += len(details["comparisons"])
        print(f"{held} | {','.join(basis)} | {normalized} | {bound} | {len(details['comparisons'])}")
        for comparison in details["comparisons"]:
            triple = (held, *comparison["partners"])
            assert triple not in seen
            seen.add(triple)
            witness = comparison["first_witness"] or follow_up.pop(triple)
            if witness is None:
                assert triple == (H, U, V)
                check_quotient()
                totals["class_two"] += 1
            else:
                check_permutation(triple, witness)
                totals["permutation"] += 1
    assert not follow_up
    assert len(seen) == totals["comparisons"] == receipt["distinct_partner_comparisons"] == 319
    assert totals["permutation"] == 318 and totals["class_two"] == 1
    print(dict(totals))


if __name__ == "__main__":
    main()
