# LCP-E57 · Independent check of the angular window

29 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E review at `373588cbba38`. Actual serving settings are unavailable. Reconstructed the phase and action-coordinate formulas before reading E56. Used a separate positive-series reciprocal enclosure to check the bounds. Shared inputs are the affine collar, lower bump, base \(c=71/100\), fixed axis germs, E55 ray pair and prescribed flat-step window. [Frozen review](../research-progress/handoffs/REQUEST_E57_ALLOCATION_REPLAY_20261129.md) · [E48 collar](E48_PHASE_REPLAY_20261129.md) · [E52 comparison](E52_RADIAL_GAP_REPLAY_20261129.md) · [E54 threshold](E54_WIDTH_THRESHOLD_20261129.md) · [E55 bounds](E55_THRESHOLD_BOUNDS_20261129.md) · [E56](../notes/E56_WINDOW_SECTION.md)

At amplitude \(1/64\), every admissible graph fails the weak outward sign for the inherited primitive and for each exact gauge pulled back from a torus-invariant ambient function. At both amplitudes, every height graph with a continuous angular circle symmetry fails in every smooth exact gauge. The E55 constant exterior section fails the uniform separation test for the widened graph family, and the local periodic generating section cannot restore it at either amplitude. Full weak contact for nonsymmetric graphs in unrestricted gauges remains undecided.

## Angular integration and restricted heights

Let \(P=F(x,h)\), \(Q=G(x,h)\), \(R^2=P^2+Q^2\), and \(\Theta(x,h)=\arg(P+iQ)\). Write \(\nu=d\theta\wedge dx\wedge d\varphi\) for the given outward volume and \(\lambda=P\,d\theta+Q\,d\varphi\). The identity \(\iota_K\nu=d\lambda\) gives
\[
 K=Q_x\partial_\theta+(P_\varphi-Q_\theta)\partial_x-P_x\partial_\varphi,
 \qquad \frac{\lambda(K)}{R^2}=\partial_x\Theta(x,h).
\]
Here graph derivatives are total. The ambient height derivative is \(\Theta_t=-A(x)/R^2\) for \(A(x)=5x(1-x)/4\), and \(\Theta_{tt}=2A(x)(F F_t+G G_t)/R^4>0\). Let \(b_0=l(x_0)+1/8+71/100\) at \(x_0=159/500,\ y_0=1411/4000\). The ray height \(t_0=t_{x_0y_0}\) has verified gap
\[
 0.004623<t_0-b_0<0.004624.
\]
The window \(W=(1+\cos\theta)(1+\cos\varphi)/4\) has Haar mean \(1/4\), and its cutoff equals one at \(x_0\). Thus at amplitude \(1/64\), \(\langle h(x_0,\cdot)\rangle<b_0+1/256<t_0\). Jensen and strict height decrease give \(\langle\Theta(x_0,h)\rangle>\Theta(x_0,t_0)=\Theta(y_0,l(y_0))>\langle\Theta(y_0,h)\rangle\).

For \(f=U(x,h)\), the chain rule gives
\[
 \frac{Kf}{R^2}=
 \frac{U_xF_t-U_tF_x}{R^2}h_\varphi+
 \frac{U_tG_x-U_xG_t}{R^2}h_\theta.
\]
Each coefficient depends only on \((x,h)\). At fixed \(x\), integrate the corresponding derivative of an antiderivative in \(h\) over the two periodic angles. Thus weak outward sign would imply \(\partial_x\langle\Theta(x,h)\rangle\ge0\), contradicting the strict reversal. For general \(f(x,\theta,\varphi)\), take locally \(h=h_*+\eta\cos\theta\) and \(f=(x-x_*)\sin\theta\) near a free torus. At \(x=x_*\), \(Kf=x_*\eta\sin^2\theta\), so its mean after division by \(R^2\) is positive. Smooth cutoffs retain this calculation on the chosen torus. This demonstrates the exact failed cancellation for the full gauge class. The two-angle Haar measure at fixed \(x\) need not be characteristic-invariant.

