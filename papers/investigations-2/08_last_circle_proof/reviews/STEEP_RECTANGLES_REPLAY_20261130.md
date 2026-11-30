# B41-E1 · physical output-height bands on the late annulus

30 November 2026, America/New_York. For Edward B. Baker III with OpenAI Codex assistance. The assigned routing was Sol/ultra. The serving model and effort were unavailable to this worker. Input `a3373c7d93f0`. Analytic replay of the [issued packet](../research-progress/handoffs/REQUEST_STEEP_CLOSURE_20261130.md), [B40 action and mixed-coordinate test](../notes/LATE_GAP_COST_20261130.md) (`35545f68a00d`), [B39 physical annulus](../notes/JOINT_ANGULAR_STEP_20261130.md) (`1bc56b2451aa`) and [B38 exits and endpoint measurements](../notes/INWARD_CUTOFF_20261130.md) (`cf0c14554c8e`).

The full original rectangular plateaux give two physical rectangles with positive band margins. A sufficiently small oscillation of the graph integral relative to B39 forces a negative orbit in each window, with arbitrary slopes. The two outward bumps meet this inequality when their widths are sufficiently small. The narrower curved test strips alone can miss any common output height. The full collar width gives no comparison with the positive margins obtained from the plateaux.

## Physical output and mismatch

