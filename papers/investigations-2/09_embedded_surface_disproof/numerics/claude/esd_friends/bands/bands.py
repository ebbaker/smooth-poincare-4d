#!/usr/bin/env python
"""
bands.py -- oriented band-move (ribbon) search on planar link diagrams.

Independent implementation (task SP4-ESD-CL-E02).  See README.md for conventions, the proofs that
every filter is a NECESSARY condition, and the validation record.

Conventions
-----------
* PD codes: SnapPy/Spherogram/KnotTheory convention.  Each crossing is a 4-tuple of edge labels listed
  counterclockwise starting from the INCOMING UNDER-strand; positions 0,2 = under-strand, 1,3 = over.
* A "slot" is (crossing index, position).  glue[s] is the other end of the edge at slot s.
* out[s] is True iff the link orientation leaves the crossing through slot s.
* Faces are the orbits of  sigma(s) = (j, l+1 mod 4)  where (j, l) = glue[s].  An orbit element s means:
  "leave crossing s[0] through slot s[1]; the face lies on the RIGHT".
* A band is a dict  {'a': slot, 'path': [slot,...], 'over': [bool,...], 'b': slot, 'h': int}
    a     : attaching edge occurrence in face F_0 (a in orbit(F_0)),
    path  : s_i in orbit(F_{i-1}) is the occurrence of the i-th crossed edge e_i, F_i = face_of(glue[s_i]),
    over  : over[i] True iff the band passes OVER e_i (both band edges), False iff under,
    b     : attaching edge occurrence in the last face F_m,
    h     : number of half twists (sign = handedness), placed next to the a-end.
  Band strip frame: x runs along the band from a to b, y = left.  The band edge that starts at the a-end
  on the side of glue[a] is the "top" lane; see build_region().
"""
import sys, os, json, time, random, itertools, subprocess

PTS = [(2147483647, 48271), (1000000007, 1000000006), (998244353, 3141592),
       (2147483647, 2147483646), (1000000009, 271828)]
# (p, t0) pairs: t0 = p-1 is t = -1 (Fox p-colourings / determinant); the others are "generic" values.


# ----------------------------------------------------------------------------------------------
# modular linear algebra
# ----------------------------------------------------------------------------------------------
def rank_mod(rows, p):
    M = [[x % p for x in r] for r in rows]
    M = [r for r in M if any(r)]
    if not M:
        return 0
    nc = len(M[0]); rk = 0; nr = len(M)
    for c in range(nc):
        piv = -1
        for i in range(rk, nr):
            if M[i][c]:
                piv = i; break
        if piv < 0:
            continue
        M[rk], M[piv] = M[piv], M[rk]
        inv = pow(M[rk][c], p - 2, p)
        R = [(x * inv) % p for x in M[rk]]
        M[rk] = R
        for i in range(rk + 1, nr):
            f = M[i][c]
            if f:
                M[i] = [(x - f * y) % p for x, y in zip(M[i], R)]
        rk += 1
        if rk == nr:
            break
    return rk


def rref_mod(M, p, ncols):
    """In-place full RREF of the list-of-rows M (entries already reduced mod p), searching pivots only
    in the first ncols columns.  Returns the list of pivot columns (row i has its pivot at piv[i])."""
    nr = len(M); rk = 0; piv = []
    for c in range(ncols):
        pr = -1
        for i in range(rk, nr):
            if M[i][c]:
                pr = i; break
        if pr < 0:
            continue
        M[rk], M[pr] = M[pr], M[rk]
        inv = pow(M[rk][c], p - 2, p)
        R = [(x * inv) % p for x in M[rk]]
        M[rk] = R
        for i in range(nr):
            if i != rk:
                f = M[i][c]
                if f:
                    M[i] = [(x - f * y) % p for x, y in zip(M[i], R)]
        piv.append(c); rk += 1
        if rk == nr:
            break
    return piv


def nullspace_mod(rows, ncols, p):
    """Basis of {v : rows . v = 0} (list of ncols-vectors)."""
    M = [[x % p for x in r] for r in rows]
    piv = rref_mod(M, p, ncols)
    free = [c for c in range(ncols) if c not in piv]
    basis = []
    for f in free:
        v = [0] * ncols; v[f] = 1
        for i, c in enumerate(piv):
            v[c] = (-M[i][f]) % p
        basis.append(v)
    return basis


