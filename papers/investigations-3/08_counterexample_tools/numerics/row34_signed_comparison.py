"""Lead replay of the two selected row-34 markings using their common fillings."""
from hashlib import sha256
import json
from pathlib import Path

import snappy
from spherogram.links.bands.search import verify_ribbon_to_unknot


RAW = Path(__file__).resolve().parent / "03_ribbonlinks/row_34_result.json"
DIGEST = "7d7ddd741170f8b909762c1ce1e46cd80848db3b13e6b7c13240cbc484ec509d"
MERIDIAN = (1, 0)
LONGITUDE = (0, 1)


def partial(pair, slope, cusp):
    marked = pair.copy()
    marked.dehn_fill(slope, cusp)
    return snappy.Manifold(marked.filled_triangulation())


def group(manifold):
    presentation = manifold.fundamental_group()
    return [presentation.generators(), presentation.relators()]


def compare(left, right):
    # Inspect raw integer maps of combinatorial isomorphisms on the two
    # retriangulations. A signed basis on the unfilled cusp survives filling.
    c_left = left.canonical_retriangulation()
    c_right = right.canonical_retriangulation()
    maps = []
    for iso in c_left.isomorphisms_to(c_right):
        m = iso.cusp_maps()[0]
        maps.append([[int(m[i, j]) for j in range(2)] for i in range(2)])
    assert any(m in ([[1, 0], [0, 1]], [[-1, 0], [0, -1]]) for m in maps)
    return {"left_signature": c_left.triangulation_isosig(),
            "right_signature": c_right.triangulation_isosig(), "cusp_maps": maps}


def check(row, seed):
    pair = snappy.Manifold(row["Y_isosig"])
    restored = partial(pair, MERIDIAN, 1)
    lift = partial(pair, MERIDIAN, 0)
    rec = partial(pair, LONGITUDE, 0)
    (n,) = row["S3_slopes"]
    (a, b) = row["m_longitude"]
    assert b == 1 and n - a == row["k"][0]
    filling = rec.copy()
    filling.dehn_fill((n, 1))
    assert group(filling) == [[], []]
    assert group(lift) == [["a"], []]
    lift.dehn_fill((a, 1))
    assert str(lift.homology()) == "Z"
    zero = rec.copy()
    zero.dehn_fill((-1, 0))
    assert str(zero.homology()) == "Z"
    dual = partial(pair, (n, 1), 1)
    return {
        "local_index": row["index"], "seed_to_PD": compare(restored, seed),
        "recipient_to_archive": compare(rec, snappy.Manifold(row["X_isosig"])),
        "recipient_meridian": [n, 1], "recipient_longitude": [-1, 0],
        "framing": n - a, "recipient_meridional_filling_group": group(filling),
        "seed_side_lift_group": group(partial(pair, MERIDIAN, 0)),
        "other_lift_group": group(dual), "common_H1": str(zero.homology())
    }


if __name__ == "__main__":
    snappy.set_rand_seed(34)
    assert sha256(RAW.read_bytes()).hexdigest() == DIGEST
    data = json.loads(RAW.read_bytes())
    cert = data["seed"]["certificate"]
    knot = snappy.Link(cert[0])
    assert verify_ribbon_to_unknot(knot, cert)
    seed = snappy.Link(cert[0]).exterior()
    selected = [check(row, seed) for row in data["friends"] if row["index"] in (55, 84)]
    assert [row["local_index"] for row in selected] == [55, 84]
    print(json.dumps(selected, indent=1))
