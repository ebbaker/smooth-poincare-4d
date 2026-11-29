# NSV-E39 · Compact response and flux propagation replay

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance by a non-author of [E31](../notes/E31_SOURCE_AND_RESPONSE.md), [E33](../notes/E33_CONNECTED_GRAM.md), [E34](../notes/E34_SHORTER_PROPAGATION.md), [E38](../notes/E38_THREE_MODE_RESPONSE.md) and [E41](../notes/E41_SHIFTED_BRIDGE.md). The bounded E39 packet designates GPT-6.2 Sol at ultra effort. Actual serving variant and effort unavailable. Checkout base `7d7a0b949290`. Reviewed working input SHA-256 prefixes in the same order are `0897aac19e4d`, `69e6d2feaf6d`, `13b8f8957512`, `f5d5c92c9f87` and `ff6c3426478a`. The original smooth Riemannian compact background \(Y\) restores only the second cradle, with its original coordinate framing, orientation, reflected puncture, pole and residue \(u_1\). The replay uses the [frozen packet](../research-progress/handoffs/REQUEST_R17_R18_20261129.md), [E07 signed atlas](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) and [B11 trial and end](../notes/B11_WIDER_PHYSICAL_FACE.md). The numeric reconstruction below uses separate code, centered logarithm expansions and rational quadrature.

## Source, response and sign

Let \(a_P=dX\wedge dY\) and \(a_S=\sin\phi\,d\phi\wedge d\vartheta\), with \(a_P\wedge a_S\) positive. The parallel forms \(\omega_\pm=(a_P\pm a_S)/\sqrt2\) have unit norm. On the B11 support the compact scalar is \(Q=|q|^2/4\). The nonnegative Laplacian gives \(\Delta(Q\omega_-)=-\omega_-\), and \(dA^0\wedge\omega_-=-\langle P^-dA^0,\omega_-\rangle\,dV\). Stokes on the punctured ball has only an inner boundary. In positive compact coordinates, write \(L=y_1dy_2-y_2dy_1\), \(M=y_3dy_4-y_4dy_3\) and \(E=\sum y_j\partial_{y_j}\). Inversion of the original \(u_1\) primitive gives the leading expression \((L-M)/(2\sqrt2\rho^4)\) with \(O(\rho^{-1})\) compact-coordinate remainder. Its wedge with \(\omega_-\) is \(-\iota_Edy^{1234}/(4\rho^4)+O(\rho^{-1})\). The inner orientation reverses the sign of the Euclidean sphere integral. The remainder is \(O(\rho^2)\) after integration. The pairing is therefore \(b=\pi^2/2\). This uses the convergent residual pairing and Stokes on smooth annuli.

On the cradle neighborhood, \(f=Q+\log(1+\cos\phi)\). Parallelness gives \(d^*(f\omega_-)=-\iota_{\nabla f}\omega_-\). The gradient in the spherical factor has radial coefficient \(-\sin\phi/(1+\cos\phi)\). Thus the response primitive is \(\sqrt2[(X\,dY-Y\,dX)/2+(1-\cos\phi)d\vartheta]\), with curvature \(e_0=2\omega_+\). The sphere derivative has positive sign. The ASD projection of the full compact response is \(-\Delta(f\omega_-)\), by \(d^*\sigma=*d\sigma\) and \(\Delta\sigma=2P^-dd^*\sigma\) for ASD \(\sigma\).

The original mark is \(q=c_2(t)+a(n_1,n_2)\), \(\phi=2\pi/3+a n_3\), \(\vartheta=2\pi t\), \(a=19/256\). In transverse Cartesian coordinates \(\mathbf y=a n\) at the boundary, the oriented volume is \(2\pi\sin(2\pi/3+y_3)d^3\mathbf y\wedge dt\). With radial outward normal, this gives \(dt\wedge dA_n\) on the marked \(T\). Integrating transverse disk sections gives
\[
 F_0=4\operatorname{Vol}(W)
     =16\sqrt3\pi^2\int_0^a u\sin u\,du
     =16\sqrt3\pi^2(\sin a-a\cos a).
\]
Stokes gives the same outward helicity on the actual \(T\). The certified interval for \(F_0\) is \((.03725295784872,.03725295784876)\). The seven letters have signed sum \(-1\) in the planar period at fixed \(n\), so the unshifted primitive has longitude \(\sqrt2\pi[1-2\cos(2\pi/3+a n_3)]\). A period shift sets it to zero on the equatorial fibre and preserves the helicity. These signs and normalizations agree with E31.

