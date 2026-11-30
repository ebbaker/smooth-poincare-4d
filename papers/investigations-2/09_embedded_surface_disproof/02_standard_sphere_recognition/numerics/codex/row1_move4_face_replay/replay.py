"""Independent face-by-face Spherogram replay of the twelve marked moves."""
from hashlib import sha256
from importlib.metadata import version
import json
from pathlib import Path
import runpy

from spherogram.links import simplify
from spherogram.links.links_base import CrossingStrand as Dart

HERE = Path(__file__).resolve().parent
prior = runpy.run_path(str(HERE.parent/'row1_move3_isotopy/replay.py'))
reader, movie = prior['old_check'], prior['movie']
SOURCE = HERE.parent/'row1_upper_common/receipt.json'
WORD = HERE.parent/'row1_move4_faces/receipt.json'
STAGE = HERE.parent/'row1_movie/stage_1.json'


def face_key(darts):
    core = tuple(tuple(dart) for dart in darts)
    return min(core[i:] + core[:i] for i in range(len(core)))


def face_labels(face):
    return [[d.crossing.label, d.strand_index] for d in face]


def move_ports_on_triangle(ports, face):
    # Keep points on exterior stubs, and slide each interior-edge point to the
    # middle edge of the same material strand as its two crossing visits swap.
    (a,i),(b,j),(c,k) = [(d.crossing.label,d.strand_index) for d in face]
    def rotate(d,amount):
        return (d[0],(d[1]+amount)%4)
    old = [(c,k-1),(c,k-2),(a,i-1),(a,i-2),(b,j-1),(b,j-2)]
    new = [(a,i),(b,j+1),(b,j),(c,k+1),(c,k),(a,i+1)]
    border = {rotate(d,0):rotate(e,0) for d,e in zip(old,new)}
    replacements = {**border,**{rotate(d,2):rotate(e,2) for d,e in border.items()}}
    return [replacements.get(d,d) for d in ports]


def port_arrows(link,ports):
    entry = {(d.crossing.label,d.strand_index):s+1
             for s,comp in enumerate(link.link_components) for d in comp}
    return [entry[d] if d in entry else -entry[d[0],(d[1]+2)%4] for d in ports]


def inverse_pair(link, certificate):
    faces = {face_key(face_labels(f)):f for f in link.faces()}
    face = faces[face_key(certificate['face'])]
    heads = {(d.crossing.label,d.strand_index):d for d in face}
    a,b = (heads[tuple(d)] for d in certificate['ports'])
    shift = 0 if b.strand_index in {i for i,_ in b.crossing.directions} else 2
    original = {c.label:c.sign for c in link.crossings}
    assert not set(certificate['new_labels']).intersection(original)
    # Edges are split, but directions at existing crossing darts are fixed.
    starts = [(comp[0].crossing,comp[0].strand_index) for comp in link.link_components]
    simplify.reverse_type_II(link,a,b,*certificate['new_labels'],rebuild=False)
    for c in link.crossings:
        c._clear()
    link._orient_crossings([(c,(i+2)%4) for c,i in starts])
    link._build_components([Dart(c,i) for c,i in starts])
    link._check_crossing_orientations()
    assert all(c.sign==original[c.label] for c in link.crossings if c.label in original)
    assert sum(c.sign for c in link.crossings if c.label not in original)==0
    return shift


