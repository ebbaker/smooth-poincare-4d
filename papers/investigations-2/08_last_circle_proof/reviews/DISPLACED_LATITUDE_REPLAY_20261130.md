# Independent action replay for the displaced swept-disk ball

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E assignment specifies GPT-6.2 Sol/ultra. Actual serving variant and effort are unavailable to the reviewer. Checkout `2369602547e4`. SHA-256 prefixes are `325f706ad3ea` for the request, `bb18c683a308` for the input and `cf5c3fd0d19c` for the preceding handoff. The prepared exact tube, the positive core period and the existing smooth ball are shared premises. The pullback, oriented field, period, action and bounds below were reconstructed for this review. [Frozen request](../research-progress/handoffs/REQUEST_DISPLACED_LATITUDE_20261130.md) · [Marked input](../notes/SWEPT_TUBE_BALL_20261130.md) · [Preceding handoff](../continuation-notes/ADVERSE_LATITUDES_AND_DISK_ATTACHMENT_20261130.md)

**Assessment.** The outward graph moves both lifted sheets of each of the two old test tori into the interior of the new ball. For every permitted amplitude \(0<\delta\le R/8\), a full torus on the replacement plateau has simple closed characteristics of the original winding and action strictly below \(-583P/512\). A separate periodic torus at \(q=1/7\) persists on the untouched shell. Their invariant probabilities obstruct a positive characteristic evaluation in every boundary primitive.

## Original marks and both coverage tests

