# M2F-03 E-LOCAL · Projected observation of the original first-cap correction

1 December 2026, UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance on `6945e9e9c890f5326ae83daf277f01591caeb7c4`. The handoff specifies GPT-6.2 Astra/ultra for the lead and GPT-6.2 Sol/ultra for bounded execution. Actual serving model and effort are unavailable. This packet checks one compact test direction, its physical pairing and its application to the previously measured first-cap trial. [Continuation](../../continuation-notes/WHOLE_FORMALIZATION_AFTER_COMPACT_TWO_20261130.md) · [Sole progress register](../research-progress/REGISTER.md) · [Original B08 trial and bounds](../../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md) · [Prior first-cap measurement](FIRST_CAP_RESIDUAL_MEASUREMENT_20261130.md)

## One computable pairing

On the original oriented smooth Riemannian minus Miller–Schupp puncture \(X\), keep the conformally blown-up metric \(h\), the pole, the unit residue \(u_1=(dy^{12}-dy^{34})/\sqrt2\) in the compact negative-chiral frame and the weight \(-3/2\) correction \(b_0\). The given A1 field is \(\Omega=Lu_1=d(A+b_0)\), self-dual for \(h\) and the physical orientation. For any smooth compactly supported one-form \(B\), set

\[
Q_B=P_h^+d(A+B),\qquad r_B=P_h^-d(A+B),\qquad R_B=\Omega-Q_B,\qquad c=b_0-B.
\]

