"""Regenerate or verify the two prescribed row-1 #75 terminal maps."""

import argparse
from collections import defaultdict
from hashlib import sha256
from importlib.metadata import version
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent
CASE = HERE.parents[2]
CENSUS = CASE / "numerics/codex/census"
JOINT = CASE / "02_standard_sphere_recognition/numerics/codex/row1_75/joint_pd.json"
SEED = CENSUS / "seed_1.json"
RECIPIENT = CENSUS / "gap_1_75_pd.json"
BASELINE = "63512a30ce677b86941a2eee5d5ac670618195cf"
RNG_SEED = 75
CORNERS = range(4)
IDENTITY = [[1, 0], [0, 1]]
NEGATIVE_IDENTITY = [[-1, 0], [0, -1]]


def read(path):
    return json.loads(path.read_text())


def parity(perm):
    return sum(a > b for i, a in enumerate(perm) for b in perm[i + 1:]) % 2


def chart(manifold):
    cusp, curves = manifold._get_cusp_indices_and_peripheral_curve_data()
    gluings = manifold._get_tetrahedra_gluing_data()
    assert manifold.is_orientable() and not manifold.has_finite_vertices()
    return {
        "signature": manifold.triangulation_isosig(),
        "gluings": gluings,
        "cusp": cusp,
        "curves": curves,
    }


def pull_cusp_map(source, target, mapping):
    """Check tetrahedron orientation, every face gluing, and ideal cusp labels."""
    count = len(source["gluings"])
    assert len(target["gluings"]) == len(mapping) == count
    assert sorted(t for t, _ in mapping) == list(range(count))
    cusp_labels = {}
    for t, (u, p) in enumerate(mapping):
        assert sorted(p) == list(CORNERS) and parity(p) == 0
        src_faces, src_maps = source["gluings"][t]
        dst_faces, dst_maps = target["gluings"][u]
        for f in CORNERS:
            adjacent, q = mapping[src_faces[f]]
            assert adjacent == dst_faces[p[f]]
            sf, df = src_maps[f], dst_maps[p[f]]
            assert [q[sf[v]] for v in CORNERS] == [df[p[v]] for v in CORNERS]
            a, b = source["cusp"][t][f], target["cusp"][u][p[f]]
            assert cusp_labels.setdefault(a, b) == b
    assert sorted(cusp_labels) == sorted(cusp_labels.values())
    return [cusp_labels[c] for c in sorted(cusp_labels)]


def reverse_map(mapping):
    result = [None for _ in mapping]
    for t, (u, p) in enumerate(mapping):
        result[u] = [t, [p.index(v) for v in CORNERS]]
    return result


def cusp_vertex_classes(chart_data):
    """Identify corners of the triangles obtained by truncating each tetrahedron."""
    parent = {(t, v, w): (t, v, w)
              for t in range(len(chart_data["gluings"]))
              for v in CORNERS for w in CORNERS if v != w}

    def root(corner):
        while parent[corner] != corner:
            parent[corner] = parent[parent[corner]]
            corner = parent[corner]
        return corner

    for t, (neighbors, maps) in enumerate(chart_data["gluings"]):
        for f, (u, p) in enumerate(zip(neighbors, maps)):
            assert parity(p) == 1
            for v in CORNERS:
                for w in CORNERS:
                    if v != w and f not in (v, w):
                        parent[root((t, v, w))] = root((u, p[v], p[w]))
    return {corner: root(corner) for corner in parent}


def curve_weight(curves, tet, vertex, face, generator):
    # Signed flow across face on the right-handed sheet, per kernel_structures.py.
    left_row = curves[4 * tet + 2 * generator + 1]
    assert left_row[4 * vertex + face] == 0
    return curves[4 * tet + 2 * generator][4 * vertex + face]