# ----------------------------------------------------------------------------------------------
# diagrams
# ----------------------------------------------------------------------------------------------
class Diagram:
    """Oriented planar diagram built from a PD code (see module docstring)."""

    def __init__(self, pd, free_loops=0, check=True, orient_hint=None):
        pd = [tuple(int(v) for v in X) for X in pd]
        self.pd = pd; self.n = n = len(pd); self.free_loops = free_loops
        occ = {}
        for i, X in enumerate(pd):
            if len(X) != 4:
                raise ValueError('crossing %d is not a 4-tuple' % i)
            for k, lab in enumerate(X):
                occ.setdefault(lab, []).append((i, k))
        glue = {}
        for lab, L in occ.items():
            if len(L) != 2:
                raise ValueError('edge label %r occurs %d times' % (lab, len(L)))
            glue[L[0]] = L[1]; glue[L[1]] = L[0]
        self.glue = glue
        out = {}
        comps = []
        for i in range(n):
            if (i, 2) not in out:
                comps.append(self._trace((i, 2), out))
        for i in range(n):
            for k in (1, 3):
                if (i, k) not in out:
                    # component without under-passes: orient by labels exactly as Spherogram does
                    # (from the minimal label towards the smaller of its two neighbours)
                    labs = []; s = (i, k)
                    while True:
                        labs.append(pd[s[0]][s[1]])
                        t = glue[s]; s = (t[0], (t[1] + 2) % 4)
                        if s == (i, k):
                            break
                    j = labs.index(min(labs)); r = len(labs)
                    start = (i, k) if labs[(j + 1) % r] <= labs[(j - 1) % r] else (i, (k + 2) % 4)
                    if orient_hint is not None and (i, k) in orient_hint:
                        # a PD code cannot encode the orientation of a 2-edge component without
                        # under-passes; use the orientation known from the construction
                        start = (i, k) if orient_hint[(i, k)] else (i, (k + 2) % 4)
                    comps.append(self._trace(start, out))
        if check:
            for i in range(n):
                if out[(i, 0)] or not out[(i, 2)]:
                    raise ValueError('PD orientation convention violated at crossing %d' % i)
        self.out = out
        self.comps = comps
        self.edge_tail = []; self.edge_of = {}; self.comp_of_edge = []; self.pos_of_edge = []
        for ci, comp in enumerate(comps):
            for pos, s in enumerate(comp):
                e = len(self.edge_tail)
                self.edge_tail.append(s); self.edge_of[s] = e; self.edge_of[glue[s]] = e
                self.comp_of_edge.append(ci); self.pos_of_edge.append(pos)
        self.N = len(self.edge_tail)
        assert self.N == 2 * n
        # faces
        self.face_of = {}; self.faces = []; self.pos_in_face = {}
        for i in range(n):
            for k in range(4):
                s = (i, k)
                if s in self.face_of:
                    continue
                f = len(self.faces); orbit = []
                while s not in self.face_of:
                    self.face_of[s] = f; self.pos_in_face[s] = len(orbit); orbit.append(s)
                    j, l = glue[s]; s = (j, (l + 1) % 4)
                self.faces.append(orbit)
        self.sign = []
        for i in range(n):
            o_out = (i, 1) if out[(i, 1)] else (i, 3)
            self.sign.append(1 if o_out[1] == 1 else -1)

    def _trace(self, start, out):
        glue = self.glue; edges = []; s = start
        while True:
            if s in out:
                if out[s] and s == start and edges:
                    break
                raise ValueError('inconsistent orientation at slot %r' % (s,))
            out[s] = True
            t = glue[s]
            if t in out:
                raise ValueError('inconsistent orientation at slot %r' % (t,))
            out[t] = False
            edges.append(s)
            s = (t[0], (t[1] + 2) % 4)
        return edges

    def num_components(self):
        return len(self.comps) + self.free_loops

    def is_connected_projection(self):
        return self.n > 0 and len(self.faces) == self.n + 2 and self.free_loops == 0

    def succ(self, s):
        j, l = self.glue[s]
        return (j, (l + 1) % 4)

    def pred(self, s):
        f = self.faces[self.face_of[s]]
        return f[(self.pos_in_face[s] - 1) % len(f)]

    # -- Alexander / Fox system ---------------------------------------------------------------
    def slot_coefs(self, p, t0):
        """Edge-formulation Alexander system at t = t0 over F_p.  Two rows per crossing i:
        row 2i   : x[o_in] - x[o_out] = 0
        row 2i+1 : x[u_out] - t^s x[u_in] - (1 - t^s) x[o_in] = 0     (s = crossing sign)
        Returns dict slot -> list of (row, coeff)."""
        tinv = pow(t0, p - 2, p)
        coef = {}
        for i in range(self.n):
            if self.out[(i, 1)]:
                o_out, o_in = (i, 1), (i, 3)
            else:
                o_out, o_in = (i, 3), (i, 1)
            ts = t0 if self.sign[i] == 1 else tinv
            r1, r2 = 2 * i, 2 * i + 1
            coef[o_in] = [(r1, 1), (r2, (ts - 1) % p)]
            coef[o_out] = [(r1, p - 1)]
            coef[(i, 0)] = [(r2, (-ts) % p)]
            coef[(i, 2)] = [(r2, 1)]
        return coef

    def matrix(self, p, t0):
        N = self.N
        S = [[0] * N for _ in range(2 * self.n)]
        for s, lst in self.slot_coefs(p, t0).items():
            e = self.edge_of[s]
            for r, c in lst:
                S[r][e] = (S[r][e] + c) % p
        return S

    def nu(self, p, t0):
        """nu_{p,t0}(L) = dim_{F_p} of the colouring/Alexander space = N - rank + #free loops."""
        if self.n == 0:
            return self.free_loops
        return self.N - rank_mod(self.matrix(p, t0), p) + self.free_loops

    def linking_numbers(self):
        """Pairwise linking numbers (dict (ci,cj) -> lk) computed from crossing signs."""
        tot = {}
        for i in range(self.n):
            ca = self.comp_of_edge[self.edge_of[(i, 0)]]
            cb = self.comp_of_edge[self.edge_of[(i, 1)]]
            if ca != cb:
                key = (min(ca, cb), max(ca, cb))
                tot[key] = tot.get(key, 0) + self.sign[i]
        for k in tot:
            assert tot[k] % 2 == 0
            tot[k] //= 2
        return tot


