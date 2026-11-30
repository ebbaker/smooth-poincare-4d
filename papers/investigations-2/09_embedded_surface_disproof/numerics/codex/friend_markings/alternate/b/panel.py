"""Run the official CLI once per flag, tracking bounded time, CPU and peak RSS on macOS."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import time

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[2]/'knotjob'))
from run import FLAGS


def execute(args, flag):
    with tempfile.TemporaryDirectory(prefix='esd-b2-') as tmp:
        path = Path(tmp)
        source = path/'input.txt'
        source.write_bytes((HERE/'ordered.json').read_bytes())
        command = [str(args.java), '-Xmx3g', '-XX:+ExitOnOutOfMemoryError', '-XX:ActiveProcessorCount=2',
                   '-Djava.awt.headless=true', '-jar', str(args.jar), str(source), '-'+flag, '-nf']
        start = time.monotonic()
        with (path/'stdout.txt').open('wb') as out:
            child = subprocess.Popen(command, cwd=tmp, stdout=out, stderr=subprocess.STDOUT)
            timed_out = False
            while True:
                pid, status, usage = os.wait4(child.pid, os.WNOHANG)
                if pid:
                    break
                if time.monotonic() - start > args.limit:
                    timed_out = True
                    child.kill()
                    _, status, usage = os.wait4(child.pid, 0)
                    break
                time.sleep(.5)
            child.returncode = os.waitstatus_to_exitcode(status)
        log = (path/'stdout.txt').read_text(errors='replace').replace(str(source), 'input.txt')
        values = [line.split(' : ',1)[1] for line in log.splitlines() if line.startswith(FLAGS[flag]+' : ')]
        row = dict(exit=child.returncode, elapsed_s=round(time.monotonic()-start,2),
                   cpu_s=round(usage.ru_stime+usage.ru_utime,2), peak_rss_bytes=usage.ru_maxrss,
                   stdout=log.strip()[-1500:], status='timeout' if timed_out else 'failed')
        if not timed_out and child.returncode == 0 and len(values)==1:
            row.update(status='completed', value=values[0])
        return row


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--java', type=Path, required=True)
    parser.add_argument('--jar', type=Path, required=True)
    parser.add_argument('--limit', type=int, default=300)
    parser.add_argument('--output', type=Path, default=HERE/'panel.json')
    parser.add_argument('flags', nargs='+', choices=FLAGS)
    args = parser.parse_args()
    report = json.loads(args.output.read_text()) if args.output.exists() else dict(
        jar_sha256=hashlib.sha256(args.jar.read_bytes()).hexdigest(),
        ordered_sha256=hashlib.sha256((HERE/'ordered.json').read_bytes()).hexdigest(),
        java=subprocess.check_output([str(args.java),'-version'], stderr=subprocess.STDOUT, text=True).strip(),
        heap='3g', attempts={})
    for flag in args.flags:
        row = execute(args, flag)
        row['limit_s']=args.limit
        report['attempts'].setdefault(flag,[]).append(row)
        temp = args.output.with_suffix('.tmp')
        temp.write_text(json.dumps(report,indent=2)+'\n')
        temp.replace(args.output)
        print(flag,row,flush=True)