def check_curve_data(chart_data):
    """Check signed flow conservation on triangles and across glued sides."""
    cusp_labels = chart_data["cusp"]
    curves = chart_data["curves"]
    for t, (neighbors, maps) in enumerate(chart_data["gluings"]):
        for v in CORNERS:
            for gen in (0, 1):
                assert curve_weight(curves, t, v, v, gen) == 0
                assert sum(curve_weight(curves, t, v, f, gen) for f in CORNERS) == 0
                for f, (u, p) in enumerate(zip(neighbors, maps)):
                    if f != v:
                        assert cusp_labels[t][v] == cusp_labels[u][p[v]]
                        assert curve_weight(curves, t, v, f, gen) == -curve_weight(
                            curves, u, p[v], p[f], gen
                        )


def check_curves(source, target, mapping, matrices):
    """Check integral homology on each cusp by zero periods of all differences."""
    cusp_map = pull_cusp_map(source, target, mapping)
    roots = cusp_vertex_classes(source)
    potentials = []
    for cusp in range(len(cusp_map)):
        for gen in (0, 1):
            edges = defaultdict(list)
            for t, (u, p) in enumerate(mapping):
                for v, label in enumerate(source["cusp"][t]):
                    if label != cusp:
                        continue
                    corners = [w for w in CORNERS if w != v]
                    if v % 2:
                        corners.reverse()
                    for i, f in enumerate(corners):
                        w1, w2 = corners[(i + 1) % 3], corners[(i + 2) % 3]
                        a, b = roots[t, v, w1], roots[t, v, w2]
                        src = curve_weight(source["curves"], t, v, f, gen)
                        dst = sum(matrices[cusp][k][gen] *
                                  curve_weight(target["curves"], u, p[v], p[f], k)
                                  for k in (0, 1))
                        edges[a].append((b, src - dst))
                        edges[b].append((a, dst - src))
            weights = {min(edges): 0}
            queue = list(weights)
            for a in queue:
                for b, difference in edges[a]:
                    expected = weights[a] + difference
                    if b in weights:
                        assert weights[b] == expected, (cusp, gen, a, b)
                    else:
                        weights[b] = expected
                        queue.append(b)
            assert set(weights) == set(edges)
            potentials.append([[*corner, weight] for corner, weight in sorted(weights.items())])
    return potentials


def verify(receipt):
    assert receipt["baseline"] == BASELINE and receipt["rng_seed"] == RNG_SEED
    for path in (SEED, JOINT, RECIPIENT):
        key = str(path.relative_to(CASE))
        assert sha256(path.read_bytes()).hexdigest() == receipt["inputs"][key]
    expected = {
        "primary_joint_to_rebased_Y": [IDENTITY, IDENTITY],
        "recipient_to_Y_seed_zero_fill": [NEGATIVE_IDENTITY],
        "recipient_to_primary_joint_seed_zero_fill": [NEGATIVE_IDENTITY],
    }
    assert set(receipt["maps"]) == set(expected)
    for pair in receipt["charts"].values():
        for chart_data in pair.values():
            check_curve_data(chart_data)
    for key, matrices in expected.items():
        pair = receipt["maps"][key]
        a = receipt["charts"][pair["source"]]["terminal"]
        b = receipt["charts"][pair["target"]]["terminal"]
        assert pair["cusp_matrices"] == matrices
        assert reverse_map(pair["forward"]) == pair["inverse"]
        assert pull_cusp_map(a, b, pair["forward"]) == list(range(len(matrices)))
        assert check_curves(a, b, pair["forward"], matrices) == pair["forward_potentials"]
        assert check_curves(b, a, pair["inverse"], matrices) == pair["inverse_potentials"]


