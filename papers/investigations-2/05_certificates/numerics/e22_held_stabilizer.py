"""CERT-E22: exact outer stabilizer and finite partner separation for E20."""

import hashlib
import json
from pathlib import Path

E20_RECEIPT = Path(__file__).with_name("e20_ak_join_receipt.json")
HELD = "XXXYxyyxYY"
P1_PARTNER = "YxxyXXX"
XY_IN_AB = {"x": "aB", "y": "b"}
AB_IN_XY = {"a": "xy", "b": "y"}


def inverse(word):
    return word[::-1].swapcase()


def substitute(word, basis):
    images = dict(basis)
    images.update({letter.upper(): inverse(image) for letter, image in basis.items()})
    return "".join(images[letter] for letter in word)


def free_reduce(word):
    letters = []
    for letter in word:
        if letters and letter == letters[-1].swapcase():
            letters.pop()
        else:
            letters.append(letter)
    return "".join(letters)


def cyclic_reduce(word):
    word = free_reduce(word)
    start, end = 0, len(word)
    while start < end and word[start] == word[end - 1].swapcase():
        start, end = start + 1, end - 1
    return word[start:end]


def least_rotation(word):
    return min(word[i:] + word[:i] for i in range(len(word)))


def signed_class(word):
    cyclic = cyclic_reduce(word)
    return min(least_rotation(cyclic), least_rotation(inverse(cyclic)))


def signed_power(letter, exponent):
    return letter * exponent if exponent >= 0 else letter.upper() * (-exponent)


def cyclic_gaps(word):
    indices = [i for i, letter in enumerate(word) if letter in "bB"]
    repeated = word + word
    rows = []
    for start, end in zip(indices, indices[1:] + [indices[0] + len(word)]):
        run = repeated[start + 1:end]
        rows.append((1 if repeated[start] == "b" else -1,
                     run.count("a") - run.count("A"),
                     1 if repeated[end] == "b" else -1))
    return rows


def exact_stabilizer(word):
    gaps = cyclic_gaps(word)
    assert sum(run for _, run, _ in gaps) == -1
    assert sum(left for left, _, _ in gaps) == 0
    # This specific gap is b^-1 a^0 b^-1. Its transformed length is |k|.
    assert (-1, 0, -1) in gaps
    limit = len(word) - len(gaps)
    assert limit == 5
    wanted = signed_class(word)
    candidates = []
    stabilizers = []
    tested = 0
    for epsilon in (1, -1):
        for delta in (1, -1):
            for k in range(-limit, limit + 1):
                tested += 1
                basis = {"a": signed_power("a", epsilon),
                         "b": signed_power("a", k) + signed_power("b", delta)}
                image = cyclic_reduce(substitute(word, basis))
                predicted_length = len(gaps) + sum(
                    abs(epsilon * run + k * (left + right) // 2)
                    for left, run, right in gaps
                )
                assert len(image) == predicted_length
                if predicted_length != len(word):
                    continue
                candidate = {"epsilon": epsilon, "delta": delta, "k": k,
                             "a_image": basis["a"], "b_image": basis["b"],
                             "cyclic_image": image, "signed_class": signed_class(image)}
                candidates.append(candidate)
                if candidate["signed_class"] == wanted:
                    stabilizers.append(candidate)
    assert [(c["epsilon"], c["delta"], c["k"]) for c in stabilizers] == [(1, 1, 0)]
    return {"normalized_held_word": word, "cyclic_b_gaps": gaps,
            "absolute_shear_bound": limit, "lifts_tested": tested,
            "length_preserving_lifts": candidates, "stabilizer_modulo_inner": stabilizers}


def permutation_inverse(permutation):
    inverse_image = [0] * len(permutation)
    for i, image in enumerate(permutation):
        inverse_image[image] = i
    return tuple(inverse_image)


def permutation_image(word, x_image, y_image):
    images = {"x": x_image, "X": permutation_inverse(x_image),
              "y": y_image, "Y": permutation_inverse(y_image)}
    result = tuple(range(len(x_image)))
    for letter in word:
        result = tuple(result[i] for i in images[letter])
    return result


def cycle_type(permutation):
    unseen = set(range(len(permutation)))
    lengths = []
    while unseen:
        i = min(unseen)
        length = 0
        while i in unseen:
            unseen.remove(i)
            i = permutation[i]
            length += 1
        lengths.append(length)
    return sorted(lengths)


def run():
    source = E20_RECEIPT.read_bytes()
    e20 = json.loads(source)
    assert e20["task"] == "SP4-CERT-E20" and e20["one_near_held_class"] == HELD
    step = e20["P1_near_step"]
    assert sorted(step["to"]) == sorted((HELD, signed_class(P1_PARTNER)))
    assert step["from"][step["unchanged_index"]] == signed_class(P1_PARTNER)
    for here, there in ((XY_IN_AB, AB_IN_XY), (AB_IN_XY, XY_IN_AB)):
        for generator, word in here.items():
            assert free_reduce(substitute(word, there)) == generator
    normalized_held = cyclic_reduce(substitute(HELD, XY_IN_AB))
    stabilizer = exact_stabilizer(normalized_held)

    x_image, y_image = (0, 1, 3, 4, 2), (1, 2, 3, 4, 0)
    held_image = permutation_image(HELD, x_image, y_image)
    assert held_image == tuple(range(5))
    p1_image = permutation_image(P1_PARTNER, x_image, y_image)
    p1_cycles = cycle_type(p1_image)
    assert p1_cycles == [1, 1, 3]
    matches = e20["near_matches"]
    assert len(matches) == len({row["partner"] for row in matches}) == 7
    comparisons = []
    for row in matches:
        partner = row["partner"]
        assert sorted(row["state"]) == sorted((HELD, partner))
        partner_image = permutation_image(partner, x_image, y_image)
        partner_cycles = cycle_type(partner_image)
        assert partner_cycles == [5] and partner_cycles != p1_cycles
        comparisons.append({"ak_discovery_index": row["discovery_index"], "partner": partner,
                            "partner_image": partner_image, "cycle_type": partner_cycles})

    return {"task": "SP4-CERT-E22", "base_revision": "7088ed5",
            "e20_receipt_sha256": hashlib.sha256(source).hexdigest(),
            "held_word": HELD, "x_and_y_in_a_b": XY_IN_AB, "a_and_b_in_x_y": AB_IN_XY,
            "stabilizer": stabilizer,
            "quotient_representation": {"group": "S5",
                "convention": "one-line zero-based; p*q means p composed with q",
                "x_image": x_image, "y_image": y_image, "held_image": held_image,
                "p1_partner": P1_PARTNER, "p1_partner_image": p1_image,
                "p1_partner_cycle_type": p1_cycles, "ak_partners": comparisons},
            "surviving_partner_joins": [], "held_rewrite_states": 0}


if __name__ == "__main__":
    print(json.dumps(run(), indent=2))