Use the actual cap-free core of the prepared, oriented Riemannian one-circle puncture. Keep the original pole, its signed coefficient, the conformal data, the standard end, the cap with its line and attaching collar, and the same embedded disk and rounding. Keep the original closed self-dual form \(\Omega=d\alpha\) and the product metric in the exact chart. On its oriented normal double cover, \(t\bmod 2\ell\), the orientation is \(dt\wedge dx_1\wedge dx_2\wedge dz\) and the deck map sends \((t,x_1,x_2,z)\) to \((t+\ell,x_1,-x_2,-z)\). The base orientation gives \(P=\int_Z\alpha>0\) and \(a=P/\ell\). The input fixes an integer \(n\ge1\) with \(R=12\ell/(13\pi n)\) and \(R^2\le a/2\). [Taubes, equation (1.1) and the flat metric, p. 222](https://arxiv.org/pdf/math/9901142#page=2) · [Exact twisted preparation](../../../master-2/notes/TWISTED_CIRCLE_DENSITY_20261127.md) · [Signed core period](../../03_lines_and_broken_fibrations/notes/CORE_PERIOD.md)

Take \(b=z/N\), \(q=|b|\), \(N^2=x_1^2+x_2^2+z^2\). The cooriented retained shell includes the full band \(1/8<q<1\) in the chart. In the changed band the new sphere \(H_\delta\) has radial graph \(N=r(b)=R+\delta\eta(|b|)\) with its inside at lower \(N\). Here \(\eta\) is a smooth bump valued in \([0,1]\), supported in \([1/6,3/4]\), and equal to one on \([1/5,3/5]\). The clearance prescription keeps the radial modification away from the other boundary faces and the cap, inside the exact chart. The bump extends smoothly by zero, so the graph joins the unchanged shell smoothly. The original equatorial sweep stays in place.

At the old radius the phase map on the \(q=1/4\) torus is \(\phi/(2\pi)-nt/(2\ell)\bmod 1\), using the positive sheet. The entire torus lies in the interior of the plateau in the angular variables, so both old lifts are moved at every phase. For the old action-zero torus, let \(\sigma=a/R^2\ge2\) and \(\xi=q^2\). The old normalized density, obtained from the constant-radius formula below, is \((1+3\xi^2)/2+\sigma(3\xi-1)\). It is strictly increasing, negative at \(\xi=1/16\) and positive at \(\xi=1/3\). Thus its unique zero has \(1/4<q_*<1/\sqrt3<3/5\), and both lifts of that old torus also lie in the interior of the plateau in the angular variables. For \(\delta>0\) all these old points at \(N=R\) lie strictly inside the displaced boundary.

## Outward field across the graph

Write \(\phi=\arg(x_1+ix_2)\). In coordinates \((t,N,\phi,b)\) the ambient volume is \(N^2dt\wedge dN\wedge d\phi\wedge db\). The product metric in these coordinates is

\[
dt^2+dN^2+N^2(1-b^2)d\phi^2+\frac{N^2}{1-b^2}db^2.
\]

On the graph put

\[
F=\tfrac12r^2(1-3b^2),\qquad J=r^3b(1-b^2),\qquad
D=r^2\sqrt{1+(1-b^2)(r'/r)^2}.
\]

The square root is the graph contribution to the induced metric volume. The outward normal points toward increasing \(N-r(b)\), giving \(\nu=-D\,dt\wedge d\phi\wedge db\) in the ambient orientation. Pulling back \(\Omega=dt\wedge df+d\phi\wedge dh\), with \(f=\rho^2/2-z^2\), \(h=z\rho^2\) and \(\rho^2=x_1^2+x_2^2\), gives \(F'dt\wedge db+J'd\phi\wedge db\). Thus \(\iota_K\nu=\Omega|_{TH_\delta}\) gives the physical vector field

\[
K=-\frac{J'}{D}\partial_t+\frac{F'}{D}\partial_\phi . \tag{1}
\]

The deck map sends \((t,\phi,b)\) to \((t+\ell,-\phi,-b)\). Since \(r,F,D\) are even and \(J\) is odd, it preserves the volume and the two-form and carries (1) to itself. The two sheets at a fixed positive \(|b|\) project to one embedded torus downstairs, represented injectively by its positive sheet with periods \(2\ell\) and \(2\pi\). In particular the transition regions of the radial bump also have complete invariant level tori. In them (1) uses the actual slope \(r'\).

The tube primitive \(\alpha_0=(a-f)dt-h\,d\phi\) is smooth at the axis since \(h\,d\phi=z(x_1dx_2-x_2dx_1)\). It descends by the deck action and has derivative \(\Omega\). Its period on the quotient core circle is \(a\ell=P\). The closed difference from the given primitive has zero core period, hence is exact by retraction of the tube to \(Z\). A smooth cutoff of a potential gives one ambient exact correction that realizes \(\alpha_0\) near the tested tori. In this gauge the general graph density is \(((F-a)J'-JF')/D\).

## Negative plateau orbit in the original clock

Put \(L=R+\delta\). On the plateau \(r=L\) is constant and (1) reads

\[
K=-L(1-3b^2)\partial_t-3b\partial_\phi,
\qquad G=\alpha_0(K)=L\left[-a(1-3b^2)+\tfrac12L^2(1+3b^4)\right]. \tag{2}
\]

For \(0<b<1/\sqrt3\) the angular winding per decreasing double base turn is \(-3\ell b/[\pi L(1-3b^2)]\). Equating this to \(-n\) fixes the equation

\[
\frac{b_\delta}{1-3b_\delta^2}=\frac4{13}\frac LR.
\]

The left side strictly increases from zero to infinity on this interval. At \(L=R\) the solution is \(1/4\). For every permitted \(\delta>0\), the equation and \(L/R\le9/8\) imply \(1/4<b_\delta\le L/(4R)\le9/32\). This entire range lies strictly in the plateau and has \(b_\delta^2<1/12\). The actual positive physical return time and angular increments are

\[
T_\delta=\frac{2\ell}{L(1-3b_\delta^2)},\qquad
(\Delta t,\Delta\phi)=(-2\ell,-2\pi n).
\]

The positive sheet represents the quotient injectively and the monotonically decreasing \(t\) makes one period of length \(2\ell\) at this return. Hence every trajectory on the torus is simple. Integrating the descended primitive in this orientation yields

\[
\mathcal A_\delta=-2P+\ell L^2\frac{1+3b_\delta^4}{1-3b_\delta^2}
<-2P+\frac{81}{128}\frac{49}{36}P=-\frac{583}{512}P. \tag{3}
\]

Here \(L^2\le81a/128\), and \(b_\delta^2<1/12\) gives the strict factor bound \(49/36\). Since \(T_\delta\le8\ell/(3R)\), the orbit's mean satisfies \(G<-1749aR/4096\). Both bounds hold uniformly through the permitted amplitudes on the fixed input.

At \(q=1/7\) the original shell remains intact because \(1/8<1/7<1/6\). Formula (2) with \(L=R\) gives one decreasing double base turn in time \(49\ell/(23R)\) with angular winding \(-91n/184\). The simple physical period is \(d\,49\ell/(23R)\) for \(d=184/\gcd(n,184)\), since \(91\) and \(184\) are coprime. Its action is \(d[-2P+(1202/1127)\ell R^2]\le-(1653/1127)dP\).

## Gauge and realizable transitions

The displaced ball is smoothly parametrized, so \(H^1(H_\delta;\mathbb R)=0\). Any other primitive of the boundary trace differs from the restriction of the corrected ambient primitive by \(dg\). Every closed action above is unchanged and the normalized physical time probability of each closed trajectory has the same mean in any such gauge. The plateau and untouched orbits lie on complete level tori of the actual boundary field. At any physical step \(\tau>0\), the graph band has the translation map \((t,\phi)\mapsto(t-\tau J'/D,\phi+\tau F'/D)\) on each represented torus. This identifies its realizable edges by intersecting each start cell on the torus with the inverse translate of each end cell, admitting all choices on overlaps.

At \(\tau=T_\delta\), every cell of a whole-boundary cover that meets the plateau torus has a realized self-transition. Its raw segment action is (3) in every gauge, so any certified lower edge weight is strictly negative. At another fixed physical step, follow a plateau trajectory for \(m\) steps and assign any valid cells. The sum of its edge weights is bounded above by \(m\tau G+g(\Phi_{m\tau}x)-g(x)\). The endpoint term is bounded. In a finite graph with finite weights, removal of cycles leaves a simple residual path of uniformly bounded length. Thus if every cycle had mean greater than \(\tau G\), the lower bound from those cycles would contradict the upper bound for large \(m\). These conclusions use actual trajectories on the displaced ball at every step.
