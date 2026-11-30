import os as _os
ROOT = _os.environ.get('ESD_ROOT', _os.path.dirname(_os.path.dirname(_os.path.abspath(__file__))))
import sys, json, time
sys.path.insert(0, ROOT + '/lib')
import snappy, spherogram

def friend_exterior(rec):
    """1-cusped manifold of a friend with meridian (1,0) the S^3 slope and longitude the 0-slope."""
    X = snappy.Manifold(rec['X_isosig'])
    n = rec['S3_slopes'][0]
    X.set_peripheral_curves([[(n, 1), (-1, 0)]])
    T = X.copy(); T.dehn_fill((1, 0))
    assert T.fundamental_group().num_generators() == 0
    T = X.copy(); T.dehn_fill((0, 1))
    assert T.homology().betti_number() == 1
    return X

def best_diagram(X, tries=6, rounds=40, seed=None):
    best = None
    for t in range(tries):
        try:
            L = X.exterior_to_link()
        except Exception as e:
            print('exterior_to_link failed', repr(e)[:100], flush=True); continue
        if L is None: continue
        cur = L
        for i in range(rounds):
            C = cur.copy(); C.simplify('global')
            if best is None or len(C.crossings) < len(best.crossings):
                best = C.copy()
            cur = C.copy(); cur.backtrack(40)
        X = X.copy(); X.randomize()
    return best

if __name__ == '__main__':
    recs = json.load(open(sys.argv[1])); out = sys.argv[2]
    res = []
    seen = {}
    for r in recs:
        if r['status'] != 'FRIEND': continue
        t = time.time()
        X = friend_exterior(r)
        L = best_diagram(X, tries=int(sys.argv[3]) if len(sys.argv) > 3 else 4)
        if L is None:
            print(r['index'], 'no diagram', flush=True); continue
        pd = [list(c) for c in L.PD_code()]
        ok = L.exterior().is_isometric_to(X)
        print(r['index'], 'vol %.6f' % r['X_volume'], 'k', r['k'], 'crossings', len(pd), 'iso check', ok, '(%.0fs)' % (time.time() - t), flush=True)
        res.append({'index': r['index'], 'word': r['word'], 'length': r['length'], 'volume': r['X_volume'], 'k': r['k'], 'S3_slopes': r['S3_slopes'], 'm_unknot': r['m_unknot'], 'crossings': len(pd), 'pd': pd, 'X_isosig': r['X_isosig']})
        json.dump(res, open(out, 'w'))
