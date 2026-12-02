#!/usr/bin/env python3
"""Checks for the draft manuscript of sub-investigation 12 (SP4-HCX, rounds R01 and R02).

What this script does.  It verifies algebraic identities that the manuscript
"Quaternionic lines, hypercomplex forms and the class of a puncture" uses in
its proofs, and it evaluates a few degrees on explicit examples.  It does not
test any theorem about a homotopy four-sphere: every check lives on flat
quaternionic space.  Symbolic checks are exact (sympy); checks marked
"numeric" use random samples with a fixed seed and report the largest
deviation found.

Run:  PYTHONDONTWRITEBYTECODE=1 python3 -B check_quaternionic_lines.py

Conventions.  x = x0 + x1 i + x2 j + x3 k,  <p,q> = Re(p conj(q)).
J_u v = u v for a unit imaginary u.  omega_u(v,w) = <u v, w> (self-dual),
omegabar_u(v,w) = <v u, w> (anti-self-dual).  A two-form is written
F(v,w) = <f v + v g, w> with f, g imaginary.
"""
import itertools
import random
import sys

import numpy as np
import sympy as sp

RESULTS = []


def report(tag, ok, detail=""):
    RESULTS.append(bool(ok))
    print(f"[{'PASS' if ok else 'FAIL'}] {tag}" + (f"  ({detail})" if detail else ""))


# ----------------------------------------------------------------------------
# quaternion helpers (tuples of four entries; entries may be sympy or floats)
# ----------------------------------------------------------------------------
def qmul(p, q):
    a0, a1, a2, a3 = p
    b0, b1, b2, b3 = q
    return (a0*b0 - a1*b1 - a2*b2 - a3*b3,
            a0*b1 + a1*b0 + a2*b3 - a3*b2,
            a0*b2 - a1*b3 + a2*b0 + a3*b1,
            a0*b3 + a1*b2 - a2*b1 + a3*b0)


def qconj(p):
    return (p[0], -p[1], -p[2], -p[3])


def qadd(*ps):
    return tuple(sum(c) for c in zip(*ps))


def qscale(s, p):
    return tuple(s*c for c in p)


def qdot(p, q):
    return sum(a*b for a, b in zip(p, q))


def qnorm2(p):
    return qdot(p, p)


ONE = (1, 0, 0, 0)
E = [(0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)]
BASIS = [ONE] + E


def expand_q(p):
    return tuple(sp.expand(c) for c in p)


def is_zero_q(p):
    return all(sp.simplify(c) == 0 for c in p)


# real 4x4 matrices of left and right multiplication
def Lmat(a):
    return np.array([qmul(a, b) for b in BASIS], dtype=float).T


def Rmat(a):
    return np.array([qmul(b, a) for b in BASIS], dtype=float).T


rng = np.random.default_rng(20261201)
random.seed(20261201)


def rand_unit_im():
    v = rng.normal(size=3)
    v /= np.linalg.norm(v)
    return (0.0, v[0], v[1], v[2])


def rand_im():
    v = rng.normal(size=3)
    return (0.0, v[0], v[1], v[2])


def rand_q():
    return tuple(rng.normal(size=4))


def hodge_star(M):
    """Hodge star of a two-form given by its antisymmetric 4x4 matrix."""
    S = np.zeros((4, 4))
    for m, n, k, l in itertools.permutations(range(4)):
        sign = np.linalg.det(np.eye(4)[[m, n, k, l]])
        S[k, l] += 0.5 * sign * M[m, n]
    return S


# ----------------------------------------------------------------------------
# 1. the two quaternion algebras inside End(R^4)
# ----------------------------------------------------------------------------
dev = 0.0
for _ in range(20):
    a, b = rand_q(), rand_q()
    dev = max(dev, np.abs(Lmat(a) @ Rmat(b) - Rmat(b) @ Lmat(a)).max())
report("1a left and right multiplications commute (numeric)", dev < 1e-12, f"largest deviation {dev:.1e}")

span = np.array([(Lmat(a) @ Rmat(b)).ravel() for a in BASIS for b in BASIS])
report("1b the products L_a R_b span End(R^4) (rank 16)", np.linalg.matrix_rank(span) == 16)

ok = True
for l in range(3):
    Lm, Rm = Lmat(E[l]), Rmat(E[l])
    # two-forms omega(v,w) = <e v, w> and <v e, w>: matrices W[m,n] = omega(e_m, e_n)
    Wl = np.array([[qdot(qmul(E[l], BASIS[m]), BASIS[n]) for n in range(4)] for m in range(4)], dtype=float)
    Wr = np.array([[qdot(qmul(BASIS[m], E[l]), BASIS[n]) for n in range(4)] for m in range(4)], dtype=float)
    ok &= np.allclose(Lm.T, -Lm) and np.allclose(Rm.T, -Rm)
    ok &= np.allclose(hodge_star(Wl), Wl) and np.allclose(hodge_star(Wr), -Wr)
report("1c omega_u is self-dual and omegabar_u anti-self-dual; both skew", ok)

# ----------------------------------------------------------------------------
# 2. quotients of vectors and the hypercomplex form of a covector
# ----------------------------------------------------------------------------
a = sp.symbols('a0:4', real=True)
v = sp.symbols('v0:4', real=True)
h = sp.symbols('h0:4', real=True)


def A_of(w):          # the covector A(w) = <a, w>
    return qdot(a, w)


calA = qadd(qscale(A_of(v), ONE), *[qscale(A_of(qmul(E[l], v)), E[l]) for l in range(3)])
report("2a A(v) + sum_l A(e_l v) e_l = a conj(v)", is_zero_q(qadd(calA, qscale(-1, qmul(a, qconj(v))))))
report("2b (a conj(v)) v = |v|^2 a   (left quotient of A^sharp by v)",
       is_zero_q(qadd(qmul(qmul(a, qconj(v)), v), qscale(-qnorm2(v), a))))
calA_hv = qmul(a, qconj(qmul(h, v)))
report("2c calA(h v) = calA(v) conj(h)", is_zero_q(qadd(calA_hv, qscale(-1, qmul(qmul(a, qconj(v)), qconj(h))))))
report("2d |calA(v)|^2 = |A|^2 |v|^2", sp.expand(qnorm2(qmul(a, qconj(v))) - qnorm2(a)*qnorm2(v)) == 0)
calAr = qadd(qscale(A_of(v), ONE), *[qscale(A_of(qmul(v, E[l])), E[l]) for l in range(3)])
report("2e right version: A(v) + sum_l A(v e_l) e_l = conj(v) a, and v (conj(v) a) = |v|^2 a",
       is_zero_q(qadd(calAr, qscale(-1, qmul(qconj(v), a))))
       and is_zero_q(qadd(qmul(v, qmul(qconj(v), a)), qscale(-qnorm2(v), a))))

# 2f: sum_l A(e_l v) omega_l = 2 (v^flat wedge A)^+
x, y = sp.symbols('x0:4', real=True), sp.symbols('y0:4', real=True)


def omega(l, p, q):
    return qdot(qmul(E[l], p), q)


def omegabar(l, p, q):
    return qdot(qmul(p, E[l]), q)


lhs = sum(A_of(qmul(E[l], v)) * omega(l, x, y) for l in range(3))
wedge = qdot(v, x)*A_of(y) - qdot(v, y)*A_of(x)
# self-dual projection of a two-form eta: (1/2) sum_l <eta, omega_l> omega_l with <.,.> the sum over m<n
def comp(form, m, n):
    return form.subs({**{x[i]: int(i == m) for i in range(4)}, **{y[i]: int(i == n) for i in range(4)}})


sd = 0
for l in range(3):
    pair = sum(comp(wedge, m, n) * comp(omega(l, x, y), m, n) for m, n in itertools.combinations(range(4), 2))
    sd += sp.Rational(1, 2) * pair * omega(l, x, y)
report("2f sum_l A(e_l v) omega_l = 2 (v^flat wedge A)^+", sp.expand(lhs - 2*sd) == 0)

# ----------------------------------------------------------------------------
# 3. the two derivatives of a one-form
# ----------------------------------------------------------------------------
X = sp.symbols('X0:4', real=True)


def rpoly(deg=3):
    mons = [1] + list(X) + [X[i]*X[j] for i in range(4) for j in range(i, 4)]
    if deg >= 3:
        mons += [X[0]*X[1]*X[2], X[1]*X[3]**2, X[0]**3, X[2]**2*X[3], X[0]*X[3]*X[2]]
    return sum(sp.Rational(random.randint(-3, 3), 2) * m for m in mons)


def dq(q, m):
    return tuple(sp.diff(c, X[m]) for c in q)


def D_L(q):      # d_0 q + sum e_l d_l q
    return expand_q(qadd(dq(q, 0), *[qmul(E[l], dq(q, l+1)) for l in range(3)]))


