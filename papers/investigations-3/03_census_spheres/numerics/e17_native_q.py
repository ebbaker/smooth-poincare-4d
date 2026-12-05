#!/usr/bin/env python3
"""Check every proper union of native cells of Q, using Regina 7.4 to decode."""

from collections import Counter
from dataclasses import dataclass

import regina


SIGNATURE = "eAMPcaabcddd+aoa+aAa8aQara"
VERTICES = set(range(5))
CELLS = set(range(4))


@dataclass(frozen=True)
class Gluing:
    cell: int
    facet: int
    images: tuple[int, ...]

    def face_image(self, vertices):
        return tuple(sorted(self.images[v] for v in vertices))


def components(graph):
    remaining = set(graph)
    parts = []
    while remaining:
        first = min(remaining)
        remaining.remove(first)
        part = {first}
        pending = [first]
        while pending:
            for neighbor in graph[pending.pop()] & remaining:
                remaining.remove(neighbor)
                pending.append(neighbor)
                part.add(neighbor)
        parts.append(part)
    return parts


def local_faces(face, dimension):
    return {
        (emb.simplex().index(), tuple(sorted(emb.vertices()[i] for i in range(dimension + 1))))
        for emb in face.embeddings()
    }


def face_link(faces, pairings):
    """Return each normal chamber's facet transitions, with both facet labels."""
    link = {}
    for cell, face in sorted(faces):
        steps = {}
        for facet in sorted(VERTICES.difference(face)):
            across = pairings[cell, facet]
            target = (across.cell, across.face_image(face))
            assert target in faces
            steps[facet] = (target, across.facet)
        link[cell, face] = steps
    return link


def triangle_cycle(link):
    start = min(link)
    first_facet = min(link[start])
    chamber, departure = start, first_facet
    cycle = []
    while chamber not in cycle:
        cycle.append(chamber)
        chamber, arrival = link[chamber][departure]
        (departure,) = link[chamber].keys() - {arrival}
    assert (chamber, departure) == (start, first_facet) and len(cycle) == len(link)
    return cycle


def triangle_crossings(cycle, selected):
    colors = [cell in selected for cell, _ in cycle]
    return sum(a != b for a, b in zip(colors, colors[1:] + colors[:1]))


def edge_interface(link, selected, pairings):
    # A chamber in this S^2 link is a triangle. Its vertices are the flags
    # (local occurrence of the edge, one additional pentachoron vertex).
    flags = {}
    for chamber, steps in link.items():
        for extra in steps:
            flags[chamber, extra] = {
                (target, pairings[chamber[0], facet].images[extra])
                for facet, (target, _) in steps.items() if facet != extra
            }
    representative = {flag: min(part) for part in components(flags) for flag in part}
    arcs = []
    for chamber, steps in link.items():
        if chamber[0] not in selected:
            continue
        for facet, (target, _) in steps.items():
            if target[0] not in selected:
                a, b = sorted(steps.keys() - {facet})
                source = (*chamber, facet)
                arcs.append((source, representative[chamber, a], representative[chamber, b]))

    graph, degree = {}, Counter()
    for _, a, b in arcs:
        graph.setdefault(a, set()).add(b)
        graph.setdefault(b, set()).add(a)
        degree.update((a, b))
    # This test runs only after each mixed triangle link has two crossings.
    assert all(count == 2 for count in degree.values())
    circles = [sum(a in part for _, a, _ in arcs) for part in components(graph)]
    return tuple(sorted(circles)), arcs


def link_parts(link, side):
    graph = {
        chamber: {target for target, _ in steps.values() if target[0] in side}
        for chamber, steps in link.items() if chamber[0] in side
    }
    return tuple(sorted(map(len, components(graph))))


