"""Check a saved PD against a marked drilling and compare its bigraded HFK to the seed."""
import argparse
from hashlib import sha256
import json
from pathlib import Path

import snappy
from filter_gaps import friend_exterior, marked_maps, screen


def hfk(link):
    data = link.knot_floer_homology(prime=2)
    ranks = data['ranks']
    return dict(ranks=[[a,m,n] for (a,m),n in sorted(ranks.items())],
                delta_support=sorted({m-a for a,m in ranks}),
                total_rank=data['total_rank'], tau=data['tau'])


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('seed_index', type=int)
    p.add_argument('source', type=Path, help='seed receipt or single friend row')
    p.add_argument('diagram', type=Path)
    p.add_argument('output', type=Path)
    args = p.parse_args()
    data = json.loads(args.source.read_bytes())
    pd = json.loads(args.diagram.read_bytes())
    rows = data.get('friends', data.get('records', [data]))
    row, = [r for r in rows if r['index'] == pd['index']]
    knot = snappy.Link(snappy.RibbonLinks(num_cusps=1)[args.seed_index].ribbon_cert[0])
    diagram = snappy.Link(pd['pd'])
    x = friend_exterior(row)
    maps = marked_maps(diagram.exterior(), x)
    if not maps:
        raise ValueError('PD has no oriented meridian-preserving match to the friend')
    seed_comparison = knot.exterior().is_isometric_to(x, return_isometries=True)
    result = dict(seed_index=args.seed_index, index=row['index'], friend_to_seed_isometries=len(seed_comparison),
                  pd_sha256=sha256(json.dumps(pd['pd'],separators=(',',':')).encode()).hexdigest(),
                  pd_to_friend_maps=maps, seed_volume=float(knot.exterior().volume()),
                  friend_volume=float(x.volume()), classification=screen(row,knot.exterior()),
                  seed_hfk_F2=hfk(knot), friend_hfk_F2=hfk(diagram))
    with args.output.open('x') as stream:
        json.dump(result, stream, indent=1)
        stream.write('\n')
    for key in ('seed_hfk_F2', 'friend_hfk_F2'):
        print(key, result[key]['delta_support'])
