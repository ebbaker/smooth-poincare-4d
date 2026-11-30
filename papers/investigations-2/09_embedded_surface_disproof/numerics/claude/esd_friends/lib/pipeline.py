"""For friends found by lib/friends.py: build a small-girth diagram with checked orientation, then compute
s over F_2 and F_3 with fasts.  Usage: pipeline.py <friends.json> <tag> <diagram budget s> <time limit s> idx[,idx..] [fields]"""
import os as _os
ROOT = _os.environ.get('ESD_ROOT', _os.path.dirname(_os.path.dirname(_os.path.abspath(__file__))))

import sys, json, time, os, subprocess
sys.path.insert(0, ROOT + '/lib'); sys.path.insert(0, ROOT + '/fasts')
import snappy
from diagrams import friend_exterior
from diagrams2 import search
from fasts import s_fast, FastsError

def orientation_ok(L, X):
    """True iff there is an orientation-preserving isometry L.exterior() -> X taking meridian to +-meridian."""
    isos = None
    for attempt in range(8):
        try:
            M = L.exterior(); B = X.copy()
            for _ in range(attempt): M.randomize(); B.randomize()
            isos = M.is_isometric_to(B, return_isometries=True); break
        except Exception as e:
            continue
    if isos is None: return None
    ok = False
    for iso in isos:
        cm = iso.cusp_maps()[0]
        a, b, c, d = int(cm[0, 0]), int(cm[0, 1]), int(cm[1, 0]), int(cm[1, 1])
        det = a * d - b * c
        # image of the meridian (1,0) is the first column (a, c)
        if det == 1 and abs(a) == 1 and c == 0:
            ok = True
    return ok

if __name__ == '__main__':
    recs = json.load(open(sys.argv[1])); tag = sys.argv[2]; budget = float(sys.argv[3]); tlim = int(sys.argv[4])
    want = [int(x) for x in sys.argv[5].split(',')]
    fields = [int(x) for x in sys.argv[6].split(',')] if len(sys.argv) > 6 else [2, 3]
    out = ROOT + '/out/pipeline_%s.json' % tag
    res = {}
    if os.path.exists(out): res = json.load(open(out))
    byidx = {r['index']: r for r in recs}
    for idx in want:
        r = byidx[idx]; key = str(idx)
        X = friend_exterior(r)
        if key not in res or 'pd' not in res[key]:
            print('== index', idx, 'vol %.6f' % r['X_volume'], 'k', r['k'], 'm_unknot', r['m_unknot'], flush=True)
            # run the diagram search in a child process (exterior_to_link leaks memory when repeated)
            tmp = ROOT + '/out/_tmp_diag_%s_%d.json' % (tag, idx)
            if os.path.exists(tmp): os.unlink(tmp)
            subprocess.run([sys.executable, '-W', 'ignore', ROOT + '/lib/diagrams2.py', sys.argv[1], tmp, str(budget), str(idx)],
                           stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=budget * 3 + 600)
            d = json.load(open(tmp))[str(idx)]
            g, c, q = d['girth'], d['crossings'], d['pd']
            L = snappy.Link(q)
            o = orientation_ok(L, X)
            if o is False:
                Lm = L.mirror(); o2 = orientation_ok(Lm, X)
                print('   orientation: diagram is the mirror; mirrored check', o2, flush=True)
                q = [list(x) for x in Lm.PD_code()]; o = o2
            res[key] = {'index': idx, 'volume': r['X_volume'], 'k': r['k'], 'm_unknot': r['m_unknot'], 'length': r['length'], 'word': r['word'],
                        'S3_slopes': r['S3_slopes'], 'girth': g, 'crossings': c, 'pd': q, 'orientation_checked': o, 'writhe': snappy.Link(q).writhe()}
            json.dump(res, open(out, 'w'))
            print('   diagram: girth', g, 'crossings', c, 'orientation ok', o, flush=True)
        for p in fields:
            fk = 's_F%d' % p
            if fk in res[key] and isinstance(res[key][fk], int): continue
            if res[key]['girth'] >= 15 and not os.environ.get('FORCE_GIRTH'):
                res[key][fk] = 'SKIPPED: girth %d is out of range for this machine' % res[key]['girth']
                json.dump(res, open(out, 'w')); print('   index', idx, fk, res[key][fk], flush=True); continue
            t = time.time()
            try:
                s, info = s_fast(res[key]['pd'], p, timeout=tlim + 120, extra_args=['--time-limit', str(tlim), '--max-mem', '3800'], return_info=True)
                res[key][fk] = s; res[key][fk + '_time'] = round(time.time() - t, 1); res[key][fk + '_details'] = info.get('details')
            except FastsError as e:
                res[key][fk] = 'INCOMPLETE: ' + str(e)[-200:]
            except subprocess.TimeoutExpired:
                res[key][fk] = 'TIMEOUT'
            json.dump(res, open(out, 'w'))
            print('   index', idx, fk, '=', res[key][fk], '(%.0fs)' % (time.time() - t), flush=True)
