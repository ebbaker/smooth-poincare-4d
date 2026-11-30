"""Search for diagrams of small girth for a friend exterior (isosig + S^3 slope)."""
import os as _os
ROOT = _os.environ.get('ESD_ROOT', _os.path.dirname(_os.path.dirname(_os.path.abspath(__file__))))

import sys, json, time, random
sys.path.insert(0, ROOT + '/lib')
import snappy
from order import best_order
from diagrams import friend_exterior

def girth_of(pd, tries=60):
    q, key = best_order(pd, tries)
    return key[0], q

def search(X, budget, log=sys.stdout, target=12):
    best = None; t0 = time.time(); n_try = 0
    while time.time() - t0 < budget:
        n_try += 1
        Y = X.copy(); Y.randomize()
        try:
            L = Y.exterior_to_link()
        except Exception as e:
            continue
        if L is None: continue
        cur = L
        for i in range(25):
            C = cur.copy(); C.simplify('global')
            pd = [list(c) for c in C.PD_code()]
            g, q = girth_of(pd)
            key = (g, len(pd))
            if best is None or key < best[0]:
                best = (key, q)
                print('  try', n_try, 'round', i, 'girth', g, 'crossings', len(pd), '(%.0fs)' % (time.time() - t0), file=log, flush=True)
            cur = C.copy(); cur.backtrack(30)
        if best and best[0][0] <= target and time.time() - t0 > budget / 3: break
    return best

if __name__ == '__main__':
    recs = json.load(open(sys.argv[1])); out = sys.argv[2]; budget = float(sys.argv[3]); want = [int(x) for x in sys.argv[4].split(',')]
    res = {}
    try: res = json.load(open(out))
    except Exception: pass
    for r in recs:
        if r['status'] != 'FRIEND' or r['index'] not in want: continue
        X = friend_exterior(r)
        print('index', r['index'], 'vol %.6f' % r['X_volume'], flush=True)
        b = search(X, budget)
        if b is None: continue
        (g, c), q = b
        L = snappy.Link(q)
        ok = None
        for attempt in range(8):       # the kernel's isometry checker sometimes fails; retry on re-triangulations
            try:
                A = L.exterior(); B = X.copy()
                for _ in range(attempt): A.randomize(); B.randomize()
                ok = A.is_isometric_to(B); break
            except RuntimeError:
                continue
        if ok is None:                 # fall back to a numerical comparison, recorded as such
            ok = abs(float(L.exterior().volume()) - float(X.volume())) < 1e-7 and 'volume-only'
        res[str(r['index'])] = {'index': r['index'], 'girth': g, 'crossings': c, 'pd': q, 'iso_check': (ok if isinstance(ok, str) else bool(ok)), 'volume': r['X_volume'], 'k': r['k']}
        json.dump(res, open(out, 'w'))
        print('index', r['index'], 'BEST girth', g, 'crossings', c, 'iso', ok, flush=True)
