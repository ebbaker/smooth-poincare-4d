"""Compute a simplified, oriented, meridian-checked PD for one retained record."""
import argparse
import json
from pathlib import Path
import random

import snappy
from filter_gaps import friend_exterior, marked_maps


def draw(row, seed, restarts):
    random.seed(seed)
    snappy.set_rand_seed(seed)
    x = friend_exterior(row)
    best = None
    for j in range(restarts):
        y = x.copy()
        y.randomize()
        try:
            link = y.exterior_to_link(seed=seed+j, careful_perturbation=True)
        except (ValueError, RuntimeError):
            continue
        if link is None:
            continue
        for _ in range(16):
            link.simplify('global')
            if best is None or len(link.crossings) < len(best.crossings):
                best = link.copy()
            link.backtrack(18)
    if best is None:
        raise RuntimeError('No diagram on this pass')
    maps = marked_maps(best.exterior(), x)
    if not maps:
        best = best.mirror()
        maps = marked_maps(best.exterior(), x)
    if not maps:
        raise RuntimeError('No oriented meridian match')
    return dict(index=row['index'], k=row['k'], X_isosig=row['X_isosig'],
                S3_slopes=row['S3_slopes'], crossings=len(best.crossings),
                seed=seed, restarts=restarts, pd_to_friend_map=maps[0], pd=best.PD_code())


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('source', type=Path)
    p.add_argument('index', type=int)
    p.add_argument('output', type=Path)
    p.add_argument('--seed', type=int, default=152)
    p.add_argument('--restarts', type=int, default=1)
    args = p.parse_args()
    data = json.loads(args.source.read_bytes())
    rows = data.get('friends', data.get('records', [data]))
    row, = [r for r in rows if r['index'] == args.index]
    result = draw(row, args.seed, args.restarts)
    with args.output.open('x') as stream:
        json.dump(result, stream)
        stream.write('\n')
    print(result['crossings'], result['pd_to_friend_map'])
