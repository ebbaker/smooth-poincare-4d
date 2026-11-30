# B41-E4 · Independent replay of the steep late-annulus closure

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Analytic replay at checkout `a3373c7d93f0`. The
request specifies GPT-6.2 Sol/ultra. Actual serving variant and effort are
unavailable to this reviewer. SHA-256 prefixes are `20b23cb45046` for the
final request, `2772dbc41117` for the integrated proof with its direct
total-integral test, `35545f68a00d` for B40, `1bc56b2451aa` for B39,
`cf0c14554c8e` for B38, `776caec0045e` for the paired folds, and
`cea82047114a` for the original disk.
[Final request](../research-progress/handoffs/REQUEST_STEEP_CLOSURE_FINAL_REPLAY_20261130.md) ·
[Integrated proof](../notes/STEEP_CLOSURE_20261130.md) ·
[B40](../notes/LATE_GAP_COST_20261130.md) ·
[B39](../notes/JOINT_ANGULAR_STEP_20261130.md)

The two physical rectangles certify a negative original-lift first-period
orbit in each chart when all four signed band comparisons hold. Their
quadratures give positive oscillation thresholds for the total integral
and for its difference from the B39 step on every fixed prepared input.
For any pair of attained B39 minimizing labels, the prescribed
outward corrections with sufficiently narrow supports give at least
\(2(n+1)\) distinct negative simple orbits alongside the two positive
selected orbits. The original disk gives an additional interior negative
orbit in the original lift if a correction center belongs to its closed
height-closure interval. The disk test requires a comparison of actual
heights on the same input.

## Original plateau and physical twist