def D_R(q):      # d_0 q + sum (d_l q) e_l
    return expand_q(qadd(dq(q, 0), *[qmul(dq(q, l+1), E[l]) for l in range(3)]))


def Dbar_L(q):   # d_0 q - sum e_l d_l q
    return expand_q(qadd(dq(q, 0), *[qscale(-1, qmul(E[l], dq(q, l+1))) for l in range(3)]))


Acomp = tuple(rpoly() for _ in range(4))             # A = sum A_m dx_m
abar = qconj(Acomp)
dA = sp.Matrix(4, 4, lambda m, n: sp.diff(Acomp[n], X[m]) - sp.diff(Acomp[m], X[n]))
Wl = [sp.Matrix(4, 4, lambda m, n, l=l: qdot(qmul(E[l], BASIS[m]), BASIS[n])) for l in range(3)]
Wr = [sp.Matrix(4, 4, lambda m, n, l=l: qdot(qmul(BASIS[m], E[l]), BASIS[n])) for l in range(3)]


def half_pair(M, W):
    return sp.Rational(1, 2) * sum(M[m, n]*W[m, n] for m, n in itertools.combinations(range(4), 2))


f_half = (0,) + tuple(sp.expand(half_pair(dA, Wl[l])) for l in range(3))
g_half = (0,) + tuple(sp.expand(half_pair(dA, Wr[l])) for l in range(3))
recon = sum((f_half[l+1]*Wl[l] + g_half[l+1]*Wr[l] for l in range(3)), sp.zeros(4, 4))
report("3a dA(v,w) = <f v + v g, w> with f, g the two halves", sp.simplify(recon - dA) == sp.zeros(4, 4))
divA = sum(sp.diff(Acomp[m], X[m]) for m in range(4))
report("3b D_L conj(a) = div A - 2 f", is_zero_q(qadd(D_L(abar), qscale(-1, (divA, 0, 0, 0)), qscale(2, f_half))))
report("3c D_R conj(a) = div A - 2 g", is_zero_q(qadd(D_R(abar), qscale(-1, (divA, 0, 0, 0)), qscale(2, g_half))))

# ----------------------------------------------------------------------------
# 4. planes, the plane form of a two-form, intersection signs
# ----------------------------------------------------------------------------
dev_dim, dev_form, dev_inv, bad_sign = 0, 0.0, 0.0, 0
for _ in range(200):
    u, w = rand_unit_im(), rand_unit_im()
    T = Lmat(u) @ Rmat(w)                      # v -> u v w, an involution; the plane is its (-1)-eigenspace
    evals, evecs = np.linalg.eigh((T + T.T)/2)
    plane = evecs[:, evals < 0]
    dev_dim = max(dev_dim, abs(plane.shape[1] - 2))
    v0 = tuple(plane @ rng.normal(size=2))
    uv = qmul(u, v0)
    dev_inv = max(dev_inv, np.abs(np.array(qmul(u, v0)) - np.array(qmul(v0, w))).max())
    f, g = rand_im(), rand_im()
    Fval = qdot(qadd(qmul(f, v0), qmul(v0, g)), uv)
    dev_form = max(dev_form, abs(Fval - qnorm2(v0)*(qdot(f, u) + qdot(g, w))))
    # a second plane and the sign of the intersection
    u2, w2 = rand_unit_im(), rand_unit_im()
    T2 = Lmat(u2) @ Rmat(w2)
    ev2, ec2 = np.linalg.eigh((T2 + T2.T)/2)
    v2 = tuple(ec2[:, ev2 < 0] @ rng.normal(size=2))
    det = np.linalg.det(np.array([v0, uv, v2, qmul(u2, v2)]))
    pred = qdot(u, u2) - qdot(w, w2)
    if abs(pred) > 1e-6 and np.sign(det) != np.sign(pred):
        bad_sign += 1
report("4a {v : u v = v w} is an oriented plane, stable under J_u (numeric)", dev_dim == 0 and dev_inv < 1e-10,
       f"largest deviation {dev_inv:.1e}")
report("4b F(v, u v) = |v|^2 (<f,u> + <g,w>) on that plane (numeric)", dev_form < 1e-10, f"largest deviation {dev_form:.1e}")
report("4c intersection sign of two planes = sign(<u,u'> - <w,w'>) (numeric, 200 pairs)", bad_sign == 0)

dev = 0.0
for _ in range(100):
    v1 = np.array(rand_q()); v1 /= np.linalg.norm(v1)
    v2 = np.array(rand_q()); v2 -= v2.dot(v1)*v1; v2 /= np.linalg.norm(v2)
    u = qmul(tuple(v2), qconj(tuple(v1)))      # u v1 = v2
    w = qmul(qconj(tuple(v1)), tuple(v2))      # v1 w = v2
    dev = max(dev, abs(u[0]), abs(w[0]), abs(qnorm2(u) - 1), abs(qnorm2(w) - 1),
              np.abs(np.array(qmul(u, tuple(v2))) - np.array(qmul(tuple(v2), w))).max())
report("4d an oriented orthonormal pair (v1,v2) gives u = v2 conj(v1), w = conj(v1) v2 (numeric)", dev < 1e-12,
       f"largest deviation {dev:.1e}")

dev = 0.0
for _ in range(100):
    f, g = rand_im(), rand_im()
    nf, ng = np.sqrt(qnorm2(f)), np.sqrt(qnorm2(g))
    u, w = qscale(1/nf, f), qscale(1/ng, g)
    wm = qscale(-1, w)

    def planevec(uu, ww):
        T = Lmat(uu) @ Rmat(ww)
        ev, ec = np.linalg.eigh((T + T.T)/2)
        return tuple(ec[:, ev < 0][:, 0])
    p1, p2 = planevec(u, w), planevec(u, wm)
    F = lambda s, t: qdot(qadd(qmul(f, s), qmul(s, g)), t)
    dev = max(dev, abs(F(p1, qmul(u, p1)) - (nf + ng)), abs(F(p2, qmul(u, p2)) - (nf - ng)),
              abs(F(p1, p2)), abs(F(p1, qmul(u, p2))), abs(qdot(p1, p2)), abs(qdot(p1, qmul(u, p2))))
report("4e normal form: F = (|f|+|g|) on the plane (f/|f|, g/|g|), (|f|-|g|) on its orthogonal plane, no cross terms (numeric)",
       dev < 1e-10, f"largest deviation {dev:.1e}")

# ----------------------------------------------------------------------------
# 5. closed self-dual forms: Fueter equation and Joyce's equation
# ----------------------------------------------------------------------------
fpoly = (0, rpoly(), rpoly(), rpoly())
M = sum((fpoly[l+1]*Wl[l] for l in range(3)), sp.zeros(4, 4))
d3 = {}
for m, n, k in itertools.combinations(range(4), 3):
    d3[(m, n, k)] = sp.expand(sp.diff(M[n, k], X[m]) - sp.diff(M[m, k], X[n]) + sp.diff(M[m, n], X[k]))
DRf = D_R(fpoly)
ok = (sp.expand(d3[(1, 2, 3)] + DRf[0]) == 0 and sp.expand(d3[(0, 2, 3)] - DRf[1]) == 0
      and sp.expand(d3[(0, 1, 3)] + DRf[2]) == 0 and sp.expand(d3[(0, 1, 2)] - DRf[3]) == 0)
report("5a d(sum f_l omega_l) = 0 exactly when D_R f = 0 (componentwise identity)", ok)
report("5b for imaginary f:  conj(D_R f) = -Dbar_L f", is_zero_q(qadd(qconj(DRf), Dbar_L(fpoly))))
# Joyce's equation for an imaginary f: sum_l (df_l) o I_l = 0, with I_l = left multiplication by e_l
joyce = [sp.expand(sum(sum(sp.diff(fpoly[l+1], X[m]) * qmul(E[l], BASIS[n])[m] for m in range(4)) for l in range(3)))
         for n in range(4)]
report("5c the covector sum_l (df_l) o I_l equals minus the components of D_R f: Joyce's equation for an imaginary function is closedness",
       all(sp.expand(joyce[n] + DRf[n]) == 0 for n in range(4)))

# ----------------------------------------------------------------------------
# 6. the spinor identity
# ----------------------------------------------------------------------------
psi = tuple(rpoly(2) for _ in range(4))
n2 = qnorm2(psi)
I_ = E[0]
lhs = Dbar_L(qmul(qmul(psi, I_), qconj(psi)))
# b_m = -<d_m psi, psi i>/|psi|^2 ;  D_b psi = Dbar_L psi + conj(b) psi i
bnum = tuple(-qdot(dq(psi, m), qmul(psi, I_)) for m in range(4))      # |psi|^2 b
Db_num = qadd(qscale(n2, Dbar_L(psi)), qmul(qmul(qconj(bnum), psi), I_))  # |psi|^2 D_b psi
rhs = qscale(2, qmul(qmul(Db_num, I_), qconj(psi)))
report("6a Dbar_L(psi i conj(psi)) = 2 (D_{b_psi} psi) i conj(psi)   (exact, polynomial psi of degree two)",
       is_zero_q(qadd(qscale(n2, lhs), qscale(-1, rhs))))
