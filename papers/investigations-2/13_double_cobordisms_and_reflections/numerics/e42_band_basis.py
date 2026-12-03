"""Track the rank-preserving E29 folds and verify the E33 word in the new basis."""

from collections import Counter
from hashlib import sha256

from e29_band_word import RELATORS, annotated_lifts, bouquet, free_reduce, inverse
from e29_band_word import multiply, read_earlier_rows


def representative(parents, index):
    while parents[index] != index:
        index = parents[index]
    return index


def merge(parents, first, second):
    first, second = sorted((representative(parents, first),
                            representative(parents, second)))
    assert first != second
    parents[second] = first


def rank_preserving_rose(images):
    edges, vertex_count = bouquet(images)
    edge_count = len(edges) // 2
    vertices = list(range(vertex_count))
    edge_classes = list(range(edge_count))
    rank = len(images)
    folds = 0

    while True:
        earlier = {}
        for index, edge in enumerate(edges):
            source = representative(vertices, edge.source)
            key = source, edge.label
            first = earlier.setdefault(key, index)
            old_target = representative(vertices, edges[first].target)
            target = representative(vertices, edge.target)
            if old_target == target:
                continue
            merge(vertices, old_target, target)
            merge(edge_classes, first // 2, index // 2)
            folds += 1
            break
        else:
            break

        # An edge class is oriented towards the lowercase x or y label.
        # All original edges in it must induce the same oriented endpoints.
        signatures = {}
        for index, edge in enumerate(edges):
            if edge.label.islower():
                edge_root = representative(edge_classes, index // 2)
                signature = (representative(vertices, edge.source), edge.label,
                             representative(vertices, edge.target))
                assert signatures.setdefault(edge_root, signature) == signature
        remaining_vertices = sum(i == parent for i, parent in enumerate(vertices))
        assert remaining_vertices == vertex_count - folds
        assert len(signatures) == edge_count - folds
        assert len(signatures) - remaining_vertices + 1 == rank

    assert (vertex_count, edge_count, folds) == (341, 363, 340)
    assert {representative(vertices, v) for v in range(vertex_count)} == {0}
    roots = [i for i, parent in enumerate(edge_classes) if i == parent]
    assert len(roots) == rank == 23
    petals = {root: number for number, root in enumerate(roots, start=1)}
    labels = "".join(edges[2 * root].label.lower() for root in roots)

    # Read every original petal in the retained edge classes.
    edge_index = 0
    old_generators = []
    for image in images:
        path = []
        for label in image:
            edge = edges[2 * edge_index]
            assert edge.label == label
            petal = petals[representative(edge_classes, edge_index)]
            path.append(petal if label.islower() else -petal)
            edge_index += 1
        old_generators.append(multiply(path))
    assert edge_index == edge_count
    return roots, labels, old_generators


def substitute(word, images):
    return multiply(*(images[letter - 1] if letter > 0 else inverse(images[-letter - 1])
                      for letter in word))


def show(word):
    return " ".join(map(str, word))


def main():
    images = [free_reduce(whisker + RELATORS[index - 1] + whisker[::-1].swapcase())
              for index, whisker in read_earlier_rows()]
    roots, labels, old_generators = rank_preserving_rose(images)
    assert all(free_reduce("".join(
        labels[letter - 1] if letter > 0 else labels[-letter - 1].upper()
        for letter in image
    )) == old_label for image, old_label in zip(old_generators, images))

    (old_x, old_y), _, _ = annotated_lifts(images)
    old_d = multiply(old_x * 4, old_y, inverse(old_x) * 4)
    digest = sha256(",".join(map(str, old_d)).encode()).hexdigest()
    assert len(old_d) == 32801
    assert digest == "ac75b9cadd3a0845735621d00b72c1769f51d4756b36eb21666e9b47e12d735f"
    old_r = multiply((1,), old_d, (-3,), inverse(old_d))
    new_x, new_y = (substitute(word, old_generators) for word in (old_x, old_y))
    assert (new_x, new_y) == ((1,), (3,))
    new_d = substitute(old_d, old_generators)
    assert new_d == multiply(new_x * 4, new_y, inverse(new_x) * 4)
    new_r = substitute(old_r, old_generators)
    assert new_r == multiply(old_generators[0], new_d, inverse(old_generators[2]),
                             inverse(new_d))

    first, last = 0, len(new_r)
    while first < last and new_r[first] == -new_r[last - 1]:
        first += 1
        last -= 1
    cyclic_r = new_r[first:last]
    assert len(new_r) == 56 and len(cyclic_r) == 50
    assert Counter(p for p in new_r if abs(p) in (6, 7, 8)) == {-6: 1, -7: 1, 8: 1}

    # Verify both directions of the explicit basis automorphism p8 -> A p8 B.
    split = new_r.index(8)
    left, right = new_r[:split], new_r[split + 1:]
    old_petals = [(petal,) for petal in range(1, 24)]
    forward = old_petals.copy()
    backward = old_petals.copy()
    forward[7] = new_r
    backward[7] = multiply(inverse(left), (8,), inverse(right))
    assert [substitute(word, backward) for word in forward] == old_petals
    assert [substitute(word, forward) for word in backward] == old_petals

    print("Vertices, edges: (341, 363) -> (1, 23); rank 23 at each of 340 folds")
    print("Petals by smallest zero-based original edge index:", roots)
    print("Petal labels:", labels)
    print("g1:", show(old_generators[0]))
    print("g3:", show(old_generators[2]))
    print("Lx:", show(new_x), " Ly:", show(new_y))
    print("D:", show(new_d))
    print("R:", show(new_r))
    print("Cyclic R:", show(cyclic_r))
    print("Verified basis automorphism p8 -> R; other 22 petals fixed")


if __name__ == "__main__":
    main()
