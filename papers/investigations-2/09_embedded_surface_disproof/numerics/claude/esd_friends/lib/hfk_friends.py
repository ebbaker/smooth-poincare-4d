"""Knot Floer invariants (tau, nu, epsilon, genus) of the friend diagrams, via SnapPy's knot_floer_homology (Szabo's program)."""
import os as _os
ROOT = _os.environ.get('ESD_ROOT', _os.path.dirname(_os.path.dirname(_os.path.abspath(__file__))))

import sys, json, time, signal
import snappy
class TO(Exception): pass
def handler(s, f): raise TO()
signal.signal(signal.SIGALRM, handler)
jobs = []
P = json.load(open(ROOT + '/out/pipeline_17nh10647.json'))
for i in ('12', '13', '48'): jobs.append(('17nh_0010647#' + i, P[i]['pd']))
P = json.load(open(ROOT + '/out/pipeline_18nh98198.json'))
jobs.append(('18nh_00098198#22', P['22']['pd']))
L = json.load(open(ROOT + '/out/friend_diagrams_K0_L5.0.json'))
L = {str(r['index']): r for r in L} if isinstance(L, list) else L
for i in ('246',): jobs.append(('16n68278#' + i, L[i]['pd']))
G = json.load(open(ROOT + '/out/lowgirth_K0.json'))
jobs.append(('16n68278#35', G['35']['pd'] if isinstance(G['35'], dict) else G['35'][2]))
out = {}
for name, pd in jobs:
    t = time.time(); signal.alarm(int(sys.argv[1]))
    try:
        h = snappy.Link(pd).knot_floer_homology()
        out[name] = {k: h[k] for k in ('tau', 'nu', 'epsilon', 'seifert_genus', 'total_rank', 'fibered', 'L_space_knot')}
    except TO: out[name] = 'TIMEOUT'
    except Exception as e: out[name] = 'ERROR ' + repr(e)[:100]
    signal.alarm(0)
    print(name, len(pd), 'crossings', out[name], '%.0fs' % (time.time() - t), flush=True)
    json.dump(out, open(ROOT + '/out/hfk_friends.json', 'w'))