# general unit u: Dbar_L(psi u conj(psi)) = 2 (Dbar_L psi) u conj(psi) + 2 sum_m conj(e_m) <d_m psi, psi u>
u_ = E[1]
lhs = Dbar_L(qmul(qmul(psi, u_), qconj(psi)))
corr = qadd(*[qscale(qdot(dq(psi, m), qmul(psi, u_)), qconj(BASIS[m])) for m in range(4)])
rhs = qadd(qscale(2, qmul(qmul(Dbar_L(psi), u_), qconj(psi))), qscale(2, corr))
report("6b Dbar_L(psi u conj(psi)) = 2 (Dbar_L psi) u conj(psi) + 2 sum_m conj(e_m) <d_m psi, psi u>", is_zero_q(qadd(lhs, qscale(-1, rhs))))

# the pole triple of flat space: psi = x |x|^-3, forms psi w conj(psi) = |x|^-6 x w conj(x)
r2 = sum(c**2 for c in X)
xq = tuple(X)
ok = True
for l in range(3):
    fpole = tuple(sp.simplify(c / r2**3) for c in qmul(qmul(xq, E[l]), qconj(xq)))
    ok &= all(sp.simplify(c) == 0 for c in qadd(dq(fpole, 0), *[qmul(dq(fpole, m+1), E[m]) for m in range(3)]))
report("6c |x|^-6 x w conj(x) is closed and self-dual for w = i, j, k (the pole triple of the flat model)", ok)
green = tuple(sp.simplify(c / r2**2) for c in xq)
ok = all(sp.simplify(c) == 0 for c in qadd(dq(green, 0), *[qscale(-1, qmul(E[m], dq(green, m+1))) for m in range(3)]))
report("6d Dbar_L (x |x|^-4) = 0: the Green spinor is |psi|^(1/2) psi for psi = x |x|^-3", ok)
quad = qmul(qmul(xq, E[0]), qconj(xq))
val = qadd(dq(quad, 0), *[qmul(dq(quad, m+1), E[m]) for m in range(3)])
report("6e D_R(x i conj(x)) = 6 x i: the square of a spinor with a transverse zero is not closed",
       is_zero_q(qadd(val, qscale(-6, qmul(xq, E[0])))))

# ----------------------------------------------------------------------------
# 7. the chart at infinity and degrees
# ----------------------------------------------------------------------------
dev = 0.0
for _ in range(100):
    yq = rand_q(); eta = rand_q()
    xinv = qscale(1/qnorm2(yq), qconj(yq))            # y^-1; here x = y^-1 so x^-1 = y
    xq_ = xinv                                         # the point x
    xin = yq                                           # x^-1
    vv = qscale(-1, qmul(qmul(xq_, eta), xq_))         # v with -x^-1 v x^-1 = eta
    pushed = qscale(-1, qmul(qmul(xin, qmul(E[0], vv)), xin))
    target = qmul(qmul(qmul(yq, E[0]), xq_), eta)      # (y i y^-1) eta
    dev = max(dev, np.abs(np.array(pushed) - np.array(target)).max())
report("7a in the chart y = x^-1 the constant structure J_i becomes J_{y i y^-1} (numeric)", dev < 1e-9,
       f"largest deviation {dev:.1e}")


def degree_S3(fn, n=28):
    """Degree of a map S^3 -> S^3 by integrating the pulled-back volume form (midpoint rule)."""
    th = (np.arange(n) + 0.5) * (np.pi/2) / n
    p1 = (np.arange(2*n) + 0.5) * (2*np.pi) / (2*n)
    p2 = (np.arange(2*n) + 0.5) * (2*np.pi) / (2*n)
    hstep = 1e-5
    total = 0.0

    def pt(t, a, b):
        return np.array([np.cos(t)*np.cos(a), np.cos(t)*np.sin(a), np.sin(t)*np.cos(b), np.sin(t)*np.sin(b)])
    for t in th:
        for a_ in p1:
            for b_ in p2:
                q0 = fn(pt(t, a_, b_))
                dt = (fn(pt(t+hstep, a_, b_)) - fn(pt(t-hstep, a_, b_)))/(2*hstep)
                da = (fn(pt(t, a_+hstep, b_)) - fn(pt(t, a_-hstep, b_)))/(2*hstep)
                db = (fn(pt(t, a_, b_+hstep)) - fn(pt(t, a_, b_-hstep)))/(2*hstep)
                total += np.linalg.det(np.array([q0, dt, da, db]))
    cell = (np.pi/2/n) * (2*np.pi/(2*n))**2
    # orientation of the coordinates (t, a, b) on S^3 relative to the boundary orientation of the ball
    q0 = pt(0.3, 0.4, 0.5)
    e = 1e-6
    orient = np.sign(np.linalg.det(np.array([q0, (pt(0.3+e, 0.4, 0.5)-q0)/e, (pt(0.3, 0.4+e, 0.5)-q0)/e,
                                             (pt(0.3, 0.4, 0.5+e)-q0)/e])))
    return orient * total * cell / (2*np.pi**2)


def unit(q):
    q = np.array(q, dtype=float)
    return q/np.linalg.norm(q)


c0 = unit(rand_q())
tests = [
    ("x -> x  (the pole: the lift of y i y^-1)", lambda p: unit(p), 1),
    ("x -> conj(x)", lambda p: unit(qconj(tuple(p))), -1),
    ("x -> x^2", lambda p: unit(qmul(tuple(p), tuple(p))), 2),
    ("x -> x c  (the lift of x w x^-1 with c i c^-1 = w)", lambda p: unit(qmul(tuple(p), tuple(c0))), 1),
    ("x -> x + 0.4 j conj(x) k  (a perturbation of the first)",
     lambda p: unit(qadd(tuple(p), qscale(0.4, qmul(qmul(E[1], qconj(tuple(p))), E[2])))), 1),
    ("x -> 1 + 0.5 x  (a structure that extends over the point)", lambda p: unit(qadd(ONE, qscale(0.5, tuple(p)))), 0),
]
for name, fn, expected in tests:
    d = degree_S3(fn)
    report(f"7b degree of {name} = {expected} (numeric quadrature)", abs(d - expected) < 2e-2, f"computed {d:+.4f}")

# sum formula on the round sphere, three examples: classes at 0 and at infinity
# a unit spinor psi_x in the chart x becomes (conj(x)/|x|) psi_x in the chart y = x^-1
examples = [("psi = 1", lambda p: np.array(ONE, dtype=float), 0),
            ("psi = x/|x|", lambda p: unit(p), 1),
            ("psi = x^2/|x|^2", lambda p: unit(qmul(tuple(p), tuple(p))), 2)]
ok, det_txt = True, []
for name, fn, at_zero in examples:
    def at_inf(yv, fn=fn):
        xv = np.array(qconj(tuple(yv)))/np.dot(yv, yv)          # x = y^-1
        left = unit(qconj(tuple(xv)))                           # conj(x)/|x|
        return unit(qmul(tuple(left), tuple(fn(xv))))
    d_inf = degree_S3(at_inf, n=20)
    det_txt.append(f"{name}: {at_zero} + {d_inf:+.3f}")
    ok &= abs(at_zero + d_inf - 1) < 3e-2
report("7c classes at 0 and at infinity add up to 1 on the round sphere (three examples, numeric)", ok, "; ".join(det_txt))

# the planes of the polar model through the puncture: tangent planes {v : a v = v w0} for two values a, b
bad = 0
for _ in range(100):
    w0, a_, b_ = rand_unit_im(), rand_unit_im(), rand_unit_im()
    def pl(uu):
        T = Lmat(uu) @ Rmat(w0)
        ev, ec = np.linalg.eigh((T + T.T)/2)
        v0 = tuple(ec[:, ev < 0][:, 0])
        return [v0, qmul(uu, v0)]
    det = np.linalg.det(np.array(pl(a_) + pl(b_)))
    if not det < 0:
        bad += 1
report("7d two fibres of x -> x w0 x^-1 are planes meeting only at 0, with intersection sign -1 (numeric)", bad == 0)

# ----------------------------------------------------------------------------
# 8. the twice-punctured flat model and the Maurer-Cartan coframe
# ----------------------------------------------------------------------------
xq = tuple(X)
r2 = sum(c**2 for c in X)
xinv = tuple(c / r2 for c in qconj(xq))
V_, W_ = sp.symbols('V0:4', real=True), sp.symbols('W0:4', real=True)


def theta(vec):               # theta = dx x^-1 evaluated on a constant vector
    return qmul(vec, xinv)


def wedge2(alpha, beta):      # (alpha ^ beta)(V,W) for quaternion valued one-forms
    return qadd(qmul(alpha(V_), beta(W_)), qscale(-1, qmul(alpha(W_), beta(V_))))


