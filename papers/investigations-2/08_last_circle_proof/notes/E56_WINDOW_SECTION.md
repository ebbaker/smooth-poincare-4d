# LCP-E56 · Angular window and a periodic-section obstruction

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E work from the [frozen B34 request](../research-progress/handoffs/REQUEST_LCP_ALLOCATION_20261129.md), checkout `373588c`. Exact serving model and effort unavailable. Inputs are [E48's affine annulus and bump](../reviews/E48_PHASE_REPLAY_20261129.md), [E52's outward orientation and cotangent comparison](../reviews/E52_RADIAL_GAP_REPLAY_20261129.md), and [E54–E55's ordered ray test and rational bounds](../reviews/E55_THRESHOLD_BOUNDS_20261129.md). Coordinates and primitives are smooth on the prescribed axes. Both angles have period \(2\pi\).

At amplitude \(1/64\) every admissible graph fails the weak outward sign for the inherited primitive and for every torus-invariant ambient exact gauge. There is no residual constant wall pair in the ordered-pair test. At the frozen E55 action pair, any periodic generating section that stays outside every admissible graph must reach \(x>79/200\) on \(\theta+\varphi=0\), starting from the reference value \(159/500\). This rules out the local generating-function mechanism, including its four-mode linear solution. Weak contact with a general smooth gauge and separation by a nonlocal Lagrangian remain open.

## Window and the ordered pairs

Set \(\beta=5/4\), \(A(x)=\beta x(1-x)\), \(S=P+Q=t-1/4+2\beta x\), and \(s=Q/S=x+A(x)/S\). The primitive is \(P\,d\theta+Q\,d\varphi\), with \(P=(1-x)(t-1/4+\beta x)\) and \(Q=x(1+t+\beta x)\). All comparisons use the actual chart of E52, with \(t>1/4\). Use the smooth step \(b(v)=0\) for \(v\le0\), \(b(v)=1\) for \(v\ge1\), and \(b(v)=e^{-1/v}/(e^{-1/v}+e^{-1/(1-v)})\) otherwise. The upper wall and the cutoff are
\[
 u(x,\theta,\varphi)=l(x)+\frac18+\frac{71}{100}+\epsilon\chi(x)W(\theta,\varphi),\qquad
 \epsilon=\frac1{64},\qquad W=\frac{(1+\cos\theta)(1+\cos\varphi)}4,
\]
\[
 \chi(x)=b\bigl(64(x-19/64)\bigr)b\bigl(64(11/32-x)\bigr).
\]
Here \(l=3/8+13\rho/8\) is E48's unchanged lower wall. The product equals one on \([5/16,21/64]\) and vanishes outside \((19/64,11/32)\). The end heights are \(7/16\) and the entire graph range is below \(3\). Thus the exact form through \(t=3\), the prescribed smooth end germs, and the subsequent exterior taper can be used as in E54–E55.

Let \(H(x,y)\) be E55's height excess. The height on the ray through \((y,l(y))\) at coordinate \(x\le y\) is \(t_{xy}=l(x)+1/8+H(x,y)\). A full constant exterior section in this wall-pair comparison needs \(H(x,y)\ge 71/100+\epsilon\chi(x)\), by testing the height at \((\theta,\varphi)=(0,0)\). Indeed at a point away from the fixed germs one can take an admissible smooth graph arbitrarily close to the upper wall there. In the plateau, E55 gives \(H(x,y)<0.71522<71/100+1/64\). On its complement in the middle strip the same exact interval certificate restricted to cells meeting the complement gives
\[
 H(x,y)\le \frac{99759959049640472613}{150491245102637252608}<0.66290<\frac{71}{100}.
\]
This tests all ordered pairs on the middle strip, including every residual unchanged pair where \(\chi=0\). The E54 end-phase comparisons are already strict at uniform width \(71/100\), and widening the wall preserves them. These statements use the ordinary constant-section comparison. The invariant-gauge argument below still detects the old ray reversal.

## Phase average for an allowed class of primitives

Define \(\Theta=\arg(P+iQ)\) in the first quadrant. At fixed \(x\), \(\Theta_t=-A(x)/(P^2+Q^2)<0\) and \(\Theta_{tt}=2A(x)(P P_t+Q Q_t)/(P^2+Q^2)^2>0\). At \(x_0=159/500,\ y_0=1411/4000\) the cutoff is one at \(x_0\) and E55 yields \(t_{x_0y_0}-l(x_0)-1/8-71/100>0.00462\). The Haar mean opening is \(\epsilon/4=1/256<0.00462\). An admissible height \(h\) satisfies \(h<u\), so monotonicity and Jensen's inequality give
\[
 \big\langle \Theta(x_0,h)\big\rangle
   \ge \Theta(x_0,\langle h\rangle)
   > \Theta(x_0,t_{x_0 y_0})
   =\Theta(y_0,l(y_0))
   > \big\langle \Theta(y_0,h)\big\rangle.
\]
Here \(\langle\cdot\rangle\) is the normalized angular Haar average at fixed \(x\). The strict last inequality uses \(h>l\) for every angle.

To see the implication for a torus-invariant ambient gauge, let \(f=U(x,h)\) with \(U\) smooth in the ambient variables \((x,t)\). For the positive characteristic in the volume \(d\theta\wedge dx\wedge d\varphi\), one has
\[
 K=Q_x\partial_\theta+(P_\varphi-Q_\theta)\partial_x-P_x\partial_\varphi,
 \qquad (P\,d\theta+Q\,d\varphi)(K)=(P^2+Q^2)\partial_x\Theta(x,h),
\]
where \(P,Q\) in this display are evaluated on the graph and their derivatives are total. Before substituting \(t=h\), denote the ambient coefficients by \(F,G\). Then
\[
 Kf=(U_xF_t-U_tF_x)h_\varphi+(U_tG_x-U_xG_t)h_\theta.
\]
After division by \(P^2+Q^2\), each coefficient is a smooth function of \(x,h\). At each fixed \(x\) each term integrates to zero by periodicity, using an antiderivative in \(h\). A globally nonnegative evaluation would give \(\partial_x\langle\Theta(x,h)\rangle\ge0\), which contradicts the two strict mean values. This also covers the canonical primitive by taking \(U=0\). For a general gauge \(f(x,\theta,\varphi)\), the angular integration has extra terms, as in the explicit E48 gauge counterexample.

## Exact obstruction to local periodic generating sections

At the E55 pair fix \(s_0=s(y_0,l(y_0))\), \(S_0=A(x_0)/(s_0-x_0)\), and \(p_0=((1-s_0)S_0,s_0S_0)\). The larger constant section at \((y_0,l(y_0))\) stays strictly inside every admissible graph, and radial contraction takes it to the constant section at \(p_0\). A periodic generating section in the latter class is
\[
 (P,Q)=p_0+(V_\theta,V_\varphi),\qquad V\in C^\infty(T^2),
\]
with the cotangent convention of E52. It is a smooth embedded Lagrangian graph. Translation by \(dV\) is realized along the graph by a compactly supported Hamiltonian agreeing with a function of the angles on the compact swept region. If the entire translated section were disjoint from the closed graph domains, composing E52's compact Hamiltonian comparison with the inverse of this translation would displace the reference constant section. Translating that reference section to the zero section gives a contradiction to compactly supported Hamiltonian intersection on the cotangent bundle of a compact connected base. [Hofer, §I.1, Theorem 2, p. 409](https://www.numdam.org/item/AIHPC_1985__2_6_407_0.pdf#page=4)

Let \(J=P-Q\). Along \((\theta,\varphi)=(q,-q)\), any periodic generator has exact signed period
\[
 \frac1{2\pi}\int_0^{2\pi} J(q,-q)\,dq=J_0=(1-2s_0)S_0<0.10254,
\]
since the variable contribution is \(dV(q,-q)/dq\). At fixed \(x\) the height coefficient of \(J\) is \(1-2x\), which is positive for \(x\le79/200\). Its value at the upper wall is
\[
 J_u(x,\theta,\varphi)=J_b(x)+(1-2x)\epsilon\chi(x)W(\theta,\varphi),\qquad
 J_b(x)=\frac{24}{25}-\frac{48}{25}x-\frac52 x^2+(1-2x)\frac{13}{8}\rho(x).
\]
On the plateau, the exact interval bound below gives \(J_b>503/5000\), and \(1-2x\ge11/32\). On the rest of \([0,79/200]\) it gives \(J_b>11/100\). The latter bound exceeds \(503/5000+(11/32)\epsilon\). Thus for every \(x\) in this full interval
\[
 J_u(x,\theta,\varphi)>\frac{503}{5000}+\frac{11}{32}\epsilon W(\theta,\varphi).
\]
Use this first on a section intended to lie at or above the upper wall, including both walls in the E52 comparison chart. On the anti-diagonal the Haar mean of \(W=(1+\cos q)^2/4\) is \(3/8\). If \(x\le79/200\) all along that line, then the mean of \(J\) would exceed
\[
 \frac{503}{5000}+\frac{11}{32}\frac{3}{512}>0.10254,
\]
contradicting the exact period. The same conclusion for separation from every admissible graph holds with the E48 end convention, in which the fixed end intervals extend through the seams with sufficiently small neighborhoods. On the left end segment, for \(x\le1/16\) and \(t\ge7/16\), the minimum of \(J\) is \(J(1/16,7/16)=79/512>11/100\). The germ just across this seam retains the strict \(11/100\) bound by continuity. The right end germ has \(x>79/200\). At any point away from fixed end germs, uniform exteriority requires \(t\ge u\) by a smooth localized increase of an admissible height. Consequently the proposed section cannot remain in the local window or even in the larger region \(x\le79/200\). This comparison involves the whole anti-diagonal and retains all angles of the section.

For the linear trial, write \(B(P,Q)=t(P,Q)-l(x(P,Q))-1/8-71/100\) and \(g=\nabla B(p_0)\). The unique prescribed four-mode cancellation is given, up to a constant, by
\[
 V=\frac{\epsilon}{4}\left(
 \frac{\sin\theta}{g_P}+\frac{\sin\varphi}{g_Q}
 +\frac{\sin(\theta+\varphi)}{2(g_P+g_Q)}
 +\frac{\sin(\theta-\varphi)}{2(g_P-g_Q)}\right).
\]
It solves \(g\cdot dV=\epsilon(W-1/4)\). The derivative formula \(dx=(-x\,dP+(1-x)dQ)/(1+t)\) gives \(g=(1+x_0 d,1-(1-x_0)d)\) with \(d=(2\beta+l'(x_0))/(1+t_{x_0y_0})\). The bounds \(g_P>3\), \(g_Q<-3.4\), \(-0.37<g_P+g_Q<-0.35\), and \(g_P-g_Q>6.4\) follow from the rational exponential enclosure below. They give \(\max(|V_\theta|,|V_\varphi|)<0.008\). Along the fiber segments from \(p_0\), while \(t>1/4\), the derivative formula gives \(|x-x_0|<0.0064\), and \(t=S+1/4-2\beta x\) gives \(|t-t_{x_0y_0}|<0.032\). The positive actions start above \(0.8\), and \(t_{x_0y_0}>1.2\), so a first exit from the chart cannot occur along these segments. The exact-period contradiction applies to the full trial even though its linear residual would be positive.

## Rational enclosures

For the ordered-pair bound reuse E55's \(N=32768\) grid, bump enclosure, and suffix minimum. In its upper-bound loop take the maximum only over cells \([u,v]\) with \(u<5/16\) or \(v>21/64\), keeping every cell in the suffix computation. This gives the exact fraction above, including cells that straddle a plateau endpoint. The following additional checks use the same `bump_at`, `A`, and `D` functions defined by E55. All interval endpoints and arithmetic are rational. The lower bound on \(J_b\) on a cell uses the decreasing polynomial at its right endpoint, the minimum bump value at the endpoints, and the decreasing nonnegative factor \(1-2x\) at the right endpoint. A cell containing the bump center has an interior maximum, so the endpoint lower rule still holds.

~~~python
from fractions import Fraction as Q


def polynomial(x):
    return Q(24, 25) - Q(48, 25)*x - Q(5, 2)*x*x


def J_lower(u, v):
    bump_low = min(bump_at(u)[0], bump_at(v)[0])
    return polynomial(v) + Q(13, 8)*(1-2*v)*bump_low


nodes = [Q(5, 16) + Q(i, 64*1024) for i in range(1025)]
plateau_min = min(J_lower(u, v) for u, v in zip(nodes, nodes[1:]))
assert plateau_min == Q(177109328263517, 1759218604441600)
assert plateau_min > Q(503, 5000)
for u, v in [(Q(0), Q(5, 16)), (Q(21, 64), Q(11, 32)),
             (Q(11, 32), Q(3, 8)), (Q(3, 8), Q(79, 200))]:
    assert J_lower(u, v) > Q(11, 100)

x, y = Q(159, 500), Q(1411, 4000)
rho_y_low, rho_y_high = bump_at(y)
s_low = y + A(y)/D(y, rho_y_high)
s_high = y + A(y)/D(y, rho_y_low)
S_low, S_high = A(x)/(s_high-x), A(x)/(s_low-x)
assert 0 < s_low < s_high < Q(1, 2)
assert (1-2*s_low)*S_high < Q(10254, 100000)
assert Q(503, 5000) + Q(11, 32)*Q(3, 512) > Q(10254, 100000)
assert min(1-s_high, s_low)*S_low > Q(4, 5)
assert (1-2*Q(1, 16))*Q(7, 16)-Q(1, 4)+Q(1, 32)-Q(5, 512) == Q(79, 512)

t_low = S_low + Q(1, 4) - Q(5, 2)*x
t_high = S_high + Q(1, 4) - Q(5, 2)*x
assert t_low > Q(6, 5)
v = 16*x-6
rho_x_low, rho_x_high = bump_at(x)
factor = -Q(13, 8)*32*v/(1-v*v)**2
assert factor > 0
d_low = (Q(5, 2) + factor*rho_x_low)/(1+t_high)
d_high = (Q(5, 2) + factor*rho_x_high)/(1+t_low)
assert 1+x*d_low > 3 and 1-(1-x)*d_low < -Q(34, 10)
assert -Q(37, 100) < 2-(1-2*x)*d_high
assert 2-(1-2*x)*d_low < -Q(35, 100) and d_low > Q(64, 10)
~~~

The next comparison would require a nonlocal separating section or an explicit graph with a genuinely angle-dependent primitive whose evaluation is certified on the full boundary. The conditional \(1/32\) extension was not run because the \(1/64\) all-graphs obstruction remains unresolved.
