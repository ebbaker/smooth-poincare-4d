"""Two band-core turns pinned to the raw U1 gate of the first lower slide."""
from itertools import product
from pathlib import Path
import json
import runpy

HERE=Path(__file__).resolve().parent
S=runpy.run_path(str(HERE/'e126_framed_slide.py'))
D=S['read']['Diagram']
FIRST=146
GATE=(112,2)
LABELS=tuple(range(FIRST,FIRST+4))


def alter(word,at,inserted):
    j=word.index(at)+1
    return word[:j]+tuple(inserted)+word[j:]


def example(old, dot_under_first):
    # Along U1, the two entrance footprints precede the two returning
    # footprints. In each footprint the two opposite rails have the same level.
    for m_outer,forward in product((True,False),repeat=2):
        outer=(146,149)
        inner=(147,148)
        rail1=outer if m_outer else inner
        rail2=inner if m_outer else outer
        if not forward:
            rail1=rail1[::-1]
        else:
            rail2=rail2[::-1]
        for sign_choices in product((False,True),repeat=4):
            axis={}
            rail={}
            for l,flipped in zip(LABELS,sign_choices):
                low=(l in (146,147))==dot_under_first
                axis[l]=(l,int(not low))
                rail[l]=(l,int(low)+2*flipped)
            words=list(old.words)
            words[1]=alter(words[1],GATE,[axis[l] for l in LABELS])
            words[3]=alter(words[3],(51,3),[rail[l] for l in rail1])
            words[3]=alter(words[3],(143,0),[rail[l] for l in rail2])
            inside={d for w in words for d in w}
            signs={**old.signs,**{l:1 if ((l,0) in inside)!=((l,1) in inside) else -1 for l in LABELS}}
            trial=old.rebuild(words,signs)
            if len(trial.faces(-1))!=138:
                continue
            assert [signs[146]+signs[147],signs[148]+signs[149]]==[0,0]
            assert all(tuple(d for d in w if d[0] not in LABELS)==v for w,v in zip(trial.words,old.words))
            core_link=sum(signs[l] for l in rail1 if rail[l][1]%2==0)
            assert abs(core_link)==1
            return trial,core_link,rail1,rail2
    raise ValueError('No planar untwisted two-rail insertion')


def read_capped(trial):
    sw=trial.words[3]
    self_labels={l for l,_ in sw if sum(d[0]==l for d in sw)==2}
    assert self_labels=={10,16,21}
    start=next(i for i,(l,s) in enumerate(sw) if l in self_labels and s%2==0)
    sw=sw[start:]+sw[:start]
    arc=None
    over={}
    for label,slot in sw:
        if label in self_labels and slot%2==0:
            arc=label
        else:
            over[label]=arc
    axis=trial.words[1]
    index=axis.index((17,0))+1
    path=axis[index:]+axis[:index]
    raw=[(l,trial.signs[l]*over[l]) for l,s in path if not s%2 and l in over]
    reduced=[]
    for _,v in raw:
        if reduced and reduced[-1]==-v:
            reduced.pop()
        else:
            reduced.append(v)
    return raw,reduced


def main():
    meta=json.loads((HERE/'e139_survivor_replay.json').read_text())
    old=D.read(meta['full_slide'])
    assert old.mate[(112,0)]==(116,2)
    old_path,old_red=read_capped(old)
    assert old_red==[10,-21,10] or tuple(old_red)==(10,-21,10)
    result=[]
    for dot_under_first in (True,False):
        trial,k,r1,r2=example(old,dot_under_first)
        path,reduced=read_capped(trial)
        new=[(l,v) for l,v in path if l in LABELS]
        assert [u for u in path if u[0] not in LABELS]==old_path
        assert len(new)==2 and new[0][1]==-new[1][1] and reduced==old_red
        result.append(dict(core_turn=k,axis_gate=[GATE,(116,2)],axis_new_visits=[
            d for d in trial.words[1] if d[0] in LABELS],forward_rail_visits=[
            next(d for d in trial.words[3] if d[0]==l) for l in r1],
            reverse_rail_visits=[next(d for d in trial.words[3] if d[0]==l) for l in r2],
            new_signed_longitude_letters=new,full_faces=len(trial.faces(-1)),
            original_signed_darts=4*len(old.signs),modified_crossings=len(trial.signs),
            reduced_longitude=reduced,meridian=10))
    assert {a['core_turn'] for a in result}=={-1,1}
    print(json.dumps(result,indent=2))


if __name__=='__main__':
    main()
