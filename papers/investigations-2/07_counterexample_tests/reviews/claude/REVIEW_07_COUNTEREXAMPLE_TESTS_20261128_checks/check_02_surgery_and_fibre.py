#!/usr/bin/env python3
"""Arithmetic checks for the Claude review of 07_counterexample_tests, 28 November 2026.

(a) Correction terms of S^3_{9/2}(T#T), T the right-handed trefoil, as in
    WIT-E06 (notes/E06_SURGERY_CONTROL.md): lens-space recursion, the V_s of
    the tensor complex, the nine values, and the three cosets.
(b) The angular fibre integral of WIN-E14 (02_invariants/notes/E14_ANGULAR_RESIDUE.md).
(c) The pointwise inequalities behind the centred spectral bound
    (02_invariants/notes/BALANCED_SPECTRAL_BOUND.md): |C|^4 >= 16|det C| and
    |F(S+N)| <= 102 |S+N|^2 |N|^2 for a similarity S and N perpendicular to S.
(d) The period of Gerig's completed model (02_invariants/notes/E34_GERIG_PERIOD.md).
"""
from fractions import Fraction as Fr
import random

import numpy as np
import sympy as sp

PASS = 0
FAIL = 0


def check(name, ok, detail=""):
    global PASS, FAIL
    if ok:
        PASS += 1
    else:
        FAIL += 1
    print(("PASS  " if ok else "FAIL  ") + name + (("  [" + detail + "]") if detail else ""))


# ---------------------------------------------------------------- (a)
def d_lens(p, q, i):
    """d(L(p,q), i) for L(p,q) = S^3_{p/q}(unknot), positive orientation."""
    if p == 1:
        return Fr(0)
    return Fr((2 * i + 1 - p - q) ** 2 - p * q, 4 * p * q) - d_lens(q, p % q, i % q)


check("(a) d(L(2,1),0) = 1/4 and d(L(2,1),1) = -1/4",
      d_lens(2, 1, 0) == Fr(1, 4) and d_lens(2, 1, 1) == Fr(-1, 4))

supports = [(0, 2), (1, 1), (1, 1), (2, 0)]   # filtration levels of the four degree-zero cycles


def V(s):
    return min(max(x, y - s) for x, y in supports)


check("(a) V_0 = V_1 = 1 and V_s = 0 for s >= 2", [V(s) for s in range(6)] == [1, 1, 0, 0, 0, 0],
      str([V(s) for s in range(6)]))

p, q = 9, 2
dY = []
for i in range(p):
    v = max(V(i // q), V((p + q - 1 - i) // q))
    dY.append(d_lens(p, q, i) - 2 * v)
expected = [Fr(-10, 9), Fr(-10, 9), Fr(-2), Fr(-16, 9), Fr(-4, 9), Fr(0), Fr(-4, 9), Fr(-16, 9), Fr(-2)]
check("(a) the nine correction terms agree with the table of WIT-E06", dY == expected,
      ", ".join(str(x) for x in dY))
check("(a) the only zero is at label 5", [i for i in range(p) if dY[i] == 0] == [5])
cosets = [[0, 3, 6], [1, 4, 7], [2, 5, 8]]
check("(a) every coset of the order-three subgroup carries a nonzero value",
      all(any(dY[i] != 0 for i in c) for c in cosets))
check("(a) conjugation i -> p+q-1-i mod p fixes 5 only and preserves d",
      [i for i in range(p) if (p + q - 1 - i) % p == i] == [5]
      and all(dY[i] == dY[(p + q - 1 - i) % p] for i in range(p)))

# ---------------------------------------------------------------- (b)
t, dl, eps = sp.symbols("t delta epsilon", positive=True)
dens = 6 * t * (1 - t)
I_A = sp.integrate(dens * 1, (t, dl, 1))                       # coefficient of A^2: t^2/t^2
I_C = sp.integrate(dens * (1 - t) ** 2 / t ** 2, (t, dl, 1))   # coefficient of C^2
I_M = sp.integrate(dens * (1 - t) / t, (t, dl, 1))             # coefficient of 2AC + D
check("(b) density 6t(1-t) has unit mass", sp.integrate(dens, (t, 0, 1)) == 1)
check("(b) A^2 coefficient is 6(1/6 - d^2/2 + d^3/3)",
      sp.simplify(I_A - 6 * (sp.Rational(1, 6) - dl ** 2 / 2 + dl ** 3 / 3)) == 0)
check("(b) C^2 coefficient is 6(-log d - 11/6 + 3d - 3d^2/2 + d^3/3)",
      sp.simplify(I_C - 6 * (-sp.log(dl) - sp.Rational(11, 6) + 3 * dl - 3 * dl ** 2 / 2 + dl ** 3 / 3)) == 0)
check("(b) mixed coefficient is 6(1-d)^3/3", sp.simplify(I_M - 2 * (1 - dl) ** 3) == 0)
lin = sp.simplify(I_C.subs(dl, eps ** 2) - (12 * sp.log(1 / eps) - 11 + 18 * eps ** 2 - 9 * eps ** 4 + 2 * eps ** 6))
check("(b) linear control equals 12 log(1/eps) - 11 + 18 eps^2 - 9 eps^4 + 2 eps^6", lin == 0)

# ---------------------------------------------------------------- (c)
rng = np.random.default_rng(20261128)
worst_amgm = 0.0
worst_ratio = 0.0
for _ in range(20000):
    C = rng.normal(size=(4, 4))
    worst_amgm = max(worst_amgm, 16 * abs(np.linalg.det(C)) / np.linalg.norm(C) ** 4)
    # similarity of scale a and sign sigma, and N perpendicular to it
    a = abs(rng.normal()) * 3
    sigma = rng.choice([-1.0, 1.0])
    Qm, _ = np.linalg.qr(rng.normal(size=(4, 4)))
    if np.linalg.det(Qm) * sigma < 0:
        Qm[:, 0] *= -1
    S = a * Qm
    N = rng.normal(size=(4, 4)) * abs(rng.normal())
    if a > 0:
        N = N - (np.sum(N * S) / np.sum(S * S)) * S
    A = S + N
    F = np.linalg.norm(A) ** 4 - 16 * sigma * np.linalg.det(A)
    den = np.linalg.norm(A) ** 2 * np.linalg.norm(N) ** 2
    if den > 1e-12:
        worst_ratio = max(worst_ratio, abs(F) / den)
check("(c) 16|det C| <= |C|^4 on 20000 random matrices", worst_amgm <= 1 + 1e-12,
      f"largest ratio {worst_amgm:.6f}")
check("(c) |F(S+N)| <= 102 |S+N|^2 |N|^2 on 20000 random pairs", worst_ratio <= 102,
      f"largest ratio {worst_ratio:.4f}; the constant 102 is far from sharp")

# ---------------------------------------------------------------- (d)
rr, kap, e = sp.symbols("r kappa epsilon", positive=True)
period = sp.integrate(kap * (rr ** 2 - e) * 2 * sp.pi * rr, (rr, 0, sp.sqrt(e)))
check("(d) period of the completed model is -kappa*pi*eps^2/2",
      sp.simplify(period + kap * sp.pi * e ** 2 / 2) == 0)
# The period is linear in the form, so the rescaled form L^-2 F_L^* omega has period L^-2 P.

print(f"\n{PASS} passed, {FAIL} failed")
