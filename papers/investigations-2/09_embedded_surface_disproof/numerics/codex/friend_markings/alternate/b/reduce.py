"""Search level III moves of Hexagon diagram 2 for cheaper native KnotJob orders."""
import hashlib
import json
import random
from pathlib import Path
import time

import snappy
from spherogram.links.simplify import possible_type_III_moves, reidemeister_III
from order import scan

HERE = Path(__file__).resolve().parent
start_pd = json.loads((HERE/'input2.json').read_text())
base = snappy.Link(start_pd)
rng = random.Random(110930)
random.seed(110930)
seen = set()
pool = [base]
best = (12,1371493)
start = time.monotonic()
steps = 0
while steps < 220 and time.monotonic()-start < 250:
    steps += 1
    link = rng.choice(pool).copy()
    for _ in range(rng.randint(1,6)):
        choices = possible_type_III_moves(link)
        if not choices:
            break
        reidemeister_III(link,rng.choice(choices))
    link._rebuild()
    if steps % 8 == 0:
        link.backtrack(8)
        link.simplify('global',type_III_limit=25)
    else:
        link.simplify('basic')
    pd = list(map(list, link.PD_code()))
    if len(pd) > 50 or any(len(set(c)) != 4 for c in pd):
        continue
    # The unsigned DT word serves only to skip repeats in this heuristic search.
    key = tuple(map(abs,link.DT_code()[0]))
    if key in seen:
        continue
    seen.add(key)
    pool.append(link)
    for cap in (10,12):
        val,_ = scan(pd,cap)
        if val is not None:
            metric = (cap,val[0])
            if metric < best:
                best=metric
                result = [pd[i] for i in val[1]]
                name = f'trial_{steps:03}.json'
                (HERE/name).write_text(json.dumps(result)+'\n')
                print(steps,len(seen),metric,len(pd),name,flush=True)
            break
(HERE/'reduction_search.json').write_text(json.dumps(dict(steps=steps, distinct_keys=len(seen),
                best=best,seed=110930,elapsed_s=round(time.monotonic()-start,1)),indent=2)+'\n')
