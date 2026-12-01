"""Exterior band cobordism rank comparison, before choosing a band."""
from pathlib import Path
from itertools import product
from collections import Counter
import json
import runpy

HERE=Path(__file__).resolve().parent
K=runpy.run_path(str(HERE/'e124_unit_pair_replay.py'))
data=json.loads(K['SOURCE'].read_text())
names=['U0','U1','U2','m','gamma_u']
full=K['presentation'](data,names)
base=K['presentation'](data,[n for n in names if n!='U2'])
out=[]
for p in (3,5):
    differences=Counter()
    witnesses=[]
    for x,y,r,z in product(range(1,p),repeat=4):
        if z==1:
            continue
        char=dict(zip(names,(x,y,r,z,pow(z,-1,p))))
        whole=K['twisted_dimension'](full,char,p)
        smaller=K['twisted_dimension'](base,char,p)
        differences[whole-smaller]+=1
        if abs(whole-smaller)>2:
            witnesses.append({'character':char,'dimensions':[whole,smaller]})
    out.append(dict(prime=p,differences=sorted(differences.items()),exclusions=witnesses))
print(json.dumps(out,indent=2))
