# Scalar heights and the boundary Hodge primitive

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Lead serving variant and effort unavailable. Input revision 6945e9e9c890, with the [opening specification](../research-progress/handoffs/DLP_R01_REQUEST_20261201.md), [matched pair](TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md) and [Dirac equations](../brainstorm/notes/DIRAC_EQUATIONS_FOR_THE_LIOUVILLE_PRIMITIVE_20261201.md). The new analytic statements have independent written replays. Formal statements have been [requested](../research-progress/handoffs/TO_FORMALIZATION_DLP_20261201.md).

Let \(\Omega=d\alpha\) be the prepared smooth form on the oriented Riemannian puncture. On an outward-oriented boundary \(H\) of a parametrized ball containing every zero, fix its physical volume \(\nu\) and characteristic \(\iota_K\nu=\Omega|_H\). The strict sign required for replacement is \(\beta(K)>0\) everywhere for a primitive of this same boundary form. The comparison below fixes the pole, residue, cap and ambient form throughout. A boundary gauge extends through a collar by adding an exact differential supported away from the pole. [Exterior replacement, Prop. 5.1](../manuscript/last_circle_and_smooth_recognition.tex)

## Why a positive level derivative does not suffice

Use the Euclidean polar \(J=A(-A^2)^{-1/2}\) of the scaled Gerig two-form, including its matching term \(d(b(Q)\alpha_0)\). Write \(S=(-A^2)^{1/2}\), \(p=\operatorname{Pf} A>0\) in the convention \(\Omega_G^2/2=p\,dV\), \(P=\kappa\epsilon^2\), and \(c=\kappa\sqrt\epsilon\). The actual compatible metric is \(P\langle S\,\cdot,\cdot\rangle\). On either translated sphere of scaled radius \(s\), the outward unit normal is \(n\). The skew map of \(*\Omega_G\) is \(pJS^{-1}\), so the physical characteristic is \(K=cpJS^{-1}n\). For the affine height \(h=P|\,\cdot-(0,d)|^2/4\),
\[
 d^c_J h(K)=\frac{Pcs}{2}\,p\,\langle S^{-1}n,n\rangle>0.
\]
This is a consequence of compatibility and regularity of the level. At \(Z=0,\ W=d-s\), an open part of the true zero-cutoff plateau, the \(xy\) tangential component of \(P^{-1}(dd^c_Jh-\Omega)\) exceeds \(2-9/\lambda>0\). The scalar trial therefore gives the wrong curvature even on the boundary. The projected radial tensor trial \(\beta=\iota_{s n}\Omega/2\), with the centered radial field extended into the collar, also evaluates positively on both boundaries. Its tangential curvature error at that point is \(-P(d-s)(-s)<0\). Computing this error requires the source defect as well as both projection terms if the tensor is only a trial. [Affine, mixed and tensor derivation](DLP_AFFINE_AND_PROJECTION_20261201.md) · [Control replay](../reviews/DLP_CONTROLS_REPLAY_20261201.md)

The control \(H_+\) admits a uniformly positive primitive despite two consecutive negative raw actions of duration \(\tau=\pi\sqrt2/c\). The continued orbit on \(H_-\) has negative full-period action, and its mean divides by its own period \(\mathcal T_-\in[3\tau/2,5\tau/2]\). Every primitive of the boundary two-form gives that same integral. On the separate B46 specimen the complementary annular suspension has negative mean and the original disk has an independent negative closed orbit. [Gerig actions](../reviews/ACTION_STEPS_REPLAY_20261130.md) · [B46 physical witnesses](../reviews/INTERFACE_EXCHANGE_FINAL_20261130.md)

## An obstruction to every pure height, and a lower bound for mixed spinors

On an ambient-open zero-free patch let \(D\) be the real image of \(N_J\). In complex dimension two its rank is at most two. For \((0,1)\) fields \(V_1,V_2\),
\[
 (dd^c_Jh)(V_1,V_2)=2i\,dh([V_1,V_2]^{1,0}).
 \tag{1}
\]
Indeed \(d^ch(V_j)=iV_jh\), and subtracting \(d^ch([V_1,V_2])\) cancels the \((0,1)\) part of the bracket. If \(dd^c_J h=\Omega\), type \((1,1)\) forces \(dh\) to annihilate \(D\), hence every iterated bracket of its sections.

