"""B48 signed twist on the untied B43 strip. Export, search, or verify its full group."""
import argparse
from collections import Counter
from contextlib import redirect_stdout
from io import StringIO
import json
from pathlib import Path
import subprocess
import tempfile

from m2c_b44_exterior import PlanarDiagram, Presentation, movie, read_charts
from m2c_b47_band import elementary, pack
from m2c_e70_compile import compile_station, group_data, late_blocks, check_late_conjugators
from m2c_e80_replay import (IDENTITY, INDEX, PALETTE, chronological_lift, digest,
                            generated_group, order, word_image)

HERE = Path(__file__).resolve().parent
SEEDS = ((1, 0, 2), (1, 0, 1))
STATION_PREFIX = [('B', 'R', -1), ('A', 'L', -1), ('B', 'L', -1)]
OLD_DIGEST = 'dddc5892c991181ae9f10e3dddde92c40ee00d38dab7c81d1999f7c9cc803a82'


def presentation(charts, twisted):
    events = []
    group, pd = Presentation(range(31)), PlanarDiagram(range(31))
    for row in movie(charts):
        if row[:2] == ('crossings', 'station 1'):
            crossings = row[2]
            assert crossings[:3] == STATION_PREFIX
            if twisted:
                extra = [('A', 'B', 1), ('B', 'A', 1)]
                row = (*row[:2], crossings[:3] + extra + crossings[3:])
        for kind, *args in elementary(row):
            getattr(group, kind)(*args)
            getattr(pd, kind)(*args)
        events.append(row)
    group.finish()
    pd.finish()
    return pack(group, events), pd


def audit(marked, path):
    assert len(path) == 61 and all(isinstance(c, int) and 0 <= c < 60 for c in path)
    colors = [PALETTE[c] for c in path]
    values = chronological_lift(marked, colors[:30], colors[30:])
    rels = marked['movie_relators']
    failed = [i for i, w in enumerate(rels, 1) if word_image(w, values) != IDENTITY]
    slopes = [INDEX[word_image(w, values)] for w in marked['inverse_product_longitudes']]
    axis = word_image([36, 35], values)
    return dict(meridian=INDEX[values[32]], axis=INDEX[axis], axis_order=order(axis),
                slopes=slopes, failed_movie=failed, generated_size=len(generated_group(colors)),
                indexed_lift_sha256=digest([INDEX[values[i]] for i in range(1, len(values)+1)]))


def first_axes(marked, path):
    """Read the middle of edge two in the first four untied station disks."""
    colors = [PALETTE[c] for c in path]
    values = chronological_lift(marked, colors[:30], colors[30:])
    group = Presentation(range(31))
    axes = []
    for row in marked['movie']:
        if row[0] == 'crossings':
            assert row[2][:3] == STATION_PREFIX
            for j, crossing in enumerate(row[2], 1):
                group.crossing(*crossing)
                if j == 3:
                    w = word_image([group.current['B'], group.current['A']], values)
                    axes.append({'rails': [group.current['A'], group.current['B']],
                                 'product': INDEX[w], 'order': order(w)})
                    if len(axes) == 4:
                        return axes
        else:
            getattr(group, row[0])(*row[1:])
    raise AssertionError('missing fourth station')


def direct_input(charts, marked):
    """Only station one changes. Compile every station from the new movie."""
    out = StringIO()
    runs = [r[2] for r in marked['movie'] if r[0] == 'crossings']
    with redirect_stdout(out):
        for row in group_data()[2]:
            print(*row)
        for seed in (*SEEDS, SEEDS[0]):
            print(*seed)
        for band, events in zip(charts['bands'], runs[:29], strict=True):
            compile_station(events, band)
        late = late_blocks(runs[29:], charts['bands'])
        check_late_conjugators(runs[29:], late)
        print(len(late))
        for event in late:
            print(*event)
    return out.getvalue().encode()


def search(charts, marked, followup=False):
    data = direct_input(charts, marked)
    with tempfile.TemporaryDirectory() as work:
        binary = Path(work) / 'search'
        subprocess.run(['c++', '-std=c++17', '-O3', HERE / 'm2c_b45_seed_rows.cpp',
                        '-o', binary], check=True)
        seeds = SEEDS
        if followup:
            rows = json.loads((HERE / 'm2c_b46_orbits.json').read_text())['rows']
            seeds = [seed for r in rows if r['h'] == 1
                     for seed in ((1, 0, r['k']), (1, r['k'], 0)) if seed not in SEEDS]
        for seed in seeds:
            lines_in = data.splitlines(keepends=True)
            lines_in[60] = (' '.join(map(str, seed)) + '\n').encode()
            lines = subprocess.check_output([binary, '1'], input=b''.join(lines_in),
                                           timeout=180).decode().splitlines()
            result = dict(seed=seed, log=lines)
            for line in lines:
                if line.startswith('witness '):
                    path = list(map(int, line.split()[1:]))
                    check = audit(marked, path)
                    assert not check['failed_movie'] and check['slopes'] == [0, 0]
                    assert check['meridian'] != 0
                    result.update(assignment=path, check=check)
            yield result
            if 'assignment' in result:
                break


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--export', action='store_true')
    parser.add_argument('--search', action='store_true')
    parser.add_argument('--followup', action='store_true')
    parser.add_argument('--verify', type=Path)
    parser.add_argument('--axes', type=Path, help='audit the first four restored disk words on a saved search receipt')
    args = parser.parse_args()
    charts = read_charts()
    old, _ = presentation(charts, False)
    assert digest(old) == OLD_DIGEST
    new, pd = presentation(charts, True)
    assert new['movie_relators'][3:5] == [[-37,36,35,-36],[-38,37,36,-37]]
    if args.export:
        print(json.dumps(dict(marked=new, PD=pd.pd), separators=(',', ':')))
        return
    if args.verify:
        record = json.loads(args.verify.read_text())
        record = record if 'assignment' in record else record['followup'][-1]
        result = audit(new, record['assignment'])
        print(json.dumps(result, indent=2))
        if result['failed_movie'] or any(result['slopes']) or not result['meridian']:
            raise SystemExit('assignment failed the filled meridian test')
        return
    old_record = json.loads((HERE / 'm2c_b46_two_lifts.json').read_text())
    restores = []
    for record in (old_record, old_record['independent_lift']):
        path = record['assignment']
        restored = audit(old, path)
        assert not restored['failed_movie'] and restored['slopes'] == [0, 0]
        changed = audit(new, path)
        assert changed['failed_movie'] or any(changed['slopes'])
        restores.append(dict(old=restored, twist_with_same_cups_and_sections=changed))
    report = dict(marked_sha256=digest(new), PD_sha256=digest(pd.pd),
                  generators=len(new['generator_names']), crossings=len(pd.pd),
                  movie_by_arity=dict(Counter(map(len,new['movie_relators']))),
                  hole_word_lengths=list(map(len,new['inverse_product_longitudes'])),
                  hole_word_sha256=list(map(digest,new['inverse_product_longitudes'])),
                  restored_controls=restores)
    if args.search:
        report['search'] = list(search(charts,new))
    if args.followup:
        report['followup'] = list(search(charts, new, True))
    if args.axes:
        winner = json.loads(args.axes.read_text())['followup'][-1]
        path = winner['assignment']
        restored = audit(old, path)
        assert not restored['failed_movie'] and restored['slopes'] == [0, 0] and restored['axis'] == 0
        paths = [old_record['assignment'], old_record['independent_lift']['assignment'], path]
        report = dict(winner_on_restoration=restored,
                      old_station_axis_orders=[first_axes(old, v) for v in paths])
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