The failure at \(1/32\) is sharper than loss of the Jensen hypothesis. Set \(\epsilon=1/32\) and \(D(t)=|\Theta_t(x_0,t)|\). The two actions at \(t=b_0\) exceed \(4/5\), and their increments on raising \(t\) by \(\epsilon\) are each at most \(\epsilon\). Hence \(D(b_0+\epsilon)\ge D(b_0)/(1+5\epsilon/4)^2\). Convexity bounds the phase of \(b_0+\epsilon W\) above by the secant between \(b_0,b_0+\epsilon\). Averaging this secant gives
\[
 \Theta(x_0,b_0)-\left\langle\Theta(x_0,b_0+\epsilon W)\right\rangle
 \ \ge\ \frac{\epsilon}{4(1+5\epsilon/4)^2}D(b_0)
 \ >\ 0.004624 D(b_0).
\]
The phase decrease to \(t_0\) is less than the last quantity, by monotone decrease of \(D\). A smooth admissible height can come arbitrarily close to the upper wall across \(x_0\) and the lower wall across \(y_0\) using disjoint horizontal cutoffs. The strict ordering of the mean phases then goes in the favorable direction at this pair. This is a test of the mean inequality for this pair.

Independently of phase integration, if \(h\) is invariant under any nontrivial angular circle subgroup, each orbit meets \(\theta=\pi\) or \(\varphi=\pi\). That point has \(W=0\), so the orbit-constant height lies below \(l+1/8+71/100\) everywhere. This covers either diagonal symmetry, all single-angle symmetries, and toric heights. The unchanged E55 inside and outside tori now apply with the E52 cutoff and weak trapping in every exact gauge. This argument works for both \(1/64\) and \(1/32\).

## Constant and periodic generating sections

For \(s_y=G(y,l(y))/(F+G)(y,l(y))\), the height excess is \(H(x,y)=A(x)/(s_y-x)+1/8-5x/2-l(x)\). At a free torus with \(x\) outside the fixed germs, an exterior constant torus for every admissible \(h\) needs \(H(x,y)\ge71/100+\epsilon\chi(x)\), using the maximum window \(W=1\) at \((0,0)\). A graph can approach the upper wall there, retaining strict bounds and the end germs. The independent rational bounds below give \(H<0.716\) everywhere and \(H<0.66290\) off the plateau. Thus no such middle-strip ordered pair survives for either amplitude. The E54 seam comparisons stay strict as the upper wall rises.

Here is the quantifier for a periodic section. Fix the smaller E55 action pair \(p_0\) and choose a periodic \(V\), so \(L_V=\operatorname{graph}(p_0+dV)\) in the cotangent model. If \(L_V\) is disjoint from the closed comparison domain \(D_h\) for a given \(h\), E52's inward flow would move the large torus into \(D_h\), after cutting off a putative weak primitive's exact term near the axes. Undoing the dilation and conjugating by the fixed contraction gives a compact Hamiltonian image of the constant smaller section in \(D_h\). The translation \(p\mapsto p+dV\) on the constant section is realized by a Hamiltonian of the angles with a fibre cutoff equal to one on a neighborhood of the entire compact swept set. Its inverse composed with the contracted comparison would move the constant section off itself. Translation by \(-p_0\) then contradicts zero-section intersection. Hofer's hypothesis is a smooth time-dependent Hamiltonian supported in one compact set on \(T^*T^2\) over a finite time interval, with both endpoints of the asserted trajectory on the zero section. The two compact isotopies can be reparametrized smoothly before composition. This argument applies to each individual \(h\) meeting the separation premise. [Hofer, §I.1, Theorem 2, pp. 408–409](https://www.numdam.org/item/AIHPC_1985__2_6_407_0.pdf#page=4)

