#!/usr/bin/env python3
"""Generate exact quaternion group data for the frozen SP4-M3-E03 range."""

import argparse
from fractions import Fraction
from functools import lru_cache
from itertools import combinations
import json
from pathlib import Path

# A coordinate (a,b) means (a + b sqrt(D))/4. The nontrivial D values
# used on the left are 2 (octahedral), 3 (cyclic), and 5 (icosahedral).
ZERO = (0, 0)
ONE = ((4, 0), ZERO, ZERO, ZERO)
I = (ZERO, (4, 0), ZERO, ZERO)
J = (ZERO, ZERO, (4, 0), ZERO)
OMEGA = ((2, 0),) * 4
L8 = ((0, 2), (0, 2), ZERO, ZERO)
ICO = ((1, 1), (-1, 1), (2, 0), ZERO)
C12 = ((0, 2), (2, 0), ZERO, ZERO)
C6 = ((2, 0), (0, 2), ZERO, ZERO)
# Each entry gives the signed quaternion real part via its unsigned angle.
ANGLES = {
    1: (0, 1), 2: (1, 2), 3: (1, 3), 4: (1, 4), 6: (1, 6),
    (5, True): (1, 5), (5, False): (2, 5),
    (8, True): (1, 8), (8, False): (3, 8),
    (10, True): (1, 10), (10, False): (3, 10),
    (12, True): (1, 12), (12, False): (5, 12),
}


def neg(q):
    return tuple((-a, -b) for a, b in q)


def conjugate(q):
    return (q[0], *neg(q[1:]))


