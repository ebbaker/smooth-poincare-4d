"""Recognize the two marked sphere fillings and both dual exteriors in Regina."""
from importlib.metadata import version
import json
import signal

import regina
import snappy

from row34_signed_comparison import RAW, DIGEST, MERIDIAN, LONGITUDE, sha256


def check(signature, fills, kind):
    m = regina.SnapPeaTriangulation(snappy.Manifold(signature)._to_string())
    assert m.countCusps() == 2
    for cusp, slope in fills.items():
        assert m.fill(*slope, cusp)
    if len(fills) == 2:
        triangulation = m.filledAll()
    else:
        triangulation = regina.Triangulation3(m.filledPartial(next(iter(fills))))
    triangulation.simplify()
    sig = triangulation.isoSig()
    rebuilt = regina.Triangulation3.fromIsoSig(sig)
    assert rebuilt.isValid() and rebuilt.isOrientable()
    ok = rebuilt.isSphere() if kind == "sphere" else rebuilt.isSolidTorus()
    assert ok
    return {"slopes_by_cusp": fills, "recognition": kind, "signature": sig,
            "tetrahedra": rebuilt.size()}


if __name__ == "__main__":
    signal.alarm(120)
    assert sha256(RAW.read_bytes()).hexdigest() == DIGEST
    data = json.loads(RAW.read_bytes())
    records = []
    for r in data["friends"]:
        if r["index"] not in (55, 84):
            continue
        alternate = (r["S3_slopes"][0], 1)
        tests = [({0: MERIDIAN, 1: MERIDIAN}, "sphere"),
                 ({0: LONGITUDE, 1: alternate}, "sphere"),
                 ({0: MERIDIAN}, "solid torus"), ({1: alternate}, "solid torus")]
        records.append({"local_index": r["index"], "tests": [check(r["Y_isosig"], f, k) for f, k in tests]})
    print(json.dumps({"regina": version("regina"), "snappy": version("snappy"), "results": records}, indent=1))
