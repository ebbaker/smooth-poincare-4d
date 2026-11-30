# Moving-boundary action in the actual collar

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance at `4ff25d1426b5`. The [frozen E request][request] recommends bounded GPT-6.2 Sol/ultra. The actual serving model and effort were unavailable. The variation and recurrent-loop arguments were checked directly. The Gerig return and toric threshold use their recorded proofs and replays. The lead requested the recurrent-loop check during the packet.

**Verdict.** Outward motion gives positive symplectic flux, and the full action of a smoothly continued periodic characteristic increases. A fixed-time step also acquires a moving-endpoint term with either sign. An actual interval of outward parallel spheres on the translated Gerig control retains a strictly negative orbit on every level. Positive total helicity gives embedded loops that almost follow the physical field and have positive mean action. These loops coexist with the negative orbit on the starting sphere.

## Variation at the fixed physical time

Let \(B_0\) be a smoothly parametrized four-ball on a prepared, oriented smooth puncture. Its complete zero set is strictly inside, and the proposed motion is supported away from the pole and cap. Suppose \(i_s:H\simeq S^3\longrightarrow X\) parametrizes nested outward boundaries of actual balls \(B_s\) through a positive symplectic collar of the fixed smooth form \(\Omega\). Write \(V_s=\partial_s i_s\), \(\omega_s=i_s^*\Omega\), and let \(\nu_s\) be the smooth positive pulled-back surface volume specifying the physical clock. The characteristic \(X_s\) is defined by \(\iota_{X_s}\nu_s=\omega_s\). Its flow is \(\phi_s^t\) and \(F_s=\phi_s^\tau\) for the same elapsed \(\tau>0\) at every \(s\). The fixed parameter labels identify all initial points. For a fixed collar primitive \(\lambda\) of \(\Omega\), put
\[
\alpha_s=i_s^*\lambda,\qquad
\beta_s=i_s^*(\iota_{V_s}\Omega),\qquad
\eta_s=\lambda_{i_s(\cdot)}(V_s),\qquad
a_s(x)=\int_0^\tau\alpha_s(X_s)(\phi_s^t x)\,dt .
\]
The contractions use \(V_s\) along the embedding. Cartan's formula gives \(\dot\alpha_s=\beta_s+d\eta_s\) and \(\dot\omega_s=d\beta_s\). The flux density has the strict outward sign because
\[
\beta_s(X_s)\nu_s
=\beta_s\wedge\omega_s
=i_s^*(\iota_{V_s}(\Omega^2/2)).
\]

Set \(Y_s(t,x)=\partial_s\phi_s^t(x)\), where \(Y_s(0,x)=0\). Variation of the line integral gives the integral of \(\dot\alpha_s(X_s)+d\alpha_s(Y_s,X_s)\) and the endpoint difference of \(\alpha_s(Y_s)\). The middle term vanishes since \(X_s\) is in the kernel of \(d\alpha_s=\omega_s\). Thus
\[
\boxed{\displaystyle
\partial_s a_s(x)
=\int_0^\tau\beta_s(X_s)(\phi_s^t x)\,dt
+\eta_s(F_s x)-\eta_s(x)
+(\alpha_s)_{F_s x}\bigl(\partial_s F_s(x)\bigr).}
\]
Equivalently, use the ambient swept characteristic strip. Its tangent variation consists of \(V_s\) plus \(di_s(Y_s)\), and only the first term contributes to the integral of \(\Omega\). The two ambient endpoints produce the remaining terms. The gauge \(\widetilde\alpha_s=\alpha_s-d\int_0^s\eta_u\,du\) has \(\dot{\widetilde\alpha}_s=\beta_s\). It removes the explicit \(\eta_s\) difference and keeps the endpoint displacement paired with \(\widetilde\alpha_s\). A general gauge change \(df_s\) changes the step by \(f_s(F_s x)-f_s(x)\) and its derivative by the two \(\dot f_s\) values and \(df_s(\partial_sF_s)\). Exact differences telescope along iterates and integrate to zero for probabilities invariant under \(F_s\).