Use the fixed oriented smooth Riemannian puncture, signed compact-frame
coefficient in \(\Lambda^-_p\), exact self-dual \(\Omega=d\alpha\), marked
pole, cap, line, attaching collar and known parametrized compact side. On
the positive lift \(f=\rho^2/2-z^2,\ h=z\rho^2>0\) and
\(\alpha=(P/\ell-f)dt-h\,d\phi\), \(P=\int_Z\alpha>0\). The two charts
retain both rounded exits at the post-shear label \((u,q)\), with the
outgoing inlet \(S_\sigma^{\rm ang}T(u,q)\) in phase 1 and \(T(u,q)\) in phase
2. The common primitive contributes \(-h_*\sigma\) once in phase 1 and
\(\tau\bar H_i(q)\) on the plateau. The full-azimuth late slab has length
\(D=\ell/4\). Its smooth displacement \(G(b,h)\) and its deck copy lie in
the signed vertical collar with \(\|G\|_\infty<c\). The ambient vertical
flow uses a cutoff equal to one on the entire traversed vertical range.
It fixes \(Z,\Delta\) and the marked sets. The constant-height suffix
adds the angle \(S'(h)\) and the raw integral \(S(h)-hS'(h)\) for
\(S=\int G\,db\).
[Taubes, (1.1)–(1.3)](https://arxiv.org/pdf/math/9901142#page=2) ·
[Upstream endpoints](../notes/INWARD_CUTOFF_20261130.md#both-physical-exits-and-the-primitive-at-the-changed-endpoint) ·
[Full-azimuth clearance](../notes/JOINT_ANGULAR_STEP_20261130.md#where-the-two-passages-meet)

At fixed output \(x\), use
\(t-g(x+b_{\rm p}\sin2t)=q+d_i\) and put
\(p=x+b_{\rm p}\sin2t\), \(A=1-2b_{\rm p}\cos(2t)g'(p)>1\).
Differentiation gives \(t_q=1/A\), \(t_x=g'(p)/A\) and \(u_x=1/A\).
For \(r=u-x-\tau k_i(q)\) and \(E=t+g(x)-q+\delta\),
\[
 r_x=E_q=1/A-1\in(-1,0),\qquad
 E_x=g'(p)/A+g'(x)<-3\ell/L.
\]
On either equal-angle ridge the derivative of its output is
\((A-1)/(g'(p)+Ag'(x))\in(-2b_{\rm p},0)\).
Consequently \(D'_i(q)=u_q+(u_x-1)x_b'\) on the old ridge exceeds
\(2b_{\rm p}\cos2q\). This gives
\(a_1>\sqrt2 b_{\rm p}\), \(a_2>2b_{\rm p}\). The shifted ridge obeys
\(0<x_\delta-x_b<\epsilon a_i/16\) and \(x_\delta<v_i\). Its height
mismatch differs from that on the old ridge by less than
\(\epsilon a_i/16\).
[Original material rectangles and plateau rule](../notes/PAIRED_FOLDS_20261130.md#a-finite-kick-prescribed-from-the-physical-twist) ·
[Shifted ridge estimates](../notes/JOINT_ANGULAR_STEP_20261130.md#both-angular-sheets-and-their-endpoint-signs)

On \([1,10/9]\) in phase 1 the cutoff satisfies
\(\theta(10/9)=61/72\), and the primitive integral of
\((1+s^2)/2\) from \(1\) to \(10/9\) is \(257/2187\). Using
\(0.99\le a_{1,s}/a_1\le1.01\) in the two shear terms yields the
uniform lower shear ratio \(948337/1749600\) and the right endpoint
upper ratio \(775901/1166400\). These give the left and right
ridge mismatch margins \(37/200\) and \(192211/933120\) in units
\(\epsilon a_1\), with width \(W<\epsilon a_1\sqrt2/9\). In phase 2
the first zero of the smooth shear after \(s=2\) occurs at
\(s_*\in(2,3]\). The signs at \(2,s_*\) give margins at least
\(841/800,767/400\) in units \(\epsilon a_2\) and width
\(W<\epsilon a_2\). Each margin exceeds \(W+\lambda_i\) in its
physical scale, where \(\lambda_i\le\epsilon a_i/200\).
[Actual cutoff](../notes/INWARD_CUTOFF_20261130.md#geometry-on-the-given-ball)

The fixed input plateau contains the interval hull of all \(v_i,x_b\)
over the relevant angles with padding \(\tau K_i\), where
\(K_i=\sup|k_{i,\mathrm{old}}|\) and
\(\tau K_i\ge(99/32)\epsilon a_i\) by the old shear at \(s=2\).
The two test inputs \(v_{i,\delta}\pm(W+\lambda_i)\) fit because
\(\delta/\gamma+W+\lambda_i<\tau K_i\), and their outputs bracket
the whole proposed product since \(X_{i,u}>1\). The reconstructed
post-shear label has \(u-x>0\), using the lower bound on \(D_i\),
the B39 mismatch error and \(|r_x|<1\). With \(k_i\ge0\) on both
windows, its launch lies between \(x-\tau K_i\) and \(u\), inside
the plateau. For comparison to \(v_i(q)\), convexity puts the entire
post-shear segment and its translated launches in the plateau. All
intermediate outputs lie between \(x_b(q)\) and \(x\) in the guarded
core by monotonicity. The pre-B39 angular bound \(|Q_i-q|<\pi\)
holds throughout the original material rectangles by the paired-fold
construction. These are the physical paths needed for the height
product and for the action integral, including parts outside the
thinner auxiliary B39 strips.
[Plateau and pre-B39 angular bound](../notes/PAIRED_FOLDS_20261130.md#a-finite-kick-prescribed-from-the-physical-twist)

## Signed quadratures and the round graph

Let \(H(x)=h_*+L^3x\), \(B=S-S_\delta\) on the core, with
\(S_\delta=\delta(h-h_c)\). If
\(W_i=\mathcal A_i+\tau\bar H_i+H(x)(Q_i-q)\), then
\(\partial_h(W_i+S_\delta)=E\) at fixed \(q\). Indeed the old endpoint
formula at fixed \(q\) is \(d\mathcal A_i=-h\,dQ_i\). The two signed
quadratures, with bands \([l_-,u_-]\), \([l_+,u_+]\) and
\(w_i=L^3\lambda_i/2\), are
\[
 M_{i,-}=L^3\!\int_{l_-}^{u_-} E(q_R,x)\,dx,qquad
 M_{i,+}=-L^3\!\int_{l_+}^{u_+} E(q_L,x)\,dx .
\]
Integration of the actual residual \(E+B'(h)\) over the lower band
at \(q_R\) gives \(M_{i,-}+B(H(u_-))-B(H(l_-))\). The negative of the
upper integral at \(q_L\) is \(M_{i,+}+B(H(l_+))-B(H(u_+))\).
The margin on each band is at least
\((3\ell/L)L^3\int_{\lambda_i/2}^{\lambda_i}v\,dv
=9\ell L^2\lambda_i^2/8\).
Positivity of the two signed integrals yields two distinct physical
height cuts where the angular residual has the needed opposite signs
throughout the angle window, using \(E_q<0\). The left and right
height mismatch signs were proved on the whole product. Interpolation
with the two outward affine coordinate components preserves a nonzero
boundary vector, so the degree gives a zero at \(j=0\) in each chart.
In particular it suffices that \(\operatorname{osc}_I(B)\) be less than
the least of the four margins. This argument permits smooth integrals
with arbitrarily steep slopes.

For the specified padding,
\(x_b(q_R)<l_-<u_-<x_\delta(q_R)\), since the old ridge decreases and
the padding is at most half its separation from \(z^-\) at \(q_R\).
Here \(0<E(q_R,x)<\delta\), giving \(M_{i,-}<\delta w_i\).
At the admitted round graph \(S=0\), the lower signed difference is exactly
\(\delta w_i\) and the strict lower-band test fails in both charts.
Thus the collar width does not prove this test for its whole graph
class. The old negative orbits on the round graph follow from the
old comparisons. The existence of negative orbits for every admitted
graph of the full collar width remains open at this step.
[Band construction and comparison](../notes/STEEP_CLOSURE_20261130.md#both-height-band-margins-and-the-net-integral)

## Bands for the total integral

Center the same degree test on the old equal-angle ridge
\(x_b(q)\) and use \(E_0=Q_i-q\). The first-gap shift \(\sigma\) in
phase 1 stays in \(Q_i\). With
\(z_0^-=x_b(q_R)\), \(z_0^+=x_b(q_L)\), \(W_0=z_0^+-z_0^-\), put
\(\lambda_{i,0}=\tfrac12\min\{\epsilon a_i/100,
\operatorname{dist}([z_0^-,z_0^+],\partial I_x)\}\).
The original ridge satisfies the same width estimate as the shifted
ridge. The original mismatches have the designated signs and the
tabulated margins with the B39 error removed. The two inputs
\(v_i(q)\pm(W_0+\lambda_{i,0})\) fit inside the old plateau and
bracket every required output. On the inverse,
\(u-x\ge D_i-W_0-\lambda_{i,0}>\lambda_{i,0}\):
the normalized lower bounds are \(0.99-\sqrt2/9-1/200\) and
\(1.98-1-1/200\). Even when \(x\) is below \(z_0^-\), the actual
launch \(u-\tau k_i(q)\) lies above \(z_0^--\tau K_i\) and at most
\(u\). The plateau and monotone-output argument therefore covers the
full product and the comparison segment back to \(v_i(q)\).

The quadratures use \(E_0\) and the signed differences of \(S\), with
the same lower bound \(9\ell L^2\lambda_{i,0}^2/8\) in either band.
This certifies a \(j=0\) negative orbit per chart whenever the four
strict comparisons hold, in particular at sufficiently small
\(\operatorname{osc}_I S\). The round graph passes the recentered
test. The collar supplies the strict upper bound \(2Dc\) on each
signed difference of \(S\), while the comparison of that upper bound
to the four recentered margins remains unevaluated on the fixed
preparations.
[Direct total-integral version](../notes/STEEP_CLOSURE_20261130.md#both-height-band-margins-and-the-net-integral)

## Constant-height escape and orbit count

The height residual in post-shear coordinates has derivative \(1-A<0\)
with respect to \(u\). Thus each selected B39 minimum has a local smooth
height-closing graph in \(q\), including degenerate minima. For constant
output \(x_0\) its only possible post-shear label is
\(u=x_0+\tau k_i(q)\). Since \(x_b(q_0)<x_0<v_i(q_0)\), the entire
padded interval \(x_0\pm\tau K_i\) lies in the original plateau.
The support and late height retain strict clearance. At any first
interior limiting point of the constant arc the same derivative gives
a continuation. If it stayed constant to \(s_R=3/2\) or \(3\), the shear
would be zero there. The ridge mismatch is then greater than
\((0.99s_R-1/16)\epsilon a_i\), while the distance from its ridge
output to \(x_0\) is at most \(b_{\rm p}\epsilon\) in phase 1 or
\(2b_{\rm p}\epsilon\) in phase 2. Comparison along the plateau
with \(|r_x|<1\) contradicts height closure at the endpoint. After the
initial constant part a short continuation therefore reaches a height
different from both selected heights. Along this path the straight
comparison to the old angle-matched label remains physical by the
same plateau and core argument.

Fix \(N>\max_i[-m_i(\delta)/(2\pi H_i)]\). The B39 deficits and
\(2\pi n h_{\max}\le2\kappa P\), \(\kappa=729/(1664\sqrt3)\),
give \(N>n\). At a selected center the B40 bump has derivative
\(-2\pi N\), nonnegative value and supremum at most
\((4\pi N+1)\eta\) for half-width \(\eta\). With one bump per distinct
height, all collar and oscillation bounds hold for sufficiently small
widths after the slopes and the paths have been fixed. At each
selected launch the residual is \(-2\pi N\) and the closed action
is \(m_i(\delta)+B(H_i)+2\pi NH_i>0\). At the chosen endpoint off
both supports it is greater than \(-\pi+\delta\). Continuity therefore
gives closures at every \(j=-N+1,\ldots,-1\) on each path.

At any such closure the exact action gain over the pre-B39 value is
\[
 S(h)-2\pi jh+\int_0^{q-Q_i}[h(t)-h],dt .
\]
The angle span has absolute value below \(\pi\), and all heights lie in
\((0,h_{\max})\). For \(j\ge-n\) the gain is below
\((1/4+3\kappa)P\), strictly below the uniform old deficits.
In fact the angular integral is nonpositive here since \(h(t)\)
increases with \(t\). In particular the closures at \(j=-n,\ldots,-1\)
and the band closures at \(j=0\) are negative. Each has lifted
angular increment \(2\pi(j-n)\). The two visits give the first period
because base time is strictly monotone and the one-visit deck
identification reverses the sign of height. The intervening entrance
thus lies on the opposite physical height sheet in the original
entrance coordinates. Each first-period orbit meets the chosen
positive entrance once. Distinct windings at that entrance and
disjoint phase charts prove the stated count.
[Winding and action budget](../notes/LATE_GAP_COST_20261130.md#how-much-action-fits) ·
[Original disjoint charts](../notes/PAIRED_FOLDS_20261130.md#reaching-both-orbits-on-the-embedded-boundary)

## Disk membership and signed boundary degree

Use \(q=y-3r/2\) on \(D_r\). The shifted disk map is
\(U T^2 U^{-1}\). On the disk, \(|q|,|q+g(p)|<\pi/4\)
using \(r\le1/8\), \(r\sup|g'|\le1/16\),
\(|p|\le(1+5b_{\rm p})r\), \(b_{\rm p}<1/20\).
Thus when the kicks cancel their middle angle is \(-q\).
The scalar equation \(g(x-b_{\rm p}\sin2q)=-2q\) is bracketed by
\(-r,0\) for every \(y\in[-r,r]\). At \(-r\), the lower bound is
\(g(p)>9(1-5b_{\rm p})r>5r\). At zero \(g(p)<0\).
Both arguments are within the original two-radius height allowance.
The unique scalar root
\(x_D(q)=g^{-1}(-2q)+b_{\rm p}\sin2q\) has
\(0<x_D'<1/3\), \(x_D<0\) and \(|x_D|<|q|/3\).
The squared radius decreases for \(y\le0\) and is below \(r^2/2\)
for \(0\le y\le r/2\). For \(y\ge r/2\) its derivative is
\(2(y+x_Dx_D')>0\). Its values at \(y=\pm r\) exceed \(r^2\).
The physical part is one compact arc with strictly increasing height
image \(J_D\). The uncorrected residual
\(\xi=-2q+g(x_D(q))\) belongs to \((0,5/8]\).
[Original guard and disk](../notes/SECTION_DISK_AND_FINITE_RETURN_20261130.md#choosing-the-disk-on-the-old-return) ·
[Inward disk bounds](../notes/INWARD_CUTOFF_20261130.md#the-original-section-disk-and-the-boundary-criterion)

Along the arc the actual residual is \(F_D=\xi+\delta+B'(H(x_D))\).
At a center in the closed interval \(J_D\) it is strictly negative.
Choose an adjacent interior point of the arc at a different height
from both centers, then take widths small enough for it to miss both
supports. There \(F_D>0\). This gives an interior \(j=0\) zero even
when the center is exactly on the edge. The closed action gain over
the inward value is
\(\delta(h_D-h_c)+B(h_D)+h_D\xi<37P/512\) for
\(\|B\|_\infty<P/512\). The old disk upper bound gives action
\(<-458P/512\). If both centers miss \(J_D\), the supports can
miss the entire closed interval, so \(0<F_D<1\) there and the disk
has no periodic closure in any lift.

On the disk \(\partial_x(X_D-x)>0\). Traversing the circle positively
in \((x,y)\), its first displacement component crosses from positive
to negative at the upper intersection with the arc and from negative
to positive at the lower intersection. These are transverse
intersections by the squared-radius test. The degree of
\((X_D-x,F_D)\) is
\((\operatorname{sgn} F_{D,\mathrm{top}}-
\operatorname{sgn} F_{D,\mathrm{bottom}})/2\). For narrow supports an
endpoint has negative sign exactly when it is a center. Degree zero
allows interior orbit closure, including when a center lies in the
interior of \(J_D\). The disk action bound uses the value at a closed
launch. The older sufficient disk criterion uses the uniform edge
error \(<3mr/4\) and the one-sided uniform disk action error
\(<519P/512\). The collar amplitude supplies neither of those
derivative-dependent errors. The outstanding disk comparison is the
ordering of the selected \(H_i\) relative to \(J_D\) on a supplied
marked input.
[Disk formulas and comparison](../notes/LATE_GAP_COST_20261130.md#the-original-disk-on-the-same-graph)

## Matched controls and whole-boundary scope

The Gerig control uses one completed standard puncture and two actual
affine compact sides. Gerig Example 1.7 supplies the single twisted zero
and completed standard end. Taubes (2.6)–(2.7) supply the first annular
matching. On a translated boundary \(Q=2+h_\pm+2d_G\Re W-d_G^2\),
so the tangential term \(2d_G b'_G(Q)d\Re W\wedge\alpha_0\) is part of
the same exact trace. The signed step and period conclusions are the
project's estimates for these two insides at a common sufficiently small
\(d_G>0\), in the Euclidean physical clock. On \(H_+\) the estimate
gives every invariant mean at least \(3U/(8\tau_G)>0\) despite two
consecutive negative open integrals. On \(H_-\) it gives a simple
orbit of action \(P_G[-\pi a_Gd_G^2+O(d_G^4)]<0\).
[Gerig, Example 1.7](https://arxiv.org/pdf/1905.10938v3#page=3) ·
[Taubes, (2.6)–(2.7)](https://archive.intlpress.com/site/pub/files/_fulltext/journals/mrl/2006/0013/0004/MRL-2006-0013-0004-a006.pdf#page=3) ·
[Project control replay](LATE_GAP_CONTROLS_REPLAY_20261130.md#two-matched-gerig-insides)

On each ball certified above, an actual negative simple orbit gives a
negative whole-boundary invariant probability mean by normalization with
its own finite positive outward period. An exact correction of the
primitive changes no closed integral, and every closed difference of
boundary primitives on the three-sphere is exact. The recognition route
requires an outward-positive mean lower bound on every invariant
probability of the entire boundary of a known cap-free ball enclosing
the full zero set, on each marked smooth type. This replay concerns the
specified preparations and admitted graph subclasses. The native
Miller–Schupp minus \(n=2\) cap-free ball localization stays with the
named-spheres child. The determinant-\(5h\) same-current complete trace
and strict shell or paired exterior error measurement stay with
Master-2 DEC/B07 and LCP B37.
[McDuff, Theorem 5.2 and Note 5.3](https://www.numdam.org/article/AIF_1987__37_1_107_0.pdf#page=18) ·
[Native intake](../01_named_spheres_and_variants/notes/LCP_B21_NATIVE_BALL_INTAKE_20261129.md) ·
[Same-current intake](../../../master-2/reviews/DEC_ACTUAL_MEASUREMENT_INPUT_20261129.md)
