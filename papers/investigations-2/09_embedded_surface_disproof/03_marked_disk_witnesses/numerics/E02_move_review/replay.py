"""Replay E02's four frozen paths with independent Python local moves."""

from collections import Counter
from hashlib import sha256
from importlib.metadata import version
import json
from pathlib import Path

import snappy
import snappy.snap.t3mlite as t3


BRANCH = Path(__file__).resolve().parents[2]
PATHS = BRANCH / "numerics/E02_moves/paths.json"
PRODUCER = BRANCH / "numerics/E02_producer/receipt.json"
VERTICES = range(4)
FACES = t3.TwoSubsimplices
EDGE_VERTICES = ((2, 3), (1, 3), (1, 2), (0, 3), (0, 2), (0, 1))
EDGE_MASKS = tuple(
    t3.ZeroSubsimplices[a] | t3.ZeroSubsimplices[b] for a, b in EDGE_VERTICES
)
EXPECTED_PATHS = {
    "primary_joint": (20, 24, 32, 33, 29),
    "rebased_Y": (22, 24, 27, 22, 20),
    "recipient": (18, 21, 25, 20, 17),
    "Y_seed_zero_fill": (20, 21, 28, 21, 20),
}
EXCEPTION = ("rebased_Y", 1)
PREFIX = (
    "AvLvAvALzzQvLQQAQQcdehikomksmrxtuwyvxtvzyuzwxzoflcbimvtuduwfqqmhrxilbdokb"
    "_baBbCbaBbd"
)


def read(path):
    return json.loads(path.read_text())


def sign_of(permutation):
    inversions = sum(
        a > b for i, a in enumerate(permutation) for b in permutation[i + 1 :]
    )
    return (-1) ** inversions


def flow(curves, tet, row, vertex, face):
    return curves[4 * tet + row][4 * vertex + face]


def snapshot(triangulation):
    """Read and validate the integer oriented face and curve charts."""
    gluings = triangulation._get_tetrahedra_gluing_data()
    cusps, curves = triangulation._get_cusp_indices_and_peripheral_curve_data()
    assert triangulation.is_orientable() and not triangulation.has_finite_vertices()
    assert all(triangulation.cusp_info("is_complete"))
    for tet, (neighbors, permutations) in enumerate(gluings):
        for face, permutation in enumerate(permutations):
            assert sign_of(permutation) == -1
            neighbor, back = neighbors[face], permutation[face]
            assert gluings[neighbor][0][back] == tet
            assert all(
                gluings[neighbor][1][back][permutation[v]] == v for v in VERTICES
            )
            for vertex in VERTICES:
                if vertex == face:
                    assert all(
                        flow(curves, tet, row, vertex, face) == 0 for row in VERTICES
                    )
                    continue
                image_vertex = permutation[vertex]
                assert cusps[tet][vertex] == cusps[neighbor][image_vertex]
                for row in VERTICES:
                    assert flow(curves, tet, row, vertex, face) == -flow(
                        curves, neighbor, row, image_vertex, back
                    )
        for vertex in VERTICES:
            for row in (0, 2):
                assert sum(flow(curves, tet, row, vertex, f) for f in VERTICES) == 0
            for row in (1, 3):
                assert all(flow(curves, tet, row, vertex, f) == 0 for f in VERTICES)
    return gluings, cusps, curves


def check_literal_chart(triangulation, chart):
    gluings, cusps, curves = snapshot(triangulation)
    assert json.loads(json.dumps(gluings)) == chart["gluings"]
    assert cusps == chart["cusp"] and curves == chart["curves"]


def literal_chart(chart):
    triangulation = snappy.Triangulation("empty")
    triangulation._from_tetrahedra_gluing_data(
        chart["gluings"],
        1 + max(max(labels) for labels in chart["cusp"]),
        0,
        chart["cusp"],
        chart["curves"],
        remove_finite_vertices=False,
    )
    check_literal_chart(triangulation, chart)
    return triangulation


