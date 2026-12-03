"""Exact based-bouquet folding for the two SP4-DCR-E19 distributions."""

from itertools import combinations, product
from math import comb


LETTERS = "xXyY"
INVERSE = dict(zip(LETTERS, "XxYy"))
LABEL = {letter: index for index, letter in enumerate(LETTERS)}
RELATORS = ("XyyxYYY", "XyxxYXX")


def inverse(word):
    return "".join(INVERSE[letter] for letter in reversed(word))


def reduce_word(word):
    reduced = []
    for letter in word:
        if reduced and reduced[-1] == INVERSE[letter]:
            reduced.pop()
        else:
            reduced.append(letter)
    return "".join(reduced)


def conjugates(word):
    for length in range(3):
        for letters in product(LETTERS, repeat=length):
            whisker = "".join(letters)
            if reduce_word(whisker) == whisker:
                yield whisker, reduce_word(whisker + word + inverse(whisker))


class InverseGraph:
    def __init__(self):
        self.parent = []
        self.outgoing = []
        self.new_vertex()

    def new_vertex(self):
        vertex = len(self.parent)
        self.parent.append(vertex)
        self.outgoing.append([None] * len(LETTERS))
        return vertex

    def root(self, vertex):
        while self.parent[vertex] != vertex:
            self.parent[vertex] = self.parent[self.parent[vertex]]
            vertex = self.parent[vertex]
        return vertex

    def add_directed_edge(self, source, label, target, pending):
        exits = self.outgoing[self.root(source)]
        previous = exits[label]
        if previous is None:
            exits[label] = target
        else:
            pending.append((previous, target))

    def fold(self, pending):
        while pending:
            first, second = pending.pop()
            first, second = self.root(first), self.root(second)
            if first == second:
                continue
            self.parent[second] = first
            for label, target in enumerate(self.outgoing[second]):
                if target is not None:
                    self.add_directed_edge(first, label, target, pending)

    def add_loop(self, word):
        source = 0
        pending = []
        for position, letter in enumerate(word, start=1):
            target = 0 if position == len(word) else self.new_vertex()
            self.add_directed_edge(source, LABEL[letter], target, pending)
            self.add_directed_edge(target, LABEL[INVERSE[letter]], source, pending)
            source = target
        self.fold(pending)

    def step(self, source, letter):
        target = self.outgoing[self.root(source)][LABEL[letter]]
        return None if target is None else self.root(target)

    def generates_basis(self):
        return all(self.step(0, letter) == self.root(0) for letter in "xy")


def fold_bouquet(words):
    graph = InverseGraph()
    for word in words:
        graph.add_loop(word)
    return graph


def check_controls():
    basis = fold_bouquet(("x", "y"))
    assert basis.generates_basis()
    index_two = fold_bouquet(("xx", "y", "xyX"))
    base, other = index_two.root(0), index_two.step(0, "x")
    assert other is not None and other != base
    assert {index_two.root(v) for v in range(len(index_two.parent))} == {base, other}
    assert index_two.step(base, "y") == base
    assert index_two.step(other, "y") == other
    assert index_two.step(other, "x") == base
    assert not index_two.generates_basis()


def search(left, right, count_left, count_right):
    right_choices = tuple(combinations(right, count_right))
    tested = 0
    for left_choice in combinations(left, count_left):
        for right_choice in right_choices:
            tested += 1
            bouquet = fold_bouquet(word for _, word in left_choice + right_choice)
            if bouquet.generates_basis():
                return tested, (left_choice, right_choice)
    assert tested == comb(len(left), count_left) * comb(len(right), count_right)
    return tested, None


def main():
    check_controls()
    print("Controls passed: free basis and two-sheet index-two subgroup.", flush=True)
    left, right = map(tuple, map(conjugates, RELATORS))
    for family in (left, right):
        assert len(family) == len({word for _, word in family}) == 17
    print("Distinct candidates per family: 17 (1 + 4 + 12).", flush=True)
    for count_left, count_right in ((3, 2), (2, 3)):
        tested, witness = search(left, right, count_left, count_right)
        print(f"{(count_left, count_right)}: {tested} tested, witness={witness}", flush=True)


if __name__ == "__main__":
    main()
