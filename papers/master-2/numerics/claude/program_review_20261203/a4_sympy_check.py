# Independent order check of the twisted orbit group with sympy's Todd-Coxeter (not GAP).
# Presentation: generators F, L, b, c, z ; ring A4 (around L and the old minus strand), ring slope (1,q), filling slope a+s*mu.
# k = (d-8)/3 is the corner exponent of the repo's E03 family (k=3 is d=17, k=1 is d=11).
import sys, time
from sympy.combinatorics.free_groups import free_group
from sympy.combinatorics.fp_groups import FpGroup
from sympy.combinatorics.coset_table import coset_enumeration_r, coset_enumeration_c

def presentation(k, q, s):
    Fr, F, L, b, c, z = free_group("F, L, b, c, z")
    comm = lambda x, y: x*y*x**-1*y**-1
    Lhi = z**-1*L*z
    chi = z**-1*c*z
    b1 = L*b*L**-1
    btop = F*b1*F**-1
    ctop = F*chi*F**-1
    lamF = c**-1*b**-1*L**-1
    lamL = z*b1**-1*F**-1
    lamZ = Lhi*chi
    rels = [b**2, c**2, comm(F, lamF), comm(L, lamL), comm(z, lamZ), F**3*lamF**-2,
            (b*btop)**2*(ctop*btop)**-k, z*lamZ**q, L**(s-1)*lamL]
    return Fr, (F, L, b, c, z), rels

for (k, q, s) in [(3, 2, 2), (1, 2, 2), (5, 2, 2), (-1, 2, 2)]:
    Fr, gens, rels = presentation(k, q, s)
    G = FpGroup(Fr, rels)
    t = time.time()
    # coset enumeration over the trivial subgroup; a completed, compressed table has one row per group element
    C = coset_enumeration_c(G, [], max_cosets=200000)
    C.compress(); C.standardize()
    n = len(C.table)
    Cr = coset_enumeration_r(G, [], max_cosets=200000)
    Cr.compress()
    assert len(Cr.table) == n, (len(Cr.table), n)
    print(f"k={k} d={3*k+8} q={q} s={s}: order {n}  (expected 2*(k+8) = {2*(k+8)})  [{time.time()-t:.1f}s]", flush=True)
