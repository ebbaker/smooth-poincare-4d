"""For each friend record: knot types of the two dual curves.
m = the geodesic viewed in S^3 - K   (fill the K-cusp of Y = S^3 - (K u m) by its meridian (1,0));
J = the core of the 0-filling of K viewed in S^3 - K''  (fill the geodesic cusp by its S^3 slope (n,1))."""
import os as _os
ROOT = _os.environ.get('ESD_ROOT', _os.path.dirname(_os.path.dirname(_os.path.abspath(__file__))))

import sys, json
sys.path.insert(0, ROOT + '/lib')
import snappy
from friends import infinite_cyclic
for f in sys.argv[1:]:
    recs = [r for r in json.load(open(f)) if r.get('status') == 'FRIEND']
    for r in recs:
        Yu = snappy.Manifold(r['Y_isosig']); n = r['S3_slopes'][0]
        Mm = Yu.copy(); Mm.dehn_fill((1, 0), 0); Mm = snappy.Manifold(Mm.filled_triangulation())
        MJ = Yu.copy(); MJ.dehn_fill((n, 1), 1); MJ = snappy.Manifold(MJ.filled_triangulation())
        # sanity: filling both gives S^3
        S = Yu.copy(); S.dehn_fill((1, 0), 0); S.dehn_fill((n, 1), 1)
        out = [f.split('/')[-1], 'idx', r['index'], 'k', r['k'], 'm unknot', infinite_cyclic(Mm), 'J unknot', infinite_cyclic(MJ),
               'pi1 trivial for both filled', S.fundamental_group().num_generators() == 0]
        for nm, M in (('m', Mm), ('J', MJ)):
            if not infinite_cyclic(M):
                try: out += [nm, 'vol %.5f' % M.volume(), M.solution_type(), str(M.identify()[:2]), 'group', str(M.fundamental_group())]
                except Exception as e: out += [nm, 'err', str(e)[:60]]
        print(*out, flush=True)
