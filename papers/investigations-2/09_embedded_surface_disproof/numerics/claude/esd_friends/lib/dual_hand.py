"""Handedness of torus-knot dual curves m by their lens space surgeries (a nontrivial fundamental group that SnapPy
presents with one generator), in the peripheral basis (meridian, Seifert longitude) of S^3 - m with the orientation
inherited from the S^3 containing K.  For T(2,3): slope +5 cyclic <=> right-handed (positive, tau = +1)."""
import os as _os
ROOT = _os.environ.get('ESD_ROOT', _os.path.dirname(_os.path.dirname(_os.path.abspath(__file__))))

import sys, json, glob
import snappy
def cyclic(M, slope):
    T = M.copy(); T.dehn_fill(slope)
    G = T.fundamental_group(); return G.num_generators() <= 1
for n in sys.argv[1:]:
    f = sorted(glob.glob(ROOT + '/out/pilot/friends_%s_L*.json' % n) + glob.glob(ROOT + '/out/friends_%s_L5.0.json' % n))[-1]
    d = json.load(open(f)); recs = d['records'] if isinstance(d, dict) else d; seen = set()
    for r in recs:
        if r.get('status') != 'FRIEND' or r['m_unknot']: continue
        key = (round(r['X_volume'], 4), r['k'][0])
        if key in seen: continue
        seen.add(key)
        Yu = snappy.Manifold(r['Y_isosig']); Mm = Yu.copy(); Mm.dehn_fill((1, 0), 0); Mm = snappy.Manifold(Mm.filled_triangulation())
        a = r['m_longitude'][0]
        res = {f_: cyclic(Mm, (a + f_, 1)) for f_ in (5, -5, 7, -7, 9, -9, 11, -11)}
        print(n, 'idx', r['index'], 'vol %.4f' % r['X_volume'], 'k', r['k'][0], 'group', Mm.fundamental_group().relators(),
              'cyclic surgeries at framings', [f_ for f_ in res if res[f_]], flush=True)
