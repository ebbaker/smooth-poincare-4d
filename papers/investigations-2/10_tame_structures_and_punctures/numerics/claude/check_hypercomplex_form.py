#!/usr/bin/env python3
"""Checks for the hypercomplex form of SP4-TAM round R02 (1 December 2026).

Written by Claude (Anthropic, claude-fable-5-2) for Edward B. Baker III.
The script tests the formulas and conventions of Section 7 of the manuscript
"Removal of a puncture".  It does not test the theorems of that section.

Conventions.  H = R^4 with x = x0 + x1 i + x2 j + x3 k = z1 + z2 j,
z1 = x0 + i x1, z2 = x2 + i x3.  <v, w> = Re(v conj(w)).  For a unit imaginary
quaternion u, J_u is left multiplication by u, omega_u(v, w) = <u v, w> and
bar-omega_u(v, w) = <v u, w>.

 1. omega_i, omega_j, omega_k are the standard self-dual forms, the bar-forms the
    anti-self-dual ones, J_i is the standard complex structure of C^2, and
    omega_j + i omega_k = dz1 ^ dz2.
 2. Every two-form is F(v, w) = <f v + v g, w> with f, g imaginary quaternions,
    and  sum_a F(v, e_a v) e_a = |v|^2 f + v g conj(v).
 3. Pf(F) = |f|^2 - |g|^2, that is F ^ F = 2 (|f|^2 - |g|^2) vol.
 4. On unit vectors the values F(v, J_u v) fill [<u,f> - |g|, <u,f> + |g|].
 5. Omega(v, u v) = |v|^2 u for Omega = omega_i i + omega_j j + omega_k k.
 6. Fueter operators on the quaternionic potential a = A0 - A1 i - A2 j - A3 k:
    Re D_L a = Re D_R a = div A,  Im D_L a = -2 f,  Im D_R a = -2 g.
 7. Triples: for phi_a = sum_b Fm[a,b] omega_b + Gm[a,b] bar-omega_b,
    <u, sum_a phi_a(v, u v) e_a> has minimum u.Fm.u - |Gm^T u| on unit v, and the
    Gram matrix (phi_a ^ phi_b)/vol is 2 (Fm Fm^T - Gm Gm^T).
 8. The equation for the (2,0) part: for d theta = F20 dz1 dz2 + i sum h_{jk} dz_j dzbar_k + conj,
    d F20/d zbar_k = -i (d h_{2k}/d z1 - d h_{1k}/d z2).
 9. The kernel: d^2 |x|^{-2} / dz_k dz_l = 2 zbar_k zbar_l |x|^{-6}, and the Laplacian is
    4 sum_k d^2/dz_k dzbar_k.
10. The polar model: i del dbar log|y|^2 is semipositive, zero on the radial complex
    line and positive on the complex tangent line of the sphere; the inverted structure
    is J_{u(x)} with u(x) = x i x^{-1}.
11. The hypercomplex form of a one-form A with a = A0 + A1 i + A2 j + A3 k:
    calA(v) = A(v) + A(iv) i + A(jv) j + A(kv) k = a conj(v); Re d(calA) = dA; the
    self-dual part of d(calA) is -(div A / 2 + f) Omega.  For a = D_R Psi, that is
    A = dh0 + sum_j I_j dh_j with (I_j eta)(v) = -eta(e_j v):  div A = Laplacian(h0),
    f = Laplacian(Im Psi)/2, and the self-dual part of d(calA) is -(Laplacian Psi / 2) Omega.
"""
import itertools
import random
import numpy as np
import sympy as sp

ok = True
def report(name, cond, extra=""):
    global ok
    ok = ok and bool(cond)
    print(("PASS " if cond else "FAIL ") + name + (" : " + extra if extra else ""))

# ------------------------------------------------------------ quaternions
def qmul(p, q):
    a0, a1, a2, a3 = p
    b0, b1, b2, b3 = q
    return (a0*b0 - a1*b1 - a2*b2 - a3*b3,
            a0*b1 + a1*b0 + a2*b3 - a3*b2,
            a0*b2 - a1*b3 + a2*b0 + a3*b1,
            a0*b3 + a1*b2 - a2*b1 + a3*b0)