def native_pairings(q):
    pairings = {}
    orientation = tuple(s.orientation() for s in q.simplices())
    assert orientation == (1, -1, 1, -1)
    for s in q.simplices():
        for f in sorted(VERTICES):
            target, p = s.adjacentSimplex(f).index(), s.adjacentGluing(f)
            assert orientation[s.index()] == -p.sign() * orientation[target]
            pairings[s.index(), f] = Gluing(target, p[f], tuple(p[i] for i in range(5)))
    for source, target in pairings.items():
        across = pairings[target.cell, target.facet]
        assert source == (across.cell, across.facet) and source != (target.cell, target.facet)
        assert tuple(across.images[i] for i in target.images) == tuple(range(5))
    print("Simplex orientations:", orientation)
    return pairings


def fmt_cell_face(occurrence):
    cell, face = occurrence
    return f"{cell}({''.join(map(str, face))})"


def main():
    q = regina.Triangulation4.fromIsoSig(SIGNATURE)
    assert q.isoSig() == SIGNATURE and tuple(q.fVector()) == (2, 2, 8, 10, 4)
    assert q.isValid() and q.isClosed() and q.isConnected() and q.isOrientable()
    print(f"Regina {regina.versionString()} | {SIGNATURE} | f = {tuple(q.fVector())}")
    pairings = native_pairings(q)
    facet_cells = {}
    for tetrahedron in q.tetrahedra():
        sides = sorted((cell, VERTICES.difference(face).pop())
                       for cell, face in local_faces(tetrahedron, 3))
        a, b = sides
        gluing = pairings[a]
        assert (gluing.cell, gluing.facet) == b
        print(f"F{tetrahedron.index()}: {a} -> {b} via {''.join(map(str, gluing.images))}")
        assert any(q.simplex(a[0]).vertex(v).index() == 0 for v in VERTICES - {a[1]})
        facet_cells[tetrahedron.index()] = a[0], b[0]

    dual = {cell: {pairings[cell, f].cell for f in VERTICES} for cell in CELLS}
    triangles = {t.index(): triangle_cycle(face_link(local_faces(t, 2), pairings))
                 for t in q.triangles()}
    edges = {e.index(): face_link(local_faces(e, 1), pairings) for e in q.edges()}
    print("t3 cyclic chambers:", " -> ".join(map(fmt_cell_face, triangles[3])))
    for mask in range(1, 15):
        selected = {cell for cell in CELLS if mask & (1 << cell)}
        exterior = CELLS - selected
        seam = [f for f, (a, b) in facet_cells.items() if (a in selected) != (b in selected)]
        assert seam  # All seam tetrahedra have vertex 0 by the checks above.
        selected_parts = components({c: dual[c] & selected for c in selected})
        exterior_parts = components({c: dual[c] & exterior for c in exterior})
        print(f"mask {mask:2} cells {sorted(selected)} seam {seam}: "
              f"interior components {len(selected_parts)}/{len(exterior_parts)}")

        for index, cycle in triangles.items():
            count = triangle_crossings(cycle, selected)
            if count > 2:
                print(f"  t{index}: {count} seam points and {count // 2} sectors per side")
                break
        else:
            for index, link in edges.items():
                circles, arcs = edge_interface(link, selected, pairings)
                if len(circles) > 1:
                    print(f"  e{index}: seam circle lengths {circles}, side link chamber counts "
                          f"{link_parts(link, selected)}/{link_parts(link, exterior)}")
                    if mask in (1, 3):
                        for (cell, edge, facet), a, b in arcs:
                            left = f"{fmt_cell_face(a[0])}+{a[1]}"
                            right = f"{fmt_cell_face(b[0])}+{b[1]}"
                            print(f"    {fmt_cell_face((cell, edge))} via facet {facet}: {left} -- {right}")
                    break
            else:
                raise RuntimeError(f"No decisive triangle or edge obstruction for mask {mask}")

        assert (5 * len(selected) - len(seam)) % 2 == 0
        if len(selected) == 3:
            self_pairs = (5 - len(seam)) // 2
            print(f"  3-to-1 arity would need {self_pairs} self-pairs; excluded by the seam")
        else:
            print("  No positive strict saving by parity")


if __name__ == "__main__":
    main()
