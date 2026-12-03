"""Construct an integral affine witness for the marked R42 omission group."""

from collections import Counter
from hashlib import sha256
from itertools import combinations

from e29_band_word import annotated_lifts, inverse, multiply, read_earlier_rows
from e42_band_basis import substitute
from e53_forest import SECTION, presentation

LABELS = (1, -1, 3, -3)
OMITTED = (1, 1)


def checksum(rows):
    text = ";".join(",".join(map(str, row)) for row in rows)
    return sha256(text.encode("ascii")).hexdigest()


def fold(words):
    """Fold directed arcs of the rooted bouquet, with the root numbered zero."""
    arcs = []
    parent = [0]
    for word in words:
        source = 0
        for index, letter in enumerate(word):
            target = 0
            if index < len(word) - 1:
                target = len(parent)
                parent.append(target)
            arcs.extend(((source, letter, target), (target, -letter, source)))
            source = target

    def find(vertex):
        while vertex != parent[vertex]:
            vertex = parent[vertex]
        return vertex

    while True:
        outgoing = {}
        changed = False
        for source, letter, target in arcs:
            source, target = find(source), find(target)
            previous = find(outgoing.setdefault((source, letter), target))
            if previous != target:
                parent[max(previous, target)] = min(previous, target)
                changed = True
        if not changed:
            break
    vertices = sorted(set(outgoing.values()))
    number = {vertex: index for index, vertex in enumerate(vertices)}
    edges = {(number[source], letter): number[target]
             for (source, letter), target in outgoing.items()}
    assert len(vertices) == 69 and len(edges) == 180
    return edges, len(vertices)


class Chart:
    """Finite subset of the anchor-one coset chart, plus the fixed anchor two."""

    def __init__(self, stabilizer_words):
        self.edges, self.size = fold(stabilizer_words)
        self.fixed = self.size
        self.size += 1
        for label in LABELS:
            self.edges[self.fixed, label] = self.fixed

    def anchor_image(self, anchor, word, *, extend=False):
        if anchor == 2:
            return self.fixed
        vertex = 0
        # A coset with representative f is reached by reading f inverse.
        # A step labelled u therefore applies the left action of u inverse.
        for letter in inverse(word):
            edge = vertex, letter
            if extend and edge not in self.edges:
                self.edges[edge] = self.size
                self.edges[self.size, -letter] = vertex
                self.size += 1
            vertex = self.edges[edge]
        return vertex


def add_section_relations(chart, lifts, templates):
    """Compute the seam transports in the original row expressions for x,y."""
    relations = []
    for word, section_letter in zip(lifts, (1, 3), strict=True):
        vector = Counter()
        prefix = ()
        for index in word:
            family, transport, projected = templates[abs(index) - 1]
            sign = 1
            if index < 0:
                sign = -1
                prefix = multiply(prefix, inverse(projected))
            vertex = chart.anchor_image(family, multiply(prefix, transport),
                                        extend=True)
            vector[vertex] += sign
            if index > 0:
                prefix = multiply(prefix, projected)
        assert prefix == (section_letter,)
        relations.append({vertex: value for vertex, value in vector.items() if value})
    return relations


def unit_minor(relations, allowed):
    """Return two allowed columns with determinant a unit over the integers."""
    first_occurrence = {}
    for vertex in sorted(allowed):
        column = tuple(vector.get(vertex, 0) for vector in relations)
        if any(column):
            first_occurrence.setdefault(column, vertex)
    for first, second in combinations(first_occurrence, 2):
        determinant = first[0] * second[1] - first[1] * second[0]
        if abs(determinant) == 1:
            return (first_occurrence[first], first_occurrence[second]), first, second
    raise AssertionError("No unit minor")


def certificate(chart, relations, test):
    """Verify and specify the partial-action extensions on the quotient lattice."""
    all_vertices = set(range(chart.size))
    domains = {label: {v for v, l in chart.edges if l == label}
               for label in LABELS}
    minors = {}
    for label in LABELS:
        minors[label] = unit_minor(relations, all_vertices - domains[label])
    test_minor = unit_minor(relations, all_vertices - set(test))
    expected = {
        1: ((14, 20), (-1, -1), (0, 1)),
        -1: ((22, 28), (1, 0), (0, 1)),
        3: ((15, 2273), (1, 0), (-1, -1)),
        -3: ((3, 744), (1, 0), (0, -1)),
    }
    assert minors == expected
    assert test_minor == ((3, 12), (1, 0), (0, -1))

    for label in (1, 3):
        # Left action of label uses the graph arrows labelled -label.
        source, target = domains[-label], domains[label]
        prescribed = {v: chart.edges[v, -label] for v in source}
        assert set(prescribed.values()) == target
        assert all(chart.edges[w, label] == v for v, w in prescribed.items())
        # Deleting the two pivot columns gives a quotient lattice basis on
        # each side. Extend by matching the unused basis vectors in order.
        source_tail = sorted(all_vertices - source - set(minors[-label][0]))
        target_tail = sorted(all_vertices - target - set(minors[label][0]))
        extension = prescribed | dict(zip(source_tail, target_tail, strict=True))
        assert len(extension) == chart.size - 2
        assert len(set(extension.values())) == chart.size - 2
        print("extension", label, "edges", len(prescribed),
              "digest", checksum(sorted(extension.items())))

    for label in LABELS:
        print("outside-domain minor", label, *minors[label])
    print("outside-test minor", *test_minor)
    # Eliminating the test pivots leaves the test unchanged in this basis.
    assert set(test).isdisjoint(test_minor[0]) and sum(map(abs, test.values())) == 2