The period test along \((\theta,\varphi)=(q,-q)\) forces
\[
 \left\langle P-Q\right\rangle_{\rm anti}=J_0<0.102532
\]
for any such \(V\). For \(x\le79/200\), \(J=P-Q\) increases in \(t\) at slope \(1-2x\). At \(t=b(x)=l(x)+1/8+71/100\) the value is
\[
 J_b(x)=24/25-(48/25)x-(5/2)x^2+(1-2x)(13/8)\rho(x).
\]
On \([5/16,21/64]\) the certified value is \(J_b>0.10068>503/5000\), with \(1-2x\ge11/32\), and on the remainder of \([0,79/200]\) one has \(J_b>11/100\). Therefore a section at or above the upper wall on the whole anti-diagonal with \(x\le79/200\) would have mean
\[
 \left\langle J\right\rangle_{\rm anti}>
 \frac{503}{5000}+\frac{11}{32}\frac{3}{512}
 =0.10261416015625
\]
at amplitude \(1/64\). Here the anti-diagonal average of \(W\) is \(3/8\). On the fixed left germ \(J(x,7/16)\ge79/512\) through \(x=1/16\), and it stays above \(11/100\) for all \(x\le3/32\). The right germ lies beyond the tested \(x\)-range. Thus a single section intended to separate every admissible \(h\) must reach \(x>79/200\) on its anti-diagonal. Separation is harder for the larger window by nesting of the admissible families.

There is also one admissible height for which every periodic section at this action pair with the same anti-diagonal locality fails separation. Choose \(h^\dagger\) equal to the upper wall minus \(1/20000\) from \(x=3/32\) to \(x=1/2\). Blend to \(7/16\) within \([5/64,3/32]\) on the left and, for example, within \([1/2,5/8]\) on the right. The lower bump vanishes on both transition intervals, so both heights and their smooth convex blend lie strictly between the walls and preserve the end germs. On the left transition both choices have \(J>11/100-1/20000\), and elsewhere in the tested range the constant-\(x\) loss relative to the upper wall is at most \(1/20000\). An exterior section with \(x\le79/200\) along the whole anti-diagonal would therefore have mean \(J>0.10261416015625-1/20000>0.102532\). The argument is valid at either amplitude. It concerns the specified action pair and generators, with no claim about a different period class or a nonlocal Hamiltonian image.

For the four-mode linear generator in E56, the independent intervals for \(g=\nabla_{P,Q}(t-l(x))(p_0)\) are
\[
 3.06342<g_P<3.06343,\quad -3.42534<g_Q<-3.42532,\quad
 -0.36191<g_P+g_Q<-0.36190,\quad 6.48875<g_P-g_Q<6.48877 .
\]
These imply \(\|dV\|_{\rm max}<0.008\) for the stipulated Fourier generator at \(1/64\), and \(<0.016\) for its linear rescaling at \(1/32\). The exact inverse differential \(dx=(-x\,dP+(1-x)\,dQ)/(1+t)\) bounds \(|x-x_0|\) along the fibre segment by \(0.0128\) even at the larger amplitude, as long as \(t>1/4\). Then \(t=P+Q+1/4-5x/2\) bounds \(|t-t_0|<0.064\). Both actions start above \(4/5\), and \(t_0>6/5\). These bounds rule out a first exit from the positive chart. Thus the actual generated section is local in the period test at both amplitudes, regardless of the favorable linearized residual at the smaller amplitude.

## Exact numerical replay

For \(z=16x-6\) with \(|z|<1\), set \(q=z^2/(1-z^2)\). For \(q\ge32\) use \(0\le e^{-q}\le2^{-32}\). Otherwise enclose \(e^{q/64}\) using the degree-ten positive Taylor sum and its geometric tail, reciprocate, raise to the 64th power and round outward to \(2^{-34}\). This was independent of E55's alternating series. The following checks use exact rational arithmetic. In an \(x\)-cell \([u,v]\), the suffix minimum of the cell lower bounds on \(s_y\) accounts for every \(y\ge x\), including diagonal cells. The parabola \(A\) and the endpoint monotonicity of the bump give the displayed interval bounds.

~~~python
from fractions import Fraction as Q
from functools import lru_cache
from math import ceil, floor

@lru_cache(None)
def rho(x):
    z = 16*x-6
    if abs(z) >= 1:
        return Q(0), Q(0)
    q = z*z/(1-z*z)
    if q >= 32:
        return Q(0), Q(1, 2**32)
    r = q/64
    term = partial = Q(1)
    for n in range(1, 11):
        term *= r/n
        partial += term
    tail = (term*r/11)/(1-r/12)
    M = 2**34
    return Q(floor(M/(partial+tail)**64), M), Q(ceil(M/partial**64), M)

