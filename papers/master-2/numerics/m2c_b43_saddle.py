"""Pure-braid page presentation for the exterior of the frozen B43 saddles.

Uppercase free letters denote inverses. Low planar Y faces the base paths.
Index 0 is the x surgery strand, 1 the y strand and 2..30 the section
parallels. The split root is based on the top side of its separate disk.
"""
import hashlib
import json
from fractions import Fraction
from itertools import permutations
from pathlib import Path

HERE = Path(__file__).resolve().parent


def sign_of_surd(a, b, radicand):
    """Sign of a + b*sqrt(radicand), all arguments rational and radicand > 0."""
    if a == 0 or b == 0 or (a > 0) == (b > 0):
        v = a if a else b
        return (v > 0) - (v < 0)
    difference = a*a - b*b*radicand
    return ((difference > 0) - (difference < 0)) * (1 if a > 0 else -1)


def read_charts():
    raw = (HERE / 'm2c_b43_material.json').read_bytes()
    digest = hashlib.sha256(raw).hexdigest()
    assert digest == '124f44695686b8b9b6c2e92feb3ef8dddc3b1c0657232188e95b18f1cd0c67a1'
    return json.loads(raw)


def slot_crossings(points):
    """A point is (base X, base Y, X slope in d=1-cos, Y coefficient of sin)."""
    events = []
    for i, (x1, y1, m1, n1) in enumerate(points):
        for j in range(i):
            x2, y2, m2, n2 = points[j]
            if m1 == m2:
                continue
            d = (x2 - x1) / (m1 - m2)
            if not 0 < d < 2:
                continue
            radicand = d*(2-d)
            for half in (1, -1):
                # Increasing d on first half, decreasing on second.
                i_from_left = (m1 - m2)*half > 0
                side = sign_of_surd(y1-y2, (n1-n2)*half, radicand)
                assert side != 0
                i_high = side > 0
                high, low = (i, j) if i_high else (j, i)
                power = 1 if i_from_left == i_high else -1
                events.append(((0 if half == 1 else 1, half*d, x1+m1*d),
                               high, low, power))
    events.sort()
    assert len({e[0] for e in events}) == len(events)
    order = sorted(range(len(points)), key=lambda i: points[i][0])
    initial = order.copy()
    crossings = []
    for _, high, low, power in events:
        a, b = order.index(high), order.index(low)
        assert abs(a-b) == 1 and (a < b) == (power == 1)
        order[a], order[b] = order[b], order[a]
        crossings.append((high, low, power))
    assert order == initial
    return crossings


def braid(charts):
    rows = charts['bands']
    words = json.loads((HERE / 'm2c_b42_split_handle.json').read_text())['relators']
    slots = []
    for k in range(7):
        points = [(Fraction(-1), Fraction(0), 0, 0), (Fraction(1), Fraction(0), 0, 0)]
        for row in rows:
            letter = words[row['donor']-1][k]
            m = 1 if letter.lower() == 'y' else -1
            n = (-m if letter.islower() else m)
            x,y = (Fraction(i, charts['xy_denominator']) for i in row['foot_xy'])
            points.append((x,y,m,n))
        slots.append(slot_crossings(points))
    return slots


def a5_tables():
    group = [p for p in permutations(range(5))
             if sum(p[i]>p[j] for i in range(5) for j in range(i+1,5)) % 2 == 0]
    index = {p:i for i,p in enumerate(group)}
    mul = [[index[tuple(p[k] for k in q)] for q in group] for p in group]
    inv = [row.index(0) for row in mul]
    con = [[mul[mul[g][h]][inv[g]] for h in range(60)] for g in range(60)]
    reps = sorted({min(con[g][h] for g in range(60)) for h in range(60)})
    return group, mul, inv, con, reps


def propagate(initial, crossings, mul, inv, conj):
    values = initial.copy()
    holes = [0, 0]
    for high, low, power in crossings:
        by = values[low]
        if power < 0:
            by = inv[by]
        values[high] = conj[by][values[high]]
        if high < 2:
            holes[high] = mul[by][holes[high]]
    return values, holes


def search():
    charts = read_charts()
    slots = braid(charts)
    crossings = [event for slot in slots for event in slot]
    group, mul, inv, conj, reps = a5_tables()
    rows = charts['bands']
    results = {h: {'fixed_meridians':0, 'both_fillings':0} for h in reps}
    witnesses = {}
    for a in range(60):
        for b in range(60):
            generators = {'x':a,'X':inv[a],'y':b,'Y':inv[b]}
            paths=[]
            for row in rows:
                g=0
                for c in row['basing']:
                    g=mul[g][generators[c]]
                paths.append(g)
            for h in reps:
                initial=[a,b]+[conj[inv[g]][h if row['sign']>0 else inv[h]]
                               for g,row in zip(paths,rows)]
                final,longitudes=propagate(initial,crossings,mul,inv,conj)
                if final != initial:
                    continue
                results[h]['fixed_meridians']+=1
                if longitudes != [0,0]:
                    continue
                results[h]['both_fillings']+=1
                if h and h not in witnesses:
                    witnesses[h]={'x':group[a], 'y':group[b], 'meridian':group[h]}
    assert results[0]['both_fillings']==3600
    return {'charts_sha256':'124f44695686b8b9b6c2e92feb3ef8dddc3b1c0657232188e95b18f1cd0c67a1',
            'slot_crossings':[len(s) for s in slots], 'group':'A5 in lexicographic order',
            'counts_for_each_fixed_meridian_representative':[
                {'h':group[h],**results[h]} for h in reps], 'witnesses':witnesses}


if __name__ == '__main__':
    print(json.dumps(search(),indent=2))
