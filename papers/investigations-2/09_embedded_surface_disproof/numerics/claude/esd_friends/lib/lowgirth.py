"""Longer search for a small-girth diagram of one friend, in short-lived processes with different starting triangulations.
Usage: lowgirth.py <friends list json> <index> <out json> <seconds per run> <seed> [seed ...]"""
import os as _os
ROOT = _os.environ.get('ESD_ROOT', _os.path.dirname(_os.path.dirname(_os.path.abspath(__file__))))

import sys, json, os, subprocess
ROOTDIR = ROOT + ''
if len(sys.argv) > 1 and sys.argv[1] == '--child':
    sys.path.insert(0, ROOTDIR + '/lib')
    import snappy, random
    from diagrams import friend_exterior
    from diagrams2 import search
    recs = json.load(open(sys.argv[2])); idx = int(sys.argv[3]); budget = float(sys.argv[5]); seed = int(sys.argv[6])
    r = [x for x in recs if x['index'] == idx][0]
    X = friend_exterior(r)
    for _ in range(3 * seed): X.randomize()
    b = search(X, budget, open(os.devnull, 'w'), target=11)
    if b is not None:
        (g, c), q = b
        print(json.dumps({'seed': seed, 'girth': g, 'crossings': c, 'pd': q}))
    sys.exit(0)
recs, idx, out, sec = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4]
best = json.load(open(out)) if os.path.exists(out) else None
for seed in sys.argv[5:]:
    try:
        p = subprocess.run([sys.executable, '-W', 'ignore', __file__, '--child', recs, idx, out, sec, seed], capture_output=True, text=True, timeout=float(sec) * 4 + 300)
        line = [l for l in p.stdout.splitlines() if l.startswith('{')]
        if not line: print('seed', seed, 'no result', p.stderr[-200:], flush=True); continue
        d = json.loads(line[-1])
    except Exception as e:
        print('seed', seed, 'failed', repr(e)[:100], flush=True); continue
    print('seed', seed, 'girth', d['girth'], 'crossings', d['crossings'], flush=True)
    if best is None or (d['girth'], d['crossings']) < (best['girth'], best['crossings']):
        best = d; json.dump(best, open(out, 'w'))
print('BEST', best and (best['girth'], best['crossings']), flush=True)