def cusp_periods_vanish(source, target, mapping, sign):
    """Test the two signed meridian/longitude differences on cusp cycles."""
    gluings, source_cusps, source_curves = source
    _, target_cusps, target_curves = target
    corners = {
        (t, v, w): (t, v, w)
        for t in range(len(gluings))
        for v in VERTICES
        for w in VERTICES
        if v != w
    }

    def root(corner):
        while corners[corner] != corner:
            corner = corners[corner]
        return corner

    for tet, (neighbors, permutations) in enumerate(gluings):
        for face, permutation in enumerate(permutations):
            for vertex in VERTICES:
                for corner in VERTICES:
                    if vertex != corner and face not in (vertex, corner):
                        old = (tet, vertex, corner)
                        new = (neighbors[face], permutation[vertex], permutation[corner])
                        corners[root(old)] = root(new)

    edges = {root(corner): [] for corner in corners}
    for tet, (image_tet, image) in mapping.items():
        image_tet = image_tet.Index
        image = image.tuple()
        for vertex in VERTICES:
            if source_cusps[tet][vertex] != target_cusps[image_tet][image[vertex]]:
                return False
            for face in VERTICES:
                if face == vertex:
                    continue
                a, b = [w for w in VERTICES if w not in (vertex, face)]
                if sign_of((vertex, face, a, b)) < 0:
                    a, b = b, a
                beginning = root((tet, vertex, a))
                end = root((tet, vertex, b))
                delta = tuple(
                    flow(source_curves, tet, row, vertex, face)
                    - sign * flow(target_curves, image_tet, row, image[vertex], image[face])
                    for row in (0, 2)
                )
                edges[beginning].append((end, delta))
                edges[end].append((beginning, tuple(-d for d in delta)))

    potential = {}
    for vertex in edges:
        if vertex in potential:
            continue
        potential[vertex] = (0, 0)
        stack = [vertex]
        while stack:
            current = stack.pop()
            for neighbor, delta in edges[current]:
                value = tuple(a + b for a, b in zip(potential[current], delta))
                if neighbor in potential:
                    if potential[neighbor] != value:
                        return False
                else:
                    potential[neighbor] = value
                    stack.append(neighbor)
    return True


def require_marked_map(source, target, expected_sign):
    source_rows, target_rows = snapshot(source), snapshot(target)
    source_complex = t3.Mcomplex(source_rows[0])
    target_complex = t3.Mcomplex(target_rows[0])
    accepted = [
        sign
        for mapping in source_complex.isomorphisms_to(
            target_complex, orientation_preserving=True
        )
        for sign in (-1, 1)
        if cusp_periods_vanish(source_rows, target_rows, mapping, sign)
    ]
    assert accepted == [expected_sign], (accepted, expected_sign)


def check_edge_cycle(gluings, tet, edge):
    first, second = EDGE_VERTICES[edge]
    face = next(f for f in VERTICES if f not in (first, second))
    starting_state = (tet, first, second, face)
    visited = set()
    for _ in range(3):
        visited.add(tet)
        neighbors, permutations = gluings[tet]
        permutation = permutations[face]
        tet, first, second, back = (
            neighbors[face],
            permutation[first],
            permutation[second],
            permutation[face],
        )
        face = next(f for f in VERTICES if f not in (first, second, back))
    assert len(visited) == 3 and (tet, first, second, face) == starting_state


def face_records(gluings, labels):
    """Collect the six boundary faces and verify the internal patch gluings."""
    boundary = {}
    old_split = len(labels) == 2
    for tet, vertices in labels.items():
        neighbors, permutations = gluings[tet]
        for face, apex in enumerate(vertices):
            neighbor, permutation = neighbors[face], permutations[face]
            shared = [v for v in VERTICES if v != face]
            if (old_split and apex < 2) or (not old_split and apex >= 2):
                assert neighbor in labels
                assert all(labels[neighbor][permutation[v]] == vertices[v] for v in shared)
            else:
                key = tuple(sorted(vertices[v] for v in shared))
                assert key not in boundary
                boundary[key] = (tet, face, neighbor, permutation)
    assert len(boundary) == 6
    return boundary