def qconj(p):
    return (p[0], -p[1], -p[2], -p[3])
def inner(p, q):
    return sum(pi*qi for pi, qi in zip(p, q))
E = [(0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)]          # i, j, k
BASIS = [(1, 0, 0, 0)] + E
def form_matrix(fun):
    """Matrix M[m][n] = fun(e_m, e_n) of a bilinear form in the basis 1, i, j, k."""
    return sp.Matrix(4, 4, lambda m, n: fun(BASIS[m], BASIS[n]))
def two_form(c01=0, c23=0, c02=0, c31=0, c03=0, c12=0):
    M = sp.zeros(4, 4)
    for (m, n), c in {(0, 1): c01, (2, 3): c23, (0, 2): c02, (3, 1): c31, (0, 3): c03, (1, 2): c12}.items():
        M[m, n] += c
        M[n, m] -= c
    return M

# ---------------------------------------------------------------- 1. forms
om = [form_matrix(lambda v, w, e=e: inner(qmul(e, v), w)) for e in E]
ob = [form_matrix(lambda v, w, e=e: inner(qmul(v, e), w)) for e in E]
report("1a omega_i, omega_j, omega_k = dx01+dx23, dx02+dx31, dx03+dx12",
       om[0] == two_form(c01=1, c23=1) and om[1] == two_form(c02=1, c31=1) and om[2] == two_form(c03=1, c12=1))
report("1b bar-omega_i, bar-omega_j, bar-omega_k = dx01-dx23, dx02-dx31, dx03-dx12",
       ob[0] == two_form(c01=1, c23=-1) and ob[1] == two_form(c02=1, c31=-1) and ob[2] == two_form(c03=1, c12=-1))
Li = sp.Matrix(4, 4, lambda m, n: qmul(E[0], BASIS[n])[m])     # columns: i * e_n
J0 = sp.Matrix([[0, -1, 0, 0], [1, 0, 0, 0], [0, 0, 0, -1], [0, 0, 1, 0]])
report("1c left multiplication by i is the standard complex structure of C^2 (z1 = x0 + i x1, z2 = x2 + i x3)", Li == J0)
# dz1 ^ dz2 = (dx0 + i dx1) ^ (dx2 + i dx3)
dz1dz2 = two_form(c02=1, c31=1) + sp.I*two_form(c03=1, c12=1)
report("1d omega_j + i omega_k = dz1 ^ dz2", om[1] + sp.I*om[2] == dz1dz2)

# ------------------------------------------------- 2. the hypercomplex form
f1, f2, f3, g1, g2, g3 = sp.symbols('f1 f2 f3 g1 g2 g3', real=True)
v0, v1, v2, v3, s0, s1, s2, s3 = sp.symbols('v0 v1 v2 v3 s0 s1 s2 s3', real=True)
u1, u2, u3 = sp.symbols('u1 u2 u3', real=True)
f, g, u = (0, f1, f2, f3), (0, g1, g2, g3), (0, u1, u2, u3)
v, w = (v0, v1, v2, v3), (s0, s1, s2, s3)
def Fval(a, b):
    return inner(tuple(x + y for x, y in zip(qmul(f, a), qmul(a, g))), b)
FM = form_matrix(Fval)
expected = sum((fa*o for fa, o in zip((f1, f2, f3), om)), sp.zeros(4, 4)) \
    + sum((ga*o for ga, o in zip((g1, g2, g3), ob)), sp.zeros(4, 4))
report("2a <f v + v g, w> = sum f_a omega_a + sum g_a bar-omega_a, antisymmetric", FM == expected and FM.T == -FM)
six = sp.Matrix([[FM[0, 1], FM[2, 3], FM[0, 2], FM[3, 1], FM[0, 3], FM[1, 2]]]).jacobian([f1, f2, f3, g1, g2, g3])
report("2b the map (f, g) -> F is a linear isomorphism onto two-forms", six.rank() == 6)
qF = [sp.expand(Fval(v, qmul(e, v))) for e in E]
vgv = qmul(qmul(v, g), qconj(v))
nv2 = v0**2 + v1**2 + v2**2 + v3**2
rhs = [sp.expand(nv2*fa + vgv[a + 1]) for a, fa in enumerate((f1, f2, f3))]
report("2c sum_a F(v, e_a v) e_a = |v|^2 f + v g conj(v), with v g conj(v) imaginary",
       all(sp.simplify(x - y) == 0 for x, y in zip(qF, rhs)) and sp.expand(vgv[0]) == 0)
