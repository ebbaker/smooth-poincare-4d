import os as _os
ROOT = _os.environ.get('ESD_ROOT', _os.path.dirname(_os.path.dirname(_os.path.abspath(__file__))))
import sys, json, time
sys.setrecursionlimit(200000)
sys.path.insert(0, ROOT + '/lib')
import snappy
from friends import search
tri, cutoff, out = sys.argv[1], float(sys.argv[2]), sys.argv[3]
E = snappy.Manifold(tri)
recs = search(E, cutoff)
json.dump(recs, open(out, 'w'), indent=0)
fr = [r for r in recs if r['status'] == 'FRIEND']
print('TOTAL geodesics', len(recs), 'generators', sum(1 for r in recs if abs(r['class']) == 1), 'friend hits', len(fr), flush=True)
vols = sorted(set(round(r['X_volume'], 6) for r in fr))
print('distinct friend volumes', vols, flush=True)
