"""Verify the four marked retriangulations without computing shapes or tilts."""

import json
from pathlib import Path

import snappy


HERE = Path(__file__).resolve().parent
LEGS = ("primary_joint", "rebased_Y", "recipient", "Y_seed_zero_fill")


def oriented_signature(triangulation):
    return triangulation.triangulation_isosig(
        decorated=True, ignore_orientation=False, ignore_cusp_ordering=False,
        ignore_curve_orientations=False,
    )


def restore_chart(data):
    cusp_indices = data["cusp"]
    num_cusps = 1 + max(max(row) for row in cusp_indices)
    triangulation = snappy.Triangulation("empty")
    triangulation._from_tetrahedra_gluing_data(
        data["gluings"], num_or_cusps=num_cusps, cusp_indices=cusp_indices,
        peripheral_curves=data["curves"], remove_finite_vertices=False,
    )
    return triangulation


def check_leg(name, path, charts):
    raw = restore_chart(charts["raw"])
    terminal = restore_chart(charts["terminal"])
    assert oriented_signature(terminal) == path["end"], name
    # "start" is the producer's decorated input spelling. Comparing the two
    # decoded charts canonically with orientation enabled also checks the
    # primary PD, whose shortest orientation-retaining spelling differs.
    current = snappy.Triangulation(path["start"], remove_finite_vertices=False)
    assert oriented_signature(raw) == oriented_signature(current), name
    for index, (kind, tetrahedron, site, expected) in enumerate(path["steps"], 1):
        before = current.num_tetrahedra()
        if kind == "23":
            result = current._two_to_three(tetrahedron, site)
            change = 1
        elif kind == "32":
            result = current._three_to_two(tetrahedron, site)
            change = -1
        else:
            raise ValueError(f"Unknown move {kind} on {name}, step {index}")
        assert result == 0 and current.num_tetrahedra() == before + change, (name, index)
        assert oriented_signature(current) == expected, (name, index)
    assert oriented_signature(current) == path["end"], name
    print(f"{name}: {len(path['steps'])} marked moves, terminal chart verified")


if __name__ == "__main__":
    paths = json.loads((HERE / "paths.json").read_text())
    producer = json.loads((HERE.parent / "E02_producer/receipt.json").read_text())
    assert paths["format"] == "marked-pachner-paths-v1"
    assert set(paths["legs"]) == set(LEGS)
    for leg in LEGS:
        check_leg(leg, paths["legs"][leg], producer["charts"][leg])
