"""Replay the fixed E05b fillings and integer peripheral comparisons."""
from hashlib import sha256
from importlib.metadata import version
import json
from math import gcd, lcm
from pathlib import Path
import resource
import signal
import sys
from time import monotonic

import snappy
from spherogram.links.bands.search import verify_ribbon_to_unknot
import sympy


HERE = Path(__file__).resolve().parent
ROW = HERE.parent / "03_ribbonlinks" / "row_34_result.json"
ROW5 = HERE.parent / "03_ribbonlinks" / "row_05_control.json"
ESD = HERE.parents[3] / "investigations-2" / "09_embedded_surface_disproof"
CONTROL75 = ESD / "02_standard_sphere_recognition/numerics/codex/row1_75/replay.json"
IDENTITY = [[1, 0], [0, 1]]
NEG_IDENTITY = [[-1, 0], [0, -1]]
MERIDIAN = (1, 0)
LONGITUDE = (0, 1)


def read(path):
    return json.loads(path.read_bytes())


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def as_signature(manifold):
    return manifold.triangulation_isosig(ignore_orientation=False)


def fill(source, slopes, remove=False):
    model = source.copy()
    model.dehn_fill(slopes)
    return model.filled_triangulation() if remove else model


def distinct_maps(source, target):
    maps = []
    for iso in source.isomorphisms_to(target):
        image = list(iso.cusp_images())
        matrices = [[[int(matrix[row, col]) for col in range(2)]
                     for row in range(2)] for matrix in iso.cusp_maps()]
        maps.append({
            "cusp_images": image,
            "cusp_matrices": matrices,
            "determinants": [int(sympy.Matrix(matrix).det()) for matrix in matrices],
        })
    return maps


def matching_maps(source, target, preferred):
    source_chart, target_chart = as_signature(source), as_signature(target)
    raw_same_unoriented = (
        source.triangulation_isosig(decorated=False)
        == target.triangulation_isosig(decorated=False)
    )
    left, right = snappy.Manifold(source_chart), snappy.Manifold(target_chart)
    left.canonize()
    right.canonize()
    source_terminal, target_terminal = as_signature(left), as_signature(right)
    left = snappy.Triangulation(source_terminal)
    right = snappy.Triangulation(target_terminal)
    maps = distinct_maps(left, right)
    return {
        "source_raw": source_chart,
        "target_raw": target_chart,
        "raw_bare_unoriented_signatures_agree": raw_same_unoriented,
        "method": "canonize",
        "source_terminal": source_terminal,
        "target_terminal": target_terminal,
        "maps": maps,
        "inverse_maps": distinct_maps(right, left) if maps else [],
        "has_required_map": any(record["cusp_images"] == [0]
                                and record["cusp_matrices"][0] in preferred for record in maps),
    }


def presentation(manifold, simplified):
    group = manifold.fundamental_group(simplify_presentation=simplified)
    return {
        "generators": group.generators(),
        "relators": group.relators(),
        "peripheral_words": [[group.meridian(i), group.longitude(i)]
                             for i, cusp in enumerate(manifold.cusp_info())
                             if cusp["complete?"]],
    }


def group_check(manifold):
    return {
        "signature": as_signature(manifold),
        "homology": str(manifold.homology()),
        "raw_presentation": presentation(manifold, False),
        "simplified_presentation": presentation(manifold, True),
    }


