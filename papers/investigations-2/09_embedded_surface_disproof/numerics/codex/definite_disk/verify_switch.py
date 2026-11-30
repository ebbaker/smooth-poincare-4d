"""Replay a positive unknotting crossing on the oriented dual PD and a twist-knot control."""
import json
from importlib.metadata import version
from pathlib import Path

import snappy
from spherogram.links.simplify import reidemeister_I_and_II

HERE = Path(__file__).resolve().parent


def check(pd):
    knot = snappy.Link(pd)
    assert len(knot.link_components) == 1
    for i, row in enumerate(pd):
        changed = list(pd)
        changed[i] = row[1:] + row[:1]
        trial = snappy.Link(changed)
        if trial.writhe() != knot.writhe() - 2 or len(trial.link_components) != 1:
            continue
        steps = []
        for j, crossing in enumerate(trial.crossings):
            crossing.label = j
        while trial.crossings:
            for crossing in list(trial.crossings):
                removed, _ = reidemeister_I_and_II(trial, crossing)
                if removed:
                    steps.append(dict(move='I' if len(removed) == 1 else 'II',
                                      erased=sorted(c.label for c in removed)))
                    break
            else:
                break
        if not trial.crossings and trial.unlinked_unknot_components == 1:
            return dict(pd=pd, switch_row=i, row_before=row, row_after=changed[i],
                        original_writhe=knot.writhe(), switched_writhe=knot.writhe()-2,
                        moves=steps, terminal_unlinked_components=1)
    raise ValueError('No positive switch reduced to a single unknot by these moves')


if __name__ == '__main__':
    replay = json.loads((HERE.parent/'gap_replay/verification.json').read_text())['10_35']
    assert replay['k'] == 4 and replay['dual_writhe'] == 7
    result = dict(snappy=snappy.__version__, spherogram=version('spherogram'),
                  signed_dual=check(replay['dual_pd']), five_two=check(snappy.Link('5_2').PD_code()))
    print(json.dumps(result, indent=2))