lhs = sp.expand(Fval(v, qmul(u, v)))
report("2d F(v, J_u v) = <u, |v|^2 f + v g conj(v)>",
       sp.simplify(lhs - sum(ua*r for ua, r in zip((u1, u2, u3), rhs))) == 0)

# ------------------------------------------------------------ 3. Pfaffian
pf = sp.expand(FM[0, 1]*FM[2, 3] - FM[0, 2]*FM[1, 3] + FM[0, 3]*FM[1, 2])
report("3 Pf(F) = |f|^2 - |g|^2", sp.simplify(pf - (f1**2 + f2**2 + f3**2 - g1**2 - g2**2 - g3**2)) == 0)

# -------------------------------------------------------------- 4. the range
rng = np.random.default_rng(7)
def nq(p, q):
    return np.array(qmul(tuple(p), tuple(q)), dtype=float)
worst = 0.0
for _ in range(200):
    fn, gn = rng.normal(size=3), rng.normal(size=3)
    un = rng.normal(size=3); un /= np.linalg.norm(un)
    fq, gq, uq = np.r_[0, fn], np.r_[0, gn], np.r_[0, un]
    S = np.zeros((4, 4))
    for m in range(4):
        for n in range(4):
            em, en = np.eye(4)[m], np.eye(4)[n]
            S[m, n] = np.dot(nq(fq, em) + nq(em, gq), nq(uq, en))
    S = (S + S.T)/2
    ev = np.linalg.eigvalsh(S)
    lo, hi = un @ fn - np.linalg.norm(gn), un @ fn + np.linalg.norm(gn)
    worst = max(worst, abs(ev[0] - lo), abs(ev[1] - lo), abs(ev[2] - hi), abs(ev[3] - hi))
report("4 on unit vectors F(v, J_u v) has extreme values <u,f> -+ |g|, each on a two-plane (200 random cases)",
       worst < 1e-12, "largest deviation %.1e" % worst)

# ------------------------------------------------------------- 5. Omega
Om = [sp.expand(inner(qmul(e, v), qmul(u, v))) for e in E]
report("5 Omega(v, u v) = |v|^2 u", all(sp.simplify(x - nv2*ua) == 0 for x, ua in zip(Om, (u1, u2, u3))))

# ------------------------------------------------------------- 6. Fueter
x0, x1, x2, x3 = X = sp.symbols('x0 x1 x2 x3', real=True)
random.seed(5)
def rpoly():
    mons = [x0, x1, x2, x3, x0*x1, x2*x3, x0*x3, x1*x2, x0**2, x3**2, x0*x1*x2, x1*x3**2]
    return sum(sp.Rational(random.randint(-3, 3), 2)*m for m in mons)
A = [rpoly() for _ in range(4)]
Fd = sp.Matrix(4, 4, lambda m, n: sp.diff(A[n], X[m]) - sp.diff(A[m], X[n]))
fA = [(Fd[0, 1] + Fd[2, 3])/2, (Fd[0, 2] + Fd[3, 1])/2, (Fd[0, 3] + Fd[1, 2])/2]
gA = [(Fd[0, 1] - Fd[2, 3])/2, (Fd[0, 2] - Fd[3, 1])/2, (Fd[0, 3] - Fd[1, 2])/2]
aq = (A[0], -A[1], -A[2], -A[3])
def dq(q, m):
    return tuple(sp.diff(c, X[m]) for c in q)
