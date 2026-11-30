"""Independent checks of formulas in the manuscript of investigations-2/08 (last circle).
Written for the Claude review of 29 November 2026.  Exact (sympy) unless marked numerical."""
import sympy as sp
from fractions import Fraction as Fr
import math

results = []
def check(name, ok):
    results.append((name, bool(ok)))
    print(("PASS " if ok else "FAIL ") + name)

# ---------- exterior algebra on R^4 with coordinates (x1,y1,x2,y2), z=x1+i y1, w=x2+i y2 ----------
x1, y1, x2, y2 = X = sp.symbols('x1 y1 x2 y2', real=True)
eps, R, kap = sp.symbols('epsilon R_G kappa', positive=True)

def wedge11(a, b):  # two 1-forms (lists of 4 coeffs) -> 2-form dict
    out = {}
    for i in range(4):
        for j in range(4):
            if i < j:
                out[(i, j)] = sp.expand(a[i]*b[j] - a[j]*b[i])
    return out
def add2(*forms):
    out = {}
    for f in forms:
        for k, v in f.items():
            out[k] = sp.expand(out.get(k, 0) + v)
    return out
def scal2(c, f): return {k: sp.expand(c*v) for k, v in f.items()}
def d1(a):       # d of a 1-form
    out = {}
    for i in range(4):
        for j in range(4):
            if i < j:
                out[(i, j)] = sp.expand(sp.diff(a[j], X[i]) - sp.diff(a[i], X[j]))
    return out
def d2(f):       # d of a 2-form -> 3-form coefficients (i<j<k)
    out = {}
    import itertools
    for (i, j, k) in itertools.combinations(range(4), 3):
        g = lambda p, q: f.get((p, q), 0) if p < q else -f.get((q, p), 0)
        out[(i, j, k)] = sp.simplify(sp.diff(g(j, k), X[i]) - sp.diff(g(i, k), X[j]) + sp.diff(g(i, j), X[k]))
    return out
def pf(f):       # Pfaffian: f^f = 2 pf dx1 dy1 dx2 dy2
    g = lambda p, q: f.get((p, q), 0)
    return sp.expand(g(0, 1)*g(2, 3) - g(0, 2)*g(1, 3) + g(0, 3)*g(1, 2))
def hodge(f):    # Euclidean Hodge star on 2-forms, orientation dx1 dy1 dx2 dy2
    g = lambda p, q: f.get((p, q), 0)
    return {(0, 1): g(2, 3), (2, 3): g(0, 1), (0, 2): -g(1, 3), (1, 3): -g(0, 2), (0, 3): g(1, 2), (1, 2): g(0, 3)}

dx1, dy1, dx2, dy2 = [[1 if i == j else 0 for j in range(4)] for i in range(4)]
sigma = add2(wedge11(dx1, dy1), wedge11(dx2, dy2))
alpha = [-y1/2, x1/2, -y2/2, x2/2]                       # d alpha = sigma
check("d(alpha_std) = sigma", all(sp.simplify(d1(alpha)[k] - sigma.get(k, 0)) == 0 for k in d1(alpha)))
z = x1 + sp.I*y1; w = x2 + sp.I*y2
q = x1**2 + y1**2 + x2**2 + y2**2; j = x2**2 + y2**2
# complex 2-form c dz^dw : real and imaginary parts
def im_c_dzdw(c):
    cr, ci = sp.re(sp.expand(c)), sp.im(sp.expand(c))
    re_part = add2(wedge11(dx1, dx2), scal2(-1, wedge11(dy1, dy2)))          # Re(dz^dw)
    im_part = add2(wedge11(dx1, dy2), wedge11(dy1, dx2))                     # Im(dz^dw)
    return add2(scal2(ci, re_part), scal2(cr, im_part))                      # Im(c dz^dw)
