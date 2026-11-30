"""Compare two stored ribbon diagrams with the seed and friend sides of each marked drilling.

Run this script with python -B in the SnapPy 3.1.1 environment. The only output
is JSON on stdout. Matrices act on columns of meridian/longitude coefficients.
"""
from collections import Counter
from hashlib import sha256
from importlib.metadata import version
import json
from pathlib import Path
import sys

import snappy


ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / "numerics/claude/esd_friends"
TESTS = DATA / "bands/tests_all.json"
PILOT = DATA / "out/pilot/pilot_records_and_results.json"
sys.path.insert(0, str(DATA / "bands"))
from bands import verify_certificate


def peripheral_maps(link, target):
    maps = link.exterior().is_isometric_to(target, return_isometries=True)
    counts = Counter()
    for iso in maps:
        assert list(iso.cusp_images()) == [0]
        mat, = iso.cusp_maps()
        entries = tuple(int(mat[i, j]) for i in range(2) for j in range(2))
        counts[entries] += 1
    return [
        {"matrix": [[a, b], [c, d]], "count": count, "det": a*d - b*c}
        for (a, b, c, d), count in sorted(counts.items())
    ]


def refill(two_cusp, cusp, slope):
    model = two_cusp.copy()
    model.dehn_fill(slope, cusp)
    return snappy.Manifold(model.filled_triangulation())


def check(name, index, tests, pilot):
    cert = tests["v1.json"][name]["certificate"]
    assert len(cert["steps"]) == 1 and cert["steps"][0]["diagram_pd"] == cert["original_pd"]
    replay = verify_certificate(cert)
    assert replay["both"] and replay["final_components"] == 2

    row = next(r for r in pilot["friends"][name + "_L5.0"]["friend_records"] if r["index"] == index)
    two_cusp = snappy.Manifold(row["Y_isosig"])
    assert two_cusp.num_cusps() == 2 and all(s == (0, 0) for s in two_cusp.cusp_info("filling"))
    seed = refill(two_cusp, 1, (1, 0))
    band_link = snappy.Link(cert["original_pd"])
    direct = peripheral_maps(band_link, seed)
    mirror = peripheral_maps(band_link.mirror(), seed)
    identity = [[1, 0], [0, 1]]
    assert any(m["matrix"] == identity for m in direct)
    assert mirror and all(m["det"] == -1 for m in mirror)

    friend = refill(two_cusp, 0, (0, 1))
    a, = row["S3_slopes"]
    dual_longitude = row["m_longitude"]
    assert row["k"] == [a - dual_longitude[0]] and dual_longitude[1] == 1
    friend.set_peripheral_curves([[(a, 1), (-1, 0)]])
    friend_pd = pilot["pipeline"][name][str(index)]["pd"]
    friend_maps = peripheral_maps(snappy.Link(friend_pd), friend)
    assert any(m["matrix"] in (identity, [[-1, 0], [0, -1]]) for m in friend_maps)
    return {
        "seed": name, "pilot_index": index, "ribbon_certificate_tag": cert["tag"],
        "one_band_movie_rebuilt_and_both_unlink_tests_passed": replay["both"],
        "marked_two_cusp_isosig": row["Y_isosig"],
        "seed_refill_on_cusp_1": [1, 0], "friend_refill_on_cusp_0": [0, 1],
        "certificate_PD_to_seed": direct, "mirrored_certificate_PD_to_seed": mirror,
        "use_mirror": False, "friend_PD_to_rebased_friend": friend_maps,
        "friend_meridian_on_cusp_1": [a, 1], "friend_longitude_on_cusp_1": [-1, 0],
        "dual_longitude_on_cusp_1": dual_longitude, "dual_framing": row["k"][0],
    }


def main():
    snappy.SnapPy.set_rand_seed(1130)
    tests, pilot = (json.loads(p.read_bytes()) for p in (TESTS, PILOT))
    result = {
        "date": "2026-11-30", "prepared_for": "Edward Baker",
        "assistance": "OpenAI Codex; serving variant and effort unavailable",
        "software": {p: version(p) for p in ("snappy", "spherogram")},
        "input_sha256": {str(p.relative_to(ROOT)): sha256(p.read_bytes()).hexdigest()
                         for p in (TESTS, PILOT)},
        "scope": "Ordinary-precision SnapPy peripheral isometries and a replay of each one-band certificate.",
        "maps": [check(n, i, tests, pilot) for n, i in (("10_87", 862), ("10_35", 1159))],
        "remaining": [
            "The pilot stores the ordered decorated drilled exterior and the filling slopes. Its driver permits randomization and does not save the original named seed triangulation.",
            "The common double filling identifies the two zero surgeries. The cusp matrices record endpoint actions. For 10_35 two isometries have the identity matrix, so choosing that matrix alone does not select one.",
            "An explicit geometric transport from the disk movie to the common filling and onward to the friend trace, carrying a framed attaching curve through the chosen identification, is still needed for a replayable four-dimensional handle comparison."
        ],
    }
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
