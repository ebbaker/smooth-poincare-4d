#!/usr/bin/env python3
"""Finite checks for the spherical cases of the third master (Section 6 of the manuscript).

Supporting evidence only.  Elements of SO(4) are pairs (l, r) of unit quaternions
modulo the common sign, acting on S^3 by x -> l x r^{-1}.  Arithmetic is floating
point; two elements are identified when their coordinates agree to 1e-6, which is
far below the separation of distinct elements in the groups treated here.
Standard library only.  Run:  python3 -B spherical_cases.py
"""
import math, itertools

TOL = 1e-6

def qmul(a, b):
    a0, a1, a2, a3 = a; b0, b1, b2, b3 = b
    return (a0*b0 - a1*b1 - a2*b2 - a3*b3, a0*b1 + a1*b0 + a2*b3 - a3*b2,
            a0*b2 - a1*b3 + a2*b0 + a3*b1, a0*b3 + a1*b2 - a2*b1 + a3*b0)

def qinv(a):
    return (a[0], -a[1], -a[2], -a[3])

def pmul(x, y):
    return (qmul(x[0], y[0]), qmul(x[1], y[1]))

def pinv(x):
    return (qinv(x[0]), qinv(x[1]))

def key(x):
    v = list(x[0]) + list(x[1])
    s = 1.0
    for c in v:
        if abs(c) > 1e-7:
            s = 1.0 if c > 0 else -1.0
            break
    return tuple(int(round(s * c * 1e6)) for c in v)

ONE = (1.0, 0.0, 0.0, 0.0)
I = (0.0, 1.0, 0.0, 0.0); J = (0.0, 0.0, 1.0, 0.0)
OMEGA = (0.5, 0.5, 0.5, 0.5)
L8 = (math.sqrt(0.5), math.sqrt(0.5), 0.0, 0.0)          # order 8 in O*, outside T*
L4 = (0.0, math.sqrt(0.5), math.sqrt(0.5), 0.0)          # order 4 in O*, outside T*
PHI = (1 + math.sqrt(5)) / 2
ICO = (PHI / 2, (PHI - 1) / 2, 0.5, 0.0)                 # with OMEGA generates I*, real part cos 36

def cyc(m, k=1):
    t = 2 * math.pi * k / m
    return (math.cos(t), math.sin(t), 0.0, 0.0)

def generate(gens):
    """Closure of a finite set of pairs, as a dict key -> element."""
    e = (ONE, ONE)
    G = {key(e): e}
    frontier = [e]
    while frontier:
        new = []
        for x in frontier:
            for g in gens:
                y = pmul(x, g)
                k = key(y)
                if k not in G:
                    G[k] = y
                    new.append(y)
        frontier = new
        if len(G) > 20000:
            raise RuntimeError('group too large or not closed')
    return G

def normal_closure(elems, gens):
    """Normal closure in <gens> of the given elements."""
    seeds = {key(x): x for x in elems}
    changed = True
    N = generate(list(seeds.values()))
    while changed:
        changed = False
        for x in list(N.values()):
            for g in gens:
                y = pmul(pmul(g, x), pinv(g))
                if key(y) not in N:
                    seeds[key(y)] = y
                    changed = True
        if changed:
            N = generate(list(seeds.values()))
    return N

def has_fixed_point(x):
    return abs(x[0][0] - x[1][0]) < TOL

def is_identity(x):
    return key(x) == key((ONE, ONE))

