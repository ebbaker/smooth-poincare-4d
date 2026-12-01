"""Meridian-extension test for the slid curve of an original embedded face band."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import json
import runpy

HERE = Path(__file__).resolve().parent
S = runpy.run_path(str(HERE/'e126_framed_slide.py'))
K = S['K']


def quartet(data,diagram,i,j,a,b,orientation):
    circles = diagram.words
    second = circles[j]
    if orientation == -1:
        second = tuple((label,(slot+2)%4) for label,slot in reversed(second))
    def at_foot(word,port):
        return S['cut_after_midpoint'](word,S['enter_in_printed_order'](word,port,diagram.mate))
    joined = at_foot(circles[i],a)+at_foot(second,b)
    words = list(circles[:3])+[joined]
    counts = Counter(label for w in words for label,_ in w)
    labels = sorted(label for label,count in counts.items() if count == 2)
    cycles = [[d for d in word if counts[d[0]]==2] for word in words]
    entries = set(d for c in cycles for d in c)
    signs = [1 if ((label,0) in entries)!=((label,1) in entries) else -1 for label in labels]
    dot_at={label:k for k in range(3) for label,_ in cycles[k]}
    on_slide={label for label,_ in cycles[3]}
    sums=[0,0,0]
    for label,sign in zip(labels,signs):
        if label in dot_at and label in on_slide:
            sums[dot_at[label]] += sign
    lk = [data['raw_printed_linking_matrix'][k][i]+orientation*data['raw_printed_linking_matrix'][k][j]
          for k in range(3)]
    assert sums == [2*v for v in lk]
    return {'ordered_components':['U0','U1','U2','slide'],
            'chart_in_raw_slots_and_inherited_printed_arrows': dict(
                component_entries_by_live_slot=cycles,crossing_labels=labels,crossing_signs=signs)},lk


def main():
    data=json.loads(S['SOURCE'].read_bytes())
    diagram=S['read']['Diagram'].read(data['chart_in_raw_slots_and_inherited_printed_arrows'])
    slots=diagram.slots()
    rows=[]
    for face in diagram.faces(-1):
        for i,j in combinations((3,4,5),2):
            for a in (port for port in face if slots[port]==i):
                for b in (port for port in face if slots[port]==j):
                    orient=1 if (a in diagram.words[i])==(b in diagram.words[j]) else -1
                    chart,incidence=quartet(data,diagram,i,j,a,b,orient)
                    tests=[K['compare'](chart,chart['ordered_components'][dot],'slide')
                           for dot,n in enumerate(incidence) if abs(n)==1]
                    rows.append(dict(face=face,component_pair=[i,j],ports=[a,b],orientation=orient,
                                     signed_incidence=incidence,unit_tests=tests))
    return rows

if __name__=='__main__':
    print(json.dumps(main(),indent=2))
