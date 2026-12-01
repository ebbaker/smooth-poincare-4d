# QAF-E43 · A finite clock test and the marked exit derivative

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed analytical E43 under B19, checkout **d3fa7e63d60a**. The [R14 request](REQUEST_R14_E42_E43_20261201.md), blob **01ea3107b958**, designates gpt-6.2-sol/ultra. Exact serving variant and effort are unavailable to this writer. Inputs are the [E38 construction](RETURN_E38_MATCHED_COMPLEMENT_20261201.md), blob **472a0bb38806**, its [E39 replay](RETURN_E39_MATCHED_REPLAY_20261201.md), blob **2b947eed319f**, and the [E32 relative flow and mixed generating map](RETURN_E32_EXIT_GENERATOR_20261201.md), blob **9efb743bc7fc**. The result is an analytical equivalence and a conditional finite certificate on the frozen member. Its ODE data were unavailable for an actual pass or fail.

## Fixed field and boundary conditions

Use the original minus Miller–Schupp specimen and the single smooth real exterior primitive \(A'\) of E38, at its frozen first flux crossing with the original seed and relocation choices. Fix \(s=1/128\), \(I_0=s^2/2\), and the entire E38 box \(Q=[-T,T]\times\overline B_L\) in the physical cut. Its orientation is \(\nu=dt\wedge dx\wedge dy\), and the standard transverse area is \(\omega=dx\wedge dy\). Write \(a=j_s^*A'\), \(b=da\) and \(\iota_X\nu=b\). The positive symplectic curvature on the four-dimensional neighborhood gives rank two on the three-dimensional cut, since its tangent three-plane has a one-dimensional symplectic orthogonal. Thus \(X\) is smooth and nowhere zero, with
\[
 X^t=b_{xy},\qquad X^x=-b_{ty},\qquad X^y=b_{tx}.
\]
The E38 thick agreement with the comparator, whose full primitive is \(I\,dt+(x\,dy-y\,dx)/2\) in the prism, makes \(b=\omega\) and \(X=\partial_t\) on a relative open neighborhood of every face and the side. There is a strict margin since \(\overline D_0\Subset\operatorname{int}Q\). The whole nonstandard portion on the cut is in \(D_0\), whose transverse projection is contained in \(|W|\le s\sin\theta_0<L\), \(W=(x,y)\). The original adverse tube lies outside this prism. All marks, both Cartesian cap germs, the original radial primitive, the negative tube and the thick agreements are kept.

For the ODE extend \(X\) by \(\partial_t\) outside \(Q\) in the same coordinates. This is smooth, bounded and complete. Let \(\Phi_\ell\) be its flow in the actual \(X\)-time \(\ell\). The side cylinder \(|W|=L\) is invariant by uniqueness. Forward departure from \(Q\) is through \(t=T\), backwards through \(t=-T\), and neither departure can be followed by re-entry in the same time direction. The continuation is used only to detect these departures in a fixed finite time.

## Traversal, trapping and a relative clock

The following are equivalent for this box:

1. Every orbit segment in the box comes from the marked entrance and reaches the marked exit in finite time, with smooth boundary-relative flow coordinates. The marked exit may be a nonidentity map.
2. There is no nonempty invariant set wholly in the interior of \(Q\).
3. Entrance flight times to the exit have a common finite upper bound.
4. There is a smooth function \(\kappa\) on \(Q\), equal to \(t\) near the side and both faces, with \(X\kappa>0\) everywhere.

To see the implication from (2), put
\[
 C_N=\{z\in Q:\Phi_\ell(z)\in Q\text{ for all }|\ell|\le N\},\qquad
 K=\bigcap_{N=1}^\infty C_N.
\]
These are nested compact sets. The full invariant core \(K\) has no boundary point by the standard face and side germs, and any invariant subset in \(Q\) lies in \(K\). If \(K\) is empty, some \(C_N\) is empty. A segment of length \(2N\) wholly in \(Q\) would have its midpoint in \(C_N\). This bounds all residence, forwards and backwards. Those finite hits are on the indicated faces and are transverse. They are smooth in the initial point by the implicit function theorem, also up to the side where the flow is standard.

