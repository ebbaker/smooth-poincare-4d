#!/usr/bin/env python3
"""Verify the frozen E03 signed action data without importing its generator."""

from collections import defaultdict
from fractions import Fraction
from itertools import combinations, permutations, product
import json
from pathlib import Path
import sys

Z = (0, 0)
U = ((4, 0), Z, Z, Z)
I = (Z, (4, 0), Z, Z)
J = (Z, Z, (4, 0), Z)
W = ((2, 0),) * 4
B = ((0, 2), (0, 2), Z, Z)
A = ((1, 1), (-1, 1), (2, 0), Z)
R = ((0, 2), (2, 0), Z, Z)
S = ((2, 0), (0, 2), Z, Z)

# These are the quaternion identities cos(2*pi*t) in the applicable fields.
COMMON = {(4, 0): '0', (2, 0): '1/6', Z: '1/4', (-2, 0): '1/3', (-4, 0): '1/2'}
TRACES = {
    2: {**COMMON, (0, 2): '1/8', (0, -2): '3/8'},
    3: {**COMMON, (0, 2): '1/12', (0, -2): '5/12'},
    5: {**COMMON, (1, 1): '1/10', (-1, 1): '1/5',
        (1, -1): '3/10', (-1, -1): '2/5'},
}


def qneg(q):
    return tuple((-a, -b) for a, b in q)