def cell(x, y):
    left, right = rho(x), rho(y)
    upper = Q(1) if x <= Q(3,8) <= y else max(left[1], right[1])
    return min(left[0], right[0]), upper

def wall(r):
    return (3+13*r)/8

def A(x):
    return Q(5,4)*x*(1-x)

def s(x, r):
    return x+A(x)/(wall(r)-Q(1,4)+Q(5,2)*x)

def grid(a, b, n):
    points = [a+(b-a)*i/n for i in range(n+1)]
    return list(zip(points, points[1:]))

a, b = Q(1,16), Q(3,4)
pleft, pright = Q(5,16), Q(21,64)
suffix = Q(1)
full = off = unchanged = Q(-1)
for x, y in reversed(grid(a, b, 65536)):
    rlo, rhi = cell(x, y)
    phase_floor = x + min(A(x), A(y))/(wall(rhi)-Q(1,4)+Q(5,2)*y)
    suffix = min(suffix, phase_floor)
    assert suffix > y
    numerator = A(Q(1,2)) if x <= Q(1,2) <= y else max(A(x), A(y))
    bound = numerator/(suffix-y)+Q(1,8)-Q(5,2)*x-wall(rlo)
    full = max(full, bound)
    if x < pleft or y > pright:
        off = max(off, bound)
    if x <= Q(19,64) or y >= Q(11,32):
        unchanged = max(unchanged, bound)
assert full < Q(716,1000) and off < Q(66290,100000)
assert unchanged < Q(51,100)

def jlower(x, y):
    return Q(24,25)-Q(48,25)*y-Q(5,2)*y*y+(1-2*y)*Q(13,8)*cell(x,y)[0]

assert min(jlower(x,y) for x,y in grid(pleft,pright,2048)) > Q(10068,10**5)
for a,b in [(Q(0),pleft),(pright,Q(79,200))]:
    assert min(jlower(x,y) for x,y in grid(a,b,512)) > Q(11,100)

x, y = Q(159,500), Q(1411,4000)
smin, smax = s(y,rho(y)[1]), s(y,rho(y)[0])
Smin, Smax = A(x)/(smax-x), A(x)/(smin-x)
tmin, tmax = Smin+Q(1,4)-Q(5,2)*x, Smax+Q(1,4)-Q(5,2)*x
gap_low = tmin-wall(rho(x)[1])-Q(167,200)
gap_high = tmax-wall(rho(x)[0])-Q(167,200)
assert Q(4623,10**6) < gap_low <= gap_high < Q(4624,10**6)
assert Smax*(1-2*smin) < Q(102532,10**6)
assert min(Smin*(1-smax), Smin*smin)-gap_high > Q(4,5)
assert tmin > Q(6,5)
z = 16*x-6
factor = -Q(13,8)*32*z/(1-z*z)**2
dlo = (Q(5,2)+factor*rho(x)[0])/(1+tmax)
dhi = (Q(5,2)+factor*rho(x)[1])/(1+tmin)
assert Q(306342,10**5) < 1+x*dlo <= 1+x*dhi < Q(306343,10**5)
assert -Q(342534,10**5) < 1-(1-x)*dhi <= 1-(1-x)*dlo < -Q(342532,10**5)
assert -Q(36191,10**5) < 2-(1-2*x)*dhi <= 2-(1-2*x)*dlo < -Q(36190,10**5)
assert Q(648875,10**5) < dlo <= dhi < Q(648877,10**5)
print(float(full), float(off), float(unchanged))
~~~

A result for arbitrary admissible nonsymmetric heights and all smooth gauges would require a gauge-independent comparison, such as an actual nonlocal separated Hamiltonian image for a specified graph or all graphs. A positive construction requires a particular admissible graph with its full weak or strict characteristic sign checked in one global gauge. Transport to a different ambient collar requires its own relative symplectic identification and section clearances.
