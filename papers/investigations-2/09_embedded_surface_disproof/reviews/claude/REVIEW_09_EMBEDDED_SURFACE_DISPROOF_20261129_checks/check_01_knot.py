"""Independent checks of the knot-level facts used in investigations-2/09 for 16n68278.
Written for the Claude review of 29 November 2026.
Needs: pip install snappy snappy_16_knots   (brings spherogram and knot_floer_homology)."""
import warnings; warnings.filterwarnings("ignore")
import itertools
from collections import Counter, defaultdict
from math import comb
import snappy, spherogram

results = []
def check(name, ok):
    results.append((name, bool(ok)))
    print(("PASS " if ok else "FAIL ") + name)

# The signed planar diagram frozen in 07/01 note E08 (labels 1..32)
PD1 = [[4,2,5,1],[2,8,3,7],[8,4,9,3],[14,5,15,6],[6,15,7,16],[9,17,10,16],[29,10,30,11],[11,28,12,29],
       [21,12,22,13],[13,20,14,21],[24,17,25,18],[18,32,19,31],[19,26,20,27],[27,22,28,23],[30,24,31,23],[25,1,26,32]]
n = len(PD1); N = 2*n
def succ(a): return a % N + 1

M = snappy.Manifold('K16n68278')
check("the frozen diagram is SnapPy's diagram of K16n68278 with every label shifted by one",
      [tuple(v - 1 for v in row) for row in PD1] == [tuple(x) for x in M.link().PD_code()])
L = spherogram.Link(PD1)
check("its exterior is isometric to the census manifold K16n68278", L.exterior().is_isometric_to(M))

signs = [(-1 if succ(b) == d else 1) for a, b, c, d in PD1]
check("seven positive and nine negative crossings", (signs.count(1), signs.count(-1)) == (7, 9))

k = L.knot_floer_homology()
table = defaultdict(dict)
alex = Counter()
for (A, Mas), rk in k['ranks'].items():
    table[A - Mas][A] = rk
    alex[A] += (-1)**Mas * rk
rows = {delta: [table[delta].get(A, 0) for A in range(-3, 4)] for delta in table}
check("knot Floer homology: Seifert genus 3, total rank 97, tau = nu = epsilon = 0",
      k['seifert_genus'] == 3 and k['total_rank'] == 97 and (k['tau'], k['nu'], k['epsilon']) == (0, 0, 0))
check("ranks by delta = A - M: row 0 is (2,7,10,11,10,7,2) and row -1 is (2,7,10,10,10,7,2)",
      rows == {0: [2, 7, 10, 11, 10, 7, 2], -1: [2, 7, 10, 10, 10, 7, 2]})
check("graded Euler characteristic: Alexander polynomial 1", {A: c for A, c in alex.items() if c} == {0: 1})

def torsion_orders(variable):
    kc = L.knot_floer_homology(complex=True)
    gens, diffs = kc['generators'], kc['differentials']
    out = defaultdict(dict)
    for (x, y), c in diffs.items():
        if c % 2 == 0: continue
        dA, dM = gens[x][0] - gens[y][0], gens[x][1] - gens[y][1]
        a = (1 - dM)//2; b = dA + a          # the arrow carries U^a V^b, and ab = 0 in this complex
        assert (1 - dM) % 2 == 0 and a >= 0 and b >= 0 and a*b == 0
        if variable == 'V' and a == 0: out[x][y] = b
        if variable == 'U' and b == 0: out[x][y] = a
    orders, alive = [], set(gens)
    while True:                              # cancel an arrow of least exponent; standard reduction over F_2[V]
        best = None
        for x in out:
            for y, e in out[x].items():
                if best is None or e < best[2]: best = (x, y, e)
        if best is None: break
        x, y, e = best
        into_y = [(zz, out[zz][y]) for zz in out if zz != x and y in out[zz]]
        from_x = [(ww, f) for ww, f in out[x].items() if ww != y]
        for zz, e1 in into_y:
            del out[zz][y]
            for ww, e2 in from_x:
                if ww in out[zz]:
                    assert out[zz][ww] == e1 + e2 - e; del out[zz][ww]
                else:
                    out[zz][ww] = e1 + e2 - e
        del out[x]; out.pop(y, None)
        for zz in list(out):
            out[zz].pop(x, None); out[zz].pop(y, None)
            if not out[zz]: del out[zz]
        alive -= {x, y}; orders.append(e)
    return Counter(orders), len(alive)