The frozen Gerig coefficients give an exact nonvanishing determinant for a frame \(X,Y,[X,Y],[X,[X,Y]]\) of the tangent bundle on a dense open subset of the unmodified symplectic core. Clearing powers of the nonzero polar denominator gives a polynomial determinant equal to \(75\bmod 101\) at \((0,0,1,0)\). A separate jet implementation recovers this determinant and gives a nonzero minor of full order at a second rational point. Each translated sphere contains a point strictly inside \(Q<2\), so even a one-sided ordinary collar has an ambient-open patch with this frame. There (1) would imply \(dh=0\) and \(\Omega=0\). This proves the local obstruction with the actual matched collars and the specified polar \(J\). [Core fields and certificate](DLP_CORE_BRACKETS_20261201.md) · [Independent jet reconstruction](../reviews/DLP_CONTROLS_REPLAY_20261201.md)

There is a quantitative consequence which allows arbitrary heights and gauges. Work in a smaller coordinate neighborhood with the displayed frame. For a smooth real two-form \(F\), (1) specifies linear zeroth-order expressions for \(Xh,Yh\) in \(F^{0,2}\) when \(F=dd^ch\). To see this, choose \(V_1,V_2\) so the projected bracket is nonzero. Its real and imaginary parts span \(D\), hence express both \(X,Y\) in these two directions with smooth real coefficients. Apply \(X(Yh)-Y(Xh)\) and then commute once more, using \(Z_3=[X,Y]\) and \(X(Z_3h)-Z_3(Xh)\). In the dual of the resulting frame these four expressions define a real differential operator \(Q_J\) of order at most two. It satisfies
\[
 Q_J(dd^ch)=dh,\qquad Q_J(F)=0\quad\text{if }F^{0,2}=0
\]
for real \(F\). Write \(C_J\xi=-\xi\circ J\) and \(L=I-dC_JQ_J\). Thus \(L(dd^ch)=0,\ L\Omega=\Omega\). For a smooth nonnegative nonzero bump \(\rho\) compactly supported in the patch take \(G=(Ld)^*(\rho\Omega)\) in the compatible metric. Every real primitive of the prescribed form gives
\[
 \int\langle\beta-d^ch,G\rangle=\int\rho|\Omega|^2=2\int\rho.
\]
The adjoint moves every derivative onto a fixed compactly supported test. Hence \(G\ne0\) and, for \(K_\rho=\operatorname{supp}G\),
\[
 \inf_{\substack{h,\beta\ {\rm smooth}\\ d\beta=\Omega}}
       \|\beta-d^ch\|_{C^0(K_\rho)}
 \ \ge\ c_\rho:=\frac{2\int\rho}{\int |G|}>0.                     \tag{2}
\]
Here \(K_\rho\) is a compact test set. The letter \(K\) without a subscript still denotes the physical characteristic. For a mixed solution \(D_\alpha(s_0,\chi)=0\) with \(s_0=e^{-h+i\theta}\ne0\) the exact primitive is \(\beta=\alpha-d\theta\) and \(|\beta-d^ch|=\sqrt2|\bar\partial^*_{J,\alpha}\chi|/|s_0|\). The ratio must reach at least \(c_\rho/\sqrt2\) somewhere on \(K_\rho\). Its size relative to \(|\nabla h|\), the sign of its projection onto \(J\nabla h\), and its boundary normal contribution remain independent questions. The constant is patch dependent. [Independent adjoint and mixed-spinor replay](../reviews/DLP_MIXED_GAP_REPLAY_20261201.md)

## The elliptic equation on the marked boundary

An outward parametrization identifies \(H\) with the unit round \(S^3\). Write \(\eta\) for the pullback of \(\Omega|_H\), \(g_0\) for the round metric, and \(V=(*_0\eta)^\sharp\). Define \(\mathcal C\eta\) by
\[
 d\mathcal C\eta=\eta,\qquad d^*_{g_0}\mathcal C\eta=0.
\]
Hodge theory and \(H^1(S^3)=H^2(S^3)=0\) give existence and uniqueness. If the physical volume is \(m\,dV_0\) then the physical field pulls back to \(V/m\). The sign of its evaluation is the sign of \((\mathcal C\eta)(V)\). Its physical magnitude includes \(m^{-1}\). A different parametrization can change the selected Coulomb primitive.

