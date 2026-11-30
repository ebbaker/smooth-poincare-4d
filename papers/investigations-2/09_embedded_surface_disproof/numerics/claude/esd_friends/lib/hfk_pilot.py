"""tau, nu, epsilon for the knotted-dual friends of ribbon knots (pilot)."""
import os as _os
ROOT = _os.environ.get('ESD_ROOT', _os.path.dirname(_os.path.dirname(_os.path.abspath(__file__))))

import sys, json, glob, os
import snappy
out = {}
for f in sorted(glob.glob(ROOT + '/out/pipeline_pilot_*.json')):
    P = json.load(open(f)); tag = os.path.basename(f)[len('pipeline_pilot_'):-5]
    for i, v in P.items():
        if 'pd' not in v or v['crossings'] > 110: continue
        try:
            h = snappy.Link(v['pd']).knot_floer_homology()
            out[tag + '#' + i] = {'crossings': v['crossings'], 'girth': v['girth'], 'k': v['k'], 's_F2': v.get('s_F2'), 's_F3': v.get('s_F3'),
                                  **{k: h[k] for k in ('tau', 'nu', 'epsilon', 'seifert_genus', 'total_rank')}}
        except Exception as e: out[tag + '#' + i] = 'ERROR ' + repr(e)[:80]
        print(tag + '#' + i, out[tag + '#' + i], flush=True)
json.dump(out, open(ROOT + '/out/hfk_pilot.json', 'w'))
