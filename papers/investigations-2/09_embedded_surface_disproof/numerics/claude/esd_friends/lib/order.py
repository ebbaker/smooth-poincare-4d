"""Crossing orders of small girth for tangle-scanning Khovanov computations."""
import random

def girth_profile(pd):
    seen = {}
    open_edges = set()
    prof = []
    for c in pd:
        for e in c:
            if e in open_edges:
                open_edges.remove(e)
            else:
                open_edges.add(e)
        prof.append(len(open_edges))
    return prof

def greedy_order(pd, start=0, rng=None):
    pd = [list(c) for c in pd]
    n = len(pd)
    remaining = set(range(n))
    order = [start]; remaining.discard(start)
    open_edges = set(pd[start])
    # handle repeated labels inside one crossing (kinks)
    for e in set(pd[start]):
        if pd[start].count(e) == 2:
            open_edges.discard(e)
    while remaining:
        best = None; bestkey = None
        for i in remaining:
            c = pd[i]
            shared = sum(1 for e in set(c) if e in open_edges)
            new = len(open_edges) + len(set(c)) - 2 * shared - 2 * sum(1 for e in set(c) if c.count(e) == 2)
            key = (new, -shared, rng.random() if rng else i)
            if bestkey is None or key < bestkey:
                bestkey = key; best = i
        c = pd[best]
        for e in set(c):
            if c.count(e) == 2:
                continue
            if e in open_edges: open_edges.remove(e)
            else: open_edges.add(e)
        order.append(best); remaining.discard(best)
    return order

def best_order(pd, tries=200, seed=0):
    rng = random.Random(seed)
    n = len(pd)
    best = None; bestkey = None
    for t in range(tries):
        start = rng.randrange(n)
        o = greedy_order(pd, start, rng)
        q = [pd[i] for i in o]
        prof = girth_profile(q)
        key = (max(prof), sum(x * x for x in prof))
        if bestkey is None or key < bestkey:
            bestkey = key; best = q
    return best, bestkey