def first_homology_coordinates(record):
    """Give peripheral images up to sign in an infinite cyclic H1."""
    assert record["homology"] == "Z"
    data = record["raw_presentation"]
    generators = data["generators"]

    def row(word):
        return [word.count(g) - word.count(g.upper()) for g in generators]

    relation_rows = [row(word) for word in data["relators"]]
    basis, = sympy.Matrix(len(relation_rows), len(generators),
                          [value for rel in relation_rows for value in rel]).nullspace()
    integer = [int(lcm(*(int(x.q) for x in basis)) * x) for x in basis]
    divisor = gcd(*integer)
    integer = [x // divisor for x in integer]
    meridian_word, longitude_word = data["peripheral_words"][0]
    return {"map": dict(zip(generators, integer)),
            "peripheral_images": [sum(x*y for x, y in zip(row(word), integer))
                                  for word in (meridian_word, longitude_word)]}


def test_controls():
    old = read(ROW5)
    assert old["archived_friend"] == old["replayed_friend"]
    assert old["geodesics"] == 94
    row = old["replayed_friend"]
    assert (row["index"], row["word"], row["k"], row["m_longitude"],
            row["S3_slopes"], row["m_unknot"]) == (6, "hfiH", [1], [-1, 1], [0], True)
    prior = read(CONTROL75)
    assert prior["cusp_order"] == ["seed", "core"]
    assert prior["friend_pd_to_friend_refill"]["isomorphisms"] == [
        {"cusp_images": [0], "cusp_matrices": [NEG_IDENTITY], "extends_to_link": True}
    ]
    assert prior["seed_pd_to_seed_refill"]["isomorphisms"] == [
        {"cusp_images": [0], "cusp_matrices": [IDENTITY], "extends_to_link": True}
    ]
    assert prior["friend_meridian_in_y"] == [0, 1]
    assert prior["friend_longitude_in_y"] == [-1, 0]
    assert prior["core_longitude"] == [-3, 1]
    assert prior["lift_framing"] == 3
    return {"row5_sha256": digest(ROW5), "row5_hit": row,
            "signed_75_sha256": digest(CONTROL75), "signed_75_framing": 3,
            "signed_75_literal_recipient_to_rebased_partial": NEG_IDENTITY}


def main():
    started = monotonic()
    signal.alarm(300)
    versions = {name: version(name) for name in
                ("snappy", "snappy_manifolds", "spherogram", "sympy")}
    assert sys.version_info[:3] == (3, 10, 0)
    assert list(versions.values()) == ["3.1.1", "1.4", "2.4.1", "1.14.0"]
    controls = test_controls()
    row_hash = digest(ROW)
    assert row_hash == "7d7ddd741170f8b909762c1ce1e46cd80848db3b13e6b7c13240cbc484ec509d"
    source = read(ROW)
    row, = [row for row in source["friends"] if row["index"] == 84]
    certificate = source["seed"]["certificate"]
    link = snappy.Link(certificate[0])
    assert verify_ribbon_to_unknot(link, certificate)
    snappy.set_rand_seed(34)
    y = snappy.Manifold(row["Y_isosig"])
    assert y.num_cusps() == 2 and all(y.cusp_info("complete?"))
    restored = fill(y, [(0, 0), MERIDIAN], remove=True)
    recipient = fill(y, [LONGITUDE, (0, 0)], remove=True)
    seed_pd = link.exterior(with_hyperbolic_structure=False)
    archived_seed = snappy.Triangulation(source["seed_triangulation"])
    i_basis = [IDENTITY, NEG_IDENTITY]
    comparison = {
        "certificate_to_restored_seed": matching_maps(seed_pd, restored, i_basis),
        "archived_seed_to_restored_seed": matching_maps(archived_seed, restored, i_basis),
        "recipient_to_archived_recipient": matching_maps(
            recipient, snappy.Triangulation(row["X_isosig"]), i_basis),
    }
    joint = {
        "seed_sphere": [MERIDIAN, MERIDIAN],
        "recipient_sphere": [LONGITUDE, LONGITUDE],
        "common_zero_surgery": [LONGITUDE, MERIDIAN],
        "unused_meridian_longitude_pair": [MERIDIAN, LONGITUDE],
        "seed_side_lift": [MERIDIAN, (0, 0)],
        "recipient_side_lift": [(0, 0), LONGITUDE],
        "seed_side_longitude": [MERIDIAN, (-2, 1)],
    }
    data = {name: {"slopes": slopes, **group_check(fill(y, slopes))}
            for name, slopes in joint.items()}
    data["archived_recipient_exterior"] = group_check(snappy.Triangulation(row["X_isosig"]))
    data["recipient_exterior"] = {"slopes": [LONGITUDE, (0, 0)], **group_check(recipient)}
    data["restored_seed_exterior"] = {
        "slopes": [(0, 0), MERIDIAN], **group_check(restored)}
    for name in ("recipient_exterior", "restored_seed_exterior",
                 "seed_side_lift", "recipient_side_lift", "archived_recipient_exterior"):
        data[name]["H1_coordinates"] = first_homology_coordinates(data[name])
    result = {
        "input_sha256": row_hash, "python": sys.version, "packages": versions,
        "environment": sys.executable, "controls": controls,
        "record": row, "ribbon_certificate_pd": certificate[0],
        "ribbon_certificate_replayed": True, "oriented_y": as_signature(y),
        "comparisons": comparison, "fillings": data,
        "candidate_wall_seconds": monotonic() - started,
        "peak_rss_bytes": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
    }
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
