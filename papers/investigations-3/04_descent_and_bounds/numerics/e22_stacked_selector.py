#!/usr/bin/env python3
"""SP4-M3-E22 replay of all stacking histories through three insertions.

Faces use increasing vertex order. The value of a pentachoron is its
coefficient in the oriented fundamental chain. The file uses the Python
standard library and the R08 root and steps recorded in the companion note.
"""

from collections import Counter
from functools import cache
from itertools import combinations, product

Facet = tuple[int, ...]
Chain = dict[Facet, int]


def simplex_boundary(simplex: Facet) -> Chain:
    return {
        simplex[:i] + simplex[i + 1 :]: (-1) ** i
        for i in range(len(simplex))
    }


def boundary(chain: Chain) -> Chain:
    coefficients: Counter[Facet] = Counter()
    for simplex, sign in chain.items():
        for face, face_sign in simplex_boundary(simplex).items():
            coefficients[face] += sign * face_sign
    return {face: sign for face, sign in coefficients.items() if sign}


def vertices(chain: Chain) -> Facet:
    return tuple(sorted({v for simplex in chain for v in simplex}))


def is_root(chain: Chain) -> bool:
    labels = vertices(chain)
    if len(labels) != 6:
        return False
    root = simplex_boundary(labels)
    return chain == root or chain == {face: -sign for face, sign in root.items()}


def insert(chain: Chain, simplex: Facet, vertex: int) -> Chain:
    assert vertex not in vertices(chain)
    result = chain.copy()
    sign = result.pop(simplex)
    for face, face_sign in simplex_boundary(simplex).items():
        # Orient each cone as [vertex, *face] and then put it in sorted order.
        sorting_sign = (-1) ** sum(v < vertex for v in face)
        result[tuple(sorted((*face, vertex)))] = sign * face_sign * sorting_sign
    assert len(result) == len(chain) + 4
    assert boundary(result) == boundary(chain)
    return result


def inverse_choices(chain: Chain) -> dict[int, Facet]:
    choices = {}
    for vertex in vertices(chain):
        link = {tuple(v for v in simplex if v != vertex)
                for simplex in chain if vertex in simplex}
        neighbours = tuple(sorted({v for face in link for v in face}))
        if (len(neighbours) == 5 and neighbours not in chain
                and link == set(combinations(neighbours, 4))):
            choices[vertex] = neighbours
    return choices


def remove(chain: Chain, vertex: int, replacement: Facet) -> Chain:
    star = {simplex: sign for simplex, sign in chain.items() if vertex in simplex}
    old_seam = boundary(star)
    new_seam = simplex_boundary(replacement)
    assert old_seam.keys() == new_seam.keys()
    first_face = next(iter(new_seam))
    sign = old_seam[first_face] * new_seam[first_face]
    assert old_seam == {face: sign * value for face, value in new_seam.items()}
    result = {simplex: value for simplex, value in chain.items() if vertex not in simplex}
    result[replacement] = sign
    assert len(result) == len(chain) - 4
    assert insert(result, replacement, vertex) == chain
    return result


def run_selector(chain: Chain) -> tuple[int, ...]:
    deleted = []
    while not is_root(chain):
        choices = inverse_choices(chain)
        assert choices
        vertex = min(choices)
        deleted.append(vertex)
        chain = remove(chain, vertex, choices[vertex])
    return tuple(deleted)


@cache
def check_all_choices(state: tuple[tuple[Facet, int], ...], steps: int) -> int:
    """Check each possible priority trace and return the trace count."""
    chain = dict(state)
    if is_root(chain):
        assert steps == 0
        return 1
    assert steps > 0
    choices = inverse_choices(chain)
    assert choices
    return sum(
        check_all_choices(tuple(sorted(remove(chain, vertex, face).items())), steps - 1)
        for vertex, face in choices.items()
    )


def check_stacked_histories() -> None:
    print("insertions pentachora histories distinct_tables priority_traces first_choices")
    histories = [simplex_boundary(tuple(range(6)))]
    assert not boundary(histories[0])
    for depth in range(4):
        first_choices: Counter[int] = Counter()
        trace_count = 0
        for chain in histories:
            assert len(chain) == 6 + 4 * depth
            if depth == 1:
                choices = inverse_choices(chain)
                assert len(choices) == 2
                assert 6 in choices and min(choices) < 6
            first_choices[len(inverse_choices(chain))] += 1
            assert len(run_selector(chain)) == depth
            trace_count += check_all_choices(tuple(sorted(chain.items())), depth)
        table_count = len({tuple(sorted(chain.items())) for chain in histories})
        print(depth, 6 + 4 * depth, len(histories), table_count, trace_count,
              dict(sorted(first_choices.items())))
        if depth < 3:
            histories = [
                insert(chain, facet, 6 + depth)
                for chain in histories
                for facet in sorted(chain)
            ]


def check_nonterminal_standard_sphere() -> None:
    # Boundary of the 5-dimensional cross-polytope with opposite pairs
    # (0, 1), (2, 3), ..., (8, 9). Each facet chooses one vertex per pair.
    boundary_chain = {
        tuple(2 * i + value for i, value in enumerate(bits)): (-1) ** sum(bits)
        for bits in product((0, 1), repeat=5)
    }
    assert not boundary(boundary_chain)
    assert not is_root(boundary_chain)
    assert not inverse_choices(boundary_chain)
    print("cross-polytope:", len(boundary_chain), "pentachora, no inverse choice")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run the replay with Python assertions enabled.")
    check_stacked_histories()
    check_nonterminal_standard_sphere()