def verify_extra_boundary(before, after, exterior_map):
    """Match the one boundary face pair in rebased Y at step 1."""
    old_labels = {0: (0, 2, 3, 4), 1: (1, 2, 4, 3)}
    new_labels = {0: (1, 0, 4, 3), 1: (1, 0, 3, 2), 2: (1, 0, 2, 4)}
    old_faces = face_records(before[0], old_labels)
    new_faces = face_records(after[0], new_labels)
    assert old_faces.keys() == new_faces.keys()
    pairs = {}
    for face_key, (old_tet, old_face, neighbor, old_glue) in old_faces.items():
        new_tet, new_face, new_neighbor, new_glue = new_faces[face_key]
        for label in face_key:
            old_vertex = old_labels[old_tet].index(label)
            new_vertex = new_labels[new_tet].index(label)
            old_image, new_image = old_glue[old_vertex], new_glue[new_vertex]
            if neighbor in old_labels:
                old_label = old_labels[neighbor][old_image]
                assert new_labels[new_neighbor][new_image] == old_label
                pairs.setdefault(face_key, []).append(old_label)
            else:
                image_neighbor, vertex_map = exterior_map[neighbor]
                assert new_neighbor == image_neighbor
                assert new_image == vertex_map[old_image]
            for row in VERTICES:
                assert flow(before[2], old_tet, row, old_vertex, old_face) == flow(
                    after[2], new_tet, row, new_vertex, new_face
                )
    assert pairs == {(0, 2, 4): [1, 4, 3], (1, 3, 4): [0, 4, 2]}


def outside_markings_agree(before, after, exterior_map):
    for tet, (target_tet, permutation) in exterior_map.items():
        for vertex in VERTICES:
            target_vertex = permutation[vertex]
            if before[1][tet][vertex] != after[1][target_tet][target_vertex]:
                return False
            for face in VERTICES:
                for row in VERTICES:
                    if flow(before[2], tet, row, vertex, face) != flow(
                        after[2], target_tet, row, target_vertex, permutation[face]
                    ):
                        return False
    return True


def replay_move(triangulation, move, tet, index, location):
    before = snapshot(triangulation)
    python_state = t3.Mcomplex(before[0])
    old_tets = {cell: i for i, cell in enumerate(python_state.Tetrahedra)}
    cell = python_state[tet]
    if move == "23":
        face = FACES[index]
        neighbor = cell.Neighbor[face]
        assert neighbor is not cell
        support = {cell, neighbor}
        internal_sides = 2
    else:
        assert move == "32"
        edge = cell.Class[EDGE_MASKS[index]]
        assert edge.valence() == 3 and edge.distinct()
        support = {corner.Tetrahedron for corner in edge.Corners}
        assert len(support) == 3
        check_edge_cycle(before[0], tet, index)
        internal_sides = 6
    glued_inside = sum(cell.Neighbor[f] in support for cell in support for f in FACES)
    exceptional = location == EXCEPTION
    assert glued_inside == internal_sides + 2 * exceptional, location

    if move == "23":
        assert python_state.two_to_three(face, cell, must_succeed=True)
        assert triangulation._two_to_three(tet, index) == 0
    else:
        assert python_state.three_to_two(edge, must_succeed=True)
        assert triangulation._three_to_two(tet, index) == 0
    python_state.rebuild()
    after = snapshot(triangulation)
    kernel_state = t3.Mcomplex(after[0])

    exterior = set(old_tets) - support
    assert set(old_tets).intersection(python_state.Tetrahedra) == exterior
    matching = []
    for mapping in python_state.isomorphisms_to(kernel_state, orientation_preserving=True):
        exterior_map = {
            old_tets[cell]: (mapping[cell.Index][0].Index, mapping[cell.Index][1].tuple())
            for cell in exterior
        }
        if outside_markings_agree(before, after, exterior_map):
            matching.append(exterior_map)
    assert matching, location
    if exceptional:
        assert len(matching) == 1
        verify_extra_boundary(before, after, matching[0])