Mc = R*w - sp.conjugate(z)*sp.conjugate(w)
muG = add2(scal2(q - 2*j - eps, sigma), scal2(-1, im_c_dzdw(Mc)))
check("mu_G is closed", all(v == 0 for v in d2(muG).values()))
check("mu_G is self-dual for the flat metric", all(sp.simplify(hodge(muG)[k] - muG.get(k, 0)) == 0 for k in muG))
absM2 = sp.expand(sp.re(Mc)**2 + sp.im(Mc)**2)
check("Pf(mu_G) = (q-2|w|^2-eps)^2 + |M|^2", sp.simplify(pf(muG) - ((q - 2*j - eps)**2 + absM2)) == 0)
# zero set: w=0, |z|^2=eps for |z|<R
check("mu_G vanishes on {w=0, |z|^2=eps}", all(sp.simplify(v.subs({x2: 0, y2: 0, y1: 0, x1: sp.sqrt(eps)})) == 0 for v in muG.values()))

# ---------- matching annulus: Omega = mu_G + d(b(q) alpha): Pf = A(A+c)+|M|^2, A=q-2j-eps+b, c=q b' ----------
ok = True
for prof in (lambda s: 0*s + sp.Rational(3, 7), lambda s: s/5, lambda s: s**2/11 - s/3, lambda s: s**3/13):
    bq = prof(q)
    Om = add2(muG, d1([bq*a for a in alpha]))
    s_ = sp.Symbol('s_')
    c = q*sp.diff(prof(s_), s_).subs(s_, q)
    A = q - 2*j - eps + bq
    ok &= sp.simplify(pf(Om) - (A*(A + c) + absM2)) == 0
check("Pf(mu_G + d(b(q) alpha)) = A(A+c)+|M|^2 for four polynomial profiles b (covers Sections 5.3 and 5.4: U=A+2j, V=U+q u')", ok)

# ---------- tube model: omega = dt^df + dphi^dh0 ----------
t, xx, yy, zz = T = sp.symbols('t x y z', real=True)
f = (xx**2 + yy**2)/2 - zz**2
gradf = [sp.diff(f, v) for v in (xx, yy, zz)]
# omega = dt^df + *_3 df ; check it equals dt^df + dphi^d(z rho^2) on rho>0
def w11(a, b):
    return {(i, k): sp.expand(a[i]*b[k] - a[k]*b[i]) for i in range(4) for k in range(4) if i < k}
dt = [1, 0, 0, 0]; df = [0] + gradf
star3 = {(2, 3): gradf[0], (1, 3): -gradf[1], (1, 2): gradf[2]}            # f_x dy^dz + f_y dz^dx + f_z dx^dy
om_tube = dict(w11(dt, df)); 
for k, v in star3.items(): om_tube[k] = om_tube.get(k, 0) + v
rho2 = xx**2 + yy**2
dphi = [0, -yy/rho2, xx/rho2, 0]; h0 = zz*rho2; dh0 = [0, sp.diff(h0, xx), sp.diff(h0, yy), sp.diff(h0, zz)]
alt = dict(w11(dt, df))
for k, v in w11(dphi, dh0).items(): alt[k] = sp.simplify(alt.get(k, 0) + v)
check("tube model: dt^df + dphi^d(z rho^2) = dt^df + *_3 df", all(sp.simplify(om_tube.get(k, 0) - alt.get(k, 0)) == 0 for k in set(om_tube) | set(alt)))
b0 = [-f, zz*yy, -zz*xx, 0]                                                 # -f dt - z(x dy - y dx)
db0 = {(i, k): sp.expand(sp.diff(b0[k], T[i]) - sp.diff(b0[i], T[k])) for i in range(4) for k in range(4) if i < k}
check("d b_0 = omega on the tube, b_0 = -f dt - z(x dy - y dx)", all(sp.simplify(db0.get(k, 0) - om_tube.get(k, 0)) == 0 for k in set(db0) | set(om_tube)))
# half-plane energies: equatorial 2/3, axial 4/3
a_ = sp.Symbol('a', positive=True)
check("unit half-ball energy of the equatorial half-plane is 2/3", sp.integrate(2*a_*sp.sqrt(1 - a_**2), (a_, 0, 1)) == sp.Rational(2, 3))
check("unit half-ball energy of the axial half-plane is 4/3", sp.integrate(2*(2*a_)*sp.sqrt(1 - a_**2), (a_, 0, 1)) == sp.Rational(4, 3))
# characteristic field on N=R near the equator: kernel of omega restricted to the sphere bundle N=R
Rr, ph, zc = sp.symbols('R phi z_c', real=True)
# parametrise by (t, phi, z): x = r cos phi, y = r sin phi, r^2 = R^2 - z^2
r_ = sp.sqrt(Rr**2 - zc**2)
emb = {xx: r_*sp.cos(ph), yy: r_*sp.sin(ph), zz: zc}
coords = (t, ph, zc)
Jm = sp.Matrix([[sp.diff(e, c) for c in coords] for e in (t, emb[xx], emb[yy], emb[zz])])
Wm = sp.zeros(4, 4)
for (i, k), v in om_tube.items():
    Wm[i, k] = v.subs(emb); Wm[k, i] = -v.subs(emb)