## Mask geometry and exact controls

The quintic step convolved with the scaled probability kernel is smooth and flat at its two ends and retains those ends exactly. On \(\rho\le.7\), the planar clearance to either hole center is at least .3 and \(\cos\phi\ge1-.7^2/2>3/4\). Thus the north mode is \(Q\) on a neighborhood of the full source. The thickened circle footprints have \(|q|\le2+5/64<17/8\) and distance at least \(1-5/64\) from both hole centers, so the planar mask is one there. The squared distance of \(c_v=(0,13/20)\) from either circle center is \(569/400\). Direct comparison with \((1+3/50+5/64)^2\) verifies that the window misses both thickened footprints. The planar support clears the free-face rounding. The first latitude band has \(2/5<x<3/5\) and scalar \(VQ\) only. The second band has \(-3/5<x<-2/5\) and the required south profile \(Q+\log(1+x)\) in the footprints. The log cutoff is flat and separated from \(x=-1\). These strict inequalities give open neighborhoods for all zero extensions and local formulae. The northern and southern support slices contain their full common planar support up to a zero set with empty interior. Across the intervening band the window joins them. The path at \(q=c_v\) to \(x=1/5\), then on that latitude to \(q=(2,0)\), then to \(x=-1/2\), can be taken in the positive set. This verifies both the connected support and the local source/cradle hypotheses.

