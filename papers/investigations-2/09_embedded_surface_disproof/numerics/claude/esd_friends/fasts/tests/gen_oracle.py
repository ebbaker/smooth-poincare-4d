"""Generate the validation set and oracle s-values (khoca, via /home/claude/work/lib/kh.py).

Writes tests/oracle.json incrementally: a list of records
  {name, kind, crossings, writhe, pd, s: {"2": .., "3": .., "5": ..}}
kind in {rolfsen, ht, mirror, consum, scramble}.  Run with the venv python, niced.
"""
import os as _os
ROOT = _os.environ.get('ESD_ROOT', _os.path.dirname(_os.path.dirname(_os.path.dirname(_os.path.abspath(__file__)))))

import sys, json, random, time, os
sys.path.insert(0, ROOT + '/lib')
import snappy
from kh import s_invariant

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'oracle.json')
FIELDS = [2, 3, 5]
rng = random.Random(20261130)

def pdlist(L):
    return [list(map(int, c)) for c in L.PD_code()]

def rolfsen_names():
    counts = {3: 1, 4: 1, 5: 2, 6: 3, 7: 7, 8: 21, 9: 49, 10: 165}
    return ['%d_%d' % (n, k) for n in range(3, 11) for k in range(1, counts[n] + 1)]

HT_COUNTS = {(11, 'a'): 367, (11, 'n'): 185, (12, 'a'): 1288, (12, 'n'): 888,
             (13, 'a'): 4878, (13, 'n'): 5110, (14, 'a'): 19536, (14, 'n'): 27436,
             (15, 'a'): 85263, (15, 'n'): 168030}
HT_PICK = {(11, 'a'): 30, (11, 'n'): 45, (12, 'a'): 25, (12, 'n'): 45, (13, 'a'): 15,
           (13, 'n'): 45, (14, 'a'): 10, (14, 'n'): 45, (15, 'a'): 8, (15, 'n'): 32}

def ht_names():
    names = ['K14n19265', 'K11n34', 'K11n42', 'K12n242', 'K13n4587', 'K15n1000']
    for key, k in HT_PICK.items():
        n, t = key
        for i in rng.sample(range(1, HT_COUNTS[key] + 1), k):
            nm = 'K%d%s%d' % (n, t, i)
            if nm not in names:
                names.append(nm)
    return names

def oracle(pd):
    out = {}
    for F in FIELDS:
        try:
            out[str(F)] = s_invariant(pd, F)
        except Exception as e:
            out[str(F)] = 'ERROR ' + repr(e)[:200]
    return out

def main():
    recs = []
    if os.path.exists(OUT):
        recs = json.load(open(OUT))
    done = {r['name'] for r in recs}
    base = []  # (name, Link)
    for nm in rolfsen_names() + ht_names():
        base.append((nm, snappy.Link(nm)))
    jobs = []
    for nm, L in base:
        kind = 'rolfsen' if nm[0].isdigit() else 'ht'
        jobs.append((nm, kind, L))
        jobs.append((nm + '_mirror', 'mirror', L.mirror()))
    small = [b for b in base if len(b[1].crossings) <= 10]
    mid = [b for b in base if 11 <= len(b[1].crossings) <= 12]
    for i in range(30):
        (n1, L1) = rng.choice(small)
        (n2, L2) = rng.choice(small + mid)
        if rng.random() < 0.5:
            L2 = L2.mirror(); n2 = n2 + 'm'
        jobs.append(('%s#%s' % (n1, n2), 'consum', L1.connected_sum(L2)))
    for i in range(30):
        (n1, L1) = rng.choice(base[:249] + base[249:249 + 60])
        L = L1.copy()
        if rng.random() < 0.5:
            L = L.mirror(); n1 = n1 + 'm'
        L.backtrack(20)
        jobs.append(('%s_bt%d' % (n1, i), 'scramble', L))
    t0 = time.time()
    for k, (nm, kind, L) in enumerate(jobs):
        if nm in done:
            continue
        pd = pdlist(L)
        t = time.time()
        s = oracle(pd)
        recs.append({'name': nm, 'kind': kind, 'crossings': len(pd), 'writhe': L.writhe(), 'pd': pd, 's': s,
                     'oracle_time': round(time.time() - t, 3)})
        if k % 20 == 0 or kind in ('consum', 'scramble'):
            json.dump(recs, open(OUT + '.tmp', 'w'))
            os.replace(OUT + '.tmp', OUT)
            print(k, len(jobs), nm, len(pd), s, '%.0fs' % (time.time() - t0), flush=True)
    json.dump(recs, open(OUT + '.tmp', 'w'))
    os.replace(OUT + '.tmp', OUT)
    print('DONE', len(recs), '%.0fs' % (time.time() - t0), flush=True)

if __name__ == '__main__':
    main()
