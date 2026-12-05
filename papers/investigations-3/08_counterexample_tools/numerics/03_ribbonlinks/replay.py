"""Supervise the frozen CET-E05 row-5 control and sequential rows 32–34."""

import argparse
import ctypes
from datetime import datetime, timezone
from hashlib import sha256
from importlib.metadata import version
import json
import os
from pathlib import Path
import platform
import runpy
import shutil
import signal
import subprocess
import sys
from time import monotonic, sleep


HERE = Path(__file__).resolve().parent
ESD = HERE.parents[3] / "investigations-2/09_embedded_surface_disproof/numerics"
RUNNER = ESD / "codex/census/run_census.py"
CONTROL = RUNNER.parent / "short/seed_5.json"
INPUT_DIGESTS = {
    RUNNER: "b9332a295c31d234a1572f5606971acd1c5cc3e564f4eefbb12d3bd39798d0b0",
    ESD / "claude/esd_friends/lib/friends.py": "dda4d2b3a80e180b0569ea99964e149eadf8b8a18a57d4a94e6249c5ba883124",
    CONTROL: "2ac8a1324d2f1a5a42ed933f917ed1624ce35eb0b9deaf33b19d2ddd82789ee4",
}
PACKAGES = {"snappy": "3.1.1", "snappy_manifolds": "1.4", "spherogram": "2.4.1", "sympy": "1.14.0"}
ROWS = (5, 32, 33, 34)
WALL_SECONDS = 240
RSS_KIB = 2 * 1024**2
RSS_POLL_SECONDS = 0.5
RECEIPT_MAX_BYTES = 256 * 1024
SEARCH_ARGS = ("--cutoff", "3.5", "--nmax", "12", "--recursion-limit", "20000")


def compact_digest(data):
    return sha256(json.dumps(data, separators=(",", ":")).encode()).hexdigest()


def write_json(path, data):
    temporary = path.with_suffix(".tmp")
    temporary.write_text(json.dumps(data, indent=2) + "\n")
    temporary.replace(path)


def seed_trace(checkpoint):
    def watch_seed(frame, event, result):
        if event == "line" and not checkpoint.exists():
            certificate = frame.f_locals.get("certificate")
            if certificate is not None:
                write_json(checkpoint, {
                    "certificate_sha256": compact_digest(certificate),
                    "pd_sha256": compact_digest(certificate[0]),
                    "seed": {"index": frame.f_locals["index"], "certificate": certificate},
                    "certificate_replayed": None,
                })
        if event == "return" and result is not None:
            seed = result[1]
            write_json(checkpoint, {
                "certificate_sha256": compact_digest(seed["certificate"]),
                "pd_sha256": compact_digest(seed["certificate"][0]),
                "seed": seed,
                "certificate_replayed": seed["certificate_replayed"],
            })
        return watch_seed

    def start_seed(frame, event, _):
        if event == "call" and frame.f_code.co_name == "seed_info" and frame.f_code.co_filename == str(RUNNER):
            return watch_seed
        return None

    return start_seed


def marked_control_map(actual, expected):
    import snappy

    if actual == expected:
        return {"method": "identical decorated two-cusp signature", "basis": "identity"}
    left, right = snappy.Manifold(actual), snappy.Manifold(expected)
    for iso in left.is_isometric_to(right, return_isometries=True):
        if tuple(iso.cusp_images()) != (0, 1):
            continue
        matrices = [[[int(mat[i, j]) for j in range(2)] for i in range(2)] for mat in iso.cusp_maps()]
        scalar_bases = ([[1, 0], [0, 1]], [[-1, 0], [0, -1]])
        if all(mat in scalar_bases for mat in matrices):
            return {"method": "numerical marked two-cusp isometry", "cusp_maps": matrices}
    raise ValueError("row-5 drilled exteriors lack the required marked isometry")


def check_control(result_path, match_path):
    result = json.loads(result_path.read_bytes())
    expected = json.loads(CONTROL.read_bytes())
    seed = result["seed"]
    if (seed["certificate"] != expected["seed"]["certificate"]
            or not seed["certificate_replayed"]
            or seed["name"] != expected["seed"]["name"]
            or seed["table_size"] != expected["seed"]["table_size"]
            or seed["pd_to_entry_maps"] != expected["seed"]["pd_to_entry_maps"]):
        raise ValueError("row-5 ribbon certificate or seed marking mismatch")
    if result["geodesics"] != 94 or result["status_counts"].get("core curve") != 1 or len(result["friends"]) != 1:
        raise ValueError("row-5 geodesic or friend count mismatch")
    friend, = result["friends"]
    archived, = expected["friends"]
    if (abs(friend["length"][0] - archived["length"][0]) > 1e-5
            or friend["k"] != [1] or friend["S3_slopes"] != [0]
            or friend["m_longitude"] != [-1, 1] or friend["m_unknot"] is not True):
        raise ValueError("row-5 friend length, slope, framing or seed-side dual mismatch")
    basis_match = marked_control_map(friend["Y_isosig"], archived["Y_isosig"])
    write_json(match_path, {
        "geodesics": 94, "archived_friend": archived, "replayed_friend": friend,
        "marked_correspondence": basis_match,
    })


def worker(row, work):
    sys.argv = [str(RUNNER), str(row), str(work / "result.json"), *SEARCH_ARGS]
    print(f"Entering frozen runner for row {row}", flush=True)
    sys.settrace(seed_trace(work / "seed.json"))
    try:
        runpy.run_path(str(RUNNER), run_name="__main__")
    finally:
        sys.settrace(None)
    if row == 5:
        check_control(work / "result.json", work / "control.json")


