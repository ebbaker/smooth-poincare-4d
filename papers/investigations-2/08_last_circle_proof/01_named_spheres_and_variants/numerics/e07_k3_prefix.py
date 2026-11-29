"""Replay the two based prefixes and the finite BS(3,4) comparison."""

import json
from itertools import product
from pathlib import Path


CERT_NUMERICS = Path(__file__).resolve().parents[3] / "05_certificates" / "numerics"
CANDIDATES = {
    12: ("XXYXYXYxyy", 3),
    34: ("XXXXXyxxxYxYXYXYxyy", 2),
}


def inverse(word):
    return word[::-1].swapcase()


def power(letter, exponent):
    return (letter if exponent >= 0 else letter.swapcase()) * abs(exponent)


def freely_reduce(word):
    reduced = []
    for letter in word:
        if reduced and reduced[-1] == letter.swapcase():
            reduced.pop()
        else:
            reduced.append(letter)
    return "".join(reduced)


def substitute(word, image_x, image_y):
    images = dict(x=image_x, X=inverse(image_x), y=image_y, Y=inverse(image_y))
    return freely_reduce("".join(images[letter] for letter in word))


def replay_prefixes():
    ledger = json.loads((CERT_NUMERICS / "e31_ordered_classical_ledger.json").read_text())
    current = ledger["start"][:]
    assert current == ["XyyxYYY", "YxxyXXX"]
    for step_number, step in enumerate(ledger["steps"][:max(CANDIDATES)], 1):
        index = step["relator_index"]
        word = current[index]
        argument = step.get("argument")
        if step["move"] == "conjugate":
            word = argument + word + inverse(argument)
        elif step["move"] == "right_multiply":
            word += current[argument]
        elif step["move"] == "invert":
            word = inverse(word)
        else:
            raise ValueError(step)
        current[index] = freely_reduce(word)
        assert current == step["after"]
        if step_number in CANDIDATES:
            cyclic_word, m = CANDIDATES[step_number]
            assert cyclic_word in current[0] * 2 and len(cyclic_word) == len(current[0])
            assert word_exponents(cyclic_word) == (-m, -1)
            print(f"Prefix {step_number}: {current}")


def word_exponents(word):
    return tuple(word.count(letter) - word.count(letter.upper()) for letter in "xy")


def cyclic_hnn_form(word):
    """Store each stable letter with the exponent of y immediately after it."""
    cut = next(i for i, letter in enumerate(word) if letter in "xX")
    turned = []
    for letter in word[cut:] + word[:cut]:
        if letter in "xX":
            turned.append((1 if letter == "x" else -1, 0))
        else:
            sign, exponent = turned[-1]
            turned[-1] = sign, exponent + (1 if letter == "y" else -1)

    while len(turned) > 1:
        for i, (sign, exponent) in enumerate(turned):
            j = (i + 1) % len(turned)
            next_sign, next_exponent = turned[j]
            divisor, multiplier = (3, 4) if sign == -1 else (4, 3)
            if sign == next_sign or exponent % divisor:
                continue
            turned = turned[j + 1:] + turned[:i] if j else turned[1:i]
            if turned:
                previous_sign, previous_exponent = turned[-1]
                turned[-1] = (
                    previous_sign,
                    previous_exponent + exponent // divisor * multiplier + next_exponent,
                )
            break
        else:
            break
    return turned


def opposite_residues(turned):
    residues = {}
    for i, (sign, exponent) in enumerate(turned):
        next_sign = turned[(i + 1) % len(turned)][0]
        if sign != next_sign:
            assert (sign, next_sign) not in residues
            residues[sign, next_sign] = exponent % (3 if sign == -1 else 4)
    return residues


def predicted_length(step, k, delta):
    if step == 12:
        return 5 * abs(k) + 3 * abs(k + delta) + 2
    if k == 0 and delta == 1:
        return 3
    return 11 * abs(k) + 5 * abs(k + delta) + 2


def main():
    replay_prefixes()
    seed = json.loads((CERT_NUMERICS / "e23_k3_control_receipt.json").read_text())
    assert seed["seed_input"] == ["XyyyxYYYY", "XYxxY"]
    target = cyclic_hnn_form(seed["seed_input"][1])
    assert target == [(-1, -1), (1, 0), (1, -1)]
    target_residues = opposite_residues(target)
    print(f"K3 partner: {target}, opposite residues {target_residues}")

    for step, (word, m) in CANDIDATES.items():
        normalized = substitute(word, "x", power("X", m) + "Y")
        assert word_exponents(normalized) == (0, 1)
        survivors = []
        minimum_length = float("inf")
        for k, epsilon, delta in product(range(-12, 13), (1, -1), (1, -1)):
            image_u = power("y", epsilon) + power("x", k)
            image_v = power("x", delta)
            turned = cyclic_hnn_form(substitute(normalized, image_u, image_v))
            assert sum(sign for sign, _ in turned) == delta
            length = len(turned)
            assert length == predicted_length(step, k, delta)
            minimum_length = min(minimum_length, length)
            if length == 3:
                residues = opposite_residues(turned)
                assert delta == 1 and residues != target_residues
                survivors.append((k, epsilon, delta))
                print(f"Step {step}, {k=}, {epsilon=}, {delta=}: {turned}, {residues}")
        expected = [] if step == 12 else [(0, 1, 1), (0, -1, 1)]
        assert survivors == expected
        print(f"Step {step}: 100 substitutions, minimum cyclic length {minimum_length}")


if __name__ == "__main__":
    main()
