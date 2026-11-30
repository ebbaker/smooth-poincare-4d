"""Reconstruct the directed, signed transfers F -> K -> b (SnapPy 3.1.1).

Run with python -B. Writes a compact JSON receipt to stdout on success.
The independently chosen triangulation is seeded via --seed.
"""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import sys

import snappy

PARENT = Path(__file__).resolve().parents[3]
MARKINGS = PARENT / "numerics/codex/friend_markings"
ARCHIVE = PARENT / "numerics/claude/esd_friends"
sys.path.insert(0, str(MARKINGS))
from replay import fill, rbg_cores, replay_lift, signed_knot_maps


def reverse_data(link, friend_slope):
    """On cusp 0 use the seed's meridian and longitude in that order."""
    exterior = fill(link, friend_slope, 1)
    group = exterior.fundamental_group()
    generator, = group.generators()
    assert group.relators() == []
    words = list(group.peripheral_curves()[0])
    mu, lam = [w.count(generator) - w.count(generator.upper()) for w in words]
    assert abs(lam) == 1
    # In the friend's S³ the meridian of the reverse lift is the old longitude.
    # Complete (0,1) to an oriented peripheral basis by (-1,0).
    # Its Seifert longitude (-1,mu/lam) is null in the solid torus exterior.
    q = mu // lam
    assert -mu + q * lam == 0
    sphere = link.copy()
    sphere.dehn_fill((0, 1), 0)
    sphere.dehn_fill(friend_slope, 1)
    assert sphere.fundamental_group().num_generators() == 0
    return dict(group_generators=[generator], relators=[], old_peripheral_words=words,
                abelian_exponents=[mu, lam], friend_s3_group_generators=[],
                reverse_meridian=[0, 1], reverse_seifert_longitude=[-1, q],
                reverse_surgery_slope=[-1, 0], reverse_framing=-q)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--seed", type=int, default=3711)
    args = parser.parse_args()
    snappy.set_rand_seed(args.seed)
    sys.setrecursionlimit(max(sys.getrecursionlimit(), 20000))
    seed_path = MARKINGS / "hexagon/K_17nh_0010647_PD.txt"
    records_path = ARCHIVE / "out/friends_17nh10647_L5.0.json"
    pds_path = ARCHIVE / "out/pipeline_17nh10647.json"
    band_path = ARCHIVE / "bands/runs_all.json"
    pd_by_index = json.loads(pds_path.read_text())
    pd_by_index["1127"] = json.loads(band_path.read_text())["diagram_17nh10647_1127.json"]["1127"]
    old = {r["index"]: r for r in json.loads(records_path.read_text()) if r.get("status") == "FRIEND"}
    seed_exterior = snappy.Link(json.loads(seed_path.read_text())).exterior()
    blue, green = rbg_cores("xcdhlXqLTCvumPWsoAikRHbnEDfJg")
    anchored = dict(blue=signed_knot_maps(seed_exterior, blue),
                    green=signed_knot_maps(snappy.Link(pd_by_index["48"]["pd"]).exterior(), green))
    for attempt in range(60):
        seed_exterior.randomize()
        zero = seed_exterior.copy()
        zero.dehn_fill((0, 1))
        if zero.solution_type() == "all tetrahedra positively oriented":
            try:
                spectrum = zero.length_spectrum(5.0, grouped=False, include_words=True)
                break
            except RuntimeError:
                pass
    else:
        raise ValueError("No length spectrum available for the signed seed")
    rows = {}
    for index in (12, 13, 20, 48, 1019, 1127):
        supplied = pd_by_index[str(index)]["pd"]
        checked = replay_lift(seed_exterior, supplied, old[index], spectrum, zero)
        fresh_link = snappy.Manifold(checked["new_link_isosig"])
        fresh = reverse_data(fresh_link, tuple(checked["friend_meridian"]))
        archived = reverse_data(snappy.Manifold(old[index]["Y_isosig"]), (old[index]["S3_slopes"][0], 1))
        assert fresh["reverse_framing"] == archived["reverse_framing"] == checked["framing"]
        rows[index] = dict(fresh_forward=checked, fresh_reverse=fresh, archived_reverse=archived)
    sources = [seed_path, records_path, pds_path, band_path, MARKINGS / "replay.py"]
    print(json.dumps(dict(snappy=snappy.__version__, random_seed=args.seed,
                          signed_anchors=anchored, seed_triangulation=seed_exterior.triangulation_isosig(),
                          spectrum_count=len(spectrum), checks=rows,
                          sha256={str(f.relative_to(PARENT)): sha256(f.read_bytes()).hexdigest() for f in sources}),
                     indent=2))


if __name__ == "__main__":
    main()
