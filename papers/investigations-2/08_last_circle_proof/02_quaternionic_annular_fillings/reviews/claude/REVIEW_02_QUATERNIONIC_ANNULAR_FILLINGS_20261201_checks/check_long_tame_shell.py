"""Numerical check of the 'long tame shell' filling construction (new Proposition, 1 Dec 2026).

Setting: R^4 = C^2 with constant complex structure J0, radial coordinate r. On a shell r_a <= r <= r_b
an exact 2-form F = dA_full is given with   c|v|^2 <= F(v,J0 v),  |F(u,v)| <= C|u||v|.
Construction tested (exactly the one in the note):
   A_b  = radial-gauge primitive based on the inner sphere (no dr component),
   F'   = d(eta A_b) + delta d(psi lambda_0) = eta F + eta' dr^A_b + delta psi omega_0 + delta psi' dr^lambda_0
with eta: 0 -> 1 on [r4,r5] (log-linear, smoothed), psi: 1 -> 0 on [r2,2 r2], r5 <= r2, delta = c/4.
Claim: F'(v,J0 v) > 0 for all v != 0 at every point of the ball r <= r_b, F' = F for r >= 2 r2,
F' = delta*omega_0 for r <= r4.
The script builds a random J0-tame F with a prescribed dilatation, measures (c,C), sets the radii from the
formulas of the proposition, and samples the minimum eigenvalue of the symmetric form v -> F'(v,J0 v).
It also reports the measured alpha (lower bound of A_b(J0 d_r)/r) and beta (upper bound of |A_b(u)|/(r|u|)).
The inner-sphere primitive used here is the Poincare primitive plus an exact term of size 2.5 r_a C, so its
sup norm is below the bound pi r_a C of the manuscript's Lemma 3.1 and it is not the most favourable choice.
alpha and beta are measured and compared with the a-priori values 3c/8 and 0.6 C of the proposition.
"""
import numpy as np
rng=np.random.default_rng(20261201)
J0=np.array([[0,-1,0,0],[1,0,0,0],[0,0,0,-1],[0,0,1,0]],float)   # J0 e1=e2, J0 e3=e4
W0=np.zeros((4,4)); W0[0,1]=1; W0[1,0]=-1; W0[2,3]=1; W0[3,2]=-1   # omega_0(u,v)=u^T W0 v ; omega_0(v,J0v)=|v|^2
assert np.allclose(np.einsum('ij,jk->ik',W0,J0),np.eye(4))
# random exact perturbation: beta_form = sum_m a_m cos(k_m.x+ph_m) e_m  (1-form), F = omega_0 + d beta_form
M=72
KAP=np.exp(rng.uniform(np.log(0.5),np.log(1e10),M))                    # wave numbers on all scales 0.5 .. 1e10
DIR=rng.normal(size=(M,4)); DIR/=np.linalg.norm(DIR,axis=1)[:,None]
K=DIR*KAP[:,None]
E=rng.normal(size=(M,4))/KAP[:,None]; PH=rng.uniform(0,2*np.pi,M)       # amplitude ~1/|k| so that every scale contributes O(1) to d(beta)
def raw_dbeta(x):   # x: (N,4) -> (N,4,4) antisymmetric matrix of d(beta)
    ph=x@K.T+PH                           # (N,M)
    s=-np.sin(ph)                          # derivative of cos
    # d(beta)_{ij} = d_i beta_j - d_j beta_i ; beta_j = sum_m cos(ph_m) E_mj ; d_i beta_j = sum_m s_m K_mi E_mj
    G=np.einsum('nm,mi,mj->nij',s,K,E)
    return G-np.transpose(G,(0,2,1))
def raw_beta(x):
    ph=x@K.T+PH
    return np.cos(ph)@E
# scale the perturbation to reach a target dilatation
def sym_min_max(Fm):       # Fm (N,4,4) antisym: v->F(v,J0v) = v^T Fm J0 v ; symmetric part
    S=np.einsum('nij,jk->nik',Fm,J0); S=0.5*(S+np.transpose(S,(0,2,1)))
    ev=np.linalg.eigvalsh(S); op=np.linalg.norm(Fm,2,axis=(1,2))
    return ev[:,0],op
def sample_shell(n,ra,rb):
    d=rng.normal(size=(n,4)); d/=np.linalg.norm(d,axis=1)[:,None]
    r=np.exp(rng.uniform(np.log(ra),np.log(rb),n))
    return d*r[:,None]