def main():
    saved = json.loads(SOURCE.read_text())['move3']
    initial = saved['endpoint']
    candidate = json.loads(WORD.read_text())['witness']
    moves = json.loads(STAGE.read_text())['search']['moves']
    link = reader.diagram(initial)
    signed_input = movie.diagram(link)
    assert signed_input['crossing_signs']==initial['crossing_signs']
    def cycles(word):
        seq=list(map(tuple,word))
        return min(tuple(seq[i:]+seq[:i]) for i in range(len(seq)))
    assert list(map(cycles,signed_input['component_entries_by_live_slot']))==list(
        map(cycles,initial['component_entries_by_live_slot']))
    ports = [tuple(row['actual_near']) for row in saved['ports']]
    original_ports = list(ports)
    arrow_check = port_arrows(link,ports)
    assert arrow_check == [row['near_signed_entry'] for row in saved['ports']]
    source_adjacency = prior['read_diagram'](initial)
    assert [source_adjacency[d] for d in ports] == [tuple(row['endpoint_inside']) for row in saved['ports']]
    series = []
    # The producing rotation system accepts incoming under-dart 0 or 2;
    # Spherogram fixes it at 0. A birth sets this shift for both new labels.
    offsets = {}
    def normalized(dart):
        c,i = dart
        return c,(i+offsets.get(c,0))%4

    for index,(kind,data) in enumerate(candidate['moves'],1):
        if kind == 'inverse mixed RII':
            certificate = dict(data, face=list(map(normalized,data['face'])),
                               ports=list(map(normalized,data['ports'])))
            shift = inverse_pair(link,certificate)
            offsets.update({c:shift for c in data['new_labels']})
        else:
            assert kind in ('pure RIII','mixed RIII')
            matches = [f for f in simplify.possible_type_III_moves(link)
                     if face_key(face_labels(f))==face_key(map(normalized,data))]
            assert len(matches)==1, (index,data,[face_labels(f) for f in simplify.possible_type_III_moves(link) if {c.label for c,_ in f}=={n for n,_ in data}])
            ports = move_ports_on_triangle(ports,matches[0])
            movie.type_three(link,matches[0])
        assert len(set(ports))==12 and port_arrows(link,ports)==arrow_check
        assert link.is_planar() and len(link.link_components)==4
        expected_index = 3 if index==len(candidate['moves']) else 2
        pure = reader.retain(link,[0,1])
        target = reader.diagram(moves[expected_index]['diagram'])
        match = reader.match(pure,target)
        assert reader.compare_arrows(pure,match)==[[0,1],[1,1]]
        assert all(c.sign==b.sign for c,(b,_) in match.items())
        series.append(dict(step=index,kind=kind,crossings=len(link.crossings),
                           pure_stage1_move=expected_index+1))
    joint = movie.diagram(link)
    raw_endpoint = candidate['endpoint']
    raw_edges = prior['read_diagram'](raw_endpoint)
    assert {normalized(d):normalized(e) for d,e in raw_edges.items()}==prior['read_diagram'](joint)
    assert dict(zip(joint['crossing_labels'],joint['crossing_signs'])) == dict(
        zip(raw_endpoint['crossing_labels'],raw_endpoint['crossing_signs']))
    assert list(map(cycles,joint['component_entries_by_live_slot'])) == [
        cycles(map(normalized,word)) for word in raw_endpoint['component_entries_by_live_slot']]
    # Read the next pure move on the chosen finite endpoint without performing it.
    next_triangle = moves[4]['move'][1]
    reverse = {b.label:(c.label,rot) for c,(b,rot) in match.items()}
    labels = {c.label:c for c in link.crossings}
    segments = []
    for n,i in next_triangle:
        c,rot = reverse[n]
        d = Dart(labels[c],(i-rot)%4)
        side = []
        while True:
            side.append(normalized((d.crossing.label,d.strand_index)))
            arrival = d.opposite()
            if all(s in (0,1) for s in arrival.crossing.strand_components):
                break
            d = Dart(arrival.crossing,(arrival.strand_index+2)%4)
        segments.append(side)
    full = prior['read_diagram'](joint)
    transported = [dict(arc=row['arc'],end=row['end'],before=old,
                        after_raw=normalized(d),opposite_raw=normalized(full[d]),
                        signed_component=sgn)
                   for row,old,d,sgn in zip(saved['ports'],original_ports,ports,arrow_check)]
    print(json.dumps(dict(date='2026-11-30',baseline='797cedb6ec4a',
          spherogram=version('spherogram'),inputs_sha256={
              str(p.relative_to(HERE.parent)):sha256(p.read_bytes()).hexdigest() for p in [SOURCE,STAGE,WORD]},
          series=series,previous_move_ports=transported,spherogram_endpoint=joint,raw_to_spherogram_slot_rotations=sorted(offsets.items()),
          all_endpoint_adjacencies_signs_and_arrows_verified=True,
          component_arrow_multipliers=[1,1,1,1],signed_pure_chart=reader.printable_map(match),
          next_stage1_pure_triangle=next_triangle, next_joint_sides=segments),indent=1))


if __name__ == '__main__':
    main()