dx = lambda vec: vec
dxb = lambda vec: qconj(vec)
th = theta
thb = lambda vec: qconj(theta(vec))


def simp_q(p):
    return tuple(sp.simplify(c) for c in p)


report("8a dx ^ conj(dx) = |x|^2 theta ^ conj(theta)",
       all(c == 0 for c in simp_q(qadd(wedge2(dx, dxb), qscale(-r2, wedge2(th, thb))))))
lhs = qmul(qmul(xq, wedge2(dxb, dx)), qconj(xq))
report("8b x (conj(dx) ^ dx) conj(x) = |x|^4 conj(theta) ^ theta",
       all(c == 0 for c in simp_q(qadd(lhs, qscale(-r2**2, wedge2(thb, th))))))
Om = qscale(sp.Rational(-1, 2), wedge2(dx, dxb))
target = qadd(*[qscale(qdot(qmul(E[l], V_), W_), E[l]) for l in range(3)])
report("8c -(1/2) dx ^ conj(dx) = omega_i i + omega_j j + omega_k k", all(c == 0 for c in simp_q(qadd(Om, qscale(-1, target)))))
# d theta = theta ^ theta  (theta = dx x^-1): compute d of the one-form theta on constant fields V, W
dtheta = qadd(*[qscale(V_[m], dq(theta(W_), m)) for m in range(4)], *[qscale(-W_[m], dq(theta(V_), m)) for m in range(4)])
report("8d d(theta) = theta ^ theta  (Maurer-Cartan equation)",
       all(c == 0 for c in simp_q(qadd(dtheta, qscale(-1, wedge2(th, th))))))
# the anti-self-dual pole triple at 0:  Omega_0 = (1/2)|x|^-2 conj(theta)^theta ; closed, anti-self-dual, pull-back of Omega by inversion up to sign
Om0 = qscale(sp.Rational(1, 2) / r2, wedge2(thb, th))


def form_matrix(component):
    return sp.Matrix(4, 4, lambda m, n: sp.simplify(component.subs({**{V_[i]: int(i == m) for i in range(4)},
                                                                    **{W_[i]: int(i == n) for i in range(4)}})))


ok_closed, ok_asd = True, True
for l in range(1, 4):
    Mx = form_matrix(Om0[l])
    for m, n, k in itertools.combinations(range(4), 3):
        ok_closed &= sp.simplify(sp.diff(Mx[n, k], X[m]) - sp.diff(Mx[m, k], X[n]) + sp.diff(Mx[m, n], X[k])) == 0
    # anti-self-dual: orthogonal to the three self-dual forms
    ok_asd &= all(sp.simplify(sum(Mx[m, n]*Wl[j][m, n] for m, n in itertools.combinations(range(4), 2))) == 0 for j in range(3))
report("8e (1/2)|x|^-2 conj(theta) ^ theta has real part 0, closed and anti-self-dual components",
       sp.simplify(Om0[0]) == 0 and ok_closed and ok_asd)
# inversion iota(x) = x/|x|^2 : d iota(v) = (|x|^2 v - 2<x,v> x)/|x|^4 ; iota^* Omega = c Omega_0
dio = lambda vec: tuple((r2*vec[i] - 2*qdot(xq, vec)*xq[i]) / r2**2 for i in range(4))
pull = qscale(sp.Rational(-1, 2), qadd(qmul(dio(V_), qconj(dio(W_))), qscale(-1, qmul(dio(W_), qconj(dio(V_))))))
ok_p = all(c == 0 for c in simp_q(qadd(pull, Om0))) or all(c == 0 for c in simp_q(qadd(pull, qscale(-1, Om0))))
sign = "+" if all(c == 0 for c in simp_q(qadd(pull, qscale(-1, Om0)))) else "-"
report("8f pull-back of the flat triple by the inversion x -> x/|x|^2 equals " + sign + " that form", ok_p)

# ----------------------------------------------------------------------------
# 9. the kernel-line map of a degenerating triple (linear algebra)
# ----------------------------------------------------------------------------
bad = 0
for trial in range(200):
    w = np.array([1.0, 0.0, 0.0])
    E0 = rng.normal(size=(3, 3)); E0[:, 0] = 0.0                  # corank one, kernel w
    Em = [rng.normal(size=(3, 3)) for _ in range(4)]
    if trial % 4 == 0:                                            # force a non-transverse zero
        Em[3][:, 0] = Em[2][:, 0]
    grad = np.array([Em[m] @ w for m in range(4)]).T              # 3 x 4: derivative of x -> E(x) w
    ell = np.linalg.svd(E0.T)[2][-1]                              # cokernel covector
    dD = ell @ grad                                               # proportional to d(det E)
    if np.linalg.norm(dD) < 1e-9:
        continue
    tangent = np.linalg.svd(dD.reshape(1, 4))[2][1:].T            # basis of ker dD (4 x 3)
    # d kappa(v) = - E0^+ (E_v w) mod w ; its rank is the rank of the vectors E_v w, v tangent
    dk = np.linalg.pinv(E0) @ grad @ tangent
    dk[0, :] = 0.0
    r1 = np.linalg.matrix_rank(grad, tol=1e-8)
    r2_ = np.linalg.matrix_rank(dk, tol=1e-8)
    if r1 != 1 + r2_:
        bad += 1
report("9a rank d(omega_w) = 1 + rank d(kappa) at smooth corank-one points (numeric, 200 samples)", bad == 0)

# ----------------------------------------------------------------------------
# 10. developing maps: the triple condition (7.4) of the manuscript of 10 for an immersion
# ----------------------------------------------------------------------------
dev = 0.0
for _ in range(200):
    T = rng.normal(size=(4, 4))
    u, vq = rand_unit_im(), rand_q()
    Tv = tuple(T @ np.array(vq)); Tuv = tuple(T @ np.array(qmul(u, vq)))
    # <u, Omega(Tv, Tuv)> with Omega(a,b) = sum omega_l(a,b) e_l equals <u Tv, Tuv>
    Omv = sum(qdot(qmul(E[l], Tv), Tuv) * u[l+1] for l in range(3))
    dev = max(dev, abs(Omv - qdot(qmul(u, Tv), Tuv)))
report("10a <u, (phi^*Omega)(v, u v)> = <u dphi(v), dphi(u v)> (numeric)", dev < 1e-10, f"largest deviation {dev:.1e}")
ok = True
for _ in range(50):
    b = rand_q(); u, vq = rand_unit_im(), rand_q()
    T = Rmat(b)                                                    # an H_+ linear map: right multiplication
    ok &= qdot(qmul(u, tuple(T @ np.array(vq))), tuple(T @ np.array(qmul(u, vq)))) > 0
aj = E[1]
T = Lmat(aj)
val = qdot(qmul(E[0], tuple(T @ np.array(ONE, dtype=float))), tuple(T @ np.array(qmul(E[0], ONE), dtype=float)))
report("10b the condition holds for right multiplications and fails for the conformal map v -> j v (value %+.0f)" % val,
       ok and val < 0)

# ----------------------------------------------------------------------------
# 11. no minimum principle for the determinant of a matrix of imaginary Cauchy-Fueter columns
#     (a test on examples: it shows that a hoped-for inequality fails; it proves nothing else)
# ----------------------------------------------------------------------------
rows = []
for comp in range(4):
    row = np.zeros(12)
    for m in range(4):
        for l in range(3):
            row[3*m + l] = qmul(E[l], BASIS[m])[comp]
    rows.append(row)
Amat = np.array(rows)                                   # constraint sum_m c_m e_m = 0 on the 12 coefficients
null = np.linalg.svd(Amat)[2][np.linalg.matrix_rank(Amat):]
rng11 = np.random.default_rng(7)
signs_det, signs_log, nsamp = set(), set(), 0
for trial in range(12):
    cols = []
    for a_ in range(3):
        coef = null.T @ rng11.normal(size=null.shape[0]) * rng11.uniform(0.05, 0.6)
        cols.append([sum(sp.Float(coef[3*m + l]) * X[m] for m in range(4)) for l in range(3)])
    Em_ = sp.eye(3) + sp.Matrix(3, 3, lambda i, j: cols[j][i])
    # each column is an imaginary linear function f with D_R f = 0
    for j in range(3):
        fcol = (0, cols[j][0], cols[j][1], cols[j][2])
        assert all(abs(complex(c)) < 1e-9 for c in D_R(fcol))
    Dm = sp.expand(Em_.det())
    lap = sp.expand(sum(sp.diff(Dm, x_, 2) for x_ in X))
    grad2 = sum(sp.diff(Dm, x_)**2 for x_ in X)
    fD, fl, fg = sp.lambdify(X, Dm, 'numpy'), sp.lambdify(X, lap, 'numpy'), sp.lambdify(X, grad2, 'numpy')
    for _ in range(60):
        pt = rng11.normal(size=4) * 0.6
        d_, l_, g_ = fD(*pt), fl(*pt), fg(*pt)
        if d_ > 0.05:
            nsamp += 1
            signs_det.add(int(np.sign(l_)))
            signs_log.add(int(np.sign(l_*d_ - g_)))
