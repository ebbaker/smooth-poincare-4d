"""Confirm which filling of a Table 11 link is the low-crossing Dunfield-Gong knot: search for a small diagram of each side."""
import os as _os
ROOT = _os.environ.get('ESD_ROOT', _os.path.dirname(_os.path.dirname(_os.path.abspath(__file__))))

import sys, json, time
sys.path.insert(0, ROOT + '/lib')
import snappy
def small_diagram(M, budget):
    best = None; t0 = time.time()
    while time.time() - t0 < budget:
        Y = M.copy(); Y.randomize()
        try: L = Y.exterior_to_link()
        except Exception: continue
        for _ in range(8):
            L.simplify('global'); L.backtrack(20); L.simplify('global')
        if best is None or len(L.crossings) < len(best.crossings): best = L.copy()
        if len(best.crossings) <= 18: break
    return best
if __name__ == '__main__':
    for name in sys.argv[2:]:
        M = snappy.Manifold(ROOT + '/data/%s.tri' % name)
        L = small_diagram(M, float(sys.argv[1]))
        print(name, 'vol %.6f' % M.volume(), 'best crossings', len(L.crossings), 'isometric', L.exterior().is_isometric_to(M), flush=True)
        json.dump([list(c) for c in L.PD_code()], open(ROOT + '/out/side_%s.json' % name, 'w'))
    H = [[28,18,29,17],[3,14,4,15],[1,11,2,10],[7,30,8,31],[29,1,30,0],[16,26,17,25],[8,21,9,22],[33,25,0,24],[26,14,27,13],[15,4,16,5],[11,18,12,19],[12,28,13,27],[22,5,23,6],[31,6,32,7],[20,9,21,10],[19,3,20,2],[23,33,24,32]]
    LH = snappy.Link(H); MH = LH.exterior()
    print('Hexagon PD of 17nh_0010647: crossings', len(LH.crossings), 'vol %.6f' % MH.volume(),
          'isometric to 17nh_0010647a_R0_keep1:', MH.is_isometric_to(snappy.Manifold(ROOT + '/data/17nh_0010647a_R0_keep1.tri')),
          'to b_keep1:', MH.is_isometric_to(snappy.Manifold(ROOT + '/data/17nh_0010647b_R0_keep1.tri')))