Use \(f_N=PQ\alpha\), \(f_B=VQ\gamma\), and \(f_S=P\beta(Q+\log(1+x))\). The northern and southern Laplacians have disjoint latitude supports. For the unshifted bridge, an independent way to see \(G_{BS}=0\) is to restrict the pairing to the window, where \(P=1\). The southern Laplacian vanishes where \(\beta=1\), since \(\Delta_pQ=-1\) and \(\Delta_s\log(1+x)=1\). It vanishes wherever \(\beta=0\) with its jets. On the only remaining overlap, \([-2/5,2/5]\), \(\gamma=1\), the bridge Laplacian is \(\Delta_p(VQ)\), and the southern Laplacian has the form \(Q\Delta_s\beta\) plus a planar constant. The constant pairs to zero against \(\int\Delta_p(VQ)\). The \(Q\) term integrates to zero in \(x\) because the boundary values of \((1-x^2)\beta'\) vanish. These equalities use the actual smooth steps. The shifted term \(\beta(1-\beta)\) is disjoint from the northern mode and vanishes with all derivatives where \(\beta\) is zero or one. The window itself vanishes near the cradle footprint. This preserves the north coupling, the source vector, the boundary value of the bridge and the first latitude mask.

## Independent integration and interval solve

The replay evaluates the planar quadratic-jet pairings by rational closed Newton–Cotes on each radial-squared piece at order 18. The azimuthal average of the linear modes uses \(|c|^2t/2\). For the angular pieces it integrates the product-Laplacian pairings directly, via
\[
 L^p_{ij}s_i s_j+D^p_{ij}(s_i\Delta_s s_j+\Delta_s s_i\,s_j)
 +M^p_{ij}\Delta_s s_i\Delta_s s_j.
\]
The angular quadrature is exact on each slab polynomial through degree 108. The model log is expanded to degree 46 about the midpoint of each slab where it is used, with the constant evaluated by 65 terms of the arctanh series. This differs from the degree-150 global Taylor/antiderivative evaluator. The quadrature weights come from integrating the rational Lagrange polynomials. Every product integral before including \(2\pi^2\) is rational.

For \(z=(x-m)/(1+m)\) on the relevant slabs one has \(|z|\le2/5\) and \(1+m\ge3/10\). The constant-series tail uses \(|(m)/(2+m)|\le7/13\). The first and second derivative remainder bounds follow from geometric sums on this fixed interval. Multiplying by the masks and applying the product Laplacian gives the norm error below \(3.341\cdot10^{-14}\) from the centered log. For smoothing, the affine convolution argument moves \(u\) by at most \(4\eta\). Bounds \(2,15,60\) for \(|h'|,|h''|\) and the Lipschitz constant of \(h''\) give changes in the three jets of at most \(8\eta,128\eta,1200\eta\). The smallest planar squared-radius width is \(2/625\), the active squared radius is at most 16, and no two planar masks vary at the same point. With \(|Q|\le4\) and \(|\nabla Q|\le2\), each planar factor has \(|\delta\Delta_p P_i|\le4\cdot10^{10}\eta\), \(|\delta P_i|\le32\eta\), and \(|\Delta_p P_i|\le10^9\). For the angular factors the minimal step width \(1/10\) is sufficient. In the shift, differentiating \(w(1-w)\) bounds the extra second derivative error by \(246400\eta\) using \(|\beta'|\le20,|\beta''|\le1500\). Including \(\gamma\) gives \(|\delta\Delta_s(\gamma+\beta(1-\beta))|\le4\cdot10^5\eta\). The log and two derivatives are bounded on support by \(2,5,25\). The product rule, at most two product terms per mode, and the volume square-root bound \(26\) then give the smoothing allowance \(2\cdot10^{13}\eta\) per mode. Each model Laplacian norm is below 2000. Thus the product-entry change is bounded by \(2000(d_i+d_j)+d_id_j\), where \(d_i\) is the total norm allowance for mode \(i\).

The independent exact-rational intervals lie within the six reported Gram entry boxes for each experiment. They also lie inside the E33 interval \((2128950.2365602,2128950.2365611)\) for the sum response and inside its slab intervals. The following rounded centers describe the solves. The zero entries and zero unshifted south/flux are exact.

| Quantity | Original bridge | Shifted bridge |
| --- | ---: | ---: |
| \(G_{NN}\) | \(774718.009119629\) | \(774718.009119629\) |
| \(G_{NB}\) | \(-.634256160109\) | \(-.634256160109\) |
| \(G_{NS}\) | \(0\) | \(0\) |
| \(G_{BB}\) | \(10418.018562809\) | \(12186.702800270\) |
| \(G_{BS}\) | \(0\) | \(-.182177258376\) |
| \(G_{SS}\) | \(1343815.477390534\) | \(1343815.477390534\) |
| \(z_N\) | \(6.3698044226420\cdot10^{-6}\) | \(6.3698044225960\cdot10^{-6}\) |
| \(z_B\) | \(3.8779808937675\cdot10^{-10}\) | \(3.3151605975312\cdot10^{-10}\) |
| \(z_S\) | \(0\) | \(4.4942693315746\cdot10^{-17}\) |
| Squared residual decrease | \(.00003143372488189315\) | \(.00003143372488166576\) |
| Center helicity | \(0\) | \(7.5245226070\cdot10^{-35}\) |

Both matrices are SPD by positive Schur pivots. Deleting the bridge leaves diagonal north and south entries and hence \(z_S=0\). For the shifted bridge, interval arithmetic on the Schur formula verifies a strict gain over north alone, and a strict gain of order \(2.7143\cdot10^{-27}\) over using north and that shifted bridge alone. Its total decrease in the residual ceiling is strictly smaller than with the original bridge. The new positive south amplitude and flux are the discriminating observations.

For the exact-end trial the only restored correction near \(p\) is the northern primitive \(z_N(X\,dY-Y\,dX)/\sqrt2\). Setting it to zero inside \(\rho=2^{-80}\) costs at most \(80|z_N|2^{-160}\) in ASD norm, by a flat cutoff over the next radial interval and the product volume bound. The cradle response is unchanged. Applying the B10 chiral identity to this same-residue trial with the B11 squared residual ceiling gives
\[
 \sqrt{F_o}\le \sqrt{z_S^2 F_0}
       +\sqrt{21.886-bz_N+\text{end cost in squared energy}} .
\]
The independently enclosed upper bounds are strictly below \(21.88596856627511811\) for E38 and \(21.88596856627511842\) for E41. Exact-end cutoff cost is included in the calculation. The error radius for either center is still much larger than its restored curvature norm. The upper bound transfers to the true restored field. The center's cap ratio does not transfer through this estimate. [B10 identity](../notes/B10_COLLAR_CURRENT_AND_TRACE_ENCLOSURE.md#both-energies-of-the-same-trace)

## Short propagation to the same restored trace

I obtain the E34 lower bound using \(a_1=1/64\), \(\rho_0=33/512\), and \(a_2=1/32\). On the initial product ball, the Euclidean bound on the planar distance and the spherical latitude difference gives \(|q|^2/\rho^2\le64/1089\) and \(\rho\le41/512\). For the plane coefficient \(k=\rho^{-4}+(\rho^{-2}+\phi^2\rho^{-4})/12\) in (2\sqrt2 A_*) in compact coordinates, \((2+q\cdot\nabla_q)k\ge2\rho^{-4}(1-128/1089)\). B11's cutoff obeys \(1-\chi<10^{-3}\), \(q\cdot\nabla_q\chi>-10^{-3}\) there. The resulting planar moment for \(dA^0\), divided by the square root of ball volume, exceeds \(8\). The full-curvature error is below \(\sqrt{44}\) by Stokes and the \(\sqrt{22}\) ASD residual bound. Thus the unit planar contraction \(f\) of the true field has initial squared \(L^2\) energy greater than 1. Harmonicity of that contraction follows on the product balls because the parallel planar area is in the kernel of the Hodge curvature endomorphism.

Take four \(a_1\)-steps along \(q=0,t=1/14\), then enlarge the radius at \(\phi=65/512\). The outer balls of radius \(4a_i\) avoid the pole with latitude at least \(1/512\). Along the first band, \(\sin\phi>2/3\) on the relevant geodesics and at most \(3/(32\pi)\) longitude displacement gives \(9/32<7t<23/32\). The actual first \(x^{-1}\) slot then has \(|c_1(t)|>4/17\), so the entire outer ball avoids its changed band of radius \(9/128\). At the endpoint \(t=0,\phi=2\pi/3\), \(|t|<a_2/\pi\) for points of the inner ball. Flatness on the adjacent slots gives \(|c_2(t)|\le2\pi H(7|t|)<1/128\). The endpoint ball therefore fits inside \(W_{1/8}\). These use the actual signed chart and point-set inclusions of the embedded product balls.

For the three radii, let \(R\) be product distance from each step center, \(S(R)\) the boundary energy and \(D(R)\) the interior Dirichlet integral. The only Hessian eigenvalue of \(R^2/2\) that differs from one is \(v\cot v\) in the round spherical tangential direction, \(1-R^2\le v\cot v\le1\). Green and Rellich thus give \(S'/S=3/R+2D/S+\delta(R)\), \(-R\le\delta\le0\), and for \(N=RD/S\), \(N'\ge-RN\). One can include a positive constant harmonic component and take its limit to avoid a zero sphere denominator. With \(Q(R)=e^{R^2/2}S(R)/R^3\) increasing, compare the logarithmic variations across \((\lambda/2,2\lambda,3\lambda)\). The factor \(e^{9\lambda^2}\log4/\log(3/2)<4\) for \(\lambda\le1/32\) yields \(Q(2\lambda)^5\le2\,Q(\lambda/2)Q(3\lambda)^4\). Integrating on the three radii gives \(I(2\lambda)^5\le2^{14}I(\lambda)I(4\lambda)^4\) for \(I=\int_{B_R}f^2\). This verification allows the larger product spheres.

On all outer balls the inverted coordinate restriction of the B11 support has \(r\le512\). Its derivative is bounded by 4 in the metric with conformal factor removed, and the corresponding coordinate volume is at most \(5\cdot512^4\). Hence \(\|f\|_{L^2(B_{4a_i})}\le4\sqrt5\,512^2+\sqrt{22}<10\cdot2^{18}\), and \(I(4a_i)<2^{43}\). Each inclusion in the next \(2a_i\)-ball forces the lower recurrence \(J'\ge 2^{-186}J^5\). The 63 remaining meridian and 13 parallel steps have lengths at most \(a_2\). Summing the 80 exponents and using the restored outward flux identity and nesting gives, on the same exact field as above,
\[
 F_o\ge F_{1/8}>2^{-\frac{93}{2}(5^{80}-1)}>2^{-4\cdot10^{57}}.
\]
The lower endpoint is strictly positive and remains far below the current upper bounds. This replay identifies neither the true native cap ratio nor a native shell sign.

## Reproduction

The following independent checker asserts containment in the producer enclosures. Exact cancellation of the designated Gram entries uses the proof above. It is also checked to be consistent with the independently integrated approximation.

~~~python
from fractions import Fraction as F
from functools import lru_cache
from itertools import product

Z=(F(0),)*3
ONE=(F(1),F(0),F(0))

def add(a,b):
    return tuple(x+y for x,y in zip(a,b))

def sub(a,b):
    return tuple(x-y for x,y in zip(a,b))

def mul(a,b):
    (v,d,e),(w,h,k)=a,b
    return (v*w,d*w+v*h,e*w+2*d*h+v*k)

def ramp(x,l,r):
    if x<=l:
        return Z
    if x>=r:
        return ONE
    a=(x-l)/(r-l)
    return (a**3*(10-15*a+6*a*a),30*a*a*(1-a)**2/(r-l),
            60*a*(1-a)*(1-2*a)/(r-l)**2)

def polynomial_product_linear(coef, root):
    return tuple(-root*a+b for a,b in zip(coef+(F(0),),(F(0),)+coef))

@lru_cache(None)
def weights(degree):
    nodes=[F(j,degree) for j in range(degree+1)]
    whole=(F(1),)
    for node in nodes:
        whole=polynomial_product_linear(whole,node)
    out=[]
    for x in nodes:
        q=[whole[-1]]
        for i in range(degree,0,-1):
            q.append(whole[i]+x*q[-1])
        denom=F(1)
        for y in nodes:
            if y!=x:
                denom*=x-y
        w=sum(c/(k+1) for k,c in enumerate(reversed(q)))/denom
        out.append((x,w))
    assert sum(w for x,w in out)==1
    return out

def resolved(a,b,N):
    return [(a+(b-a)*u,(b-a)*w) for u,w in weights(N)]

A0,A1=F(17,8)**2,F(31,8)**2
B0,B1=F(17,64)**2,F(19,64)**2
V0,V1=F(1,50)**2,F(3,50)**2

def plane_pair(u,v,t,c2):
    return u[0]*v[0]+c2*t*u[1]*v[1]/2

def planar():
    # Pair values and Laplacians after exact azimuthal averaging.
    blocks=[(lambda t:ONE,0,A0,0,1,'base'),
            (lambda t:sub(ONE,ramp(t,A0,A1)),A0,A1,0,1,'base'),
            (lambda t:ONE,0,B1,1,-2,'base'),
            (lambda t:ramp(t,B0,B1),B0,B1,1,2,'base'),
            (lambda t:ONE,0,V0,F(13,20)**2,1,'window'),
            (lambda t:sub(ONE,ramp(t,V0,V1)),V0,V1,F(13,20)**2,1,'window')]
    ans=[[[F(0) for j in range(3)] for i in range(3)] for k in range(3)]
    for mask,left,right,c2,multiple,mode in blocks:
        for t,w in resolved(left,right,18):
            q=((t+c2)/4,F(1,4),F(0))
            M=mask(t)
            masked=lambda m:(mul(q,m), tuple(a/2 for a in m))
            if mode=='base':
                basis=[masked(M),(M,Z),(Z,Z)]
            else:
                basis=[masked(ONE),(ONE,Z),masked(M)]
            values=[(u[0],v[0]) for u,v in basis]
            laps=[(-4*(t*u[2]+u[1]),-4*(t*v[2]+2*v[1])) for u,v in basis]
            for i,j in product(range(3),repeat=2):
                if (2 in (i,j)) != (mode=='window'):
                    continue
                pairs=((values[i],values[j]),(laps[i],values[j]),(laps[i],laps[j]))
                for matrix,(a,b) in zip(ans,pairs):
                    matrix[i][j]+=multiple*w*plane_pair(a,b,t,c2)
    for matrix in ans:
        assert all(matrix[i][j]==matrix[j][i] for i,j in product(range(3),repeat=2))
    return ans

def centre_log(x,m,n=46):
    c=1+m
    z=(c-1)/(c+1)
    constant=2*sum(z**(2*j+1)/(2*j+1) for j in range(65))
    u=(x-m)/c
    value=constant+sum((-1)**(j-1)*u**j/j for j in range(1,n+1))
    first=sum((-1)**j*u**j for j in range(n))/c
    second=sum((-1)**j*j*u**(j-1) for j in range(1,n))/c**2
    return (value,first,second)

END=list(map(F,('-1','-.8','-.6','-.4','.4','.6','.75','1')))

def angular(plane,shifted):
    pm,pd,pl=plane
    positions=(0,2,0,1)
    owners=(0,1,2,2)
    gt=[[F(0) for j in range(3)] for i in range(3)]
    slabs=[]
    for l,r in zip(END,END[1:]):
        G=[[F(0) for j in range(3)] for i in range(3)]
        for x,w in resolved(l,r,108):
            A=ramp(x,F('.6'),F('.75'))
            B=mul(ramp(x,F('-.8'),F('-.6')),sub(ONE,ramp(x,F('-.4'),F('.4'))))
            C=mul(ramp(x,F('-.6'),F('-.4')),sub(ONE,A))
            if shifted:
                C=add(C,mul(B,sub(ONE,B)))
            D=mul(B,centre_log(x,(l+r)/2)) if B!=Z else Z
            jets=(A,C,B,D)
            values=[v for v,d,e in jets]
            laps=[2*x*d-(1-x*x)*e for v,d,e in jets]
            for i,j in product(range(4),repeat=2):
                a,b=positions[i],positions[j]
                m,n=owners[i],owners[j]
                G[m][n]+=w*(pl[a][b]*values[i]*values[j]
                    +pd[a][b]*(values[i]*laps[j]+laps[i]*values[j])
                    +pm[a][b]*laps[i]*laps[j])
        for i,j in product(range(3),repeat=2):
            gt[i][j]+=G[i][j]
        slabs.append(sum(sum(row) for row in G))
    return gt,slabs

from dataclasses import dataclass
from math import factorial,isqrt

@dataclass(frozen=True)
class Box:
    lo: F
    hi: F
    def __add__(x,y): return Box(x.lo+y.lo,x.hi+y.hi)
    def __neg__(x): return Box(-x.hi,-x.lo)
    def __sub__(x,y): return x+-y
    def __mul__(x,y):
        v=[a*b for a in (x.lo,x.hi) for b in (y.lo,y.hi)]
        return Box(min(v),max(v))
    def __truediv__(x,y):
        assert y.lo*y.hi>0
        return x*Box(1/y.hi,1/y.lo)
    def sq(x):
        return Box(0 if x.lo<=0<=x.hi else min(x.lo*x.lo,x.hi*x.hi),
                   max(x.lo*x.lo,x.hi*x.hi))

def B(x): return Box(F(x),F(x))

def atan_bounds(x,N):
    a=sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(N))
    b=a+(-1)**N*x**(2*N+1)/(2*N+1)
    return Box(min(a,b),max(a,b))

PI=B(16)*atan_bounds(F(1,5),24)-B(4)*atan_bounds(F(1,239),12)
FACTOR=B(2)*PI.sq()
R,C,ZLOG=F(2,5),F(3,10),F(7,13)
err0=2*ZLOG**131/(131*(1-ZLOG**2))+R**47/(47*(1-R))
err1=R**46/(C*(1-R))
err2=R**45*(46/(1-R)+R/(1-R)**2)/C**2
eps=F(2*10**13,2**90)
err=(eps,eps,eps+26*(20399*err0+26*err1+err2))

def gram_interval(exact,shift):
    for i in range(3):
        assert (B(exact[i][i])*FACTOR).hi < 2000**2
    out=[]
    for i in range(3):
        row=[]
        for j in range(3):
            v=B(exact[i][j])*FACTOR
            allowance=2000*(err[i]+err[j])+err[i]*err[j]
            if {i,j}=={0,2} or (not shift and {i,j}=={1,2}):
                assert -allowance<=v.lo<=v.hi<=allowance
                row.append(B(0))
            else:
                row.append(v+Box(-allowance,allowance))
        out.append(row)
    return out

A=F(19,256)
def sine_integral(N):
    return sum((-1)**j*A**(2*j+3)/(factorial(2*j+1)*(2*j+3)) for j in range(N+1))
s3=Box(F('1.7320508075688772935'),F('1.7320508075688772936'))
assert s3.lo**2<3<s3.hi**2
unit=B(16)*s3*PI.sq()*Box(sine_integral(5),sine_integral(6))
assert F('.03725295784872') < unit.lo < unit.hi < F('.03725295784876')

def sqrt_bound(x,den=10**30):
    return F(isqrt(x.numerator*den*den//x.denominator)+1,den)

def solve(G):
    a,c=G[0][:2]; d,e=G[1][1:]; f=G[2][2]
    dd=d-e.sq()/f; aa=a-c.sq()/dd
    assert f.lo>0 and dd.lo>0 and aa.lo>0
    b=PI.sq()/B(2)
    n=b/aa; bridge=-c*n/dd; s=-e*bridge/f
    gain=b*n
    first_gain=b.sq()*c.sq()/(a*aa*dd)
    south_gain=b.sq()*c.sq()*e.sq()/((a-c.sq()/d)*aa*dd*d*f)
    center=unit*s.sq()
    cutoff=F(2)**-160*80*n.hi
    residual=F('21.886')-gain.lo+10*cutoff+cutoff**2
    true=(sqrt_bound(residual)+ (sqrt_bound(center.hi) if center.hi else 0))**2
    return (n,bridge,s,gain,first_gain,south_gain,center,true)

def enclosed(box,l,r):
    assert F(l)<=box.lo<=box.hi<=F(r), (l,r,float(box.lo),float(box.hi))

if __name__=='__main__':
    P=planar()
    for shift in (False,True):
        exact,slabs=angular(P,shift)
        G=gram_interval(exact,shift)
        n,bridge,s,gain,first_gain,south_gain,center,true=solve(G)
        assert G[0][1].hi<0
        enclosed(G[0][0],'774718.00911962','774718.00911963')
        enclosed(G[0][1],'-.63425617','-.63425616')
        enclosed(G[2][2],'1343815.47739004','1343815.47739103')
        assert G[0][2]==B(0)
        if shift:
            enclosed(G[1][1],'12186.70280026','12186.70280028')
            enclosed(G[1][2],'-.18217751','-.18217701')
            enclosed(n,'6.369804422595945e-6','6.369804422596029e-6')
            enclosed(bridge,'3.315160596959896e-10','3.315160649233862e-10')
            enclosed(s,'4.49426320e-17','4.49427561e-17')
            enclosed(gain,'.00003143372488166570','.00003143372488166611')
            enclosed(first_gain,'1.339353952e-15','1.339353995e-15')
            enclosed(south_gain,'2.7142924e-27','2.7143075e-27')
            enclosed(center,'7.524e-35','7.525e-35')
            assert true<F('21.88596856627511842')
            assert gain.hi < base_gain.lo
        else:
            base_gain=gain
            assert G[1][2]==B(0) and s==B(0) and center==B(0)
            enclosed(G[1][1],'10418.01856280','10418.01856281')
            enclosed(n,'6.369804422642023e-6','6.369804422642106e-6')
            enclosed(bridge,'3.877980893102031e-10','3.877980954247992e-10')
            enclosed(gain,'.00003143372488189308','.00003143372488189350')
            assert first_gain.lo>F('1.566738287e-15')
            assert true<F('21.88596856627511811')
            E33=B(0)
            for row in G:
                for x in row: E33+=x
            enclosed(E33,'2128950.2365602','2128950.2365611')
            for exact,lo,hi in zip(slabs[1:],
                ('667157.50813','526723.80114','157976.65800','1829.21396','513411.77890','261851.27641'),
                ('667157.50814','526723.80115','157976.65801','1829.21397','513411.77891','261851.27642')):
                norm_error=sum(err)
                allowance=4000*norm_error+norm_error**2
                enclosed(B(exact)*FACTOR+Box(-allowance,allowance),lo,hi)
        from decimal import Decimal,getcontext
        getcontext().prec=30
        print('shifted',shift,'ceiling',Decimal(true.numerator)/true.denominator)
~~~