report("11a the space of linear imaginary Cauchy-Fueter functions has dimension 8", null.shape[0] == 8)
report("11b Laplacian(det E) takes both signs where det E > 0, for E = 1 + (linear imaginary Fueter columns) (numeric)",
       signs_det == {1, -1}, f"{nsamp} sample points in 12 matrices")
report("11c Laplacian(log det E) takes both signs there as well (numeric)", signs_log == {1, -1})

# ============================================================================
# Round R02 (2 December 2026).  Predictions for groups 12 to 15 were written in
# the round record before these checks were run.
# ============================================================================

# ----------------------------------------------------------------------------
# 12. polynomial closed self-dual forms and q-holomorphic polynomials
#     (the dimensions that the quaternionic algebra of Joyce and Widdows predicts)
# ----------------------------------------------------------------------------
def monomials(k):
    return [sp.Mul(*[X[i] for i in combo]) for combo in itertools.combinations_with_replacement(range(4), k)]


def kernel_dim_DR(k, first_comp):
    """dim of {f homogeneous of degree k, values in span(BASIS[first_comp:]) : D_R f = 0}"""
    unknowns = [(c, m) for c in range(first_comp, 4) for m in monomials(k)]
    if k == 0:
        return len(unknowns)
    target = monomials(k - 1)
    cols = []
    for (c, m) in unknowns:
        val = D_R(tuple(m if i == c else sp.Integer(0) for i in range(4)))
        cols.append([sp.Poly(comp, *X).coeff_monomial(t) for comp in val for t in target])
    return len(unknowns) - sp.Matrix(cols).T.rank()


dims_im = [kernel_dim_DR(k, 1) for k in range(4)]
dims_h = [kernel_dim_DR(k, 0) for k in range(4)]
report("12a closed self-dual forms with homogeneous polynomial coefficients of degree k = 0..3 have dimension (k+1)(k+3)",
       dims_im == [(k+1)*(k+3) for k in range(4)], f"found {dims_im}")
report("12b q-holomorphic homogeneous polynomials (kernel of D_R on quaternion valued functions) have dimension 2(k+1)(k+2)",
       dims_h == [2*(k+1)*(k+2) for k in range(4)], f"found {dims_h}")

a_syms = sp.symbols('a0:15', real=True)


def sym_traceless_sp(s):
    return sp.Matrix([[s[0], s[1], s[2]], [s[1], s[3], s[4]], [s[2], s[4], -s[0] - s[3]]])


def quad_form(mats):
    """f(x) = sum_m A_m (x e_m conj x) as an imaginary quaternion"""
    f = [sp.Integer(0)] * 3
    for m in range(3):
        col = qmul(qmul(tuple(X), E[m]), qconj(tuple(X)))[1:]
        for i in range(3):
            f[i] += sum(mats[m][i, j] * col[j] for j in range(3))
    return (sp.Integer(0),) + tuple(sp.expand(c) for c in f)


fq = quad_form([sym_traceless_sp(a_syms[5*m:5*m+5]) for m in range(3)])
closed_all = all(sp.expand(c) == 0 for c in D_R(fq))
mons2 = monomials(2)
rank15 = sp.Matrix([[sp.Poly(sp.diff(c, s), *X).coeff_monomial(t) for c in fq[1:] for t in mons2] for s in a_syms]).rank()
report("12c f = sum_m A_m (x e_m conj x) is closed for all traceless symmetric A_1, A_2, A_3, and these are all 15 quadratic closed forms",
       closed_all and rank15 == 15, f"rank {rank15}")
skew = sp.Matrix([[0, -1, 0], [1, 0, 0], [0, 0, 0]])
f_skew = quad_form([skew, sp.zeros(3, 3), sp.zeros(3, 3)])
report("12d for an antisymmetric A the form A(x i conj x) is not closed (for A = 1 see 6e)",
       any(sp.expand(c) != 0 for c in D_R(f_skew)))

r2_ = sum(c**2 for c in X)
pole_forms = [tuple(c / r2_**3 for c in qmul(qmul(tuple(X), E[l]), qconj(tuple(X)))) for l in range(3)]
d1 = [tuple(sp.diff(c, X[a]) for c in pole_forms[l]) for l in range(3) for a in range(4)]
d2 = [tuple(sp.diff(c, X[a], X[b]) for c in pole_forms[l]) for l in range(3) for a in range(4) for b in range(a, 4)]
rng12 = np.random.default_rng(12)
pts12 = rng12.normal(size=(40, 4))


def span_rank(forms):
    fn = [sp.lambdify(X, list(f[1:]), 'numpy') for f in forms]
    Mx = np.array([np.concatenate([np.array(g(*p), dtype=float) for p in pts12]) for g in fn])
    sv = np.linalg.svd(Mx, compute_uv=False)
    return int((sv > 1e-8 * sv[0]).sum())


closed_d1 = all(sp.simplify(c) == 0 for f in d1[:4] for c in qadd(dq(f, 0), *[qmul(dq(f, m+1), E[m]) for m in range(3)]))
ranks = (span_rank(d1), span_rank(d2))
report("12e derivatives in the pole of the flat pole forms are closed; those of order 1 and 2 span spaces of dimension 8 and 15",
       closed_d1 and ranks == (8, 15), f"ranks {ranks}")

# ----------------------------------------------------------------------------
# 13. an isolated zero of class one, its zero circle, and the Hopf invariant
# ----------------------------------------------------------------------------
def nq(*cols):
    return tuple(np.asarray(c, dtype=float) for c in cols)


def sphere_point_np(Y):
    r2s = np.sum(Y * Y, axis=-1)
    return nq((r2s - 1)/(r2s + 1), 2*Y[..., 0]/(r2s + 1), 2*Y[..., 1]/(r2s + 1), 2*Y[..., 2]/(r2s + 1))


def hopf_invariant(fvec, nth=24, nph=48, nrad=240):
    """Hopf invariant of fvec/|fvec| : S^3 -> S^2 by the Whitehead integral, in radial gauge on a stereographic chart.
    fvec takes a quaternion (tuple of four arrays) and returns three arrays.  Normalised so that x i conj(x) gives +1."""
    ct, wt = np.polynomial.legendre.leggauss(nth)
    ph = (np.arange(nph) + 0.5) * 2*np.pi/nph
    CT, PH = np.meshgrid(ct, ph, indexing='ij')
    ST = np.sqrt(1 - CT**2)
    e = np.stack([ST*np.cos(PH), ST*np.sin(PH), CT], axis=-1).reshape(-1, 3)
    wdir = np.repeat(wt, nph) * 2*np.pi/nph
    s = (np.arange(nrad) + 0.5) * (np.pi/2)/nrad
    r = np.tan(s)
    dr = (np.pi/2)/nrad/np.cos(s)**2
    P = e[:, None, :] * r[None, :, None]

    def n_at(Y):
        v = np.stack(fvec(sphere_point_np(Y)), axis=-1)
        return v/np.linalg.norm(v, axis=-1, keepdims=True)
    h = 1e-5 * (1 + r)[None, :, None]
    d = []
    for j in range(3):
        ej = np.zeros(3)
        ej[j] = 1.0
        d.append((n_at(P + h*ej) - n_at(P - h*ej))/(2*h))
    n0 = n_at(P)
    B = np.stack([np.einsum('...i,...i', n0, np.cross(d[1], d[2])),
                  np.einsum('...i,...i', n0, np.cross(d[2], d[0])),
                  np.einsum('...i,...i', n0, np.cross(d[0], d[1]))], axis=-1)
    w = (r*dr)[None, :, None] * B
    C = np.cumsum(w, axis=1) - 0.5*w
    integrand = np.einsum('dri,dri->dr', np.cross(C, np.broadcast_to(e[:, None, :], C.shape)), B) * (r*dr)[None, :]
    return float(np.sum(integrand * wdir[:, None])/(16*np.pi**2))


I_Q = nq(0.0, 1.0, 0.0, 0.0)


def hopf_map(x):
    return qmul(qmul(x, I_Q), qconj(x))[1:]


def lin(Amat, v):
    return tuple(sum(Amat[i][j]*v[j] for j in range(3)) for i in range(3))


A1 = [[2.0, 0, 0], [0, -1.0, 0], [0, 0, -1.0]]
cal = [hopf_invariant(hopf_map),
       hopf_invariant(lambda x: qmul(qmul(qconj(x), I_Q), x)[1:]),
       hopf_invariant(lambda x: hopf_map(qmul(x, x))),
       hopf_invariant(lambda x: tuple(c + 0.3*xc for c, xc in zip((1.0, 0.2, 0.1), x[1:])))]
