"""Build a diagram for a friend record that has no diagram in the pipeline files (e.g. 17nh10647 index 1127,
whose pipeline diagram step failed).  Uses the record's exterior (isosig + S^3 slope, via lib/diagrams.py
friend_exterior, read-only import) and exterior_to_link on randomized triangulations; run as a short-lived
subprocess.  Usage: make_friend_diagram.py <friends.json> <index> <out.json> <seconds>"""
import os as _os
ROOT = _os.environ.get('ESD_ROOT', _os.path.dirname(_os.path.dirname(_os.path.abspath(__file__))))

import sys, json, time, random
sys.path.insert(0, ROOT + '/lib')
import snappy
from diagrams import friend_exterior

recs = json.load(open(sys.argv[1])); idx = int(sys.argv[2]); out = sys.argv[3]; budget = float(sys.argv[4])
rec = [r for r in recs if r.get('index') == idx and r.get('status') == 'FRIEND'][0]
X = friend_exterior(rec)
random.seed(idx)
best = None; t0 = time.time(); tries = 0
while time.time() - t0 < budget:
    tries += 1
    Y = X.copy(); Y.randomize()
    try:
        L = Y.exterior_to_link()
    except Exception:
        continue
    if L is None or len(L.link_components) != 1:
        continue
    for r in range(6):
        L.simplify('global')
        if best is None or len(L.crossings) < len(best.crossings):
            best = L.copy()
        L = L.copy(); L.backtrack(30)
if best is not None:
    ok = bool(best.exterior().is_isometric_to(X))
    json.dump({str(idx): {'index': idx, 'pd': [list(x) for x in best.PD_code()], 'crossings': len(best.crossings),
                          'iso_check_vs_friend_exterior': ok, 'tries': tries, 'volume': rec.get('X_volume')}},
              open(out, 'w'))
    print('index', idx, 'crossings', len(best.crossings), 'iso', ok, 'tries', tries)