On the scaled ellipsoid \(128|Z|^2/257+|W|^2\le1\) use the marking \(F(z,w)=(\sqrt{257/128}\,z,w)\). The bounded side contains the complete zero circle and has a two-sided cleared collar \((1+t)F(S^3)\), \(|t|\le1/1024\). The actual radial primitive \(P\lambda_G\) restricts on every such leaf to its boundary Coulomb primitive. Its pullback is tangential and divergence-free for the round marking. The coefficients of its two plane rotations depend only on their radii, and direct differentiation of the mixed term gives zero real divergence. Put \(l=(257/128)(1+t)^2\). Direct contraction with the actual physical field, including \(db\wedge\alpha_0\), gives
\[
 \min_{H_t}\beta(K)=
 Pc\sqrt l\left(\frac{l-2}{4}+\frac{b(l)}2\right)
                   \big(l-1+b(l)\big)>\frac{Pc}{1024}.              \tag{3}
\]
The coefficient of \(|W|^2\) in the lower estimate off the axis is strictly positive. Equality in the minimum occurs precisely on \(W=0\), an invariant circle of physical period \(2\pi\sqrt l/[c(l-1+b(l))]\). Its physical-time probability is therefore the unique minimizer over invariant probabilities. In particular (3) is the exact least mean, and this Coulomb primitive attains the supremum over gauges on every leaf. The calculation is on the standard smooth puncture. [Ellipsoid calculation](DLP_ELLIPSOID_HODGE_20261201.md) · [Independent lower bound and equality cases](../reviews/DLP_ELLIPSOID_REPLAY_20261201.md)

On the original translated spheres the same elliptic prescription behaves differently. In the affine round marking use \(W=-d/4,\ Z=x=\sqrt{s^2-25d^2/16}>0\). This lies in \(Q<2\). For the unmodified self-dual polynomial the Coulomb primitive is the radial homotopy based at \((0,d)\). Co-closure follows from Euclidean co-closure of each homogeneous piece and vanishing radial component. The endpoint mixed coefficient \(-d(\lambda-x)/4\) and its radial weighted average \(d(4\lambda-x)/48\) have opposite signs. Their order-\(\lambda^2d^2\) negative product dominates both the pure term and the change in the Coulomb primitive from the actual matching on the *rest* of the sphere. The estimate uses the originally fixed \(d\). Thus \(\beta(K)<0\) at this point on **both** members, including the one with strictly positive least mean. A failed Coulomb sign on one marked boundary cannot reject that boundary. [Signed calculation](DLP_TRANSLATED_HODGE_20261201.md) · [Independent global matching allowance](../reviews/DLP_TRANSLATED_HODGE_REPLAY_20261201.md)

## A transfer using only the tangential two-form

