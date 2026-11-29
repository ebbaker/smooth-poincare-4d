# NSV-E32 · Native cap bounds for the product response

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed E packet designated for GPT-6.2 Sol at ultra effort. Actual serving variant and effort unavailable. Checkout `7d7a0b949290` plus working inputs [E31](E31_SOURCE_AND_RESPONSE.md) (`0897aac19e4d`), [B10](B10_COLLAR_CURRENT_AND_TRACE_ENCLOSURE.md) (`fc6bf416eb7f`), [E07 signed atlas](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) (`ea60a02278bd`) and the [frozen E32 task](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) (`f46d08be08c7` at reading). All calculations use the smooth real Riemannian native second cap at \(o=3/16\), the original coordinate framing and metric, and period one. This is the producer derivation for the explicit center on the singly restored marked background.

Let \(U=U_o\), \(W=W_o\), \(T=T_o\), \(\epsilon=1/16\), \(R_j=(17/16,9/8,19/16)_j\) for \(j=0,1,2\), \(R=1+s\) and \(a=\epsilon R_2=19/256\). The restored curvature at unit amplitude is
\[
 e_0=\sqrt2(dX\wedge dY+\sin\phi\,d\phi\wedge d\vartheta)=2\Omega_+.
\]
It is the curvature of \(A_0=\sqrt2[(X\,dY-Y\,dX)/2+(1-\cos\phi)d\vartheta]\) on \(W\), so \(\alpha=j^*A_0\). Pull back on \(W\) by the original map \(\Phi_2\), using transverse coordinates \(y=(q-c_2(t),\phi-\phi_0)=\epsilon R n\), \(\phi_0=2\pi/3\), and \(\vartheta=2\pi t\). The outward orientation on both sides of the filling comparison is \(dt\wedge dA_n\) at \(T\). Physical volume has density \(b=2\pi\sin(\phi_0+y_3)\) against the ordinary coordinate measure on \(S^1\times B_a^3\), irrespective of \(c_2'\). Integrating the disk sections transverse to \(y_3\) gives
\[
  F_0=\int_T\alpha\wedge d\alpha=\int_W e_0\wedge e_0
  =4\operatorname{Vol}(W)=16\sqrt3\pi^2(\sin a-a\cos a),\qquad
  .03725<F_0<.03726. \tag{1}
\]
Since \(e_0\) is self-dual, \(D_W(\alpha)=F_0\).

## Smooth native primal

Use \(u\times w=u_1w_2-u_2w_1\) for planar vectors, write \(y_\parallel=(y_1,y_2)\), \(v=c_2'(t)\), and define on the common product annulus
\[
 \beta=\sqrt2\left[\frac12(y_1dy_2-y_2dy_1)+
   \left(y_\parallel\times v+2\pi(\cos\phi_0-\cos\phi)\right)dt\right].
\]
In this chart \(A_0-\beta=\sqrt2[d(c_2\times y_\parallel)/2+g(t)dt]\), with \(g(t)=c_2\times v/2+2\pi(1-\cos\phi_0)\). Write \(g(t)dt=\overline g\,dt+d\psi\) with \(\psi(t)=\int_0^t(g-\overline g)\,dt\) periodic. The planar signed exponent sum of the original row is \(-1\), so \(\overline g=2\pi\). Thus \(j^*\beta\) represents the requisite trace with its single allowed longitude shift and exact gauge. Also \(d\beta=e_0\) on the common annulus. Let \(\chi(s)=H(16s-2)\) there, using the original flat step, and take \(P=\chi\beta\) there and zero inside it. The inner flatness gives a smooth primal. Its outer derivative matches \(e_0\), and its exact trace gauge and constant longitude can be matched with the retained exterior as in E11 if needed.

Throughout the annulus \(R_1\le R\le R_2\), let \(d\mathbf x=(dX,dY,d\phi)\) and \(\eta=(-y_2dX+y_1dY)/2\). Then \(ds=\epsilon^{-1}(n\cdot d\mathbf x-(n\cdot v)dt)\) and \(\beta=\sqrt2[\eta+g_1dt]\), with \(g_1=y_\parallel\times v/2+2\pi(\cos\phi_0-\cos\phi)\). In the physical metric \(|d\mathbf x|^2+b^2dt^2\), \(\eta\perp n\cdot d\mathbf x\). Hence
\[
 |ds\wedge\beta|^2=2\epsilon^{-2}
 \left[|\eta|^2+b^{-2}(g_1^2+(n\cdot v)^2|\eta|^2)\right].
\]
The cross term in \(g_1^2\) integrates to zero under \((n_1,n_2)\mapsto(-n_1,-n_2)\), which preserves \(b\). Without its factor \(b^{-1}\), the sum of the two terms quadratic in \(v\) in the sphere integral equals \((\epsilon R)^2(3\pi/5)|v|^2\). This follows from \(\int n_k^2dA=4\pi/3\) and \(\int n_k^2n_3^2dA=4\pi/15\) for \(k=1,2\). The remaining angular longitude contribution uses \(|\cos\phi_0-\cos\phi|\le\epsilon R|n_3|\).

In period-one \(t\), put \(K=14\pi\), \(I_j=\int_0^1H'(u)^jdu\), and \(I_d=\int_0^1H''(u)^2du\). Every native letter has constant speed \(2\pi\) in the letter parameter, so \(\int|v|^jdt=K^jI_j\). Write \(b_*=33\pi/20\) and \(b^*=2\pi\), strict lower and weak upper bounds for \(b\) in the whole blend and product annulus, by [E15b](E15B_COMMON_COLLAR.md). A simple wedge has half its energy in each chirality. As \(P^-dP=\chi'P^-(ds\wedge\beta)\), (1) gives \(E_P=\|dP\|_U^2=F_0+\int_U\chi'^2|ds\wedge\beta|^2\). Using \(\int\chi'^2ds=16I_2\) in the displayed sphere estimate yields
\[
\begin{split}
 E_P-F_0&\ge 2\epsilon^3 R_1^4(16I_2)\frac{3\pi K^2 I_2}{5b^*},\\
 E_P-F_0&\le 2\epsilon^3 R_2^4(16I_2)
 \left[\tfrac{2\pi}{3}b^*+\frac{(3\pi/5)K^2I_2+16\pi^3/3}{b_*}\right]. \tag{2}
\end{split}
\]

## Exact native dual

Let \(J(v_1,v_2)=(-v_2,v_1)\), extend both planar vectors by a zero third component, and set \(h=-Jv/K\). In the rest of this calculation \(\times\) on three-vectors is the Euclidean cross product. Choose \(\gamma(R)=H(4R-2)\), extended by zero and one, and define
\[
 C=\frac{\gamma}{2}(h(t)\times y)\cdot dy
   =\frac{\epsilon^2 R^2\gamma}{2}(h(t)\times n)\cdot dn.
\]
This is a smooth native one-form using the signed atlas on the band, the native polar coordinates on the core, and zero at \(R\le1/2\). Its curvature is exact. To evaluate its boundary pairing, extend the same outer expression with \(\gamma=1\) over all of \(W\), where \(y\) is a smooth Cartesian transverse coordinate, including \(y=0\). There \(a_h(w,z)=h\cdot(w\times z)\) and
\[
 dC_W=a_h(d\mathbf x)+dt\wedge
  \left[-h\times v+\tfrac12(h'\times y)\right]\cdot d\mathbf x.
\]
Here \(a_h(d\mathbf x)\) denotes the two-form associated with the displayed bilinear form. Its \(dX\wedge dY\) coefficient is zero. The \(d\phi\wedge bdt\) coefficient is \(((h\times v)_3-(h'\times y)_3/2)/b\). The metric volume cancels the \(b\) denominator in its inner product with \(e_0\). The \(h'\)-term integrates to zero by planar reflection and \((h\times v)_3=|v|^2/K\). Stokes and self-duality thus give the positive pairing
\[
 m=\int_T\alpha\wedge dC=\int_W\langle e_0,dC_W\rangle
   =\sqrt2\frac{4\pi a^3}{3}K I_2. \tag{3}
\]
The pairing is independent of the exact gauge and the longitude since \(dC|_T\) is exact. In particular the \(h\) choice couples through the *actual* \(c'_2\) shear and the outward orientation fixes the sign in (3).

## Energy of the dual in the actual metric

Write \(E_C=\|dC\|_U^2\), \(D_1=49I_d+K^2 I_4\), and \(J_k(l,u)=\int_l^uR^k dR\). The identity \(\int|h'|^2dt=D_1\) follows by differentiating the speed and the direction of each letter. The two derivatives are perpendicular. In the product core \(R\le R_0\), put \(p=\epsilon^2R^2\gamma\), \(B_c=2\pi\sinh R\), and \(\eta_h=(h\times n)\cdot dn/2\). Its integrated sphere norms are \(\|\eta_h\|^2=(2\pi/3)|h|^2\) and \(\|d_S\eta_h\|^2=(4\pi/3)|h|^2\). In the latter identity \(d_S\eta_h=(h\cdot n)dA_n\). The exact product contribution is
\[
 E_{C,0}=\frac{2\pi}{3}\int_{1/2}^{R_0}
  \left[B_c(p'^2+2p^2)I_2+p^2D_1/B_c\right]dR.
\]
On the integration interval \(3<B_c<9\). On \([1/2,3/4]\), \(|p'|\le6\epsilon^2\) by \(H'\le2\), and on \([3/4,R_0]\), \(|p'|\le(17/8)\epsilon^2\). Hence
\[
 E_{C,0}\le \frac{2\pi\epsilon^4}{3}\left[
 9I_2\{9+(5/16)(17/8)^2+2J_4(1/2,R_0)\}
 +D_1J_4(1/2,R_0)/3\right]. \tag{4}
\]

For \(R_0\le R\le R_2\), let \(A=H(16s-1)\), taken as one on the outer annulus. In the \(y\) coordinates, the spatial block of the actual tensor blend is \(M=m_r nn^{\mathsf T}+m_a(1-nn^{\mathsf T})\),
\[
 m_r=A+\frac{1-A}{\epsilon^2},\qquad
 m_a=A+\frac{1-A}{\epsilon^2R^2},\qquad
 V=AM^{-1}v,\qquad
 L^2=(1-A)B_c^2+Ab^2+A|v|^2-A^2v\cdot M^{-1}v.
\]
Thus the metric is \(|dy+Vdt|_M^2+L^2dt^2\), with volume density \(L\sqrt{m_r}m_a\,\epsilon^3R^2\) against \(dR,dt,dA_n\). In the blend \(1\le m_a\le m_r\le R^2m_a\) and \(b_*\le L\le 9+|v|\), while on the common annulus \(M=1,L=b\). Here \(C\) has no cutoff derivative. In this orthogonal splitting \(dC\) has spatial part \(a_h\) and \(dt\)-wedge coefficient \((-\iota_V a_h+(h'\times y)/2\cdot dy)\). These last two summands have zero integrated cross term. Indeed the rotation \(Q=\mathrm{diag}(-1,-1,1)\) of \(n\) sends \(M\) to \(QMQ\), fixes \(L\), sends \(V\) to \(-QV\), and fixes \(b\). Horizontal \(h,h'\) change sign when multiplied by \(Q\), so \(h\times V\) at \(Qn\) equals \(Q(h\times V)\), whereas \(h'\times y\) at \(Qn\) equals \(-Q(h'\times y)\).

After multiplying by \(\sqrt{\det M}\), the squared spatial norm is at most \(R|h|^2/\sqrt{m_a}\). The analogous estimates for the shear and \(h'\) summands are \(RA^2|h|^2|v|^2/m_a^{3/2}\) and \(\sqrt{m_r}\,\epsilon^2 R^2|h'|^2/4\), respectively. They follow by using \(M\ge m_a I\), \(\sqrt{\det M}=\sqrt{m_r}m_a\), and \(|V|\le A|v|/m_a\). Use explicit \(M=1\) on the outer annulus, \(\sqrt{m_r}\le16\) in the blend, and put \(J_B=\int_{R_0}^{R_1}R^3A^2m_a^{-3/2}dR<.0133\) as certified below. The spatial, shear, and \(h'\) energy contributions off the core, respectively, satisfy
\[
\begin{split}
 E_{\rm sp}&\le 4\pi\epsilon^3[\,J_3(R_0,R_1)(9I_2+KI_3)+J_2(R_1,R_2)b^*I_2\,],\\
 E_{\rm sh}&\le 4\pi\epsilon^3 K^2I_4[\,J_B+J_2(R_1,R_2)\,]/b_*,\\
 E_{h'}&\le \frac{4\pi\epsilon^5D_1}{4b_*}[\,16J_4(R_0,R_1)+J_4(R_1,R_2)\,]. \tag{5}
\end{split}
\]
Keeping the common-annulus shear alone supplies \(E_C\ge 4\pi\epsilon^3K^2I_4J_2(R_1,R_2)/b^*\). This lower bound uses exact planar reflection cancellation, so discarding the other contributions is valid.

## Certified comparisons and scope

Equations (1)–(5) give \(.410<E_C<.671\), \(.1736<m<.1758\), and \(19.33<E_P<30.95\). Normalize the dual by \(C_*=mC/E_C\). Completing the square for every smooth native extension with the allowed trace yields
\[
  .0449<\frac{m^2}{E_C}\le D_{\min}(\alpha)\le E_P<30.95,
 \qquad \frac{m^2}{E_C}<.0753.
\]
The exact primal/dual curvature mismatch is \(\|dP-*_UdC_*\|^2=E_P-m^2/E_C\), and the calculation bounds it strictly between \(19.25\) and \(30.91\). The lower bound for \(D_{\min}\) exceeds \((1+2/44799)F_0\). Consequently the preliminary strict native cap comparison fails at the explicit product response, with \(D_{\min}/F_0>1.20\). The same homogeneous ratio holds at any nonzero multiple of this response, including the corresponding B11 trial center since B11 vanishes near \(W\). Zero amplitude has zero flux, so it cannot meet the strict flux test. The calculation concerns these explicit traces at the original \(3/16\) cut. The true restored \(u_1\) trace has a separate global residual enclosure and its native ratio remains open. The cap test here supplies no native shell sign or smooth-type identification. [Strict threshold](E11_RESTORED_CRADLE.md#fixed-trace-and-the-smooth-filling-infimum) · [Trace error](B10_COLLAR_CURRENT_AND_TRACE_ENCLOSURE.md#both-energies-of-the-same-trace)

## Reproducible bounds

Write \(T(u)=1/u-1/(1-u)\) and \(p_0=1/u^2+1/(1-u)^2\). Then \(H=(1+e^T)^{-1}\), \(H'=H(1-H)p_0\), and \(H''=H(1-H)[(1-2H)p_0^2+p_0']\). By reflection symmetry it suffices to integrate the relevant even quantities about \(1/2\) on \([0,1/2]\). For \(u\le1/32\), \(H(1-H)\le e^{2-1/u}\), \(p_0\le2u^{-2}\), \(|p_0'|\le4u^{-3}\). The maxima of the resulting estimates are at \(u=1/32\), giving \(H'<10^{-8}\), \(|H''|<10^{-5}\), using \(e>27/10\). Thus the joint discarded endpoint length contributes less than \(10^{-10}\) to each of the four integrals. In the blend \(m_a\ge1+200(1-A)\) since \(R\le9/8\). The simplified factor \(A^2/[1+200(1-A)]^{3/2}\) increases in \(A\). Its upper Riemann sum bounds \(J_B\) after multiplying by \((9/8)^3/16\). Decimal interval operations below round outward by one representable neighbor on each side. Squared quantities use their exact interval monotonicity. The final bounds from these simple enclosures use rational arithmetic, with the alternating series as in E31.

~~~python
from decimal import Decimal as D, getcontext
getcontext().prec = 42

def point(x):
    a = D(x)
    return (a, a)

def widen(lo, hi):
    return (lo.next_minus(), hi.next_plus())

def add(x, y):
    return widen(x[0]+y[0], x[1]+y[1])

def neg(x):
    return (x[1].copy_negate(), x[0].copy_negate())

def sub(x, y):
    return add(x, neg(y))

def mul(x, y):
    products = [a*b for a in x for b in y]
    return widen(min(products), max(products))

def div(x, y):
    assert y[0] > 0
    return mul(x, widen(D(1)/y[1], D(1)/y[0]))

def power(x, n):
    def endpoint(a):
        value = point(1)
        for _ in range(n):
            value = mul(value, point(a))
        return value
    if n % 2:
        return (endpoint(x[0])[0], endpoint(x[1])[1])
    low = D(0) if x[0] <= 0 <= x[1] else min(abs(x[0]), abs(x[1]))
    high = max(abs(x[0]), abs(x[1]))
    return (endpoint(low)[0], endpoint(high)[1])

def exp(x):
    return widen(x[0].exp(), x[1].exp())

def step(u):
    if u == point(1):
        return point(1)
    z = sub(div(point(1), u), div(point(1), sub(point(1), u)))
    return div(point(1), add(point(1), exp(z)))

one, two = point(1), point(2)
n = 16000
integrals = [point(0)] * 4
for k in range(n//32, n//2):
    u = (D(k)/n, D(k+1)/n)  # n = 2^7 times 5^3, so division is exact
    v = sub(one, u)
    A = step(u)
    E = mul(A, sub(one, A))
    p = add(div(one, power(u, 2)), div(one, power(v, 2)))
    pd = mul(two, sub(div(one, power(v, 3)), div(one, power(u, 3))))
    hp = mul(E, p)
    hpp = mul(E, add(mul(sub(one, mul(two,A)),power(p,2)), pd))
    terms = [power(hp, j) for j in (2,3,4)] + [power(hpp,2)]
    integrals = [add(s, t) for s,t in zip(integrals, terms)]
for i, s in enumerate(integrals):
    integrals[i] = add(div(mul(two,s),point(n)), (D(0), D('1e-10')))
for x, lo, hi in zip(integrals, ('1.63','2.86','5.20','28'), ('1.65','2.90','5.26','29.2')):
    assert D(lo) < x[0] <= x[1] < D(hi)

# The band integrand with simplified m_a is monotone.
m = 4000
upper = point(0)
for k in range(1,m+1):
    A = step(point(D(k)/m))
    a = add(one, mul(point(200), sub(one,A)))
    ds = mul(a, widen(a[0].sqrt(), a[1].sqrt()))
    upper = add(upper, div(power(A,2), ds))
upper = div(mul(power(point('1.125'),3),upper), point(16*m))
assert upper[1] < D('.0133')
~~~

~~~python
from fractions import Fraction as Q
pi0,pi1=Q(314159,100000),Q(314160,100000)
rt20,rt21=Q(14142,10000),Q(14143,10000)
rt30,rt31=Q(173205,100000),Q(173206,100000)
assert rt20**2<2<rt21**2 and rt30**2<3<rt31**2
def atan_sum(x, n):
    return sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(n+1))
assert pi0<16*atan_sum(Q(1,5),7)-4*atan_sum(Q(1,239),2)
assert 16*atan_sum(Q(1,5),6)-4*atan_sum(Q(1,239),3)<pi1
R0,R1,R2=Q(17,16),Q(9,8),Q(19,16)
e=Q(1,16)
K0,K1=14*pi0,14*pi1
B0,B1=33*pi0/20,2*pi1
I20,I21,I31,I40,I41,Id1=Q('1.63'),Q('1.65'),Q('2.90'),Q('5.20'),Q('5.26'),Q('29.2')
D1=49*Id1+K1*K1*I41
J=lambda n,a,b:(b**(n+1)-a**(n+1))/(n+1)
a=e*R2
# Alternating series for sin(a)-a*cos(a).
V0=4*rt30*pi0**2*(a**3/3-a**5/30+a**7/840-a**9/45360)
V1=4*rt31*pi1**2*(a**3/3-a**5/30+a**7/840)
F0,F1=4*V0,4*V1
core=2*pi1/3*e**4*(9*I21*(9+Q(5,16)*Q(17,8)**2+2*J(4,Q(1,2),R0))+D1/3*J(4,Q(1,2),R0))
spatial=4*pi1*e**3*(J(3,R0,R1)*(9*I21+K1*I31)+J(2,R1,R2)*B1*I21)
shear=4*pi1*e**3*K1**2*I41/B0*(Q('.0133')+J(2,R1,R2))
dt=4*pi1*e**5*D1/(4*B0)*(16*J(4,R0,R1)+J(4,R1,R2))
EC0=4*pi0*e**3*K0**2*I40/B1*J(2,R1,R2)
EC1=core+spatial+shear+dt
Bpair0=rt20*4*pi0*e**3*R2**3/3*K0*I20
Bpair1=rt21*4*pi1*e**3*R2**3/3*K1*I21
DL0,DL1=Bpair0**2/EC1,Bpair1**2/EC0
EP0=F0+2*e**3*R1**4*16*I20*(3*pi0/5)*K0**2*I20/B1
EP1=F1+2*e**3*R2**4*16*I21*(B1*2*pi1/3+((3*pi1/5)*K1**2*I21+16*pi1**3/3)/B0)
assert F0>Q('.03725') and F1<Q('.03726')
assert EC0>Q('.410') and EC1<Q('.671')
assert Bpair0>Q('.1736') and Bpair1<Q('.1758')
assert DL0>Q('.0449') and DL1<Q('.0753')
assert EP0>Q('19.33') and EP1<Q('30.95')
assert EP0-DL1>Q('19.25') and EP1-DL0<Q('30.91')
assert DL0>F1*(1+Q(2,44799)) and DL0>Q(6,5)*F1
assert 2*pi1*(R1+R1**3/6+(R1**5/120)/(1-R1**2/42))<9
~~~
