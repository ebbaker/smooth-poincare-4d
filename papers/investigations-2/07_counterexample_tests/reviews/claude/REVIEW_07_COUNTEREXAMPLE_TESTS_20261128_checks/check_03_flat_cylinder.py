#!/usr/bin/env python3
"""Independent check of the flat-cylinder formulas of 04_twistor_action.

Written for the Claude review of 28 November 2026.  Uses sympy only.

Model.  M = [-1,1] x (R/Z)^3, positive half-spinors = quaternions H, tangent basis
e_0 = 1, e_i = I_i, Clifford action c(v)(s_+, s_-) = (v s_-, -conj(v) s_+).
Then D s = -(d_0 s - sum_i I_i d_i s) in the negative summand and
    (P s)(e_b) = d_b s - (1/4) e_b (d_0 s - sum_i I_i d_i s).
The action is S = int |P psi|^4 / |psi|^4.

(a) Clifford trace of P vanishes identically (P is the twistor operator).
(b) Radial field psi = exp(u(t)): |P psi|^2 = (3/4) u'^2 |psi|^2, hence
    S = (9 V / 16) int u'^4 dt, and S(exp(bt)) = 9 b^4 / 8 on volume two.
(c) Second derivative of S along psi = e^{bt}(1 + eps v) for three test
    variations v vanishing at t = -1, 1, compared with the Hessian of TWA-E14,
      H_b(v,v) = (9/4) b^2 int(|du|^2 + |dw|^2) + (1/2) b^2 int(3 u_t - div w)^2
                 + (3/2) b^3 int w . curl w ,     v = u + w.
(d) The first crossing b = 51 pi / 16 for the helical mode of frequency 2 pi.
"""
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


t, x1, x2, x3, b, eps = sp.symbols("t x1 x2 x3 b epsilon", real=True)
X = (t, x1, x2, x3)


def qmul(p, q):
    a1, b1, c1, d1 = p
    a2, b2, c2, d2 = q
    return (a1 * a2 - b1 * b2 - c1 * c2 - d1 * d2,
            a1 * b2 + b1 * a2 + c1 * d2 - d1 * c2,
            a1 * c2 - b1 * d2 + c1 * a2 + d1 * b2,
            a1 * d2 + b1 * c2 - c1 * b2 + d1 * a2)


def qadd(p, q):
    return tuple(pi + qi for pi, qi in zip(p, q))


def qscale(c, p):
    return tuple(c * pi for pi in p)


def qconj(p):
    return (p[0], -p[1], -p[2], -p[3])


def qnorm2(p):
    return sum(pi ** 2 for pi in p)


E = [(1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)]


def d(a, s):
    return tuple(sp.diff(si, X[a]) for si in s)


def dirac_minus(s):
    """Negative-summand component of D s = sum_a c(e_a) d_a s."""
    out = (0, 0, 0, 0)
    for a in range(4):
        out = qadd(out, qscale(-1, qmul(qconj(E[a]), d(a, s))))
    return out


def twistor(s):
    Ds = dirac_minus(s)
    return [qadd(d(bb, s), qscale(sp.Rational(1, 4), qmul(E[bb], Ds))) for bb in range(4)]


# ------------------------------------------------------------------ (a)
f = [sp.Function(f"f{k}")(*X) for k in range(4)]
P = twistor(tuple(f))
trace = (0, 0, 0, 0)
for bb in range(4):
    trace = qadd(trace, qscale(-1, qmul(qconj(E[bb]), P[bb])))   # sum_b c(e_b) P(e_b), negative summand
check("(a) Clifford trace of P s vanishes for an arbitrary spinor field",
      all(sp.simplify(c) == 0 for c in trace))

# ------------------------------------------------------------------ (b)
u = sp.Function("u")(t)
psi = (sp.exp(u), 0, 0, 0)
P = twistor(psi)
P2 = sp.simplify(sum(qnorm2(p) for p in P) / qnorm2(psi))
check("(b) |P psi|^2 / |psi|^2 = (3/4) u'^2 for psi = exp(u(t))",
      sp.simplify(P2 - sp.Rational(3, 4) * sp.diff(u, t) ** 2) == 0, str(P2))
S0 = sp.integrate((sp.Rational(3, 4) * b ** 2) ** 2, (t, -1, 1))
check("(b) S(exp(bt)) = 9 b^4 / 8 on [-1,1] x T^3", sp.simplify(S0 - sp.Rational(9, 8) * b ** 4) == 0)
Lc, dd = sp.symbols("L d", positive=True)
check("(b) affine path: S_cl = 9 V d^4 / (16 L^3) and p = dS/du_1 = 9 V d^3 / (4 L^3) (V = 1)",
      sp.simplify(sp.Rational(9, 16) * Lc * (dd / Lc) ** 4 - sp.Rational(9, 16) * dd ** 4 / Lc ** 3) == 0
      and sp.simplify(sp.diff(sp.Rational(9, 16) * dd ** 4 / Lc ** 3, dd) - sp.Rational(9, 4) * dd ** 3 / Lc ** 3) == 0)


