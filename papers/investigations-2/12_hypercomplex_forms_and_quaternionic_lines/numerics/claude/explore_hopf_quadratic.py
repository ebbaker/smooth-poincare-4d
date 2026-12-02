#!/usr/bin/env python3
"""Exploration for round R02 of SP4-HCX (not part of the check script; needs numpy and scipy).

It samples closed self-dual forms on flat quaternionic space with homogeneous quadratic coefficients,
f(x) = sum_m A_m (x e_m conj x) with A_m trace-free symmetric (15 parameters), decides by sampling and
local minimization whether f has a zero on the unit sphere, and for those without a zero computes the
Hopf invariant of f/|f| by the Whitehead integral in radial gauge on a stereographic chart.  The integral
is calibrated on four maps with known invariants.

This is a search, not a proof.  Three kinds of samples are drawn in turn: general Gaussian matrices
(mode 0), perturbations of the forms A(x a conj x) (mode 1), and forms with two nonzero matrices (mode 2).
Most forms without zeros come from modes 1 and 2.

Run:  PYTHONDONTWRITEBYTECODE=1 python3 -B explore_hopf_quadratic.py <number of samples> <seed>
Recorded runs: 45 samples with seed 20261202 and 420 samples with seed 777.
"""
import sys, time
import numpy as np
from scipy.optimize import minimize

def qmul(p, q):
    a0, a1, a2, a3 = p[..., 0], p[..., 1], p[..., 2], p[..., 3]
    b0, b1, b2, b3 = q[..., 0], q[..., 1], q[..., 2], q[..., 3]
    return np.stack([a0*b0 - a1*b1 - a2*b2 - a3*b3,
                     a0*b1 + a1*b0 + a2*b3 - a3*b2,
                     a0*b2 - a1*b3 + a2*b0 + a3*b1,
                     a0*b3 + a1*b2 - a2*b1 + a3*b0], axis=-1)

def qconj(p):
    return p * np.array([1.0, -1.0, -1.0, -1.0])

E = np.eye(4)

def rot_cols(x):
    """columns x e_m conj(x) (imaginary parts), shape (...,3,3): [..., :, m]"""
    cols = []
    for m in (1, 2, 3):
        em = np.broadcast_to(E[m], x.shape)
        cols.append(qmul(qmul(x, em), qconj(x))[..., 1:])
    return np.stack(cols, axis=-1)

def make_f(Amats):
    """Amats: (3,3,3) array, Amats[m] = A_m ; f(x) = sum_m A_m (x e_m conj x)"""
    def f(x):
        R = rot_cols(x)                       # (...,3,3) columns
        return np.einsum('mij,...jm->...i', Amats, R)
    return f

def sphere_point(X):
    r2 = np.sum(X*X, axis=-1, keepdims=True)
    return np.concatenate([(r2 - 1)/(r2 + 1), 2*X/(r2 + 1)], axis=-1)

def unit(v):
    return v/np.linalg.norm(v, axis=-1, keepdims=True)

def hopf_invariant(f, ndir_theta=36, ndir_phi=72, nrad=360):
    # directions: Gauss-Legendre in cos(theta), uniform in phi
    ct, wt = np.polynomial.legendre.leggauss(ndir_theta)
    ph = (np.arange(ndir_phi) + 0.5)*2*np.pi/ndir_phi
    CT, PH = np.meshgrid(ct, ph, indexing='ij')
    ST = np.sqrt(1 - CT**2)
    e = np.stack([ST*np.cos(PH), ST*np.sin(PH), CT], axis=-1).reshape(-1, 3)   # (D,3)
    wdir = (np.repeat(wt, ndir_phi)*2*np.pi/ndir_phi)                           # (D,)
    s = (np.arange(nrad) + 0.5)*(np.pi/2)/nrad
    r = np.tan(s); dr = (np.pi/2)/nrad/np.cos(s)**2                             # (R,)
    X = e[:, None, :]*r[None, :, None]                                          # (D,R,3)
    def n_at(Y):
        return unit(f(sphere_point(Y)))
    h = 1e-5*(1 + r)[None, :, None]
    d = []
    for j in range(3):
        ej = np.zeros(3); ej[j] = 1.0
        d.append((n_at(X + h*ej) - n_at(X - h*ej))/(2*h))
    n0 = n_at(X)
    B = np.stack([np.einsum('...i,...i', n0, np.cross(d[1], d[2])),
                  np.einsum('...i,...i', n0, np.cross(d[2], d[0])),
                  np.einsum('...i,...i', n0, np.cross(d[0], d[1]))], axis=-1)    # (D,R,3)
    # C(r) = int_0^r s B(s e) ds  (midpoint cumulative: half cell at the end point)
    w = (r*dr)[None, :, None]*B
    C = np.cumsum(w, axis=1) - 0.5*w
    integrand = np.einsum('dri,dri->dr', np.cross(C, np.broadcast_to(e[:, None, :], C.shape)), B)*(r*dr)[None, :]
    total = np.sum(integrand*wdir[:, None])
    return total/(16*np.pi**2), n0, B

