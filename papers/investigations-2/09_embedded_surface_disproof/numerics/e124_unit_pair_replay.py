"""Independently compare colored abelian chain matrices before a dotted-disk move."""
from itertools import product
from pathlib import Path
from hashlib import sha256
import json

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / '02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json'
ORDER = ['U0','U1','U2']


def presentation(chart, keep):
    raw = chart['chart_in_raw_slots_and_inherited_printed_arrows']
    signs = dict(zip(raw['crossing_labels'], raw['crossing_signs'], strict=True))
    cycles = dict(zip(chart['ordered_components'], raw['component_entries_by_live_slot'], strict=True))
    branch_count = dict.fromkeys(signs, 0)
    for name in keep:
        for label, _ in cycles[name]:
            branch_count[label] += 1
    owners, incoming, outgoing, over = {}, {}, {}, {}
    for name in keep:
        visits = [(c,k) for c,k in cycles[name] if branch_count[c] == 2]
        unders = [c for c,k in visits if k in (0,2)]
        if not unders:
            marker = -1 - chart['ordered_components'].index(name)
            owners[marker] = name
        arc = unders[-1] if unders else marker
        for label, slot in visits:
            if slot % 2:
                over[label] = arc
            else:
                incoming[label] = arc
                outgoing[label] = arc = label
                owners[arc] = name
    equations = []
    for c in sorted(incoming):
        y,x,z=over[c],incoming[c],outgoing[c]
        e=signs[c]
        equations.append([(y,-e),(x,1),(y,e),(z,-1)])
    return owners, equations


def twisted_dimension(presentation, chi, prime):
    owners, words = presentation
    keys = sorted(owners)
    pivots = {}
    for word in words:
        row=dict.fromkeys(keys,0)
        value=1
        for g, direction in word:
            ch=chi[owners[g]]
            if direction == 1:
                row[g]=(row[g]+value)%prime
                value=value*ch%prime
            else:
                value=value*pow(ch,-1,prime)%prime
                row[g]=(row[g]-value)%prime
        assert value == 1
        for col in keys:
            coeff=row[col]
            if not coeff:
                continue
            if col not in pivots:
                inv=pow(coeff,-1,prime)
                pivots[col]={j:a*inv%prime for j,a in row.items() if a}
                break
            for j,a in pivots[col].items():
                row[j]=(row[j]-coeff*a)%prime
    return len(keys)-len(pivots)-int(any(val!=1 for val in chi.values()))


def compare(chart, dot, framed):
    names=ORDER+[framed]
    actual=presentation(chart,names)
    base, relations=presentation(chart,[n for n in names if n!=dot])
    y=next(g for g in sorted(base) if base[g]==framed)
    new=max(base)+1
    control=({**base,new:dot},relations+[[(new,1),(y,1),(new,-1),(y,-1)]])
    for p in (3,5,7):
        for v in product(range(1,p),repeat=len(names)):
            char=dict(zip(names,v))
            source=twisted_dimension(actual,char,p)
            target=twisted_dimension(control,char,p)
            if source!=target:
                return dict(dot=dot, framed=framed, names=names, prime=p, values=v,
                            dimensions=[source,target], generators=[len(actual[0]),len(control[0])])
    return dict(dot=dot,framed=framed,finite_scan='equal over F3,F5,F7')


if __name__=='__main__':
    assert sha256(SOURCE.read_bytes()).hexdigest()=='ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd'
    chart=json.loads(SOURCE.read_text())
    for dot,framed in [('U2','gamma_u'),('U0','gamma_u'),('U0','m'),('U0','gamma_l'),('U1','gamma_l')]:
        print(json.dumps(compare(chart,dot,framed)))