def relabel_pd(crossings_under, glue, out, return_hint=False):
    """Build a PD code from a slot structure.
    crossings_under[c] in {0,1}: 0 -> positions (0,2) are the under-strand, 1 -> positions (1,3).
    glue: slot -> slot (slots are (c,k) with c an index into crossings_under).  out: slot -> bool.
    Labels are consecutive along components (orientation direction), as Spherogram expects."""
    lab = {}; nxt = 0
    nc = len(crossings_under)
    for c in range(nc):
        for k in range(4):
            s = (c, k)
            if s in lab or not out[s]:
                continue
            start = s
            while True:
                t = glue[s]
                if out[t]:
                    raise ValueError('orientation conflict in relabel at %r -> %r' % (s, t))
                lab[s] = nxt; lab[t] = nxt; nxt += 1
                s = (t[0], (t[1] + 2) % 4)
                if s == start:
                    break
                if s in lab:
                    raise ValueError('component retraced in relabel')
    pd = []; hint = {}
    for c in range(nc):
        u = crossings_under[c]
        a, b = (0, 2) if u == 0 else (1, 3)
        if out[(c, a)] == out[(c, b)]:
            raise ValueError('under-strand not through-oriented at new crossing %d' % c)
        uin = a if not out[(c, a)] else b
        pd.append(tuple(lab[(c, (uin + j) % 4)] for j in range(4)))
        for j in range(4):
            hint[(c, j)] = out[(c, (uin + j) % 4)]
    if return_hint:
        return pd, hint
    return pd


# ----------------------------------------------------------------------------------------------
# bands
# ----------------------------------------------------------------------------------------------
def band_edges(D, band):
    return [D.edge_of[band['a']], D.edge_of[band['b']]] + [D.edge_of[s] for s in band['path']]


def check_band(D, band):
    """Structural validity of a band descriptor (raises ValueError)."""
    a, b, path, over, h = band['a'], band['b'], band['path'], band['over'], band['h']
    if len(path) != len(over):
        raise ValueError('path/over length mismatch')
    F = D.face_of[a]; faces = [F]
    for s in path:
        if D.face_of[s] != F:
            raise ValueError('crossed edge occurrence not in current face')
        F = D.face_of[D.glue[s]]; faces.append(F)
    if D.face_of[b] != F:
        raise ValueError('b not in final face')
    if len(set(faces)) != len(faces):
        raise ValueError('face path not simple')
    E = band_edges(D, band)
    if len(set(E)) != len(E):
        raise ValueError('repeated edge')
    dir_a = 1 if D.out[a] else -1; dir_b = 1 if D.out[b] else -1
    if (h % 2 == 0) != (dir_a == dir_b):
        raise ValueError('twist parity incompatible with orientation')
    return True


def build_region(D, band):
    """Local structure of the band region.  Returns (under, G, rout):
    under[j] in {0,1} for new crossing j; G: gluing dict over region slots ('n',j,k) and ('o',i,k);
    rout: orientation of new slots.  Old slots that appear in G are exactly the cut slots
    (both ends of every cut edge)."""
    a, b, path, over, h = band['a'], band['b'], band['path'], band['over'], band['h']
    glue = D.glue
    under = []; G = {}

    def gl(s, t):
        if s in G or t in G:
            raise ValueError('slot glued twice in region')
        G[s] = t; G[t] = s

    top = ('o',) + glue[a]; bot = ('o',) + a
    for j in range(abs(h)):
        idx = len(under); under.append(0 if h > 0 else 1)
        # twist crossing slots: 0=NE 1=NW 2=SW 3=SE ; h>0: NW-SE strand over
        gl(top, ('n', idx, 1)); gl(bot, ('n', idx, 2))
        top = ('n', idx, 0); bot = ('n', idx, 3)
    for s, ov in zip(path, over):
        it = len(under); under.append(1 if ov else 0)
        ib = len(under); under.append(1 if ov else 0)
        # slots 0=E 1=N 2=W 3=S ; lane W->E ; crossed edge N/S
        gl(top, ('n', it, 2)); top = ('n', it, 0)
        gl(bot, ('n', ib, 2)); bot = ('n', ib, 0)
        gl(('o',) + s, ('n', it, 1)); gl(('n', it, 3), ('n', ib, 1)); gl(('n', ib, 3), ('o',) + glue[s])
    gl(top, ('o',) + b); gl(bot, ('o',) + glue[b])
    # orientation of new slots: trace every strand from its outgoing old end
    rout = {}
    for s in list(G):
        if s[0] != 'o' or not D.out[s[1:]]:
            continue
        cur = G[s]
        while cur[0] == 'n':
            if cur in rout:
                raise ValueError('region orientation conflict')
            rout[cur] = False
            ex = ('n', cur[1], (cur[2] + 2) % 4)
            if ex in rout:
                raise ValueError('region orientation conflict')
            rout[ex] = True
            cur = G[ex]
        if D.out[cur[1:]]:
            raise ValueError('band is not orientation compatible (strand runs into an outgoing slot)')
    if len(rout) != 4 * len(under):
        raise ValueError('region orientation incomplete')
    return under, G, rout


