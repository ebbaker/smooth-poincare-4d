"""Canonical simultaneous S5 orbits of the two one-trivial-hole A5 slices."""
from itertools import permutations
import json

S5 = list(permutations(range(5)))
A5 = [p for p in S5 if sum(b < a for i, a in enumerate(p) for b in p[i+1:]) % 2 == 0]


def relabel(s):
    inverse = [s.index(i) for i in range(5)]
    return [A5.index(tuple(s[p[i]] for i in inverse)) for p in A5]


def freeze():
    actions = list(map(relabel, S5))
    used = set()
    rows = []
    for h in range(1, 60):
        for k in range(1, 60):
            if (h, k) in used:
                continue
            orbit = {(a[h], a[k]) for a in actions}
            assert not (used & orbit) and min(orbit) == (h, k)
            used.update(orbit)
            rows.append(dict(h=h, k=k, size=len(orbit), B45=(1, 16) in orbit))
    fixed_nonidentity = [sum(k == a[k] for k in range(1, 60)) for a in actions]
    assert len(used) == 59**2 and sum(t*t for t in fixed_nonidentity) == 120*len(rows)
    assert len(rows) == 37 and sum(r['B45'] for r in rows) == 1
    return dict(index="lexicographic even permutations of 01234, zero based",
                sides=dict(X=["h", 0, "k"], Y=["h", "k", 0]), rows=rows)


if __name__ == "__main__":
    print(json.dumps(freeze(), indent=2))
