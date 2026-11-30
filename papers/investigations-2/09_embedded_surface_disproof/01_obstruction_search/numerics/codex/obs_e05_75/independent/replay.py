"""Run the independent OBS-E05 checks on the frozen redraw."""
import argparse
import ctypes
from hashlib import sha256
from importlib.metadata import version
import json
from pathlib import Path
import re
import subprocess
import tempfile
from time import monotonic, sleep

import snappy

HERE = Path(__file__).resolve().parent
SOURCE = HERE.parents[4] / "numerics/codex/census/seed_1.json"
PD_HASH = "f7dbe63e4c3b1654782697b3db661f3ea1a46ff8ee01a1b9240960de215ab6e5"
SOURCE_HASH = "00436307b52786e66c94f74afca83efc46df1912e056bcc2b874c5ff68223d82"
JAR_HASH = "b63daf5f689660a276ed37bbca3393cb26fe62e097427cdd599647b874304718"
WALL_LIMIT = 240
RSS_LIMIT = 2 * 1024**3
DEGREES = [(0, 0), (0, -2)]


class RusageInfo(ctypes.Structure):
    """Darwin struct rusage_info_v0 from sys/resource.h."""

    _fields_ = [("uuid", ctypes.c_uint8 * 16)] + [
        (name, ctypes.c_uint64) for name in (
            "user_time", "system_time", "pkg_idle_wkups", "interrupt_wkups",
            "pageins", "wired_size", "resident_size", "phys_footprint",
            "proc_start_abstime", "proc_exit_abstime",
        )
    ]


PROC_RUSAGE = ctypes.CDLL("/usr/lib/libproc.dylib").proc_pid_rusage
PROC_RUSAGE.argtypes = [ctypes.c_int, ctypes.c_int, ctypes.POINTER(RusageInfo)]
PROC_RUSAGE.restype = ctypes.c_int


def digest(blob):
    return sha256(blob).hexdigest()


def json_bytes(value):
    return json.dumps(value, separators=(",", ":")).encode()


def fill(manifold, *slopes):
    filled = manifold.copy()
    filled.dehn_fill(list(slopes))
    return filled


def cusp_maps(source, target):
    records = []
    for isometry in source.is_isometric_to(target, return_isometries=True):
        mat = isometry.cusp_maps()[0]
        entries = [[int(mat[i, j]) for j in range(2)] for i in range(2)]
        records.append({
            "matrix": entries,
            "determinant": entries[0][0] * entries[1][1] - entries[0][1] * entries[1][0],
            "extends_to_link": isometry.extends_to_link(),
        })
    return records


def check_filling(pd, row):
    if row["S3_slopes"] != [0] or row["m_longitude"] != [-3, 1] or row["k"] != [3]:
        raise ValueError("signed input data changed")
    joint = snappy.Manifold(row["Y_isosig"])
    redrawn = snappy.Link(pd)
    if len(redrawn.link_components) != 1 or len(redrawn.crossings) != 28:
        raise ValueError("expected a 28-crossing knot")
    exterior = redrawn.exterior()
    original_meridian, original_longitude = (0, 1), (-1, 0)
    meridian_fill = fill(joint, (0, 1), original_meridian)
    longitude_fill = fill(joint, (0, 1), original_longitude)
    if meridian_fill.fundamental_group().num_generators() != 0:
        raise ValueError("recorded meridian filling did not simplify to a trivial group")
    if str(meridian_fill.homology()) != "0" or str(longitude_fill.homology()) != "Z":
        raise ValueError("unexpected simultaneous filling homology")
    survivor = fill(joint, (0, 1), (0, 0))
    constructed = snappy.Manifold(survivor.filled_triangulation())
    stored = snappy.Manifold(row["X_isosig"])
    marked = stored.copy()
    marked.set_peripheral_curves([[original_meridian, original_longitude]])
    raw = cusp_maps(exterior, constructed)
    saved = cusp_maps(exterior, stored)
    marking = cusp_maps(exterior, marked)
    if not any(r["matrix"] == [[0, -1], [1, 0]] for r in raw):
        raise ValueError(f"raw derived cusp does not recover the signed slopes: {raw}")
    if not any(r["matrix"] == [[0, -1], [1, 0]] for r in saved):
        raise ValueError(f"archived cusp does not recover the signed slopes: {saved}")
    if not any(r["matrix"] == [[1, 0], [0, 1]] and r["extends_to_link"] for r in marking):
        raise ValueError(f"signed marked peripheral identity failed: {marking}")
    return {
        "joint_isosig": row["Y_isosig"],
        "archived_exterior_isosig": row["X_isosig"],
        "joint_filled_cusp_0": [0, 1],
        "cusp_1_meridian": original_meridian,
        "cusp_1_longitude": original_longitude,
        "meridian_H1": str(meridian_fill.homology()),
        "meridian_pi1_generators": meridian_fill.fundamental_group().num_generators(),
        "longitude_H1": str(longitude_fill.homology()),
        "volumes": [float(m.volume()) for m in (exterior, constructed, stored)],
        "pd_to_derived_raw": raw,
        "pd_to_stored_raw": saved,
        "pd_to_stored_marked": marking,
        "crossing_signs": [crossing.sign for crossing in redrawn.crossings],
    }