def run(target_lam, verbose=True):
    # find amplitude eps with measured C/c ~ target on a big region
    xs=sample_shell(200000,1e-4,1.0)
    D=raw_dbeta(xs)
    lo,hi=0.0,1.0
    def meas(eps):
        mn,op=sym_min_max(W0[None]+eps*D); return mn.min(),op.max()
    # increase eps until dilatation hits target (keeping c>0)
    for _ in range(60):
        mid=0.5*(lo+hi); c,C=meas(mid)
        if c<=0 or C/c>target_lam: hi=mid
        else: lo=mid
    eps=lo; c,C=meas(eps); c*=0.97; C*=1.03     # safety margins for unsampled points
    Lam=C/c
    F =lambda x: W0[None]+eps*raw_dbeta(x)
    Afull=lambda x: 0.5*np.einsum('ni,ij->nj',x,W0)+eps*raw_beta(x)   # lambda_0 = (1/2) i_E omega_0 : (lambda_0)_j = (1/2) x_i W0_ij
    # radii from the proposition
    N1=np.sqrt(4*(1+2*np.pi*Lam)); delta=c/4
    r_b=1.0; r2=0.4*r_b; r5=r2
    # measured alpha, beta on [r4,r5] are needed for the eta-slope rule; first use the a-priori length 2.1 Lam^2
    r4=r5*np.exp(-2.1*Lam**2); r_a=r4/N1
    def prim_pair(a,ph,r_hi,r_lo):   # int_{r_lo}^{r_hi} s sin(a s+ph) ds, stable for small |a r_hi|
        big=np.abs(a*r_hi)>1e-2
        ab=np.where(big,a,1.0)
        ex=lambda s_: (np.sin(ab*s_+ph)-ab*s_*np.cos(ab*s_+ph))/ab**2
        def ser(s_):
            z=a*s_
            return s_**2*(np.sin(ph)*(0.5-z**2/8+z**4/144)+np.cos(ph)*(z/3-z**3/30+z**5/840))
        return np.where(big,ex(r_hi)-ex(r_lo),ser(r_hi)-ser(r_lo))
    u_dir=np.array([0.3,-0.5,0.7,0.4]); u_dir/=np.linalg.norm(u_dir); gam=2.5
    def A_b(x):      # (N,4) -> (N,4) covector ; radial-gauge primitive on the shell, based at the inner sphere r_a.
        # inner-sphere primitive a = (Poincare primitive restricted to S_{r_a}) + d_S(gam*C*r_a*(u.x)),
        # an admissible primitive of F|S_{r_a} with sup norm <= (1/2+gam) r_a C < pi r_a C (the bound of Lemma 3.1).
        r=np.linalg.norm(x,axis=1); xh=x/r[:,None]
        out=(r/2)[:,None]*np.einsum('ni,ij->nj',xh,W0)                          # omega_0 part of (1/r) int_0^r s F(xh,.) ds
        a=xh@K.T; Ex=xh@E.T
        I=prim_pair(a,PH[None,:],r[:,None],np.zeros_like(r)[:,None])            # int_0^r s sin(a s+ph) ds
        coef=-eps*I/r[:,None]
        out+=np.einsum('nm,nm,mj->nj',coef,a,E)-np.einsum('nm,nm,mj->nj',coef,Ex,K)
        ut=u_dir[None,:]-(xh@u_dir)[:,None]*xh
        out+=(gam*C*r_a**2/r)[:,None]*ut
        return out
    # eta, psi profiles
    def smoothstep(t):   # C^infty step 0->1 on [0,1]
        t=np.clip(t,0,1); a=np.where(t>0,np.exp(-1/np.maximum(t,1e-300)),0.0); b=np.where(t<1,np.exp(-1/np.maximum(1-t,1e-300)),0.0)
        return a/(a+b)
    def dsmoothstep(t,h=1e-6): return (smoothstep(t+h)-smoothstep(t-h))/(2*h)
    L=np.log(r5/r4)
    # log-linear ramp with flat C^infty ends: eta = S(u), u=log(r/r4)/L, S = integral of a plateau bump (max slope 1/(1-2e))
    e=0.02
    def S(u):
        u=np.clip(u,0,1)
        # piecewise: smooth start on [0,2e], linear, smooth end ; built from smoothstep-blended slope
        # slope profile g(u)=smoothstep(u/(2e)) for u<2e, 1 in the middle, smoothstep((1-u)/(2e)) near 1 ; normalise numerically
        return np.interp(u,Sgrid_u,Sgrid_v)
    uu=np.linspace(0,1,200001); gprof=np.minimum(smoothstep(uu/(2*e)),smoothstep((1-uu)/(2*e)))
    cum=np.concatenate([[0],np.cumsum(0.5*(gprof[1:]+gprof[:-1])*np.diff(uu))]); Sgrid_u=uu; Sgrid_v=cum/cum[-1]; slope_max=1.0/cum[-1]
    def eta(r):  return S(np.log(r/r4)/L)*(r>r4)
    def deta(r):                                        # d eta/dr
        u=np.log(r/r4)/L
        g=np.interp(np.clip(u,0,1),uu,gprof)/cum[-1]
        return np.where((u>0)&(u<1), g/(L*r), 0.0)
    def psi(r):  return 1.0-smoothstep((r-r2)/r2)
    def dpsi(r,h=1e-7): return -(dsmoothstep((r-r2)/r2))/r2
    lam0=lambda x: 0.5*np.einsum('ni,ij->nj',x,W0)
    def Fprime(x):
        r=np.linalg.norm(x,axis=1); xh=x/r[:,None]
        et,det,ps,dps=eta(r),deta(r),psi(r),dpsi(r)
        Ab=A_b(x); l0=lam0(x)
        wedge=lambda a,b_: np.einsum('ni,nj->nij',a,b_)-np.einsum('ni,nj->nji',a,b_)
        return et[:,None,None]*F(x)+det[:,None,None]*wedge(xh,Ab)+delta*ps[:,None,None]*W0[None]+(delta*dps)[:,None,None]*wedge(xh,l0)
    # sample: dense in log r over [r4/3, r_b], plus many directions
    n=120000
    xs=sample_shell(n,r4/3,r_b)
    mn,_=sym_min_max(Fprime(xs))
    # alpha, beta measured on [r4, r5]
    xt=sample_shell(40000,r4,r5); rt=np.linalg.norm(xt,axis=1); xht=xt/rt[:,None]
    Ab=A_b(xt); Jdr=np.einsum('ij,nj->ni',J0,xht)
    alpha=(np.einsum('ni,ni->n',Ab,Jdr)/rt).min()
    beta=(np.linalg.norm(Ab-np.einsum('ni,ni->n',Ab,xht)[:,None]*xht,axis=1)/rt).max()
    # outer agreement and inner constant
    xo=sample_shell(2000,2*r2*1.0000001,r_b); xi=sample_shell(2000,r4/3,r4*0.999999)
    agree_out=np.abs(Fprime(xo)-F(xo)).max() if len(xo) else 0.0
    agree_in=np.abs(Fprime(xi)-delta*W0[None]).max()
    res=dict(eps=eps,c=c,C=C,Lam=Lam,r_a=r_a,r4=r4,r5=r5,r2=r2,log_ratio=np.log(r_b/r_a),min_eig=mn.min(),alpha=alpha,beta=beta,
             slope_rule_lhs=slope_max/L, slope_rule_rhs=2*alpha*delta/beta**2, agree_out=agree_out,agree_in=agree_in,delta=delta)
    if verbose:
        print('target Lam %.2f: eps=%.4f c=%.4f C=%.4f Lam=%.3f | log(r_b/r_a)=%.2f (bound %.2f) | alpha/c=%.3f (>=0.375 a priori) beta/C=%.3f (<0.6)'%(
              target_lam,eps,c,C,Lam,res['log_ratio'],0.5*np.log(4*(1+2*np.pi*Lam))+2.1*Lam**2+np.log(2.5),alpha/c,beta/C))
        print('    eta slope rule: max r*eta\' = %.4f  <  2 alpha delta/beta^2 = %.4f : %s'%(res['slope_rule_lhs'],res['slope_rule_rhs'],res['slope_rule_lhs']<res['slope_rule_rhs']))
        print('    min eigenvalue of sym(F\' J0) over %d samples = %.5f  (delta=%.5f) ; F\'=F outside: %.1e ; F\'=delta*omega_0 inside: %.1e'%(n,mn.min(),delta,agree_out,agree_in))
    return res