pull = sp.simplify(Jm.T * Wm * Jm)
vec = sp.Matrix([3*zc**2 - Rr**2, -3*zc, 0])
check("characteristic direction on N=R is (3z^2-R^2) d/dt - 3z d/dphi", sp.simplify(pull*vec) == sp.zeros(3, 1))
check("b_0 on the equatorial orbit: b_0(-d/dt) = R^2/2 (so action l R^2/2 - P with the period term)", sp.simplify((-b0[0]).subs({zz: 0, xx: Rr, yy: 0}) - Rr**2/2) == 0)

# ---------- numbers quoted in Sections 5-7 ----------
rho2s = sp.Rational(25, 16) - sp.Rational(1, 64)
check("shifted ball: rho^2 = 99/64, c_* = a_0 s/rho^2 = 175/396, planar period = -2871 pi/8192",
      rho2s == sp.Rational(99, 64) and (rho2s - 1)*sp.Rational(5, 4)/rho2s == sp.Rational(175, 396)
      and rho2s*(rho2s/2 - 1) == sp.Rational(-2871, 8192))
k_ = sp.Symbol('k', positive=True)
p_, q_ = -4/(k_**2 - 12), -k_/(k_**2 - 12)
check("translated rim: 3p - kq = 1 and 4q - kp = 0, and kq - 2p = p - 1", sp.simplify(3*p_ - k_*q_ - 1) == 0 and sp.simplify(4*q_ - k_*p_) == 0 and sp.simplify(k_*q_ - 2*p_ - (p_ - 1)) == 0)
r_s = sp.Symbol('r', positive=True)
check("round S^3 primitive constant: (2/pi) int_0^pi tan(r/2) sin^2 r dr = 4/pi", sp.simplify(sp.integrate(4*sp.sin(r_s/2)**3*sp.cos(r_s/2), (r_s, 0, sp.pi))*2/sp.pi - 4/sp.pi) == 0)
s_ = sp.Symbol('s', positive=True)
check("two coordinate Hopf circles with equal weights: 2 pi int_0^{pi/2} ds = pi^2, so equal gains G cost 2G/pi^2", sp.integrate(2*sp.pi, (s_, 0, sp.pi/2)) == sp.pi**2)

# ---------- radial primitive on Q=const (Section 5.6), numerically at random points ----------
import random
random.seed(7)
def radial_eval(Z, W, lam):
    Q = abs(Z)**2 + abs(W)**2; jj = abs(W)**2
    L1 = lam*W; N = Z.conjugate()*W.conjugate()
    return (Q - 1 - 2*jj)*(Q - 2 - 2*jj)/4 + ((L1 - N)*(L1/3 - N/4).conjugate()).real
ok = True; worst = 1e9
for _ in range(20000):
    lam = random.uniform(100, 400); Q = random.uniform(2, 2.25)
    th = random.uniform(0, math.pi/2); a1, a2 = random.uniform(0, 2*math.pi), random.uniform(0, 2*math.pi)
    Z = math.sqrt(Q)*math.cos(th)*complex(math.cos(a1), math.sin(a1)); W = math.sqrt(Q)*math.sin(th)*complex(math.cos(a2), math.sin(a2))
    jj = abs(W)**2
    lower = (Q - 1)*(Q - 2)/4 + jj*(lam**2/3 - 7*lam*math.sqrt(Q)/12 - (2*Q - 3)/2)
    val = radial_eval(Z, W, lam)
    ok &= val >= lower - 1e-9*max(1, abs(val)) and lower >= -1e-12
    worst = min(worst, val - lower)
