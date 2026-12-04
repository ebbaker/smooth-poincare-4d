#!/usr/bin/env python3
"""Wirtinger presentations for the E70 quotient tangle of the order-17 prism, with optional extra
unknotted rings.  Coordinates (X, v, Y): the diagram is the projection to (X, v) seen from +Y,
so the strand with larger Y is the over-strand.  Conventions follow E70, Section 3:
  eps = sign det(over tangent, under tangent);  under-arc:  new = w^(-eps) * old * w^(eps);
  longitude (blackboard) = product of w^(eps) over the undercrossings in order.
Reviewer's check script (Claude, 3 Dec 2026).  It tests a construction on a diagram; it proves nothing
about the four-manifolds by itself."""
import math, itertools, sys

N = 2400  # samples per closed curve

def circle_F():
    pts = []
    for k in range(N):
        t = 2*math.pi*(k+0.371)/N              # counterclockwise (offset avoids vertices on the strands)
        pts.append((2*math.cos(t), 2*math.sin(t), 2*math.sin(t)))   # Y = v
    return pts

def circle_L():
    pts = []
    for k in range(N):
        t = -2*math.pi*(k+0.371)/N             # clockwise
        X, v = 1+1.5*math.cos(t), 1.5*math.sin(t)
        pts.append((X, v, -v))                 # Y = -v
    return pts

def strand(x0, n=600, lo=-3.0, hi=3.0):
    return [(x0, lo+(hi-lo)*(k+0.0)/n + 1e-4*(k%2), 0.0) if 0<k<n else (x0, lo+(hi-lo)*k/n, 0.0) for k in range(n+1)]

def ring(p, q, width=0.12, ext=0.18, H=6.0, flip=False, n=400, orient=1):
    """Thin planar-elliptic ring around the straight segment p->q in the (X,v) plane.
    One long side is far above everything (Y=+H), the other far below (Y=-H)."""
    (px, pv), (qx, qv) = p, q
    cx, cv = (px+qx)/2, (pv+qv)/2
    dx, dv = qx-px, qv-pv
    Lh = math.hypot(dx, dv)/2 + ext
    ux, uv = dx/math.hypot(dx, dv), dv/math.hypot(dx, dv)
    nx, nv = -uv, ux
    pts = []
    for k in range(n):
        t = orient*2*math.pi*k/n
        X = cx + Lh*math.cos(t)*ux + width*math.sin(t)*nx
        v = cv + Lh*math.cos(t)*uv + width*math.sin(t)*nv
        Y = (H if not flip else -H)*math.sin(t)
        pts.append((X, v, Y))
    return pts

def seg_intersect(a, b, c, d):
    """intersection of segments ab and cd in the plane; returns (s,t) or None"""
    r = (b[0]-a[0], b[1]-a[1]); s_ = (d[0]-c[0], d[1]-c[1])
    den = r[0]*s_[1]-r[1]*s_[0]
    if abs(den) < 1e-14: return None
    qp = (c[0]-a[0], c[1]-a[1])
    s = (qp[0]*s_[1]-qp[1]*s_[0])/den
    t = (qp[0]*r[1]-qp[1]*r[0])/den
    if 0 <= s < 1 and 0 <= t < 1: return (s, t)
    return None

