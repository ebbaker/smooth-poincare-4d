"""Rank candidate native even crossing orders using short, serial fasts F2 prefix probes."""
import argparse
import hashlib
import json
from pathlib import Path
import random
import re
import subprocess
import sys
import tempfile
import time

import jpype

HERE = Path(__file__).resolve().parent
CODEX = HERE.parents[2]
sys.path.insert(0, str(CODEX/'gap_replay'))
from khoca_replay import resident_size

PREFIX = re.compile(r'\[\s*(\d+)/87\] N=\s*(\d+)  tensor: \d+ gens \d+ edges -> (\d+) gens (\d+) edges (\d+) terms')


def native_order(pd, paths, creator, moves):
    source = json.dumps([pd[i] for i in paths])
    link = creator.enterPDCode(source, 'target', True, None, None).chosenLink()
    native = moves.freeOfOne(link)
    shift = int(min(min(x) for x in pd) == 0)
    indices = {tuple(row): i for i, row in enumerate(pd)}
    order = [indices[tuple(int(v)-shift for v in native.getPath(i))] for i in range(native.crossingLength())]
    assert sorted(order) == list(range(len(pd)))
    return order, list(map(int,native.totalGirthArray()))


def probes(pd, raw, candidates, exe, cap):
    with tempfile.TemporaryDirectory(prefix='esd-trace11-score-') as tmp:
        tmp = Path(tmp)
        diagram = tmp/'pd.json'
        diagram.write_text(raw)
        for sample in candidates:
            order = tmp/'rows.txt'
            order.write_text(' '.join(map(str,sample['order'])))
            log = tmp/'log'
            with log.open('wb') as output:
                start = time.monotonic()
                child = subprocess.Popen([str(exe),str(diagram),'2','--order',str(order),'--verbose'],
                                         stdout=output, stderr=subprocess.STDOUT)
                peak = 0
                status = 'early exit'
                while child.poll() is None:
                    peak = max(peak,resident_size(child.pid) or 0)
                    if peak > 600*1024**2 or time.monotonic()-start >= cap:
                        status = 'prefix memory cap' if peak > 600*1024**2 else 'prefix time cap'
                        child.kill()
                        child.wait()
                        break
                    time.sleep(.04)
            rows = [list(map(int,m.groups())) for m in PREFIX.finditer(log.read_text())]
            if not rows:
                raise RuntimeError(log.read_text()[-1000:])
            sample.update(prefix_rows=rows, status=status, peak_bytes=peak, elapsed_s=round(time.monotonic()-start,2))
            print(sample['kind'],sample['girth'],rows[-1],peak,flush=True)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    for name in ('jar','jvm','fasts'):
        parser.add_argument('--'+name,type=Path,required=True)
    parser.add_argument('--seconds',type=int,default=12)
    args=parser.parse_args()
    pd=json.loads((CODEX.parent/'claude/esd_friends/out/pipeline_18nh98198.json').read_text())['11']['pd']
    n=len(pd)
    assert n==87
    raw=json.dumps(pd)+'\n'
    original_hash=hashlib.sha256(raw.encode()).hexdigest()
    assert original_hash=='5ee8d07fd0db9432bd249c4001eccb2fd29a504390d0f2dd6ad3c5dc14de9b57'
    jpype.startJVM(str(args.jvm),'-Xmx128m','-Djava.awt.headless=true',classpath=[str(args.jar)])
    creator=jpype.JClass('knotjob.links.LinkCreator')
    moves=jpype.JClass('knotjob.links.Reidemeister')
    rng=random.Random(1898198)
    indices=list(range(n))
    raw_order,raw_widths=native_order(pd,indices,creator,moves)
    def row(kind,order,widths):
        return dict(kind=kind,order=order,girth=max(widths),widths=widths)
    baseline=row('original',raw_order,raw_widths)
    masks=[sum(1 << e for e in cross) for cross in pd]
    opposite=[{(1 << a) | (1 << c), (1 << b) | (1 << d)} for a,b,c,d in pd]
    sign=[1 if (d+1)%(2*n)==b else -1 for a,b,c,d in pd]
    pool=[]
    for step in range(1150):
        remaining=indices.copy()
        rng.shuffle(remaining)
        cut=0
        ords=[]
        widths=[]
        while remaining:
            def rank(i):
                overlap=masks[i] & cut
                return 0 if overlap in opposite[i] else overlap.bit_count()
            i=max(remaining,key=rank)
            remaining.remove(i)
            ords.append(i)
            cut ^= masks[i]
            widths.append(cut.bit_count())
        pool.append(row('sample',ords,widths))
    def cost(x):
        return sum(3**w for w in x['widths'])
    select=[baseline]
    def choose(kind,key):
        choices=(p for p in pool if all(p['order'][0]!=u['order'][0] for u in select))
        entry=min(choices,key=key)
        checked, widths=native_order(pd,entry['order'],creator,moves)
        assert entry['order']==checked and entry['widths']==widths
        select.append(dict(entry,kind=kind))
    choose('width',lambda p:(p['girth'],cost(p)))
    choose('small early prefix',lambda p:(max(p['girth'],20),max(p['widths'][:35]),sum(3**w for w in p['widths'][:45]),cost(p)))
    choose('positive early prefix',lambda p:(max(p['girth'],18),-sum(sign[i] for i in p['order'][:28]),cost(p)))
    choose('negative early prefix',lambda p:(max(p['girth'],18),sum(sign[i] for i in p['order'][:28]),cost(p)))
    choose('small central cut',lambda p:(max(p['girth'],18),sum(3**w for w in p['widths'][24:57]),cost(p)))
    choose('small late cut',lambda p:(max(p['girth'],18),sum(3**w for w in p['widths'][45:75]),cost(p)))
    probes(pd,raw,select,args.fasts,args.seconds)
    # Fixed-time throughput; for equal progress prefer the smaller residual term count.
    def score(s):
        last=s['prefix_rows'][-1]
        return (last[0],-last[-1],-s['peak_bytes'])
    winner=max(select,key=score)
    best=[pd[i] for i in winner['order']]
    assert sorted(best)==sorted(pd)
    checked,_=native_order(pd,winner['order'],creator,moves)
    assert checked==winner['order']
    (HERE/'best.json').write_text(json.dumps(best)+'\n')
    report=dict(source_sha256=original_hash,source='pipeline_18nh98198.json#11',seed=1898198,
                pool=len(pool),prefix_seconds=args.seconds,fasts_sha256=hashlib.sha256(args.fasts.read_bytes()).hexdigest(),
                winner=winner['kind'],trials=select)
    (HERE/'prefixes.json').write_text(json.dumps(report,indent=1)+'\n')


if __name__=='__main__':
    main()
