# B44-E2 · Invariant area and physical action on the lower annulus

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded helper requested as GPT-6.2 Sol/ultra. Actual serving variant and effort unavailable. Fixed analytic replay at input \(\texttt{455500f61110}\), with request SHA-256 prefix \(\texttt{bb3401424b09}\), B44 decision \(\texttt{b6facd54cd9f3}\), B43 \(\texttt{d9b32d8f9c3d}\), original cutoff \(\texttt{45bb2a172600}\), rounded exits \(\texttt{cf0c14554c8e}\), and E1 clearance \(\texttt{ac58fde23e2a}\). E1 and the lead established physical clearance before this return calculation. [Issued packet](../research-progress/handoffs/REQUEST_LOWER_ANNULUS_20261130.md) · [B44 decision](../brainstorm/notes/B44_LOWER_ANNULUS_20261130.md) · [E1 clearance](LOWER_ANNULUS_CLEARANCE_20261130.md)

The edited two-visit return preserves transverse area on the full closed annulus. Its physical-time suspension has negative mean under a derivative-independent bound on the graph. The same area numerator can occur with strictly positive means on both boundary circles. The two tests realizing these properties use the B43 three-positive ball and its original disk choice.

## The lower flights and their two inlets

Keep the oriented smooth Riemannian puncture, pole coefficient in \(\Lambda_p^-\) in the signed inverted frame, exact self-dual \(\Omega=d\alpha\), cap, line and attaching collar. The B43 compact side is the given smooth parametrized ball with the full twisted zero circle \(Z\) and spanning disk in its interior. On the positive lift write \(b=e-t\), \(P=\int_Z\alpha>0\), \(a=P/\ell\), \(f=\rho^2/2-z_{\rm ax}^2\), \(h=z_{\rm ax}\rho^2\), and
\[
\Omega=dt\wedge df+d\phi\wedge dh,\qquad
\alpha=(a-f)dt-h\,d\phi
\]
in the fixed tube representative. The deck map shifts \(t\) by \(\ell\), negates \((\phi,h)\), and fixes \(f\). Its period upstairs is \(2\ell\). Smaller \(f\) is inside, so \(b\) increases along the outward characteristic. The flat local form and its volume normalization were checked in Taubes (1.1)–(1.3). The exact germ, twisted descent and primitive period are hypotheses of the prepared input. [Taubes, §1](https://arxiv.org/pdf/math/9901142#page=2) · [Marked compact side](../notes/SWEPT_TUBE_BALL_20261130.md)

Let \(u=\inf J_R^+\) and \(v=\min K_\theta\), where \(J_R^+\) is the larger exact enlargement and \(K_\theta\) is the closed height projection of the old angular cutoff support on the positive \(R\) sheet. The annulus is \(\mathcal C=[u,v]\times S^1\) on the positive inlet at \(b=0\). Write \(\xi=z_{\rm ax}/R\), where \(h=R^3\xi(1-\xi^2)\). On \([u,v]\), including both endpoints, \(0<\xi<7/50\). The larger enlargement has a margin in the original exact germ at \(u\). At \(v\) the old angular cutoff and all its derivatives vanish by smoothness and vanishing below \(v\). Both positive pulse visits have the exact scalar reference
\[
W(b,h)=F_R(h)+(\epsilon_B+3\lambda)B(e-b)(1+h/L^3),\qquad
F_R(h)=\tfrac12 R^2(1-3\xi^2).
\]
Extend this scalar reference through the gaps with \(B=0\), and let
\[
Q(b,h)=\int_0^b W(s,h)\,ds,\qquad
L(b,h)=Q(b,h)-hQ_h(b,h),\qquad
D_b(h,\phi)=(h,\phi+Q_h(b,h)).
\]
Here \(D_b\) uses the original real angle lift.

The new slab \([b_-,b_+]\) is in the first positive gap after the last true rounded exit, before \(b=\ell\), with duration \(D=b_+-b_-\). The first inlet at \(b=0\) stays \(z=(h,\phi)\). For each launch on the closed annulus, the earlier controls restore the scalar prefix in endpoint, lift and action. Every encountered pure retrace returns to its drift exit with zero net added action. The shift and the two material kicks have upstream pullbacks in disjoint \(L\) launch sets. A lower retrace may temporarily leave its launch height and remains on a positive graph. The signed slab is cleared on a neighborhood of the entire closed product. The negative deck mate lies in the second gap and misses all these positive flights. The scalar second pulse and the B43 late graph have their original values on the lower itinerary. All claims about marked clearance use E1. [Rounded material replay](TWO_GUARD_COMPLEMENT_20261130.md#complete-material-return) · [Both true exits and protection of the marks](LOWER_ANNULUS_CLEARANCE_20261130.md#actual-passages-and-parity)

Put \(P_b=D_bD_{b_-}^{-1}\) on the slab. It is the round forward drift by \((b-b_-)F_R'(h)\) and uses its true inlet at \(b_-\). For a smooth physical graph \(F_R+G_b\) there, define \(H_b=G_b\circ P_b\) and assume \(G_{b,\phi}=0\) on both edges for every \(b\). A trajectory is \(P_b w_b\) on the slab, where \(w_b=(h_b,\psi_b)\) solves
\[
\frac{d w_b}{db}=X_{H_b}(w_b),\qquad
X_{H_b}=H_{b,h}\partial_\psi-H_{b,\psi}\partial_h,\qquad
w_{b_-}=w=D_{b_-}z .
\]
Indeed \(\iota_{X_{H_b}}(d\psi\wedge dh)=dH_b\). The time-dependent edges are tangent and interior labels cannot reach them in finite \(b\), by uniqueness both ways. Let \(\Psi\) be this finite flow across the slab, \(w'=\Psi w\), and \(h'=\operatorname{pr}_h w'\). In the frozen test \(H_b=w_{\rm time}(b)H\), with a nonnegative unit-integral time bump, \(\Psi=\Phi_H^1\).

The physical slab exit is \(P_{b_+}w'\). The second inlet at \(b=\ell\) is \(D_\ell D_{b_-}^{-1}w'\), and the second pulse starts at \(h'\) with the angle of that inlet. At \(b=2\ell\) the full return and its height are
\[
\mathcal R=D_{2\ell}D_{b_-}^{-1}\Psi D_{b_-},\qquad
\operatorname{pr}_h\mathcal R(z)=h'.
\tag{1}
\]
These are two visits on one positive representative. The odd deck map takes a positive inlet to a negative inlet, so it gives no earlier identification on the suspended annulus.

## Complete action in the original primitive

On the slab \(\phi=\psi+Q_h(b,h)-Q_h(b_-,h)\) and the primitive takes the exact form
\[
\alpha=-h\,d\psi+(H_b-a)\,db+
d\big[L(b,h)-L(b_-,h)\big].
\]
In fact the \(db\) derivative of the bracket is \(W-hW_h\), and its \(dh\) derivative is \(-h[Q_{hh}(b,h)-Q_{hh}(b_-,h)]\). Define \(I(w)=\int_{b_-}^{b_+}(H_b-h_bH_{b,h})(w_b)\,db\). For the autonomous frozen test this is \(\int_0^1(H-h_\tau H_h)(\Phi_H^\tau w)\,d\tau\). The raw integrals on the four physical pieces are

| Piece | Raw integral |
| --- | --- |
| First pulse and complete old rounded prefix, \(0\) to \(b_-\) | \(-ab_-+L(b_-,h)-L(0,h)\) |
| Edited slab, \(b_-\) to \(b_+\) | \(-aD+I(w)+[L(b_+,h')-L(b_-,h')]-[L(b_-,h)-L(b_-,h)]\) |
| First-gap suffix, \(b_+\) to the actual second inlet | \(-a(\ell-b_+)+L(\ell,h')-L(b_+,h')\) |
| Scalar second pulse and second gap | \(-a\ell+L(2\ell,h')-L(\ell,h')\) |

The input potential is zero in the local slab coordinate. To display both endpoints in the section coordinate, use \(\theta=\phi-Q_h(b,h)\) and \(H_b^0=H_b\circ D_{b_-}\). Its Hamiltonian integral is \(I^0(z)=I(D_{b_-}z)+L(b_-,h)-L(b_-,h')\) because \(-h\,d\psi=-h\,d\theta+dL(b_-,h)\). The slab action then reads \(-aD+I^0(z)+L(b_+,h')-L(b_-,h)\). In either coordinate the full open integral, with \(L(0,h)=0\), is
\[
A(z)=A_0(h')+I(D_{b_-}z)+L(b_-,h)-L(b_-,h'),\qquad
A_0(h)=-2P+L(2\ell,h).
\tag{2}
\]
The last difference is required on an individual return when the slab is based at its inlet. For \(G=0\), direct integration gives
\[
A_0(h)=-2P+\ell R^2\frac{1+3\xi^4}{1-3\xi^2}+\epsilon_B I_B+3k,\qquad
I_B=3\ell/8,\quad k=\lambda I_B .
\]
On the closed lower band the rational function is strictly below \(16/15\). Using \(\ell R^2\le P/2,\ \epsilon_B I_B\le P/16,\ 4k\le P/16\) gives \(A_0<-1303P/960\), since \(-2+8/15+1/16+3/64=-1303/960\). [Pulse and primitive normalization](../notes/AZIMUTH_WINDOW_TRANSPORT_20261130.md#passage-and-return-in-physical-coordinates) · [B43 action on the unedited band](../notes/TWO_GUARD_SUPPORT_20261130.md#the-least-mean-on-the-whole-boundary)

## Transverse area and the physical clock

Use normalized positive area \(d\mu=dh\,d\phi/[2\pi(v-u)]\) on the section. Each \(D_b\) is a shear with unit area Jacobian. Each Hamiltonian slice of \(\Psi\) preserves area by its zero transverse divergence and preservation of the closed annulus. Thus (1) preserves \(\mu\). The \(h'\) marginal is the same as the \(h\) marginal, and the last two terms of (2) cancel in average. Area preservation at each \(b\) permits the time integral of \(I\) to be taken over \(\mathcal C\) at that \(b\). With \(\overline H_b(h)=(2\pi)^{-1}\int_0^{2\pi}H_b(h,\psi)\,d\psi\), integration by parts in \(h\) gives the complete area numerator
\[
\int_{\mathcal C} A\,d\mu =
\frac{\displaystyle\int_u^v A_0(h)\,dh}{v-u}
+\int_{b_-}^{b_+}
\frac{\displaystyle 2\int_u^v\overline H_b(h)\,dh
-v\overline H_b(v)+u\overline H_b(u)}{v-u}\,db .
\tag{3}
\]
In the unit-integral autonomous case the second term is evaluated with \(\overline H\) and no \(b\)-integral. The edge terms enter even when the boundary circles are invariant and have zero transverse area. At fixed \(h\), \(P_b\) is an angular translation, so \(\overline H_b(h)=\overline G_b(h)\).

The action change in (3) is bounded in absolute value by
\[
C_{u,v}\int_{b_-}^{b_+}\|G_b\|_\infty\,db,\qquad
C_{u,v}=2+\frac{u+v}{v-u}.
\tag{4}
\]
For \(H_b=w_{\rm time}(b)H\) the bound reduces to \(C_{u,v}\|H\|_\infty\). An explicit sufficient allowance is
\[
\int_{b_-}^{b_+}\|G_b\|_\infty\,db<\frac{23P}{960C_{u,v}},
\]
which gives \(\int A\,d\mu<-4P/3\). In addition, an actual signed graph must fit its cleared collar. Fix \(c>0\) at most half the E1 half-width on the initial compact product, so \(\sup_b\|G_b\|_\infty<c/2\) is covered by E1's quarter-width bound. Shortening the slab inside that product preserves \(c\) and allows \(C_{u,v}Dc/2<23P/960\). The sign then holds for every smooth signed graph in the shortened slab with this height bound and \(G_{b,\phi}=0\) on the two edges at every \(b\).

For the induced outward Riemannian volume \(\nu_F\) write \(\iota_{K_F}\nu_F=\Omega|_{\partial V_F}\). On each actual graph piece let
\[
D_N=\rho^2+4z_{\rm ax}^2,\qquad
J_F=\frac{\sqrt{D_N+F_t^2+F_\phi^2/\rho^2+\rho^2D_N F_h^2}}{D_N}.
\]
The exact product metric has volume \(D_N^{-1}dt\wedge df\wedge d\phi\wedge dh\) and mutually orthogonal \(dt,df,d\phi,dh\), with squared norms \(1,D_N,\rho^{-2},\rho^2D_N\). The outward conormal \(df-dF\) gives \(\nu_F=J_F\,db\wedge d\phi\wedge dh\). Contracting this volume shows \(K_F=J_F^{-1}(\partial_b+F_h\partial_\phi-F_\phi\partial_h)\). For a launch \(z\), let \(T(z)=\int_0^{2\ell}J_F\,db\) along its actual orbit segment. This includes its upstream rounded ramps and holds and the downstream pieces from its changed inlet. Positivity and finiteness follow from the compact smooth regular paths and \(\rho>0\). [Physical graph clock](../notes/AZIMUTH_WINDOW_TRANSPORT_20261130.md#passage-and-return-in-physical-coordinates) · [Clock on the true rounded passages](../notes/ROUNDED_JOINT_PASSAGE_20261130.md#passage-dwell-and-raw-action-on-a-slab)

In \((z,b)\) suspension coordinates, \(J_F\,db\,d\mu(z)/\int T\,d\mu\) is the invariant elapsed-time probability. The field is \(J_F^{-1}\partial_b\) and the outgoing flux matches the incoming flux because \(\mathcal R_*\mu=\mu\). Equivalently the integral of a derivative of a smooth function along \(K_F\) reduces to the difference of that function's values at the two ends, which integrates to zero by (1). Pushing the measure onto the boundary gives mean
\[
\frac{\int_{\mathcal C}A\,d\mu}{\int_{\mathcal C}T\,d\mu}<0.
\]
Exact corrections of the primitive have zero mean by invariance. The denominator is the measured mean of the actual positive clocks and can vary with graph derivatives. Formula (4) is a uniform bound on the raw numerator. On the whole three-sphere this probability gives a negative upper bound on the least invariant mean. [Whole-boundary criterion](../notes/ENCLOSING_BALL_AND_ACTION_20261129.md#from-a-finite-time-bound-to-an-outward-contact-form)

## Two tests on the same cleared product

Choose \(h_c>0\) strictly below the cleared band. Extend \(d(h-h_c)\) by a nonnegative smooth taper equal to one near \([u,v]\) and supported within the larger height band. Add \(\eta_0(h)\cos\psi\), with \(\eta_0>0\) on \((u,v)\), extended smoothly by zero and flat at both edges. Choose \(d>0\) arbitrarily small outside the two countable sets where \(Q_h(2\ell,h_e)+d\in2\pi\mathbb Q\), \(h_e=u,v\). Scale \(\eta_0\) to achieve \(\|\eta_0'\|_\infty<d/2\) and \(\|\eta_0\|_\infty<d(u-h_c)/2\). With \(3d/2<\pi/4\), a material phase initially \(\pi/2\) or \(-\pi/2\) stays within \(\pi/4\) of that phase for the full unit of Hamiltonian time. Its height velocity is \(\eta_0(h)\sin\psi\), with strict opposite signs throughout the motion for those two phases at every starting interior height. The pre- and post-shears preserve heights, so both signs occur on the actual return. During the active bump the graph displacement is positive at every old phase on the closed slab product in these heights. The edge angles acquire \(d\) in the real lift and both edge rotations are irrational. At \(h_e=u,v\) the full edge action is
\[
A_{\rm edge}^{(1)}(h_e)=A_0(h_e)+d(h_e-h_c)-h_ed=A_0(h_e)-dh_c<0.
\]
The area numerator also stays below \(-4P/3\) by (4). Both strict allowances can be met with room for a second perturbation by choosing \(d\) sufficiently small.

For the second test choose an integer
\[
N>\max_{h_e\in\{u,v\}}\frac{dh_c-A_0(h_e)}{2\pi h_e},
\]
and let \(\eta\) be an even smooth bump supported in \((-1,1)\), \(0\le\eta\le1\), equal to one near zero. Add to the same material generator
\[
J(h)=-2\pi N\sum_{h_e\in\{u,v\}}(h-h_e)\eta((h-h_e)/\delta).
\]
Take \(0<\delta<(v-u)/2\) sufficiently small that the two supports stay in the scalar plateau and \(\|J\|_\infty\le2\pi N\delta\) fits the remaining amplitude and positivity margins. The two supports are disjoint, the perturbation has zero value and slope \(-2\pi N\) at each edge, and the angular taper is the same. The exact half integrals cancel since \(\int_0^1 s\eta(s)\,ds+\int_{-1}^0 s\eta(s)\,ds=0\). Thus \(\int_u^v J\,dh=0\), and (3) has exactly the same area numerator as in the first test. The clock can change. On each edge the projected rotation is identical and the original lift makes \(N\) further negative full turns per pair. The complete action is now
\[
A_{\rm edge}^{(2)}(h_e)=A_0(h_e)-dh_c+2\pi Nh_e>0.
\]
The uniform angular measures on the two invariant circles suspend with their own positive clocks, so both edge means are strictly positive. The angular measures are the unique invariant section probabilities on their respective irrational rotations. The full annulus still supplies a strictly negative invariant mean on the same boundary. The comparison uses the closed interval and the prescribed tangency throughout the edited passage on this fixed input.