Use the smooth oriented Riemannian puncture, the original exact self-dual form, the marked inside and its spanning disk, and the same lift and primitive. In the exact twisted tube \(h=z_{\rm ax}\rho^2>0\) on the tested sheet and \(\alpha=(P/\ell-f)dt-h\,d\phi\). The deck transformation reverses \(h\). The late change is supported in the original positive second-gap slab of base length \(D=\ell/4\) and vertical half-width \(c\). Smaller \(f\) is the inside. Write \(g\) for the strictly decreasing drift in scaled height, to distinguish it from the added graph height \(G\). [Flat Riemannian model, Taubes (1.1)–(1.3)](https://arxiv.org/pdf/math/9901142#page=2) · [Marked geometry and lift](../notes/JOINT_ANGULAR_STEP_20261130.md)

At post-shear input \((u,q)\), set
\[
 p=u-b_{\rm p}\sin 2q,\qquad \vartheta=q+g(p)+d_i,\qquad
 x=p-b_{\rm p}\sin 2\vartheta,\qquad Q_i=\vartheta+g(x),
 \qquad h=h_*+L^3x.
\]
Here \(x=X_i(u,q)\), with \(d_1=\sigma>0\) and \(d_2=0\). These are the actual returns through \(P_S\Phi_{B_{\rm sh}}^\sigma i_1(u,q)\) and \(P_S i_2(u,q)\), respectively, followed by the distinct second-visit pulse inputs. The physical launch has scaled height \(u-\tau k_i(q)\), so its height difference from arrival, divided by \(L^3\), is
\[
 r_i=u-x-\tau k_i(q)=b_{\rm p}(\sin 2q+\sin 2\vartheta)-\tau k_i(q).
\]
The variable \(S(h)=\int G(b,h)\,db\) supplies the extra angle \(S'(h)\) and the raw contribution \(S-hS'\). The complete old raw action includes the phase-1 term \(-h_*\sigma\) once, and the first-gap plateau contributes \(\tau\bar H_i(q)\). Hence the two residuals are \(r_i\) and \(Q_i-q+S'(h)-2\pi j\), at physical angular increment \(2\pi(j-n)\). [Upstream primitives and exits](../notes/INWARD_CUTOFF_20261130.md#both-physical-exits-and-the-primitive-at-the-changed-endpoint) · [Late action and winding](../notes/LATE_GAP_COST_20261130.md#a-scalar-integral-its-derivative-and-the-winding)

On the inherited test windows \(K_1=[q_1+\epsilon,q_1+3\epsilon/2]\) and \(K_2=[q_2+2\epsilon,q_2+3\epsilon]\), take the specified test strip \(u=v_i(q)\pm\eta_0\) about \(Q_i(v_i(q),q)=q\), within B39's width \(\eta\). The full four-side test uses \(J\eta_0<\epsilon\min_i a_i/8\), with \(J\) a bound on \(|1-X_{i,u}|\). The center-line values of \(r_i/(\epsilon a_{i,s})\) on the two angular ends are \((-1/4,3/2)\) for phase 1 and \((-9/8,3)\) for phase 2. Since \(a_{i,s}\ge0.99a_i\), the perturbation \(J\eta_0\) preserves each strict negative left sign and positive right sign throughout its end face. For a baseline at B39, choose the test strip to contain \(v_{i,\delta}\). The inherited bound \(\delta/\gamma<\min(\eta/2,\epsilon\min_i a_i/[16(1+J)])\) permits \(\eta_0>\delta/\gamma\) while retaining the end signs. [B39 step bound and mismatch table](../notes/JOINT_ANGULAR_STEP_20261130.md#both-angular-sheets-and-their-endpoint-signs) · [B40 test strip](../notes/LATE_GAP_COST_20261130.md#when-a-negative-value-gives-a-closed-orbit)

The physical mixed chart is given by
\[
 \vartheta-g(x+b_{\rm p}\sin 2\vartheta)=q+d_i,
 \qquad u=x+b_{\rm p}(\sin 2\vartheta+\sin 2q).
\]
Its inverse criterion and derivatives at fixed \(x\) or \(q\) are
\[
 A=1-2b_{\rm p}\cos(2\vartheta)g'(p)=X_{i,u},\quad
 \vartheta_q=A^{-1},\quad \vartheta_x=g'(p)/A.
\]
The inherited negative twist is \(Q_{i,u}=g'(p)+A g'(x)<0\). The paired-fold replay fixes charts with both visit cosines positive before choosing \(\epsilon\), and the inward-cutoff replay retains those same positive cosines on the selected charts. Thus \(A>1\) throughout the original plateau portions used below. [Exact shear and chart choice](PAIRED_FOLD_ACTION_REPLAY_20261130.md#twist-in-the-two-original-charts) · [Retained chart signs](INWARD_CUTOFF_ACTION_REPLAY_20261130.md) · [Shifted and mate saddle labels](../notes/OUTGOING_SCATTER_20261130.md#a-different-lifted-return-and-a-different-closed-orbit)

## Height ranges and both signed area margins

The output at each \(q\in K_i\) covers the closed interval \([h_i^-(q),h_i^+(q)]\), where
\[
 h_i^\pm(q)=h_*+L^3\left[p_\pm-b_{\rm p}\sin\left(2[q+g(p_\pm)+d_i]\right)\right],
 \qquad p_\pm=v_i(q)\pm\eta_0-b_{\rm p}\sin 2q.
\]
The height range swept as \(q\) varies is \([\min_{K_i}h_i^-,\max_{K_i}h_i^+]\). The common range available at *every* \(q\) is \(J_i=[L_i,U_i]\), with \(L_i=\max_{K_i}h_i^-\), \(U_i=\min_{K_i}h_i^+\), interpreted as empty for \(L_i>U_i\). If both windows are required to use the same heights, the common range is \([\max_i L_i,\min_i U_i]\). Existence of one orbit in each window can use its own band pair on the same graph.

For baseline slope \(d_0=0\) or \(\delta\), define
\[
 \Psi_i(q,h)=\vartheta(q,x)+g(x)-q+d_0,\qquad
 \zeta_i(q)=h_*+L^3X_i(v_{i,d_0}(q),q),
 \qquad m_i^h=\min_{K_i}\zeta_i,\quad M_i^h=\max_{K_i}\zeta_i.
\]
Thus \(\Psi_i(q,\zeta_i(q))=0\). On the mixed chart,
\[
 \partial_h\Psi_i=\frac{g'(p)/A+g'(x)}{L^3}<0,
 \qquad \partial_q\Psi_i=A^{-1}-1,
 \qquad \partial_h r_i=\frac{A^{-1}-1}{L^3}.
\]
Both height bands exist exactly when \(L_i<m_i^h\) and \(M_i^h<U_i\). For a single band pair common to both windows these conditions become \(\max_i L_i<\min_i m_i^h\) and \(\max_i M_i^h<\min_i U_i\). If \(\cos(2\vartheta)>0\) throughout the chart, \(\partial_q\Psi_i<0\) and \(\zeta_i\) strictly decreases. Then \(m_i^h\) and \(M_i^h\) are its right and left endpoint values, respectively. In that case the minimum lower angle residual is at the right endpoint and the minimum upper *negative* angle residual at the left endpoint. This sign follows from the actual two visits and applies with the original \(\sigma\) in phase 1 and zero shift in phase 2.

The best lower and upper products attainable on each rectangle are
\[
 \begin{aligned}
 \Lambda_i^-&=\max_{L_i\le h\le m_i^h}
          (h-L_i)\min_{q\in K_i}\Psi_i(q,h),\\
 \Lambda_i^+&=\max_{M_i^h\le h\le U_i}
          (U_i-h)\min_{q\in K_i}[-\Psi_i(q,h)].
 \end{aligned}
\]
Assign zero to a product if its interval is empty. For a lower band with upper endpoint \(h\), the smallest angle residual occurs at that endpoint, so the best width at this fixed residual goes down to \(L_i\). The upper band is the mirror calculation with its lower endpoint fixed. This proves the formulas. The shared products have the same form with the common range, the smallest \(m_i^h\), largest \(M_i^h\), and the minimum residual over both windows. If \(0<\mu\le-\partial_h\Psi_i\le M\) on the segments connecting these heights to the baseline sheet, the separate products satisfy
\[
 \frac{\mu}{4}(m_i^h-L_i)_+^2\le\Lambda_i^-\le
 \frac{M}{4}(m_i^h-L_i)_+^2,\qquad
 \frac{\mu}{4}(U_i-M_i^h)_+^2\le\Lambda_i^+\le
 \frac{M}{4}(U_i-M_i^h)_+^2.
\]
For the lower estimate on the lower band, integrate the lower derivative bound from \(h\) to the baseline height and use \(\zeta_i(q)\ge m_i^h\). For the upper estimate test at a \(q\) with equality. Maximize \((h-L_i)(m_i^h-h)\). The upper band follows by comparison to the largest baseline height.

## Comparison with the graph integral

For \(d_0=0\) put \(B=S\). For \(d_0=\delta\) put \(B=S-S_\delta\); the inverse chart and certified output heights are on \(I\), where \(S_\delta'=\delta\). The new angular residual in the original lift is \(\Psi_i+B'\). On a lower band with angle margin \(\nu_->0\) and width \(w_->0\), the strict oscillation inequality \(\operatorname{osc}B<\nu_-w_-\) gives one height with \(B'>-\nu_-\) by the mean value theorem. This is a single height valid for every \(q\) in that window. On an upper band the corresponding condition gives one height with \(B'<\nu_+\). Thus \(\operatorname{osc}B<\min(\Lambda_i^-,\Lambda_i^+)\) gives opposite angle signs on the two chosen physical heights. The earlier end signs of \(r_i\) give the other faces. The pair has boundary degree of absolute value one by a straight homotopy to signed affine coordinates, so there is an actual closure in the interior with \(j=0\). B40's action bound applies on the same physical input strip and shows the orbit is negative. Its first period consists of the two positive-height visits, with a finite positive physical clock and a negative normalized time mean. [Negative-action and period bounds](../notes/LATE_GAP_COST_20261130.md#how-much-action-fits)

The unrestricted signed collar gives \(\operatorname{osc}S<2Dc\), with \(Dc\) the upper bound for outward profiles measured from the round face. These scales are sharp as suprema under the respective amplitude constraints. Use disjoint supported height plateaux with values close to \(c\) and \(-c\) in the signed case, and a smooth base-time cutoff equal to one on all but short end layers. In the outward case the lower value is zero. A sufficient uniform signed-width test would therefore require \(2Dc\le\min_{i,\pm}\Lambda_i^\pm\) for the unshifted reference. One can instead check the actual values of \(S\) or \(B\) on the individual bands. For B40's one or two disjoint bumps, with its bump half-widths \(\eta_a\) and prescribed slopes \(d_a\),
\[
 0\le B(h)=\sum_a B_a(h)\le\max_a (2|d_a|+1)\eta_a.
\]
If the B39-centered products are positive, widths chosen after the slopes make this bound smaller than their minimum while also preserving the original vertical clearance by B40's time bump. This argument uses the two bumps only. A zero band product supplies no criterion even for these localized bumps. [Localized amplitudes and graph realization](../notes/LATE_GAP_COST_20261130.md#recovering-both-selected-deficits-on-an-outward-graph)

## Why the narrower curved strip can lose overlap

Even the unshifted baseline height has positive spread on each window. If its scaled output \(x\) were constant on an angular interval, angular matching would give \(\vartheta=q-g(x)-d_0\), and the mixed equation would require \(g(x+b_{\rm p}\sin 2\vartheta)=-g(x)-d_0-d_i\) throughout. Strict monotonicity of \(g\) and \(b_{\rm p}>0\) would make \(\sin 2\vartheta\) constant on an open interval, which is impossible. Where \(A>1\), the strictly positive spread is more explicitly
\[
 M_i^h-m_i^h=L^3\int_{K_i}
 \frac{1-1/A}{-g'(p)/A-g'(x)}\,dq
\]
along the baseline. Thus a disconnected ambient clearance in height is unnecessary for the band test to lose overlap. Set \(A_{i,\max}=\sup X_{i,u}>0\) on a positive-\(A\) certified strip and measure the unshifted spread \(\Delta_i=M_i^h-m_i^h\). At the largest old baseline height the lower boundary differs from it by at most \(L^3 A_{i,\max}\eta_0\); at the smallest the upper boundary differs by that same bound. Consequently
\[
 L_i\ge M_i^h-L^3 A_{i,\max}\eta_0,
 \qquad U_i\le m_i^h+L^3 A_{i,\max}\eta_0.
\]
Common overlap requires \(2L^3 A_{i,\max}\eta_0\ge\Delta_i\). Either strict band condition requires \(L^3 A_{i,\max}\eta_0>\Delta_i\). The B39 construction gives an upper constraint on the auxiliary input width from the guard and a small-step constraint on \(\delta\). It permits choosing arbitrarily thin such strips at the width-selection stage, with \(\delta\) subsequently chosen by its own rule. Those choices violate even the overlap inequality, since \(\Delta_i>0\) is fixed before that choice and \(A_{i,\max}\) stays bounded. In the shifted reference, the variation converges uniformly to the same nonzero spread as \(\delta\to0\). The original plateaux provide more room than these auxiliary strips.

## Two positive rectangles in the original plateaux

Let \(x_\delta(q)=X_i(v_{i,\delta}(q),q)\) in scaled height. On the shifted angle-matching curve, differentiation gives
\[
 x_\delta'=\frac{A-1}{g'(p)+Ag'(x_\delta)},\qquad
 \vartheta'=\frac{g'(p)+g'(x_\delta)}{g'(p)+Ag'(x_\delta)}.
\]
In particular \(-2b_{\rm p}<x_\delta'<0\) and \(0<\vartheta'<1\). The same formulas hold at \(d_0=0\). Along that old curve \(D_i=b_{\rm p}(\sin 2q+\sin 2\vartheta)\). At its saddle this gives \(a_i=D_i'(q_i)\ge2b_{\rm p}\cos 2q_i\). Since \(-\pi/8<q_1<0\) and \(q_2=\pi\), \(a_1>\sqrt{2}\,b_{\rm p}\) and \(a_2\ge2b_{\rm p}\).

For phase 1 use \(1\le s\le10/9\). For phase 2 use \(2\le s\le s_*\), where \(s_*\) is the first zero of \(k_2(q_2+\epsilon s)\) after 2. It exists because \(k_2\) is positive at 2 and zero at 3. On each interval \(k_i\ge0\). For phase 1 this follows from the explicit inward-cutoff formula. Its \(\theta\) decreases and equals \(29/8-(5/2)s\) on \([11/10,7/5]\), since the convolution density there is \(5/2\) and \(\theta(5/4)=1/2\). Thus \(\theta(10/9)=61/72\). On the entire first interval \(\theta\ge61/72\), \(-\theta'\le5/2\), and the integral term in the shear formula has absolute value at most \( (5/2)(101/100)a_1\int_1^{10/9}(1+t^2)/2\,dt\) in units of \(\epsilon\). It follows that \(k_1/(\epsilon a_1)\ge948337/1749600>0\). At \(s=10/9\), the positive term is at most \((61/72)(101/100)(1+(10/9)^2)/2\) and the subtracted term is at least \((5/2)(99/100)\int_1^{10/9}(1+t^2)/2\,dt\). Therefore \(k_1/(\epsilon a_1)\le775901/1166400\) there. [Final shear and explicit cutoff](../notes/INWARD_CUTOFF_20261130.md#geometry-on-the-given-ball)

Write \(x_\delta^{\min},x_\delta^{\max}\) for the endpoint values in increasing order of height on either interval, and \(\omega_i=x_\delta^{\max}-x_\delta^{\min}\). The slope bound gives \(\omega_1<\sqrt{2}\epsilon a_1/9\) and \(\omega_2\le\epsilon a_2\). The mismatch on the shifted curve differs from its unshifted value by less than \(\epsilon a_i/16\). Thus the negative left mismatch has magnitude at least \(37\epsilon a_1/200\) in phase 1, and the positive right mismatch is at least \(192211\epsilon a_1/933120\) using the shear bound at \(10/9\). Both exceed \(\omega_1+\epsilon a_1/50\). In phase 2 the respective endpoint magnitudes are at least \(841\epsilon a_2/800\) and \(767\epsilon a_2/400\). Both exceed \(\omega_2+\epsilon a_2/20\). The right endpoint uses \(k_2=0\) and \(s_*\ge2\).

Use a small positive \(\lambda_i\) in scaled height and the output interval
\[
 [x_\delta^{\min}-\lambda_i,\ x_\delta^{\max}+\lambda_i].
\]
It lies in the height core \(I\) after returning to physical units, by the old strict clearance and a sufficiently small \(\lambda_i\). It also lies between \(\min_q x_b(q)\) and \(\max_q v_i(q)\) on the selected interval. In fact \(\delta>0\) and \(A>1\) give \(x_\delta(q)>x_b(q)\), and
\[
 x_\delta(q)-x_b(q)
 \le(1+J)\delta/\gamma<\epsilon a_i/16<D_i(q)
\]
gives \(x_\delta(q)<v_i(q)\) with a strict gap there. The original fixed height plateau, an interval, contains the whole hull of \(x_b(q)\) and \(v_i(q)\) together with padding \(\tau K_i^{\rm old}\) on each side, where \(K_i^{\rm old}=\sup_q|k_i^{\rm old}(q)|\) before the inward change. This follows by taking the extreme points in the recorded segments of length \(\tau K_i^{\rm old}\) from each of \(x_b(q)\) and \(v_i(q)\). The old shear at \(s=2\) yields \(\tau K_i^{\rm old}\ge(99/32)\epsilon a_i\), and \(|k_i|\le K_i^{\rm old}\) after the cutoff change. [Original rectangular plateau and segment rule](../notes/PAIRED_FOLDS_20261130.md#a-finite-kick-prescribed-from-the-physical-twist) · [Final shear guard](../notes/INWARD_CUTOFF_20261130.md#geometry-on-the-given-ball)

For each \(q\) in the selected interval the two inputs \(v_{i,\delta}(q)\pm(\omega_i+\lambda_i)\) belong to the original plateau, since \(\delta/\gamma+\omega_i+\lambda_i<\tau K_i^{\rm old}\) for small \(\lambda_i\). As \(X_{i,u}>1\), their outputs bracket the padded output interval. The resulting inverse \(u(q,x)\) satisfies \(|u-v_{i,\delta}|\le\omega_i+\lambda_i\). Moreover \(u-x>0\). Indeed at the shifted sheet \(v_{i,\delta}-x_\delta\ge D_i-J\delta/\gamma\), with \(D_i\ge0.99\epsilon a_i\) in phase 1 and \(D_i\ge1.98\epsilon a_i\) in phase 2. Changing the output from \(x_\delta\) can decrease this difference by at most \(\omega_i+\lambda_i\), since \(\partial_x(u-x)=1/A-1\in(-1,0)\). Therefore \(x-\tau K_i^{\rm old}\le u-\tau k_i\le u\). Both endpoints and the whole kick segment lie on the original plateau. Its entire physical route uses the original respective rounded exits, reaches the common late collar, and retains the initial angle lift. This inverse construction verifies physical clearance on the entire product, including interior points between the two bands. It also verifies the angular end signs throughout the product, as \(|\partial_x r_i|<1\) and the two shifted-sheet endpoint margins above exceed \(\omega_i+\lambda_i\).

For this rectangle let \(m_i^{\rm ang}=\min(-\partial_x\Psi_i)>0\), now with \(d_0=\delta\). The outer half of the lower padding has \(\Psi_i\ge m_i^{\rm ang}\lambda_i/2\), and the outer half of the upper padding has \(-\Psi_i\ge m_i^{\rm ang}\lambda_i/2\). Both have physical width \(L^3\lambda_i/2\), hence either product is at least \(m_i^{\rm ang} L^3\lambda_i^2/4\). Thus
\[
 \operatorname{osc}(S-S_\delta)<
 \min_i\, m_i^{\rm ang} L^3\lambda_i^2/4
\]
forces a negative first-period return on each chart in the original winding. The segment to the old equal-angle label stays in the original plateau, as its two endpoints and their launch heights lie there. Its output heights stay in \(I\) by monotonicity and the two endpoint bounds. This verifies the connecting-segment premise of the B40 action budget. The charts are disjoint on the fixed positive-height section, which each two-visit first period crosses once, so the forced orbits are distinct. Comparing the oscillation on the bands separately is also sufficient. The same smooth \(S\) is used on both charts. The two selected returns whose slopes were prescribed in B40 may have become positive, while these original-winding returns remain negative. By the explicit bump bound the conclusion holds for all sufficiently narrow choices of those one or two bumps after their slopes are fixed. Either forced orbit alone excludes positive mean on all invariant probabilities on the full boundary of this ball.

For the unrestricted signed profiles the first extra inequality for this test is an oscillation bound at the level of the measured band products. The collar controls the total value by \(Dc\) and its oscillation by \(2Dc\). These estimates do not compare \(c\) to the padded products, and the positive height rectangles supply no such comparison. For a bound centered at B39 the relevant quantity is \(\operatorname{osc}(S-S_\delta)\); directly using \(\operatorname{osc}S\) would require the corresponding unshifted band margins. The conclusions here concern the stated profile classes on the fixed marked ball.
