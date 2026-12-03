"""B49 station-four twist of the untied B43 band. Edward B. Baker III, 3 December 2026.

--search regenerates the bounded search. By default verify its saved witnesses
on the full movie and both physical hole words. --export emits the full input.
"""
import argparse
from collections import Counter
import json
from pathlib import Path
import subprocess
import tempfile

from m2c_b44_exterior import PlanarDiagram, Presentation, movie, read_charts
from m2c_b47_band import elementary, pack
from m2c_b48_twist import OLD_DIGEST, STATION_PREFIX, direct_input
from m2c_e80_replay import (IDENTITY, INDEX, PALETTE, chronological_lift, digest,
                            generated_group, inverse, order, word_image)

HERE = Path(__file__).resolve().parent
RECEIPT = HERE / 'm2c_b49_fourth.json'
SEEDS = ((1, 2, 0), (1, 0, 2))
AXIS = [1349, 1348]


def diagram(charts, turns):
    """Turn the page frame clockwise for positive filling index."""
    group = Presentation(range(31))
    pd = PlanarDiagram(range(31))
    events = []
    inserted = 0
    for row in movie(charts):
        if row[:2] == ('crossings', 'station 4'):
            crossings = row[2]
            assert crossings[:3] == STATION_PREFIX
            twist = [('A', 'B', 1), ('B', 'A', 1)] if turns >= 0 else [('B', 'A', -1), ('A', 'B', -1)]
            row = (*row[:2], crossings[:3] + twist * abs(turns) + crossings[3:])
            inserted += 1
        for kind, *args in elementary(row):
            getattr(group, kind)(*args)
            getattr(pd, kind)(*args)
        events.append(row)
    assert inserted == 1
    group.finish()
    pd.finish()
    return pack(group, events), pd


def read_path(marked, path, mutate=False):
    assert len(path) == 61 and all(type(i) is int and 0 <= i < 60 for i in path)
    colors = [PALETTE[i] for i in path]
    values = chronological_lift(marked, colors[:30], colors[30:])
    if mutate:
        values[1350] = PALETTE[(INDEX[values[1350]] + 1) % 60]
    relators = marked['movie_relators']
    failed = [j for j, w in enumerate(relators, 1) if word_image(w, values) != IDENTITY]
    fillings = [INDEX[word_image(w, values)] for w in marked['inverse_product_longitudes']]
    axis = word_image(AXIS, values)
    return dict(meridian=INDEX[values[32]], disk_longitude=INDEX[axis], axis_order=order(axis),
                inverse_axis=INDEX[inverse(axis)], slopes=fillings, failed_movie=failed,
                image_size=len(generated_group(colors)), indexed_sha256=digest(
                    [INDEX[values[i]] for i in range(1, len(values) + 1)]))


def detects(result):
    return not result['failed_movie'] and result['slopes'] == [0, 0] and result['meridian'] != 0


def search(charts, marked):
    data = direct_input(charts, marked).splitlines(keepends=True)
    records = []
    with tempfile.TemporaryDirectory() as work:
        exe = Path(work) / 'direct'
        subprocess.run(['c++','-std=c++17','-O3', HERE / 'm2c_b45_seed_rows.cpp','-o',exe], check=True)
        def visit(seed):
            data[60] = (' '.join(map(str, seed)) + '\n').encode()
            lines = subprocess.check_output([exe,'1'], input=b''.join(data),
                                            timeout=180).decode().splitlines()
            result = dict(seed=list(seed), log=lines)
            for line in lines:
                if line.startswith('witness '):
                    path = list(map(int,line.split()[1:]))
                    check = read_path(marked, path)
                    assert detects(check) and [path[i] for i in (0,30,31)] == list(seed)
                    result.update(assignment=path, check=check)
            records.append(result)
            return 'assignment' in result
        for seed in SEEDS:
            visit(seed)
        if not any('assignment' in r for r in records):
            rows = json.loads((HERE / 'm2c_b46_orbits.json').read_text())['rows']
            for row in rows:
                if row['h'] != 1:
                    continue
                for seed in ((1,0,row['k']), (1,row['k'],0)):
                    if seed not in SEEDS and visit(seed):
                        return records
    return records


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--export', action='store_true')
    parser.add_argument('--search', action='store_true')
    parser.add_argument('--turns', type=int, default=1, help='integer index for an export')
    args = parser.parse_args()
    charts = read_charts()
    old, _ = diagram(charts, 0)
    assert digest(old) == OLD_DIGEST
    marked, pd = diagram(charts, args.turns)
    if args.export:
        print(json.dumps(dict(marked=marked, PD=pd.pd), separators=(',', ':')))
        return
    assert args.turns == 1
    new_rows = [[-1350,1349,1348,-1349], [-1351,1350,1349,-1350]]
    first = marked['movie_relators'].index(new_rows[0])
    assert marked['movie_relators'][first:first+2] == new_rows
    report = dict(marked_sha256=digest(marked), PD_sha256=digest(pd.pd),
                  generators=len(marked['generator_names']), crossings=len(pd.pd),
                  movie_arities=dict(Counter(map(len,marked['movie_relators']))),
                  inserted_rows_1based=[first+1,first+2], positive_meridian=marked['root_meridian'],
                  hole_word_lengths=list(map(len,marked['inverse_product_longitudes'])),
                  hole_word_sha256=list(map(digest,marked['inverse_product_longitudes'])))
    a = json.loads((HERE / 'm2c_b46_two_lifts.json').read_text())
    b = json.loads((HERE / 'm2c_b48_twist.json').read_text())
    controls = []
    for r in (a, a['independent_lift'], b['followup'][-1]):
        restored = read_path(old,r['assignment'])
        changed = read_path(marked,r['assignment'])
        assert detects(restored) and not detects(changed)
        controls.append(dict(restored=restored, same_input_on_new_movie=changed))
    report['controls'] = controls
    if args.search:
        report['search'] = search(charts,marked)
    else:
        saved = json.loads(RECEIPT.read_text())
        assert saved['marked_sha256'] == report['marked_sha256']
        report['search'] = saved['search']
    for r in report['search']:
        if 'assignment' in r:
            check = read_path(marked,r['assignment'])
            assert detects(check) and check == r['check']
            r['corrupted_g1350'] = read_path(marked,r['assignment'],True)
            assert not detects(r['corrupted_g1350'])
    print(json.dumps(report,indent=2))


if __name__ == '__main__':
    main()
