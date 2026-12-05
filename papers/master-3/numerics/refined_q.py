"""Replay the three priced stellar subdivisions and the two-cell candidate (Regina 7.4)."""
import regina


SIGNATURE = "eAMPcaabcddd+aoa+aAa8aQara"
CORNERS = range(5)
IDENTITY = tuple(CORNERS)


def facets_from_regina(triangulation):
    facets = {}
    for simplex in triangulation.simplices():
        for i in CORNERS:
            other = simplex.adjacentSimplex(i)
            gluing = simplex.adjacentGluing(i)
            facets[str(simplex.index()), i] = (str(other.index()), tuple(gluing[j] for j in CORNERS))
    return facets


def subdivide(facets, parent):
    """In child i the new barycentre takes local slot i. All other slots persist."""
    children = [f"{parent}.{i}" for i in CORNERS]
    result = {}
    for (cell, i), (other, perm) in facets.items():
        source = children[i] if cell == parent else cell
        target = children[perm[i]] if other == parent else other
        result[source, i] = (target, perm)
    for i in CORNERS:
        for j in CORNERS:
            if i != j:
                transposition = list(CORNERS)
                transposition[i], transposition[j] = j, i
                result[children[i], j] = (children[j], tuple(transposition))
    return result


def build(facets, omit=None):
    result = regina.Triangulation4()
    names = sorted({cell for cell, _ in facets} - {omit})
    cells = {name: result.newPentachoron() for name in names}
    for (cell, i), (other, perm) in facets.items():
        j = perm[i]
        target, inverse = facets[other, j]
        assert target == cell and all(inverse[perm[k]] == k for k in CORNERS)
        if cell != omit and other != omit and (cell, i) < (other, j):
            cells[cell].join(i, cells[other], regina.Perm5(*perm))
    return result, cells


def main():
    q = regina.Triangulation4.fromIsoSig(SIGNATURE)
    facets = facets_from_regina(q)
    cell = "0"
    for step in range(4):
        level, cells = build(facets)
        assert level.isValid() and level.isClosed() and level.isConnected() and level.isOrientable()
        assert step or level.isoSig() == SIGNATURE
        vertices = [cells[cell].vertex(i).index() for i in CORNERS]
        print("depth", step, "cells", level.size(), "descendant", cell, "vertices", vertices)
        assert level.size() == 4 + 4 * step and len(set(vertices)) == 2 + step
        if step < 3:
            facets = subdivide(facets, cell)
            cell = f"{cell}.{step}"

    side, _ = build(facets, omit=cell)
    assert side.size() == 15 and side.isValid() and side.isConnected()
    assert side.countBoundaryComponents() == 1
    sphere = side.boundaryComponent(0).build()
    assert sphere.size() == 5 and sphere.countVertices() == 5 and sphere.isSphere()
    print("refined Q", level.isoSig())
    print("punctured side", side.isoSig(), "seam", sphere.isoSig())
    for i in CORNERS:
        other, perm = facets[cell, i]
        print("exterior facet", i, "to", other, "by", "".join(map(str, perm)))

    double = {(first, i): (second, IDENTITY)
              for first, second in (("exterior", "filling"), ("filling", "exterior"))
              for i in CORNERS}
    candidate, _ = build(double)
    assert candidate.size() == 2 and candidate.isValid() and candidate.isClosed()
    assert candidate.isOrientable()
    print("double of simplex", candidate.isoSig(), "(requires relative identification of old side)")


if __name__ == "__main__":
    main()