For the converse from entrance data alone, let \(\tau(w)\) be the time from \((-T,w)\) to \(t=T\), on its open finite-time domain in \(\overline B_L\). If the finite times are bounded, the domain is also closed. Indeed, for any \(H\) larger than their bound, continuity gives \(t(\Phi_H(-T,w))>T\) at limits of entering labels in the domain, using the uniform positive margin \(H-\sup\tau\). The side collar gives a nonempty open domain and the disk is connected, so all entries exit. The same conclusion holds if the finite times have only an essential upper bound, by smoothness of \(\tau\) and positivity of ordinary disk area on each nonempty relative open set. If every entry exits individually, smoothness and compactness already make \(\tau\) bounded.

Once all entries exit, their swept region is the image of the compact domain \(\{(\ell,w):0\le\ell\le\tau(w)\}\) under \((\ell,w)\mapsto\Phi_\ell(-T,w)\). The region is also relatively open in \(Q\): it is the set with both finite face hits, and the transverse hits persist locally, including the standard side and corner germs. Connectedness gives the whole box. This map is injective by uniqueness and the single entrance crossing. Its differential has full rank since the two initial disk vectors and \(X(-T,w)=\partial_t\) span, and \(D\Phi_\ell\) carries \(X\) into itself. Its smooth inverse gives a relative flow chart and rules out an invariant core. An almost-everywhere passage statement by itself supplies no uniform bound to this argument.

To construct the clock under (1), choose a smooth \(0\le\zeta\le1\), equal to one on sufficiently small neighborhoods of \(\pm T\) and supported in slightly larger end neighborhoods, with \(J=\int_{-T}^T\zeta(u)\,du<\min(2T,\min_w\tau(w))\). Use a chart parameter \(r\in[-T,T]\) and set
\[
 \ell(r,w)=\int_{-T}^r
 \left[\zeta(u)+\frac{\tau(w)-J}{2T-J}(1-\zeta(u))\right]du,
 \qquad \Xi(r,w)=\Phi_{\ell(r,w)}(-T,w).
\]
The derivative \(\ell_r>0\) and the endpoint values are \(0,\tau(w)\). At entry \(\ell=r+T\), and near exit \(\ell=\tau(w)+r-T\); the neighborhoods can be chosen within the times spent in the standard physical face collars. For \(w\) in a side collar, \(\tau(w)=2T\) and \(\ell=r+T\) throughout. Thus \(\Xi\) is \((r,w)\) near entry and side, and \((r,F(w))\) near exit for the actual marked exit \(F\). The first component of \(\Xi^{-1}\) is the desired \(\kappa\), with \((X\kappa)\circ\Xi=1/\ell_r\). Closedness and the kernel identity give \(\Xi^*b=\omega\): the pullback annihilates \(\partial_r\), is independent of \(r\) by closedness, and has the prescribed entry value. This is the flow comparison used in E32 even if the physical coefficient \(X^t\) changes sign. Conversely a clock has \(c=\min_Q X\kappa>0\), so each segment in the box has length at most \((\max_Q\kappa-\min_Q\kappa)/c\). This proves (4) implies bounded residence and excludes \(K\).

## Finite certificate and exit derivative

A compact, finite-horizon test using just the marked entrance disk is
\[
 m_H=\min_{w\in\overline B_L}\big[t(\Phi_H(-T,w))-T\big]>0
 \quad\text{for some finite }H>0 .
\]
It is necessary and sufficient for full traversal. If all entries exit, choose \(H>\max_w\tau(w)\); the term under the minimum then equals \(H-\tau(w)\). Conversely a positive minimum implies every entry has exited by \(H\). A negative value for one chosen \(H\) only shows that this horizon was too short. The test needs no positive lower bound on \(X^t\) inside the gate.

