# Signed variation on the cleared height-closing loci

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. B42-E2 of the [frozen request](../research-progress/handoffs/REQUEST_FULL_COLLAR_20261130.md), revision 1, input checkout 4fd38228698d. This is fixed execution of the one-dimensional comparison. The recommended configuration is GPT-6.2 Sol/ultra. Actual serving variant and effort are unavailable. The input hashes begin 2772dbc41117 for [B41](../notes/STEEP_CLOSURE_20261130.md), 942a3f3a5c99 for its [integrated replay](STEEP_FINAL_REPLAY_20261130.md), 35545f68a00d for [B40](../notes/LATE_GAP_COST_20261130.md), 1bc56b2451aa for [B39](../notes/JOINT_ANGULAR_STEP_20261130.md), and cf0c14554c8e for [B38](../notes/INWARD_CUTOFF_20261130.md).

For a compact family of compared height-closed paths, each path must stay in one open gap between the certified negative windings. The sharp collar budget for a fixed gap assignment is the maximum of two signed integral excursions of the shared slope bounds. The original unshifted B41 rectangles give a positive necessary excursion. A common affine slope gives a conditional avoidance profile on the compared portions of both full windows and the original disk. The frozen input leaves the comparison with the late collar half-width open.

## Windings and the disk

Use the original oriented Riemannian puncture, signed compact-frame coefficient in \(\Lambda^-_p\), exact self-dual \(\Omega=d\alpha\), and the known compact side containing the whole twisted \(Z\) and its spanning disk \(\Delta\). On the positive lift retain \(b=e-t,\ h=z_{\rm ax}\rho^2>0,\ f=\rho^2/2-z_{\rm ax}^2,\ \alpha=(P/\ell-f)dt-h\,d\phi\), and the deck rule \((t,\phi,h)\mapsto(t+\ell,-\phi,-h)\). Keep the two original material charts with \(q=q_i+\epsilon s,\ 1\le s\le3\), and the old section disk \(D_r\). The total smooth signed change \(G(b,h)\) has support in the fixed all-azimuth slab of length \(D=\ell/4\) and height interval \(I^+\), with \(\|G\|_\infty<c\). Put \(S(h)=\int G(b,h)\,db\), so \(\|S\|_\infty<Dc\). The characteristic keeps \(h\) there. Its angle and action additions are \(S'(h)\) and \(S(h)-hS'(h)\). Derivatives and integrals below use physical \(h=h_*+L^3x\). [Taubes, (1.1)–(1.3)](https://arxiv.org/pdf/math/9901142#page=2) · [B40, equations (1)–(2)](../notes/LATE_GAP_COST_20261130.md#a-scalar-integral-its-derivative-and-the-winding)

At a physically cleared height-closing point put \(\xi_i=Q_i(u,q)-q\), with \(r_i=u-X_i(u,q)-(5/4)k_i(q)=0\). The remaining residual is \(\xi_i+S'(h)\), equivalently \((\xi_i+\delta)+(S-S_\delta)'(h)\) on \(I\). All levels \(2\pi j,\ j\ge -n\), give negative first-period action wherever the old equal-angle comparison segment is cleared and \(|\xi_i|<\pi\). This uses the old deficit and B40's bounds on the gain from \(S-2\pi jh\) and the endpoint integral. The physical angular increment at closure is \(2\pi(j-n)\). The positive heights at both entrances and strictly decreasing base time give the first physical period. [B40, equations (2), (5)–(6)](../notes/LATE_GAP_COST_20261130.md#how-much-action-fits)

On B41's compact height-closing disk arc, with strictly increasing image \(J_D\subset I\), the residual is \(\xi_D+S'(h)\) with \(0<\xi_D\le 5/8\). At level \(2\pi j\) the action is \(\mathcal A_{\rm in}+S(h)+h\xi_D-2\pi jh\). On the old disk \(\mathcal A_{\rm in}<-495P/512\). For \(j\ge-n\) the gain is strictly below \((1/8+2\kappa+5\kappa/(8\pi n))P<495P/512\), where \(\kappa=729/(1664\sqrt3)<33/128\) and \(n\ge1\). Thus the same levels are negative on the disk, including its arc endpoints. These exact tests permit slopes beyond the range of the old uniform disk error tests. [B41 disk replay](../notes/STEEP_CLOSURE_20261130.md#the-original-disk) · [Pre-step disk action](../notes/INWARD_CUTOFF_20261130.md#the-original-section-disk-and-the-boundary-criterion)

## One slope at repeated heights

Take a compact set \(\mathcal C\) of compared height-closed launches in the two original windows and disk, with continuous maps \(h:\mathcal C\to I\) and \(\xi:\mathcal C\to(-\pi,\pi)\). Retain chart and launch coordinates even at equal heights. Let \(J\subset I\) be the interval hull of the height image. Every avoiding residual sends each connected path into one component of the complement of the certified windings,
\[
 (-\infty,-2\pi n),\qquad (2\pi j,2\pi(j+1)),\quad j=-n,-n+1,\ldots .
\tag{1}
\]
The bottom gap has one finite bound. A fold or stationary point in height does not permit switching gaps. Adjacent gaps share a forbidden endpoint. For an arbitrary compact family use a locally constant gap assignment on \(\mathcal C\). Any avoiding residual yields one with finite image, by compactness and continuity. In particular for finitely many compact connected paths the assignment is constant on each path and agrees on intersections in launch space.

For a fixed assignment write \(\beta_-(p),\beta_+(p)\) for its gap endpoints at \(p\in\mathcal C\), with \(\beta_-=-\infty\) for the bottom gap. The shared slope satisfies
\[
 L(h)<S'(h)<U(h),\qquad
 L(h)=\sup_{p:\,h(p)=h}[\beta_-(p)-\xi(p)],\qquad
 U(h)=\inf_{p:\,h(p)=h}[\beta_+(p)-\xi(p)].
\tag{2}
\]
The empty fiber has \(L=-\infty,\ U=+\infty\). Finite extrema are attained by compactness of each gap class, including at path endpoints and tangencies. A single repeated height with \(L\ge U\) rules out that assignment. The spread in \(\xi\) is less than \(2\pi\) at each shared height, so ordinary indices differing by at least two are incompatible there. The bottom gap likewise cannot share a height with any ordinary gap above \(j=-n\). Adjacent assignments still require (2).

Assume \(L<U\) everywhere and choose finite \(M\) above the absolute values of all finite constraints in (2). Put \(L_M=\max(L,-M)\), \(U_M=\min(U,M)\). The sharp infimum of \(\operatorname{osc}_J S\) for this fixed assignment is
\[
 \begin{split}
 W&=\lim_{M\to\infty}W_M,\\
 W_M&=\max\left\{0,\
 \sup_{a<b,\ a,b\in J}\int_a^b L_M(h)\,dh,\
 \sup_{a<b,\ a,b\in J}-\int_a^b U_M(h)\,dh\right\}.
 \end{split}
\tag{3}
\]
The integrals are signed over ordered physical heights. The limit exists since \(W_M\ge0\) decreases. Taking \(M\) above the slope bound of a candidate profile proves necessity by integration of (2). A bound on total variation or a sum of separate costs can overestimate this oscillation because signed increments may cancel.

For sufficiency with bounded nonstrict slope bounds \(l\le u\), let \(W(l,u)\) denote the right side of (3) for these functions. For \(h,y\in J\) put
\[
 K_y(h)=
 \begin{cases}
 \int_y^h l(v)\,dv,&y\le h,\\
 -\int_h^y u(v)\,dv,&y\ge h .
 \end{cases}
\]
Each \(K_y\) has increments between the integrated bounds. Its supremum \(B(h)=\sup_y K_y(h)\) inherits those increment inequalities because they hold uniformly in \(y\). The choice \(y=h\) and the definition of \(W(l,u)\) give \(0\le B\le W(l,u)\). Thus \(B\) is Lipschitz with the required almost-everywhere slope.

For strict smooth slopes, \(L_M\) is upper semicontinuous and \(U_M\) lower semicontinuous by taking convergent extremizing launches in the finitely many compact gap classes. The gap is uniformly positive on \(J\). Approximate from above and below respectively by
\[
 l_k(h)=\sup_{y\in J}(L_M(y)-k|h-y|),\qquad
 u_k(h)=\inf_{y\in J}(U_M(y)+k|h-y|).
\]
These continuous functions converge pointwise to the corresponding envelopes, and in \(L^1(J)\) by bounded convergence. Their gap stays uniformly positive for large \(k\). Otherwise violating heights and their optimizing points have a subsequence converging to a common height, since the penalty forces the distances to zero. Semicontinuity then contradicts the uniform gap. Tighten the continuous bounds slightly inward, changing the signed excursion budget by arbitrarily little in \(L^1\). Use \(B\) for the tightened bounds, extend its slope outside the ends by constants in the tightened endpoint intervals, and convolve the primitive with a smooth mollifier. Uniform continuity and the inward margin give strict inequalities on all of \(J\), including endpoints. Uniform convergence on \(J\) makes the oscillation arbitrarily close to \(W_M\), proving (3). For a singleton \(J\), the budget is zero and an allowed slope can be prescribed on an arbitrarily short interval.

The assignment can be realized in the original signed collar exactly when \(W<2Dc\). Necessity uses \(\|S\|_\infty<Dc\). To realize a strict budget, center the smooth primitive on \(J\) by subtracting the midpoint of its range. Its absolute size is then half the oscillation. Multiply its smooth continuation by a cutoff equal to one on a neighborhood of \(J\), supported in the interior of \(I^+\). Continuity allows short enough exterior tapers to keep the strict size bound. A nonnegative smooth time bump \(w\) of integral one can have \(\|w\|_\infty\) arbitrarily close to \(1/D\) by flattening a plateau near the ends and normalizing. Set \(G(b,h)=w(b)S(h)\). This gives a total signed graph strictly inside the original collar. The vertical cutoff flow realizes the graph and its deck mate with the protected sets and first-gap cutoffs in place. For \(G\ge0\) the freedom to center a signed primitive would have to be replaced by a one-sided range test. [Late slab and signed realization](../notes/LATE_GAP_COST_20261130.md#the-two-physical-passages)

## Bounds on the supplied scales

In each unshifted B41 rectangle let \(x_{\rm lo}=z_0^- -\lambda_{i,0}\), \(x_{\rm hi}=z_0^++\lambda_{i,0}\). There is a continuous height-closed arc joining its lower and upper faces. Let \(q_t\) be the first root of \(r(q,x_{\rm hi})=0\) in increasing \(q\) from \(q_L\), and \(q_b\) the last root of \(r(q,x_{\rm lo})=0\) before \(q_t\). The face signs and \(r_x<0\) give \(q_L<q_b<q_t<q_R\). Between them the two signs are opposite, so the unique root in \(x\) gives the desired continuous graph with these endpoints, allowing folds in its height projection. The full rectangle has the physical comparison clearance. [B41's unshifted rectangles](../notes/STEEP_CLOSURE_20261130.md#both-height-band-margins-and-the-net-integral)

Write \(E_0=Q_i-q\) in mixed coordinates. On \([x_{\rm lo},z_0^-]\) every launch on this arc has \(\xi_i\ge E_0(q_R,x)\ge0\), and on \([z_0^+,x_{\rm hi}]\) it has \(\xi_i\le E_0(q_L,x)\le0\). These follow from \(E_{0,q}<0\) and the unshifted ridge extrema. Avoidance forces the residual to keep one sign on this arc, since zero is forbidden. For negative residual, integrate \(S'<-\xi_i\) over the lower interval. For positive residual, integrate \(S'>-\xi_i\) over the upper interval. The first case requires a decrease larger than \(L^3\int_{x_{\rm lo}}^{z_0^-}E_0(q_R,x)\,dx\), and the second an increase larger than \(-L^3\int_{z_0^+}^{x_{\rm hi}}E_0(q_L,x)\,dx\). Each area is at least
\[
 \frac{3\ell L^2}{2}\lambda_{i,0}^{\,2}>0
\tag{4}
\]
by \(E_{0,x}<-3\ell/L\). The full intervals from padded face to ridge improve the \(9\ell L^2\lambda_{i,0}^2/8\) lower estimates for the restricted B41 bands. Thus \(2Dc\le 3\ell L^2\lambda_{i,0}^2/2\) is a sufficient full-width obstruction on chart \(i\). The larger of the two bounds suffices to force at least one of the two chart closures.

For an upper bound on the avoidance cost, set \(S'=\pi\) on \(J\), or on \(I\) to cover every compared portion at once. Wherever \(|\xi_i|<\pi\), and throughout the original disk's height-closing arc, the residual lies in \((0,2\pi)\). This avoids every integer winding there. Its oscillation is \(\pi |J|\), so this profile fits whenever
\[
 \pi |J|<2Dc .
\tag{5}
\]
On a compact family any positive constant \(a\) with \(-\min_{\mathcal C}\xi<a<2\pi-\max_{\mathcal C}\xi\) also works, at cost \(a|J|\). With all gaps \(j=0\), (3) can reduce cost further using the height-dependent lower bound \(-\min_{h(p)=h}\xi(p)\). The disk itself has positive residual at zero slope, while simultaneous chart constraints still apply on its shared heights. As a coarse scale, \(|J|\le h_{\max}=2L^3/(3\sqrt3)\) gives
\[
 \frac{\pi |J|}{2DR^2}\le\frac{729}{416\sqrt3\,n}.
\]
This compares the affine cost to the cap on the available width. The actual denominator in (5) is \(2Dc\).

B39 gives \(0<c\le R^2\) by compact clearance on the late slab. Its small-\(\delta\) rule fits the particular reference step, and the earlier width rules constrain the source charts, pulse collar and first-gap kick collars. They give neither the sufficient obstruction in (4) nor the feasible-width inequality (5) for the fixed late collar. The first missing comparison for a prescribed assignment is (3) on the full cleared height images against the actual \(2Dc\). The envelopes need the actual mate cutoff and cleared comparison endpoints, including all repeated heights. For open clearance this test is exact on each specified compact family. Applying it to a larger closure also requires clearance and the twist and action comparisons at the limiting launches. Avoidance on these loci leaves the other boundary itineraries and general invariant measures unevaluated. [Original late collar](../notes/JOINT_ANGULAR_STEP_20261130.md#where-the-two-passages-meet) · [Original width rule](../notes/PAIRED_FOLDS_20261130.md#a-finite-kick-prescribed-from-the-physical-twist)