For the unit round sphere the inverse curl on smooth divergence-free inputs satisfies
\[
 \|\mathcal C\eta\|_\infty\le\|\eta\|_\infty.                        \tag{4}
\]
Use the parallel-transport Biot–Savart formula for \(V\). Its output is divergence-free with curl \(V\). The radial potential is \(\phi(r)=-(\pi-r)/(4\pi^2\sin r)\). In normal polar coordinates at the output point,
\[
 \phi'(r)\sin^2 r=\frac{\sin r+(\pi-r)\cos r}{4\pi^2}\ge0,\qquad
 \int_0^\pi\phi'(r)\sin^2r\,dr=\pi^{-2}.
\]
The numerator decreases to zero. Pairing the vector kernel with a fixed unit output \(u\) contributes \(|n\times u|\) from its cross product with the radial direction. Its angular integral over \(S^2\) is \(\pi^2\). Taking the supremum over \(u\) proves (4). The constants refer to the unit sphere and the pointwise norm. [DeTurck and Gluck, §3, Theorem 2(2)](https://doi.org/10.1063/1.2827467) · [Independent transfer calculation](../reviews/DLP_BOUNDARY_TRANSFER_REPLAY_20261201.md)

Given any positive reference \(\eta_*\) with \(m_*=\min(\mathcal C\eta_*)(V_*)\), let \(\delta=\|\eta-\eta_*\|_\infty\). By linearity and (4) the target numerator is bounded below by
\[
 m_*-(\|\mathcal C\eta_*\|_\infty+\|\eta_*\|_\infty)\delta-\delta^2.
 \tag{5}
\]
More generally suppose a chosen reference primitive \(\gamma_*\) has positive numerator with minimum \(m_*\). On the target take \(\beta=\gamma_*+\mathcal C(\eta-\eta_*)\). This transports the fixed reference gauge correction, and (5) holds with \(\|\gamma_*\|_\infty\) in its linear term. In particular it applies around the positive translated control using its corrected primitive even though its own Coulomb gauge has a negative evaluation. The new input is a uniform error in the closed two-form alone.

For a unit positive Hopf field \(V_0=(iz,iw)\), \(\eta_0=\iota_{V_0}dV_0\) has \(\mathcal C\eta_0=V_0^\flat/2\), as differentiation on the complex-oriented unit sphere verifies. For any fixed scale \(a_0>0\),
\[
 \|\eta/a_0-\eta_0\|_\infty\le\tfrac14
 \quad\Longrightarrow\quad
 (\mathcal C\eta)(K)\ge \frac{a_0^2}{16m}
 \quad\text{on the entire pulled-back boundary}.                    \tag{6}
\]
For the oblate reference take \(\eta_*=F^*\Omega_G\) in normalized units. The round-to-physical conversion for the scaled Euclidean volume has Jacobian \(a|F^{-T}x|\ge\sqrt a>1\), \(a=257/128\). Thus \(m_*>1/1024\) by (3), and \(\|\eta_*\|_\infty<3\lambda\) from the coefficients on the ellipsoid. Taking \(\delta\le1/(16384\lambda)\) in these same units leaves a numerator greater than \(1/2048\). Both comparisons ask for the complete closed boundary two-form, an outward parametrization, and consistent physical scaling. The target primitive and characteristic flow require no separate approximation. [Conversion and margins](../reviews/DLP_BOUNDARY_TRANSFER_REPLAY_20261201.md)

## Selecting an exact primitive once the boundary is given

The finite-time action criterion supplies a dynamical correction to the elliptic choice. On each marked \(H\) use the intrinsic physical flow \(\Phi_t\) of \(K\) and set
\[
 \beta_T=\frac1T\int_0^T\Phi_t^*(\mathcal C\eta)\,dt.
\]
Here and below the pulled-back and physical forms are identified by the fixed marking. Cartan's formula gives \(\Phi_t^*\eta=\eta\), \(d\beta_T=\eta\), and \(\beta_T(K)\) is the time average of \((\mathcal C\eta)(K)\). If the least invariant mean is strictly positive, compactness of empirical probabilities gives a strictly positive uniform lower bound on these averages for all sufficiently large \(T\). The converse follows by integrating against each invariant probability. Thus the sequence \(T=2^j\tau\) detects every strictly positive boundary in finite time if its global minima can be enclosed. This uses the parent's finite-time criterion with a canonical elliptic starting primitive. [Original finite-time argument](ENCLOSING_BALL_AND_ACTION_20261129.md) · [Independent selection replay](../reviews/DLP_ACTION_SELECTION_REPLAY_20261201.md)

For \(H_+\) the earlier explicit smooth primitive \(\beta_+\) has rate at least \(q=Pc\,\delta_G d^2/(4\sqrt2)>0\), where \(\delta_G=1/(100\sqrt2\lambda)\). The difference from the round Coulomb primitive is exact. A potential for it has oscillation at most \(\pi\|\mathcal C\eta-\beta_+\|_\infty\) in the unit round marking. Consequently
\[
 T=\tau+2\pi\,\|\mathcal C\eta-\beta_+\|_\infty/q
 \quad\Longrightarrow\quad \min_{H_+}\beta_T(K)\ge q/2.
\]
This is a finite symbolic horizon in physical time on the original positive control, even though the starting Coulomb evaluation takes a negative value. The negative orbit on \(H_-\) and both negative B46 measures persist at every \(T\).

There is an equivalent metric interpretation on a fixed boundary. Given a positive primitive \(\gamma\), split \(TH=\mathbb R K\oplus\ker\gamma\) orthogonally, put \(g(K,K)=\gamma(K)\), and choose a metric on the plane with area \(\eta|_{\ker\gamma}/\sqrt{\gamma(K)}\). Then \(dV_g=\nu\), \(K^\flat_g=\gamma\), and \(*_g\gamma=\eta=d\gamma\). Conversely that eigenform equation with \(dV_g=\nu\) gives \(\gamma(K)=|K|_g^2>0\). A metric determined this way uses a previous positive primitive. Finding a geometrically prescribed one is precisely where a new argument could enter.

For an arbitrary smooth homotopy sphere, one must still produce a prepared witness and one independently parametrized compact ball enclosing its zeros whose pulled-back form passes (5), or whose characteristic admits a verified finite-time sign. A smooth collar of that ball suffices for extension of a boundary gauge. No product of the shell out to the pole is assumed. On a known standard type distant round end spheres already provide positive examples. The bracket and Coulomb failures on the Gerig model therefore cannot distinguish smooth types. A fixed-form disproof on one verified homotopy sphere would have to exclude every qualifying ball, including distant round spheres whenever their compact side is a smooth ball. A Dirac-only disproof would require a necessity theorem for the standard type under the allowed choices. [Owner intake and open comparison](../research-progress/handoffs/TO_NSV_DLP_BOUNDARY_TRACE_20261201.md)

## Exactly what freedom in the compatible structure buys

On a known enclosing sphere \(H\), the following two conditions are equivalent.

1. The prescribed trace has a primitive \(\gamma\) with \(\gamma(K)>0\) everywhere.
2. On some two-sided collar of this \(H\) there are an \(\Omega\)-compatible auxiliary \(J'\) and a regular height \(h'\), constant on \(H\) and increasing outward, such that \(dd^c_{J'}h'=\Omega\).

To pass from 1 to 2, write \(\gamma-\alpha|_H=df\) using \(H^1(H)=0\), extend \(f\) to the collar, and define \(\beta=\alpha+df\). Its Liouville field \(Y\) satisfies \(\iota_Y\Omega=\beta\). On \(H\), \(\iota_Y(\Omega^2/2)=\gamma\wedge d\gamma=\gamma(K)\nu\), so it points outward everywhere. Since \(\beta(Y)=0\) and \(\mathcal L_Y\beta=\beta\), its short-time flow identifies a two-sided collar with \((-\epsilon',\epsilon')\times H\), where \(\beta=e^t\gamma\). Write \(R_\gamma=K/\gamma(K)\) on \(H\). Take \(J'\partial_t=R_\gamma\), \(J'R_\gamma=-\partial_t\), and any \(d\gamma\)-compatible plane structure on \(\ker\gamma\), held constant in \(t\). Then \(J'\) is compatible with \(d(e^t\gamma)\) and
\[
 -d(e^t)\circ J'=e^t\gamma=\beta .
\]
The scalar spinor is \(s_0=e^{-e^t-if}\) in the original twist \(d-i\alpha\), with arbitrary constant phase. For the converse put \(g'=\Omega(\cdot,J'\cdot)\). The Liouville field of \(d^c_{J'}h'\) is \(\nabla_{g'}h'\). The outward regular-level condition makes this field transverse with the required sign. The sign is measured using the original physical \(K\). These are the classical adjusted structures on a symplectization, here used to identify the input to the scalar equation. [Bourgeois–Ekholm–Eliashberg, adjusted structures](https://msp.org/gt/2012/16-1/gt-v16-n1-p06-s.pdf#page=6) · [Independent collar and phase replay](../reviews/DLP_ADAPTED_HEIGHT_REPLAY_20261201.md)

Thus \(H_+\) has an adapted pure-height collar despite its polar obstruction. \(H_-\) admits no such outward defining height for any compatible \(J'\). On any fixed common compact test set from (2) one has
\[
 c_\rho\le \|dh'\|_\infty\,\|J'-J\|_\infty .
\]
Moreover, nonvanishing of the bracket determinant at an interior point persists for compatible structures sufficiently close in \(C^3\) there. Each bracket through length three in sections of the Nijenhuis image uses at most three derivatives of \(J\). Both conclusions concern the chosen patch. A desired \(J'\) can be retained on a smaller collar and matched as an auxiliary structure to the original one away from it, by interpolating their positive metrics and taking the polar part for the fixed \(\Omega\). Extension of the scalar solution or its height to that larger region is a separate equation. In particular this construction grants neither a prescribed conformal class nor a product shell to the pole. The unresolved geometric question is how to select a successful ball and structure *before* a positive primitive is known.
