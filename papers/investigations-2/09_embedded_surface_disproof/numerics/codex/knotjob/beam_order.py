"""Order a fixed PD by exploring ties in the KnotJob loader's greedy rule.

Each state is a set of processed crossings. Its cut records the PD edge labels
seen exactly once. Keep a bounded set of prefixes with the smallest cumulative
exponential cost, a proxy for tangle computation time. Only rows are permuted.
"""
import argparse
import heapq
import json
from pathlib import Path


def optimize(pd, width):
    if any(len(set(row)) != 4 for row in pd):
        raise ValueError('remove Reidemeister I loops before using this ordering')
    masks = [sum(1 << v for v in row) for row in pd]
    opposite = [((1 << a) | (1 << c), (1 << b) | (1 << d)) for a, b, c, d in pd]
    states = {0: (0, (), 0)}
    for _ in pd:
        following = {}
        for visited, (cost, path, cut) in states.items():
            options = []
            priority = -1
            for i, mask in enumerate(masks):
                if visited & (1 << i):
                    continue
                overlap = cut & mask
                rank = 0 if overlap in opposite[i] else overlap.bit_count()
                if rank > priority:
                    options = []
                    priority = rank
                if rank == priority:
                    options.append(i)
            for i in options:
                new_cut = cut ^ masks[i]
                key = visited | (1 << i)
                new_cost = cost + 3 ** new_cut.bit_count()
                if key not in following or new_cost < following[key][0]:
                    following[key] = (new_cost, path + (i,), new_cut)
        states = dict(heapq.nsmallest(width, following.items(), key=lambda state: state[1][0]))
    _, order, _ = next(iter(states.values()))
    return [pd[i] for i in order]


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('input', type=Path)
    parser.add_argument('output', type=Path)
    parser.add_argument('--width', type=int, default=600)
    args = parser.parse_args()
    result = optimize(json.loads(args.input.read_text()), args.width)
    args.output.write_text(json.dumps(result) + '\n')
    cut = set()
    profile = []
    for row in result:
        cut.symmetric_difference_update(row)
        profile.append(len(cut))
    print('crossings', len(result), 'profile', sorted(set(profile)), 'peak', max(profile),
          'peak_steps', profile.count(max(profile)))
