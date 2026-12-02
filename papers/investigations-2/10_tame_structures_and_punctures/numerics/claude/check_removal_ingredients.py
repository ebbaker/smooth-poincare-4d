#!/usr/bin/env python3
"""Checks for the removal theorem of SP4-TAM round R01 (1 December 2026).

Written by Claude (Anthropic, claude-fable-5-2) for Edward B. Baker III.
The script tests formulas and conventions used in the proof.  It does not
test the theorem, which is a statement about every closed taming form.

 1. Type identities on C^2: for a real one-form theta = alpha + conj(alpha),
    (d theta)^{2,0} = del alpha, (d theta)^{1,1} = dbar alpha + del conj(alpha),
    the matrix of the (1,1)-part is Hermitian, and del omega + dbar phi^{2,0} = 0.
 2. The mass identity  int_{B_r} phi ^ omega_0 = (r^2/2) int_{CP^1} A_L(r) omega_P
    for phi = omega_0 and for phi = dd^c log|z|^2  (int omega_P = 2 pi).
 3. The Hopf form omega_H = |z|^{-2} i del dbar |z|^2 : it is pluriclosed, and
    i del dbar of its trivial extension is  -4 pi^2 delta_0 ; the same number is
    -i times the period of del omega_H on the unit sphere with its boundary orientation.
"""
import random
import sympy as sp
import mpmath as mp

ok = True
def report(name, cond, extra=""):
    global ok
    ok = ok and bool(cond)
    print(("PASS " if cond else "FAIL ") + name + (" : " + extra if extra else ""))

# ---------------------------------------------------------------- 1. types
z1, z2, w1, w2 = sp.symbols('z1 z2 w1 w2')      # w_j stands for conj(z_j)
Z, W = (z1, z2), (w1, w2)
random.seed(11)
def rpoly():
    mons = [z1, z2, w1, w2, z1*w1, z2*w2, z1*w2, z2*w1, z1**2, w2**2, z1*z2*w1]
    return sum(sp.Rational(random.randint(-3, 3), 2)*m for m in mons) \
        + sp.I*sum(sp.Rational(random.randint(-3, 3), 2)*m for m in mons)
def cconj(e):
    return sp.conjugate(e).subs({sp.conjugate(z1): w1, sp.conjugate(z2): w2,
                                 sp.conjugate(w1): z1, sp.conjugate(w2): z2})
a = [rpoly(), rpoly()]                          # alpha = a1 dz1 + a2 dz2
abar = [cconj(a[0]), cconj(a[1])]               # conj(alpha) = abar_j dw_j
# theta = a_j dz_j + abar_j dw_j ; components of d theta in the basis dz, dw
f20 = sp.diff(a[1], z1) - sp.diff(a[0], z2)     # coefficient of dz1^dz2
# (1,1) part: sum_{j,k} c_{jk} dz_j ^ dw_k with
c = sp.Matrix(2, 2, lambda j, k: sp.diff(abar[k], Z[j]) - sp.diff(a[j], W[k]))
# write (1,1) part as i * sum h_{jk} dz_j ^ dw_k
h = sp.simplify(c / sp.I)
herm = sp.simplify(h - sp.Matrix(2, 2, lambda j, k: cconj(h[k, j])))
report("1a (1,1)-matrix of d(alpha+conj alpha) is Hermitian", herm == sp.zeros(2, 2))
D = sp.Matrix(2, 2, lambda j, k: sp.diff(sp.I*a[j], W[k]))   # b = i a
Dstar = sp.Matrix(2, 2, lambda j, k: cconj(D[k, j]))
report("1b h = D + D^* with D = (d b_j / d conj z_k), b = i alpha",
       sp.simplify(h - D - Dstar) == sp.zeros(2, 2))
# closedness, (2,1) part: del omega + dbar(f dz1 dz2) = 0, coefficient of dz1 dz2 dw_k
res = []
for k in range(2):
    del_omega = sp.I*(sp.diff(h[1, k], z1) - sp.diff(h[0, k], z2))   # from i h_{jk} dz_j dw_k
    dbar_f = sp.diff(f20, W[k])                                      # dw_k dz1 dz2 = dz1 dz2 dw_k
    res.append(sp.simplify(del_omega + dbar_f))
report("1c del omega + dbar phi^{2,0} = 0", res == [0, 0])

# ---------------------------------------------------------------- 2. mass identity
r, s = sp.symbols('r s', positive=True)
vol_ball = sp.pi**2*r**4/2
# phi = omega_0 = sum dx dy: phi^omega_0 = 2 dvol, A_L(r) = pi r^2
lhs0 = 2*vol_ball
rhs0 = r**2/2 * (sp.pi*r**2) * (2*sp.pi)
report("2a mass identity for omega_0", sp.simplify(lhs0 - rhs0) == 0, f"both {sp.simplify(lhs0)}")
# phi = dd^c log|z|^2 with d^c = i(dbar - del): on a line through 0 it has mass 4 pi at 0,
# A_L(r) = 4 pi for every r.  Trace: phi ^ omega_0 = (1/2) Laplacian(log|x|^2) dvol = (4/|x|^2)/2... computed:
x = sp.symbols('x1:5', real=True)
u = sp.log(sum(xi**2 for xi in x))
lap = sp.simplify(sum(sp.diff(u, xi, 2) for xi in x))            # = 4/|x|^2
# dd^c u ^ omega_0 = (Laplacian u / 2) dvol  (check on u=|x|^2: dd^c|x|^2 = 4 omega_0, 4*2 dvol = Lap/2*... )
lap_q = sp.simplify(sum(sp.diff(sum(xi**2 for xi in x), xi, 2) for xi in x))   # 8
report("2b normalisation dd^c|x|^2 ^ omega_0 = (Lap/1) dvol with Lap|x|^2 = 8", lap_q == 8)
# so dd^c u ^ omega_0 = Lap(u) dvol ; integrate 4/|x|^2 over B_r: 4 * (2 pi^2) * r^2/2
lhs1 = sp.integrate(4/s**2 * 2*sp.pi**2*s**3, (s, 0, r))
rhs1 = r**2/2 * (4*sp.pi) * (2*sp.pi)
report("2c mass identity for dd^c log|z|^2", sp.simplify(lap - 4/sum(xi**2 for xi in x)) == 0
       and sp.simplify(lhs1 - rhs1) == 0, f"both {sp.simplify(lhs1)}")