oV, fV = torsion_orders('V'); oU, fU = torsion_orders('U')
check("one-variable complexes: homology F[v] + (F[v]/v)^48 for v, and the same for u; both torsion orders are 1",
      dict(oV) == {1: 48} and dict(oU) == {1: 48} and fV == fU == 1)

def switch(row):
    a, b, c, d = row
    return [b, c, d, a] if succ(b) == d else [d, a, b, c]
def is_unknot(pd): return spherogram.Link(pd).knot_floer_homology()['total_rank'] == 1
singles = [i + 1 for i in range(n) if is_unknot([switch(r) if j == i else r for j, r in enumerate(PD1)])]
pairs = [(i + 1, j + 1) for i, j in itertools.combinations(range(n), 2)
         if is_unknot([switch(r) if t in (i, j) else r for t, r in enumerate(PD1)])]
check("no single crossing change of this diagram gives the unknot", singles == [])
check("changing rows 1 and 7 (opposite signs) gives the unknot", (1, 7) in pairs and signs[0] == -signs[6])
print("   all unknotting pairs of this diagram:", pairs)

# Khovanov Euler characteristic by the state sum of the manuscript
neg = signs.count(-1); pos = signs.count(1)
def circles(state):
    parent = list(range(N + 1))
    def find(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]; x = parent[x]
        return x
    for bit, (a, b, c, d) in zip(state, PD1):
        for u, v in (((a, b), (c, d)) if bit == 0 else ((a, d), (b, c))):
            parent[find(u)] = find(v)
    return len({find(x) for x in range(1, N + 1)})
poly = Counter()
for state in itertools.product((0, 1), repeat=n):
    r = sum(state); kc = circles(state)
    for j in range(kc + 1):
        poly[r + pos - 2*neg + kc - 2*j] += (-1)**(r - neg)*comb(kc, j)
coeffs = [poly[d] for d in range(-13, 14, 2)]
check("state sum: coefficients at q^-13,...,q^13 are 1,-2,2,-1,-1,2,-2,4,-2,1,1,-2,2,-1 and nothing lies outside",
      coeffs == [1, -2, 2, -1, -1, 2, -2, 4, -2, 1, 1, -2, 2, -1] and all(v == 0 for d, v in poly.items() if abs(d) > 13))
sA, sB = circles((0,)*n), circles((1,)*n)
check("this diagram has Turaev genus (16 + 2 - s_A - s_B)/2 = 3", (n + 2 - sA - sB)//2 == 3)


# Correction terms of S^3_{9/2}(T_{2,3} # T_{2,3}), the double branched cover of D_+(T_{2,3},2), by the Ni-Wu formula.
# V_0 = V_1 = 1 and V_i = 0 for i >= 2 for T_{2,3} # T_{2,3} (its complex is that of T_{2,5} plus an acyclic summand; from memory).
from fractions import Fraction as Fr
def d_lens(p, q, i):
    if p == 1: return Fr(0)
    return Fr(-1, 4) + Fr((2*i + 1 - p - q)**2, 4*p*q) - d_lens(q, p % q, i % q)
V = lambda i: 1 if i in (0, 1) else 0
p_, q_ = 9, 2
ds = [d_lens(p_, q_, i) - 2*max(V(i // q_), V((p_ + q_ - 1 - i) // q_)) for i in range(p_)]
check("correction terms of the 9/2 surgery are (1/9)(-10,-10,-18,-16,-4,0,-4,-16,-18)",
      ds == [Fr(v, 9) for v in (-10, -10, -18, -16, -4, 0, -4, -16, -18)])
check("on the connected sum of two copies exactly one of the 81 sums vanishes", sum(1 for a in ds for b in ds if a + b == 0) == 1)

print()
print(len(results), "checks,", sum(1 for _, ok in results if not ok), "failures")
