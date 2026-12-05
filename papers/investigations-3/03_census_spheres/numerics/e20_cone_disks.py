"""The two based cone disks over the same native loop in census Q. Uses Regina 7.4."""
import regina


def main():
    q = regina.Triangulation4.fromIsoSig("eAMPcaabcddd+aoa+aAa8aQara")
    base, apex = q.vertex(0), q.vertex(1)
    assert q.countEdges() == 2 and apex.degree() == 1
    star_cell = q.simplex(0)
    assert star_cell.vertex(4) == apex
    assert all(star_cell.vertex(i) == base for i in range(4))
    link = apex.buildLink()
    inclusion = apex.buildLinkInclusion()
    assert inclusion.simpImage(0) == 0 and str(inclusion.facetPerm(0)) == "01234"
    assert link.fVector() == [1, 2, 2, 1] and link.isSphere()
    print("apex link", link.isoSig(), "inclusion", inclusion.facetPerm(0))
    for edge in link.edges():
        local = edge.front().vertices()
        a, b = local[0], local[1]
        cone_corners = [a, b, 4] + [i for i in range(4) if i != a and i != b]
        face = star_cell.triangle(regina.Triangle4.faceNumber(regina.Perm5(*cone_corners)))
        loop = regina.Edge4.faceNumber(a, b)
        assert star_cell.edge(loop).index() == 0
        assert [star_cell.edgeMapping(loop)[i] for i in (0, 1)] == [a, b]
        assert all(star_cell.edge(regina.Edge4.faceNumber(i, 4)).index() == 1 for i in (a, b))

        exterior = regina.Triangulation3(link)
        exterior.pinchEdge(exterior.edge(edge.index()))
        assert exterior.isValid() and exterior.isIdeal() and exterior.isOrientable()
        assert exterior.countBoundaryComponents() == 1 and exterior.boundaryComponent(0).eulerChar() == 0
        print("edge", edge.index(), "local", (a, b), "degree", edge.degree(),
              "cone triangle", face.index(), "drilled", exterior.isoSig(),
              "solid torus", exterior.isSolidTorus(), "group", exterior.group())


if __name__ == "__main__":
    main()
