"""Exhaust bounded marked paths from the R07 cut, without isomorphism pruning."""
import argparse
from collections import Counter

import regina

from refined_q import SIGNATURE, build, facets_from_regina, subdivide


LIMIT = 25000


def initial_state():
    facets = facets_from_regina(regina.Triangulation4.fromIsoSig(SIGNATURE))
    parent = "0"
    for corner in (0, 1, 2):
        facets = subdivide(facets, parent)
        parent = f"{parent}.{corner}"
    level, cells = build(facets)
    cells[parent].lock()
    return level


def search(neutral_budget, start, limit=LIMIT, verbose=True):
    totals = Counter()
    stops = Counter()
    witnesses = []
    minimum = (start.size(), ())
    visited = 0
    limited = False

    def visit(level, remaining, path):
        nonlocal visited, minimum, limited
        if visited == limit:
            limited = True
            return
        visited += 1
        locked, = [s for s in level.simplices() if s.isLocked()]
        assert len({locked.vertex(i).index() for i in range(5)}) == 5
        assert level.isClosed() and level.isValid() and level.isOrientable()
        totals[level.size()] += 1
        if level.size() < minimum[0]:
            minimum = (level.size(), path)
        if level.size() == 2:
            assert all(locked.adjacentSimplex(i) != locked for i in range(5))
            witnesses.append((path, [str(locked.adjacentGluing(i)) for i in range(5)]))
            return
        child_count = 0
        for dim in range(3 if remaining else 2):
            for face in level.faces(dim):
                if any(e.simplex().isLocked() for e in face.embeddings()):
                    continue
                next_level = level.withPachner(face)
                if next_level is None:
                    continue
                assert next_level.size() == level.size() + 2 * dim - 4
                child_count += 1
                visit(next_level, remaining - int(dim == 2), path + ((dim, face.index()),))
                if limited:
                    return
        if child_count == 0:
            stops[level.size()] += 1

    visit(start, neutral_budget, ())
    if not verbose:
        return visited, limited, minimum, totals, witnesses
    print("neutral allowance", neutral_budget, "visited", visited, "limit reached", limited)
    print("whole ranks", sorted(totals.items()), "leaf ranks", sorted(stops.items()))
    print("minimum and first path (dimension, index)", minimum, "target paths", witnesses)


def single_star_trials():
    level = initial_state()
    for index in (0, 1, 10):
        level = level.withPachner(level.edge(index))
        assert level is not None
    assert level.size() == 10 and level.countVertices() == 5
    spent = 0
    for cell in level.simplices():
        if cell.isLocked():
            continue
        start = level.withPachner(cell)
        assert start is not None and start.size() == 14 and start.countVertices() == 6
        visited, limited, minimum, totals, terminal = search(0, start, LIMIT - spent, False)
        spent += visited
        print("seed", cell.index(), "nodes", visited, "minimum", minimum,
              "rank histogram", sorted(totals.items()), "terminal paths", terminal)
        if limited or spent == LIMIT:
            print("aggregate node limit", LIMIT)
            return
    print("all nine seeds exhausted, nodes", spent)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--single-star", action="store_true", help="run the R13 intervention")
    if parser.parse_args().single_star:
        single_star_trials()
    else:
        for allowance in (0, 1):
            search(allowance, initial_state())
