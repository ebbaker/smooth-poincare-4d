"""Search Reidemeister-equivalent diagrams and crossing orders for KnotJob replays."""
import argparse
import json
from pathlib import Path
import random
import time

import snappy

from run import INPUTS


def score_order(pd, rng):
    # KnotJob's PD loader starts at crossing 0 and breaks ties by input order.
    # Give two opposite shared edges its separate, lower preference.
    rows = list(pd)
    rng.shuffle(rows)
    seen = 0
    frontier = 0
    profile = []
    order = []
    masks = [(sum(1 << edge for edge in row), (1 << row[0]) | (1 << row[2]),
              (1 << row[1]) | (1 << row[3])) for row in rows]
    for _ in range(len(rows)):
        def priority(i):
            mask, a, b = masks[i]
            overlap = mask & seen
            return 0 if overlap in (a, b) else overlap.bit_count()
        i = max(range(len(rows)), key=priority)
        mask = masks.pop(i)[0]
        seen |= mask
        frontier ^= mask
        profile.append(frontier.bit_count())
        order.append(rows.pop(i))
    return (max(profile), sum(2 ** v for v in profile), len(pd)), order


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('target')
    parser.add_argument('output', type=Path)
    parser.add_argument('--seconds', type=int, default=240)
    args = parser.parse_args()
    tag, idx = args.target.split('_')
    orig = json.loads((INPUTS / f'pipeline_{tag}.json').read_text())[idx]['pd']
    diagram = snappy.Link(orig)
    random.seed(230 + int(idx))
    rng = random.Random(810 + int(idx))
    best = None
    stop = time.monotonic() + args.seconds
    steps = 0
    pool = [orig]
    while time.monotonic() < stop:
        if steps:
            diagram = snappy.Link(rng.choice(pool))
            diagram.backtrack(rng.choice([5, 12, 22, 35]))
            diagram.simplify('global', type_III_limit=60)
        pd = diagram.PD_code()
        if len(diagram.link_components) == 1 and all(len(set(row)) == 4 for row in pd):
            score, order = min(score_order(pd, rng) for _ in range(30))
            if best is None or score < best:
                best = score
                pool = ([orig] + pool[-3:] + [order])[-5:]
                args.output.write_text(json.dumps(order) + '\n')
                print('step', steps, 'girth, cost, crossings', score, flush=True)
        steps += 1


if __name__ == '__main__':
    main()
