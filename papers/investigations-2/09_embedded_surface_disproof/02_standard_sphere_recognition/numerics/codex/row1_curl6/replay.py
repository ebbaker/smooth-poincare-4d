"""Lift the next seed curl in two fixed moves and carry its material marks."""

from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import runpy

from spherogram.links import simplify

BASE = Path(__file__).resolve().parent.parent
WORD = BASE / 'row1_move5_faces/receipt.json'
REPLAY = BASE / 'row1_move5_check/receipt.json'
STAGE = BASE / 'row1_movie/stage_1.json'
local = runpy.run_path(str(BASE/'row1_move4_faces/search.py'))
raw = local['raw']
previous = runpy.run_path(str(BASE/'row1_move4_face_replay/replay.py'))
reader, movie = previous['reader'], previous['movie']
CURL = 14


def num(dart):
    return 4*dart[0]+dart[1]


def combine_at_curl(twins, dart, parameter):
    if dart//4 != CURL and twins[dart]//4 != CURL:
        return dart, parameter
    first = dart
    while first//4 == CURL:
        first = twins[first ^ 2]
    path = [first]
    while twins[path[-1]]//4 == CURL:
        path.append(twins[path[-1]] ^ 2)
    assert len(path) == 3
    return first, (path.index(dart) + parameter) / len(path)


def compare(full, marks, signed):
    chart = movie.diagram(signed)
    actual, arrows = raw.initial(chart)
    norm = {d: raw.normalized_slot(marks,d) for d in full}
    assert {norm[d]:norm[e] for d,e in full.items()} == actual
    assert {norm[d]:s for d,s in marks.items()} == arrows
    assert len(marks) // 4 + 2 == len(tuple(raw.walk_faces(full))) and signed.is_planar()
    return chart


def main():
    produced = json.loads(WORD.read_bytes())['witness']
    checked = json.loads(REPLAY.read_bytes())
    movie_steps = json.loads(STAGE.read_bytes())['search']['moves']
    start = produced['endpoint']
    twins, arrows = raw.initial(start)
    link = reader.diagram(checked['endpoint']['spherogram_endpoint'])
    compare(twins,arrows,link)
    rename = {p:j for p,j,rot in produced['stage_to_endpoint_chart']}
    assert all(rot==0 for _,_,rot in produced['stage_to_endpoint_chart'])
    assert movie_steps[5]['move'] == ['RI',5,[5]] and rename[5]==CURL
    face = raw.normalize_triangle(tuple(map(num,[(8,1),(50,2),(14,0)])))
    assert face in [raw.normalize_triangle(f) for f in raw.walk_faces(twins)]
    face_norm = [raw.display(raw.normalized_slot(arrows,d)) for d in face]
    true_face, = [f for f in simplify.possible_type_III_moves(link)
                  if previous['face_labels'](f)==face_norm]
    # Reuse the independent prior review's matching of the six exterior ends
    # and middle subsegments. Use fraction t along each matched directed edge.
    marks = checked['series'][-1]['ports']
    points = [tuple(p['normalized']) for p in marks]
    points = previous['move_ports_on_triangle'](points,true_face)
    moved, directions = raw.type_three(twins,arrows,face)
    movie.type_three(link,true_face)
    middle = compare(moved,directions,link)
    pure_bases = {4*j for j in rename.values()}
    mid_pure = raw.initial(movie_steps[4]['diagram'],rename)
    assert raw.pure_key(moved,directions,pure_bases) == raw.pure_key(*mid_pure,pure_bases)
    curl_face = (4*CURL,)
    assert curl_face in list(raw.walk_faces(moved))
    assert [previous['face_labels'](f) for f in link.faces() if len(f)==1 and f[0].crossing.label==CURL] == [[[CURL,0]]]
    # Remove the now empty loop; the two visits of the seed disappear.
    post = {d:e for d,e in moved.items() if d//4 != CURL and e//4 != CURL}
    stubs = [d for d,e in moved.items() if d//4!=CURL and e//4==CURL]
    assert len(stubs)==2
    raw.connect(post,*stubs)
    post_arrows = {d:a for d,a in directions.items() if d//4!=CURL}
    after, live, split = movie.apply_move(link,['RI',CURL,[CURL]],list(range(4)),[])
    assert live==list(range(4)) and not split
    normalized = compare(post,post_arrows,after)
    active_bases = pure_bases-{4*CURL}
    next_pure = raw.initial(movie_steps[5]['diagram'],rename)
    assert raw.pure_key(post,post_arrows,active_bases) == raw.pure_key(*next_pure,active_bases)
    post_inv = local['invariants'](post_arrows)
    assert post_inv['linking_matrix'] == produced['signed_data']['linking_matrix']
    assert post_inv['self_writhes'] == [2,-1,3,0]
    output_marks = []
    for mark, point in zip(marks,points,strict=True):
        mid_dart = raw.normalized_slot(directions,num(point))
        t = Fraction(mark['parameter_from_dart'])
        final, t = combine_at_curl(moved,mid_dart,t)
        assert post_arrows[final] == directions[mid_dart] == mark['signed_component']
        output_marks.append(dict(arc=mark['arc'],end=mark['end'],
            after_III_normalized=point,raw=raw.display(final),mate_raw=raw.display(post[final]),
            normalized=raw.display(raw.normalized_slot(post_arrows,final)),
            mate_normalized=raw.display(raw.normalized_slot(post_arrows,post[final])),
            signed_component=post_arrows[final], parameter_from_dart=[t.numerator,t.denominator]))
    positions = set()
    for p in output_marks:
        a,b,t = tuple(p['raw']),tuple(p['mate_raw']),Fraction(*p['parameter_from_dart'])
        key = (a,b,t) if a<b else (b,a,1-t)
        assert key not in positions
        positions.add(key)
    assert len(positions)==12
    corners = [4*rename[c]+i for c,i in movie_steps[6]['move'][1]]
    sides = [raw.side(post,c,active_bases)[0] for c in corners]
    print(json.dumps(dict(task='SSR-E03ab',date='2026-11-30',baseline='024650ca71a7',
        inputs_sha256={str(p.relative_to(BASE)):sha256(p.read_bytes()).hexdigest() for p in (WORD,REPLAY,STAGE)},
        mixed_III_raw=local['show'](face),mixed_III_normalized=face_norm,after_III_normalized=middle,
        pure_RI_raw=local['show'](curl_face),joined_stubs_raw=local['show'](sorted(stubs)),
        endpoint_raw=local['emit'](post,post_arrows), endpoint_normalized=normalized,
        signed_data=post_inv, attaching_coefficients=[3,0], ports=output_marks,
        next_pure_triangle=movie_steps[6]['move'][1],next_raw_sides=[local['show'](s) for s in sides],
        next_normalized_sides=[local['show']([raw.normalized_slot(post_arrows,d) for d in s]) for s in sides]),indent=1))


if __name__=='__main__':
    main()