class Diagram:
    def __init__(self):
        self.comps = []   # dict(name, pts, closed)
    def add(self, name, pts, closed):
        self.comps.append(dict(name=name, pts=pts, closed=closed))
    def build(self):
        comps = self.comps
        # collect segments
        crossings = []   # (ci, pi, cj, pj) with parameters, over/under decided
        segs = []
        for ci, c in enumerate(comps):
            n = len(c['pts'])
            m = n if c['closed'] else n-1
            for k in range(m):
                segs.append((ci, k, c['pts'][k], c['pts'][(k+1) % n]))
        # bucket by coarse grid to speed up
        from collections import defaultdict
        grid = defaultdict(list); h = 0.05
        for idx, (ci, k, a, b) in enumerate(segs):
            x0, x1 = sorted((a[0], b[0])); y0, y1 = sorted((a[1], b[1]))
            for gx in range(int(math.floor(x0/h)), int(math.floor(x1/h))+1):
                for gy in range(int(math.floor(y0/h)), int(math.floor(y1/h))+1):
                    grid[(gx, gy)].append(idx)
        seen = set()
        for cell, lst in grid.items():
            for i, j in itertools.combinations(lst, 2):
                if (i, j) in seen: continue
                seen.add((i, j))
                ci, ki, a, b = segs[i]; cj, kj, c_, d = segs[j]
                if ci == cj:
                    n = len(comps[ci]['pts'])
                    if abs(ki-kj) <= 1 or abs(ki-kj) >= n-1: continue
                r = seg_intersect(a, b, c_, d)
                if r is None: continue
                s, t = r
                Yi = a[2]+s*(b[2]-a[2]); Yj = c_[2]+t*(d[2]-c_[2])
                ti = (b[0]-a[0], b[1]-a[1]); tj = (d[0]-c_[0], d[1]-c_[1])
                if abs(Yi-Yj) < 1e-6: raise RuntimeError("ambiguous height at crossing %s %s" % (comps[ci]['name'], comps[cj]['name']))
                if Yi > Yj:   # i over
                    crossings.append(dict(over=(ci, ki+s), under=(cj, kj+t), to=ti, tu=tj))
                else:
                    crossings.append(dict(over=(cj, kj+t), under=(ci, ki+s), to=tj, tu=ti))
        self.crossings = crossings
        # arcs per component
        self.under = {ci: [] for ci in range(len(comps))}
        for x in crossings:
            self.under[x['under'][0]].append(x)
        gens = []; self.arcname = {}
        self.arcbreaks = {}
        for ci, c in enumerate(comps):
            ul = sorted(self.under[ci], key=lambda x: x['under'][1])
            self.under[ci] = ul
            breaks = [x['under'][1] for x in ul]
            self.arcbreaks[ci] = breaks
            narcs = max(len(breaks), 1) if c['closed'] else len(breaks)+1
            for a in range(narcs):
                g = "%s%d" % (c['name'], a)
                gens.append(g); self.arcname[(ci, a)] = g
        self.gens = gens
        return self
    def arc_of(self, ci, param):
        """arc index containing parameter param on component ci.
        open strand: arc a = between break a-1 and break a.  closed: arc a starts just after break a
        (arc index = index of the last undercrossing passed), so arc 0 starts after the first break."""
        br = self.arcbreaks[ci]; c = self.comps[ci]
        k = sum(1 for b in br if b < param)
        if c['closed']:
            if len(br) == 0: return 0
            return (k-1) % len(br)
        return k
    def relations(self):
        rels = []; self.longitude = {}
        for ci, c in enumerate(self.comps):
            ul = self.under[ci]; lam = []
            n = len(ul)
            for idx, x in enumerate(ul):
                oc, op = x['over']
                w = self.arcname[(oc, self.arc_of(oc, op))]
                eps = 1 if (x['to'][0]*x['tu'][1]-x['to'][1]*x['tu'][0]) > 0 else -1
                if c['closed']:
                    before = self.arcname[(ci, (idx-1) % n)]; after = self.arcname[(ci, idx % n)]
                else:
                    before = self.arcname[(ci, idx)]; after = self.arcname[(ci, idx+1)]
                we = "%s^%d" % (w, eps); wem = "%s^%d" % (w, -eps)
                rels.append("%s^-1*%s*%s*%s" % (after, wem, before, we))
                lam.append((idx, we))
            self.under_words = getattr(self, 'under_words', {}); self.under_words[ci] = lam
        return rels
    def longitude_from(self, ci, start_arc):
        """blackboard longitude of closed component ci read from the beginning of arc start_arc"""
        lam = self.under_words[ci]; n = len(lam)
        if n == 0: return "One(FG)"
        # arc a starts after undercrossing a ; the next undercrossing met is a+1
        order = [(start_arc+1+k) % n for k in range(n)]
        return "*".join(lam[i][1] for i in order)
    def name_index(self, name):
        for i, c in enumerate(self.comps):
            if c['name'] == name: return i
        raise KeyError(name)

def base_diagram(rings=()):
    D = Diagram()
    D.add("F", circle_F(), True)
    D.add("L", circle_L(), True)
    D.add("p", strand(1.0), False)     # old + strand (meridian b at the bottom)
    D.add("m", strand(-1.0), False)    # old - strand (meridian c at the bottom)
    for i, r in enumerate(rings):
        D.add("z%s" % chr(ord('a')+i), r, True)
    return D.build()

if __name__ == "__main__":
    D = base_diagram()
    rels = D.relations()
    print("generators:", D.gens)
    for x in D.crossings:
        oc, op = x['over']; uc, up = x['under']
        print("  over %s (arc %d)  under %s at param %.1f" % (D.comps[oc]['name'], D.arc_of(oc, op), D.comps[uc]['name'], up))
    print("relations:")
    for r in rels: print("  ", r)
    for nm in ("F", "L"):
        ci = D.name_index(nm)
        for a in range(len(D.under[ci])):
            print("longitude of", nm, "from arc", a, ":", D.longitude_from(ci, a))
