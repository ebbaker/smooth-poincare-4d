#!/usr/bin/env python3
"""Arithmetic behind sections 4 to 7 of the Claude brainstorm note of 28 November 2026.

These are sanity checks of numbers and identities used in proof sketches.
They are not proofs of the statements they accompany.

(a) Twistor space Z = S(Lambda^+) of a homotopy four-sphere: cubic form, p_1, w_2
    agree with those of CP^3 (input to the Wall-Jupp classification).
(b) Eells-Kuiper invariant of the unit sphere bundle of the quaternionic line
    bundle with c_2 = +-1 over a homotopy four-sphere.
(c) Dimension of SU(2) instanton moduli on a homotopy four-sphere and the
    codimension of the Uhlenbeck strata.
(d) The refined-Kato consequence used in section 5: from
    f*Lap(f) >= (1/2)|grad f|^2 + lam*f^2 one gets Lap(f^(1/2)) >= (lam/2) f^(1/2).
(e) Fibrewise sphere map u -> Lu/|Lu| of an invertible 3x3 matrix is a
    diffeomorphism of S^2 with inverse v -> L^-1 v / |L^-1 v|. This statement is
    the repository's (manuscript of investigation 01 of the second series); the
    check only confirms it numerically.
(f) Section 4: a weight element of translation length one, x^e y^k with e = +-1,
    turns the first relator into y^-1 after the substitution it allows, so the
    presentation <x, y | r_1, x^e y^k> is Andrews-Curtis trivial; and the mod 2
    letter-count matrices of (r_1, x) and of (r_1, r_2) are invertible.
(g) Section 6: for a positive semidefinite 3x3 matrix q of trace one,
    0 <= 1 - 27 det q <= 1, with 0 only at q = Id/3 and 1 exactly when q is singular.
"""
from fractions import Fraction as Fr

import numpy as np
import sympy as sp

PASS = FAIL = 0


def check(name, ok, detail=""):
    global PASS, FAIL
    PASS += bool(ok)
    FAIL += (not ok)
    print(("PASS  " if ok else "FAIL  ") + name + (("  [" + detail + "]") if detail else ""))


# (a) -----------------------------------------------------------------------
chi, sigma = 2, 0                      # homotopy four-sphere
p1_Lplus = 2 * chi + 3 * sigma         # p_1(Lambda^+)[Sigma]
# H^2(Z) = Z<x>, <x, fibre> = 1, e(T_vert) = 2x, e(T_vert)^2 = pi^* p_1(Lambda^+).
# Writing y for the pulled-back generator of H^4(Sigma): 4 x^2 = p1_Lplus * y.
x2_coeff = Fr(p1_Lplus, 4)             # x^2 = x2_coeff * y
x3 = x2_coeff * 1                      # <x*y, [Z]> = 1 (fibre times base)
p1_Z_in_x2 = Fr(3 * sigma + p1_Lplus) / x2_coeff   # p_1(Z) = pi^*p_1(Sigma) + e_v^2, in units of x^2
check("(a) p_1(Lambda^+) = 2 chi + 3 sigma = 4", p1_Lplus == 4)
check("(a) x^2 = y and x^3 = 1, the cubic form of CP^3", x2_coeff == 1 and x3 == 1)
check("(a) p_1(Z) = 4 x^2, as for CP^3", p1_Z_in_x2 == 4)
# w_2(Z) = pi^* w_2(Sigma) + (e(T_vert) mod 2) = 0 + (2x mod 2) = 0: Z is spin, as CP^3 is.

# (b) -----------------------------------------------------------------------
ok = True
for eps in (1, -1):                    # c_2 of the quaternionic line bundle H
    p1_W = -2 * eps                    # p_1(W) = p_1(T Sigma) + p_1(H_R) = 0 - 2 c_2, times the generator u
    e = eps                            # Euler class = c_2; j(U) = e*u
    p1_sq = Fr(p1_W * p1_W, e)         # <j^-1(p_1) u p_1, [W]> = p1_W^2 / e
    sig_W = eps                        # intersection form (e)
    mu = Fr(p1_sq - 4 * sig_W, 2 ** 7 * 7)
    ok &= (mu % 1 == 0)
check("(b) Eells-Kuiper invariant (p_1^2 - 4 sigma)/896 vanishes for c_2 = +-1", ok)

# (c) -----------------------------------------------------------------------
b1, bplus = 0, 0
dim = lambda k: 8 * k - 3 * (1 - b1 + bplus)
check("(c) dim M_1 = 5 and dim M_k = 8k - 3", dim(1) == 5 and all(dim(k) == 8 * k - 3 for k in range(1, 6)))
check("(c) strata M_{k-j} x Sym^j have codimension 4j for 0 < j < k",
      all(dim(k) - (dim(k - j) + 4 * j) == 4 * j for k in range(2, 7) for j in range(1, k)))
check("(c) the stratum {theta} x Sym^k has codimension 4k - 3 (a boundary for k = 1 only)",
      all(dim(k) - 4 * k == 4 * k - 3 for k in range(1, 7)) and dim(1) - 4 == 1)

