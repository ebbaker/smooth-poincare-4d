"""Cofacial m minus upper handle slide; compare its actual meridional quartet."""
from collections import Counter
from hashlib import sha256
from pathlib import Path
import json
import runpy

HERE=Path(__file__).resolve().parent
K=runpy.run_path(str(HERE/'e124_unit_pair_replay.py'))
SOURCE=K['SOURCE']
read=runpy.run_path(str(SOURCE.parent.parent/'row1_dot_boundary/replay.py'))
QUAD=((3,2),(95,2),(97,3),(43,1))
M_PORT=(3,2)
G_PORT=(97,3)


def enter_in_printed_order(word,port,mate):
    if port in word:
        return port
    assert mate[port] in word
    return mate[port]


def cut_after_midpoint(word,arrival):
    j=word.index(arrival)
    return word[j:]+word[:j]


def slide(data, diagram, m_port, g_port, face):
    words=diagram.words
    assert m_port in face and g_port in face
    assert diagram.slots()[m_port]==3 and diagram.slots()[g_port]==4
    assert (m_port in words[3])!=(g_port in words[4])
    assert len({x for x,s in words[4]})==len(words[4])
    reverse_g=tuple((x,(s+2)%4) for x,s in reversed(words[4]))
    m= cut_after_midpoint(words[3],enter_in_printed_order(words[3],m_port,diagram.mate))
    g= cut_after_midpoint(reverse_g,enter_in_printed_order(reverse_g,g_port,diagram.mate))
    colors=['U0','U1','U2','slide']
    cycles=list(words[:3])+[m+g]
    kept=Counter(x for circle in cycles for x,s in circle)
    retained_words=[[d for d in c if kept[d[0]]==2] for c in cycles]
    labels=sorted(c for c,n in kept.items() if n==2)
    incoming={d for c in retained_words for d in c}
    signs=[1 if ((c,0) in incoming)!=((c,1) in incoming) else -1 for c in labels]
    new=data.copy()
    new['ordered_components']=colors
    new['chart_in_raw_slots_and_inherited_printed_arrows']={
        'component_entries_by_live_slot':retained_words,
        'crossing_labels':labels,'crossing_signs':signs}
    owner={d:i for i,c in enumerate(retained_words) for d in c}
    units=[0,0,0]
    for c,s in zip(labels,signs):
        i,j=sorted(k for d,k in owner.items() if d[0]==c)
        if i!=j and j==3:
            units[i]+=s
    assert units==[0,0,2]
    return new


def run():
    assert sha256(SOURCE.read_bytes()).hexdigest()=='ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd'
    data=json.loads(SOURCE.read_bytes())
    diagram=read['Diagram'].read(data['chart_in_raw_slots_and_inherited_printed_arrows'])
    face=next(f for f in diagram.faces(-1) if tuple(f)==QUAD)
    new=slide(data,diagram,M_PORT,G_PORT,face)
    return {'face':face, 'ports':[M_PORT,G_PORT],
            'signed_dot_linking':[0,0,1],'framing':3,
            'four_component_signed_diagram':new['chart_in_raw_slots_and_inherited_printed_arrows'],
            'marked_comparison':K['compare'](new,'U2','slide')}


if __name__=='__main__':
    print(json.dumps(run(),indent=2))
