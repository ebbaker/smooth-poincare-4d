"""Decide detection of the missing cuff by an abelian kernel of exponent two.

The ambient free generators may act by arbitrary, noncommuting linear maps.
All ranks and graph closures are computed exactly over the two-element field.
"""

from collections import Counter
from hashlib import sha256

from e29_band_word import inverse, multiply
from e53_forest import SECTION, presentation


def digest(words):
    return sha256(";".join(",".join(map(str, w)) for w in words).encode()).hexdigest()


def commutator(left, right):
    return multiply(left, right, inverse(left), inverse(right))


def marked_input():
    images, labels, rows, forest = presentation()
    anchors = [multiply(rows[i], inverse(tuple(SECTION[ch] for ch in images[i])))
               for i in (0, 1)]
    cuffs = [commutator(row, anchor) for row in rows for anchor in anchors]
    assert digest(forest.values()) == "faee5dcfe42251d30b402ee3ae0cd4047e1aa78e11a8ef35cd48cc7a94776d0f"
    assert digest(cuffs[1:]) == "971a762cba2ee0362ded4db58b9d7232aaca02555e0642fecc7af94b85a75f2c"
    assert digest(cuffs[:1]) == "d96c4470dd576f0949e1e715c40f0c247e302191093edc700a24e892d506314f"
    return labels, list(forest.values()) + cuffs[1:], cuffs[0], anchors


def fox_translation(word, labels):
    prefix = ()
    coefficients = Counter()
    for petal in word:
        generator = abs(petal)
        direction = SECTION[labels[generator - 1]]
        if petal < 0:
            prefix = multiply(prefix, (-direction,))
        if generator not in (1, 3):
            coefficients[prefix, generator] += 1 if petal > 0 else -1
        if petal > 0:
            prefix = multiply(prefix, (direction,))
    assert not prefix
    return {term for term, coefficient in coefficients.items() if coefficient % 2}


class BinaryBasis:
    def __init__(self):
        self.pivots = {}

    def reduce(self, vector):
        for pivot in sorted(self.pivots, reverse=True):
            if vector >> pivot & 1:
                vector ^= self.pivots[pivot]
        return vector

    def normal_units(self, units):
        normal = {}
        for i, unit in enumerate(units):
            expression = unit ^ self.pivots.get(i, 0)
            if expression == unit:
                normal[unit] = unit
                continue
            value = 0
            while expression:
                low = expression & -expression
                value ^= normal[low]
                expression ^= low
            normal[unit] = value
        return normal

    def add(self, vector):
        while vector:
            pivot = vector.bit_length() - 1
            if pivot not in self.pivots:
                self.pivots[pivot] = vector
                return True
            vector ^= self.pivots[pivot]
        return False


def dependency_images(pairs):
    # Eliminate in the source and carry each dependence to its target.
    pivots = {}
    for source, target in pairs:
        while source:
            pivot = source.bit_length() - 1
            if pivot not in pivots:
                pivots[pivot] = source, target
                break
            old_source, old_target = pivots[pivot]
            source ^= old_source
            target ^= old_target
        if not source and target:
            yield target


def saturate(translations, relation_count, verify=None):
    symbols = set()
    for terms in translations:
        for path, petal in terms:
            symbols.update((path[start:], petal) for start in range(len(path) + 1))
    symbols = sorted(symbols)
    bit = {symbol: 1 << i for i, symbol in enumerate(symbols)}

    edges = {1: [], 3: []}
    for path, petal in symbols:
        if path:
            shorter, longer = bit[path[1:], petal], bit[path, petal]
            edges[abs(path[0])].append(
                (shorter, longer) if path[0] > 0 else (longer, shorter)
            )

    vectors = [sum(bit[term] for term in terms) for terms in translations]
    relations = BinaryBasis()
    for vec in vectors[:relation_count]:
        relations.add(vec)
    ranks = [len(relations.pivots)]
    while True:
        normal = relations.normal_units(bit.values())
        for pairs in edges.values():
            reduced = [(normal[u], normal[v]) for u, v in pairs]
            for oriented in (reduced, [(v, u) for u, v in reduced]):
                for obstruction in dependency_images(oriented):
                    relations.add(obstruction)
        if len(relations.pivots) == ranks[-1]:
            break
        ranks.append(len(relations.pivots))
    if verify is not None:
        verify(bit, normal, edges)
    return (len(symbols), {x: len(pairs) for x, pairs in edges.items()}, ranks,
            [relations.reduce(v) for v in vectors[relation_count:]])


