# 09 · NMS-E03 return · A penalty-independent conformal descent on refined Q

4 December 2026, America/New_York. For Edward B. Baker III with OpenAI Codex assistance. Bounded E03 execution configured for gpt-6.2-sol/ultra, with serving settings independently unavailable. Checkout `cb36326f658c903255821c48a26ddcca0fd9d418`. The [E03 v1 issue](07_ISSUE_THRESHOLD_AND_MARKED_REPLAY.md) is blob `888b98a487a1`. The frozen [M3-E23 return](../../../06_real_time_dynamics/research-progress/handoffs/17_M3_REFINED_Q_FORMS_AND_SPINOR.md) and [RTD §7](../../../06_real_time_dynamics/manuscript/spinors_and_infinity.tex) match the issued blobs `7ddcfc1a9386` and `fca72b994649`. The gluing sources checked were the [native E17 table](../../../03_census_spheres/notes/01_E17_NATIVE_Q.md), [E18 chart freeze](../../../../master-3/research-progress/handoffs/05_ISSUE_E18_REFINED_Q_FORMS.md), and [E18 return](../../../../master-3/research-progress/handoffs/06_E18_REFINED_FORMS_REPLAY.md), blobs `4d52f1c969b8`, `9d6a6b2ffe63` and `89a5209809b0`. The bounded replay shares the native incidence data, compatible smoothing and spin conventions. It recomputes the refined boundary table, residual, both normalizations and both potential variations. [Sole register](../REGISTER.md)

## Marked carrier and normalized native pair

Starting with the ten E17 facet pairings of the native four-pentachoron input, I replayed the three stellar subdivisions by keeping the child opposite local slots 0, 1 and 2 in order, placing each new barycentre in the omitted slot. Internal child pairs swap the two omitted slots, and a parent facet map is inherited by the child opposite that facet. Applying this rule and forming vertex orbits under the refined facet maps gives counts \(4\to8\to12\to16\), retained \(D=0.0.1.2\), and five distinct corner classes of \(D\). A child has its parent's orientation since the affine replacement determinant is \(1/5\). Thus \(D\) and its clone \(C\) have sign \(+\) and original cell 3 has sign \(-\). The maps from \(D\) to its complementary 15-cell side \(B\) agree with the frozen cap gluing.

| Omitted slot of \(D\) or \(C\) | Neighbor in \(B\) | Images of slots 0–4 | Cap incidence | Incidence pulled back from \(B\) |
| --- | --- | --- | --- | --- |
| 0 | `0.0.1.0` | `21034` | \(+\) | \(-\) |
| 1 | `0.0.1.1` | `02134` | \(-\) | \(+\) |
| 2 | `0.0.2` | `02134` | \(+\) | \(-\) |
| 3 | `0.0.1.3` | `01324` | \(-\) | \(+\) |
| 4 | `0.0.1.4` | `01432` | \(+\) | \(-\) |

