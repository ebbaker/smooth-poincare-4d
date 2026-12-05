#!/usr/bin/env python3
"""Build compact exteriors of the two edge-circles in the isolated link of Q."""

from itertools import combinations, permutations

import regina


SIGNATURE = "eAMPcaabcddd+aoa+aAa8aQara"
FLAGS = tuple(permutations(range(4)))
FLAG_INDEX = {flag: index for index, flag in enumerate(FLAGS)}


def build(part, pairings):
    result = regina.Triangulation3()
    tets = dict(zip(sorted(part), result.newTetrahedra(len(part))))
    for a, f in sorted(pairings):
        b, g = pairings[a, f]
        if a in part and b in part and (a, f) < (b, g):
            # In rank order the induced matching of the four barycentres is trivial.
            assert f == g
            tets[a].join(f, tets[b], regina.Perm4())
    return result


def subdivide(t):
    """Label the tetrahedron (i, p) by the flag of prefixes of permutation p in i."""
    pairings = {}
    for tet in t.tetrahedra():
        for flag in FLAGS:
            a = len(FLAGS) * tet.index() + FLAG_INDEX[flag]
            for rank in range(3):
                target = list(flag)
                target[rank], target[rank + 1] = target[rank + 1], target[rank]
                b = len(FLAGS) * tet.index() + FLAG_INDEX[tuple(target)]
                pairings[a, rank] = b, rank
            p = tet.adjacentGluing(flag[3])
            target = tuple(p[i] for i in flag)
            b = len(FLAGS) * tet.adjacentSimplex(flag[3]).index() + FLAG_INDEX[target]
            pairings[a, 3] = b, 3
    assert all(pairings[target] == source and source != target for source, target in pairings.items())
    return pairings


def check_real_boundary(t, count):
    assert t.isValid() and t.isConnected() and t.isOrientable() and not t.isIdeal()
    assert t.countBoundaryComponents() == 1 and t.countBoundaryTriangles() == count
    component = t.boundaryComponent(0)
    assert component.isReal() and component.isOrientable() and component.eulerChar() == 0
    boundary = component.build()
    assert boundary.isValid() and boundary.isConnected() and boundary.isOrientable()
    assert boundary.isClosed() and boundary.eulerChar() == 0 and boundary.size() == count
    return boundary


def check_cut_markings(cut, ambient, sides):
    """Check that the two real boundaries have the same ambient face classes."""
    markings = []
    for index, (triangulation, labels) in enumerate(sides):
        local = dict(zip(sorted(labels), triangulation.tetrahedra()))
        vertex_map, edge_map, triangles = {}, {}, set()
        for pair in cut:
            a, f = pair[index]
            source, target = local[a], ambient.tetrahedron(a)
            assert source.adjacentSimplex(f) is None
            corners = sorted(set(range(4)) - {f})
            for v in corners:
                u, w = source.vertex(v).index(), target.vertex(v).index()
                assert vertex_map.setdefault(u, w) == w
            for v, w in combinations(corners, 2):
                j = regina.Edge3.faceNumber(v, w)
                u, x = source.edge(j).index(), target.edge(j).index()
                assert edge_map.setdefault(u, x) == x
            triangles.add(target.triangle(f).index())
        assert len(set(vertex_map.values())) == len(vertex_map)
        assert len(set(edge_map.values())) == len(edge_map)
        assert len(triangles) == len(cut)
        markings.append((set(vertex_map.values()), set(edge_map.values()), triangles))
    assert markings[0] == markings[1]


def circle_exterior(link, edge, ambient, pairings):
    # Rank zero in the second flag is a vertex of the first flag. It is on
    # the circle precisely if it is the native vertex or the chosen edge barycentre.
    neighborhood = set()
    all_cells = set(range(ambient.size()))
    for a in all_cells:
        first, second = divmod(a, len(FLAGS))
        original, first_flag = divmod(first, len(FLAGS))
        rank = FLAGS[second][0]
        if rank == 0:
            neighborhood.add(a)
        if rank == 1:
            v, w = FLAGS[first_flag][:2]
            native_edge = link.tetrahedron(original).edge(regina.Edge3.faceNumber(v, w))
            if native_edge.index() == edge:
                neighborhood.add(a)
    exterior = all_cells - neighborhood
    cut = [(source, target) for source, target in pairings.items()
           if source[0] in neighborhood and target[0] in exterior]
    assert all(source[1] == target[1] for source, target in cut)
    n, e = build(neighborhood, pairings), build(exterior, pairings)
    n_boundary = check_real_boundary(n, len(cut))
    e_boundary = check_real_boundary(e, len(cut))
    assert n_boundary.isoSig() == e_boundary.isoSig()
    check_cut_markings(cut, ambient, ((n, neighborhood), (e, exterior)))
    assert n.isSolidTorus()
    print(f"  tetrahedra neighborhood/exterior/cut {n.size()}/{e.size()}/{len(cut)}")
    print(f"  common torus f-vector {tuple(e_boundary.fVector())}")
    # Reduce the cell count before invoking the exact solid-torus recognizer.
    test = regina.Triangulation3(e)
    test.simplify()
    check_real_boundary(test, test.countBoundaryTriangles())
    result = test.isSolidTorus()
    assert e.isSolidTorus() == result
    print(f"  simplified size {test.size()}; solid torus {result}; group {test.group()}")
    return result


