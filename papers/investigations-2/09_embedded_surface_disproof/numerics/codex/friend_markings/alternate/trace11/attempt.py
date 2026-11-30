"""Run the winning #11 diagram in the official KnotJob CLI once."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import time

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parents[2]/'gap_replay'))
from khoca_replay import resident_size


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--jar',type=Path,required=True)
    parser.add_argument('--java',type=Path,required=True)
    parser.add_argument('--seconds',type=int,default=600)
    args=parser.parse_args()
    raw=(HERE/'best.json').read_bytes()
    result=dict(pd_sha256=hashlib.sha256(raw).hexdigest(),jar_sha256=hashlib.sha256(args.jar.read_bytes()).hexdigest(),
                java=subprocess.check_output([str(args.java),'-version'],text=True,stderr=subprocess.STDOUT).strip(),
                heap='3g',limit_seconds=args.seconds,rss_stop_bytes=4*1024**3,flag='-sqe',samples=[])
    with tempfile.TemporaryDirectory(prefix='esd-trace11-final-') as tmp:
        tmp=Path(tmp)
        diagram=tmp/'input.txt'
        diagram.write_bytes(raw)
        cmd=[str(args.java),'-Xmx3g','-XX:+ExitOnOutOfMemoryError','-XX:ActiveProcessorCount=2',
             '-Djava.awt.headless=true','-jar',str(args.jar),str(diagram),'-sqe','-nf']
        start=time.monotonic()
        with (tmp/'output.log').open('wb') as out:
            child=subprocess.Popen(cmd,stdout=out,stderr=subprocess.STDOUT,cwd=tmp)
            outcome='exited'
            sample_at=0
            while True:
                pid,status,usage=os.wait4(child.pid,os.WNOHANG)
                if pid:
                    break
                elapsed=time.monotonic()-start
                rss=resident_size(child.pid) or 0
                if elapsed>=sample_at:
                    result['samples'].append([round(elapsed,1),rss])
                    print('elapsed_s',round(elapsed,1),'rss_bytes',rss,flush=True)
                    sample_at+=30
                if rss>=result['rss_stop_bytes'] or elapsed>=args.seconds:
                    outcome='memory cap' if rss>=result['rss_stop_bytes'] else 'time cap'
                    child.kill()
                    _,status,usage=os.wait4(child.pid,0)
                    break
                time.sleep(.4)
            child.returncode=os.waitstatus_to_exitcode(status)
        log=(tmp/'output.log').read_text(errors='replace').replace(str(diagram),'input.txt').strip()
        lines=[row.split(' : ',1)[1] for row in log.splitlines() if row.startswith('Even Sq^1 Invariant : ')]
        if outcome=='exited':
            outcome='completed' if child.returncode==0 and len(lines)==1 else 'failed'
        result.update(outcome=outcome,exit=child.returncode,value=lines[0] if outcome=='completed' else None,
                      elapsed_s=round(time.monotonic()-start,2),cpu_s=round(usage.ru_utime+usage.ru_stime,2),
                      peak_rss_bytes=usage.ru_maxrss,stdout=log)
        (HERE/'knotjob.json').write_text(json.dumps(result,indent=2)+'\n')
        print(outcome, result['value'], result['elapsed_s'],flush=True)


if __name__=='__main__':
    main()