def min_ratio(f, rng, ngrid=40000, nloc=8):
    x = unit(rng.normal(size=(ngrid, 4)))
    v = np.linalg.norm(f(x), axis=-1)
    vmax = v.max()
    idx = np.argsort(v)[:nloc]
    best = v.min()
    for i in idx:
        res = minimize(lambda y: float(np.sum(f(unit(y[None, :]))[0]**2)), x[i], method='BFGS', options={'gtol': 1e-12})
        best = min(best, np.sqrt(max(res.fun, 0.0)))
    return best/vmax

def sym_traceless(rng):
    M = rng.normal(size=(3, 3)); M = (M + M.T)/2
    return M - np.trace(M)/3*np.eye(3)

if __name__ == '__main__':
    rng = np.random.default_rng(int(sys.argv[2]) if len(sys.argv) > 2 else 20261202)
    i_ = np.array([0, 1.0, 0, 0])
    hopf = lambda x: qmul(qmul(x, np.broadcast_to(i_, x.shape)), qconj(x))[..., 1:]
    anti = lambda x: qmul(qmul(qconj(x), np.broadcast_to(i_, x.shape)), x)[..., 1:]
    sq = lambda x: hopf(qmul(x, x))
    const = lambda x: hopf(x)*0 + np.array([1.0, 0.2, 0.1]) + 0.3*x[..., 1:]
    t0 = time.time()
    raw = {}
    for name, fn in (('x i xbar', hopf), ('xbar i x', anti), ('x^2 i xbar^2', sq), ('near-constant', const)):
        raw[name] = hopf_invariant(fn)[0]
        print(f'calibration {name:14s} raw integral {raw[name]:+.4f}')
    sign = 1.0/raw['x i xbar']
    print('normalising factor (should be +-1):', f'{sign:+.4f}', f'time {time.time()-t0:.1f}s')
    A = np.diag([2.0, -1.0, -1.0])
    Am = np.zeros((3, 3, 3)); Am[0] = A
    print('A=diag(2,-1,-1) o Hopf: H =', f'{sign*hopf_invariant(make_f(Am))[0]:+.4f}')
    nsamp = int(sys.argv[1]) if len(sys.argv) > 1 else 60
    stats = {}
    kept = 0
    for trial in range(nsamp):
        mode = trial % 3
        if mode == 0:
            Am = np.stack([sym_traceless(rng) for _ in range(3)])
        elif mode == 1:   # rank-one in m plus a perturbation
            a = rng.normal(size=3); S = sym_traceless(rng)
            Am = np.stack([a[m]*S for m in range(3)]) + 0.35*np.stack([sym_traceless(rng) for _ in range(3)])
        else:             # two-term
            Am = np.stack([sym_traceless(rng), sym_traceless(rng), 0*np.eye(3)])
        f = make_f(Am)
        mr = min_ratio(f, rng)
        if mr < 1e-3:
            stats['has zero'] = stats.get('has zero', 0) + 1
            continue
        H = sign*hopf_invariant(f)[0]
        kept += 1
        key = f'H={int(round(H)):+d}' if abs(H - round(H)) < 0.15 else f'unclear({H:+.2f}, minratio {mr:.3f})'
        stats[key] = stats.get(key, 0) + 1
        print(f'trial {trial:3d} mode {mode} min|f|/max|f| = {mr:.4f}  H = {H:+.4f}')
    print('summary:', stats, f'time {time.time()-t0:.1f}s')
