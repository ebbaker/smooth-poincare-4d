"""Replay the frozen even Sq² calculation using the unchanged chartreuse JAR via JPype."""

import argparse
import hashlib
import importlib.util
import json
from pathlib import Path
import re
import subprocess
import sys
import tempfile
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[3]
LOADER = ROOT / "papers/master-2/numerics/m2c_e03/replay.py"
CONTROL = HERE / "01_REVERSE_75_LITERAL.json"


def load_input(case):
    spec = importlib.util.spec_from_file_location("verified_75_inputs", LOADER)
    loader = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(loader)
    if case == "control_9_42":
        control = json.loads(CONTROL.read_bytes())["runs"]["knot_atlas_9_42"]
        compact = json.dumps(control["pd"], separators=(",", ":")).encode()
        if hashlib.sha256(compact + b"\n").hexdigest() != "d82e96b9a93027962bd3416d180d8a0ea264345b32a1c0f86270e0d675c5e545":
            raise ValueError("Unexpected expanded 9_42 input")
        return compact, loader.JAR_HASH
    data, _ = loader.prepare(case)
    return data.rstrip(b"\n"), loader.JAR_HASH


def calculate(args):
    import jpype

    data, expected = load_input(args.case)
    if hashlib.sha256(args.jar.read_bytes()).hexdigest() != expected:
        raise ValueError("JAR digest differs from recorded release")
    jpype.startJVM(str(args.jvm), "-Xmx1536m", "-XX:ActiveProcessorCount=2",
                   "-XX:+ExitOnOutOfMemoryError", "-Djava.awt.headless=true",
                   classpath=[str(args.jar)])
    cls = jpype.JClass
    options = cls("knotjob.Options")()
    options.setTimeInfo(False)
    link = cls("knotjob.links.LinkCreator").enterPDCode(data.decode(), "Knot", True, None, None)
    links = cls("java.util.ArrayList")()
    links.add(link)
    frame = cls("knotjob.dialogs.DialogWrap")(cls("java.util.concurrent.CountDownLatch")(1), None)
    calculator = cls("knotjob.stabletype.sinv.SqTwoCalculator")(links, options, frame, 32, 10000, True)
    print("input_sha256", hashlib.sha256(data).hexdigest(), "initial length", link.chosenLink().crossingLength(), flush=True)
    calculator.run()
    print("final length", link.chosenLink().crossingLength(), "mask", link.getRelevant(link.sInvariant(2)), flush=True)
    print("s_F2", link.sInvariant(2), "Sq2", link.sqtEven, flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("case", choices=("control_9_42", "literal_75", "redraw_75"))
    parser.add_argument("--jar", type=Path, required=True)
    parser.add_argument("--jvm", type=Path, required=True)
    parser.add_argument("--output", type=Path)
    parser.add_argument("--worker", action="store_true")
    args = parser.parse_args()
    if args.worker:
        calculate(args)
        return
    if args.output is None or args.output.exists():
        parser.error("Supply a fresh --output path")
    data, expected = load_input(args.case)
    command = [sys.executable, str(Path(__file__).resolve()), args.case, "--jar",
               str(args.jar.resolve()), "--jvm", str(args.jvm.resolve()), "--worker"]
    started = time.monotonic()
    with tempfile.TemporaryDirectory(prefix="nms-75-sq2-") as work:
        try:
            completed = subprocess.run(command, cwd=work, capture_output=True, timeout=180)
            output = completed.stdout + completed.stderr
            code, status = completed.returncode, "unresolved"
        except subprocess.TimeoutExpired as exc:
            output = (exc.stdout or b"") + (exc.stderr or b"")
            code, status = None, "timeout"
    terminal = output[:32_768].decode(errors="replace")
    value = re.search(r"^s_F2 (-?\d+) Sq2 \((-?\d+), (-?\d+), (-?\d+), (-?\d+)\)$", terminal, re.M)
    if code == 0 and value:
        status = "completed"
    receipt = dict(case=args.case, pd_sha256=hashlib.sha256(data).hexdigest(), jar_sha256=expected,
                   java_library=str(args.jvm), combined_crossing_limit=32, minimizer_iterations=10000,
                   improve=True, heap_mib=1536, processors=2, wall_limit_s=180, exit_code=code,
                   elapsed_s=round(time.monotonic()-started,3), status=status, terminal=terminal,
                   log_truncated=len(output)>32768)
    if status == "completed":
        receipt["s_F2"], *receipt["sq2"] = map(int, value.groups())
    with args.output.open("x") as dest:
        json.dump(receipt, dest, indent=2)
        dest.write("\n")
    print(json.dumps(receipt))


if __name__ == "__main__":
    main()
