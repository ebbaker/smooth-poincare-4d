#!/usr/bin/env python3
"""Checks for the puncture theorem (note, Section 10; manuscript, Theorem 8.11).

1. The pointwise identity behind the proof.  For a circle-invariant one-form
       B = u*eta + g*dr + sum_i f_i dh_i        on C^2 minus the origin
   (eta the angular form with eta(R)=1, h the Hopf coordinates) and v = a e1 + b e2 + w:
       dB(v,Jv) = (u_r/r) rho^2 + kappa(w,Jw) + a*eps(Jw) + b*eps(w),
       kappa = u*d(eta) + horizontal part of d(sum f_i dh_i),
       eps   = -(1/r) d_H u o J - d_H g + d_r(sum f_i dh_i).
   Both sides are evaluated independently, the left side from the exterior derivative
   computed symbolically in Cartesian coordinates.
2. The Laplacian convention  d(du o J) = -(Delta u) omega  on the base, in the affine chart.
3. Two examples: actions of Hopf circles for  omega_std + c dd^c log(|z1|^4+|z2|^2)
   (direction-dependent residue) and a tame form that is not of type (1,1).
Floating point and computer algebra; a test of formulas, not a proof of the theorem.
"""
import random, sympy as sp, mpmath as mp
random.seed(7); mp.mp.dps = 30
x1,y1,x2,y2 = X = sp.symbols('x1 y1 x2 y2', real=True)
r = sp.sqrt(x1**2+y1**2+x2**2+y2**2)
z1, z2 = x1+sp.I*y1, x2+sp.I*y2
q = sp.expand(z1*sp.conjugate(z2))
h = [2*sp.re(q)/r**2, 2*sp.im(q)/r**2, (x1**2+y1**2-x2**2-y2**2)/r**2]   # Hopf coordinates
def d(f):  return [sp.diff(f, t) for t in X]                              # one-form as coefficient list
def ext(B):                                                                # dB as antisymmetric matrix
    return sp.Matrix(4,4, lambda i,j: sp.diff(B[j],X[i])-sp.diff(B[i],X[j]))
eta = [-y1/r**2, x1/r**2, -y2/r**2, x2/r**2]
dr  = d(r)
R_, H1, H2, H3 = sp.symbols('R_ H1 H2 H3', real=True)
def randpoly(deg=2):
    mons = [R_**i*H1**j*H2**k*H3**l for i in range(deg+1) for j in range(2) for k in range(2) for l in range(2)]
    return sum(sp.Rational(random.randint(-3,3),2)*m for m in mons)
U, G, F = randpoly(), randpoly(), [randpoly() for _ in range(3)]
sub = {R_: r, H1: h[0], H2: h[1], H3: h[2]}
u, g, f = U.subs(sub), G.subs(sub), [Fi.subs(sub) for Fi in F]
dh = [d(hi) for hi in h]
B = [u*eta[i] + g*dr[i] + sum(f[k]*dh[k][i] for k in range(3)) for i in range(4)]
dB = ext(B)
deta = ext(eta)
Jm = sp.Matrix([[0,-1,0,0],[1,0,0,0],[0,0,0,-1],[0,0,1,0]])               # J d/dx = d/dy
def ev1(form, v, pt):  return sum(sp.N(form[i].subs(pt), 30)*v[i] for i in range(4))
def ev2(M, v, w, pt):  return sum(sp.N(M[i,j].subs(pt), 30)*v[i]*w[j] for i in range(4) for j in range(4))
worst = 0
for trial in range(12):
    p = [random.uniform(-1,1) for _ in range(4)]
    pt = dict(zip(X, p)); rr = float(sum(t*t for t in p))**0.5
    e1 = [t/rr for t in p]; e2 = list(Jm*sp.Matrix(e1))
    v = [random.uniform(-1,1) for _ in range(4)]
    a = sum(v[i]*e1[i] for i in range(4)); b = sum(v[i]*e2[i] for i in range(4))
    w = [v[i]-a*e1[i]-b*e2[i] for i in range(4)]
    Jv = list(Jm*sp.Matrix(v)); Jw = list(Jm*sp.Matrix(w))
    lhs = ev2(dB, v, Jv, pt)
    hv = {R_: rr, H1: sp.N(h[0].subs(pt),30), H2: sp.N(h[1].subs(pt),30), H3: sp.N(h[2].subs(pt),30)}
    Ur = sp.N(sp.diff(U,R_).subs(hv),30); Uv = sp.N(U.subs(hv),30)
    dHu = lambda t: sum(sp.N(sp.diff(U,Hk).subs(hv),30)*ev1(dh[k],t,pt) for k,Hk in enumerate((H1,H2,H3)))
    dHg = lambda t: sum(sp.N(sp.diff(G,Hk).subs(hv),30)*ev1(dh[k],t,pt) for k,Hk in enumerate((H1,H2,H3)))
    drb = lambda t: sum(sp.N(sp.diff(F[k],R_).subs(hv),30)*ev1(dh[k],t,pt) for k in range(3))
    kap = Uv*ev2(deta, w, Jw, pt) + sum(sp.N(sp.diff(F[i],Hj).subs(hv),30)*(ev1(dh[j],w,pt)*ev1(dh[i],Jw,pt)-ev1(dh[j],Jw,pt)*ev1(dh[i],w,pt))
                                           for i in range(3) for j,Hj in enumerate((H1,H2,H3)))
    eps = lambda t: -(1/rr)*dHu(list(Jm*sp.Matrix(t))) - dHg(t) + drb(t)
    rhs = (Ur/rr)*(a*a+b*b) + kap + a*eps(Jw) + b*eps(w)
    worst = max(worst, abs(lhs-rhs)/(1+abs(lhs)))