report("13a Whitehead integral: Hopf invariants of x i conj(x), conj(x) i x, x^2 i conj(x)^2 and a map into a half space are +1, -1, +2, 0",
       max(abs(c - t) for c, t in zip(cal, (1, -1, 2, 0))) < 0.02, "values " + ", ".join(f"{c:+.4f}" for c in cal))
H1 = hopf_invariant(lambda x: lin(A1, hopf_map(x)))
report("13b the closed form with half A(x i conj x), A = diag(2,-1,-1), has no zero off the origin and Hopf invariant +1 on spheres",
       abs(H1 - 1) < 0.02, f"value {H1:+.4f}; |f|^2 = 4 n1^2 + n2^2 + n3^2 >= |x|^4")


def lift_example(p):
    """continuous unit spinor lift of A(x i conj x)/|.| : rho(x) (i x), rho the shortest rotation from n0 to n"""
    x = tuple(p)
    psi0 = qmul((0.0, 1.0, 0.0, 0.0), x)
    n0 = qmul(qmul(psi0, (0.0, 1.0, 0.0, 0.0)), qconj(psi0))          # = diag(1,-1,-1)(x i conj x)
    n = np.array([2*n0[1], n0[2], n0[3]])
    n = n/np.linalg.norm(n)
    nquat = (0.0, n[0], n[1], n[2])
    rho = qadd((1.0, 0.0, 0.0, 0.0), qscale(-1.0, qmul(nquat, n0)))
    out = np.array(qmul(rho, psi0), dtype=float)
    return out/np.linalg.norm(out)


dev = 0.0
for _ in range(50):
    p = unit(rand_q())
    psi = tuple(lift_example(p))
    img = np.array(qmul(qmul(psi, (0.0, 1.0, 0.0, 0.0)), qconj(psi)))[1:]
    tgt = np.array(lin(A1, qmul(qmul(tuple(p), (0.0, 1.0, 0.0, 0.0)), qconj(tuple(p)))[1:]))
    dev = max(dev, np.abs(img - tgt/np.linalg.norm(tgt)).max())
deg_lift = degree_S3(lift_example, n=18)
report("13c an explicit continuous unit spinor lift of that form has degree +1 on the unit sphere (second method)",
       dev < 1e-10 and abs(deg_lift - 1) < 0.05, f"lift error {dev:.1e}, degree {deg_lift:+.3f}")

eps13 = 0.04
x0c = np.array([1.0, 0.0, 0.0, 1.0])/np.sqrt(2)              # x0 i conj(x0) = j
dev_zero, min_rank = 0.0, 3
for th in np.linspace(0, 2*np.pi, 25):
    xz = np.sqrt(eps13) * np.array(qmul(tuple(x0c), (np.cos(th), np.sin(th), 0.0, 0.0)))
    fz = np.array(lin(A1, qmul(qmul(tuple(xz), (0.0, 1.0, 0.0, 0.0)), qconj(tuple(xz)))[1:])) + eps13*np.array([0.0, 1.0, 0.0])
    dev_zero = max(dev_zero, np.abs(fz).max())
    Jac = []
    for m in range(4):
        hv = np.zeros(4)
        hv[m] = 1e-6
        fp = np.array(lin(A1, qmul(qmul(tuple(xz+hv), (0.0, 1.0, 0.0, 0.0)), qconj(tuple(xz+hv)))[1:]))
        fm = np.array(lin(A1, qmul(qmul(tuple(xz-hv), (0.0, 1.0, 0.0, 0.0)), qconj(tuple(xz-hv)))[1:]))
        Jac.append((fp - fm)/2e-6)
    min_rank = min(min_rank, np.linalg.matrix_rank(np.array(Jac).T, tol=1e-6))
# c = j.  Every zero of f + eps c lies on that circle: A(x i conj x) = -eps j has the single solution x i conj(x) = eps j
H_eps = hopf_invariant(lambda x: tuple(c + s_ for c, s_ in zip(lin(A1, hopf_map(qscale(0.5, x))), (0.0, eps13, 0.0))))
report("13d A(x i conj x) + eps c vanishes exactly on one Hopf circle, transversally (rank 3), and has Hopf invariant +1 on an enclosing sphere",
       dev_zero < 1e-12 and min_rank == 3 and abs(H_eps - 1) < 0.02, f"value {H_eps:+.4f}")


def certified_zero_free(fvec, lipschitz, n=40):
    th = (np.arange(n) + 0.5) * (np.pi/2)/n
    aa = (np.arange(2*n) + 0.5) * np.pi/n
    T, A_, B_ = np.meshgrid(th, aa, aa, indexing='ij')
    x = nq(np.cos(T)*np.cos(A_), np.cos(T)*np.sin(A_), np.sin(T)*np.cos(B_), np.sin(T)*np.sin(B_))
    v = np.linalg.norm(np.stack(fvec(x), axis=-1), axis=-1)
    radius = 0.5*np.sqrt((np.pi/2/n)**2 + 2*(np.pi/n)**2)
    return v.min() - lipschitz*radius > 0, v.min()


rng13 = np.random.default_rng(13)
vals13, ncert = [], 0
while ncert < 6:
    S_ = rng13.normal(size=(3, 3))
    S_ = (S_ + S_.T)/2
    S_ -= np.trace(S_)/3*np.eye(3)
    a_ = rng13.normal(size=3)
    a_ /= np.linalg.norm(a_)
    pert = rng13.normal(size=(3, 3, 3))
    pert = (pert + pert.transpose(0, 2, 1))/2
    for m in range(3):
        pert[m] -= np.trace(pert[m])/3*np.eye(3)
    mats = np.stack([a_[m]*S_ for m in range(3)]) + 0.05*pert

    def fgen(x, mats=mats):
        cols = [qmul(qmul(x, nq(*E[m])), qconj(x))[1:] for m in range(3)]
        return tuple(sum(mats[m][i][j]*cols[m][j] for m in range(3) for j in range(3)) for i in range(3))
    okz, vmin = certified_zero_free(fgen, 2*sum(np.linalg.norm(mats[m], 2) for m in range(3)))
    if not okz:
        continue
    ncert += 1
    vals13.append(hopf_invariant(fgen))
report("13e six further quadratic closed forms, certified free of zeros on the unit sphere, all have Hopf invariant +1 (observation)",
       all(abs(v - 1) < 0.03 for v in vals13), "values " + ", ".join(f"{v:+.3f}" for v in vals13))

# 13f. a polynomial closed form with a birth: one twisted and one untwisted zero circle
S_BIRTH, GAM = 0.04, 1.0


def f_birth(x):
    hq = hopf_map(x)
    return (hq[0] - S_BIRTH, -0.5*hq[1] + GAM*x[2], -0.5*hq[2] - GAM*x[3])


hq_s = qmul(qmul(tuple(X), E[0]), qconj(tuple(X)))
f_birth_sym = (sp.Integer(0), hq_s[1] - sp.Rational(1, 25), -hq_s[2]/2 + X[2], -hq_s[3]/2 - X[3])
closed_birth = all(sp.expand(c) == 0 for c in D_R(f_birth_sym))


def circle_type(param, n=240):
    """the intrinsic derivative S(nu) = (d_nu f) t on the normal space of a zero circle, and the line of its odd eigenvalue"""
    worst_zero = worst_sym = worst_tr = 0.0
    prev = first = None
    for th in np.linspace(0, 2*np.pi, n + 1):
        xz = param(th)
        worst_zero = max(worst_zero, max(abs(float(c)) for c in f_birth(tuple(xz))))
        t = param(th + 1e-6) - param(th - 1e-6)
        t = t/np.linalg.norm(t)
        Sm = np.zeros((4, 4))
        for m in range(4):
            hv = np.zeros(4)
            hv[m] = 1e-6
            df = (np.array(f_birth(tuple(xz + hv)), dtype=float) - np.array(f_birth(tuple(xz - hv)), dtype=float))/2e-6
            Sm[:, m] = qmul((0.0, df[0], df[1], df[2]), tuple(t))
        Pn = np.eye(4) - np.outer(t, t)
        Sm = Pn @ Sm @ Pn
        worst_sym = max(worst_sym, np.abs(Sm - Sm.T).max())
        worst_tr = max(worst_tr, abs(np.trace(Sm)))
        wv, Vv = np.linalg.eigh((Sm + Sm.T)/2)
        keep = [k for k in range(4) if abs(Vv[:, k] @ t) < 0.5]
        sg = np.sign(wv[keep])
        odd = [k for k in range(3) if sg[k] != np.sign(sg.sum())][0]
        v = Vv[:, keep][:, odd]
        if prev is not None and v @ prev < 0:
            v = -v
        if first is None:
            first = v.copy()
        prev = v
    return worst_zero < 1e-12 and worst_sym < 1e-6 and worst_tr < 1e-6, bool(prev @ first > 0)