def sample_rss(pid):
    usage = RusageInfo()
    if PROC_RUSAGE(pid, 0, ctypes.byref(usage)) != 0:
        return 0
    return usage.resident_size


def execute(java, jar, name, pd, flag):
    pd_data = json_bytes(pd) + b"\n"
    with tempfile.TemporaryDirectory(prefix="obs-e05-") as temp:
        scratch = Path(temp)
        input_pd = scratch / f"{name}.txt"
        input_pd.write_bytes(pd_data)
        command = [
            str(java), "-Xmx1536m", "-XX:ActiveProcessorCount=2",
            "-XX:+ExitOnOutOfMemoryError", "-Djava.awt.headless=true",
            "-jar", str(jar), input_pd.name, f"-{flag}", "-nf",
        ]
        stop = None
        peak = 0
        start = monotonic()
        with (scratch / "stdout").open("wb") as stdout, (scratch / "stderr").open("wb") as stderr:
            with subprocess.Popen(command, cwd=scratch, stdout=stdout, stderr=stderr) as process:
                while process.poll() is None:
                    peak = max(peak, sample_rss(process.pid))
                    if peak >= RSS_LIMIT:
                        stop = "RSS limit"
                    if monotonic() - start >= WALL_LIMIT:
                        stop = "wall limit"
                    if stop:
                        process.kill()
                        break
                    sleep(0.05)
                status = process.wait()
        if peak == 0 and not stop:
            stop = "RSS sampling unavailable"
        return {
            "args": command,
            "input_bytes_sha256": digest(pd_data),
            "pd": pd,
            "status": stop or ("completed" if status == 0 else "failed"),
            "exit": status,
            "sampled_peak_rss_bytes": peak,
            "wall_seconds": round(monotonic() - start, 3),
            "stdout": (scratch / "stdout").read_text(),
            "stderr": (scratch / "stderr").read_text(),
        }


def group_polynomial(poly):
    groups = {}
    for term in poly.strip().split("+"):
        term = term.strip()
        match = re.fullmatch(r"(?:(\d+)\s*)?(t(?:\^(-?\d+))?)?\s*(q(?:\^(-?\d+))?)?", term)
        if not match or not term:
            raise ValueError(f"unexpected monomial {term!r}")
        coef, t, t_degree, q, q_degree = match.groups()
        degree = (int(t_degree or bool(t)), int(q_degree or bool(q)))
        if degree in groups:
            raise ValueError(f"repeated grading {degree}")
        groups[degree] = int(coef or 1)
    return groups