def apply_band(D, band, return_hint=False):
    """Return the PD code (list of 4-tuples) of the link obtained by the band move
    (and, if return_hint, the intended orientation of every PD slot)."""
    under, G, rout = build_region(D, band)
    n = D.n
    cu = [0] * n + under
    glue = {}
    for s, t in D.glue.items():
        glue[s] = t
    for s in G:
        if s[0] == 'o':
            del glue[s[1:]]
    conv = lambda s: s[1:] if s[0] == 'o' else (n + s[1], s[2])
    for s, t in G.items():
        glue[conv(s)] = conv(t)
    out = dict(D.out)
    for s, v in rout.items():
        out[conv(s)] = v
    return relabel_pd(cu, glue, out, return_hint=return_hint)


def band_to_json(D, band):
    """Serializable band description, with edge labels for human reference."""
    return {'a': list(band['a']), 'path': [list(s) for s in band['path']], 'over': list(band['over']),
            'b': list(band['b']), 'h': band['h'],
            'edge_labels': {'a': D.pd[band['a'][0]][band['a'][1]], 'b': D.pd[band['b'][0]][band['b'][1]],
                            'path': [D.pd[s[0]][s[1]] for s in band['path']]}}


def band_from_json(d):
    return {'a': tuple(d['a']), 'path': [tuple(s) for s in d['path']], 'over': [bool(x) for x in d['over']],
            'b': tuple(d['b']), 'h': int(d['h'])}


def reverse_band(D, band):
    return {'a': band['b'], 'b': band['a'], 'path': [D.glue[s] for s in reversed(band['path'])],
            'over': list(reversed(band['over'])), 'h': band['h']}


def band_key(band):
    return (band['a'], tuple(band['path']), band['b'], tuple(band['over']), band['h'])


def slid_band(D, band, end):
    """If the a-end (end=0) / b-end (end=1) can slide through the adjacent crossing to give a strictly
    shorter, valid band (isotopic band move), return that band, else None."""
    if not band['path']:
        return None
    B = band if end == 0 else reverse_band(D, band)
    a, s1, ov = B['a'], B['path'][0], B['over'][0]
    if s1 == D.succ(a):
        j, l = D.glue[a]
        a_over = (l % 2 == 1)
        a2 = (j, (l + 2) % 4)
    elif s1 == D.pred(a):
        i, k = a
        a_over = (k % 2 == 1)
        a2 = D.glue[(i, (k + 2) % 4)]
    else:
        return None
    if a_over != ov:
        return None
    nb = {'a': a2, 'path': B['path'][1:], 'over': B['over'][1:], 'b': B['b'], 'h': B['h']}
    try:
        check_band(D, nb)
    except ValueError:
        return None
    return nb


def enumerate_bands(D, max_len=2, max_twist=2, comps=None, counts=None, prune=True, fusion=False):
    """Deterministic enumeration of fission bands (both feet on one component; component in comps if
    given), one representative per {band, reversed band}; bands whose end slides to a shorter valid band
    are pruned (counted).  Yields band dicts."""
    if counts is None:
        counts = {}
    for key in ('raw', 'pruned_slide', 'yield'):
        counts.setdefault(key, 0)
    faces = D.faces; face_of = D.face_of; glue = D.glue; edge_of = D.edge_of
    comp_of = D.comp_of_edge

    def finish(a, path, F, visited_edges, over_choices):
        ea = edge_of[a]
        for b in faces[F]:
            eb = edge_of[b]
            if eb == ea or eb in visited_edges or ((comp_of[eb] != comp_of[ea]) != fusion):
                continue
            dir_a = D.out[a]; dir_b = D.out[b]
            hs = [h for h in range(-max_twist, max_twist + 1) if (h % 2 == 0) == (dir_a == dir_b)]
            for ov in over_choices:
                for h in hs:
                    band = {'a': a, 'path': list(path), 'over': list(ov), 'b': b, 'h': h}
                    rb = reverse_band(D, band)
                    if band_key(rb) < band_key(band):
                        continue
                    counts['raw'] += 1
                    if prune and (slid_band(D, band, 0) is not None or slid_band(D, band, 1) is not None):
                        counts['pruned_slide'] += 1
                        continue
                    counts['yield'] += 1
                    yield band

    for F0 in range(len(faces)):
        for a in faces[F0]:
            ea = edge_of[a]
            if comps is not None and comp_of[ea] not in comps:
                continue
            # DFS over simple face paths
            stack = [(F0, [], {F0}, {ea})]
            while stack:
                F, path, vf, ve = stack.pop()
                m = len(path)
                over_choices = list(itertools.product((False, True), repeat=m))
                yield from finish(a, path, F, ve, over_choices)
                if m < max_len:
                    for s in reversed(faces[F]):
                        e = edge_of[s]
                        if e in ve:
                            continue
                        F2 = face_of[glue[s]]
                        if F2 in vf:
                            continue
                        stack.append((F2, path + [s], vf | {F2}, ve | {e}))