DL = [sp.expand(c) for c in map(sum, zip(dq(aq, 0), *[qmul(E[l], dq(aq, l + 1)) for l in range(3)]))]
DR = [sp.expand(c) for c in map(sum, zip(dq(aq, 0), *[qmul(dq(aq, l + 1), E[l]) for l in range(3)]))]
div = sp.expand(sum(sp.diff(A[m], X[m]) for m in range(4)))
report("6a Re D_L a = Re D_R a = div A", sp.expand(DL[0] - div) == 0 and sp.expand(DR[0] - div) == 0)
report("6b Im D_L a = -2 f (self-dual half)", all(sp.expand(DL[a + 1] + 2*fA[a]) == 0 for a in range(3)))
report("6c Im D_R a = -2 g (anti-self-dual half)", all(sp.expand(DR[a + 1] + 2*gA[a]) == 0 for a in range(3)))
zb = (x0, -x1, -x2, -x3)
am = tuple(-c/2 for c in qmul(zb, E[0]))                 # a = -conj(z) i / 2
DLm = [sp.expand(c) for c in map(sum, zip(dq(am, 0), *[qmul(E[l], dq(am, l + 1)) for l in range(3)]))]
DRm = [sp.expand(c) for c in map(sum, zip(dq(am, 0), *[qmul(dq(am, l + 1), E[l]) for l in range(3)]))]
report("6d model a = -conj(z) i/2 : D_L a = -2 i and D_R a = 0", DLm == [0, -2, 0, 0] and DRm == [0, 0, 0, 0])

# ------------------------------------------------------------- 7. triples
worst = 0.0; worstG = 0.0
for _ in range(100):
    Fm, Gm = rng.normal(size=(3, 3)), rng.normal(size=(3, 3))
    un = rng.normal(size=3); un /= np.linalg.norm(un)
    uq = np.r_[0, un]
    fq, gq = np.r_[0, Fm.T @ un], np.r_[0, Gm.T @ un]
    S = np.zeros((4, 4))
    for m in range(4):
        for n in range(4):
            em, en = np.eye(4)[m], np.eye(4)[n]
            S[m, n] = np.dot(nq(fq, em) + nq(em, gq), nq(uq, en))
    S = (S + S.T)/2
    worst = max(worst, abs(np.linalg.eigvalsh(S)[0] - (un @ Fm @ un - np.linalg.norm(Gm.T @ un))))
    omn = [np.array(o.tolist(), dtype=float) for o in om]
    obn = [np.array(o.tolist(), dtype=float) for o in ob]
    phi = [sum(Fm[a, b]*omn[b] + Gm[a, b]*obn[b] for b in range(3)) for a in range(3)]
    def wedge(P, Q):                                     # (P ^ Q)/vol
        return (P[0, 1]*Q[2, 3] + P[2, 3]*Q[0, 1] - P[0, 2]*Q[1, 3] - P[1, 3]*Q[0, 2] + P[0, 3]*Q[1, 2] + P[1, 2]*Q[0, 3])
    Gram = np.array([[wedge(phi[a], phi[b]) for b in range(3)] for a in range(3)])
    worstG = max(worstG, np.abs(Gram - 2*(Fm @ Fm.T - Gm @ Gm.T)).max())
report("7a min over unit v of <u, sum_a phi_a(v, u v) e_a> is u.Fm.u - |Gm^T u| (100 random cases)",
       worst < 1e-12, "largest deviation %.1e" % worst)
report("7b Gram matrix (phi_a ^ phi_b)/vol = 2 (Fm Fm^T - Gm Gm^T) (100 random cases)",
       worstG < 1e-12, "largest deviation %.1e" % worstG)

# ----------------------------------------------- 8. equation for the (2,0) part
z1, z2, w1, w2 = sp.symbols('z1 z2 w1 w2')               # w_j stands for conj(z_j)
random.seed(3)
def cpoly():
    mons = [z1, z2, w1, w2, z1*w1, z2*w2, z1*w2, z2*w1, z1**2, w2**2, z1*z2*w1, z2*w1*w2]
    return sum(sp.Rational(random.randint(-3, 3), 2)*m for m in mons) \
        + sp.I*sum(sp.Rational(random.randint(-3, 3), 2)*m for m in mons)
def cconj(e):
    return sp.conjugate(e).subs({sp.conjugate(z1): w1, sp.conjugate(z2): w2,
                                 sp.conjugate(w1): z1, sp.conjugate(w2): z2})