# ------------------------------------------------------------------ (c)
def second_derivative(v):
    """d^2/d eps^2 at 0 of S[e^{bt}(1 + eps v)], integrated over t in [-1,1], x1 in [0,1]."""
    psi = tuple(sp.exp(b * t) * (c + eps * vi) for c, vi in zip((1, 0, 0, 0), v))
    P = twistor(psi)
    num = sp.expand(sum(qnorm2(p) for p in P) * sp.exp(-2 * b * t))
    den = sp.expand(qnorm2(psi) * sp.exp(-2 * b * t))
    Q = num / den
    dens = Q ** 2
    c2 = sp.diff(dens, eps, 2).subs(eps, 0)
    c2 = sp.simplify(c2)
    val = sp.integrate(sp.integrate(sp.expand(c2), (x1, 0, 1)), (t, -1, 1))
    return sp.simplify(val)


def hessian_formula(uu, w):
    grad2 = sum(sp.diff(uu, X[a]) ** 2 for a in range(4)) + sum(sp.diff(wi, X[a]) ** 2 for wi in w for a in range(4))
    div = sum(sp.diff(w[i], X[i + 1]) for i in range(3))
    curl = (sp.diff(w[2], x2) - sp.diff(w[1], x3),
            sp.diff(w[0], x3) - sp.diff(w[2], x1),
            sp.diff(w[1], x1) - sp.diff(w[0], x2))
    hel = sum(wi * ci for wi, ci in zip(w, curl))
    integrand = (sp.Rational(9, 4) * b ** 2 * grad2
                 + sp.Rational(1, 2) * b ** 2 * (3 * sp.diff(uu, t) - div) ** 2
                 + sp.Rational(3, 2) * b ** 3 * hel)
    return sp.simplify(sp.integrate(sp.integrate(sp.expand(integrand), (x1, 0, 1)), (t, -1, 1)))


prof = sp.cos(sp.pi * t / 2)
tests = {
    "helical wave, one sign": (0, (0, prof * sp.cos(2 * sp.pi * x1), prof * sp.sin(2 * sp.pi * x1))),
    "helical wave, other sign": (0, (0, prof * sp.cos(2 * sp.pi * x1), -prof * sp.sin(2 * sp.pi * x1))),
    "longitudinal wave": (0, (prof * sp.cos(2 * sp.pi * x1), 0, 0)),
    "log-amplitude mode": (prof, (0, 0, 0)),
    "mixed amplitude and longitudinal": (prof * sp.sin(2 * sp.pi * x1), (prof * sp.cos(2 * sp.pi * x1), 0, 0)),
}
values = {}
for name, (uu, w) in tests.items():
    v = (uu, w[0], w[1], w[2])
    lhs = second_derivative(v)
    rhs = hessian_formula(uu, w)
    values[name] = lhs
    check(f"(c) second derivative equals the E14 Hessian: {name}", sp.simplify(lhs - rhs) == 0,
          f"{sp.factor(lhs)}")

# ------------------------------------------------------------------ (d)
h1, h2 = values["helical wave, one sign"], values["helical wave, other sign"]
roots = []
for h in (h1, h2):
    roots += [r for r in sp.solve(sp.Eq(h, 0), b) if r != 0]
check("(d) the helical Hessian vanishes at b = +-51 pi/16 and at no other nonzero b",
      sorted(roots, key=lambda z: float(z)) == [-51 * sp.pi / 16, 51 * sp.pi / 16], str(roots))
bstar = sp.Rational(3, 2) * ((2 * sp.pi) ** 2 + (sp.pi / 2) ** 2) / (2 * sp.pi)
check("(d) (3/2)((2 pi)^2 + (pi/2)^2)/(2 pi) = 51 pi/16", sp.simplify(bstar - 51 * sp.pi / 16) == 0)
neg = h1 if sp.simplify(h1.subs(b, 11)) < 0 else h2
check("(d) one helicity gives a negative direction for b slightly above 51 pi/16",
      sp.N(neg.subs(b, sp.Rational(1002, 100))) < 0 and sp.N(neg.subs(b, sp.Rational(1001, 100))) > 0,
      f"51 pi/16 = {float(51*sp.pi/16):.5f}")

print(f"\n{PASS} passed, {FAIL} failed")
