"""Check the independently enumerated E20 held tests and the near-held stabilizer."""

from itertools import product
import json
from pathlib import Path
import sys


P1 = ("XyyxYYY", "YxxyXXX")
AK = ("xyxYXY", "xxxYYYY")
S5_X = (0, 1, 3, 4, 2)
S5_Y = (1, 2, 3, 4, 0)


def inverse(word):
    return word[::-1].swapcase()


def cyclic_reduce(word):
    reduced = []
    for letter in word:
        if reduced and reduced[-1].swapcase() == letter:
            reduced.pop()
        else:
            reduced.append(letter)
    left, right = 0, len(reduced)
    while left < right and reduced[left].swapcase() == reduced[right - 1]:
        left += 1
        right -= 1
    return "".join(reduced[left:right])


def signed_rotations(word):
    return {w[i:] + w[:i] for w in (word, inverse(word)) for i in range(len(w))}


def relator(word):
    return min(signed_rotations(cyclic_reduce(word)), default="")


def state(pair):
    return tuple(sorted(map(relator, pair)))


def verify_path(path, start, maximum):
    current = state(start)
    for step in path:
        assert tuple(step["from"]) == current
        fixed = step["unchanged_index"]
        r, s, bridge = step["R"], step["S"], step["g"]
        assert relator(r) == current[1 - fixed] and relator(s) == current[fixed]
        result = cyclic_reduce(r + bridge + s + inverse(bridge))
        assert result == step["cyclic_product"]
        current = state((result, current[fixed]))
        assert current == tuple(step["to"]) and sum(map(len, current)) <= maximum
    return current


def permutation(word):
    images = {"x": S5_X, "y": S5_Y}
    answer = []
    for start in range(5):
        cursor = start
        for letter in reversed(word):
            image = images[letter.lower()]
            cursor = image[cursor] if letter.islower() else image.index(cursor)
        answer.append(cursor)
    return answer


def cycles(permutation_image):
    unseen = set(range(5))
    result = []
    while unseen:
        current = next(iter(unseen))
        length = 0
        while current in unseen:
            unseen.remove(current)
            current = permutation_image[current]
            length += 1
        result.append(length)
    return sorted(result)


def stabilizer(held):
    # Coordinates a=xy, b=y, so x=aB and X=bA.
    normalized = cyclic_reduce("".join(dict(x="aB", X="bA", y="b", Y="B")[c] for c in held))
    assert normalized == "AbAbABabaBB"
    target = relator(normalized)
    retained = []
    for epsilon, delta, shear in product((1, -1), (1, -1), range(-5, 6)):
        a_image = "a" if epsilon == 1 else "A"
        b_image = ("a" if shear >= 0 else "A") * abs(shear) + ("b" if delta == 1 else "B")
        images = dict(a=a_image, A=inverse(a_image), b=b_image, B=inverse(b_image))
        candidate = cyclic_reduce("".join(images[c] for c in normalized))
        assert len(candidate) == 10 + abs(shear - epsilon) + abs(shear)
        if relator(candidate) == target:
            retained.append([epsilon, delta, shear])
    assert retained == [[1, 1, 0]]
    return {"normalized_held": normalized, "candidates": 44, "fixing_signed_class": retained}


def run(prefix_file, orbit_file, author_receipt):
    header, *raw = Path(prefix_file).read_text().splitlines()
    states = [tuple(line.split(",")) for line in raw]
    assert len(states) == len(set(states)) == 80_000
    assert states[0] == state(AK)
    assert all(pair == state(pair) and sum(map(len, pair)) <= 22 for pair in states)
    graph = author_receipt["target_graph"]
    assert header == (f"prefix {graph['discovered']} {graph['expanded']} "
                      f"{graph['emissions']} {graph['sorted_state_fnv1a64']}")
    keys = {word for pair in states for word in pair}

    header, *raw = Path(orbit_file).read_text().splitlines()
    orbit = set(raw)
    assert header == "held 560 40"
    assert len(orbit) == len(raw) == 40
    assert orbit == set(author_receipt["held_class_orbit_with_representative_bases"])
    assert keys.isdisjoint(orbit)
    exponents = lambda word: tuple(word.count(c) - word.count(c.upper()) for c in "xy")
    direct_candidates = sorted(word for word in keys if len(word) == len(P1[0])
                               and exponents(word) in {(0, 1), (0, -1)})
    assert direct_candidates == author_receipt["native_length_exponent_candidates"]
    assert all(word.count("x") + word.count("X") == 4 for word in direct_candidates)

    fixed = relator(P1[1])
    assert len(P1[0]) + 2 * len(P1[1]) + 2 > 22
    reachable = {relator(r + s) for r, s in product(signed_rotations(P1[0]),
                                                    signed_rotations(P1[1]))
                 if len(cyclic_reduce(r + s)) + len(fixed) <= 22}
    held = min(reachable & keys, key=lambda word: (len(word), word))
    assert held == author_receipt["one_near_held_class"]
    assert verify_path([author_receipt["P1_near_step"]], P1, 22) == state((held, fixed))
    assert permutation(held) == list(range(5))
    p1_image = permutation(P1[1])
    assert p1_image == author_receipt["permutation_witness"]["P1_partner_image"]
    assert cycles(p1_image) == [1, 1, 3]

    matching = [(index, pair[1 - pair.index(held)]) for index, pair in enumerate(states)
                if held in pair]
    assert matching == [(item["discovery_index"], item["partner"])
                        for item in author_receipt["near_matches"]]
    comparisons = []
    for index, item in zip((i for i, _ in matching), author_receipt["near_matches"]):
        candidate = item["partner"]
        assert verify_path(item["path_from_AK"], AK, 22) == states[index]
        image = permutation(candidate)
        assert image == item["partner_image"] and cycles(image) == [5]
        comparisons.append({"index": index, "partner": candidate, "image": image, "cycles": [5]})

    return {"prefix": graph, "held_orbit_size": len(orbit), "held_orbit_hits": 0,
            "near_held": held, "p1_partner_image": p1_image, "p1_partner_cycles": [1, 1, 3],
            "matching_partners": comparisons, "stabilizer": stabilizer(held)}


if __name__ == "__main__":
    prefix, orbit, receipt = sys.argv[1:]
    result = run(prefix, orbit, json.loads(Path(receipt).read_text()))
    print(json.dumps(result, indent=2))
