"""Choose signed Sq1 scan prefixes, preserving all edge labels and crossings."""
import argparse
import hashlib
import json
from pathlib import Path
import random
import subprocess
import sys
import time

here = Path(__file__).resolve().parent

def write(file, obj):
    file.write_text(json.dumps(obj, indent=2) + '\n')

def native(order, pd):
    csv = lambda xs: ','.join(map(str, xs))
    return ('0:K\n2:0,' + csv([1] * len(pd)) + '\n3:' +
            csv(x + 1 for i in order for x in pd[i]) + '\n9:' + str(order.index(0)) + ',0\n')

def candidates(pd):
    rng = random.Random(1064720)
    masks = []
    for row in pd:
        mask = 0
        for e in row:
            mask ^= 1 << e
        masks.append(mask)
    def geometry(order):
        widths, cut = [], 0
        for i in order:
            cut ^= masks[i]
            widths.append(cut.bit_count())
        return (max(widths), sum(2**w for w in widths))
    old = tuple(map(int, (here.parent / '17nh10647_20.ord').read_text().split()))
    chosen = [old, old[::-1]]
    # Short stochastic connected growth provides different paths through the same graph.
    best = {}
    for run in range(850):
        i = rng.randrange(len(pd))
        order, cut = [i], masks[i]
        remaining = set(range(len(pd))) - {i}
        while remaining:
            options = [j for j in remaining if masks[j] & cut]
            size = min((cut ^ masks[j]).bit_count() for j in options)
            j = rng.choice([j for j in options if (cut ^ masks[j]).bit_count() == size])
            order.append(j)
            cut ^= masks[j]
            remaining.remove(j)
        order = tuple(order)
        for seq in (order, order[::-1]):
            first = seq[0]
            candidate = geometry(seq), seq
            if first not in best or candidate < best[first]:
                best[first] = candidate
    used = {p[0] for p in chosen}
    for geom, seq in sorted(best.values()):
        if seq[0] in used or any(len(set(seq[:22]) & set(prev[:22])) > 15 for prev in chosen):
            continue
        chosen.append(seq)
        used.add(seq[0])
        if len(chosen) == 8:
            break
    return [(list(order), geometry(order)) for order in chosen]

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('jvm')
    parser.add_argument('jar')
    args = parser.parse_args()
    source = here.parents[2] / 'claude/esd_friends/out/pipeline_17nh10647.json'
    pd = json.loads(source.read_text())['20']['pd']
    records = []
    start = time.monotonic()
    for order, geometry in candidates(pd):
        cmd = [sys.executable, str(here / 'probe.py'), args.jvm, args.jar, ','.join(map(str, order))]
        try:
            completed = subprocess.run(cmd, capture_output=True, timeout=10.5)
            output, error = completed.stdout, completed.stderr
            status = 'finished' if completed.returncode == 0 else 'error'
        except subprocess.TimeoutExpired as exc:
            output, error = exc.stdout or b'', exc.stderr or b''
            status = 'time limit'
        lines = [json.loads(s) for s in output.splitlines() if s.startswith((b'[', b'{'))]
        if not lines or not isinstance(lines[0], dict) or len(lines) < 2:
            raise RuntimeError((status, output[-500:], error[-1500:]))
        rows = lines[1:]
        rec = dict(order=order, maximum_girth=geometry[0], geometric_cost=geometry[1],
                   status=status, input_check=lines[0], prefixes=rows, diagnostic=error.decode()[-600:])
        records.append(rec)
        print('first', order[0], 'girth', geometry[0], 'completed', rows[-1], flush=True)
    # Prefer progress at fixed budget. Tie breaks use the generator population at that depth.
    win = max(range(len(records)), key=lambda i:(records[i]['prefixes'][-1][0],
                                                  -records[i]['prefixes'][-1][1],
                                                  -records[i]['prefixes'][-1][2]))
    order = records[win]['order']
    assert sorted(order) == list(range(len(pd)))
    write(here / 'ranking.json', dict(canonical_source_sha256=hashlib.sha256(source.read_bytes()).hexdigest(),
          jar_sha256=hashlib.sha256(Path(args.jar).read_bytes()).hexdigest(),
          selected_zero_based=win, elapsed_seconds=round(time.monotonic()-start,2), probes=records))
    write(here / 'best_pd.json', [pd[i] for i in order])
    (here / 'best.kjb').write_text(native(order, pd))
    print('winner', win, flush=True)

if __name__ == '__main__':
    main()
