"""Minimize measured scan widths using the actual chartreuse KnotJob jar."""
import argparse
import json
from pathlib import Path
import random

import jpype


def main():
    pars = argparse.ArgumentParser(description=__doc__)
    pars.add_argument('pd', type=Path)
    pars.add_argument('prefix')
    pars.add_argument('--jar', type=Path, required=True)
    pars.add_argument('--jvm', required=True)
    pars.add_argument('--trials', type=int, default=1600)
    args = pars.parse_args()
    jpype.startJVM(args.jvm, '-Xmx512m', '-Djava.awt.headless=true', classpath=[str(args.jar)])
    creator = jpype.JClass('knotjob.links.LinkCreator')
    r_moves = jpype.JClass('knotjob.links.Reidemeister')
    pd = json.loads(args.pd.read_text())
    best = {}
    rng = random.Random(1315997)
    for step in range(args.trials):
        rows = pd.copy()
        if step:
            if step % 3 == 0:
                rng.shuffle(rows)
            else:
                rows = best[rng.choice(['odd', 'even'])][1].copy()
                for _ in range(rng.randint(1, 8)):
                    row = rows.pop(rng.randrange(len(rows)))
                    rows.insert(rng.randrange(len(rows) + 1), row)
        link = creator.enterPDCode(json.dumps(rows), 'K', True, None, None).chosenLink()
        even = r_moves.freeOfOne(link)
        odd = even.breakUp().girthDiscMinimize()
        for name, variant in [('even', even), ('odd', odd)]:
            widths = [int(x) for x in variant.totalGirthArray()]
            cost = max(widths), sum(3 ** x for x in widths)
            if name not in best or cost < best[name][0]:
                best[name] = (cost, rows)
                Path(args.prefix + '_' + name + '.json').write_text(json.dumps(rows) + '\n')
                print(step, name, cost, flush=True)


if __name__ == '__main__':
    main()
