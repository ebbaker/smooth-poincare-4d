"""Markdown tables for note 05 from the pilot outputs."""
import os as _os
ROOT = _os.environ.get('ESD_ROOT', _os.path.dirname(_os.path.dirname(_os.path.abspath(__file__))))

import json, glob, os, re
ROOT = ROOT + ''
def knot_key(n):
    a, b = n.split('_'); return (int(a), int(b))
names = sorted({os.path.basename(f)[8:].split('_L')[0] for f in glob.glob(ROOT + '/out/pilot/friends_*_L*.json')}, key=knot_key)
rows = []; krows = []
hf = json.load(open(ROOT + '/out/hfk_pilot.json')) if os.path.exists(ROOT + '/out/hfk_pilot.json') else {}
pipe = {}
for f in glob.glob(ROOT + '/out/pipeline_pilot_*.json'):
    tag = os.path.basename(f)[len('pipeline_pilot_'):-5]; tag = re.sub(r'b$', '', tag)
    for i, v in json.load(open(f)).items(): pipe[(tag, int(i))] = v
for n in names:
    fs = sorted(glob.glob(ROOT + '/out/pilot/friends_%s_L*.json' % n))
    f = fs[-1]; cut = f.split('_L')[-1][:-5]; d = json.load(open(f))
    if d.get('skipped'):
        rows.append('| %s | — | — | — | — | — | 0-surgery not hyperbolic as computed |' % n); continue
    fr = [r for r in d['records'] if r.get('status') == 'FRIEND']
    cls = {}
    for r in fr: cls.setdefault(round(r['X_volume'], 4), []).append(r)
    kn = [v for v, rs in cls.items() if all(not r['m_unknot'] for r in rs)]
    mixed = [v for v, rs in cls.items() if any(not r['m_unknot'] for r in rs) and any(r['m_unknot'] for r in rs)]
    ks = sorted({r['k'][0] for r in fr if r['m_unknot']})
    rows.append('| %s | %s | %.4f | %d | %d | %d | %s |' % (n, cut, d['info']['Z_volume'], len(d['records']), len(fr), len(cls),
                (', '.join('%d' % k for k in ks) or '—')) )
    rows[-1] = rows[-1] + ' %s |' % (('%d knotted-only' % len(kn) if kn else 'none') + (', %d with both' % len(mixed) if mixed else ''))
    for v in sorted(cls):
        rs = [r for r in cls[v] if not r['m_unknot']]
        if not rs: continue
        import snappy
        r0 = rs[0]; Yu = snappy.Manifold(r0['Y_isosig']); Mm = Yu.copy(); Mm.dehn_fill((1, 0), 0); Mm = snappy.Manifold(Mm.filled_triangulation())
        rel = Mm.fundamental_group().relators()
        typ = {'aabbb': 'T(2,3)', 'aaabb': 'T(2,3)', 'aabbbbb': 'T(2,5)', 'aaaaabb': 'T(2,5)'}.get(rel[0] if len(rel) == 1 else '', None)
        if typ is None:
            try: typ = [str(x) for x in Mm.identify()][1].split('(')[0] if abs(Mm.volume()) > 0.5 else 'non-hyperbolic'
            except Exception: typ = 'hyperbolic, vol %.3f' % Mm.volume()
        kk = sorted({r['k'][0] for r in rs})
        best = None
        for r in rs:
            p = pipe.get((n, r['index']))
            if p and 'pd' in p and (best is None or p['crossings'] < best[1]['crossings']): best = (r['index'], p)
        if best:
            i, p = best; h = hf.get('%s#%d' % (n, i)) or hf.get('%sb#%d' % (n, i))
            sv = lambda x: ('0' if x == 0 else (str(x) if isinstance(x, int) else '—'))
            comp = '%d / %d | %s | %s | %s' % (p['crossings'], p['girth'], sv(p.get('s_F2')), sv(p.get('s_F3')),
                                             ('%d, %d, %d' % (h['tau'], h['nu'], h['epsilon'])) if isinstance(h, dict) else '—')
        else: comp = '— | — | — | —'
        krows.append('| %s | %.3f | %.4f | %s | %s | %s | %s |' % (n, min(r['length'][0] for r in rs), v, typ, ', '.join('%+d' % k for k in kk),
                     'yes' if any(r['m_unknot'] for r in cls[v]) else 'no', comp))
T1 = '| knot | cutoff | vol of 0-surgery | geodesics | friend geodesics | classes | framings with unknotted dual | knotted duals |\n|---|---|---|---|---|---|---|---|\n' + '\n'.join(rows)
T2 = '| knot | length | friend volume | dual m | k | also has an unknotted-dual lift | diagram (crossings / girth) | s_F₂ | s_F₃ | τ, ν, ε |\n|---|---|---|---|---|---|---|---|---|---|\n' + '\n'.join(krows)
json.dump({'T1': T1, 'T2': T2}, open(ROOT + '/out/pilot_tables.json', 'w'))
print(T1); print(); print(T2)