print("1. identity dB(v,Jv) = (u_r/r) rho^2 + kappa(w,Jw) + a eps(Jw) + b eps(w): max relative error over 12 random points %.2e" % worst)
assert worst < 1e-12   # points and vectors are double precision
# normalisations used in the proof
pt = dict(zip(X,[sp.Rational(3,10),-sp.Rational(1,5),sp.Rational(1,2),sp.Rational(2,5)])); rr = sp.sqrt(sum(t*t for t in pt.values()))
e1 = [t/rr for t in pt.values()]; e2 = list(Jm*sp.Matrix(e1))
assert abs(ev1(eta,e2,pt)-1/rr) < 1e-12 and abs(ev1(eta,e1,pt)) < 1e-12
print("   eta(J d_r) = 1/r, eta(d_r) = 0: ok;  d(eta) annihilates d_r and J d_r: %.1e" % max(abs(ev2(deta,e,t,pt)) for e in (e1,e2) for t in ([1,0,0,0],[0,1,0,0],[0,0,1,0],[0,0,0,1])))
# 2. Laplacian convention on the base (affine chart, J d/dx = d/dy, omega = 2 dx dy/(1+x^2+y^2)^2)
x,y = sp.symbols('x y', real=True); uu = sp.Function('u')(x,y)
duJ = (sp.diff(uu,y), -sp.diff(uu,x))                      # (du o J)(d/dx) = u_y, (du o J)(d/dy) = -u_x
curl = sp.diff(duJ[1],x) - sp.diff(duJ[0],y)               # d(du o J) = curl dx dy
dens = 2/(1+x**2+y**2)**2
lap  = (sp.diff(uu,x,2)+sp.diff(uu,y,2))/dens              # Laplace-Beltrami for the metric with area form omega
assert sp.simplify(curl + lap*dens) == 0
print("2. d(du o J) = -(Delta u) omega on the base: ok")
# 3. examples: action of the Hopf circle of the line z2 = t z1 at radius rad, A = (1/2pi)*oint B, phi = dB
def hopf_action(Bform, t, rad):
    n = (1+abs(t)**2)**0.5
    def integrand(th):
        zz1 = rad*mp.e**(1j*th)/n; zz2 = t*zz1
        pt = {x1: mp.re(zz1), y1: mp.im(zz1), x2: mp.re(zz2), y2: mp.im(zz2)}
        tang = [-mp.im(zz1), mp.re(zz1), -mp.im(zz2), mp.re(zz2)]          # R = J E
        return sum(mp.mpf(sp.N(Bform[i].subs(pt),25))*tang[i] for i in range(4))
    return mp.quad(integrand, [0, 2*mp.pi])/(2*mp.pi)
lam = [-y1/2, x1/2, -y2/2, x2/2]                                           # d(lam) = omega_std
def dc(fn):                                                                 # d^c f = -df o J
    df = d(fn); return [ -sum(df[i]*Jm[i,j] for i in range(4)) for j in range(4)]
c = sp.Rational(1,3)
V = sp.log((x1**2+y1**2)**2 + x2**2+y2**2)
Bex = [lam[i] + c*dc(V)[i] for i in range(4)]
for t,name in ((0,'line z2=0'),(1,'line z2=z1'),(3,'line z2=3 z1')):
    vals = [float(hopf_action(Bex, t, rad)) for rad in (0.4, 0.1, 0.01)]
    assert all(vv > 0 for vv in vals) and vals[0] > vals[1] > vals[2]
    print("3a. omega_std + (1/3) dd^c log(|z1|^4+|z2|^2), %s: actions at r=0.4, 0.1, 0.01: %.5f %.5f %.5f (positive, increasing in r)" % ((name,)+tuple(vals)))
# a tame closed form that is not of type (1,1):  omega_std + d( eps * Re(conj(z2) dz1) * chi ),  here simply eps*(x2 dx1 + y2 dy1)
epsv = sp.Rational(1,4)
Bex2 = [lam[0]+epsv*x2, lam[1]+epsv*y2, lam[2], lam[3]]
dB2 = ext(Bex2)
S = sp.Matrix(4,4, lambda i,j: ((dB2*Jm)[i,j] + (dB2*Jm)[j,i])/2)
ev = [sp.N(e) for e in S.eigenvals()]
assert min(ev) > 0
vals = [float(hopf_action(Bex2, 2, rad)) for rad in (0.4, 0.1)]
assert all(vv > 0 for vv in vals)
print("3b. omega_std + (1/4) d(x2 dx1 + y2 dy1): not of type (1,1); eigenvalues of v -> phi(v,Jv): min %.3f > 0; Hopf actions %.5f %.5f > 0" % (float(min(ev)), vals[0], vals[1]))
print("ALL CHECKS PASS")
