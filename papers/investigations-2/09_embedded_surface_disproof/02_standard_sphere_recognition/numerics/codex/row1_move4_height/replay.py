"""Carry the marked fourth interstage move by a height-dependent ambient isotopy."""
from collections import defaultdict
from fractions import Fraction as F
from hashlib import sha256
import importlib.util
from itertools import combinations
import json
from pathlib import Path

from spherogram import Link
from spherogram.links.links_base import Crossing, CrossingStrand

HERE = Path(__file__).resolve().parent
source_file = HERE.parent / 'row1_upper_common/receipt.json'
stage_file = HERE.parent / 'row1_movie/stage_1.json'
spec = importlib.util.spec_from_file_location('move3_chart', HERE.parent/'row1_move3_isotopy/replay.py')
chart = importlib.util.module_from_spec(spec)
spec.loader.exec_module(chart)

FIXED = {
    'L': [(-8,-8), (8,8)],
    'R': [(-8,8), (8,-8)],
    'P': [(-16,-1), (16,-1)],
    'T': [(-2,-8), (F(13,4),F(-11,4)), (16,F(-11,4))],
    'V': [(2,-8), (F(21,4),F(-19,4)), (16,F(-19,4))],
}
OLD = {'HL':36, 'HR':29, 'HT':37, 'HV':28, 'LP':15, 'LQ':23, 'LR':14,
       'PR':18, 'QR':17, 'QT':21, 'RT':5, 'RV':8}
BOUNDARY = ((36,1), (14,0), (29,1))


def heights(name, x):
    if name == 'Q':
        return min(3, max(-3, 4*(x-3)))
    return {'H':0, 'L':-2, 'R':2, 'T':-1, 'V':1, 'P':3}[name]


def displacement(x):
    return min(8, max(0, F(4,5)*(14-abs(x))))


def patch(time):
    # b(y)=1 on both original levels y=-6,-4. The height cutoff has support |z|<1/2.
    high = [(x, -6 + time*displacement(x)) for x in [-16,-14,-4,4,14,16]]
    # Suppress collinear subdivisions at time zero to avoid a false vertex at crossings.
    core = [(x, -4 + time*displacement(x)*max(0, 1-2*abs(heights('Q', x))))
            for x in [-16,F(23,8),3,F(25,8),16]]
    if time == 0:
        high, core = [high[0],high[-1]], [core[0],core[-1]]
    return {**FIXED, 'H':high, 'Q':core}


def records(time):
    """For each pair of arcs return its intersections ordered west to east."""
    arcs = patch(time)
    hits = defaultdict(list)
    for a,b in combinations(sorted(arcs),2):
        for p,p1 in zip(arcs[a],arcs[a][1:]):
            for q,q1 in zip(arcs[b],arcs[b][1:]):
                v,w = chart.delta(p,p1),chart.delta(q,q1)
                offset = chart.delta(p,q)
                den = chart.det(v,w)
                if not den:
                    assert chart.det(offset,v) or max(p[0],q[0]) > min(p1[0],q1[0])
                    continue
                t,u = F(chart.det(offset,w),den), F(chart.det(offset,v),den)
                if 0 <= t <= 1 and 0 <= u <= 1:
                    assert 0 < t < 1 and 0 < u < 1, (a,b,time,p,q)
                    x,y = p[0]+t*v[0],p[1]+t*v[1]
                    ha,hb = heights(a,x),heights(b,x)
                    assert ha != hb, (a,b,x,y)
                    under,over,turn = (a,b,den) if ha < hb else (b,a,-den)
                    hits[a+b].append((x,y,under,over,1 if turn>0 else -1))
    return {pair:sorted(rows) for pair,rows in sorted(hits.items())}


def layout(time, directions=None):
    hits = records(time)
    # On pairs with a surviving fixed crossing use its stationary position;
    # on a moving pair with a single intersection use its original name.
    # Other names are allocated in lexicographic pair order, west to east.
    next_new = 49
    coordinates, pair_labels = {}, {}
    chains = defaultdict(list)
    old_hits = records(0) if time else hits
    assert set(old_hits) == set(OLD)
    for pair,rows in hits.items():
        labels = []
        for x,y,under,over,turn in rows:
            if pair in OLD and (len(rows)==1 or (x,y)==old_hits[pair][0][:2]):
                label = OLD[pair]
            else:
                label, next_new = next_new, next_new+1
            assert label not in coordinates and (x,y) not in coordinates.values()
            coordinates[label] = (x,y)
            labels.append(label)
            slot = 2 if directions and directions[under] == 1 else 0
            chains[under].append((x,label,slot))
            chains[over].append((x,label,(slot+turn)%4))
        pair_labels[pair] = labels
    assert set(OLD.values()).issubset(coordinates)
    return {name:sorted(chain) for name,chain in chains.items()},coordinates,pair_labels