For a verifiable version, let \(K_1\) bound \(\|DX\|\) for the extended field, choose a finite \(\epsilon\)-net in \(\overline B_L\), and enclose each computed \(t(\Phi_H(-T,w_i))\) with absolute error \(\eta_0\). Grönwall gives the error \(e^{K_1H}\epsilon\) from the net to arbitrary labels. It suffices that the smallest computed value minus \(T\) exceed \(\eta_0+e^{K_1H}\epsilon\). Bounds and endpoint enclosures may also be obtained on smaller validated flow regions covering these trajectories. Smoothness supplies existence of finite derivative bounds but supplies no numerical values for them.

For \(F(w)=(Q_e(w),P(w))\) and an entering label \(w=(x,y)\) with a finite hit, solve the variational equation on the same trajectory:
\[
 \frac{dV}{d\ell}=DX(\Phi_\ell(-T,w))V,\qquad V(0)=e_y.
\]
Differentiate \(t(\Phi_{\tau(w)}(-T,w))=T\), taking \(V(\tau)\) at fixed elapsed time before differentiating the endpoint. With \(z_e=\Phi_{\tau(w)}(-T,w)\), this gives
\[
 \tau_y=-\frac{V^t(\tau)}{X^t(z_e)},\qquad
 P_y=V^y(\tau)-\frac{X^y(z_e)}{X^t(z_e)}V^t(\tau).
\]
Here \(X(z_e)=\partial_t\), hence \(P_y=V^y(\tau)\) while \(\tau_y=-V^t(\tau)\) may be nonzero. Once \(m_H>0\), the transverse coordinates are constant after each exit and \(P_y=V^y(H)\). This supplies the joint fixed-horizon test \(m_H>0\) and \(\min_w V^y(H)>0\). Outside the strict projected support the entire orbit is standard and \(P_y=1\). If a second derivative bound \(K_2\ge\|D^2 X\|\) is available, the label Lipschitz constant for \(V^y(H)\) is at most
\[
 K_2\int_0^H e^{K_1(H-u)}e^{2K_1u}\,du.
\]
Indeed the second derivative of the flow solves the inhomogeneous variational equation with forcing \(D^2X[D\Phi_u,D\Phi_u]\). This bound and a certified derivative error at each net point give a sufficient strict margin across the full disk. Direct variational enclosures on entry cells can also supply the sign.

## What the frozen evidence establishes

The exit map of a full traversal preserves \(\omega\) and is identity outside the projected support. The mixed change \((x,y)\mapsto(x,P(x,y))\) used by E32 has determinant \(P_y\). Its global smooth invertibility requires a nonzero determinant, and its identity germ fixes the sign to be positive throughout. Area preservation, traversal and exact Hopf flux do not force this sign. The already checked E39 radial graph control at exact flux rotates its core by \(-\pi\) and has \(P_y=-1\) there. It has its own bounded graph construction, so the positive derivative is a separate input to the E32 mixed generating procedure. The distinct E39 native control with its nested trapped orbit fails the clock criterion on its gate. Both controls diagnose implications of the hypotheses and supply no measurements of the frozen \(A'\). [E39 controls](RETURN_E39_MATCHED_REPLAY_20261201.md#second-periodic-germ-inside-the-small-gate)

The first missing quantitative datum is an effective enclosure of the transported field on the unprotected gate for the actual first crossing. At \(z=j_s(t,W)\) this requires the seed curvature at \(h_{\tau_*}^{-1}(z)\) on both full vectors \(D(h_{\tau_*}^{-1})_z Dj_s\), including radial components and derivatives of the relocation cutoffs, or equivalent direct enclosures of \(X\) and its flow. The frozen existence argument supplies no enclosure of the free seed jet or inverse relocation differential there, and does not identify its first crossing numerically. The variational test additionally needs \(DX\) or validated enclosures of the flow derivative. These are measurements of this one member. Its exact flux, common boundary germs, thin volume tolerance and small projection furnish no value of \(m_H\) or of the sign minimum. Full traversal and \(P_y>0\) remain unresolved on \(A'\), with E40 and E41 still dependent on their original inputs.