def analyse(name, kgens, g):
    gens = kgens + [g]
    G = generate(gens)
    K = normal_closure(kgens, gens) if kgens else {key((ONE, ONE)): (ONE, ONE)}
    comm = [pmul(pmul(a, b), pmul(pinv(a), pinv(b))) for a, b in itertools.combinations(gens, 2)]
    D = normal_closure(comm, gens) if comm else {key((ONE, ONE)): (ONE, ONE)}
    k_free = all(is_identity(x) or not has_fixed_point(x) for x in K.values())
    # order of g modulo K
    n, y = 1, g
    while key(y) not in K:
        y = pmul(y, g); n += 1
    ncl = normal_closure([g], gens)
    # the coset gK and its K-conjugacy classes
    coset = {key(pmul(g, x)): pmul(g, x) for x in K.values()}
    classes, seen = [], set()
    for k0, x in coset.items():
        if k0 in seen:
            continue
        orbit = {k0: x}; frontier = [x]
        while frontier:
            new = []
            for u in frontier:
                for h in kgens:
                    for hh in (h, pinv(h)):
                        v = pmul(pmul(hh, u), pinv(hh))
                        if key(v) not in orbit:
                            orbit[key(v)] = v; new.append(v)
            frontier = new
        seen.update(orbit)
        classes.append(list(orbit.values()))
    rows = []
    for c in classes:
        x = c[0]
        weight = len(normal_closure([x], gens)) == len(G)
        fixed = all(has_fixed_point(u) for u in c)
        free = all(not has_fixed_point(u) for u in c)
        rows.append((round(x[0][0], 4), round(x[1][0], 4), len(c), weight, 'fixed' if fixed else 'free' if free else 'mixed'))
    rows.sort()
    twist = ((ONE, I))                                   # conjugation by (1, i)
    normalizes = all(key(pmul(pmul(twist, x), pinv(twist))) in G for x in gens)
    print('%-22s |G|=%5d |K|=%5d [G,G]=K:%s K free:%s G/K cyclic of order %d  <<g>>=G:%s  (1,i) normalizes:%s'
          % (name, len(G), len(K), set(D) == set(K), k_free, n, len(ncl) == len(G), normalizes))
    for rl, rr, size, weight, typ in rows:
        print('      class in gK: Re l=%8.4f Re r=%8.4f size %4d weight:%-5s %s' % (rl, rr, size, weight, typ))
    return len(G), len(K), rows

def main():
    print('Spherical cases: G = <K, g>, K acting freely, g a normal generator.  Fixed point iff Re l = Re r.')
    print('\n-- K trivial or cyclic')
    analyse('cyclic G, order 12', [], (cyc(12), cyc(12, 5)))
    for n in (3, 5, 7):
        analyse('K=C_%d, g=(j,j)' % n, [(ONE, cyc(n))], (J, J))
    print('\n-- K = Q_8, T^*, I^* (centralizer contains a circle; fixed type after a twist)')
    analyse('K=Q_8, g=(w,w)', [(I, ONE), (J, ONE)], (OMEGA, OMEGA))
    analyse('K=T^*, g=(l8,l8)', [(I, ONE), (J, ONE), (OMEGA, ONE)], (L8, L8))
    analyse('K=I^*, g=(t,t)', [(OMEGA, ONE), (ICO, ONE)], (ICO, ICO))
    print('\n-- family P: K = Q_8 x C_n, g = (w, j)')
    for n in (3, 5, 7, 9, 11, 13, 15, 17):
        analyse('P_%d' % n, [(I, ONE), (J, ONE), (ONE, cyc(n))], (OMEGA, J))
    print('\n-- family T: K = T^*_k x C_n, g = (l, j), l in O^* outside T^*')
    for n in (5, 7, 11):
        analyse('T_(1,%d)' % n, [(I, ONE), (J, ONE), (OMEGA, ONE), (ONE, cyc(n))], (L8, J))
    analyse('T_(2,1)', [(I, ONE), (J, ONE), (OMEGA, cyc(9))], (L8, J))
    analyse('T_(2,5)', [(I, ONE), (J, ONE), (OMEGA, cyc(9)), (ONE, cyc(5))], (L8, J))
    analyse('T_(1,1) twisted (control)', [(I, ONE), (J, ONE), (OMEGA, cyc(3))], (L8, J))
    print('\n-- family I: K = I^* x C_n, g = (l, j), l noncentral')
    for n in (7, 11):
        analyse('I_%d' % n, [(OMEGA, ONE), (ICO, ONE), (ONE, cyc(n))], (ICO, J))

if __name__ == '__main__':
    main()