On a fixed compact parameter interval, use any fixed smooth auxiliary metric on \(H\). Differentiation of the defining contraction gives
\[
\iota_{\dot X_s}\nu_s=d\beta_s-\frac{\dot\nu_s}{\nu_s}\omega_s .
\]
Write \(M_s=\|\dot X_s\|_\infty\), \(L_s=\|\nabla X_s\|_\infty\), and \(J_\tau(L)=\int_0^\tau e^{L(\tau-t)}\,dt\). The flow variational equation \(\nabla_tY_s=\nabla_{Y_s}X_s+\dot X_s\) yields \(\|\partial_sF_s\|_\infty\le M_s J_\tau(L_s)\). In the ambient pullback gauge the resulting lower bound is
\[
a_b(x)-a_0(x)\ \ge\
\int_0^b\left[\tau\min_H\beta_s(X_s)-\operatorname{osc}_H\eta_s-
\|\alpha_s\|_\infty M_s J_\tau(L_s)\right]\,ds .
\]
In the gauge with derivative \(\beta_s\), omit the oscillation and use that gauge's covector norm. For a fixed endpoint potential \(f\), the same bound for the corrected steps \(a_s+f\circ F_s-f\) uses \(\|\alpha_s+df\|_\infty\). If the uniform initial corrected lower bound plus the integrated bound is strictly positive, it gives a positive final step for every starting point. Integration against any invariant probability of the final flow then gives a strict time-mean bound after dividing by \(\tau\). A certificate using a finite cover at the final level must include each transition actually admitted by \(F_b\). This comparison involves both \(d\beta_s\) and the clock term \(\dot\nu_s/\nu_s\). [Finite-cover proposition][manuscript] · [Local outward repair][e29]

An explicit sign check uses ordinary Euclidean spheres of radius \(r\) with the standard symplectic form and the Euclidean surface volume. On unit labels \(x\) let \(\vartheta_x(v)=\langle Jx,v\rangle\). Then \(X_r=Jx/r\) and \(F_r(x)=e^{i\tau/r}x\). Take the fixed ambient primitive obtained by adding the differential of a radially constant smooth angular function \(g\) to the standard primitive. Its pullback is \((r^2/2)\vartheta+dg\), with zero \(\eta_r\). Direct integration and differentiation give
\[
 a_r(x)=r\tau/2+g(F_r x)-g(x),\qquad
 \partial_r a_r(x)=\tau/2-(\tau/r^2)\,dg_{F_r x}(JF_r x).
\]
The derivative is negative wherever the specified angular derivative exceeds \(r^2/2\), although \(\beta_r(X_r)=1\). This example tests the pointwise step derivative. Its closed Hopf orbits still have positive action.

For a smooth family of positively oriented periodic characteristics \(c_s\), parametrize the closed curves on one fixed unit circle and let \(P_s\) be their positive physical periods. The endpoint terms cancel and the kernel term vanishes, giving
\[
\frac{d}{ds}\oint_{c_s}\alpha_s
=\oint_{c_s}\beta_s
=\int_0^{P_s}\beta_s(X_s)(\phi_s^t c_s(0))\,dt>0 .
\]
The exact moving-period identity concerns the full orbit action. The time average also divides by the varying \(P_s\).

## What Moser transport can supply

A symplectic isotopy for the very same \(\Omega\) would give \(\dot\omega_s=0\) on the labels. Then \(d\beta_s=0\), and on \(H\)
\[
\int_H\beta_s\wedge\omega_s
=-\int_H d(\beta_s\wedge\alpha_s)=0 .
\]
This contradicts everywhere strict outward flux. In particular nested strictly outward parallel levels in one fixed form cannot be identified by that kind of isotopy. The inverse Moser construction in E35 concerns a different path. It compares \(\Omega+s\,d\sigma\) to \(\Omega\) and moves the existing ball by the inverse isotopy. Its sufficient hypotheses supply an outward-positive target trace on the ball, a support and width budget, and nondegeneracy on the entire two-sided collar. The isotopy equation gives a displacement bound. Its normal direction depends on the selected correction. [Cannas da Silva, revised January 2006, §7.2 and proof of Theorem 7.2][moser] · [E35 collar comparison][e35]

## Counterexample at a positive outward width

Keep a fixed genuine Gerig–Taubes completion, finite \(\lambda\ge100\), and one sufficiently small translation \(d\ne0\). The actual translated balls are \(|Z|^2+|W-d|^2\le2+h\) in E30's scaled complex chart. They enclose the complete zero set while keeping the cap and signed pole data outside the support. Their physical radii are \(\sqrt\epsilon\sqrt{2+h}\), and varying \(h\) increases radius at every point. Their boundaries and the compact intervening collar lie in the symplectic part of that fixed form. This uses the true first matching, including the tangential contribution of \(d[b(Q)\alpha_{\rm std}]\) wherever present. [Gerig, v3, Example 1.7][gerig] · [Taubes, §2, (2.5)–(2.7)][taubes] · [E30 return and actual embedding][e30] · [E31 non-author replay][e31]