Each neighbor inherits the positive sign and each recorded permutation is odd, giving the indicated cancellations. The five facets exhaust the boundary of the embedded \(D\), and attaching \(C\) by the same maps restores the closed input \(Z=B\cup C\) in the supplied compatible smoothing. The radius-three coordinates are \(100(\lambda_1-1/5,\ldots,\lambda_4-1/5)\) at \(p\) on the cap and the same coordinates with first component reversed at \(q\) in cell 3. On the closed radius-three balls the four displayed barycentric coordinates are at least \(0.17\) and the remaining one is at least \(0.14\), by the Euclidean bound on their sum. These charts are interior to the two cells and oriented by the recorded signs. The \(p\) end coordinate \(y^{-1}\) and the supplied spin lift of the oriented constant frame in the \(q\) chart are retained. The lifted frame is compared throughout by the positive conformal rescaling maps. The gluing calculation uses the labelled facets and the supplied smoothing and spin structure. It does not use a standard-sphere identification. [E18 chart freeze and replay](../../../../master-3/research-progress/handoffs/05_ISSUE_E18_REFINED_Q_FORMS.md) · [E23 frozen metric](../../../../master-3/research-progress/03_PROGRESS.md#r09--a-native-metric-and-positive-spinor-first-variation--4-december-2026)

Write \(z\) for the original oriented \(q\) coordinates and \(r=|z|\). Let \(g_n\) be the E23 metric, Euclidean for \(r\le9/4\), interpolated to the supplied smooth positive background on \(9/4<r<5/2\), then equal to that background. Use the unique spin structure on the closed oriented homotopy sphere, self-dual action on \(S^+\), and \(c(v)^2=-|v|^2\). In the chosen lifted flat frame let \(s(z)=c(z)\eta\) for the constant unit negative spinor \(\eta\). Set \(u(r)=1-H(r-1)\), \(\phi=u s\) on the chart, and \(\phi=0\) off its support. For \(r\le9/4\), \(\nabla_{e_i}s=c(e_i)\eta\), \(Ds=-4\eta\), and \(Ps=0\). Projecting \(du\otimes s\) to the Clifford-trace kernel gives squared norm \(\tfrac34 r^2(u')^2\). Thus with \(N=\|\phi\|_{2,g_n}\), \(\psi_n=\phi/N\), and \(\lambda_n=\|P_{g_n}\psi_n\|_{2,g_n}^2\),

\[
 N^2=2\pi^2\int_0^2 r^5u(r)^2\,dr>0,\qquad
 \lambda_n=\frac{3\pi^2}{2N^2}\int_1^2 r^5(u'(r))^2\,dr>0.
\]

There is no residual on the \(p\) chart, where the metric interpolates, or elsewhere off the spinor support. Smoothness of the plateau cutoff gives the same assertion at its endpoints. In particular the jet at \(q\) is a flat twistor jet with a simple zero, because \(X\mapsto c(X)\eta\) has squared norm \(|X|^2\) and maps between real four-dimensional spaces. [RTD §7, twistor projection](../../../06_real_time_dynamics/manuscript/spinors_and_infinity.tex#L8) · [M3-E23 return](../../../06_real_time_dynamics/research-progress/handoffs/17_M3_REFINED_Q_FORMS_AND_SPINOR.md)

The E23 native volume depends on the global background. Set \(V=8\pi^2/3\) and \(A=(V/\operatorname{Vol}(g_n))^{1/4}\). For the constant rescaling isometry \(\beta_A\), take

\[
 g=A^2 g_n,\qquad \psi=A^{-2}\beta_A\psi_n,\qquad
 \lambda=\|P_g\psi\|_{2,g}^2=A^{-2}\lambda_n.
\]

The volume form scales by \(A^4\), so the spinor factor \(A^{-2}\) gives unit norm. The derivative slot in the new orthonormal frame brings one more factor \(A^{-1}\), giving the residual factor \(A^{-3}\) and the displayed integrated \(\lambda\). In the held \(z\) coordinates, \(g=A^2g_{\rm flat}\) on the whole \(r\le9/4\) ball. On \(r<1\), \(P_g\psi=0\) and \(|\psi|^2=A^{-4}r^2/N^2\).

## One normalized tangent for every positive penalty coefficient

Choose \(0<\delta<\min(1/2,A^2N/\sqrt{5V})\). Put \(b=-H(1-r^2/\delta^2)\) on the \(q\) chart and extend by zero. This is a smooth nonpositive function, nonzero on a neighborhood of \(q\) and supported where the metric is flat and \(P_g\psi=0\). For \(dv=dV_g\) define

\[
 a_t=e^{tb}\left(\frac{V}{\int_Z e^{4tb}\,dv}\right)^{1/4},\qquad
 g_t=a_t^2g,\qquad \psi_t=\frac{a_t^{1/2}\beta_t\psi}{(\int_Z a_t^5|\psi|^2\,dv)^{1/2}}.
\]

This path preserves the volume and spinor norm exactly and keeps both charts, the carrier and the framing comparisons. With \(b_0=b-\bar b\), \(\bar b=V^{-1}\int b\,dv\), its metric tangent is \(2b_0g\). The derivative in the rescaling spin frame is \((b_0/2-(5/2)\int b_0|\psi|^2dv)\psi\). The first correction subtracts the global volume mean and the second implements the moving norm, including its volume factor. Differentiating the RTD quotient \(\int a_t^3|P_g\psi|^2dv/(2\int a_t^5|\psi|^2dv)\) gives

\[
 2\left.\frac{dF}{dt}\right|_0
 =\int_Z b_0\big(3|P_g\psi|^2-5\lambda|\psi|^2\big)dv
 =\int_Z b\left(3|P_g\psi|^2-5\lambda|\psi|^2+2\lambda/V\right)dv.
\]

The last equality uses the integral \(3\lambda-5\lambda=-2\lambda\) on the entire carrier. On the bump support the last density is \(\lambda(2/V-5 A^{-4}r^2/N^2)\ge\lambda/V>0\) by the choice of \(\delta\). Thus \(dF/dt|_0\le-(\lambda/(2V))\int_Z|b|\,dv<0\). [RTD §7, normalized conformal variation](../../../06_real_time_dynamics/manuscript/spinors_and_infinity.tex#L40)

For the penalty write \(E=\operatorname{Ric}_g^\circ\). Under \(2b_0g\) its covariant variation is \(-2(\nabla^2b_0)^\circ\), obtained by taking the trace-free part of the conformal Ricci variation and differentiating the trace subtraction. The conformal variations of the two inverse metrics and of the volume cancel in the four-dimensional curvature square. Consequently

\[
 \left.\frac{dC}{dt}\right|_0=-4\int_Z\langle E,(\nabla^2b_0)^\circ\rangle dv=0.
\]

The Hessian of the constant subtraction vanishes, and the Hessian of the bump has support in the flat ball, where \(E=0\). Hence the same tangent strictly decreases \(F+\varepsilon C\) for every fixed \(\varepsilon>0\) at the normalized pair. Its choice can depend on the supplied global background through \(A\) but is independent of \(\varepsilon\). The normalized conformal stationarity equation also fails directly at \(q\), where \(P_g\psi=\psi=0\) and \(\Delta_g R_g=0\), while the original mean compensation gives \(2\lambda/V>0\). [NMS-E01, penalty trace identity](03_RETURN_E01_FORCE.md#energy-and-trace-at-a-compulsory-zero)

The passed hypothesis is a first-order descent direction on the prescribed marked pair. The first missing implication for recognition is a construction that reaches a global unit twistor on this carrier, or a sequence with vanishing defect and a justified smooth positive same-carrier endpoint. The local jet and this descent provide neither attainment nor the necessary compactness. Prior standardness of Q is unnecessary for the calculation, and the result gives no new recognition or atlas status.
