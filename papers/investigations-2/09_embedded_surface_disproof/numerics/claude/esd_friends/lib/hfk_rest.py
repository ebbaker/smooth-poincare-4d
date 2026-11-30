import os as _os
ROOT = _os.environ.get('ESD_ROOT', _os.path.dirname(_os.path.dirname(_os.path.abspath(__file__))))
import sys, json, time, signal
import snappy
class TO(Exception): pass
def handler(s, f): raise TO()
signal.signal(signal.SIGALRM, handler)
jobs = []
P = json.load(open(ROOT + '/out/pipeline_17nh10647.json'))
for i in ('20', '1019'): jobs.append(('17nh_0010647#' + i, P[i]['pd']))
d = json.load(open(ROOT + '/bands/runs/diagram_17nh10647_1127.json'))
jobs.append(('17nh_0010647#1127', d['1127']['pd']))
P = json.load(open(ROOT + '/out/pipeline_18nh98198.json'))
for i in ('11', '591'): jobs.append(('18nh_00098198#' + i, P[i]['pd']))
L = json.load(open(ROOT + '/out/friend_diagrams_K0_L5.0.json'))
L = {str(r['index']): r for r in L} if isinstance(L, list) else L
for i in ('104', '88', '166', '164'): jobs.append(('16n68278#' + i, L[i]['pd']))
out = json.load(open(ROOT + '/out/hfk_friends.json'))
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