Let \(a_\lambda=1+4/(2\lambda^2-12)\), and let \(C_2,C_3,C_4\) be E30's fixed-matching remainder constants. For \(0\le h\le a_\lambda d^2/2\), use \(d\) within E30's domain and small enough that
\[
d^2\bigl(C_2 a_\lambda^2/4+C_3a_\lambda/2+C_4\bigr)
 \le \pi a_\lambda/4.
\]
The physical orbit action is \(\kappa\epsilon^2\) times the normalized value \(\mathcal A(d,h)\). E30's Taylor formula now gives, on every leaf of the interval,
\[
\kappa\epsilon^2\mathcal A(d,h)
\le -\kappa\epsilon^2\pi a_\lambda d^2/4<0 .
\]
The orbit probability is invariant, and its time mean has the same strict sign because the physical period is positive. Thus every outward parallel enlargement through physical width
\[
w_d=\sqrt\epsilon\left(\sqrt{2+a_\lambda d^2/2}-\sqrt2\right)>0
\]
still fails the positive boundary criterion. The continued orbit's zero-action tuning at \(h=a_\lambda d^2+O(d^4)\) also shows the order of the required parallel displacement for this particular orbit. These bounds concern the specified parallel leaves. The proof leaves other shapes of ball in the Gerig puncture open to their own tests.

The separate E48 toric geometry gives the all-graphs result under its actual symplectic action chart, inside and outside full action tori, and prescribed positive axial germs. E51–E52 exclude every smooth nonnegative primitive on those stipulated graphs by trapping and cotangent zero-section intersection. E54–E55 fix the lower wall and the end germs, and give strict positivity for some graph exactly when the increment \(c\) in the upper height wall exceeds \(c_*\), with \(0.71462<c_*<0.71522\) in that height coordinate. The obstruction for an arbitrary graph gives a nonpositive invariant mean via the all-measure positivity criterion. E53's strict negative periodic orbit concerns its single two-angle trial. A new ambient comparison of the graph obstruction requires a relative symplectic identification preserving the relevant geometric data. [E51 radial gap][e51] · [E52 weak-sign and support replay][e52] · [Hofer, §I.1, Theorems 1–2][hofer] · [E53 one graph][e53] · [E54 threshold][e54] · [E55 finite enclosure][e55]

## Positive nearly characteristic loops on the same ball

On any such prepared ball assume the given form is exact through the ball, as it is on the homotopy-sphere puncture, and smooth with nonnegative square there and positive square on the collar. Set \(H=\partial B,\ \omega=d_H\alpha,\ \iota_X\nu=\omega,\ g=\alpha(X)\) with the chosen physical volume. Then
\[
\int_H g\,\nu=\int_H\alpha\wedge\omega=\int_B\Omega\wedge\Omega>0,\qquad
\mathcal L_X\nu=d\omega=0 .
\]
For Stokes one can use the restriction of a ball primitive because its difference from the collar restriction is exact on \(S^3\). Positivity follows already on the portion of the collar inside the ball. The volume probability is invariant. Birkhoff's theorem for this measure-preserving flow gives an almost-everywhere limiting time mean \(g_*\), with \(\int g_*\,d\mu=\int g\,d\mu>0\) by bounded convergence. In the primary flow formulation, almost-everywhere convergence for region indicators extends to the bounded continuous \(g\) by countably many uniform simple approximations. Almost every point is recurrent under the time-one map by finite-measure recurrence on a countable base. Choose a recurrent \(x\) with \(g_*(x)>0\). If \(x\) is periodic, use the simple orbit with its primitive positive period. [Birkhoff, *Proof of the Ergodic Theorem*, pp. 658–660][birkhoff]

Otherwise take a fixed flow box \((u,y)\) around \(x=(0,0)\) containing \([-2L,2L]\times\overline D\) for some \(L>0\) and a transverse disk \(D\), with \(X=\partial_u\) in physical time. For shrinking open disks \(D_j\) of radii \(r_j\downarrow0\) centered at \(0\), let \(T_j>0\) be the first return of \(x\) to \(\{0\}\times D_j\), at \((0,y_j)\). Recurrence gives hits by translating near returns to the section within the flow box. The flow box separates consecutive hits by at least \(L\), so the first hit exists even for the open disks. A bounded subsequence of \(T_j\) would give an actual positive period by continuity and the same lower bound on the times. Hence \(T_j\to\infty\).

