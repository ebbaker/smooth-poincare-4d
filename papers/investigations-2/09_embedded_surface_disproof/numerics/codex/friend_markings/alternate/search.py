"""Bounded exterior_to_link restarts for the two trace friends."""
import argparse
import json
from pathlib import Path
import random
import subprocess
import sys
import tempfile
import time

import snappy

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
from replay import INPUTS, fill, signed_knot_maps
sys.path.insert(0, str(INPUTS.parent / 'lib'))
from order import best_order

TAGS = {'17nh10647': '20', '18nh98198': '11'}


def worker(tag, seed, path):
    random.seed(seed)
    snappy.set_rand_seed(seed)
    row = json.loads((HERE.parent / 'results.json').read_text())['cases'][tag]['lifts'][TAGS[tag]]
    common = snappy.Manifold(row['new_link_isosig'])
    exterior = fill(common, (0, 1))
    exterior.set_peripheral_curves([[row['friend_meridian'], [-1, 0]]])
    exterior.randomize()
    triangulation = exterior.triangulation_isosig()
    link = exterior.exterior_to_link(seed=seed, pachner_search_tries=8)
    if link is None:
        raise ValueError('No diagram recovered')
    best = None
    for step in range(4):
        link.simplify('global')
        pd = list(map(list, link.PD_code()))
        # Large diagrams do not compete for these specific inputs.
        if len(pd) <= 145:
            ordered, (girth, score) = best_order(pd, tries=6, seed=seed + step)
            if best is None or (girth, len(pd), score) < best[0]:
                best = ((girth, len(pd), score), ordered)
                path.write_text(json.dumps(dict(seed=seed, step=step, triangulation=triangulation,
                                                key=best[0], pd=ordered)))
        else:
            print(f'{len(pd)} crossings, outside scoring window', flush=True)
        link.backtrack(24)


def run(tag, output):
    baseline = json.loads((INPUTS / f'pipeline_{tag}.json').read_text())[TAGS[tag]]
    reference = snappy.Link(baseline['pd']).exterior()
    best = (baseline['girth'], len(baseline['pd']))
    attempts = []
    start = time.monotonic()
    for i in range(6):
        remaining = 480 - (time.monotonic()-start)
        if remaining <= 0:
            break
        seed = int(tag[:2]) * 1000 + i
        with tempfile.TemporaryDirectory(prefix='esd-alternate-') as tmp:
            path = Path(tmp) / 'current.json'
            command = [sys.executable, '-B', str(Path(__file__).resolve()), tag, '--seed', str(seed), '--output', str(path)]
            try:
                child = subprocess.run(command, capture_output=True, text=True, timeout=min(75, remaining))
                entry = dict(seed=seed, exit=child.returncode, detail=(child.stdout+child.stderr)[-400:].strip())
            except subprocess.TimeoutExpired:
                entry = dict(seed=seed, detail='timeout')
            if path.exists():
                result = json.loads(path.read_text())
                key = tuple(result['key'][:2])
                entry['best'] = key
                if key < best:
                    pd = result['pd']
                    try:
                        maps = signed_knot_maps(snappy.Link(pd).exterior(), reference)
                        mirror = False
                    except ValueError:
                        pd = list(map(list, snappy.Link(pd).mirror().PD_code()))
                        maps = signed_knot_maps(snappy.Link(pd).exterior(), reference)
                        mirror = True
                    # Reordering leaves the signed PD unchanged as a knot.
                    ordered, score = best_order(pd, tries=20, seed=seed)
                    if mirror or score[0] < key[0]:
                        pd, key = ordered, (score[0], len(pd))
                    if key < best:
                        best = key
                        saved = output.parent / f'{tag}_improved.json'
                        saved.write_text(json.dumps(dict(tag=tag, index=TAGS[tag], pd=pd,
                            girth=best[0], crossings=best[1], seed=seed, mirrored=mirror,
                            triangulation=result['triangulation'], signed_maps=maps), indent=1)+'\n')
                        print(f'{tag} improved {best} {saved}', flush=True)
            attempts.append(entry)
        print(tag, entry, flush=True)
        output.write_text(json.dumps(dict(tag=tag, baseline=[baseline['girth'], len(baseline['pd'])],
                                          attempts=attempts),indent=2)+'\n')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('tag', choices=TAGS)
    parser.add_argument('--seed', type=int)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    if args.seed is None:
        run(args.tag, args.output)
    else:
        worker(args.tag, args.seed, args.output)
