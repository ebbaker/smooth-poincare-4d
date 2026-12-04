#!/usr/bin/env python3
"""Prints what wirt.py finds on the bare E70 diagram (no ring): the crossings with their signs, the Wirtinger
relations and the two longitudes. To be compared by eye with E70, Section 3: eight crossings, all of sign -1,
longitude of F = c^-1 b^-1 L^-1 and longitude of L = b1^-1 F^-1 in E70's letters
(engine letters: F2 = E70's F, L1 = E70's L, p = plus strand with p0 = b, m = minus strand with m0 = c).
This tests the engine on one diagram. It proves nothing about the orbifold."""
from wirt import *
D = base_diagram()
names = [c['name'] for c in D.comps]
print("components:", names)
print("generators:", " ".join(D.gens))
print("crossings (over component, under component, sign):")
for x in sorted(D.crossings, key=lambda x: (x['under'][0], x['under'][1])):
    to, tu = x['to'], x['tu']
    eps = 1 if to[0]*tu[1] - to[1]*tu[0] > 0 else -1      # sign det(over tangent, under tangent), as in wirt.py
    print("   over", names[x['over'][0]], " under", names[x['under'][0]], " eps", eps)
print("number of crossings:", len(D.crossings))
print("Wirtinger relations:")
for r in D.relations():
    print("  ", r)
Fi, Li = D.name_index("F"), D.name_index("L")
def arc_after_under(ci, overname):
    oi = D.name_index(overname)
    for idx, x in enumerate(D.under[ci]):
        if x['over'][0] == oi: return idx
    raise RuntimeError
Fa, La = arc_after_under(Fi, "L"), arc_after_under(Li, "F")
print("chosen F arc:", D.arcname[(Fi, Fa)], "  longitude of F from it:", D.longitude_from(Fi, Fa))
print("chosen L arc:", D.arcname[(Li, La)], "  longitude of L from it:", D.longitude_from(Li, La))
