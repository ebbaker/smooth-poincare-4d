"""Write E77 input from the hashed marked movie or check a 61-color trace."""

import argparse
from hashlib import sha256
import json
import subprocess
import sys

from m2c_e75_gauge import FAMILIES, GROUP, HERE, INDEX, INV, MARKED, MUL, literal_relators


SEEDS = [('01342', '12340', '01234'), ('02143', '01342', '12340')]
ACTIVE = {0: 0, 1: 1, 'L': 2, 'R': 3, 'A': 4, 'B': 5}


def read_marked():
    data = subprocess.check_output([sys.executable, '-B', HERE / 'm2c_b44_exterior.py', '--export'])
    marked = json.loads(data)['marked']
    canonical = json.dumps(marked, sort_keys=True, separators=(',', ':')).encode()
    assert sha256(canonical).hexdigest() == MARKED
    return marked


def project_station(events, i):
    target = i + 1
    representatives = {target: 8}
    if i > 1:
        representatives[2] = 6
    if i < 29:
        representatives[30] = 7
    tracked = {**ACTIVE, **representatives}
    clocks = dict.fromkeys(ACTIVE, 0)
    reads = {track: [] for track in range(2, 31)}
    projected = []
    for high, low, sign in events:
        assert low in ACTIVE
        if high in reads:
            reads[high].append((low, clocks[low], sign))
        if high in ACTIVE:
            clocks[high] += 1
        if high in tracked:
            projected.append((tracked[high], ACTIVE[low], sign))
    assert clocks['L'] == clocks['R'] == 0
    assert all(reads[track] == reads[2] for track in range(2, target))
    assert all(reads[track] == reads[30] for track in range(target + 1, 31))
    return projected


def write_tape(marked):
    for row in MUL:
        print(*row)
    for seed in SEEDS:
        print(*(INDEX[tuple(map(int, text))] for text in seed))
    tape = marked['movie']
    assert tape[0] == ['cup', 'L', 'R'] and tape[146] == ['cap', 'L', 'R']
    for i in range(1, 30):
        rename, cup, run, cap, keep = tape[5*i - 4:5*i + 1]
        assert rename == ['rename', 'R', 'A'] and cup == ['cup', 'R', 'B']
        assert run[:2] == ['crossings', f'station {i}']
        assert cap[:2] == ['cap', i + 1] and keep[0] == 'rename' and keep[2] == i + 1
        assert {cap[2], keep[1]} == {'A', 'B'}
        projected = project_station(run[2], i)
        print(ACTIVE[cap[2]], ACTIVE[keep[1]], len(projected))
        for event in projected:
            print(*event)
    representatives = {family[0]: i for i, family in enumerate(FAMILIES)}
    full = [event for run in tape[147:] for event in run[2]]
    late = [(representatives[a], representatives[b], sign) for a, b, sign in full
            if a in representatives and b in representatives]
    assert len(full) == 874 and len(late) == 34
    print(len(late))
    for event in late:
        print(*event)


def check_trace(marked, colors, control):
    assert len(colors) == 61 and all(0 <= c < len(GROUP) for c in colors)
    roots, initial = colors[:30], colors[30:]
    seed = tuple(''.join(map(str, GROUP[c])) for c in (roots[0], *initial[:2]))
    assert seed in SEEDS and roots[-1] == roots[0]
    cups = [roots[0], *(INV[q] for q in roots[1:])]
    seams, slopes = literal_relators(marked, initial, cups)
    if not control:
        assert seams == [] and slopes == [0, 0]
    print(json.dumps({'seed': seed, 'raw_relators': len(marked['movie_relators']),
                      'failed_seams': seams, 'inverse_slopes': slopes}))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    options = parser.add_mutually_exclusive_group()
    options.add_argument('--verify', type=int, nargs=61)
    options.add_argument('--control', type=int, nargs=61)
    args = parser.parse_args()
    marked = read_marked()
    if args.verify is not None or args.control is not None:
        check_trace(marked, args.verify or args.control, args.control is not None)
    else:
        write_tape(marked)


if __name__ == '__main__':
    main()
