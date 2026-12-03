"""B46 direct search. Regenerate the frozen input; change only its first seed slot."""
import argparse
import json
from hashlib import sha256
from pathlib import Path
import subprocess
import sys
import tempfile

from m2c_b45_replay import HERE, MARK, read_literal
from m2c_b46_orbits import freeze

FROZEN = 'f614228a44298cf94c4de9c0e45cc3ec2a694b46b71a9cd0f0ca87249dc70664'
CIRCUITS = '891b499304438e1ff04d25cb7b7bab898ebc12ca6c2d9ca85a81db02190fd41a'


def run():
    frozen = (HERE / 'm2c_b46_orbits.json').read_bytes()
    assert sha256(frozen).hexdigest() == FROZEN and json.loads(frozen) == freeze()
    raw = subprocess.check_output([sys.executable, '-B', HERE / 'm2c_b44_exterior.py', '--export'])
    marked = json.loads(raw)['marked']
    assert sha256(json.dumps(marked, sort_keys=True, separators=(',', ':')).encode()).hexdigest() == MARK
    data = subprocess.check_output([sys.executable, '-B', HERE / 'm2c_e70_compile.py'], input=raw)
    assert sha256(data).hexdigest() == CIRCUITS
    lines = data.splitlines(keepends=True)
    assert lines[60:63] == [b'1 0 16\n', b'1 16 0\n', b'3 1 16\n']
    with tempfile.TemporaryDirectory() as temp:
        binary = Path(temp) / 'direct'
        subprocess.run(['c++', '-std=c++17', '-O3', '-Wall', '-Wextra', '-Werror',
                        HERE / 'm2c_b45_seed_rows.cpp', '-o', binary], check=True)
        control = subprocess.check_output([binary, 'control'], input=data).decode().splitlines()[0]
        colors = list(map(int, control.split()[1:]))
        counts, slopes = read_literal(marked, [colors])
        assert counts['all_movie'] == 1 and [s.item() for s in slopes] == [0, 2]
        yield {'control': colors, 'original_relations': counts, 'slopes': [0, 2],
               'compiled': CIRCUITS, 'marked': MARK, 'freeze': FROZEN}
        for side in ('X', 'Y'):
            for row in json.loads(frozen)['rows']:
                if row['B45']:
                    continue
                seed = [row['h'], 0, row['k']] if side == 'X' else [row['h'], row['k'], 0]
                lines[60] = (' '.join(map(str, seed)) + '\n').encode()
                with tempfile.TemporaryFile() as out:
                    subprocess.run([binary, '1', '--leaves'], input=b''.join(lines), stdout=out, check=True)
                    out.seek(0)
                    details, first_leaf, witness = [], [], []
                    totals = dict(lifts=0, all_movie=0, both_slopes=0, all_filled=0)
                    batch = []

                    def read_batch():
                        counts, _ = read_literal(marked, batch)
                        for name, count in counts.items():
                            totals[name] += count
                        batch.clear()

                    for line in out:
                        parts = line.decode().split()
                        if parts[0] == 'terminal':
                            path = list(map(int, parts[1:]))
                            if not first_leaf:
                                first_leaf = path
                            batch.append(path)
                            if len(batch) == 1024:
                                read_batch()
                        else:
                            details.append(line.decode().rstrip())
                            if parts[0] == 'witness':
                                witness = list(map(int, parts[1:]))
                    if batch:
                        read_batch()
                receipt = {'side': side, 'seed': seed, 'size': row['size'], 'search': details,
                           'all_emitted_terminals': totals}
                if first_leaf:
                    counts, slopes = read_literal(marked, [first_leaf])
                    receipt['first_leaf'] = dict(counts, slopes=[s.item() for s in slopes])
                if witness:
                    counts, slopes = read_literal(marked, [witness])
                    assert counts['all_filled'] and witness[0] != 0 and witness[30:32] == seed[1:]
                    receipt.update(witness=witness, literal=counts)
                yield receipt
                if witness:
                    return


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--terminal-counts', action='store_true',
                        help='report the literal read on all emitted terminal lifts')
    args = parser.parse_args()
    for result in run():
        totals = result.pop('all_emitted_terminals', None)
        if args.terminal_counts:
            if totals is None:
                continue
            result = {'seed': result['seed'], 'all_emitted_terminals': totals}
        print(json.dumps(result, separators=(',', ':')), flush=True)