Keep the orbit through time \(T_j-L\) and replace its final box segment on \(-L\le u\le0\) by \((u,(1-\chi(u))y_j)\), where \(\chi\) is a smooth cutoff equal to zero near \(-L\), equal to one near \(0\), and between zero and one. This joins smoothly to the incoming arc and to the initial outgoing arc at \(x\). Earlier encounters of the unchanged arc with the replaced segment at box coordinate \(u<0\) would flow to the same section disk after time \(-u\le L\). This gives a positive hit strictly before \(T_j\) except at the intended splice. At \(u=0\) the shared point is precisely the closing point \(x\). The unchanged nonperiodic arc has no repetitions and the replaced segment is injective in \(u\), so the loop \(\Gamma_j\) is embedded. In the same time parametrization, the speed defect \(\|\dot\Gamma_j-X(\Gamma_j)\|_\infty\) is bounded by \(C r_j/L\) for a fixed cutoff rescaled to length \(L\) and a fixed metric in the box. Smoothness of the primitive on the fixed box bounds the change in the action on the last length-\(L\) segment by \(C' r_j\). Therefore
\[
\frac1{T_j}\int_{\Gamma_j}\alpha\longrightarrow g_*(x)>0 .
\]
This construction yields positive mean action and arbitrarily small physical speed defect without a prescribed period, transverse Hessian bound or lower bound on the complement of the loop. The translated Gerig sphere at \(h=0\) meets the Stokes hypotheses and has the negative invariant orbit above. It therefore rules out using the positive loop conditions alone to infer estimates that would certify positivity for every invariant probability.

## Native and same-current checks

The native minus \(n=2\) second-cradle seam at \(s=3/16\) is the actual \(S^1\times S^2\) in the product band. The same topology holds on its parallel cuts. Its native and restored specified fillings are \(D^2\times S^2\) and \(S^1\times D^3\), respectively. The retained side has nonzero \(H^1\). Thus none supplies this enclosing-ball input. On another actual \(S^3\) for the original signed \(Lu_1\), one still needs the localization of the entire original zero set inside the ball and signed control of the characteristic flow and primitive on the full boundary. A correctly matched metric seam or positive total helicity supplies neither that boundary geometry nor a signed lower bound for each invariant probability. [Native intake and actual orientations][native-full] · [Ball intake][native]

B37 concerns the fixed determinant-\(5h\) limit \(T=B+R\) on its selected compatible structure. The same-remainder approach still needs a complete oriented trace of \(R\) at a fixed regular radius with its certified chain and quadrature errors, or the original paired exterior evaluation with carrier subtraction and the two finite errors. The conditional shell or exterior estimate would give the annular collar of this current. The interior disk, framing and removal would still require their own arguments. The boundary variation above gives no value for the same-current measurement. [B37 register][b37] · [DEC actual-input intake][dec]

[request]: ../research-progress/handoffs/REQUEST_ACTION_STEPS_20261130.md
[manuscript]: ../manuscript/last_circle_and_smooth_recognition.tex
[e29]: E29_OUTWARD_REPAIR_REPLAY_20261129.md
[moser]: https://math.mit.edu/classes/18.157/S2012/lecturesonsymplecticgeometryanacannas.pdf#page=51
[e35]: E35_COLLAR_REALIZATION_20261129.md
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
[taubes]: https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf#page=3
[e30]: ../notes/E30_TRANSLATED_CRITICAL_RETURN_20261129.md
[e31]: E31_TRANSLATED_RETURN_REPLAY_20261129.md
[e51]: E51_LAGRANGIAN_RADIAL_GAP_20261129.md
[e52]: E52_RADIAL_GAP_REPLAY_20261129.md
[hofer]: https://www.numdam.org/item/AIHPC_1985__2_6_407_0.pdf#page=3
[e53]: E53_SHOOTING_REPLAY_20261129.md
[e54]: E54_WIDTH_THRESHOLD_20261129.md
[e55]: E55_THRESHOLD_BOUNDS_20261129.md
[birkhoff]: https://users.math.uoc.gr/~frantzikinakis/Ergodic2013/Birkhoff.pdf#page=3
[native-full]: ../01_named_spheres_and_variants/notes/LCP_NATIVE_INTAKE_20261129.md
[native]: ../01_named_spheres_and_variants/notes/LCP_B21_NATIVE_BALL_INTAKE_20261129.md
[b37]: ../research-progress/REGISTER.md#b37--actual-input-audit-on-the-same-remainder-29-november
[dec]: ../../../master-2/reviews/DEC_ACTUAL_MEASUREMENT_INPUT_20261129.md