def parse(output, flag):
    if flag == "sqe":
        tuples = re.findall(r"^Even Sq\^1 Invariant\s*:\s*\(([^()]*)\)$", output, re.M)
        if len(tuples) != 1:
            raise ValueError("missing unique even tuple")
        values = [int(value.strip()) for value in tuples[0].split(",")]
        if len(values) != 4:
            raise ValueError(f"wrong tuple width {values}")
        return {"tuple": values, "s_plus": values[1]}
    lines = re.findall(r"^Integral reduced Khovanov Homology\s*:\s*(.+)$", output, re.M)
    if len(lines) != 1:
        raise ValueError("missing unique reduced Poincare polynomial")
    ranks = group_polynomial(lines[0])
    torsion = {
        int(order): group_polynomial(text)
        for order, text in re.findall(r"^Torsion of order (\d+)\s*:\s*(.+)$", output, re.M)
    }
    return {
        "nonzero_free_grades": [[i, j, r] for (i, j), r in sorted(ranks.items()) if r],
        "requested": [
            {"h": i, "q": j, "free_rank": ranks.get((i, j), 0),
             "torsion": {m: data[i, j] for m, data in torsion.items() if (i, j) in data}}
            for i, j in DEGREES
        ],
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--java", type=Path, required=True)
    parser.add_argument("--jar", type=Path, required=True)
    parser.add_argument("--output", type=Path, default=HERE / "results.json")
    options = parser.parse_args()
    if options.output.exists():
        raise FileExistsError(options.output)
    java, jar = options.java.resolve(), options.jar.resolve()
    if digest(jar.read_bytes()) != JAR_HASH:
        raise ValueError("release JAR digest changed")
    redraw_file = HERE.parent / "projection.json"
    redraw_bytes = redraw_file.read_bytes()
    pd = json.loads(redraw_bytes)["pd"]
    if digest(json_bytes(pd)) != PD_HASH:
        raise ValueError("frozen redraw digest changed")
    source_bytes = SOURCE.read_bytes()
    if digest(source_bytes) != SOURCE_HASH:
        raise ValueError("signed input digest changed")
    row, = [row for row in json.loads(source_bytes)["friends"] if row["index"] == 75]
    versions = subprocess.check_output([java, "-version"], stderr=subprocess.STDOUT, text=True)
    if "Temurin-25.0.5.1+2" not in versions:
        raise ValueError("unexpected JRE")
    report = {
        "baseline": "4ff25d1426b5",
        "frozen_redraw_file_sha256": digest(redraw_bytes),
        "frozen_pd_sha256": PD_HASH,
        "row_file_sha256": SOURCE_HASH,
        "jar_sha256": JAR_HASH,
        "java_version": versions,
        "versions": {name: version(name) for name in ("snappy", "spherogram")},
        "limits": {"wall_per_action_seconds": WALL_LIMIT, "rss_bytes": RSS_LIMIT, "heap_mib": 1536},
        "marking": check_filling(pd, row),
        "runs": {},
    }
    trefoil = snappy.Link(braid_closure=[1, 1, 1])
    small_round_unknot = snappy.Link(braid_closure=[1, 2])
    assert all(c.sign == 1 for c in trefoil.crossings)
    actions = [
        ("unknot", small_round_unknot.PD_code(), "kr0"),
        ("right_trefoil", trefoil.PD_code(), "sqe"),
        ("redraw_75", pd, "kr0"),
        ("redraw_75", pd, "sqe"),
    ]
    for name, diagram, flag in actions:
        result = execute(java, jar, name, diagram, flag)
        try:
            if result["status"] == "completed":
                result["parsed"] = parse(result["stdout"], flag)
                if name == "unknot" and result["parsed"]["nonzero_free_grades"] != [[0, 0, 1]]:
                    raise ValueError("unknot reduced grading mismatch")
                if name == "right_trefoil" and result["parsed"]["tuple"] != [2, 2, 2, 2]:
                    raise ValueError("right trefoil even tuple mismatch")
        except ValueError as error:
            result["status"] = "parse or control failure"
            result["error"] = str(error)
        key = f"{name}_{flag}"
        report["runs"][key] = result
        pending = options.output.with_suffix(".tmp")
        pending.write_text(json.dumps(report, indent=2) + "\n")
        pending.replace(options.output)
        print(key, result["status"], result.get("parsed", result.get("error")), flush=True)
        if result["status"] != "completed":
            return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