rho_b = np.sqrt(GAM**2 - S_BIRTH)
ok_i, orient_i = circle_type(lambda th: np.array([np.sqrt(S_BIRTH)*np.cos(th), np.sqrt(S_BIRTH)*np.sin(th), 0.0, 0.0]))
ok_ii, orient_ii = circle_type(lambda ph: np.array([GAM*np.sin(2*ph), GAM*np.cos(2*ph), rho_b*np.cos(ph), rho_b*np.sin(ph)]))
H_small = hopf_invariant(lambda x: f_birth(qscale(0.5, x)))
H_large = hopf_invariant(lambda x: f_birth(qscale(4.0, x)))
report("13f birth model: the small circle is twisted with enclosing Hopf invariant 0; the other is untwisted and the total on a large sphere is +1",
       closed_birth and ok_i and ok_ii and (not orient_i) and orient_ii and abs(H_small) < 0.02 and abs(H_large - 1) < 0.02,
       f"closed {closed_birth}; orientable lines: small {orient_i}, other {orient_ii}; Hopf {H_small:+.4f}, {H_large:+.4f}")

# ----------------------------------------------------------------------------
# 14. the two-point kernel of flat space
# ----------------------------------------------------------------------------
xq_ = tuple(X)
G_ = tuple(c / r2_**2 for c in xq_)                       # the Cauchy-Fueter (Dirac Green) kernel x |x|^-4
ok = True
for l in range(3):
    lhs = qmul(qmul(xq_, E[l]), qconj(xq_))
    rhs = qmul(qmul(G_, E[l]), qconj(G_))
    ok &= all(sp.simplify(a_/r2_**3 - b_*r2_) == 0 for a_, b_ in zip(lhs, rhs))
report("14a |y|^-6 y w conj(y) = G w conj(G) / Gamma with G = y |y|^-4 and Gamma = |y|^-2", ok)
okG = all(sp.simplify(c) == 0 for c in qadd(dq(G_, 0), *[qscale(-1, qmul(dq(G_, m+1), E[m])) for m in range(3)]))
report("14b G is annihilated by the right operator d_0 - sum (d_l .) e_l as well as by the left one (6d)", okG)
dev = 0.0
for _ in range(30):
    y = unit(rand_q())
    w = rand_unit_im()
    refl = lambda v: qscale(-1.0, qmul(qmul(tuple(y), qconj(v)), tuple(y)))      # reflection in the hyperplane orthogonal to y
    u = qmul(qmul(tuple(y), w), qconj(tuple(y)))
    v1, v2 = rand_q(), rand_q()
    lhs = qdot(qmul(refl(v1), w), refl(v2))                                      # (R_y^* omegabar_w)(v1, v2)
    rhs = -qdot(qmul(u, v1), v2)
    dev = max(dev, abs(lhs - rhs), abs(qdot(refl(tuple(y)), tuple(y)) + 1))
report("14c pull-back of omegabar_w by the reflection R_y equals minus omega_u with u = y w y^-1 (numeric)", dev < 1e-12,
       f"largest deviation {dev:.1e}")


def ext(Kmat, s=1.0):                                    # E = s + K on H = R + Im H
    M_ = np.zeros((4, 4))
    M_[0, 0] = s
    M_[1:, 1:] = Kmat
    return M_


def is_algebra_map(Emat):
    worst = 0.0
    for a in BASIS:
        for b in BASIS:
            lhs = Emat @ np.array(qmul(a, b), dtype=float)
            rhs = np.array(qmul(tuple(Emat @ np.array(a, dtype=float)), tuple(Emat @ np.array(b, dtype=float))))
            worst = max(worst, np.abs(lhs - rhs).max())
    return worst


g_ = unit(rand_q())
Rg = np.array([[qdot(qmul(qmul(tuple(g_), E[m]), qconj(tuple(g_))), E[l]) for m in range(3)] for l in range(3)], dtype=float)
null_vec = np.array([1.0, 1.0j, 0.0])                    # a null vector of the complexified metric
Kbad = np.diag([1.0, 1.0, 2.0]) @ Rg
c1_, c2_ = is_algebra_map(ext(Rg)), is_algebra_map(ext(Kbad))
n1_, n2_ = abs((Rg @ null_vec) @ (Rg @ null_vec)), abs((Kbad @ null_vec) @ (Kbad @ null_vec))
report("14d 1 + K is an algebra isomorphism and K preserves the null cone when K = Ad(g); both fail for a K that is not a similarity",
       c1_ < 1e-12 and n1_ < 1e-12 and c2_ > 0.1 and n2_ > 0.1)

# ----------------------------------------------------------------------------
# 15. q-holomorphic functions of two variables, the product, and frames that are closed but not orthonormal
# ----------------------------------------------------------------------------
def bilinear_constraints(first_comp):
    """rows of the conditions D_R^x F = 0 = D_R^y F on F(x,y) = sum F[c,m,n] x_m y_n e_c, c >= first_comp"""
    idx = {(c, m, n): i for i, (c, m, n) in enumerate(itertools.product(range(first_comp, 4), range(4), range(4)))}
    rows = []
    for n in range(4):                                   # sum_{c,m} F[c,m,n] e_c e_m = 0
        for comp in range(4):
            row = np.zeros(len(idx))
            for c in range(first_comp, 4):
                for m in range(4):
                    row[idx[(c, m, n)]] = qmul(BASIS[c], BASIS[m])[comp]
            rows.append(row)
    for m in range(4):                                   # sum_{c,n} F[c,m,n] e_c e_n = 0
        for comp in range(4):
            row = np.zeros(len(idx))
            for c in range(first_comp, 4):
                for n in range(4):
                    row[idx[(c, m, n)]] = qmul(BASIS[c], BASIS[n])[comp]
            rows.append(row)
    return np.array(rows), idx


Cb, idx_b = bilinear_constraints(0)
ker_b = np.linalg.svd(Cb)[2][np.linalg.matrix_rank(Cb):]
swap = np.zeros((len(idx_b), len(idx_b)))
for (c, m, n), i in idx_b.items():
    swap[idx_b[(c, n, m)], i] = 1.0
sym_part = ker_b @ (np.eye(len(idx_b)) + swap)/2
alt_part = ker_b @ (np.eye(len(idx_b)) - swap)/2
dim_b, dim_s, dim_a = ker_b.shape[0], np.linalg.matrix_rank(sym_part, tol=1e-9), np.linalg.matrix_rank(alt_part, tol=1e-9)
Ci, _ = bilinear_constraints(1)
dim_i = Ci.shape[1] - np.linalg.matrix_rank(Ci)
report("15a bilinear functions on H x H that are q-holomorphic in each variable: dimension 32; symmetric 24, antisymmetric 8; imaginary valued 20",
       (dim_b, dim_s, dim_a, dim_i) == (32, 24, 8, 20), f"found {(int(dim_b), int(dim_s), int(dim_a), int(dim_i))}")
# restriction to the diagonal: symmetric ones give quadratic q-holomorphic functions, bijectively
mons2_idx = {tuple(sorted(mn)): i for i, mn in enumerate(itertools.combinations_with_replacement(range(4), 2))}
diag_rows = []
for vec in sym_part:
    q_ = np.zeros((4, len(mons2_idx)))
    for (c, m, n), i in idx_b.items():
        q_[c, mons2_idx[tuple(sorted((m, n)))]] += vec[i]
    diag_rows.append(q_.ravel())
diag_rank = np.linalg.matrix_rank(np.array(diag_rows), tol=1e-9)
# check that a diagonal restriction is q-holomorphic: D_R f = 0 for f(x) = F(x,x)
vec = sym_part[np.argmax(np.abs(sym_part).sum(axis=1))]
fdiag = [sum(sp.Float(vec[i])*X[m]*X[n] for (c, m, n), i in idx_b.items() if c == comp) for comp in range(4)]
dev = max(abs(complex(co)) for comp in D_R(tuple(fdiag)) for co in sp.Poly(comp, *X).coeffs()) if any(D_R(tuple(fdiag))) else 0.0
report("15b restriction to the diagonal maps the symmetric ones onto the quadratic q-holomorphic functions, bijectively (rank 24)",
       diag_rank == 24 and dev < 1e-9, f"rank {diag_rank}, residual {dev:.1e}")


def solution_space(Emat):
    """linear f : H -> H with D_R(E o f) = 0, as a 12 x 16 matrix (rows: solutions; columns: f[c,m])"""
    rows = []
    for comp in range(4):
        row = np.zeros(16)
        for c in range(4):
            for m in range(4):
                # coefficient of f[c,m] in component comp of sum_m (E e_c) e_m
                row[4*c + m] = qmul(tuple(Emat[:, c]), BASIS[m])[comp]
        rows.append(row)
    Cm = np.array(rows)
    return np.linalg.svd(Cm)[2][np.linalg.matrix_rank(Cm):]


