"""All compatible crossing-free face bands from m to the reversed upper parallel."""
from fractions import Fraction
from pathlib import Path
import json
import runpy

HERE=Path(__file__).resolve().parent
S=runpy.run_path(str(HERE/'e126_framed_slide.py'))


def main():
    input_data=json.loads(S['SOURCE'].read_text())
    diagram=S['read']['Diagram'].read(input_data['chart_in_raw_slots_and_inherited_printed_arrows'])
    slots=diagram.slots()
    marks=input_data['material']

    def foot(port):
        blocked=set()
        for mark in marks:
            if 'edge' not in mark:
                continue
            first,second = map(tuple,mark['edge'])
            frac = Fraction(*mark['fraction_from_first_dart'])
            if port==first and diagram.mate[port]==second:
                blocked.add(frac)
            if port==second and diagram.mate[port]==first:
                blocked.add(1-frac)
        t=next(q for q in (Fraction(1,2),Fraction(1,3),Fraction(2,3),Fraction(1,4)) if q not in blocked)
        return [t.numerator,t.denominator]

    def row(face,a,b):
        quartet=S['slide'](input_data,diagram,a,b,face)
        comp=S['K']['compare'](quartet,'U2','slide')
        return {'face':face,'m_port':a,'g_port':b,'m_fraction':foot(a),
                'g_fraction':foot(b),'marked_comparison':comp}

    results=[]
    for face in diagram.faces(-1):
        for a in face:
            if slots[a]!=3:
                continue
            for b in face:
                if slots[b]==4 and (a in diagram.words[3])!=(b in diagram.words[4]):
                    results.append(row(face,a,b))
    print(json.dumps(results,indent=2))


if __name__=='__main__':
    main()