# a-priori constants of the proposition (exact arithmetic where possible)
import math
def apriori(Lam):
    N1sq=4*(1+2*math.pi*Lam)
    alpha_over_c=0.5-(0.5+math.pi*Lam)/N1sq            # = 3/8 exactly
    beta_over_C=0.5+(math.pi-0.5)/N1sq                  # <= 0.5907 < 0.6 since N1sq >= 4(1+2 pi)
    rule=2*alpha_over_c*0.25/(0.6**2)/Lam**2            # 2 alpha delta / beta^2 with delta=c/4, beta=0.6C
    ramp=(1/(1-0.02))/(2.1*Lam**2)                      # max r*eta' of the ramp used (plateau fraction 1-2e, e=0.02)
    return alpha_over_c,beta_over_C,rule,ramp
ok=True
for Lam in [1.0,1.5,3.0,10.0,100.0]:
    a_,b_,rule,ramp=apriori(Lam)
    good=abs(a_-0.375)<1e-12 and b_<0.6 and ramp<rule
    print('a-priori constants, Lam=%6.1f: alpha/c=%.4f beta/C=%.4f  ramp %.5f < rule %.5f : %s'%(Lam,a_,b_,ramp,rule,good)); ok&=good
for lam in [1.3,2.0,3.0]:
    r=run(lam)
    ok &= r['min_eig']>0 and r['slope_rule_lhs']<r['slope_rule_rhs'] and r['agree_out']<1e-9 and r['agree_in']<1e-9
print('ALL CHECKS PASS' if ok else 'SOME CHECK FAILED')
