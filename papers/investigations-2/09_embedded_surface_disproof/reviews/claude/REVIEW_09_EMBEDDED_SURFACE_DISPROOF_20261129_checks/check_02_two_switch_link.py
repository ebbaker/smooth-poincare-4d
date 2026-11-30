"""Independent check of the 52-crossing two-switch link L_* of investigations-2/09 (notes E45, review E46).
Written for the Claude review of 29 November 2026.
The PD below is the one printed by numerics/e45_two_switch_link.py of the branch.
Needs: pip install snappy sympy."""
import warnings; warnings.filterwarnings("ignore")
import spherogram, sympy
from sympy.matrices.normalforms import smith_normal_form

results = []
def check(name, ok):
    results.append((name, bool(ok)))
    print(("PASS " if ok else "FAIL ") + name)

PD = [[11,1,12,48],[36,1,37,2],[59,3,60,2],[47,11,48,10],[46,37,47,38],[45,59,46,58],[104,9,49,10],[49,39,50,38],[50,57,51,58],[5,15,6,14],[42,15,43,16],[53,17,54,16],[4,33,5,34],[43,33,44,32],[52,31,53,32],[3,63,4,62],[44,63,45,64],[51,65,52,64],[19,7,20,6],[28,7,29,8],[67,9,68,8],[18,41,19,42],[29,41,30,40],[66,39,67,40],[17,55,18,54],[30,55,31,56],[65,57,66,56],[73,12,74,13],[74,36,75,35],[75,60,76,61],[13,78,14,79],[34,78,35,77],[61,76,62,77],[20,80,21,79],[27,80,28,81],[68,82,69,81],[98,21,99,22],[26,99,27,100],[69,101,70,100],[22,97,23,98],[25,97,26,96],[70,95,71,96],[86,23,87,24],[87,25,88,24],[88,71,89,72],[72,85,73,86],[91,82,92,83],[83,103,84,102],[84,93,85,94],[94,89,95,90],[101,91,102,90],[92,104,93,103]]
L = spherogram.Link(PD)
check("two components, 52 crossings, linking number 0", len(L.link_components) == 2 and len(L.crossings) == 52 and L.linking_matrix() == [[0, 0], [0, 0]])
unknotted = True
for i in range(2):
    K = L.sublink(i)
    if len(K.crossings) > 0:
        K.simplify('global')
    unknotted &= (len(K.crossings) == 0) or K.knot_floer_homology()['total_rank'] == 1
check("each component alone is an unknot", unknotted)

# colouring matrix: at each crossing 2*over - under_in - under_out; its cokernel modulo one arc is H_1 of the double branched cover
parent = {}
def find(x):
    parent.setdefault(x, x)
    while parent[x] != x:
        parent[x] = parent[parent[x]]; x = parent[x]
    return x
def union(a, b): parent[find(a)] = find(b)
cs = L.crossings
for c in cs:
    union((c, 1), (c, 3))                 # the over strand occupies positions 1 and 3
    for i in range(4):
        union((c, i), tuple(c.adjacent[i]))
arcs = sorted({find((c, i)) for c in cs for i in range(4)}, key=lambda x: (str(x[0]), x[1]))
idx = {a: k for k, a in enumerate(arcs)}
M = sympy.zeros(len(cs), len(arcs))
for r, c in enumerate(cs):
    M[r, idx[find((c, 1))]] += 2
    M[r, idx[find((c, 0))]] -= 1
    M[r, idx[find((c, 2))]] -= 1
snf = smith_normal_form(M[:, 1:], domain=sympy.ZZ)
diag = [abs(snf[i, i]) for i in range(min(snf.shape)) if snf[i, i] != 0]
check("H_1 of the double branched cover is cyclic of order 112 (so the determinant is nonzero and the link is not a slice link)",
      [d for d in diag if d != 1] == [112] and len(diag) == M.shape[1] - 1)

print()
print(len(results), "checks,", sum(1 for _, ok in results if not ok), "failures")