class LinearMap:
    """Store the graph of a partially defined map in source-echelon form."""

    def __init__(self):
        self.graph = {}

    def residual(self, source, target=0):
        while source:
            pivot = source.bit_length() - 1
            if pivot not in self.graph:
                break
            row, image = self.graph[pivot]
            source ^= row
            target ^= image
        return source, target

    def insert(self, source, target):
        row, image = self.residual(source, target)
        if row:
            self.graph[row.bit_length() - 1] = row, image
        else:
            assert image == 0

    def apply(self, source):
        row, image = self.residual(source)
        assert row == 0
        return image


def completed_actions(bit, normal, edges):
    coordinates = [unit.bit_length() - 1 for unit in bit.values() if normal[unit] == unit]
    actions = {}
    for letter, pairs in edges.items():
        forward = LinearMap()
        backward = LinearMap()
        for u, v in pairs:
            forward.insert(normal[u], normal[v])
            backward.insert(normal[v], normal[u])
        domain_extra = [i for i in coordinates if i not in forward.graph]
        range_extra = [i for i in coordinates if i not in backward.graph]
        for i, j in zip(domain_extra, range_extra, strict=True):
            forward.insert(1 << i, 1 << j)
            backward.insert(1 << j, 1 << i)
        assert len(forward.graph) == len(backward.graph) == len(coordinates)
        for index in coordinates:
            unit = 1 << index
            assert backward.apply(forward.apply(unit)) == unit
            assert forward.apply(backward.apply(unit)) == unit
        actions[letter], actions[-letter] = forward, backward
    return actions


def replay_affine(bit, normal, edges, labels, relations, tests):
    actions = completed_actions(bit, normal, edges)
    shifts = [normal.get(bit.get(((), i)), 0) for i in range(1, 24)]

    def apply_word(word, vector=0):
        for petal in reversed(word):
            j = abs(petal) - 1
            generator = SECTION[labels[j]]
            if petal > 0:
                vector = actions[generator].apply(vector) ^ shifts[j]
            else:
                vector = actions[-generator].apply(vector ^ shifts[j])
        return vector

    # Every tested word has trivial projected free word, hence linear part I.
    assert all(apply_word(word) == 0 for word in relations)
    for word in tests:
        shift = apply_word(word)
        assert shift
        assert shift == xor_terms(fox_translation(word, labels), bit, normal)
        size = (len(bit) + 7) // 8
        print("translation weight / sha256", shift.bit_count(),
              sha256(shift.to_bytes(size, "little")).hexdigest())


def xor_terms(terms, bit, normal):
    result = 0
    for term in terms:
        result ^= normal[bit[term]]
    return result


def main():
    labels, relations, missing, anchors = marked_input()
    words = relations + [missing] + anchors
    def replay(bit, normal, edges):
        replay_affine(bit, normal, edges, labels, relations, [missing] + anchors)

    results = saturate([fox_translation(w, labels) for w in words], len(relations), replay)
    size, edges, ranks, tests = results
    print("symbols", size, "edges x,y", edges[1], edges[3])
    print("relation ranks", *ranks, "quotient dimension", size - ranks[-1])
    print("nonzero missing cuff, first anchor, second anchor", *map(bool, tests))


if __name__ == "__main__":
    main()