def compose(*factors):
    """Multiply pairs with formal translates of the two anchor vectors."""
    prefix = ()
    result = Counter()
    for displacement, projected in factors:
        for (family, word), coefficient in displacement.items():
            result[family, multiply(prefix, word)] += coefficient
        prefix = multiply(prefix, projected)
    return {key: value for key, value in result.items() if value}, prefix


def invert(factor):
    displacement, projected = factor
    projected = inverse(projected)
    return {(family, multiply(projected, word)): -value
            for (family, word), value in displacement.items()}, projected


def evaluate(factor, chart):
    """Evaluate the part of the prescribed action used by a test factor."""
    displacement, projected = factor
    vector = Counter()
    for (family, word), coefficient in displacement.items():
        vector[chart.anchor_image(family, word)] += coefficient
    return {key: value for key, value in vector.items() if value}, projected


def verify_relators(chart, rows, gen, forest, templates, lifts, relations, test):
    """Evaluate the exact forest and cuff words using the incoming row basis."""
    assign_rows = [({(family, word): 1}, projected)
                   for family, word, projected in templates]
    anchors = []
    for index in (0, 1):
        anchor = compose(assign_rows[index], ({}, inverse(templates[index][2])))
        assert anchor == ({(index + 1, ()): 1}, ())
        anchors.append(anchor)

    for row, projected, relation in zip(lifts, (1, 3), relations, strict=True):
        factors = [assign_rows[index - 1] if index > 0 else
                   invert(assign_rows[-index - 1]) for index in row]
        # This repeats the initial prefix scan through a formal group-word
        # product and checks its evaluation on the fixed action chart.
        assert evaluate(compose(*factors), chart) == (relation, (projected,))

    for (a, b), actual in forest.items():
        u, v = rows[a - 1][1], rows[b - 1][1]
        transport = multiply(section(u), inverse(section(v)))
        assert actual == multiply(gen[a - 1], transport,
                                  inverse(gen[b - 1]), inverse(transport))
        first, second = assign_rows[a - 1], assign_rows[b - 1]
        bridge = {}, transport
        check = compose(first, bridge, invert(second), invert(bridge))
        assert evaluate(check, chart) == ({}, ())

    actual_anchors = [multiply(gen[i], inverse(templates[i][2])) for i in (0, 1)]
    retained = []
    for l, (row, assigned) in enumerate(zip(gen, assign_rows, strict=True), 1):
        for i, (anchor, vector) in enumerate(zip(actual_anchors, anchors, strict=True), 1):
            word = multiply(row, anchor, inverse(row), inverse(anchor))
            result = evaluate(compose(assigned, vector, invert(assigned), invert(vector)),
                              chart)
            if (l, i) == OMITTED:
                assert result == (test, ()) and len(word) == 128
                assert checksum([word]) == (
                    "d96c4470dd576f0949e1e715c40f0c247e302191093edc700a24e892d506314f"
                )
            else:
                assert result == ({}, ())
                retained.append(word)
    assert len(retained) == 45 and sum(map(len, retained)) == 5264
    assert checksum(retained) == (
        "971a762cba2ee0362ded4db58b9d7232aaca02555e0642fecc7af94b85a75f2c"
    )
    print("marked section identities and relator evaluations", 2, len(forest), len(retained))


def section(ambient_word):
    return tuple(SECTION[letter] for letter in ambient_word)


def main():
    rows = read_earlier_rows()
    images, labels, gen, forest = presentation()
    assert labels == "xxyyyyyxyxxyyyxxxyyxyxy"
    assert len(forest) == 21
    assert checksum(forest.values()) == (
        "faee5dcfe42251d30b402ee3ae0cd4047e1aa78e11a8ef35cd48cc7a94776d0f"
    )
    templates = [(family, multiply(section(u), inverse(section(rows[family - 1][1]))),
                  section(image)) for (family, u), image in zip(rows, images, strict=True)]
    lifts, _, _ = annotated_lifts(images)
    assert [len(word) for word in lifts] == [8359, 9207]
    assert [substitute(word, gen) for word in lifts] == [(1,), (3,)]

    chart = Chart([item[2] for item in templates[1:]])
    relations = add_section_relations(chart, lifts, templates)
    test = {0: -1, chart.anchor_image(1, templates[0][2], extend=True): 1}
    assert chart.size == 25656 and len(chart.edges) == 2 * 25678
    assert [len(vector) for vector in relations] == [7125, 7564]
    assert test == {0: -1, 25655: 1}
    print("chart", chart.size, len(chart.edges) // 2,
          checksum((v, l, w) for (v, l), w in sorted(chart.edges.items())))
    print("section lengths", *(len(word) for word in lifts), checksum(lifts))
    print("section supports", *(len(vector) for vector in relations),
          *(checksum(sorted(vector.items())) for vector in relations))
    print("test", sorted(test.items()))

    certificate(chart, relations, test)
    verify_relators(chart, rows, gen, forest, templates, lifts, relations, test)


if __name__ == "__main__":
    main()
