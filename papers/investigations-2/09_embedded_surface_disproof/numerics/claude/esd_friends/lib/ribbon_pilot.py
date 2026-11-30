"""Direct counterexample pilot: geodesic friends of small ribbon knots.
For a ribbon knot K every knot K'' with the same 0-surgery is slice in a homotopy 4-ball, so a nonzero slice
obstruction on any friend would be an exotic 4-sphere.  Friends whose dual curve m is unknotted necessarily
have s = 0 (Nakamura / Ren); the informative friends are those with knotted m.
Usage: ribbon_pilot.py <cutoff> name [name ...]"""
import os as _os
ROOT = _os.environ.get('ESD_ROOT', _os.path.dirname(_os.path.dirname(_os.path.abspath(__file__))))

import sys, json, os, time
sys.path.insert(0, ROOT + '/lib'); sys.setrecursionlimit(200000)
import snappy
from friends import search
cutoff = float(sys.argv[1])
for name in sys.argv[2:]:
    out = ROOT + '/out/pilot/friends_%s_L%.1f.json' % (name, cutoff)
    if os.path.exists(out): continue
    t0 = time.time()
    try:
        E = snappy.Manifold(name)
        Z = E.copy(); Z.dehn_fill((0, 1))
        tries = 0
        while 'positively oriented' not in Z.solution_type() and tries < 60:   # look for a geometric triangulation of the filling
            E = snappy.Manifold(name); [E.randomize() for _ in range(1 + tries % 3)]
            Z = E.copy(); Z.dehn_fill((0, 1)); tries += 1
        info = {'knot': name, 'E_volume': float(E.volume()), 'Z_volume': float(Z.volume()), 'Z_solution': Z.solution_type(), 'Z_homology': str(Z.homology())}
        if 'positively oriented' not in Z.solution_type() or float(Z.volume()) < 1.0:
            json.dump({'info': info, 'skipped': 'zero surgery not hyperbolic (as computed)', 'records': []}, open(out, 'w'))
            print(name, 'SKIP', info, flush=True); continue
        log = open(ROOT + '/logs/pilot/%s.log' % name, 'w')
        recs = None
        for attempt in range(6):
            try:
                recs = search(E, cutoff, nmax=12, log=log); break
            except RuntimeError as e:      # e.g. 'The Dirichlet construction failed.': retry on another geometric triangulation
                for _ in range(200):
                    E2 = snappy.Manifold(name); E2.randomize(); Z2 = E2.copy(); Z2.dehn_fill((0, 1))
                    if 'positively oriented' in Z2.solution_type(): E = E2; break
        if recs is None: raise RuntimeError('length spectrum failed on 6 triangulations')
        json.dump({'info': info, 'records': recs}, open(out, 'w'))
        fr = [r for r in recs if r.get('status') == 'FRIEND']
        print(name, 'Zvol %.4f' % info['Z_volume'], 'geodesics', len(recs), 'friends', len(fr),
              [(r['index'], round(r['length'][0], 3), round(r['X_volume'], 4), r['k'], 'U' if r['m_unknot'] else 'KNOTTED') for r in fr],
              '%.0fs' % (time.time() - t0), flush=True)
    except Exception as e:
        print(name, 'ERROR', repr(e)[:200], flush=True)
