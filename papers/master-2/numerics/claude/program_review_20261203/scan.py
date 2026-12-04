#!/usr/bin/env python3
"""Scan of 'twice-twisted' presentations of the odd order-17 prism sphere (reviewer's probe, Claude, 3 Dec 2026).
For a ring beta' around one strand of L and one strand of the singular knot, do surgery on beta' with slope
m + q*lambda (q = +-2) and fill L with slope a + s*mu;  relation  L^(s-1) * lambda_L = 1  as in E70.
Writes a GAP input file; GAP does bounded coset enumeration."""
import math, sys, subprocess, json
from wirt import *

def Lpt(deg):
    t = math.radians(deg); return (1+1.5*math.cos(t), 1.5*math.sin(t))

CANDS = {
 # name: (point on L, point on singular strand, ring ext, ring half-width)
 "A1_inL_left_plus":     (Lpt(180), (1.0, 0.0), 0.18, 0.10),
 "A2_inL_topright_plus": (Lpt(84), (1.0, 1.25), 0.05, 0.035),
 "A3_inL_botright_plus": (Lpt(-84), (1.0, -1.25), 0.05, 0.035),
 "A4_outL_left_minus":   (Lpt(180), (-1.0, 0.0), 0.18, 0.10),
 "A5_outL_top_plus":     (Lpt(100), (1.0, 1.62), 0.05, 0.03),
 "A6_outL_bot_plus":     (Lpt(-100), (1.0, -1.62), 0.05, 0.03),
 "A7_tri_top_plus":      (Lpt(83), (1.0, 1.62), 0.04, 0.025),
 "A8_tri_bot_plus":      (Lpt(-83), (1.0, -1.62), 0.04, 0.025),
 "A9_out_right_plusbot": (Lpt(-40), (1.0, -2.5), 0.18, 0.10),
 "A10_out_right_plustop":(Lpt(40), (1.0, 2.5), 0.18, 0.10),
}

def build(cand, flip=False):
    p, q, ext, w = CANDS[cand]
    r = ring(p, q, width=w, ext=ext, flip=flip, n=1200)
    D = base_diagram(rings=[r])
    return D

def check_ring(D):
    zi = D.name_index("za")
    counts = {}
    for x in D.crossings:
        oc = x['over'][0]; uc = x['under'][0]
        if oc == zi or uc == zi:
            other = uc if oc == zi else oc
            role = 'ring_over' if oc == zi else 'ring_under'
            counts.setdefault(D.comps[other]['name'], []).append(role)
    return counts

def gap_text(D, qs, srange, maxc, tag):
    rels = D.relations()
    gens = D.gens
    Fi, Li, pi_, mi, zi = [D.name_index(n) for n in ("F", "L", "p", "m", "za")]
    # chosen arcs: F arc after its undercrossing with L ; L arc after its undercrossing with F
    def arc_after_under(ci, overname):
        oi = D.name_index(overname)
        for idx, x in enumerate(D.under[ci]):
            if x['over'][0] == oi: return idx
        raise RuntimeError
    Fa = arc_after_under(Fi, "L"); La = arc_after_under(Li, "F")
    Fg = D.arcname[(Fi, Fa)]; Lg = D.arcname[(Li, La)]
    lamF = D.longitude_from(Fi, Fa); lamL = D.longitude_from(Li, La)
    zg = D.arcname[(zi, 0)]; lamZ = D.longitude_from(zi, 0)
    p0 = D.arcname[(pi_, 0)]; ptop = D.arcname[(pi_, len(D.under[pi_]))]
    m0 = D.arcname[(mi, 0)]; mtop = D.arcname[(mi, len(D.under[mi]))]
    out = []
    out.append('Read("lib.g");')
    out.append('FG := FreeGroup(%s);' % ",".join('"%s"' % g for g in gens))
    for i, g in enumerate(gens): out.append('%s := FG.%d;;' % (g, i+1))
    out.append('lamF := %s;; lamL := %s;; lamZ := %s;;' % (lamF, lamL, lamZ))
    out.append('common := [ %s, %s^2, %s^2, %s^3*lamF^-2, (%s*%s)^2*(%s*%s)^-3 ];;' % (", ".join(rels), p0, m0, Fg, p0, ptop, mtop, ptop))
    out.append('for q in %s do for s in %s do' % (json.dumps(qs), json.dumps(srange)))
    out.append('  r := Concatenation(common, [ %s*lamZ^q, %s^(s-1)*lamL ]);;' % (zg, Lg))
    out.append('  ab := AbelianInvariants(FG/r);;')
    out.append('  Print("%s q=",q," s=",s," ab=",ab,"  ", Describe(FG, r, %d), "\\n");' % (tag, maxc))
    out.append('od; od;')
    return "\n".join(out)

if __name__ == "__main__":
    which = sys.argv[1:] or list(CANDS)
    for cand in which:
        D = build(cand)
        cnt = check_ring(D)
        ok = (set(cnt) <= {"L", "p", "m"} and len(cnt) == 2 and "L" in cnt and all(sorted(v) == ['ring_over', 'ring_under'] for v in cnt.values()))
        print("#", cand, "ring crossings:", cnt, "OK" if ok else "REJECT")
        if not ok: continue
        txt = gap_text(D, [0], [0, 1, -1], 20000, cand+"[sanity z=1]")
        txt += "\n" + gap_text(D, [2, -2], list(range(-10, 11, 2)), 60000, cand).split('\n', 1)[1].replace('Read("lib.g");', '')
        open("generated/cand_%s.g" % cand, "w").write(txt + "\nQUIT;\n")
