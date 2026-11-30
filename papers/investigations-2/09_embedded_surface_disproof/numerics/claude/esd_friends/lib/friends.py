"""Friend search by drilling closed geodesics of the 0-surgery (method of Dunfield-Obeidin-Rudd 9.3 /
Dunfield-Gong 5.1), together with the dual framed knot (m,k) of Nakamura's Lemma 3.5.

For a knot K with exterior E (SnapPy Manifold, standard meridian/longitude), Z = E(0,1).
For a closed geodesic g of Z generating H_1(Z) we test whether X = Z - g is a knot exterior in S^3:
X(n,1) = S^3 for some n, in the basis where (1,0) is the meridian of g.  Then K'' = core of that
filling is a 0-friend of K.  The dual framed knot is (m,k): m = g seen in S^3 - K, and k is the
framing of the slope (n,1) relative to the Seifert longitude of m in S^3.
"""
import json, time, sys
import snappy

def trivial_group(M):
    G = M.fundamental_group()
    return G.num_generators() == 0

def infinite_cyclic(M):
    G = M.fundamental_group()
    return G.num_generators() == 1 and G.num_relators() == 0

def homological_longitude_coefficient(M, amax=200):
    """integer a such that the slope (a,1) is null-homologous in the 1-cusped homology solid torus M"""
    for a in sorted(range(-amax, amax + 1), key=abs):
        T = M.copy(); T.dehn_fill((a, 1))
        if T.homology().betti_number() == 1:
            return a
    return None

def word_class(Gu_abel, word):
    """image of a word in H_1(Z) = Z given the abelianisation map (dict gen -> int)"""
    c = 0
    for ch in word:
        c += Gu_abel[ch.lower()] * (1 if ch.islower() else -1)
    return c

def abelianization_to_Z(Z):
    """return dict generator -> integer image in H_1(Z;Z)/torsion = Z (requires b_1 = 1)"""
    from fractions import Fraction
    G = Z.fundamental_group(simplify_presentation=False)
    gens = G.generators(); rels = G.relators()
    n = len(gens)
    idx = {g: i for i, g in enumerate(gens)}
    rows = []
    for r in rels:
        v = [0] * n
        for ch in r:
            v[idx[ch.lower()]] += 1 if ch.islower() else -1
        rows.append(v)
    # integer kernel of the relation matrix acting on Hom(Z^n, Z): find primitive integer vector phi with R phi = 0
    import sympy
    R = sympy.Matrix(rows)
    ns = R.nullspace()
    assert len(ns) == 1, 'b_1 != 1'
    v = ns[0]
    den = sympy.ilcm(*[sympy.Rational(x).q for x in v])
    v = [int(x * den) for x in v]
    g = 0
    from math import gcd
    for x in v: g = gcd(g, abs(x))
    v = [x // g for x in v]
    return {gname: v[idx[gname]] for gname in gens}

def search(E, cutoff, nmax=12, log=sys.stdout, skip_words=None, known=None):
    """E: 1-cusped SnapPy manifold (knot exterior, standard framing). Returns list of records."""
    Z = E.copy(); Z.dehn_fill((0, 1))
    ab = abelianization_to_Z(Z)
    t0 = time.time()
    spec = Z.length_spectrum(cutoff, include_words=True, grouped=False)
    print('geodesics up to', cutoff, ':', len(spec), '(%.1fs)' % (time.time() - t0), file=log, flush=True)
    recs = []
    for i, g in enumerate(spec):
        w = g['word']
        cls = word_class(ab, w)
        rec = {'index': i, 'length': [float(g['length'].real()), float(g['length'].imag())], 'word': w, 'class': cls}
        if abs(cls) != 1:
            rec['status'] = 'not a generator'
            recs.append(rec); continue
        try:
            Y = Z.drill_word(w)
        except Exception as e:
            rec['status'] = 'drill failed: ' + repr(e)[:120]
            recs.append(rec); print(i, rec['length'], w, rec['status'], file=log, flush=True); continue
        if Y.num_cusps() == 1:
            rec['status'] = 'core curve'
            recs.append(rec); continue
        # Y: cusp 0 = K (filled (0,1)), cusp 1 = g
        X = snappy.Manifold(Y.filled_triangulation())
        hits = []
        for n in range(-nmax, nmax + 1):
            T = X.copy(); T.dehn_fill((n, 1))
            if trivial_group(T):
                hits.append(n)
        rec['S3_slopes'] = hits
        if not hits:
            rec['status'] = 'no S^3 filling'
            recs.append(rec); continue
        rec['status'] = 'FRIEND'
        rec['X_volume'] = float(X.volume())
        rec['X_tets'] = X.num_tetrahedra()
        try:
            rec['X_isosig'] = X.triangulation_isosig()
        except Exception:
            pass
        # dual knot m in S^3 - K
        Yu = Y.copy(); Yu.dehn_fill((0, 0), 0)
        Mm = Yu.copy(); Mm.dehn_fill((1, 0), 0)          # S^3 - m
        Mm1 = snappy.Manifold(Mm.filled_triangulation())
        rec['m_unknot'] = bool(infinite_cyclic(Mm1))
        a = homological_longitude_coefficient(Mm1)
        rec['m_longitude'] = [a, 1]
        rec['k'] = [n - a for n in hits] if a is not None else None
        try:
            rec['m_volume'] = float(Mm1.volume()) if not rec['m_unknot'] else 0.0
        except Exception:
            rec['m_volume'] = None
        rec['Y_isosig'] = Yu.triangulation_isosig()
        recs.append(rec)
        print(i, 'len %.4f%+.4fi' % tuple(rec['length']), w, 'FRIEND slopes', hits, 'vol', '%.6f' % rec['X_volume'],
              'm unknot', rec['m_unknot'], 'k', rec['k'], '(%.0fs)' % (time.time() - t0), file=log, flush=True)
    return recs