def enumerate_long_uniform_bands(D, min_len=3, max_len=5, max_twist=2, comps=None, counts=None, prune=True):
    """Optional extension (heuristic scope): for every foot a and every face F at dual distance
    min_len..max_len from a's face, ONE shortest face path (the BFS-first one, deterministic), every foot b on F,
    and only the two UNIFORM crossing patterns (band entirely over / entirely under all crossed edges)."""
    if counts is None:
        counts = {}
    for key in ('raw', 'pruned_slide', 'yield'):
        counts.setdefault(key, 0)
    faces = D.faces; face_of = D.face_of; glue = D.glue; edge_of = D.edge_of; comp_of = D.comp_of_edge
    for F0 in range(len(faces)):
        # BFS tree from F0 with deterministic order
        prev = {F0: None}; order = [F0]; dist = {F0: 0}; qi = 0
        while qi < len(order):
            F = order[qi]; qi += 1
            if dist[F] >= max_len:
                continue
            for s in faces[F]:
                F2 = face_of[glue[s]]
                if F2 not in prev:
                    prev[F2] = (F, s); dist[F2] = dist[F] + 1; order.append(F2)
        for F in order:
            if dist[F] < min_len:
                continue
            path = []; x = F
            while prev[x] is not None:
                Fp, s = prev[x]; path.append(s); x = Fp
            path.reverse()
            pe = {edge_of[s] for s in path}
            for a in faces[F0]:
                ea = edge_of[a]
                if ea in pe or (comps is not None and comp_of[ea] not in comps):
                    continue
                for b in faces[F]:
                    eb = edge_of[b]
                    if eb == ea or eb in pe or comp_of[eb] != comp_of[ea]:
                        continue
                    hs = [h for h in range(-max_twist, max_twist + 1) if (h % 2 == 0) == (D.out[a] == D.out[b])]
                    for ov in (False, True):
                        for h in hs:
                            band = {'a': a, 'path': list(path), 'over': [ov] * len(path), 'b': b, 'h': h}
                            counts['raw'] += 1
                            if prune and (slid_band(D, band, 0) is not None or slid_band(D, band, 1) is not None):
                                counts['pruned_slide'] += 1
                                continue
                            counts['yield'] += 1
                            yield band


# ----------------------------------------------------------------------------------------------
# fast necessary-condition filter: nu_{p,t0}(L + band) from a precomputed solution of the base system
# ----------------------------------------------------------------------------------------------
class _PT:
    pass


class FastFilter:
    """For the base diagram D and each (p,t0) precompute
         RREF of [S | I]  (S = 2n x 2n edge system),
         right kernel basis, and for every edge e the vector  T(-h_e)
    where h_e are the coefficients of S at the HEAD slot of e.  Cutting the edges of a set C gives the
    tangle system  S x + sum_e h_e delta_e = 0 whose solutions are parametrised exactly (injectively) by
    the kernel of S plus particular solutions for delta in the null space of the solvability conditions.
    The band region equations are then added; see README section 'fast filter'."""

    def __init__(self, D, pts=PTS, lazy=True):
        self.D = D; self.pts = list(pts); self._data = [None] * len(self.pts)
        if not lazy:
            for k in range(len(self.pts)):
                self.get(k)

    @property
    def data(self):
        return [self.get(k) for k in range(len(self.pts))]

    def get(self, k):
        if self._data[k] is None:
            self._data[k] = self._precompute(*self.pts[k])
        return self._data[k]

    def _precompute(self, p, t0):
        D = self.D; N = D.N
        if True:
            coef = D.slot_coefs(p, t0)
            rows = [[0] * (2 * N) for _ in range(N)]
            for s, lst in coef.items():
                e = D.edge_of[s]
                for r, c in lst:
                    rows[r][e] = (rows[r][e] + c) % p
            for r in range(N):
                rows[r][N + r] = 1
            piv = rref_mod(rows, p, N)
            rk = len(piv); pivset = set(piv)
            nu = N - rk
            kern = []
            for f in range(N):
                if f in pivset:
                    continue
                v = [0] * N; v[f] = 1
                for i, c in enumerate(piv):
                    v[c] = (-rows[i][f]) % p
                kern.append(v)
            Tcols = [[rows[i][N + r] for i in range(N)] for r in range(N)]
            XPP = []; SIG = []
            for e in range(N):
                head = D.glue[D.edge_tail[e]]
                vec = [0] * N
                for r, c in coef[head]:
                    col = Tcols[r]
                    vec = [(x - c * y) % p for x, y in zip(vec, col)]
                x = [0] * N
                for i, cidx in enumerate(piv):
                    x[cidx] = vec[i]
                XPP.append(x); SIG.append(vec[rk:])
            d = _PT(); d.p = p; d.t0 = t0; d.tinv = pow(t0, p - 2, p); d.nu = nu + D.free_loops
            d.kern = kern; d.XPP = XPP; d.SIG = SIG
            if D.free_loops:
                raise ValueError('FastFilter requires a diagram without free loops')
            return d

    def region_structure(self, band):
        """Combinatorial part of the band-region system (independent of p,t0)."""
        D = self.D
        under, G, rout = build_region(D, band)
        parent = {}

        def find(x):
            while parent.get(x, x) != x:
                parent[x] = parent.get(parent[x], parent[x]); x = parent[x]
            return x

        def union(x, y):
            rx, ry = find(x), find(y)
            if rx != ry:
                parent[rx] = ry
        for s, t in G.items():
            union(s, t)
        cross = []
        for j, u in enumerate(under):
            ua, ub = (0, 2) if u == 0 else (1, 3)
            oa, ob = (1, 3) if u == 0 else (0, 2)
            uin = ('n', j, ua) if not rout[('n', j, ua)] else ('n', j, ub)
            uout = ('n', j, ub) if uin[2] == ua else ('n', j, ua)
            oin = ('n', j, oa) if not rout[('n', j, oa)] else ('n', j, ob)
            oout = ('n', j, ob) if oin[2] == oa else ('n', j, oa)
            sgn = 1 if oout[2] == (uin[2] + 1) % 4 else -1
            union(oin, oout)
            cross.append((uin, uout, oin, sgn))
        classes = {}
        for s in G:
            classes.setdefault(find(s), []).append(s)
        anchors = {}; zidx = {}; eqs = []
        for r, mem in classes.items():
            olds = sorted(x for x in mem if x[0] == 'o')
            if olds:
                anchors[r] = olds[0][1:]
                for x in olds[1:]:
                    eqs.append((olds[0][1:], x[1:]))
            else:
                zidx[r] = len(zidx)
        crows = []
        for (uin, uout, oin, sgn) in cross:
            crows.append((find(uout), find(uin), find(oin), sgn))
        return {'anchors': anchors, 'zidx': zidx, 'eqs': eqs, 'crows': crows,
                'cut': band_edges(self.D, band), 'ncross': len(under)}

    def nu_after(self, rs, k):
        """nu_{p,t0} of the banded link for the k-th (p,t0) pair."""
        D = self.D; d = self.get(k); p = d.p
        C = rs['cut']
        # solvability conditions and spanning set of the cut-tangle solution space
        nu0 = d.nu
        span = []   # list of (xvals dict f->val over C, delta dict)
        for v in d.kern:
            span.append(({f: v[f] for f in C}, None))
        if nu0:
            sig_rows = [[d.SIG[e][i] for e in C] for i in range(nu0)]
            nsp = nullspace_mod(sig_rows, len(C), p)
        else:
            nsp = [[1 if i == j else 0 for i in range(len(C))] for j in range(len(C))]
        for dv in nsp:
            xv = {}
            for f in C:
                acc = 0
                for e, de in zip(C, dv):
                    if de:
                        acc += de * d.XPP[e][f]
                xv[f] = acc % p
            span.append((xv, {e: de for e, de in zip(C, dv)}))
        m = len(span)

        def iface(slot):
            f = D.edge_of[slot]
            tail = D.out[slot]
            row = []
            for xv, dl in span:
                val = xv[f]
                if not tail and dl is not None:
                    val += dl[f]
                row.append(val % p)
            return row
        anchors = rs['anchors']; zidx = rs['zidx']; nz = len(zidx)
        cache = {}

        def value(cls):
            if cls in anchors:
                if cls not in cache:
                    cache[cls] = iface(anchors[cls]) + [0] * nz
                return cache[cls]
            v = [0] * (m + nz); v[m + zidx[cls]] = 1
            return v
        rows = []
        for s1, s2 in rs['eqs']:
            r1 = iface(s1); r2 = iface(s2)
            rows.append([(x - y) % p for x, y in zip(r1, r2)] + [0] * nz)
        for (cout, cin, cover, sgn) in rs['crows']:
            ts = d.t0 if sgn == 1 else d.tinv
            vo = value(cout); vi = value(cin); vv = value(cover)
            rows.append([(x - ts * y + (ts - 1) * z) % p for x, y, z in zip(vo, vi, vv)])
        return m + nz - rank_mod(rows, p)