# (d) -----------------------------------------------------------------------
f, Lf, G2, lam, gam = sp.symbols("f Lap_f gradsq lam gamma", positive=True)
# Lap(f^gam) = gam f^(gam-2) ( f Lap f + (gam-1)|grad f|^2 )
lap_pow = gam * f ** (gam - 2) * (f * Lf + (gam - 1) * G2)
lower = lap_pow.subs(Lf, (sp.Rational(1, 2) * G2 + lam * f ** 2) / f)     # insert the lower bound for f Lap f
expr = sp.simplify(lower.subs(gam, sp.Rational(1, 2)) - lam / 2 * sp.sqrt(f))
check("(d) at gamma = 1/2 the gradient terms cancel and Lap(f^(1/2)) >= (lam/2) f^(1/2)", expr == 0)
# and the bound for f Lap f itself: (1/2)Lap f^2 = f Lap f + |grad f|^2 = |nabla w|^2 + lam f^2 >= (3/2)|grad f|^2 + lam f^2
check("(d) refined Kato constant 3/2 gives f Lap f >= (1/2)|grad f|^2 + lam f^2",
      sp.simplify((sp.Rational(3, 2) * G2 + lam * f ** 2) - G2 - (sp.Rational(1, 2) * G2 + lam * f ** 2)) == 0)

# (e) -----------------------------------------------------------------------
rng = np.random.default_rng(7)
worst = 0.0
for _ in range(2000):
    L = rng.normal(size=(3, 3))
    if abs(np.linalg.det(L)) < 1e-3:
        continue
    u = rng.normal(size=3)
    u /= np.linalg.norm(u)
    v = L @ u
    v /= np.linalg.norm(v)
    back = np.linalg.solve(L, v)
    back /= np.linalg.norm(back)
    worst = max(worst, np.linalg.norm(back - u))
check("(e) v -> L^-1 v/|L^-1 v| inverts u -> Lu/|Lu| on 2000 random invertible L", worst < 1e-9, f"max error {worst:.2e}")

# (f) -----------------------------------------------------------------------
def inv(w):
    return w[::-1].swapcase()


def reduce(w):
    out = []
    for ch in w:
        if out and out[-1] == ch.swapcase():
            out.pop()
        else:
            out.append(ch)
    return "".join(out)


def power(letter, n):
    return (letter if n >= 0 else letter.swapcase()) * abs(n)


R1 = "XyyxYYY"          # x^-1 y^2 x y^-3, capitals are inverses
R2 = "XyxxYXX"          # x^-1 y x^2 y^-1 x^-2
ok = True
for e in (1, -1):
    for k in range(-8, 9):
        # the relator x^e y^k lets one replace x by y^(-e k) in r_1 (multiplication of r_1 by
        # conjugates of the other relator and its inverse, which are Andrews-Curtis moves)
        sub = power("y", -e * k)
        image = reduce("".join(sub if ch == "x" else inv(sub) if ch == "X" else ch for ch in R1))
        ok &= (image == "Y")
check("(f) substituting x = y^(-ek) from the relator x^e y^k turns r_1 into y^-1, for e = +-1 and |k| <= 8", ok)


def letters_mod2(w):
    return (sum(ch in "xX" for ch in w) % 2, sum(ch in "yY" for ch in w) % 2)


def det2(m):
    return (m[0][0] * m[1][1] - m[0][1] * m[1][0]) % 2


check("(f) mod 2 letter-count matrices of (r_1, x) and (r_1, r_2) are invertible",
      det2([letters_mod2(R1), letters_mod2("x")]) == 1 and det2([letters_mod2(R1), letters_mod2(R2)]) == 1,
      f"{[letters_mod2(R1), letters_mod2('x')]} and {[letters_mod2(R1), letters_mod2(R2)]}")

# (g) -----------------------------------------------------------------------
worst_lo, worst_hi = 1.0, 0.0
for _ in range(20000):
    B = rng.normal(size=(3, 3))
    q = B @ B.T
    q /= np.trace(q)
    d = 1 - 27 * np.linalg.det(q)
    worst_lo, worst_hi = min(worst_lo, d), max(worst_hi, d)
l1, l2 = sp.symbols("l1 l2", nonnegative=True)
dexpr = 1 - 27 * l1 * l2 * (1 - l1 - l2)                      # eigenvalues l1, l2, 1 - l1 - l2
crit = sp.solve([sp.diff(dexpr, l1), sp.diff(dexpr, l2)], [l1, l2], dict=True)
interior = [c for c in crit if c[l1] > 0 and c[l2] > 0 and c[l1] + c[l2] < 1]
check("(g) 0 <= 1 - 27 det q <= 1 on 20000 random q, and the only interior critical point is q = Id/3 with value 0",
      worst_lo > -1e-12 and worst_hi <= 1 + 1e-12 and len(interior) == 1
      and interior[0][l1] == sp.Rational(1, 3) and interior[0][l2] == sp.Rational(1, 3)
      and dexpr.subs(interior[0]) == 0,
      f"observed range [{worst_lo:.3e}, {worst_hi:.6f}]")

print(f"\n{PASS} passed, {FAIL} failed")
