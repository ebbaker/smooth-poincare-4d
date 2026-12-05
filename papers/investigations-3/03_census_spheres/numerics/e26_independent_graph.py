#!/usr/bin/env python3
"""Enumerate the nonincreasing R12 move graph using marked automorphism orbits."""

from collections import Counter, deque
from functools import lru_cache
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path

import regina


CORNERS = range(5)
MOVE_DIMENSIONS = (0, 1, 2)
RANK_CHANGE = (-4, -2, 0)
EXPANSION_LIMIT = 20_000
MARK = "retained R07 D"


def frozen_input():
    location = Path(__file__).resolve().parents[3] / "master-3/numerics/refined_q.py"
    spec = spec_from_file_location("refined_q", location)
    model = module_from_spec(spec)
    spec.loader.exec_module(model)
    native = regina.Triangulation4.fromIsoSig(model.SIGNATURE)
    facets = model.facets_from_regina(native)
    descendant = "0"
    for corner in (0, 1, 2):
        facets = model.subdivide(facets, descendant)
        descendant += f".{corner}"
    table, cells = model.build(facets)
    root = cells[descendant]
    root.setDescription(MARK)
    root.lock()
    return table, root


@lru_cache(maxsize=None)
def automorphisms(signature):
    canonical = regina.Triangulation4.fromIsoSig(signature)
    return tuple(canonical.findAllIsomorphisms(canonical))


def canonical_key(table, root, order):
    """Minimise the marked simplex and its ordered slots in the canonical table."""
    signature, relabel = table.isoSigDetail_LockFree()
    index = root.index()
    image = relabel.simpImage(index)
    slots = relabel.facetPerm(index) * order
    mark = min((a.simpImage(image), (a.facetPerm(image) * slots).permCode2())
               for a in automorphisms(signature))
    return signature, *mark


def state_from_key(key):
    signature, index, code = key
    table = regina.Triangulation4.fromIsoSig(signature)
    root = table.simplex(index)
    root.setDescription(MARK)
    root.lock()
    return table, root, regina.Perm5.fromPermCode2(code)


def check_state(table, root, rank):
    assert table.size() == rank and table.isClosed() and table.isConnected()
    assert table.isValid() and table.isOrientable()
    assert root.description() == MARK and root.isLocked()
    assert len({root.vertex(i).index() for i in CORNERS}) == 5
    assert all(root.adjacentSimplex(i).index() != root.index() for i in CORNERS)


def after_move(table, face, rank):
    child = table.withPachner(face)
    if child is None:
        return None
    (root,) = [simplex for simplex in child.simplices() if simplex.description() == MARK]
    check_state(child, root, rank)
    return child, root


def check_terminal(table, root):
    assert table.size() == 2
    assert len({root.adjacentGluing(i).permCode2() for i in CORNERS}) == 1
    assert len({root.adjacentSimplex(i).index() for i in CORNERS}) == 1


def path_to(parents, goal):
    steps = []
    key = goal
    while parents[key] is not None:
        source, dimension, index = parents[key]
        steps.append((source, dimension, index, key))
        key = source
    return reversed(steps)


def replay_path(parents, goal):
    for i, (source, dimension, index, target) in enumerate(path_to(parents, goal), 1):
        table, root, order = state_from_key(source)
        face = table.face(dimension, index)
        assert all(e.simplex().index() != root.index() for e in face.embeddings())
        child, retained = after_move(table, face, table.size() + RANK_CHANGE[dimension])
        assert canonical_key(child, retained, order) == target
        occurrence = face.embedding(0)
        corners = sorted(occurrence.vertices()[i] for i in range(dimension + 1))
        print(f"path {i}: dimension {dimension}, face {index}, cell {occurrence.simplex().index()}, "
              f"slots {corners}, rank {child.size()}, state {target}")


def enumerate_graph(start, starting_rank):
    frontier = deque([start])
    parents = {start: None}
    visited_ranks = Counter({starting_rank: 1})
    expanded_ranks = Counter()
    transitions = Counter()
    collapsed_arcs = Counter()
    complete = 0
    minimum_rank, minimum = starting_rank, start
    terminal = False
    while frontier and complete < EXPANSION_LIMIT and not terminal:
        key = frontier.popleft()
        table, root, order = state_from_key(key)
        rank = table.size()
        check_state(table, root, rank)
        for dimension in MOVE_DIMENSIONS:
            child_rank = rank + RANK_CHANGE[dimension]
            targets = set()
            for face in table.faces(dimension):
                if any(e.simplex().index() == root.index() for e in face.embeddings()):
                    continue
                result = after_move(table, face, child_rank)
                if result is None:
                    continue
                child, retained = result
                target = canonical_key(child, retained, order)
                targets.add(target)
                transitions[rank, dimension] += 1
                if target not in parents:
                    parents[target] = (key, dimension, face.index())
                    visited_ranks[child_rank] += 1
                    frontier.append(target)
                    if child_rank < minimum_rank:
                        minimum_rank, minimum = child_rank, target
                    if child_rank == 2:
                        check_terminal(child, retained)
                        terminal = True
                        break
            collapsed_arcs[rank, dimension] += len(targets)
            if terminal:
                break
        if not terminal:
            complete += 1
            expanded_ranks[rank] += 1

    status = "two-cell witness" if terminal else "expansion bound" if frontier else "exhausted"
    print(f"{status}: {len(parents)} discovered, {complete} expanded, {len(frontier)} pending, "
          f"{automorphisms.cache_info().currsize} unmarked signatures, minimum {minimum_rank}")
    print("rank: discovered, expanded, legal moves by 5-1/4-2/3-3, distinct targets by type")
    for rank in sorted(visited_ranks, reverse=True):
        by_type = tuple(transitions[rank, d] for d in MOVE_DIMENSIONS)
        distinct = tuple(collapsed_arcs[rank, d] for d in MOVE_DIMENSIONS)
        print(f"{rank}: {visited_ranks[rank]}, {expanded_ranks[rank]}, {by_type}, {distinct}")
    print("legal move totals", tuple(sum(transitions[r, d] for r in visited_ranks)
                                     for d in MOVE_DIMENSIONS))
    print("distinct target totals", tuple(sum(collapsed_arcs[r, d] for r in visited_ranks)
                                           for d in MOVE_DIMENSIONS))
    replay_path(parents, minimum)


def check_mark_key(table, start):
    canonical, root, order = state_from_key(start)
    assert canonical_key(canonical, root, order) == start
    assert canonical_key(canonical, root, order * regina.Perm5(0, 1)) != start
    assert canonical.isoSig_LockFree() == table.isoSig_LockFree()

    double = regina.Triangulation4()
    a, b = double.newPentachora(2)
    for facet in CORNERS:
        a.join(facet, b, regina.Perm5())
    assert canonical_key(double, a, regina.Perm5()) == canonical_key(double, b, regina.Perm5(0, 1))
    automorphisms.cache_clear()


def main():
    if not __debug__:
        raise RuntimeError("Run the replay with Python assertions enabled.")
    table, root = frozen_input()
    check_state(table, root, 16)
    start = canonical_key(table, root, regina.Perm5())
    check_mark_key(table, start)
    print("Input marked key", start, flush=True)
    enumerate_graph(start, table.size())


if __name__ == "__main__":
    main()