def check_disk_marking(q, edge):
    v0, v1 = q.vertex(0), q.vertex(1)
    cell = q.simplex(0)
    assert v1.degree() == 1 and cell.vertex(4) == v1
    assert all(cell.vertex(i) == v0 for i in range(4))
    base_link, base_inclusion = v0.buildLink(), v0.buildLinkInclusion()
    assert base_link.isSphere()
    base_corners = {base_inclusion.facetPerm(i)[4]: i for i in range(base_link.size())
                    if base_inclusion.simpImage(i) == 0}

    marked_faces, base_arcs = set(), set()
    for occurrence in edge.embeddings():
        a, b = (occurrence.vertices()[i] for i in range(2))
        corners = [a, b, 4, *sorted(set(range(4)) - {a, b})]
        triangle_number = regina.Triangle4.faceNumber(regina.Perm5(*corners))
        triangle = cell.triangle(triangle_number)
        marked_faces.add(triangle.index())
        assert not triangle.hasBadIdentification()

        native_edge = regina.Edge4.faceNumber(a, b)
        assert cell.edge(native_edge).index() == 0
        placement = cell.edgeMapping(native_edge)
        assert (placement[0], placement[1]) == (a, b)
        assert all(cell.edge(regina.Edge4.faceNumber(i, 4)).index() == 1 for i in (a, b))

        # At each occurrence of the base vertex on the triangle, record the
        # corresponding edge of its ambient vertex link, from loop to tree germ.
        arcs = []
        for corner, loop in ((a, b), (b, a)):
            i = base_corners[corner]
            p = base_inclusion.facetPerm(i).inverse()
            tet = base_link.tetrahedron(i)
            x, y = p[loop], p[4]
            arc = tet.edge(regina.Edge3.faceNumber(x, y)).index()
            arcs.append((arc, tet.vertex(x).index(), tet.vertex(y).index()))
        (first, x, center), (last, y, center2) = arcs
        assert first != last and center == center2 and len({x, y, center}) == 3
        base_arcs.add(tuple(arcs))
    (face,) = marked_faces
    (arcs,) = base_arcs
    print(f"  ambient triangle {face}, boundary orientation +e0; base-link arcs {arcs}")
    return face


def main():
    q = regina.Triangulation4.fromIsoSig(SIGNATURE)
    assert q.isoSig() == SIGNATURE and q.isClosed() and q.isValid() and q.isOrientable()
    apex = q.simplex(0).vertex(4)
    link, inclusion = apex.buildLink(), apex.buildLinkInclusion()
    assert apex.index() == 1 and link.isoSig() == "bkaagj" and link.isSphere()
    assert inclusion.simpImage(0) == 0 and str(inclusion.facetPerm(0)) == "01234"
    assert link.countVertices() == 1 and link.countEdges() == 2
    first_pairings = subdivide(link)
    first = build(set(range(24)), first_pairings)
    second_pairings = subdivide(first)
    star2 = set(range(576))
    assert set(a for a, _ in second_pairings) == star2
    ambient = build(star2, second_pairings)
    assert ambient.isValid() and ambient.isClosed() and ambient.isConnected()
    for count, faces in enumerate((ambient.edges(), ambient.triangles(), ambient.tetrahedra()), 2):
        vertex_sets = [frozenset(f.vertex(i).index() for i in range(count)) for f in faces]
        assert all(len(vertices) == count for vertices in vertex_sets)
        assert len(set(vertex_sets)) == len(vertex_sets)
    print(f"Isolated link {link.isoSig()}; second subdivision {len(star2)} tetrahedra")
    results = []
    for edge in link.edges():
        print(f"Loop edge {edge.index()}")
        face = check_disk_marking(q, edge)
        results.append((face, circle_exterior(link, edge.index(), ambient, second_pairings)))
    assert results == [(0, True), (2, False)]


if __name__ == "__main__":
    main()