check("radial primitive: stated lower bound holds and is nonnegative at 20000 random points with 2<=Q<=9/4, lambda>=100 (numerical)", ok)

# ---------- separate toric annulus (Section 7.3) ----------
x = sp.Symbol('x', real=True); kk = sp.Symbol('k', real=True)
Fk = (1 - x) - kk/2*(1 - x)**2; Gk = x + kk/2*x**2          # alpha_k = F dtheta + G dphi
# characteristic field of d alpha_k w.r.t. v = beta^d beta: proportional to (-G', F') in (theta, phi)... normalised so beta-evaluation is 1
Fp, Gp = sp.diff(Fk, x), sp.diff(Gk, x)
vth, vph = Gp, -Fp                                           # kernel of F' dx^dtheta + G' dx^dphi
beta_eval = sp.simplify((1 - x)*vth + x*vph)
check("toric annulus: characteristic field (1+kx) d/dtheta + (1-k+kx) d/dphi has beta-evaluation 1", sp.simplify(vth - (1 + kk*x)) == 0 and sp.simplify(vph - (1 - kk + kk*x)) == 0 and beta_eval == 1)
ev = sp.expand(Fk*vth + Gk*vph)
a = 1 - kk/2
check("alpha_k evaluation equals a + k a x + k^2 x^2/2 with a = 1-k/2", sp.simplify(ev - (a + kk*a*x + kk**2*x**2/2)) == 0)
hel = sp.integrate(ev*4*sp.pi**2, (x, 0, 1))
check("helicity = 4 pi^2 (1 - k^2/12)", sp.simplify(hel - 4*sp.pi**2*(1 - kk**2/12)) == 0)
ev52 = ev.subs(kk, sp.Rational(5, 2))
xmin = sp.solve(sp.diff(ev52, x), x)[0]
check("k=5/2: axis mean -1/4, least torus mean -9/32 at x=1/10", ev52.subs(x, 0) == sp.Rational(-1, 4) and xmin == sp.Rational(1, 10) and ev52.subs(x, xmin) == sp.Rational(-9, 32))
check("k=2: evaluation is 2 x^2 = 2|W|^4", sp.expand(ev.subs(kk, 2)) == 2*x**2)
# graph t(x): contact determinant Q = F G' - G F' with F=(1-x)(b) - (k/2)(1-x)^2, G = x b + (k/2) x^2, b = 1+t(x)
tt = sp.Function('t')
def Qgraph(tx):
    b = 1 + tx
    F = (1 - x)*b - sp.Rational(5, 4)*(1 - x)**2; G = x*b + sp.Rational(5, 4)*x**2
    return sp.expand(F*sp.diff(G, x) - G*sp.diff(F, x))
kq = sp.Rational(5, 2)
t1 = sp.Rational(1, 32) + sp.Rational(3, 8)*(1 - x)**8
b1 = 1 + t1
Qman = sp.expand((b1 - kq/2)*(b1 + kq*x) + kq**2*x**2/2 - kq/2*x*(1 - x)*sp.diff(t1, x))
check("contact determinant of a graph equals the manuscript's Q", sp.simplify(Qgraph(t1) - Qman) == 0)
check("first graph: Q(1/4) = -4881772215/274877906944 < 0", Qgraph(t1).subs(x, sp.Rational(1, 4)) == sp.Rational(-4881772215, 274877906944))
t2 = sp.Rational(3, 64) + sp.Rational(3, 8)*(1 - x)**8
y = sp.Symbol('y', real=True)
Q2 = sp.expand(4096*Qgraph(t2).subs(x, 1 - y))
target = 9849 - 23520*y + 12800*y**2 + 20496*y**8 - 19200*y**9 + 576*y**16
check("second graph: 4096 Q = 9849 - 23520 y + 12800 y^2 + 20496 y^8 - 19200 y^9 + 576 y^16 (y = 1-x)", sp.expand(Q2 - target) == 0)
# rigorous positivity of Q2/4096 > 1/200 on [0,1] by Sturm sequence
poly = sp.Poly(target - sp.Rational(4096, 200), y)
check("second graph: Q > 1/200 on 0<=y<=1 (no real root of 4096Q - 4096/200 in [0,1], value positive at 0)", poly.count_roots(0, 1) == 0 and poly.eval(0) > 0)
check("ceiling 1/16 + 3(1-x)^8/8 leaves headroom exactly 1/64 above the second graph", sp.simplify(sp.Rational(1, 16) + sp.Rational(3, 8)*(1 - x)**8 - t2) == sp.Rational(1, 64))