# ----------------------------------------------------------------------------------------------
# unlink certificates
# ----------------------------------------------------------------------------------------------
def unlink_test_simplify(pd, ncomp, tries=4, seed=0):
    """(i): Spherogram simplify('global') (+ backtrack retries) reaches 0 crossings with ncomp
    unlinked unknot components.  Returns (ok, info)."""
    import snappy
    rnd = random.Random(seed)
    L = snappy.Link([tuple(x) for x in pd])
    st = random.getstate()
    try:
        for attempt in range(tries + 1):
            random.seed(rnd.randrange(10 ** 9))
            M = L.copy()
            if attempt:
                M.backtrack(steps=30 * attempt)
            M.simplify('global')
            if len(M.crossings) == 0:
                tot = M.unlinked_unknot_components
                return (tot == ncomp), {'attempt': attempt, 'components_found': tot}
        return False, {'attempt': tries, 'crossings_left': len(M.crossings)}
    finally:
        random.setstate(st)


def unlink_test_group(pd, ncomp):
    """(ii): SnapPy's simplified presentation of pi_1(exterior) has ncomp generators and no relators."""
    import snappy
    L = snappy.Link([tuple(x) for x in pd])
    E = L.exterior()
    G = E.fundamental_group()
    ng, nr = G.num_generators(), G.num_relators()
    return (ng == ncomp and nr == 0), {'generators': ng, 'relators': nr}