def left_invariant(Emat):
    S_ = solution_space(Emat)
    worst = 0
    for a in E:
        La = Lmat(a)
        moved = np.array([(La @ sol.reshape(4, 4)).ravel() for sol in S_])
        worst = max(worst, np.linalg.matrix_rank(np.vstack([S_, moved]), tol=1e-9) - S_.shape[0])
    return S_.shape[0], worst


good = left_invariant(ext(2.0*Rg, 2.0))
bads = [left_invariant(ext(Kbad, s_))[1] for s_ in (0.5, 1.0, 1.5, 2.0)]
report("15c for a closed frame K the solutions of sum_l df_l ^ K_l = 0 (with a real part) form a left H-module when K is a similarity, and not for diag(1,1,2)",
       good == (12, 0) and min(bads) > 0, f"similarity: dim {good[0]}, defect {good[1]}; otherwise defects {[int(b_) for b_ in bads]}")

# ----------------------------------------------------------------------------
# Addendum to round R02 (2 December 2026), after the text of Widdows's thesis was read.
# Predictions for 15d, 15e and 15f were written before the first run (see the note of the round).
# ----------------------------------------------------------------------------
ker_i = np.linalg.svd(Ci)[2][np.linalg.matrix_rank(Ci):]
idx_i = {(c, m, n): i for i, (c, m, n) in enumerate(itertools.product(range(1, 4), range(4), range(4)))}
swap_i = np.zeros((len(idx_i), len(idx_i)))
for (c, m, n), i in idx_i.items():
    swap_i[idx_i[(c, n, m)], i] = 1.0
dim_is = np.linalg.matrix_rank(ker_i @ (np.eye(len(idx_i)) + swap_i)/2, tol=1e-9)
dim_ia = np.linalg.matrix_rank(ker_i @ (np.eye(len(idx_i)) - swap_i)/2, tol=1e-9)
report("15d bilinear functions, q-holomorphic in each variable, with imaginary values: symmetric 15, antisymmetric 5",
       (ker_i.shape[0], dim_is, dim_ia) == (20, 15, 5), f"found {(int(ker_i.shape[0]), int(dim_is), int(dim_ia))}")

# linear functions x -> S(x) with values in the symmetric 3 x 3 matrices whose columns are imaginary and satisfy D_R = 0
pairs_ = [(l, a) for l in range(3) for a in range(l, 3)]
uidx = {(pr, m): i for i, (pr, m) in enumerate(itertools.product(range(len(pairs_)), range(4)))}
pair_of = {}
for i, (l, a) in enumerate(pairs_):
    pair_of[(l, a)] = i
    pair_of[(a, l)] = i
rows = []
for a in range(3):                                       # column a: sum_{l,m} S[l,a,m] e_l e_m = 0
    for comp in range(4):
        row = np.zeros(len(uidx))
        for l in range(3):
            for m in range(4):
                row[uidx[(pair_of[(l, a)], m)]] += qmul(E[l], BASIS[m])[comp]
        rows.append(row)
Csym = np.array(rows)
dim_sym = Csym.shape[1] - np.linalg.matrix_rank(Csym)
cubics = [X[1]*X[2]*X[3], X[1]**3 - 3*X[1]*X[2]**2, X[2]**3 - 3*X[2]*X[1]**2, X[1]**3 - 3*X[1]*X[3]**2,
          X[3]**3 - 3*X[3]*X[1]**2, X[2]**3 - 3*X[2]*X[3]**2, X[3]**3 - 3*X[3]*X[2]**2]
hess_vecs, ok_h = [], True
for hcub in cubics:
    ok_h &= sp.simplify(sum(sp.diff(hcub, X[m], 2) for m in range(1, 4))) == 0
    Hs = [[sp.diff(hcub, X[l+1], X[a+1]) for a in range(3)] for l in range(3)]
    vec = np.zeros(len(uidx))
    for (l, a) in pairs_:
        for m in range(4):
            vec[uidx[(pair_of[(l, a)], m)]] = float(sp.diff(Hs[l][a], X[m]))
    hess_vecs.append(vec)
    for a in range(3):                                   # the columns satisfy D_R = 0
        ok_h &= all(sp.simplify(c) == 0 for c in D_R((0, Hs[0][a], Hs[1][a], Hs[2][a])))
hess_vecs = np.array(hess_vecs)
in_kernel = np.abs(Csym @ hess_vecs.T).max() < 1e-12
report("15e linear symmetric-matrix functions with q-holomorphic columns: dimension 12; the Hessians of the harmonic cubics in the imaginary coordinates give 7 of them",
       dim_sym == 12 and ok_h and in_kernel and np.linalg.matrix_rank(hess_vecs) == 7,
       f"dimension {int(dim_sym)}, Hessians of rank {int(np.linalg.matrix_rank(hess_vecs))}")

# Lee forms and integrability for the flat frame rotated about the first axis by a variable angle
phi_ = X[0] + 2*X[1]*X[2]
Lm = [sp.Matrix(4, 4, lambda b_, a_: qmul(E[l], BASIS[a_])[b_]) for l in range(3)]      # I_l = left multiplication by e_l
Irot = [Lm[0], sp.cos(phi_)*Lm[1] + sp.sin(phi_)*Lm[2], -sp.sin(phi_)*Lm[1] + sp.cos(phi_)*Lm[2]]


def lee_form(Imat):
    Om = Imat.T                                          # theta(v, w) = <I v, w> = v^T I^T w
    triples = list(itertools.combinations(range(4), 3))
    dth = [sp.diff(Om[b_, c_], X[a_]) + sp.diff(Om[c_, a_], X[b_]) + sp.diff(Om[a_, b_], X[c_]) for a_, b_, c_ in triples]
    avars = sp.symbols('a0:4')
    eqs = [avars[a_]*Om[b_, c_] + avars[b_]*Om[c_, a_] + avars[c_]*Om[a_, b_] - d_ for (a_, b_, c_), d_ in zip(triples, dth)]
    sol = sp.solve(eqs, avars, dict=True)[0]
    return [sp.simplify(sol[v]) for v in avars]


def nijenhuis_vanishes(Imat):
    for a_ in range(4):
        for b_ in range(a_ + 1, 4):
            for c_ in range(4):
                val = sum(Imat[d_, a_]*sp.diff(Imat[c_, b_], X[d_]) - Imat[d_, b_]*sp.diff(Imat[c_, a_], X[d_])
                          + Imat[c_, d_]*sp.diff(Imat[d_, a_], X[b_]) - Imat[c_, d_]*sp.diff(Imat[d_, b_], X[a_]) for d_ in range(4))
                if sp.simplify(val) != 0:
                    return False
    return True


lee = [lee_form(I_) for I_ in Irot]
dphi = [sp.diff(phi_, X[a_]) for a_ in range(4)]
I1dphi = [sum(dphi[a_]*Lm[0][a_, b_] for a_ in range(4)) for b_ in range(4)]
same23 = all(sp.simplify(u_ - v_) == 0 for u_, v_ in zip(lee[1], lee[2]))
is_pm = any(all(sp.simplify(u_ - s_*v_) == 0 for u_, v_ in zip(lee[1], I1dphi)) for s_ in (1, -1))
zero1 = all(u_ == 0 for u_ in lee[0])
integ = [nijenhuis_vanishes(I_) for I_ in Irot]
report("15f rotated flat frame: the Lee forms are (0, a, a) with a = +-I_1 dphi, the first structure is integrable and the other two are not",
       zero1 and same23 and is_pm and integ == [True, False, False], f"Nijenhuis tensors vanish: {integ}")

# the splitting of the self-dual forms with values in H into Y = {sum q_l e_l = 0} and the line H Psi, Psi = sum e_l theta_l
dev = 0.0
for _ in range(20):
    fr = [random.uniform(-1, 1) for _ in range(3)]
    fq = (0.0, fr[0], fr[1], fr[2])
    cq = qscale(-1.0/3.0, fq)                                              # predicted coordinate along Psi
    yq = [qadd((fr[l], 0.0, 0.0, 0.0), qscale(-1.0, qmul(cq, E[l]))) for l in range(3)]     # f_l - c e_l
    dev = max(dev, max(abs(c_) for c_ in qadd(*[qmul(yq[l], E[l]) for l in range(3)])))
    A_ = np.random.default_rng(random.randrange(10**6)).normal(size=(3, 3))
    P0 = (A_ + A_.T)/2 - np.trace(A_)/3*np.eye(3)
    rowsq = [tuple([0.0] + [float(P0[l, m]) for m in range(3)]) for l in range(3)]
    dev = max(dev, max(abs(c_) for c_ in qadd(*[qmul(rowsq[l], E[l]) for l in range(3)])))
report("15g a real self-dual form has the coordinate -f/3 along Psi, and the trace-free symmetric part of a triple lies in Y",
       dev < 1e-12, f"largest deviation {dev:.1e}")

print()
print("ALL PASS" if all(RESULTS) else "SOME CHECKS FAILED", f"({sum(RESULTS)} of {len(RESULTS)})")
sys.exit(0 if all(RESULTS) else 1)