al = [cpoly(), cpoly()]                                  # theta = al_j dz_j + conj
alb = [cconj(al[0]), cconj(al[1])]
Zs, Ws = (z1, z2), (w1, w2)
F20 = sp.expand(sp.diff(al[1], z1) - sp.diff(al[0], z2))                # (d theta)^{2,0} = F20 dz1 dz2
# (1,1) part: sum_{j,k} (d alb_k/dz_j - d al_j/dw_k) dz_j ^ dw_k = i sum h_{jk} dz_j ^ dw_k
h = sp.Matrix(2, 2, lambda j, k: sp.expand(-sp.I*(sp.diff(alb[k], Zs[j]) - sp.diff(al[j], Ws[k]))))
good = all(sp.expand(sp.diff(F20, Ws[k]) + sp.I*(sp.diff(h[1, k], z1) - sp.diff(h[0, k], z2))) == 0 for k in range(2))
herm = all(sp.expand(h[j, k] - cconj(h[k, j])) == 0 for j in range(2) for k in range(2))
report("8 d F20/d zbar_k = -i (d h_{2k}/dz1 - d h_{1k}/dz2), with h Hermitian", good and herm)

# -------------------------------------------------------------- 9. the kernel
r2 = z1*w1 + z2*w2
ker_ok = all(sp.simplify(sp.diff(1/r2, Zs[k], Zs[l]) - 2*Ws[k]*Ws[l]/r2**3) == 0 for k in range(2) for l in range(2))
t = sp.symbols('t', real=True)
xs = sp.symbols('y0 y1 y2 y3', real=True)
phi_test = xs[0]**3*xs[1] + xs[2]**2*xs[3]**2 + xs[0]*xs[2]*xs[3]
lap = sum(sp.diff(phi_test, s, 2) for s in xs)
def d_z(e, a, b):       # d/dz for z = a + i b
    return (sp.diff(e, a) - sp.I*sp.diff(e, b))/2
def d_w(e, a, b):
    return (sp.diff(e, a) + sp.I*sp.diff(e, b))/2
lap2 = 4*(d_z(d_w(phi_test, xs[0], xs[1]), xs[0], xs[1]) + d_z(d_w(phi_test, xs[2], xs[3]), xs[2], xs[3]))
harm = sp.simplify(sp.diff(1/r2, z1, w1) + sp.diff(1/r2, z2, w2)) == 0
report("9 d_k d_l |x|^-2 = 2 zbar_k zbar_l |x|^-6 ; Laplacian = 4 sum d_k d_kbar ; |x|^-2 harmonic off 0",
       ker_ok and sp.expand(lap - lap2) == 0 and harm)

# ----------------------------------------------------------- 10. polar model
L = sp.Matrix(2, 2, lambda j, k: sp.simplify(sp.diff(sp.log(r2), Zs[j], Ws[k])))   # i del dbar log|y|^2 = i sum L_jk dz_j dw_k
rad = sp.Matrix([z1, z2])                 # radial complex direction
tan = sp.Matrix([-w2, w1])                # complex tangent direction of the sphere
def herm_val(M, a):                       # sum_{jk} M_jk a_j conj(a_k)
    ac = a.applyfunc(cconj)
    return sp.simplify(sum(M[j, k]*a[j]*ac[k] for j in range(2) for k in range(2)))
report("10 i del dbar log|y|^2 vanishes on the radial complex line and equals |a|^2/|y|^2 on the tangent line",
       herm_val(L, rad) == 0 and sp.simplify(herm_val(L, tan) - 1) == 0,
       "value on (-conj y2, conj y1), which has length |y|: %s" % herm_val(L, tan))

# inverted structure: J_pol(x) v = d(iota)^{-1} ( i * d(iota)(v) ), iota(x) = x^{-1}
def qinv(p):
    n = sum(c*c for c in p)
    return tuple(c/n for c in qconj(p))
