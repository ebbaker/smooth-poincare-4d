"""Run the remaining new one-cusp RibbonLinks seeds at the shorter cutoff."""
from concurrent.futures import ThreadPoolExecutor, wait, FIRST_COMPLETED
import argparse
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import time

HERE = Path(__file__).resolve().parent
# The deep run handles rows 1..4; row 5 is the separate timed benchmark.
# These entries are the old <=10-crossing ribbon seeds (row 0 is 6_1).
PILOT = {0,7,11,23,26,28}


def assess(i, cutoff):
    started = time.monotonic()
    with tempfile.TemporaryDirectory(prefix='ribbon-short-') as work:
        seed = Path(work) / 'seed.json'
        filt = Path(work) / 'filter.json'
        retry = Path(work) / 'retry.json'
        prefix = [sys.executable, '-B', '-u']
        try:
            subprocess.run(prefix+[str(HERE/'run_census.py'),str(i),str(seed),
                                   '--cutoff',str(cutoff)], check=True,
                           timeout=240, capture_output=True, text=True)
            data = json.loads(seed.read_bytes())
            opts = []
            if data['drilling_failures']:
                subprocess.run(prefix+[str(HERE/'retry_drills.py'),str(seed),str(retry)],
                               check=True,timeout=120,capture_output=True,text=True)
                opts = ['--retry', str(retry)]
            subprocess.run(prefix+[str(HERE/'filter_gaps.py'),str(seed),str(filt)]+opts,
                           check=True,timeout=120,capture_output=True,text=True)
            entry = dict(status='completed', seed=data, filtered=json.loads(filt.read_bytes()))
            if retry.exists():
                entry['retry'] = json.loads(retry.read_bytes())
        except (subprocess.CalledProcessError, subprocess.TimeoutExpired) as error:
            detail = str(error.stderr or error)[-1200:]
            entry = dict(status='incomplete', detail=detail)
            if seed.exists():
                entry['seed'] = json.loads(seed.read_bytes())
        entry['seconds'] = round(time.monotonic()-started,2)
        return entry


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('output',type=Path)
    p.add_argument('--minutes',type=float,default=20.0)
    args = p.parse_args()
    if args.output.exists():
        p.error('use a fresh output filename')
    indices = [i for i in range(6,41) if i not in PILOT]
    out = dict(cutoff=3.5,workers=2,requested_indices=indices,rows={})
    queue = iter(indices)
    start = time.monotonic()
    with ThreadPoolExecutor(max_workers=2) as pool:
        live = {}
        while True:
            while len(live)<2 and time.monotonic()-start < 60*args.minutes:
                i = next(queue,None)
                if i is None:
                    break
                live[pool.submit(assess,i,out['cutoff'])]=i
            if not live:
                break
            done,_ = wait(live,return_when=FIRST_COMPLETED)
            for future in done:
                i = live.pop(future)
                result = future.result()
                out['rows'][str(i)] = result
                temp = args.output.with_suffix('.tmp')
                temp.write_text(json.dumps(out,separators=(',',':'))+'\n')
                temp.replace(args.output)
                counts = result.get('filtered',{}).get('counts',{})
                print(i,result['status'],result['seconds'],counts,flush=True)