def verify_certificate(cert, log=None):
    """Independent re-verification from the stored description: rebuild each band move from the
    stored PD and band, compare with the stored PDs, re-test unlinkedness from scratch with both tests."""
    import snappy
    res = {'ok': False, 'steps': []}
    pd0 = [tuple(x) for x in cert['original_pd']]
    cur_pd = [tuple(x) for x in cert['steps'][0]['diagram_pd']]
    # the diagram on which band 1 is applied must be the same knot as the original
    if cur_pd != pd0:
        E0 = snappy.Link(pd0).exterior(); E1 = snappy.Link(cur_pd).exterior()
        iso = bool(E0.is_isometric_to(E1))
        res['diagram_isometric_to_original'] = iso
        if not iso:
            return res
    for k, st in enumerate(cert['steps']):
        dpd = [tuple(x) for x in st['diagram_pd']]
        if k > 0:
            # diagram for band k must be isotopic to the link produced by band k-1
            prev = [tuple(x) for x in cert['steps'][k - 1]['result_pd']]
            same = dpd == prev
            how = 'identical'
            if not same:
                from spherogram.links.bands.merge_links import are_isometric_as_links
                same = bool(are_isometric_as_links(snappy.Link(prev), snappy.Link(dpd)))
                how = 'link isometry'
            res['steps'].append({'step': k, 'isotopic_to_previous': same, 'how': how})
            if not same:
                return res
        D = Diagram(dpd)
        band = band_from_json(st['band'])
        check_band(D, band)
        new_pd = apply_band(D, band)
        if [tuple(x) for x in st['result_pd']] != new_pd:
            res['steps'].append({'step': k, 'error': 'rebuilt PD differs'})
            return res
        D2 = Diagram(new_pd)
        if D2.num_components() != D.num_components() + 1:
            res['steps'].append({'step': k, 'error': 'component count'})
            return res
    final = [tuple(x) for x in cert['steps'][-1]['result_pd']]
    ncomp = Diagram(final).num_components()
    ok1, i1 = unlink_test_simplify(final, ncomp, tries=6, seed=12345)
    ok2, i2 = unlink_test_group(final, ncomp)
    res.update({'final_components': ncomp, 'simplify_test': [ok1, i1], 'group_test': [ok2, i2],
                'ok': bool(ok1 or ok2), 'both': bool(ok1 and ok2)})
    return res


# ----------------------------------------------------------------------------------------------
# search
# ----------------------------------------------------------------------------------------------
def direct_check(D, band, new_pd=None):
    """Slow reference computation on the full banded diagram."""
    if new_pd is None:
        new_pd = apply_band(D, band)
    D2 = Diagram(new_pd)
    return new_pd, D2


def search_one_band(D, max_len=2, max_twist=2, target_comps=None, comps=None, pts=PTS, deadline=None,
                    sample_check=0.0, rng=None, on_survivor=None, ff=None, log=None, counts=None, enumerator=None):
    """Enumerate fission bands on D, filter by nu_{p,t0} >= #components after the band, for all (p,t0).
    target_comps: number of components of the final unlink (>= #comp(D)+1).  Necessary condition for the
    link after this band: nu >= (#comp(D)+1) - (remaining bands) ... we pass the threshold explicitly
    as thr = #comp(D) + 1 (see README: nu(L_j) >= j+1 for every stage)."""
    if counts is None:
        counts = {}
    for k in ('enumerated', 'filter_fail', 'filter_pass', 'sample_checked', 'sample_mismatch', 'timeout'):
        counts.setdefault(k, 0)
    counts.setdefault('fail_at_pt', [0] * len(pts))
    if ff is None:
        ff = FastFilter(D, pts)
    thr = D.num_components() + 1
    survivors = []
    if enumerator is None:
        gen = enumerate_bands(D, max_len, max_twist, comps=comps, counts=counts.setdefault('enum', {}))
    else:
        gen = enumerator(D, comps=comps, counts=counts.setdefault('enum', {}))
    for band in gen:
        counts['enumerated'] += 1
        if deadline is not None and (counts['enumerated'] & 255) == 0 and time.time() > deadline:
            counts['timeout'] = 1
            break
        rs = ff.region_structure(band)
        passed = True; nus = []
        for k in range(len(pts)):
            v = ff.nu_after(rs, k)
            nus.append(v)
            if v < thr:
                passed = False; counts['fail_at_pt'][k] += 1
                break
        if sample_check and rng is not None and rng.random() < sample_check:
            new_pd, D2 = direct_check(D, band)
            counts['sample_checked'] += 1
            for k in range(len(nus)):
                p, t0 = pts[k]
                if D2.nu(p, t0) != nus[k]:
                    counts['sample_mismatch'] += 1
                    if log:
                        print('MISMATCH fast/direct nu', band, k, nus[k], D2.nu(p, t0), file=log, flush=True)
        if not passed:
            counts['filter_fail'] += 1
            continue
        counts['filter_pass'] += 1
        survivors.append((band, nus))
        if on_survivor is not None:
            stop = on_survivor(band, nus)
            if stop:
                break
    return survivors, counts


def sub_diagram(D, comp):
    """Diagram of the single component comp of D (strands of the other components deleted)."""
    n = D.n
    cofs = lambda s: D.comp_of_edge[D.edge_of[s]]
    kept = [i for i in range(n) if cofs((i, 0)) == comp and cofs((i, 1)) == comp]
    idx = {i: j for j, i in enumerate(kept)}
    glue = {}; out = {}
    for i in kept:
        for k in range(4):
            s = (i, k)
            out[(idx[i], k)] = D.out[s]
            t = D.glue[s]
            while t[0] not in idx:
                t2 = (t[0], (t[1] + 2) % 4)
                t = D.glue[t2]
            glue[(idx[i], k)] = (idx[t[0]], t[1])
    if not kept:
        return Diagram([], free_loops=1)
    return Diagram(relabel_pd([0] * len(kept), glue, out))


SMALL_PRIMES = [3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47]
PTS_KNOT = [(2147483647, 48271), (1000000007, 1000000006), (998244353, 3141592), (1000000009, 271828)]