# ---------- Lagrangian tori and the width threshold (Section 7.4) ----------
def FG(xv, tv):
    return (1 - xv)*(1 + tv - sp.Rational(5, 4)*(1 - xv)), xv*(1 + tv + sp.Rational(5, 4)*xv)
check("torus at x=3/8, t=53/32 has P=Q=75/64; torus at x=1/4, t=9/16 has P=Q=15/32; ratio 2/5",
      FG(sp.Rational(3, 8), sp.Rational(53, 32)) == (sp.Rational(75, 64), sp.Rational(75, 64)) and
      FG(sp.Rational(1, 4), sp.Rational(9, 16)) == (sp.Rational(15, 32), sp.Rational(15, 32)) and
      sp.Rational(15, 32)/sp.Rational(75, 64) == sp.Rational(2, 5))
Fa, Ga = FG(sp.Rational(1, 4), sp.Rational(1, 2)); Fb, Gb = FG(sp.Rational(3, 8), 2)
check("phase tangents: upper wall at x=1/4 (t=1/2) gives G/F=29/27; lower wall at x=3/8 (t=2) gives 333/355", Ga/Fa == sp.Rational(29, 27) and Gb/Fb == sp.Rational(333, 355))
def rho(xv):
    u = 16*(xv - 0.375)
    return math.exp(1 - 1/(1 - u*u)) if abs(u) < 1 else 0.0
def lwall(xv): return 0.375 + 1.625*rho(xv)
def s_of(yv):
    tv = lwall(yv); F = (1 - yv)*(1 + tv - 1.25*(1 - yv)); G = yv*(1 + tv + 1.25*yv)
    return G/(F + G)
def tray(xv, s): return 1.25*xv*(1 - xv)/(s - xv) + 0.25 - 2.5*xv
def golden(fn, lo, hi, n=120):
    g = (math.sqrt(5) - 1)/2
    c, d = hi - g*(hi - lo), lo + g*(hi - lo)
    for _ in range(n):
        if fn(c) < fn(d): hi = d
        else: lo = c
        c, d = hi - g*(hi - lo), lo + g*(hi - lo)
    return (lo + hi)/2
n = 20000
ys = [1/16 + (3/4 - 1/16)*i/n for i in range(n + 1)]
svals = [s_of(v) for v in ys]
# for fixed x the maximand decreases in s, so use the smallest s over y >= x
sufmin = svals[:]; sufarg = list(range(n + 1))
for i in range(n - 1, -1, -1):
    if sufmin[i + 1] < sufmin[i]: sufmin[i], sufarg[i] = sufmin[i + 1], sufarg[i + 1]
best, bx, by = -1e9, None, None
for i, xv in enumerate(ys):
    val = tray(xv, sufmin[i]) - lwall(xv) - 0.125
    if val > best: best, bx, by = val, xv, ys[sufarg[i]]
ystar = golden(s_of, by - 0.002, by + 0.002); smin = s_of(ystar)
xstar = golden(lambda v: -(tray(v, smin) - lwall(v)), bx - 0.002, bx + 0.002)
cstar = tray(xstar, smin) - lwall(xstar) - 0.125
check("width threshold: c_* computed by a grid of 20001 points and a local refinement lies in (0.71462, 0.71522) (numerical)", 0.71462 < cstar < 0.71522 and cstar >= best - 1e-12)
print("   c_* ~ %.7f at x ~ %.6f, y ~ %.6f; value at the pair (159/500, 1411/4000) of the branch: %.7f" % (cstar, xstar, ystar, tray(159/500, s_of(1411/4000)) - lwall(159/500) - 0.125))