def main():
    source = json.loads(source_file.read_text())['move3']['endpoint']
    moves = json.loads(stage_file.read_text())['search']['moves']
    full = chart.read_diagram(source)
    arrows = {tuple(d):slot for slot,comp in enumerate(source['component_entries_by_live_slot']) for d in comp}
    initial, xy, old_labels = layout(0)
    inside, ports = chart.halfedge_graph(initial)
    rotations = {}
    for (c,i),(b,_) in inside.items():
        possible, = [k for k in (0,2) if full[c,(i+k)%4][0] == b]
        assert rotations.setdefault(c,possible) == possible
    def align(d):
        return d[0],(d[1]+rotations[d[0]])%4
    assert all(full[align(a)]==align(b) for a,b in inside.items())
    exterior = {key:full[align(d)] for key,d in ports.items()}
    assert len(exterior) == len(set(exterior.values())) == 14
    assert all(d[0] not in xy for d in exterior.values())
    directions,slots = {},{}
    for name,chain in initial.items():
        (direction,slot), = {(1 if align((c,j)) not in arrows else -1,
                              arrows.get(align((c,j)),arrows.get(align((c,(j+2)%4)))))
                             for _,c,j in chain}
        directions[name],slots[name] = direction,slot
    initial,_,_ = layout(0,directions)
    checked, checked_ports = chart.halfedge_graph(initial)
    assert all(full[a]==b for a,b in checked.items())
    assert checked_ports=={key:align(d) for key,d in ports.items()}

    final, final_xy, new_labels = layout(1,directions)
    adjacency, final_ports = chart.halfedge_graph(final)
    for port,d in final_ports.items():
        outside = exterior[port]
        adjacency[d],adjacency[outside] = outside,d
    adjacency.update({a:b for a,b in full.items() if a[0] not in xy and b[0] not in xy})
    crossings = {c:Crossing(c) for c in sorted({c for c,_ in adjacency})}
    for (a,i),(b,j) in adjacency.items():
        assert adjacency[b,j] == (a,i)
        crossings[a][i] = crossings[b][j]
    link = Link(list(crossings.values()),build=False)
    starts = [next((crossings[c],i) for c,i in comp if c not in xy)
              for comp in source['component_entries_by_live_slot']]
    link._orient_crossings([(c,(i+2)%4) for c,i in starts])
    link._build_components([CrossingStrand(c,i) for c,i in starts])
    link._check_crossing_orientations()
    assert link.is_planar() and len(link.link_components)==4
    result = chart.movie.diagram(link)
    after_arrows = {tuple(d):slot for slot,comp in enumerate(result['component_entries_by_live_slot']) for d in comp}
    assert {d:s for d,s in arrows.items() if d[0] not in xy} == {
        d:s for d,s in after_arrows.items() if d[0] not in final_xy}
    for name,chain in final.items():
        for _,c,j in chain:
            incoming = (j + (2 if directions[name]==1 else 0))%4
            assert after_arrows[c,incoming]==slots[name]
    pure = chart.old_check.retain(link,[0,1])
    mapping = chart.old_check.match(pure,chart.old_check.diagram(moves[3]['diagram']))
    assert chart.old_check.compare_arrows(pure,mapping)==[[0,1],[1,1]]
    assert all(c.sign==b.sign for c,(b,_) in mapping.items())
    def string_points(points):
        return {c:list(map(str,p)) for c,p in sorted(points.items())}
    print(json.dumps(dict(date='2026-11-30',baseline='797cedb6ec4a',
        inputs_sha256={str(p.relative_to(HERE.parent)):sha256(p.read_bytes()).hexdigest()
                       for p in [source_file,stage_file]},
        triangle=BOUNDARY, source_xy=string_points(xy), endpoint_xy=string_points(final_xy),
        labels_by_pair_before=old_labels, labels_by_pair_after=new_labels,
        arcs={s:dict(increasing_x_arrow=directions[s],slot=slots[s],
                     outside_darts=[exterior[s,'-'],exterior[s,'+']],
                     before=[c for _,c,_ in initial[s]],after=[c for _,c,_ in final[s]])
              for s in sorted(initial)},
        joint_after_move4=result, signed_pure_chart=chart.old_check.printable_map(mapping),
        pure_slot_images_and_arrows=chart.old_check.compare_arrows(pure,mapping),
        framings_by_attaching_slot={'2':3,'3':0}),indent=1))


if __name__ == '__main__':
    main()
