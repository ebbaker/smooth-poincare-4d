"""Replay M2C E03 with the official chartreuse KnotJob release."""

import argparse
import hashlib
import json
from pathlib import Path
import re
import subprocess
import tempfile
import time
import zipfile


HERE = Path(__file__).resolve().parent
ESD = HERE.parents[2] / "investigations-2/09_embedded_surface_disproof"
JAR_HASH = "b63daf5f689660a276ed37bbca3393cb26fe62e097427cdd599647b874304718"
PD_HASHES = {
    "unknot": "4eadf29a96cbc98b55741a8b90de2a43619a9149bdc64adcc1c55eb4edeffefa",
    "positive_trefoil": "22137e0c72c6e57f88eaff3b04f78d66b6c16e8a91c3ca3e4acc41b31580d268",
    "literal_75": "c03d1b98efd54dece57d8815309e4e198b3313a4587941e01db22415368dd45b",
    "redraw_75": "f7dbe63e4c3b1654782697b3db661f3ea1a46ff8ee01a1b9240960de215ab6e5",
}
CONTROL_PD = {
    "unknot": [[1, 5, 2, 4], [2, 5, 3, 0], [3, 1, 4, 0]],
    "positive_trefoil": [[1, 5, 2, 4], [5, 3, 0, 2], [3, 1, 4, 0]],
}
CONTROL_VALUES = {"unknot": [0, 0], "positive_trefoil": [2, 2]}
TARGET_FILES = {
    "literal_75": ESD / "numerics/codex/census/gap_1_75_pd.json",
    "redraw_75": ESD / "01_obstruction_search/numerics/codex/obs_e05_75/projection.json",
}
OPTIONS = ["-Xmx1536m", "-XX:ActiveProcessorCount=2", "-XX:+ExitOnOutOfMemoryError",
           "-Djava.awt.headless=true", "-jar"]
PAIR = re.compile(r"^Complete reduced LS-Invariant : \((-?\d+),\s*(-?\d+)\)\s*$", re.M)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def prepare(case):
    source = {}
    if case in CONTROL_PD:
        pd = CONTROL_PD[case]
        source["pd"] = pd
    else:
        path = TARGET_FILES[case]
        raw = path.read_bytes()
        pd = json.loads(raw)["pd"]
        source.update(source_file=str(path.relative_to(ESD)), source_file_sha256=sha(raw))
    compact = json.dumps(pd, separators=(",", ":")).encode()
    if sha(compact) != PD_HASHES[case]:
        raise ValueError(f"Unexpected signed input for {case}")
    return compact + b"\n", dict(source, crossings=len(pd), pd_sha256=sha(compact))


def run(java, jar, case, data, source):
    args = [*OPTIONS, str(jar), f"{case}.txt", "-scr", "-nf"]
    with tempfile.TemporaryDirectory(prefix="m2c-e03-") as directory:
        folder = Path(directory)
        (folder / f"{case}.txt").write_bytes(data)
        log_path = folder / "terminal.txt"
        start = time.monotonic()
        with log_path.open("wb") as log:
            try:
                child = subprocess.run([str(java), *args], cwd=folder, stdout=log,
                                       stderr=subprocess.STDOUT, timeout=240, check=False)
                exit_code = child.returncode
            except subprocess.TimeoutExpired:
                exit_code = None
        elapsed = time.monotonic() - start
        with log_path.open("rb") as log:
            terminal = log.read(16_384).decode(errors="replace")
        truncated = log_path.stat().st_size > 16_384
    matches = PAIR.findall(terminal)
    pair = [int(value) for value in matches[0]] if exit_code == 0 and len(matches) == 1 else None
    status = "completed" if pair is not None else "timeout" if exit_code is None else "failed"
    return dict(source, input_sha256=sha(data), args=args, status=status, exit=exit_code,
                elapsed_seconds=round(elapsed, 3), terminal=terminal, log_truncated=truncated,
                pair=pair)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--java", type=Path, required=True)
    parser.add_argument("--jar", type=Path, required=True)
    parser.add_argument("--release-zip", type=Path, required=True)
    parser.add_argument("--jre-archive", type=Path, required=True)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    java = args.java.resolve()
    jar = args.jar.resolve()
    if args.output.exists():
        raise FileExistsError(args.output)
    jar_hash = sha(jar.read_bytes())
    if jar_hash != JAR_HASH:
        raise ValueError("Unexpected KnotJob release")
    with zipfile.ZipFile(args.release_zip) as release:
        if sha(release.read("KnotJob/KnotJob.jar")) != jar_hash:
            raise ValueError("KnotJob archive and JAR differ")
    receipt = dict(knotjob_jar_sha256=jar_hash,
                   release_zip_sha256=sha(args.release_zip.read_bytes()),
                   jre_archive_sha256=sha(args.jre_archive.read_bytes()),
                   java=str(java), java_version=subprocess.check_output(
                       [str(java), "-version"], stderr=subprocess.STDOUT, text=True).strip(),
                   limits=dict(wall_seconds_per_input=240, processors=2, heap_mib=1536), runs={})
    all_inputs = {case: prepare(case) for case in PD_HASHES}
    controls_ok = True
    for case, (data, source) in all_inputs.items():
        result = run(java, jar, case, data, source)
        receipt["runs"][case] = result
        print(case, result["status"], result["pair"], flush=True)
        if case in CONTROL_VALUES and result["pair"] != CONTROL_VALUES[case]:
            controls_ok = False
            break
    receipt["controls_passed"] = controls_ok
    with args.output.open("x") as output:
        json.dump(receipt, output, indent=2)
        output.write("\n")


if __name__ == "__main__":
    main()