# ---------- additions used by the companion brainstorm note ----------
r2 = sp.Symbol('r2', positive=True)
P_disk = sp.integrate(2*sp.pi*a_*(eps - a_**2), (a_, 0, sp.sqrt(eps)))            # area of the disk |z|^2<eps for -(|z|^2-eps) dA
outer = sp.integrate(2*sp.pi*a_*(a_**2 - eps), (a_, sp.sqrt(eps), sp.sqrt(r2)))     # area of eps<|z|^2<r2
check("birth model: period P/kappa = pi eps^2/2, and the outer planar area equals P exactly at |z|^2 = 2 eps",
      sp.simplify(P_disk - sp.pi*eps**2/2) == 0 and sp.simplify(outer.subs(r2, 2*eps) - P_disk) == 0)
m_ = sp.Symbol('m', integer=True)
g_ = sp.solve(sp.Eq(2*sp.Symbol('g') - 2, 1 + (-3 + 2*m_)), sp.Symbol('g'))[0]
check("adjunction in the complement of Z: class [L]+m[S] with K.L=-3, K.S=2 has genus m and index 4-2m", sp.simplify(g_ - m_) == 0 and sp.expand(1 - (-3 + 2*m_)) == 4 - 2*m_)
# symmetry (z,w) -> (e^{-2i psi} z, e^{i psi} w) of mu_G and its moment map
xi = [2*y1, -2*x1, -y2, x2]
def comp(f, p_, q_): return f.get((p_, q_), 0) if p_ < q_ else (-f.get((q_, p_), 0) if p_ > q_ else 0)
iota = [sp.expand(sum(xi[p_]*comp(muG, p_, k) for p_ in range(4))) for k in range(4)]
Hm = sp.expand(-eps*(x1**2 + y1**2) + eps*j/2 + (x1**2 + y1**2)**2/2 - sp.Rational(3, 2)*(x1**2 + y1**2)*j + j**2/4 + R*sp.re(sp.expand(z*w**2)))
check("the circle action (z,w)->(e^{-2i psi}z, e^{i psi}w) preserves mu_G, and iota_xi mu_G = dH for H = -eps|z|^2 + eps|w|^2/2 + |z|^4/2 - 3|z|^2|w|^2/2 + |w|^4/4 + R_G Re(z w^2)",
      all(sp.simplify(sp.diff(Hm, X[k]) - iota[k]) == 0 for k in range(4)))
hess = sp.hessian(Hm, X)
h0 = hess.subs({x1: 0, y1: 0, x2: 0, y2: 0})
hZ = hess.subs({x1: sp.sqrt(eps), y1: 0, x2: 0, y2: 0})
grad_on_plane = [sp.simplify(sp.diff(Hm, v).subs({x2: 0, y2: 0})) for v in (x2, y2)]
evZ = sorted([sp.simplify(e) for e in hZ.eigenvals().keys()], key=lambda e: float(e.subs({eps: 1, R: 5})))
check("H: the origin is a critical point with Hessian diag(-2eps,-2eps,eps,eps); the plane w=0 is invariant under the gradient; along the zero circle the Hessian has eigenvalues 0, 4eps, 2(R_G sqrt(eps)-eps), -2(R_G sqrt(eps)+eps)",
      h0 == sp.diag(-2*eps, -2*eps, eps, eps) and grad_on_plane == [0, 0]
      and all(sp.simplify(a - b) == 0 for a, b in zip(evZ, sorted([sp.Integer(0), 4*eps, 2*(R*sp.sqrt(eps) - eps), -2*(R*sp.sqrt(eps) + eps)], key=lambda e: float(e.subs({eps: 1, R: 5}))))))
check("second zero circle of the polynomial form: mu_G also vanishes at z = R_G e^{-2i b}, w = sqrt(R_G^2-eps) e^{i b}",
      all(sp.simplify(v.subs({x1: R*sp.cos(2*sp.Symbol('b')), y1: -R*sp.sin(2*sp.Symbol('b')), x2: sp.sqrt(R**2 - eps)*sp.cos(sp.Symbol('b')), y2: sp.sqrt(R**2 - eps)*sp.sin(sp.Symbol('b'))})) == 0 for v in muG.values()))

print()
print(len(results), "checks,", sum(1 for _, ok in results if not ok), "failures")
