"""Rebuild the knots of Dunfield-Gong Table 11 from the DT codes of their super-special RBG links."""
import os as _os
ROOT = _os.environ.get('ESD_ROOT', _os.path.dirname(_os.path.dirname(_os.path.abspath(__file__))))

import sys, json
sys.path.insert(0, ROOT + '/lib')
import snappy
from inputs import TABLE11

def analyse(name):
    dt, r, note = TABLE11[name]
    L = snappy.Link('DT:' + dt)
    comps = [len(c) for c in L.link_components]
    Y = L.exterior()
    out = {'name': name, 'dt': dt, 'r': r, 'note': note, 'components': comps, 'linking': [list(map(int, row)) for row in L.linking_matrix()]}
    # red component: the one linking the other two once each
    lm = L.linking_matrix()
    red = [i for i in range(3) if all(abs(lm[i][j]) == 1 for j in range(3) if j != i)]
    out['red'] = red
    res = {}
    for R in red:
        others = [i for i in range(3) if i != R]
        for keep in others:
            fills = [None] * 3
            for i in range(3):
                fills[i] = (r, 1) if i == R else ((0, 0) if i == keep else (0, 1))
            Z = Y.copy(); Z.dehn_fill(fills)
            F = snappy.Manifold(Z.filled_triangulation())
            T = F.copy(); T.dehn_fill((1, 0))
            s3 = T.fundamental_group().num_generators() == 0
            T = F.copy(); T.dehn_fill((0, 1))
            res[(R, keep)] = {'volume': float(F.volume()), 'tets': F.num_tetrahedra(), 'meridian_S3': s3, 'b1_longitude': T.homology().betti_number(), 'manifold': F}
    return out, res

if __name__ == '__main__':
    for name in sys.argv[1:]:
        out, res = analyse(name)
        print(json.dumps(out))
        for key, v in res.items():
            F = v.pop('manifold')
            ident = F.identify()
            print('  red', key[0], 'keep', key[1], v, [str(x) for x in ident][:3], flush=True)
            F.save(ROOT + '/data/%s_R%d_keep%d.tri' % (name, key[0], key[1]))
