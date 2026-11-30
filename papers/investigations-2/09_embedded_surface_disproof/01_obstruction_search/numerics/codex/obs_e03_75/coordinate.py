"""Run the selected positive even coordinate on the frozen signed diagrams."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile
import time

HERE = Path(__file__).resolve().parent
CASE = HERE.parents[3]
sys.path.insert(0, str(CASE / 'numerics/codex/gap_replay'))
from khoca_replay import resident_size

JAR_SHA256 = 'b63daf5f689660a276ed37bbca3393cb26fe62e097427cdd599647b874304718'
HASHES = {
    'recipient': 'c03d1b98efd54dece57d8815309e4e198b3313a4587941e01db22415368dd45b',
    'b': 'e4d02f8d673ada8c577b7511040643a415386321f59bb6a453f7f9673fa41f40',
    'unknot': '7aa430a8a58a07b8fd04e35ccb94689fc1e05e1c2eccc492094231c7b5a2d405',
}


def sha(data):
    return hashlib.sha256(data).hexdigest()


def diagram(case):
    if case == 'recipient':
        return json.loads((CASE / 'numerics/codex/census/gap_1_75_pd.json').read_text())['pd']
    if case == 'b':
        return json.loads((CASE / 'numerics/codex/friend_markings/alternate/b/ordered.json').read_text())
    if case == 'unknot-braid':
        from spherogram import Link
        return Link(braid_closure=[1, -1, 1]).PD_code()
    return [[1, 1, 0, 0]]


def run(args):
    jar = args.jar.resolve()
    if sha(jar.read_bytes()) != JAR_SHA256:
        raise ValueError('unrecognized KnotJob release')
    if args.output.exists():
        raise FileExistsError(args.output)
    pd = diagram(args.case)
    digest = sha(json.dumps(pd, separators=(',', ':')).encode())
    if args.case in HASHES and digest != HASHES[args.case]:
        raise ValueError('input has changed')
    data = (json.dumps(pd) + '\n').encode()
    java = str(args.java.resolve())
    opts = ['-Xmx1536m', '-XX:+ExitOnOutOfMemoryError', '-XX:ActiveProcessorCount=2',
            '-Djava.awt.headless=true', '-jar']
    receipt = dict(case=args.case, crossings=len(pd), canonical_pd_sha256=digest, input_sha256=sha(data),
                   knotjob_jar_sha256=JAR_SHA256, options=opts + ['KnotJob.jar', 'input.txt', '-sqe', '-nf'],
                   java=subprocess.check_output([java, '-version'], stderr=subprocess.STDOUT, text=True).strip(),
                   limits=dict(wall_seconds=240, sampled_rss_gib=2), coordinate='even Sq^1, s_+, entry 2')
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp)
        (path / 'input.txt').write_bytes(data)
        start = time.monotonic()
        stop = None
        peak = 0
        with (path / 'terminal.txt').open('wb') as stream:
            child = subprocess.Popen([java, *opts, str(jar), 'input.txt', '-sqe', '-nf'], cwd=path,
                                     stdout=stream, stderr=subprocess.STDOUT)
            while True:
                pid, status, usage = os.wait4(child.pid, os.WNOHANG)
                if pid:
                    break
                peak = max(peak, resident_size(child.pid) or 0)
                if peak > 2 * 2**30 or time.monotonic() - start > 240:
                    stop = 'RSS limit' if peak > 2 * 2**30 else 'wall limit'
                    child.kill()
                    _, status, usage = os.wait4(child.pid, 0)
                    break
                time.sleep(0.1)
            child.returncode = os.waitstatus_to_exitcode(status)
        log = (path / 'terminal.txt').read_text(errors='replace')
    match = re.findall(r'^Even Sq\^1 Invariant : \((-?\d+),\s*(-?\d+),\s*(-?\d+),\s*(-?\d+)\)$', log, re.M)
    valid = not stop and child.returncode == 0 and len(match) == 1
    receipt.update(status=stop or ('completed' if valid else 'failed'), exit=child.returncode,
                   elapsed_seconds=round(time.monotonic()-start, 3), cpu_seconds=round(usage.ru_stime+usage.ru_utime, 3),
                   peak_rss_bytes=usage.ru_maxrss * (1 if sys.platform == 'darwin' else 1024),
                   sampled_peak_bytes=peak or None, stdout=log)
    if valid:
        receipt['tuple'] = [int(v) for v in match[0]]
        receipt['selected_value'] = receipt['tuple'][1]
    with args.output.open('x') as stream:
        json.dump(receipt, stream, indent=2)
        stream.write('\n')
    print(args.case, receipt['status'], receipt.get('selected_value'), flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('case', choices=[*HASHES, 'unknot-braid'])
    parser.add_argument('output', type=Path)
    parser.add_argument('--java', required=True, type=Path)
    parser.add_argument('--jar', required=True, type=Path)
    run(parser.parse_args())
