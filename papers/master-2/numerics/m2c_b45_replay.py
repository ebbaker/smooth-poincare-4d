"""Rebuild the E70 inputs and B45 censuses, then read every surviving terminal representative on the original relators.

Uses Python 3, NumPy and a C++17 compiler. Write stdout to reproduce the receipt.
The control has its observed nonidentity y longitude and is never counted as a filled solution.
"""
from hashlib import sha256
from itertools import permutations
import json
from pathlib import Path
import subprocess
import sys
import tempfile

import numpy as np

HERE = Path(__file__).resolve().parent
MARK = 'dddc5892c991181ae9f10e3dddde92c40ee00d38dab7c81d1999f7c9cc803a82'
EVEN = [p for p in permutations(range(5))
        if sum(a > b for i, a in enumerate(p) for b in p[i + 1:]) % 2 == 0]
PRODUCT = np.array([[EVEN.index(tuple(a[i] for i in b)) for b in EVEN] for a in EVEN],
                   dtype=np.uint8)
INVERSE = np.argmin(PRODUCT, axis=1).astype(np.uint8)


def read_literal(marked, assignments):
    """One column per labeled lift. Assign a crossing output, then evaluate its original word."""
    lifts = np.asarray(assignments, dtype=np.uint8)
    assert lifts.shape[1] == 61
    names, relations = marked['generator_names'], marked['movie_relators']
    assert len(names) == len(relations) == 16281
    values = np.full((1 + len(names), len(lifts)), 255, dtype=np.uint8)
    values[1:32] = lifts[:, 30:].T
    cups = [i for i, name in enumerate(names, 1) if name.startswith('cup')]
    assert cups[0] == 32 and len(cups) == 30
    values[cups[0]] = lifts[:, 0]
    values[cups[1:]] = INVERSE[lifts[:, 1:30].T]

    def evaluate(word):
        result = 0
        for letter in word:
            by = values[abs(letter)]
            result = PRODUCT[result, by if letter > 0 else INVERSE[by]]
        return result

    closed = np.ones(len(lifts), dtype=bool)
    for i, rel in enumerate(relations):
        if len(rel) == 4:
            assert rel[0] < 0 and values[-rel[0], 0] == 255
            values[-rel[0]] = evaluate(rel[1:])
        correct = evaluate(rel) == 0
        if i < len(relations) - 31:
            assert np.all(correct)
        else:
            closed &= correct
    assert np.all(values[1:] < 60)
    slopes = list(map(evaluate, marked['inverse_product_longitudes']))
    both = (slopes[0] == 0) & (slopes[1] == 0)
    return {'lifts': len(lifts), 'all_movie': int(closed.sum()),
            'both_slopes': int(both.sum()), 'all_filled': int((closed & both).sum())}, slopes


def orbit_counts():
    seeds = [(1, 0, 16), (1, 16, 0), (3, 1, 16)]
    orbits = [set() for _ in seeds]
    for a in permutations(range(5)):
        inv = list(map(a.index, range(5)))
        for seed, orbit in zip(seeds, orbits):
            orbit.add(tuple(EVEN.index(tuple(a[EVEN[c][inv[i]]] for i in range(5))) for c in seed))
    assert len(set.union(*orbits)) == sum(map(len, orbits))
    return list(map(len, orbits))


def main():
    raw = subprocess.check_output([sys.executable, '-B', HERE / 'm2c_b44_exterior.py', '--export'])
    marked = json.loads(raw)['marked']
    assert sha256(json.dumps(marked, sort_keys=True, separators=(',', ':')).encode()).hexdigest() == MARK
    data = subprocess.check_output([sys.executable, '-B', HERE / 'm2c_e70_compile.py'], input=raw)
    report = {'marked': MARK, 'e70_compiled': sha256(data).hexdigest(), 'join': {},
              'seeds': [], 'orbit_sizes': orbit_counts()}
    with tempfile.TemporaryDirectory() as work:
        def build(name):
            binary = Path(work) / name
            subprocess.run(['c++', '-std=c++17', '-O3', '-Wall', '-Wextra', '-Werror',
                            HERE / (name + '.cpp'), '-o', binary], check=True)
            return binary
        join = build('m2c_b45_join')
        for cut in (16, 19, 22):
            out = subprocess.run([join, str(cut)], input=data, capture_output=True, check=True).stdout
            lines = out.decode().splitlines()
            assert lines[0].endswith('prefixes 80') and lines[1].endswith('solutions 0')
            report['join'][cut] = lines[1]
        direct = build('m2c_b45_seed_rows')
        for number in (1, 2, 3):
            lines = subprocess.check_output([direct, str(number), '--leaves'], input=data).decode().splitlines()
            assert lines[-1].endswith('limit 0 witness 0')
            assert all(line.startswith('terminal ') for line in lines[:-1])
            counts, _ = read_literal(marked, [list(map(int, line.split()[1:])) for line in lines[:-1]])
            assert counts['all_filled'] == 0
            report['seeds'].append({'forward': lines[-1], 'original_relations': counts})
        control = subprocess.check_output([direct, 'control'], input=data).decode().splitlines()
        assert control[0].startswith('unfilled_control ')
        colors = list(map(int, control[0].split()[1:]))
        counts, slopes = read_literal(marked, [colors])
        assert counts['all_movie'] == 1 and tuple(a.item() for a in slopes) == (0, 2)
        report['unfilled_control'] = {'literal_slopes': [0, 2], 'lifts': counts, 'colors': colors}
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