class DarwinRusageV0(ctypes.Structure):
    _fields_ = [("uuid", ctypes.c_ubyte * 16)] + [
        (field, ctypes.c_uint64) for field in (
            "user_time", "system_time", "package_idle_wakeups", "interrupt_wakeups",
            "pageins", "wired_size", "resident_size", "physical_footprint",
            "start_time", "exit_time",
        )
    ]


def rss_sampler():
    if sys.platform != "darwin":
        raise SystemExit("This harness uses the Darwin child RSS API")
    query = ctypes.CDLL("/usr/lib/libproc.dylib").proc_pid_rusage
    query.argtypes = ctypes.c_int, ctypes.c_int, ctypes.c_void_p
    query.restype = ctypes.c_int

    def rss_kib(pid):
        usage = DarwinRusageV0()
        if query(pid, 0, ctypes.byref(usage)) == 0:
            return usage.resident_size // 1024
        return None

    if rss_kib(os.getpid()) is None:
        raise SystemExit("Cannot sample RSS in the current sandbox")
    return rss_kib


def run_row(row, work, env, rss_kib):
    work.mkdir()
    stdout = work / "stdout.log"
    print(f"Starting row {row}; wall cap {WALL_SECONDS} s", flush=True)
    start = monotonic()
    started_at = datetime.now(timezone.utc).isoformat()
    peak_rss = None
    outcome = "process error"
    with stdout.open("wb", buffering=0) as log:
        child = subprocess.Popen(
            [sys.executable, "-u", str(Path(__file__).resolve()), "--worker", str(row), str(work)],
            stdout=log, stderr=subprocess.STDOUT, env=env, start_new_session=True, cwd=work,
        )
        try:
            deadline = start + WALL_SECONDS
            while child.poll() is None:
                if monotonic() >= deadline:
                    outcome = "wall timeout"
                    break
                sample = rss_kib(child.pid)
                if sample is not None:
                    peak_rss = max(peak_rss or 0, sample)
                    if peak_rss >= RSS_KIB:
                        outcome = "working-set limit"
                        break
                sleep(max(0, min(RSS_POLL_SECONDS, deadline - monotonic())))
            else:
                if child.returncode == 0:
                    outcome = "completed"
        finally:
            if child.poll() is None:
                try:
                    os.killpg(child.pid, signal.SIGKILL)
                except ProcessLookupError:
                    pass
            child.wait()
    elapsed = monotonic() - start
    files = {}
    for name in ("seed.json", "result.json", "control.json", "stdout.log"):
        source = work / name
        if source.exists():
            raw = source.read_bytes()
            files[name] = {"bytes": len(raw), "sha256": sha256(raw).hexdigest()}
            if len(raw) <= RECEIPT_MAX_BYTES:
                saved = HERE / f"row_{row:02d}_{name}"
                shutil.copyfile(source, saved)
                files[name]["receipt"] = saved.name
    receipt = {
        "row": row, "outcome": outcome, "exit_status": child.returncode, "started_utc": started_at,
        "wall_seconds": round(elapsed, 3), "wall_limit_seconds": WALL_SECONDS,
        "peak_sampled_rss_kib": peak_rss, "rss_limit_kib": RSS_KIB, "rss_poll_seconds": RSS_POLL_SECONDS,
        "search_args": SEARCH_ARGS, "scratch": str(work), "files": files,
    }
    write_json(HERE / f"row_{row:02d}_receipt.json", receipt)
    print(f"Row {row}: {outcome}, {elapsed:.1f} s, sampled RSS {peak_rss} KiB", flush=True)
    if stdout.stat().st_size <= RECEIPT_MAX_BYTES:
        print(stdout.read_text(errors="replace").rstrip(), flush=True)
    return outcome


def supervise(scratch):
    if sys.version_info[:2] != (3, 10) or {name: version(name) for name in PACKAGES} != PACKAGES:
        raise SystemExit("Python or package version differs from the frozen E05 environment")
    for path, digest in INPUT_DIGESTS.items():
        if sha256(path.read_bytes()).hexdigest() != digest:
            raise SystemExit(f"Frozen digest mismatch: {path}")
    if any(HERE.glob("row_*")):
        raise SystemExit("Existing row artifacts require preservation. This tranche allows one attempt per row.")
    rss_kib = rss_sampler()
    scratch.mkdir()
    cache = scratch / "matplotlib"
    cache.mkdir()
    env = dict(os.environ, MPLCONFIGDIR=str(cache), XDG_CACHE_HOME=str(scratch / "cache"),
               PYTHONDONTWRITEBYTECODE="1", PYTHONUNBUFFERED="1")
    write_json(HERE / "environment.json", {
        "python": sys.version, "packages": PACKAGES, "platform": platform.platform(),
        "inputs": {str(path): digest for path, digest in INPUT_DIGESTS.items()},
    })
    for row in ROWS:
        outcome = run_row(row, scratch / f"row_{row:02d}", env, rss_kib)
        if row == 5 and outcome != "completed":
            raise SystemExit("Benchmark did not pass. First unexamined candidate: row 32.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--worker", type=int, choices=ROWS, help=argparse.SUPPRESS)
    parser.add_argument("scratch", type=Path)
    args = parser.parse_args()
    if args.worker is None:
        supervise(args.scratch.resolve())
    else:
        worker(args.worker, args.scratch.resolve())
