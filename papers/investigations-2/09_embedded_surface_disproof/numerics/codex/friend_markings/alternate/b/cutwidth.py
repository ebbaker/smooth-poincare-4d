"""Enumerate all crossing subsets attainable without a cut exceeding the width cap."""
from collections import Counter
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent


def layer_counts(pd, limit):
    assert all(len(set(row)) == 4 for row in pd)
    incidences = Counter(edge for row in pd for edge in row)
    assert all(n == 2 for n in incidences.values())
    masks = [sum(1 << edge for edge in row) for row in pd]
    layer = {0: 0}
    counts = [1]
    for _ in pd:
        next_layer = {}
        for used, cut in layer.items():
            for i, mask in enumerate(masks):
                if used >> i & 1:
                    continue
                new_cut = cut ^ mask
                if new_cut.bit_count() <= limit:
                    next_layer[used | (1 << i)] = new_cut
        counts.append(len(next_layer))
        if not next_layer:
            break
        layer = next_layer
    return counts


if __name__ == '__main__':
    report = {}
    for path in [HERE/'input2.json', HERE/'trial_012.json', HERE/'trial_044.json',
                 HERE.parents[2]/'knotjob/17nh10647_48_order.json']:
        pd = json.loads(path.read_text())
        counts = layer_counts(pd,10)
        report[path.name] = dict(cap=10, crossings=len(pd), layer_counts=counts,
                                  total=sum(counts), full_prefix_found=len(counts)==len(pd)+1 and counts[-1]>0)
    print(json.dumps(report,indent=2))
