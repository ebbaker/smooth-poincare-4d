"""Regenerate and check the two MDW-E02 terminal marked simplex maps."""
import hashlib
from importlib.metadata import version
import json
from pathlib import Path
import sys

import snappy


PARENT = Path(__file__).resolve().parents[3]
CENSUS = PARENT / "numerics/codex/census"
ARCHIVES = {
    "seed": CENSUS / "seed_1.json",
    "joint": PARENT / "02_standard_sphere_recognition/numerics/codex/row1_75/joint_pd.json",
    "recipient": CENSUS / "gap_1_75_pd.json",
    "redraw": PARENT / "01_obstruction_search/numerics/codex/obs_e05_75/projection.json",
}
VERSIONS = {"snappy": "3.1.1", "spherogram": "2.4.1", "snappy_manifolds": "1.4"}
I = [[1, 0], [0, 1]]
NEG_I = [[-1, 0], [0, -1]]


def digest(data):
    return hashlib.sha256(data).hexdigest()


def stable_digest(obj):
    return digest(json.dumps(obj, separators=(",", ":")).encode())


def exterior(pd):
    snappy.set_rand_seed(75)
    return snappy.Link(pd).exterior(with_hyperbolic_structure=False)


def signature(triangulation):
    return triangulation.triangulation_isosig(ignore_orientation=False)


def terminal(triangulation):
    snappy.set_rand_seed(75)
    working = triangulation.with_hyperbolic_structure()
    working.canonize()
    return snappy.Triangulation(signature(working))


def cusp_action(source, target):
    iso, = source.isomorphisms_to(target)
    matrices = [
        [[int(mat[row, col]) for col in range(2)] for row in range(2)]
        for mat in iso.cusp_maps()
    ]
    return iso.cusp_images(), matrices


def check_identity(source, target, sign):
    faces = source._get_tetrahedra_gluing_data()
    source_vertices, source_curves = source._get_cusp_indices_and_peripheral_curve_data()
    target_vertices, target_curves = target._get_cusp_indices_and_peripheral_curve_data()
    assert faces == target._get_tetrahedra_gluing_data()
    assert source_vertices == target_vertices
    assert source_curves == [[sign * x for x in row] for row in target_curves]
    assert target_curves == [[sign * x for x in row] for row in source_curves]
    images = list(range(source.num_cusps()))
    assert target.num_cusps() == len(images)
    expected = [I if sign == 1 else NEG_I for _ in images]
    assert cusp_action(source, target) == cusp_action(target, source) == (images, expected)
    return {
        "source_chart": signature(source),
        "target_chart": signature(target),
        "map_and_inverse": "identity on tetrahedron and vertex labels",
        "tetrahedra": len(faces),
        "faces_checked": 4 * len(faces),
        "peripheral_rows_checked": len(source_curves),
        "face_array_sha256": stable_digest(faces),
        "cusp_vertex_array_sha256": stable_digest(source_vertices),
        "source_peripheral_array_sha256": stable_digest(source_curves),
        "target_peripheral_array_sha256": stable_digest(target_curves),
        "cusp_images": images,
        "cusp_matrices": expected,
        "determinants": [1 for _ in images],
    }


def integer_basis_image(basis, vector):
    return [sum(coefficient * basis[i][j] for i, coefficient in enumerate(vector))
            for j in range(2)]


def main():
    versions = {pkg: version(pkg) for pkg in VERSIONS}
    assert versions == VERSIONS
    contents = {name: path.read_bytes() for name, path in ARCHIVES.items()}
    data = {name: json.loads(content) for name, content in contents.items()}
    row, = [record for record in data["seed"]["friends"] if record["index"] == 75]
    assert row["m_longitude"] == [-3, 1] and row["k"] == [3]
    assert all(data[name]["index"] == 75 for name in ("recipient", "redraw"))
    assert row["X_isosig"] == data["redraw"]["X_isosig"]
    assert data["redraw"]["held_file_sha256"] == digest(contents["recipient"])

    joint = exterior(data["joint"]["pd"])
    y = snappy.Triangulation(row["Y_isosig"])
    joint_cusp1_in_y = [[1, 0], [-3, 1]]
    y.set_peripheral_curves([I, joint_cusp1_in_y])
    assert joint.num_cusps() == y.num_cusps() == 2
    assert not joint.isomorphisms_to(y)
    joint_map = check_identity(terminal(joint), terminal(y), 1)

    refill = joint.copy()
    refill.dehn_fill((0, 1), 0)
    snappy.set_rand_seed(75)
    refill = refill.filled_triangulation()
    assert refill.num_cusps() == 1 and refill.cusp_info("complete?") == [True]
    positive_basis = [[3, 1], [-1, 0]]
    refill.set_peripheral_curves([positive_basis])
    recipient = exterior(data["recipient"]["pd"])
    assert not recipient.isomorphisms_to(refill)
    recipient_chart = terminal(recipient)
    refill_chart = terminal(refill)
    recipient_map = check_identity(recipient_chart, refill_chart, -1)

    basis_in_y = [integer_basis_image(joint_cusp1_in_y, col) for col in positive_basis]
    assert basis_in_y == [[0, 1], [-1, 0]]
    forward = [integer_basis_image(positive_basis, col) for col in NEG_I]
    assert forward == [[-3, -1], [1, 0]]
    assert integer_basis_image(forward, [0, 1]) == [1, 0]
    assert integer_basis_image(forward, [-1, 0]) == [3, 1]

    redraw_chart = terminal(exterior(data["redraw"]["pd"]))
    redraw_map = check_identity(redraw_chart, refill_chart, 1)
    redraw_to_recipient = check_identity(redraw_chart, recipient_chart, -1)
    assert data["recipient"]["pd_to_friend_map"] == NEG_I
    assert data["redraw"]["pd_to_friend_map"] == I
    assert data["redraw"]["new_to_original_peripheral"] == [NEG_I]

    return {
        "checkout": "63512a30ce677b86941a2eee5d5ac670618195cf",
        "python": sys.version.split()[0],
        "versions": versions,
        "snappy_random_seed": 75,
        "files": {name: digest(content) for name, content in contents.items()},
        "normalized_pd": {
            name: stable_digest(data[name]["pd"]) for name in ("joint", "recipient", "redraw")
        },
        "archived_extraction_X_signatures": {
            name: data[name]["X_isosig"] for name in ("recipient", "redraw")
        },
        "raw_oriented_signatures": {
            "joint": signature(joint), "Y_rebased": signature(y),
            "recipient": signature(recipient), "joint_K0_rebased": signature(refill),
        },
        "joint_to_Y": joint_map,
        "recipient_to_joint_K0": recipient_map,
        "redraw_to_joint_K0": redraw_map,
        "redraw_to_recipient": redraw_to_recipient,
        "partial_fill_cusp_0": [0, 1],
        "rebase_in_joint_coordinates": positive_basis,
        "rebase_in_Y_coordinates": basis_in_y,
        "recipient_meridian_and_longitude_in_joint_coordinates": forward,
        "recipient_meridian_and_longitude_in_Y_coordinates": [
            integer_basis_image(joint_cusp1_in_y, col) for col in forward
        ],
        "inverse_images_of_joint_surviving_meridian_and_positive_3_push_off": [
            [0, 1], [-1, 0]
        ],
    }


if __name__ == "__main__":
    print(json.dumps(main(), indent=2))
