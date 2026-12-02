"""Spot-check of the R01 native-box computation of SP4-QAF (manuscript Section 6.2).
Independent recomputation with sympy/mpmath; no repository code is used.
Claims checked:
 (a) on the axis b=(0,0,h,0): DG = v^-2 diag(1,1,-(1-h^2)^(-1/2), v/h)
 (b) P^- F_e coefficient = (1 - v/(h sqrt(1-h^2)))/(2 v^4) along (db12-db34)/sqrt2  (so nonzero, negative)
 (c) F_e^2 = rho^-8 * v/(h sqrt(1-h^2)) dX dY dxi deta  everywhere (sign and value)
 (d) coefficient > 81 on U = {|X|,|Y|,|eta|<1/32, 0<xi<5/16}
 (e) explicit primitive A_e formula
"""
import sympy as sp, mpmath as mp, random, itertools
X,Y,xi,eta=sp.symbols('X Y xi eta',real=True)
b=[X,Y,xi,eta]
h=sp.sqrt(xi**2+eta**2); v=sp.asin(h)
y=[X,Y,(v/h)*xi,(v/h)*eta]
rho2=sum(c**2 for c in y)
G=[c/rho2 for c in y]
# beta_1 = (dx12 - dx34)/sqrt2 ; lambda = (1/2) i_E beta
def lam(x):
    # (1/2)(x1 dx2 - x2 dx1 - x3 dx4 + x4 dx3)/sqrt2 -> coefficients on dx1..dx4
    return [-x[1]/(2*sp.sqrt(2)), x[0]/(2*sp.sqrt(2)), x[3]/(2*sp.sqrt(2)), -x[2]/(2*sp.sqrt(2))]
J=sp.Matrix(4,4,lambda i,j: sp.diff(G[i],b[j]))
lamG=lam(G)
A=[sum(lamG[i]*J[i,j] for i in range(4)) for j in range(4)]          # pulled back 1-form
F=sp.Matrix(4,4,lambda i,j: sp.diff(A[j],b[i])-sp.diff(A[i],b[j]))   # F_ij
# numeric evaluators
fF=sp.lambdify(b,F,'mpmath'); fJ=sp.lambdify(b,J,'mpmath'); fA=sp.lambdify(b,A,'mpmath')
mp.mp.dps=40
def pf(Fm):  # Pfaffian: F^F = 2*Pf * d^4b ... F^2 coefficient = 2*(F12F34 - F13F24 + F14F23)
    return 2*(Fm[0,1]*Fm[2,3]-Fm[0,2]*Fm[1,3]+Fm[0,3]*Fm[1,2])
ok=True
# (a),(b) on the axis
for hv in [mp.mpf(1)/8, mp.mpf(1)/64, mp.mpf(1)/5]:
    pt=(mp.mpf(0),mp.mpf(0),hv,mp.mpf('1e-30'))
    Jn=fJ(*pt); vv=mp.asin(hv)
    pred=[1/vv**2,1/vv**2,-1/(vv**2*mp.sqrt(1-hv**2)),1/(vv*hv)]
    da=max(abs(Jn[i,i]-pred[i]) for i in range(4)); off=max(abs(Jn[i,j]) for i in range(4) for j in range(4) if i!=j)
    Fn=fF(*pt)
    # ASD projection in flat coframe db: component along (db12-db34)/sqrt2 is (F12-F34)/sqrt2
    asd=(Fn[0,1]-Fn[2,3])/mp.sqrt(2)
    pred_asd=(1-vv/(hv*mp.sqrt(1-hv**2)))/(2*vv**4)
    # other ASD components
    o1=(Fn[0,2]+Fn[1,3])/mp.sqrt(2); o2=(Fn[0,3]-Fn[1,2])/mp.sqrt(2)
    print('axis h=%s: diag err %.2e, offdiag %.2e, ASD coeff %s (pred %s), other ASD %.1e %.1e'%(mp.nstr(hv,5),da,off,mp.nstr(asd,12),mp.nstr(pred_asd,12),abs(o1),abs(o2)))
    ok &= da<1e-20 and off<1e-20 and abs(asd-pred_asd)<1e-15*abs(pred_asd)+1e-20 and asd<0
# (c) F^2 coefficient formula at random points of U
random.seed(1)
mn=mp.inf
for _ in range(400):
    pt=tuple(mp.mpf(random.uniform(-1,1))/32 for _ in range(2))+(mp.mpf(random.uniform(1e-3,5/16)),mp.mpf(random.uniform(-1,1))/32)
    Fn=fF(*pt); hv=mp.sqrt(pt[2]**2+pt[3]**2); vv=mp.asin(hv)
    r2=pt[0]**2+pt[1]**2+vv**2
    pred=r2**-4*vv/(hv*mp.sqrt(1-hv**2))
    val=pf(Fn)
    ok &= abs(val-pred)<1e-18*abs(pred)
    mn=min(mn,val)
print('F^2 coefficient formula verified at 400 random points of U; min sampled value', mp.nstr(mn,8))
# (d) rigorous-ish lower bound on closure of U: coefficient >= rho^-8 (since v/(h sqrt(1-h^2))>=1), rho^2 <= 2/32^2 + asin(sqrt((5/16)^2+(1/32)^2))^2
hmax=mp.sqrt(mp.mpf(25)/256+mp.mpf(1)/1024); rho2max=mp.mpf(2)/1024+mp.asin(hmax)**2
print('sup rho^2 on U =',mp.nstr(rho2max,10),' => coefficient >=',mp.nstr(rho2max**-4,10),'(claim: >81)')
ok &= rho2max**-4>81
# (e) explicit primitive
vsym=sp.asin(sp.sqrt(xi**2+eta**2));
Aexp=[-Y,X,(vsym/h)**2*eta,-(vsym/h)**2*xi]
Aexp=[c/(2*sp.sqrt(2)*rho2**2) for c in Aexp]
fAe=sp.lambdify(b,Aexp,'mpmath')
err=0
for _ in range(50):
    pt=tuple(mp.mpf(random.uniform(-1,1))/32 for _ in range(2))+(mp.mpf(random.uniform(1e-3,5/16)),mp.mpf(random.uniform(-1,1))/32)
    a1=fA(*pt); a2=fAe(*pt); err=max(err,max(abs(a1[i]-a2[i]) for i in range(4)))
print('explicit primitive A_e matches pullback: max err %.2e'%err); ok &= err<1e-25
print('ALL CHECKS PASS' if ok else 'SOME CHECK FAILED')