@lru_cache(maxsize=None)
def hamilton(d, q, r):
    # Row k lists the signed coordinates of each term of (q*r)[k].
    terms = (
        ((0, 0, 1), (1, 1, -1), (2, 2, -1), (3, 3, -1)),
        ((0, 1, 1), (1, 0, 1), (2, 3, 1), (3, 2, -1)),
        ((0, 2, 1), (1, 3, -1), (2, 0, 1), (3, 1, 1)),
        ((0, 3, 1), (1, 2, 1), (2, 1, -1), (3, 0, 1)),
    )
    out = []
    for row in terms:
        a, b = 0, 0
        for i, j, sign in row:
            x, y = q[i]
            z, w = r[j]
            a += sign * (x * z + d * y * w)
            b += sign * (x * w + y * z)
        if a % 4 or b % 4:
            raise ValueError('product left the required quaternion lattice')
        out.append((a // 4, b // 4))
    return tuple(out)


def positive(a, b, d):
    if a >= 0 and b >= 0:
        return (a, b) != ZERO
    if a <= 0 and b <= 0:
        return False
    return a * a > d * b * b if a > 0 else d * b * b > a * a


@lru_cache(maxsize=None)
def real_angle(d, q):
    power = ONE
    for order in range(1, 13):
        power = hamilton(d, power, q)
        if power == ONE:
            label = order if order in ANGLES else (order, positive(*q[0], d))
            return Fraction(*ANGLES[label])
    raise ValueError('unsupported left quaternion order')


def elt(q, exponent=0, flip=0):
    return (q, exponent, flip)


IDENTITY = elt(ONE)


class SphericalGroup:
    """Pair (q,u^a j^b), u turns by 1/m around the designated right axis."""

    def __init__(self, d, m, dihedral=False):
        self.d = d
        self.m = m
        self.half = m // 2
        self.dihedral = dihedral

    def reduce(self, q, a, b):
        a %= self.m
        # In the dihedral rows m/2 is odd. Choose the lift with a even,
        # so the marked coset retains right lifts in jC_(m/2).
        change_sign = a % 2 if self.dihedral else a >= self.half
        if change_sign:
            return elt(neg(q), (a + self.half) % self.m, b)
        return elt(q, a, b)

    def mul(self, x, y):
        q, a, b = x
        r, c, e = y
        if b:
            c = -c + self.half * e
        return self.reduce(hamilton(self.d, q, r), a + c, b ^ e)

    def inv(self, x):
        q, a, b = x
        return self.reduce(conjugate(q), a + self.half if b else -a, b)

    def conj(self, x, y):
        return self.mul(self.mul(x, y), self.inv(x))

    def power(self, x, n):
        out = IDENTITY
        for _ in range(n):
            out = self.mul(out, x)
        return out

    def angle(self, x):
        return real_angle(self.d, x[0])

    def right_angle(self, x):
        _, a, b = x
        return Fraction(1, 4) if b else Fraction(min(a, self.m - a), self.m)

    def fixed(self, x):
        return self.angle(x) == self.right_angle(x)

    def generate(self, seeds):
        elements = {IDENTITY: 0}
        queue = [IDENTITY]
        for x in queue:
            for y in seeds:
                v = self.mul(x, y)
                if v not in elements:
                    elements[v] = len(queue)
                    queue.append(v)
        return elements

    def orbit(self, x, gens):
        seen = {x}
        queue = [x]
        for y in queue:
            for gen in gens:
                v = self.conj(gen, y)
                if v not in seen:
                    seen.add(v)
                    queue.append(v)
        return seen

    def normal(self, seeds, gens):
        conjugates = set().union(*(self.orbit(seed, gens) for seed in seeds))
        return set(self.generate(conjugates))

    def witness(self, x):
        # Finite centralizer adjustment for the accepted cases with a circle.
        # The stored turns refer to the named left and right axes, with the
        # right adjustment along the same signed cyclic circle as r.
        if self.fixed(x):
            return ('identity', '0')
        if self.dihedral:
            return None
        if x == elt(C12, 5) and self.d == 3:
            return ('torus circle of slope (1,5)', '-1/12')
        return ('right circle', str(self.angle(x) - Fraction(x[1], self.m)))


CYCLIC = ('C6', SphericalGroup(3, 12), (), elt(C12, 5))
NEGATIVE = ('T_(1,1) twisted', SphericalGroup(2, 6, True),
            (elt(I), elt(J), elt(OMEGA, 2)), elt(L8, 0, 1))
TERMINAL_CYCLIC = ('C3 terminal', SphericalGroup(3, 6), (), elt(C6, 1))


def dihedral(n):
    k = (elt(ONE, 2),) if n > 1 else ()
    return SphericalGroup(2, 2*n, True), k, elt(J, 0, 1)


CASES = [
    CYCLIC, NEGATIVE,
    ('K=C3', *dihedral(3)),
    ('K=Q8', SphericalGroup(2, 6), (elt(I), elt(J)), elt(OMEGA, 1)),
    ('K=T*', SphericalGroup(2, 8), (elt(I), elt(J), elt(OMEGA)), elt(L8, 1)),
    ('K=I*', SphericalGroup(5, 10), (elt(OMEGA), elt(ICO)), elt(ICO, 1)),
    *((f'P_{n}', SphericalGroup(2, 2*n, True), (elt(I), elt(J), elt(ONE, 2)),
       elt(OMEGA, 0, 1)) for n in (3, 5, 7, 9, 11)),
    ('T_(2,1)', SphericalGroup(2, 18, True),
     (elt(I), elt(J), elt(OMEGA, 2)), elt(L8, 0, 1)),
    ('T_(1,5)', SphericalGroup(2, 10, True),
     (elt(I), elt(J), elt(OMEGA), elt(ONE, 2)), elt(L8, 0, 1)),
    ('I* x C7', SphericalGroup(5, 14, True),
     (elt(OMEGA), elt(ICO), elt(ONE, 2)), elt(ICO, 0, 1)),
    ('D_2 terminal', *dihedral(1)), ('D_10 terminal', *dihedral(5)),
    TERMINAL_CYCLIC,
]


def classify(name, model, kgens, g):
    gens = (*kgens, g)
    group = model.generate(gens)
    members = tuple(group)
    k = set(model.generate(kgens))
    normals = [model.conj(a, b) in k for a in gens for b in kgens]
    assert all(normals), name

    commutators = [model.mul(model.conj(a, b), model.inv(b))
                   for a, b in combinations(gens, 2)]
    assert model.normal(commutators, gens) == k, name
    degree_one = {model.mul(g, x) for x in k}
    order_quotient = next(n for n in range(1, len(group) + 1) if model.power(g, n) in k)
    assert order_quotient * len(k) == len(group), name
    k_fixed = [group[x] for x in members if x in k and x != IDENTITY and model.fixed(x)]

    classes = []
    class_index = {}
    for x in members:
        if x not in degree_one or x in class_index:
            continue
        orbit = model.orbit(x, kgens)
        fixed = model.fixed(x)
        assert all(model.fixed(y) == fixed and y in degree_one for y in orbit)
        for y in orbit:
            class_index[y] = len(classes)
        size_normal = len(model.normal([x], gens))
        adjustment = model.witness(x)
        classes.append({'representative': group[x], 'size': len(orbit),
                        'normal_order': size_normal, 'fixed_point': fixed,
                        'left_turn': str(model.angle(x)), 'right_turn': str(model.right_angle(x)),
                        'adjustment': adjustment})
    assert set(class_index) == degree_one

    # (1,i) negates a right j-component and fixes all right rotations.
    switch = None
    if model.dihedral:
        def twist(x):
            q, a, b = x
            return model.reduce(q, a + b * model.half, b)
        if all(twist(x) in group for x in gens):
            switch = [class_index[twist(members[c['representative']])] for c in classes]

    signed_gens = (*gens, *(model.inv(x) for x in gens))
    return {'name': name, 'd': model.d, 'm': model.m, 'dihedral': model.dihedral,
            'generators': [group[x] for x in gens], 'coordinates': members,
            'steps': [[group[model.mul(x, y)] for y in signed_gens] for x in members],
            'commutator_order': len(k), 'quotient_order': order_quotient,
            'k_fixed': k_fixed, 'classes': classes, 'switch': switch}


def summary(row):
    order = len(row['coordinates'])
    print(f"{row['name']:19} |G|={order:4} |K|={row['commutator_order']:3} "
          f"d={row['quotient_order']:2} K free={not row['k_fixed']} "
          f"K nonidentity fixed={len(row['k_fixed'])}")
    for i, c in enumerate(row['classes']):
        switch = row['switch'][i] if row['switch'] is not None else '-'
        print(f"  row {c['representative']:4} turn(L,R)=({c['left_turn']},{c['right_turn']}) "
              f"class={c['size']:3} normal={c['normal_order']:4} "
              f"fixed={c['fixed_point']} switch={switch} adjustment={c['adjustment']}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--controls', action='store_true')
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    results = []
    print('Prior control expectations: C6 passes; twisted k=1 fails K freeness.')
    for case in CASES[:2] if args.controls else CASES:
        row = classify(*case)
        if case is CYCLIC:
            assert len(row['coordinates']) == 6 and row['commutator_order'] == 1
            assert len(row['classes']) == 1 and row['classes'][0]['normal_order'] == 6
            assert row['classes'][0]['adjustment'] is not None and not row['k_fixed']
        elif case is NEGATIVE:
            model, kgens = case[1:3]
            witness = model.power(kgens[-1], 2)
            assert witness != IDENTITY and witness in [row['coordinates'][i] for i in row['k_fixed']]
        else:
            assert not row['k_fixed']
        summary(row)
        results.append(row)
    if args.output:
        args.output.write_text(json.dumps(results, separators=(',', ':')) + '\n')


if __name__ == '__main__':
    main()