xq = sp.symbols('q0 q1 q2 q3', real=True)
vq = sp.symbols('p0 p1 p2 p3', real=True)
xi = qinv(xq)
dio = lambda vec: tuple(-c for c in qmul(qmul(xi, vec), xi))          # d iota_x (v) = -x^{-1} v x^{-1}
dio_inv = lambda wv: tuple(-c for c in qmul(qmul(xq, wv), xq))         # inverse: w -> -x w x
Jpol = dio_inv(qmul(E[0], dio(vq)))
target = qmul(qmul(qmul(xq, E[0]), xi), vq)                            # (x i x^{-1}) v
report("10b the inverted structure is left multiplication by x i x^{-1}",
       all(sp.simplify(a_ - b_) == 0 for a_, b_ in zip(Jpol, target)))

# ---------------------------------------- 11. hypercomplex form of a one-form
wv = sp.symbols('c0 c1 c2 c3', real=True)
def Aval(vec):
    return sum(A[m]*vec[m] for m in range(4))
aq2 = tuple(A)                                           # a = A0 + A1 i + A2 j + A3 k
calA = [Aval(wv)] + [Aval(qmul(e, wv)) for e in E]
report("11a calA(v) = A(v) + sum_a A(e_a v) e_a = a conj(v)",
       all(sp.expand(p_ - q_) == 0 for p_, q_ in zip(calA, qmul(aq2, qconj(wv)))))
cq = [qmul(aq2, qconj(b_)) for b_ in BASIS]              # calA = sum_nu cq[nu] dx_nu
Wc = [sp.Matrix(4, 4, lambda m, n, comp=comp: sp.diff(cq[n][comp], X[m]) - sp.diff(cq[m][comp], X[n])) for comp in range(4)]
def sdpart(M):
    return [(M[0, 1] + M[2, 3])/2, (M[0, 2] + M[3, 1])/2, (M[0, 3] + M[1, 2])/2]
report("11b Re d(calA) = dA", (Wc[0] - Fd).applyfunc(sp.expand) == sp.zeros(4, 4))
coef = (-div/2, -fA[0], -fA[1], -fA[2])                  # the quaternion -(div A/2 + f)
Cb = [tuple(sp.expand(sdpart(Wc[comp])[b_]) for comp in range(4)) for b_ in range(3)]
report("11c self-dual part of d(calA) = -(div A / 2 + f) Omega",
       all(all(sp.expand(p_ - q_) == 0 for p_, q_ in zip(Cb[b_], qmul(coef, E[b_]))) for b_ in range(3)))
hpot = [rpoly() for _ in range(4)]                       # Psi = h0 + h1 i + h2 j + h3 k
def qdiff(q_, m):
    return tuple(sp.diff(c_, X[m]) for c_ in q_)
DRpsi = [sp.expand(c_) for c_ in map(sum, zip(qdiff(tuple(hpot), 0), *[qmul(qdiff(tuple(hpot), l + 1), E[l]) for l in range(3)]))]
Apot = [sp.diff(hpot[0], X[m]) for m in range(4)]
for j_ in range(3):
    gj = [sp.diff(hpot[j_ + 1], s_) for s_ in X]
    for m in range(4):
        vec = qmul(E[j_], BASIS[m])                      # (I_j dh)(e_m) = -dh(e_j e_m)
        Apot[m] += -sum(gj[n]*vec[n] for n in range(4))
report("11d the components of dh0 + sum_j I_j dh_j are those of the quaternion D_R Psi",
       all(sp.expand(Apot[m] - DRpsi[m]) == 0 for m in range(4)))
Fp = sp.Matrix(4, 4, lambda m, n: sp.diff(Apot[n], X[m]) - sp.diff(Apot[m], X[n]))
lapl = [sum(sp.diff(h_, s_, 2) for s_ in X) for h_ in hpot]
report("11e for a = D_R Psi: div A = Laplacian(Re Psi) and f = Laplacian(Im Psi)/2",
       sp.expand(sum(sp.diff(Apot[m], X[m]) for m in range(4)) - lapl[0]) == 0
       and all(sp.expand(sdpart(Fp)[b_] - lapl[b_ + 1]/2) == 0 for b_ in range(3)))

print("ALL CHECKS PASS" if ok else "SOME CHECKS FAILED")
