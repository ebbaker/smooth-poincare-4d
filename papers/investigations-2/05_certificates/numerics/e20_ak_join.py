"""CERT-E20 held-class intersection and permutation witnesses."""

from collections import defaultdict
import csv
import json
from math import gcd
import subprocess
import sys

from e18_ak_orbit_replay import canonical_word, exponents, free_reduce, inverse, lift

HEIGHT = 22
DISCOVERY_CAP = 80_000
NATIVE_HELD, NATIVE_PARTNER = "XyyxYYY", "YxxyXXX"
AK = ("xyxYXY", "xxxYYYY")
X_IMAGE = (0, 1, 3, 4, 2)
Y_IMAGE = (1, 2, 3, 4, 0)


def canonical_pair(words):
    return tuple(sorted(map(canonical_word, words)))


def signed_rotations(word):
    return sorted({sign[i:] + sign[:i] for sign in (word, inverse(word))
                   for i in range(len(sign))})


def held_orbit():
    retained = {}
    primitive_rows = 0
    for a in range(1 - HEIGHT, HEIGHT):
        for b in range(1 - HEIGHT, HEIGHT):
            if abs(a) + abs(b) >= HEIGHT or gcd(a, b) != 1:
                continue
            primitive_rows += 1
            # Construct one complement of determinant +1 by Bezout.
            if a == 0:
                row = (b, 0)
            else:
                i = pow(b, -1, abs(a))
                row = (i, (i * b - 1) // a)
            for sign in (1, -1):
                matrix = (tuple(sign * n for n in row), (a, b))
                u, v = lift(matrix)
                images = dict(zip("xXyY", (u, inverse(u), v, inverse(v))))
                substituted = free_reduce("".join(images[c] for c in NATIVE_HELD))
                assert exponents(substituted) == (-a, -b)
                word = canonical_word(substituted)
                if len(word) < HEIGHT:
                    retained.setdefault(word, (u, v))
    return primitive_rows, retained


def inverse_permutation(p):
    return tuple(p.index(i) for i in range(len(p)))


def evaluate(word):
    perm = tuple(range(len(X_IMAGE)))
    images = dict(zip("xXyY", (X_IMAGE, inverse_permutation(X_IMAGE),
                               Y_IMAGE, inverse_permutation(Y_IMAGE))))
    for letter in word:
        perm = tuple(perm[i] for i in images[letter])
    return perm


def cycle_type(perm):
    unseen = set(range(len(perm)))
    lengths = []
    while unseen:
        vertex = min(unseen)
        length = 0
        while vertex in unseen:
            unseen.remove(vertex)
            vertex = perm[vertex]
            length += 1
        lengths.append(length)
    return sorted(lengths)


def cyclic_reduce(word):
    word = free_reduce(word)
    while word and word[0] == word[-1].swapcase():
        word = word[1:-1]
    return word


def check_step(before, after, fixed, r, s, g, product):
    assert canonical_word(r) == before[1 - fixed]
    assert canonical_word(s) == before[fixed]
    raw_product = r + g + s + inverse(g)
    assert product == cyclic_reduce(raw_product)
    assert after == canonical_pair((before[fixed], raw_product))
    assert sum(map(len, after)) <= HEIGHT
    return {"from": before, "unchanged_index": fixed, "R": r, "S": s,
            "g": g, "cyclic_product": product, "to": after}


def load_graph(binary):
    execution = subprocess.run([binary], capture_output=True, text=True, check=True,
                               timeout=260)
    metadata, *rows = csv.reader(execution.stdout.splitlines())
    status, discovered, expanded, emissions, digest = metadata
    assert len(rows) == int(discovered) <= DISCOVERY_CAP
    pairs = [tuple(row[:2]) for row in rows]
    assert pairs[0] == canonical_pair(AK)
    assert len(pairs) == len(set(pairs))
    return {
        "height": HEIGHT, "discovery_cap": DISCOVERY_CAP, "status": status,
        "discovered": len(rows), "expanded": int(expanded),
        "frontier": len(rows) - int(expanded), "emissions": int(emissions),
        "sorted_state_fnv1a64": digest,
    }, rows, pairs


def path(rows, pairs, index):
    result = []
    while index:
        parent_text, fixed_text, r, s, g, product = rows[index][2:]
        parent = int(parent_text)
        assert 0 <= parent < index
        result.append(check_step(pairs[parent], pairs[index], int(fixed_text),
                                 r, s, g, product))
        index = parent
    return result[::-1]


def native_near_step(by_word):
    before = canonical_pair((NATIVE_HELD, NATIVE_PARTNER))
    fixed = before.index(canonical_word(NATIVE_PARTNER))
    # The bridge bound at native height 14 and H=22 is zero for both factors.
    # Choose one common new held class by least length then ASCII order.
    assert HEIGHT < len(NATIVE_HELD) + 2 * len(NATIVE_PARTNER) + 2
    candidates = {}
    for r in signed_rotations(NATIVE_HELD):
        for s in signed_rotations(NATIVE_PARTNER):
            held = canonical_word(r + s)
            if len(held) + len(NATIVE_PARTNER) <= HEIGHT and held in by_word:
                candidates.setdefault(held, (r, s))
    held = min(candidates, key=lambda word: (len(word), word))
    r, s = candidates[held]
    product = cyclic_reduce(r + s)
    assert product in signed_rotations(held)
    after = canonical_pair((NATIVE_PARTNER, product))
    return held, check_step(before, after, fixed, r, s, "", product)


def run(binary):
    graph, rows, pairs = load_graph(binary)
    by_word = defaultdict(list)
    for index, (a, b) in enumerate(pairs):
        by_word[a].append((index, b))
        by_word[b].append((index, a))
    native_candidates = [
        word for word in sorted(by_word)
        if len(word) == len(NATIVE_HELD) and exponents(word) in ((0, 1), (0, -1))
    ]
    stable_letter_count = NATIVE_HELD.count("x") + NATIVE_HELD.count("X")
    assert all(w.count("x") + w.count("X") != stable_letter_count for w in native_candidates)

    primitive_rows, orbit = held_orbit()
    held_hits = [
        {"held": word, "basis": orbit[word], "index": i, "partner": partner}
        for word in sorted(orbit.keys() & by_word.keys()) for i, partner in by_word[word]
    ]
    assert not held_hits, "native match requires a BS(2,3) join check"

    held, native_step = native_near_step(by_word)
    image = evaluate(held)
    assert image == tuple(range(len(X_IMAGE)))
    native_image = evaluate(NATIVE_PARTNER)
    native_cycles = cycle_type(native_image)
    near_matches = []
    for index, partner in by_word[held]:
        partner_image = evaluate(partner)
        partner_cycles = cycle_type(partner_image)
        assert partner_cycles != native_cycles
        near_matches.append({
            "discovery_index": index, "state": pairs[index], "partner": partner,
            "partner_image": partner_image, "partner_cycle_type": partner_cycles,
            "path_from_AK": path(rows, pairs, index),
        })
    return {
        "task": "SP4-CERT-E20", "input_revision": "7088ed5 + CERT-E16–E18",
        "P1": (NATIVE_HELD, NATIVE_PARTNER), "AK": AK, "target_graph": graph,
        "native_held_class": canonical_word(NATIVE_HELD),
        "native_length_exponent_candidates": native_candidates,
        "primitive_rows_tested": primitive_rows,
        "held_class_orbit_with_representative_bases": dict(sorted(orbit.items())),
        "native_held_orbit_matches": held_hits,
        "one_near_held_class": held, "P1_near_step": native_step,
        "permutation_witness": {
            "convention": "one-line, zero-based, product a*b = a composed with b",
            "x_image": X_IMAGE, "y_image": Y_IMAGE, "held_image": image,
            "P1_partner_image": native_image, "P1_partner_cycle_type": native_cycles,
        },
        "near_matches": near_matches,
        "quotient_rewrite_search_states": 0,
        "join_certificates": [],
    }


if __name__ == "__main__":
    print(json.dumps(run(sys.argv[1]), indent=2, ensure_ascii=False))