def qprod(d, q, r):
    # Multiply a scalar plus 3-vector using the dot and cross products.
    def pair_product(x, y):
        a, b = x
        c, e = y
        return (a*c + d*b*e, a*e + b*c)

    def coordinate(positive, negative):
        top = [pair_product(q[i], r[j]) for i, j in positive]
        bottom = [pair_product(q[i], r[j]) for i, j in negative]
        numerators = tuple(sum(col) - sum(other) for col, other in zip(zip(*top), zip(*bottom)))
        assert all(k % 4 == 0 for k in numerators)
        return tuple(k // 4 for k in numerators)

    out = [coordinate([(0, 0)], [(i, i) for i in (1, 2, 3)])]
    for i, j, k in ((1, 2, 3), (2, 3, 1), (3, 1, 2)):
        out.append(coordinate([(0, i), (i, 0), (j, k)], [(k, j)]))
    return tuple(out)


def pair(q, a=0, b=0):
    return q, a, b


# Independent frozen marks. Positive labels are ordered K generators followed by g.
def marks():
    def dihedral(p):
        gens = [pair(U, 2)] if p > 1 else []
        return (2, 2*p, True, gens + [pair(J, 0, 1)], 2*p, p, 2)

    out = {
        'C6': (3, 12, False, [pair(R, 5)], 6, 1, 6),
        'T_(1,1) twisted': (2, 6, True, [pair(I), pair(J), pair(W, 2), pair(B, 0, 1)], 48, 24, 2),
        'K=C3': dihedral(3),
        'K=Q8': (2, 6, False, [pair(I), pair(J), pair(W, 1)], 24, 8, 3),
        'K=T*': (2, 8, False, [pair(I), pair(J), pair(W), pair(B, 1)], 96, 24, 4),
        'K=I*': (5, 10, False, [pair(W), pair(A), pair(A, 1)], 600, 120, 5),
    }
    for n in (3, 5, 7, 9, 11):
        out[f'P_{n}'] = (2, 2*n, True, [pair(I), pair(J), pair(U, 2), pair(W, 0, 1)], 48*n, 8*n, 6)
    out.update({
        'T_(2,1)': (2, 18, True, [pair(I), pair(J), pair(W, 2), pair(B, 0, 1)], 144, 72, 2),
        'T_(1,5)': (2, 10, True, [pair(I), pair(J), pair(W), pair(U, 2), pair(B, 0, 1)], 240, 120, 2),
        'I* x C7': (5, 14, True, [pair(W), pair(A), pair(U, 2), pair(A, 0, 1)], 1680, 840, 2),
        'D_2 terminal': dihedral(1),
        'D_10 terminal': dihedral(5),
        'C3 terminal': (3, 6, False, [pair(S, 1)], 3, 1, 3),
    })
    return out


def check_subgroup_model(name, coordinates, subgroup, m):
    axes = (U, I, J, (Z, Z, Z, (4, 0)))
    q8 = set(axes) | {qneg(q) for q in axes}
    tetrahedral = q8 | {tuple((2*s, 0) for s in signs) for signs in product((1, -1), repeat=4)}
    actual = {coordinates[i] for i in subgroup}

    def direct(left, exponents):
        return {pair(q, e) for q in left for e in exponents}

    if name.startswith('P_'):
        assert actual == direct(q8, range(0, m, 2))
        expected_g = {pair(q, e, b) for q in tetrahedral for e in range(0, m, 2) for b in (0, 1)}
        assert set(coordinates) == expected_g
    elif name == 'K=Q8':
        assert actual == direct(q8, range(1))
    elif name == 'K=T*':
        assert actual == direct(tetrahedral, range(1))
    elif name == 'T_(1,5)':
        assert actual == direct(tetrahedral, range(0, m, 2))
    elif name in ('T_(2,1)', 'T_(1,1) twisted'):
        expected = set()
        w = U
        for a in range(m//2):
            expected.update(pair(qprod(2, w, q), 2*a) for q in q8)
            w = qprod(2, w, W)
        assert actual == expected
    elif name in ('K=I*', 'I* x C7'):
        extra = set()
        for p in permutations(range(4)):
            if sum(i > j for i, j in combinations(p, 2)) % 2 == 0:
                for signs in product((1, -1), repeat=4):
                    extra.add(tuple(tuple(s*c for c in A[i]) for s, i in zip(signs, p)))
        assert len(extra) == 96
        exponents = range(1) if name == 'K=I*' else range(0, m, 2)
        assert actual == direct(tetrahedral | extra, exponents)


def conjugation_checks(row, sizes, act, starts, words, inverse, subgroup, degree_one, quotient):
    coordinates = row['coordinates']
    d, m, dihedral = row['d'], row['m'], row['dihedral']
    name = row['name']
    angle = []
    right = []
    for raw_q, a, b in coordinates:
        angle.append(Fraction(TRACES[d][tuple(raw_q[0])]))
        right.append(Fraction(1, 4) if b else Fraction(min(a, m-a), m))
    fixed = {i for i, (l, r) in enumerate(zip(angle, right)) if l == r}
    fixed_k = (fixed & subgroup) - {0}
    assert fixed_k == set(row['k_fixed'])
    if name == 'T_(1,1) twisted':
        assert len(fixed_k) == 8 and act(starts[2], (2,)) in fixed_k
    else:
        assert not fixed_k

    class_of = {}
    for i, c in enumerate(row['classes']):
        x = c['representative']
        assert x in degree_one and x not in class_of
        orbit = {act(act(k, words[x]), words[inverse[k]]) for k in subgroup}
        assert len(orbit) == c['size'] and orbit <= degree_one
        assert all(y not in class_of and (y in fixed) == c['fixed_point'] for y in orbit)
        assert str(angle[x]) == c['left_turn'] and str(right[x]) == c['right_turn']
        assert sizes // len(quotient([(0, x)])) == c['normal_order']
        for y in orbit:
            class_of[y] = i

        # Independently check the stated adjustment or the centralizer obstruction.
        adjustment = c['adjustment']
        if x in fixed:
            assert adjustment == ['identity', '0']
        elif name == 'C6':
            assert adjustment == ['torus circle of slope (1,5)', '-1/12']
            assert angle[x] - Fraction(1, 12) == right[x] - Fraction(5, 12) == 0
        elif not dihedral:
            circle, turn = adjustment
            assert circle == 'right circle'
            assert all(coordinates[g][2] == 0 for g in starts)
            assert Fraction(coordinates[x][1], m) + Fraction(turn) == angle[x]
        else:
            assert adjustment is None
            assert any(b == 1 for _, _, b in coordinates)
            assert any(b == 0 and a not in (0, m//2) for _, a, b in coordinates)
            # A noncommuting pair in the left projection forces its centralizer to be ±1.
            left = [tuple(map(tuple, coordinates[g][0])) for g in starts]
            assert any(qprod(d, x, y) != qprod(d, y, x) for x, y in combinations(left, 2))
    assert set(class_of) == degree_one
    expected_classes(name, row['classes'], sizes)
    return class_of, angle


def expected_classes(name, classes, size):
    def profile(entries):
        return {Fraction(k): (count, normal, fixed) for k, count, normal, fixed in entries}

    expected = {
        'C6': [('1/12', 1, 6, False)],
        'K=C3': [('1/4', 3, 6, True)],
        'K=Q8': [('1/6', 4, 24, True), ('1/3', 4, 24, False)],
        'K=T*': [('1/8', 6, 96, True), ('3/8', 6, 96, False), ('1/4', 12, 96, False)],
        'K=I*': [('0', 1, 10, False), ('1/2', 1, 5, False), ('1/4', 30, 600, False),
                 *((a, 20, 600, False) for a in ('1/6', '1/3')),
                 *((a, 12, 600, a == '1/10') for a in ('1/10', '1/5', '3/10', '2/5'))],
        'I* x C7': [('0', 7, 28, False), ('1/2', 7, 28, False), ('1/4', 210, 1680, True),
                    *((a, 140, 1680, False) for a in ('1/6', '1/3')),
                    *((a, 84, 1680, False) for a in ('1/10', '1/5', '3/10', '2/5'))],
        'D_2 terminal': [('1/4', 1, 2, True)],
        'D_10 terminal': [('1/4', 5, 10, True)],
        'C3 terminal': [('1/6', 1, 3, True)],
    }
    if name.startswith('P_'):
        entries = [(a, size // 12, size, False) for a in ('1/6', '1/3')]
    elif name in ('T_(1,1) twisted', 'T_(2,1)', 'T_(1,5)'):
        entries = [(a, size // 8, size, False) for a in ('1/8', '3/8')]
        entries.append(('1/4', size // 4, size, True))
    else:
        entries = expected[name]
    actual = profile((c['left_turn'], c['size'], c['normal_order'], c['fixed_point']) for c in classes)
    assert actual == profile(entries) and len(actual) == len(classes)


def verify(row, spec):
    d, m, dihedral, source, size, k_size, d_order = spec
    assert (row['d'], row['m'], row['dihedral']) == (d, m, dihedral)
    assert (row['commutator_order'], row['quotient_order']) == (k_size, d_order)
    coordinates = [(tuple(map(tuple, q)), a, b) for q, a, b in row['coordinates']]
    steps = row['steps']
    starts = row['generators']
    n = len(source)
    assert len(set(coordinates)) == len(coordinates) == len(steps) == size
    assert coordinates[0] == pair(U) and [coordinates[i] for i in starts] == source
    assert all(qprod(d, q, (q[0], *qneg(q[1:]))) == U for q, _, _ in source)
    lookup = {x: i for i, x in enumerate(coordinates)}
    assert all(len(line) == 2*n and all(0 <= t < size for t in line) for line in steps)

    for i, (q, a, b) in enumerate(coordinates):
        assert 0 <= a < m and b in (0, 1)
        if dihedral:
            assert a % 2 == 0
        else:
            assert a < m//2 and b == 0
        for j, (r, c, e) in enumerate(source):
            l = qprod(d, q, r)
            exponent = (a + (-1)**b * c + b*e*(m//2)) % m
            t = steps[i][j]
            l1, a1, b1 = coordinates[t]
            assert b1 == (b + e) % 2
            assert (l1, a1) in ((l, exponent), (qneg(l), (exponent + m//2) % m))
            assert steps[t][j+n] == i

    def act(x, word):
        for j in word:
            x = steps[x][j]
        return x

    def words_for(columns):
        words = {0: ()}
        todo = [0]
        for x in todo:
            for j in columns:
                y = steps[x][j]
                if y not in words:
                    words[y] = (*words[x], j)
                    todo.append(y)
        return words

    words = words_for(range(n))
    subgroup = set(words_for(range(n-1)))
    assert len(words) == size and len(subgroup) == k_size
    check_subgroup_model(row['name'], coordinates, subgroup, m)
    inverse = [act(0, tuple(i+n for i in reversed(words[x]))) for x in range(size)]
    left = [[act(g, words[x]) for g in starts] for x in range(size)]
    edges = [steps[x][:n] + left[x] for x in range(size)]

    def quotient(relations):
        # Smallest two-sided multiplication congruence generated by relations.
        parents = list(range(size))

        def root(x):
            while x != parents[x]:
                parents[x] = parents[parents[x]]
                x = parents[x]
            return x

        todo = list(relations)
        for x, y in todo:
            a, b = root(x), root(y)
            if a != b:
                parents[a] = b
                todo.extend(zip(edges[x], edges[y]))
        fibres = defaultdict(set)
        for x in range(size):
            fibres[root(x)].add(x)
        return list(fibres.values())

    abelianization = quotient((steps[a][j], steps[b][i])
                              for (i, a), (j, b) in combinations(enumerate(starts), 2))
    assert len(abelianization) == d_order
    assert next(f for f in abelianization if 0 in f) == subgroup
    g = starts[-1]
    coset = {act(g, words[k]) for k in subgroup}
    power = 0
    for exponent in range(1, d_order+1):
        power = steps[power][n-1]
        assert (power in subgroup) == (exponent == d_order)

    class_of, angle = conjugation_checks(row, size, act, starts, words, inverse, subgroup, coset, quotient)
    assert row['classes'][class_of[g]]['normal_order'] == size
    if dihedral:
        twist = [lookup.get((qneg(q) if b else q, a, b)) for q, a, b in coordinates]
        if all(twist[g] is not None for g in starts):
            assert row['switch'] == [class_of[twist[c['representative']]] for c in row['classes']]
            assert all(angle[x] + angle[twist[x]] == Fraction(1, 2) for x in coset)
        else:
            assert row['switch'] is None
        if row['name'].startswith(('P_', 'T_', 'I* x')):
            assert row['switch'] is not None

    if row['name'] in ('D_2 terminal', 'K=C3', 'D_10 terminal'):
        # Independent rotation model: q -> j q j^-1, plus the degree-one orbit.
        qinv = qneg(J)
        axis = (U, I, J, (Z, Z, Z, (4, 0)))
        assert tuple(qprod(d, qprod(d, J, q), qinv) for q in axis) == (axis[0], qneg(axis[1]), axis[2], qneg(axis[3]))
        rotations = [lookup[pair(U, 2*j)] for j in range(k_size)]
        assert g == lookup[pair(J, 0, 1)] and steps[g][n-1] == 0
        for x in range(k_size):
            tx = act(g, words[rotations[x]])
            attained = set()
            for y in range(k_size):
                k = rotations[y]
                conjugate = act(act(k, words[tx]), words[inverse[k]])
                assert conjugate == act(g, words[rotations[(x - 2*y) % k_size]])
                attained.add(conjugate)
            assert attained == coset
    if row['name'] == 'C3 terminal':
        # Conjugation by e^(i*pi/3) fixes 1 and i and has order three on j,k.
        k = (Z, Z, Z, (4, 0))
        s_inv = (S[0], *qneg(S[1:]))
        assert qprod(d, qprod(d, S, U), s_inv) == U
        assert qprod(d, qprod(d, S, I), s_inv) == I
        assert qprod(d, qprod(d, S, J), s_inv) == (Z, Z, (-2, 0), (0, 2))
        assert qprod(d, qprod(d, S, k), s_inv) == (Z, Z, (0, -2), (-2, 0))
        assert len(coset) == 1 and len(subgroup) == 1


def main():
    if not __debug__:
        raise RuntimeError('verification requires Python assertions')
    path = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).with_name('signed_actions.json')
    rows = json.loads(path.read_text())
    expected = marks()
    assert [r['name'] for r in rows] == list(expected)
    for row in rows:
        verify(row, expected[row['name']])
        print(f"verified {row['name']:<19} {len(row['coordinates']):4} signed action rows")


if __name__ == '__main__':
    main()