def regenerate_raw_inputs(producer):
    parent = BRANCH.parent
    for filename, digest in producer["inputs"].items():
        assert sha256((parent / filename).read_bytes()).hexdigest() == digest

    available = tuple(producer["inputs"])
    joint = next(name for name in available if name.endswith("joint_pd.json"))
    recipient = next(name for name in available if name.endswith("gap_1_75_pd.json"))
    seed_file = next(name for name in available if name.endswith("seed_1.json"))
    raw = {}
    for leg, filename in (("primary_joint", joint), ("recipient", recipient)):
        snappy.set_rand_seed(75)
        raw[leg] = snappy.Link(read(parent / filename)["pd"]).exterior()

    (row,) = [item for item in read(parent / seed_file)["friends"] if item["index"] == 75]
    archived = snappy.Manifold(row["Y_isosig"])
    raw["rebased_Y"] = archived.copy()
    raw["rebased_Y"].set_peripheral_curves([[(1, 0), (0, 1)], [(1, 0), (-3, 1)]])
    snappy.set_rand_seed(75)
    archived.dehn_fill((0, 1), 0)
    raw["Y_seed_zero_fill"] = snappy.Manifold(archived.filled_triangulation())
    raw["Y_seed_zero_fill"].set_peripheral_curves([[(0, 1), (-1, 0)]])
    for leg, triangulation in raw.items():
        check_literal_chart(triangulation, producer["charts"][leg]["raw"])


def main():
    assert {
        package: version(package)
        for package in ("snappy", "spherogram", "snappy_manifolds")
    } == {"snappy": "3.1.1", "spherogram": "2.4.1", "snappy_manifolds": "1.4"}
    for path, digest in (
        (PATHS, "6c7d4e876236092c27be752d637ed6a68cbf489615005cf6c8ab790d863afeaf"),
        (PRODUCER, "54e0189c9b7dba226657e6e1546a2de1007e80c28d54914857d3349c86a3d909"),
    ):
        assert sha256(path.read_bytes()).hexdigest() == digest, path
    producer = read(PRODUCER)
    assert producer["rng_seed"] == 75
    regenerate_raw_inputs(producer)
    transcript = read(PATHS)
    assert transcript["format"] == "marked-pachner-paths-v1"
    assert transcript["legs"].keys() == EXPECTED_PATHS.keys()
    ends = {}
    for name, path in transcript["legs"].items():
        state = snappy.Triangulation(path["start"], remove_finite_vertices=False)
        assert state.triangulation_isosig() == path["start"]
        chart = producer["charts"][name]
        require_marked_map(state, literal_chart(chart["raw"]), +1)
        initial = peak = state.num_tetrahedra()
        counts = Counter()
        for step, (kind, tet, index, token) in enumerate(path["steps"], start=1):
            replay_move(state, kind, tet, index, (name, step))
            observed = state.triangulation_isosig(ignore_orientation=False)
            assert observed == token, (name, step, observed, token)
            if (name, step) == ("primary_joint", 50):
                assert state.num_tetrahedra() == 26 and observed == PREFIX
            peak = max(peak, state.num_tetrahedra())
            counts[kind] += 1
        assert state.triangulation_isosig(ignore_orientation=False) == path["end"]
        result = (initial, state.num_tetrahedra(), peak, counts["23"], counts["32"])
        assert result == EXPECTED_PATHS[name], (name, result)
        require_marked_map(state, literal_chart(chart["terminal"]), +1)
        ends[name] = state
        print(f"{name}: {sum(counts.values())} local moves and both chart comparisons passed")

    require_marked_map(ends["primary_joint"], ends["rebased_Y"], +1)
    require_marked_map(ends["recipient"], ends["Y_seed_zero_fill"], -1)
    print("182 steps passed, including the rebased Y boundary pairing")
    print("Unique marked endpoint matches: joint (+I, +I), recipient to Y fill (-I)")


if __name__ == "__main__":
    main()
