"""Integer Laurent bracket on the actual surviving pair and its Hopf control."""
from collections import Counter
from itertools import product
from math import comb
from pathlib import Path
import json
import runpy

HERE=Path(__file__).resolve().parent
F=runpy.run_path(str(HERE/'e133_all_face_pairs.py'))
S=F['S']


def restrict(words,signs):
    counts=Counter(c for w in words for c,_ in w)
    labels={c for c,n in counts.items() if n==2}
    cycles=[tuple(d for d in w if d[0] in labels) for w in words]
    arcs=[((x,(s+2)%4),dest) for w in cycles for (x,s),dest in zip(w,w[1:]+w[:1])]
    return S['read']['Diagram'].from_edges(arcs,{c:signs[c] for c in labels},cycles)


def decrease(d):
    moves=[]
    while True:
        faces=[f for f in d.faces(-1) if len(f)==1 or
               (len(f)==2 and f[0][0]!=f[1][0] and
                sum(d.signs[x] for x,_ in f)==0 and
                sorted(s%2 + d.mate[x,s][1]%2 for x,s in f)==[0,2])]
        if not faces:
            return d,moves
        f=min(faces,key=lambda t:(len(t),t))
        labels={x for x,_ in f}
        moves.append(f)
        d=d.rebuild([tuple(v for v in w if v[0] not in labels) for w in d.words],
                    {x:s for x,s in d.signs.items() if x not in labels})


def jones(d):
    """A smoothing pairs (0,1),(2,3); B pairs (0,3),(1,2)."""
    labels=sorted(d.signs)
    writhe=sum(d.signs.values())
    out=Counter()
    for choices in product((0,1),repeat=len(labels)):
        smooth={}
        for c,b in zip(labels,choices):
            for i,j in (((0,3),(1,2)) if b else ((0,1),(2,3))):
                smooth[c,i]=(c,j)
                smooth[c,j]=(c,i)
        todo=set(smooth)
        loops=sum(not w for w in d.words)
        while todo:
            loops+=1
            v=next(iter(todo))
            while v in todo:
                todo.remove(v)
                v=smooth[v]
                todo.remove(v)
                v=d.mate[v]
        power=loops-1
        base=len(labels)-2*sum(choices)-3*writhe
        sign=(-1)**((power+writhe)%2)
        for j in range(power+1):
            out[base+2*power-4*j]+=sign*comb(power,j)
    return {i:v for i,v in sorted(out.items()) if v}


def main():
    data=json.loads(S['SOURCE'].read_bytes())
    orig=S['read']['Diagram'].read(data['chart_in_raw_slots_and_inherited_printed_arrows'])
    q,lk=F['quartet'](data,orig,3,5,(51,1),(140,2),1)
    assert lk==[0,1,0]
    raw=q['chart_in_raw_slots_and_inherited_printed_arrows']
    signs=dict(zip(raw['crossing_labels'],raw['crossing_signs']))
    cycles=raw['component_entries_by_live_slot']
    full=restrict([cycles[1],cycles[3]],signs)
    pair,movie=decrease(full)
    core,_=decrease(restrict([cycles[3]],signs))
    hopf,_=decrease(restrict([orig.words[1],orig.words[5]],orig.signs))
    assert sorted(hopf.signs.values())==[1,1]
    curl=restrict([[(1,0),(1,3)]],{1:1})
    assert jones(curl)=={0:1}
    actual=jones(pair)
    meridian=Counter()
    core_poly, hopf_poly=jones(core),jones(hopf)
    for a,u in core_poly.items():
        for b,v in hopf_poly.items():
            meridian[a+b]+=u*v
    meridian={i:v for i,v in sorted(meridian.items()) if v}
    return dict(parameter='A, t=A^(-4)',pair_crossings_initial=len(full.signs),
                reducing_faces=movie,pair_crossings=len(pair.signs),positive_curl=jones(curl),
                core=core_poly,positive_hopf=hopf_poly,actual_pair=actual,positive_meridian_control=meridian)

if __name__=='__main__':
    print(json.dumps(main(),indent=2))