def comparison(source_name, target_name, terminal, matrices, mcomplex):
    source = terminal[source_name]
    target = terminal[target_name]
    left = mcomplex(source._get_tetrahedra_gluing_data())
    right = mcomplex(target._get_tetrahedra_gluing_data())
    a, b = chart(source), chart(target)
    forward, = left.isomorphisms_to(right, orientation_preserving=True)
    inverse, = right.isomorphisms_to(left, orientation_preserving=True)
    first, = source.isomorphisms_to(target)
    back, = target.isomorphisms_to(source)
    cusp_order = list(range(len(matrices)))
    for iso in (first, back):
        assert iso.cusp_images() == cusp_order and iso.extends_to_link()
        assert [list(map(list, mat)) for mat in iso.cusp_maps()] == matrices
    f = [[forward[i][0].Index, list(forward[i][1])] for i in range(len(left))]
    g = [[inverse[i][0].Index, list(inverse[i][1])] for i in range(len(right))]
    return {
        "source": source_name,
        "target": target_name,
        "cusp_matrices": matrices,
        "forward": f,
        "inverse": g,
        "forward_potentials": check_curves(a, b, f, matrices),
        "inverse_potentials": check_curves(b, a, g, matrices),
    }


def regenerate():
    import snappy
    from snappy.snap.t3mlite import Mcomplex

    packages = {p: version(p) for p in ("snappy", "snappy_manifolds", "spherogram")}
    assert packages == {"snappy": "3.1.1", "snappy_manifolds": "1.4", "spherogram": "2.4.1"}
    row, = [entry for entry in read(SEED)["friends"] if entry["index"] == 75]

    def pd_exterior(pd_path):
        snappy.set_rand_seed(RNG_SEED)
        return snappy.Link(read(pd_path)["pd"]).exterior()

    def partial_fill(manifold, meridian):
        snappy.set_rand_seed(RNG_SEED)
        partial = manifold.copy()
        partial.dehn_fill((0, 1), 0)
        filled = snappy.Manifold(partial.filled_triangulation())
        assert filled.num_cusps() == 1 and filled.cusp_info(0).is_complete
        filled.set_peripheral_curves([[meridian, (-1, 0)]])
        return filled

    primary_joint = pd_exterior(JOINT)
    recipient = pd_exterior(RECIPIENT)
    decorated = snappy.Manifold(row["Y_isosig"])
    rebased = decorated.copy()
    rebased.set_peripheral_curves([[(1, 0), (0, 1)], [(1, 0), (-3, 1)]])
    legs = {
        "primary_joint": primary_joint,
        "rebased_Y": rebased,
        "recipient": recipient,
        "Y_seed_zero_fill": partial_fill(decorated, (0, 1)),
        "primary_joint_seed_zero_fill": partial_fill(primary_joint, (3, 1)),
    }
    terminal = {}
    charts = {}
    for key, raw in legs.items():
        snappy.set_rand_seed(RNG_SEED)
        endpoint = raw.copy()
        endpoint.canonize()
        terminal[key] = endpoint
        charts[key] = {"raw": chart(raw), "terminal": chart(endpoint)}

    maps = {}
    for source_name, target_name, matrices in (
        ("primary_joint", "rebased_Y", [IDENTITY, IDENTITY]),
        ("recipient", "Y_seed_zero_fill", [NEGATIVE_IDENTITY]),
        ("recipient", "primary_joint_seed_zero_fill", [NEGATIVE_IDENTITY]),
    ):
        key = source_name + "_to_" + target_name
        maps[key] = comparison(source_name, target_name, terminal, matrices, Mcomplex)

    return {
        "baseline": BASELINE, "rng_seed": RNG_SEED, "packages": packages,
        "inputs": {str(p.relative_to(CASE)): sha256(p.read_bytes()).hexdigest()
                   for p in (SEED, JOINT, RECIPIENT)},
        "charts": charts, "maps": maps,
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--regenerate", action="store_true", help="produce a fresh receipt")
    args = parser.parse_args()
    if args.regenerate:
        result = json.loads(json.dumps(regenerate()))
        verify(result)
        print(json.dumps(result, separators=(",", ":")))
    else:
        verify(read(HERE / "receipt.json"))
        print("Checked three terminal face maps and inverses, cusp order, and all peripheral generators.")