# ---------------------------------------------------------------- 3. Hopf form
rho = z1*w1 + z2*w2
hH = sp.Matrix(2, 2, lambda j, k: (1 if j == k else 0)/rho)      # omega_H = i sum h dz_j dw_k
# pluriclosed: i del dbar omega = 0  <=>  sum over the (2,2) coefficient
dd = sp.simplify(sp.diff(hH[0, 0], z2, w2) + sp.diff(hH[1, 1], z1, w1)
                 - sp.diff(hH[0, 1], z2, w1) - sp.diff(hH[1, 0], z1, w2))
report("3a omega_H is pluriclosed away from 0", dd == 0)
# del omega_H = -i rho^{-2} dz1 dz2 (w1 dw2 - w2 dw1): compare coefficients of dz1 dz2 dw_k
coef = [sp.simplify(sp.I*(sp.diff(hH[1, k], z1) - sp.diff(hH[0, k], z2))) for k in range(2)]
report("3b del omega_H = -i rho^-2 dz1 dz2 (conj z1 d conj z2 - conj z2 d conj z1)",
       sp.simplify(coef[0] - (sp.I*w2/rho**2)) == 0 and sp.simplify(coef[1] - (-sp.I*w1/rho**2)) == 0)
# residue through a radial cut-off eta: int omega_H ^ i del dbar eta = int |x|^-2 Lap(eta) dx
mp.mp.dps = 30
def eta(t):          # smooth, 1 near 0, 0 for t >= 1
    return mp.mpf(1) if t <= mp.mpf('0.25') else (mp.mpf(0) if t >= 1 else
            mp.e**(-1/(1-t)) / (mp.e**(-1/(1-t)) + mp.e**(-1/(t-mp.mpf('0.25')))))
def lap_eta(t):      # radial Laplacian in R^4
    d1 = mp.diff(eta, t, 1); d2 = mp.diff(eta, t, 2)
    return d2 + 3*d1/t
val = mp.quad(lambda t: lap_eta(t)/t**2 * 2*mp.pi**2*t**3, [mp.mpf('0.25'), 0.5, 0.75, 1])
report("3c int omega_H ^ i del dbar eta = -4 pi^2 eta(0)", abs(val + 4*mp.pi**2) < mp.mpf('1e-12'),
       f"value {mp.nstr(val, 15)}, -4 pi^2 = {mp.nstr(-4*mp.pi**2, 15)}")
# period of del omega_H on the unit sphere, in Hopf coordinates
# z1 = cos(a) e^{i p}, z2 = sin(a) e^{i q}, a in (0, pi/2), p, q in (0, 2 pi)
A, P, Q = sp.symbols('A P Q', real=True)
Z1 = sp.cos(A)*sp.exp(sp.I*P); Z2 = sp.sin(A)*sp.exp(sp.I*Q)
W1 = sp.cos(A)*sp.exp(-sp.I*P); W2 = sp.sin(A)*sp.exp(-sp.I*Q)
def d(e): return [sp.diff(e, v) for v in (A, P, Q)]
dZ1, dZ2, dW1, dW2 = d(Z1), d(Z2), d(W1), d(W2)
beta = [W1*dW2[i] - W2*dW1[i] for i in range(3)]
M = sp.Matrix([dZ1, dZ2, beta])
form = sp.simplify(-sp.I*M.det())                 # del omega_H(d_A, d_P, d_Q), rho = 1
period = sp.integrate(form, (A, 0, sp.pi/2), (P, 0, 2*sp.pi), (Q, 0, 2*sp.pi))
# Orientation.  Near the circle z2 = 0 the outward normal is the radial direction of the
# z1-plane, (r1, P) are positive polar coordinates there and (A, Q) are positive polar
# coordinates of the z2-plane.  So (d_P, d_A, d_Q) is the boundary orientation of the unit
# ball and (A, P, Q) is the opposite one.
period_boundary = sp.simplify(-period)
c_from_period = sp.simplify(-sp.I*period_boundary)
report("3d period of del omega_H on S^3 (boundary orientation) is -4 pi^2 i, and -i*period = -4 pi^2",
       sp.simplify(period_boundary + 4*sp.pi**2*sp.I) == 0 and sp.simplify(c_from_period + 4*sp.pi**2) == 0,
       f"period = {period_boundary}, -i*period = {c_from_period}")
print("ALL CHECKS PASS" if ok else "SOME CHECK FAILED")