def alexander_det(Dk, p, t0):
    """For a KNOT diagram: determinant mod p of the arc Alexander matrix at t0 with row 0 and column 0
    deleted.  This first minor equals +-t0^k * Delta(t0) (rows of negative crossings use t^-1, which
    rescales rows by units).  Returns 0 if singular."""
    n = Dk.n
    if n == 0:
        return 1
    parent = list(range(Dk.N))

    def find(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]; x = parent[x]
        return x
    for i in range(n):
        ra, rb = find(Dk.edge_of[(i, 1)]), find(Dk.edge_of[(i, 3)])
        if ra != rb:
            parent[ra] = rb
    arcs = {}
    for e in range(Dk.N):
        r = find(e)
        if r not in arcs:
            arcs[r] = len(arcs)
    m = len(arcs)
    if m != n:
        raise ValueError('alexander_det: not a knot diagram with n arcs')
    tinv = pow(t0, p - 2, p)
    rows = []
    for i in range(n):
        o_in = (i, 3) if Dk.out[(i, 1)] else (i, 1)
        ts = t0 if Dk.sign[i] == 1 else tinv
        row = [0] * m
        row[arcs[find(Dk.edge_of[(i, 2)])]] += 1
        row[arcs[find(Dk.edge_of[(i, 0)])]] -= ts
        row[arcs[find(Dk.edge_of[o_in])]] -= (1 - ts)
        rows.append([x % p for x in row])
    d = det_mod([r[1:] for r in rows[1:]], p) if n > 1 else 1
    return 0 if d is None else d


def det_mod(M, p):
    """Determinant mod p of a square matrix (list of rows); None if singular."""
    n = len(M); M = [[x % p for x in r] for r in M]; det = 1
    for c in range(n):
        pr = -1
        for i in range(c, n):
            if M[i][c]:
                pr = i; break
        if pr < 0:
            return None
        if pr != c:
            M[c], M[pr] = M[pr], M[c]; det = -det
        det = det * M[c][c] % p
        inv = pow(M[c][c], p - 2, p)
        for i in range(c + 1, n):
            f = M[i][c] * inv % p
            if f:
                M[i] = [(x - f * y) % p for x, y in zip(M[i], M[c])]
    return det % p


def unit_values(p, t0, n):
    s = set(); x = 1; ti = pow(t0, p - 2, p); y = 1
    for k in range(2 * n + 4):
        s.update((x, (-x) % p, y, (-y) % p)); x = x * t0 % p; y = y * ti % p
    return s


def certainly_knotted_diagram(Dk):
    """Sound: True only if the knot diagram Dk certainly does not represent the unknot (its Alexander
    polynomial is not a unit: some first minor at some (p,t0) is not of the form +-t0^k)."""
    if Dk.n == 0:
        return False
    for (p, t0) in PTS_KNOT:
        d = alexander_det(Dk, p, t0)
        if d not in unit_values(p, t0, Dk.n):
            return True
    return False


def certainly_knotted(D, comp):
    """Sound: True only if component comp of D is certainly not the unknot (Alexander polynomial of
    the component is not a unit, see certainly_knotted_diagram)."""
    return certainly_knotted_diagram(sub_diagram(D, comp))


def _cli():
    import argparse
    ap = argparse.ArgumentParser(description='bands.py: 1-band search on one PD code, or certificate verification. '
                                 'For multi-diagram / 2-band runs use search.py.')
    sub = ap.add_subparsers(dest='cmd')
    s = sub.add_parser('search1'); s.add_argument('pd_json', help='file containing a PD code (list of 4-tuples)')
    s.add_argument('--max-len', type=int, default=2); s.add_argument('--max-twist', type=int, default=2)
    v = sub.add_parser('verify'); v.add_argument('cert_json'); v.add_argument('--index', type=int, default=0)
    a = ap.parse_args()
    if a.cmd == 'search1':
        pd = [tuple(x) for x in json.load(open(a.pd_json))]
        D = Diagram(pd)
        surv, counts = search_one_band(D, a.max_len, a.max_twist)
        found = None
        for band, nus in surv:
            pd1 = apply_band(D, band)
            D1 = Diagram(pd1)
            if any(x != 2 for x in nus) or any(v != 0 for v in D1.linking_numbers().values()):
                continue
            ok1, i1 = unlink_test_simplify(pd1, 2, tries=1)
            ok2, i2 = unlink_test_group(pd1, 2)
            if ok1 or ok2:
                found = {'original_pd': [list(x) for x in pd], 'steps': [{'diagram_pd': [list(x) for x in pd],
                         'band': band_to_json(D, band), 'result_pd': [list(x) for x in pd1]}],
                         'certificate_type': [n for n, ok in (('simplify', ok1), ('free_group', ok2)) if ok]}
                break
        print(json.dumps({'counts': {k: v for k, v in counts.items() if k != 'fail_at_pt'},
                          'filter_survivors': len(surv), 'certificate': found}))
    elif a.cmd == 'verify':
        c = json.load(open(a.cert_json))
        if 'steps' not in c:                     # a runs/<tag>.json file
            c = [x for r in c['records'] for x in r.get('certificates', [])][a.index]
        print(json.dumps(verify_certificate(c), default=str))
    else:
        print(__doc__)


if __name__ == '__main__':
    _cli()
