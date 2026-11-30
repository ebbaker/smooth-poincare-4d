"""Replay one frozen OBS-E02 integral, reduced Khovanov calculation."""

import argparse
import hashlib
import json
from pathlib import Path
import random
import resource
import subprocess
import sys
import tempfile
import time


HERE = Path(__file__).resolve().parent
PARENT = HERE.parents[3]
TARGET = PARENT / "numerics/codex/census/gap_1_75_pd.json"
TARGET_HASH = "c03d1b98efd54dece57d8815309e4e198b3313a4587941e01db22415368dd45b"
SEED = 1907
THREADS = 2
WALL_LIMIT = 360
RSS_LIMIT = 2 * 2**30
CONTROL_BRAIDS = {"unknot": [1], "positive_trefoil": [1, 1, 1]}


def read_pd(case):
    if case == "signed_75":
        pd = json.loads(TARGET.read_text())["pd"]
    else:
        from spherogram import Link

        link = Link(braid_closure=CONTROL_BRAIDS[case])
        assert [crossing.sign for crossing in link.crossings] == CONTROL_BRAIDS[case]
        pd = link.PD_code()
    digest = hashlib.sha256(json.dumps(pd, separators=(",", ":")).encode()).hexdigest()
    if case == "signed_75" and digest != TARGET_HASH:
        raise ValueError(f"frozen PD mismatch: {digest}")
    return pd, digest


def calculate(case):
    from importlib.metadata import version
    from khoca import InteractiveCalculator, khoca
    from khoca.bin import pui

    pd, digest = read_pd(case)
    random.seed(SEED)
    khoca.NUM_THREADS = THREADS
    # Calculator initialization sets the package's Frobenius parameters. The
    # wrapper's Calc0 also computes the unreduced answer, so call only its
    # reduced branch here. Use the same pd_to_mypd conversion up to a common
    # relabeling: the public wrapper would add one, then subtract one.
    calculator = InteractiveCalculator(0, (0, 0), 0)
    mypd = khoca.reducePD(khoca.pd_to_mypd(pd))
    next_index = khoca.calcIt(mypd, 0)
    pui.pResetSimplificationsCounter(0)
    pui.pCopyHomology(0, next_index)
    pui.pReducify(next_index)

    print("Result:", flush=True)
    print("Reduced Homology:", flush=True)
    groups = pui.pCalculateHomology(next_index, False, THREADS, print, False, False, True)
    pui.pDeleteComplex(next_index)
    result = {
        "case": case,
        "khoca": version("khoca"),
        "backend_sha256": hashlib.sha256(Path(pui.__file__).read_bytes()).hexdigest(),
        "algebra": repr(calculator),
        "pd_sha256": digest,
        "archived_file_sha256": (
            hashlib.sha256(TARGET.read_bytes()).hexdigest() if case == "signed_75" else None
        ),
        "pd": pd,
        "raw_reduced_groups": groups,
    }
    peak_rss = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    result["peak_rss_bytes"] = peak_rss if sys.platform == "darwin" else 1024 * peak_rss
    return result


def replay(case):
    sys.path.insert(0, str(PARENT / "numerics/codex/gap_replay"))
    sys.dont_write_bytecode = True
    from khoca_replay import resident_size

    command = [sys.executable, "-u", str(Path(__file__).resolve()), case, "--worker"]
    start = time.monotonic()
    sampled_peak = 0
    stopped = None
    with tempfile.TemporaryFile(mode="w+t") as terminal:
        with subprocess.Popen(command, stdout=terminal, stderr=subprocess.STDOUT) as child:
            while child.poll() is None:
                sampled_peak = max(sampled_peak, resident_size(child.pid) or 0)
                if sampled_peak >= RSS_LIMIT:
                    stopped = "memory limit"
                elif time.monotonic() - start >= WALL_LIMIT:
                    stopped = "time limit"
                if stopped:
                    child.kill()
                    break
                time.sleep(0.1)
            child.wait()
        terminal.seek(0)
        output = terminal.read()
    raw_terminal, sep, encoded = output.rpartition("OBS-E02 JSON ")
    status = stopped or ("computed" if child.returncode == 0 and sep else "error")
    if status == "computed" and json.loads(encoded)["peak_rss_bytes"] >= RSS_LIMIT:
        status = "memory limit exceeded between samples"
    return {
        "case": case,
        "status": status,
        "returncode": child.returncode,
        "seed": SEED,
        "threads": THREADS,
        "wall_seconds": round(time.monotonic() - start, 3),
        "wall_limit_seconds": WALL_LIMIT,
        "rss_limit_bytes": RSS_LIMIT,
        "sampled_peak_rss_bytes": sampled_peak,
        "terminal_output": raw_terminal if sep else output,
        "result": json.loads(encoded) if sep else None,
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("case", choices=[*CONTROL_BRAIDS, "signed_75"])
    parser.add_argument("--worker", action="store_true", help=argparse.SUPPRESS)
    args = parser.parse_args()
    if args.worker:
        print("OBS-E02 JSON " + json.dumps(calculate(args.case)), flush=True)
    else:
        print(json.dumps(replay(args.case), indent=2))