Then \(R_B=P_h^+dc\), \(P_h^-dc=-r_B\) and \(\|R_B\|_2=\|r_B\|_2=E_B\). The first two identities use self-duality and the equality of the exact fields. The norm equality uses the original decay and Stokes. Below all norms and pairings are in the physical two-form \(L^2(X,h)\). [A1 and original Stokes identity](../../../../papers/master-2/notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md#finite-energy-comparison-on-the-actual-end) · [Changed trial identity](FIRST_CAP_RESIDUAL_MEASUREMENT_20261130.md#the-exact-residual-for-a-changed-trial)

Choose another smooth compactly supported real one-form \(C\). Write \(v_\pm=P_h^\pm dC\) and assume \(N=\|v_+\|_2>0\). The mixed Stokes identity comes from \(d(C\wedge dc)=dC\wedge dc\) with compact support. The two chiral subspaces are orthogonal, and their wedge signs are opposite. Therefore

\[
\langle v_+,R_B\rangle=\langle v_-,P_h^-dc\rangle=-\langle v_-,r_B\rangle,
\qquad \|v_-\|_2=N.
\]

The last equality is the same compact Stokes calculation with \(c=C\). The known integral \(p=-\langle v_-,r_B\rangle\) needs only the physical metric and the two prescribed smooth trial forms on the support of \(dC\). No inversion or adjoint solution enters this calculation. [Compact physical Stokes](../../../SmoothPoincare/MasterTwo/WeightedFullGreen.lean) · [Checked mixed identity](../../../SmoothPoincare/MasterTwo/FirstCapLocalizedObservation.lean)

## Projected observation and both faces

On the original product \(U=D_{1/4}\times S^2\), use \(J=(dx\wedge dy+\sigma)/\sqrt2\) and \(f=\langle\Omega,J\rangle_h\). A point \(z=(\zeta,n)\) in \(\overline D_{1/8}\times S^2\) has the original retained observation \(K_z\) for degrees 1 through 319. Let \(k_z\) be the physical \(L^2\) two-form \(K_zJ\) on \(U\), zero off \(U\). Its squared norm is independent of the centre:

\[
C_*^2=\|k_z\|_2^2=\sum_{l=1}^{319}\frac{2l+1}{4\pi w_l}<40^2,
\qquad w_l=2\pi\int_0^{1/8} r I_0\bigl(\sqrt{l(l+1)}r\bigr)^2\,dr.
\]

The actual retained scalar satisfies \(F_{319}(z)=\int_U K_z f\,dV_h\). Define \(T_B(z)=\int_U K_z\langle Q_B,J\rangle_h\,dV_h\) and \(q_C(z)=\langle k_z,v_+\rangle\). These integrals are over the original product measure. The closed disk face is \(\partial D_{1/8}\times\bar V\), the closed angular face is \(\overline D_{1/8}\times\partial V\) and \(V=\{n:p_0\cdot n>1/2\}\). The common corner has the same scalar and same observation from each face. By self-duality the two tangential coefficients are both \(f/\sqrt2\) there. The degree-zero period vanishes as before. [Reproducing kernels and angular norm](FIRST_CAP_RESIDUAL_MEASUREMENT_20261130.md#exact-volume-observables-on-the-original-cap) · [Scalar and corner](PROPER_PATCH_TRACE_20261130.md#the-measured-scalar-on-both-faces)

Subtract the projections of \(k_z\) and \(R_B\) along \(v_+\), of coefficients \(q_C(z)/N^2\) and \(p/N^2\). Pythagoras and Cauchy–Schwarz give

\[
\left|F_{319}(z)-\left(T_B(z)+\frac{p\,q_C(z)}{N^2}\right)\right|
\le \sqrt{E_B^2-\frac{p^2}{N^2}}\;\sqrt{C_*^2-\frac{q_C(z)^2}{N^2}}. \tag{1}
\]

Each radicand is a squared norm. Equation (1) costs at most \(E_B C_*\). A nonzero \(q_C(z)\) and \(E_B>0\) give a strict improvement of the radius. Evaluating (1) with an arbitrary test requires certified integrals and a positive lower bound on \(N\). It requires no assumption on the sign of \(F_{319}\). [Projected inner-product estimate](../../../SmoothPoincare/MasterTwo/FirstCapLocalizedObservation.lean)

For a finite net on each face use the common fixed sign \(\varepsilon\in\{-1,1\}\), and sample the signed centre \(\varepsilon(T_B+p q_C/N^2)\). Write \(m_i\) for the lowest reported sample, \(e_i\) for a bound on its quadrature error across the net, \(\eta_i\) for the covering radius and \(L_i\) for a modulus of the signed centre, where \(i=d,a\) denotes the disk and angular faces. Its modulus is the moving-centre bound from the prior measurement, applied to the smooth scalar projection of \(Q_B+(p/N^2)v_+\). In particular \(80\pi d(M_1+640M_0)\), with \(d=1/8\), works when \(M_0,M_1\) bound that scalar and its base derivative on the product. Choose \(D\) bounding the right side of (1) on both faces. The harmonic minimum principle then gives on the patch closure

\[
\varepsilon f>\min_{i=d,a}(m_i-e_i-L_i\eta_i)-D-\frac1{256}.
\]

This uses the original E-bound for the strict discarded-mode allowance and applies each charge once at the common corner. [Original interpolation modulus and tail](FIRST_CAP_RESIDUAL_MEASUREMENT_20261130.md#interpolation-on-both-faces) · [Lean two-face net statement](../../../SmoothPoincare/MasterTwo/FirstCapLocalizedObservation.lean)

## Evaluation on the original trial and its local perturbation

Set \(B=0\). For \(C\), use the existing degree-one primitive \(\lambda_{\rm loc}\) times \(1-H(4\tau-1)\), extended by zero from the first cap. The original trial \(A\) vanishes on its support, so \(p=0\) exactly. The existing local calculation gives on every observation support \(\langle v_+,J\rangle_h=\sqrt2 e^{\sqrt2 x}(p_0\cdot n)\). The mode reproduction therefore yields

\[
q_C(z)=q(z)=\sqrt2 e^{\sqrt2\zeta_1}(p_0\cdot n),\qquad
q(z)\ge \frac{e^{-\sqrt2/8}}{\sqrt2}>\frac12
\]

on the two faces, including their corner. The last inequality follows from \(e^{-s}\ge 1-s\) and \(\sqrt2<3/2\). The physical compact energy bound gives \(0<N=\|P_h^-dC\|_2<5000\), with positivity following from \(q(z)>0\). Let \(E=\|P_h^-dA\|_2\), which is strictly positive by the original residual lower bound. Since \(T_0=0\) and \(q(z)^2/N^2>10^{-8}\), equation (1) gives the actual symmetric enclosure

\[
|F_{319}(z)|\le E\sqrt{C_*^2-\frac{q(z)^2}{N^2}}
 <E\sqrt{C_*^2-10^{-8}}\le (40-10^{-10})E.
\]

Both the subtraction from the exact squared kernel norm and its uniform lower bound apply on the two closed faces. The uniform improvement is small. Exact zero centre on the whole faces gives zero quadrature and interpolation charges and the true sign remains open. [Trial support, norm and profile calculation](FIRST_CAP_RESIDUAL_MEASUREMENT_20261130.md#test-on-the-available-data) · [Original residual lower bound](../../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md#how-much-energy-can-the-exterior-trace-support)

The same projection gives this enclosure after the local perturbation \(B=tC\) for any real \(t\). Here \(T_{tC}=tq\), \(p=-tN^2\) and \(E_{tC}^2=E^2+t^2N^2\), since \(r_A\) and \(dC\) have disjoint supports. Thus the centre in (1) is zero and its projected residual norm is exactly \(E\). In particular the earlier positive centre at \(t=1\) is entirely accounted for by a known residual component. Clearance of mixed components, the remaining compact core and the marked end overlap remains open. [Checked cancellation](../../../SmoothPoincare/MasterTwo/FirstCapLocalizedObservation.lean)

## Verification scope

The Lean module checks mixed compact Stokes on the physical puncture, the projected inner-product estimate, the geometric lower bound on the explicit trial profile, the uniform reduction on both closed faces from identified \(L^2\) data, the cancellation for all real \(t\), and the net-to-patch implication. The product identification, kernel realization, compact trial and energy ledger are the cited written calculations. The code uses Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. The targeted `lake build SmoothPoincare.MasterTwo.FirstCapLocalizedObservation` completed. A separate import checked all seven public types and their axiom inventories, which consist of `propext`, `Classical.choice` and `Quot.sound`. [Pins](../../../lake-manifest.json) · [Lean module](../../../SmoothPoincare/MasterTwo/FirstCapLocalizedObservation.lean)
