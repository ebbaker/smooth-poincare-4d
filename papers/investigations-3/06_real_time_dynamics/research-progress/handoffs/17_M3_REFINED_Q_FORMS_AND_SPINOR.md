# Master 3 to RTD · Refined Q forms and spinor tests

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. SP4-M3-E23, bounded symbolic replay configured gpt-6.2-sol/ultra. Realized serving variant and effort were unavailable for independent verification. Checkout 1c7c4dc8b301 plus the working R09 freeze, E18 return and RTS manuscript. E18 and RTS manuscript SHA-256 prefixes d38894ec6b11 and 8cddb6a89115. [E23 freeze](../../../../master-3/research-progress/03_PROGRESS.md#r09--a-native-metric-and-positive-spinor-first-variation--4-december-2026) · [E18 ordered-form replay](../../../../master-3/research-progress/handoffs/06_E18_REFINED_FORMS_REPLAY.md)

The prescribed positive spinor has the exact flat twistor jet at its simple zero \(q\). Localization produces strictly positive global defect energy \(\lambda=\|P_g\psi\|_2^2\). The first failed stationarity equation is the conformal trace identity, which at \(q\) would read \(0=-2\lambda/V\). An explicit volume- and \(L^2\)-preserving conformal variation strictly decreases \(F=\lambda/2\) to first order.

## Frozen carrier and residual in every chart

Use the same closed oriented smooth homotopy sphere \(Z=B\cup C\), with its unique spin structure, 15-cell side \(B\), labelled cap \(C\) and original \(p,q\) charts from E18. Let \(r=|z|\) in the \(q\) chart. With the frozen step function \(H\), the metric \(g\) equals the chart Euclidean metric for \(r\le9/4\), has its convex interpolation to the smooth background \(k\) on \(9/4<r<5/2\), and equals \(k\) elsewhere. This is a smooth positive Riemannian metric. Set \(f(r)=1-H(r-1)\). In the held positive spin frame put \(s(z)=c(z)\eta\) for the constant unit negative spinor \(\eta\). The section \(\phi=fs\) is positive-chiral and extends smoothly by zero outside the chart. The metric interpolation lies strictly outside its support. Write \(N=\|\phi\|_{L^2(g)}\), \(\psi=\phi/N\), \(V=\operatorname{Vol}(g)\), and use \(c(v)^2=-|v|^2\).

For the flat frame \(e_a\), \(\nabla_a s=c(e_a)\eta\) and \(D_gs=-4\eta\), so \(P_gs=0\) on the flat domain. With \(\mathcal C(T)=\sum_a c(e_a)T_a\), \(\mathcal C\mathcal C^*=4I\), the projection onto \(\ker\mathcal C\) is \(\Pi=I-\mathcal C^*\mathcal C/4\). The cutoff term is therefore
\[
 (P_g\psi)_a=N^{-1}\left[(\partial_a f)s+\tfrac14 c(e_a)c(\nabla f)s\right],
 \qquad
 |P_g\psi|^2=\frac{3}{4N^2}\,r^2(f')^2 .
\]
The squared norm follows by subtracting \(\tfrac14|c(\nabla f)s|^2\) from \(|df|^2|s|^2\), using \(|s|=r\). It holds through \(r=1,2\) by smoothness of the cutoff, and the residual vanishes through \(q\) and throughout the region outside the support. Thus there is no extra term on the \(p\) chart, on overlaps, or where \(g\) interpolates. At the test radius \(3/2\), \(f=1/2\), \(f'=-2\), and \(|P_g\psi|^2=27/(4N^2)\). [RTS §§2–3, twistor projection and normalization](../../05_dirac_twistor_evolution/manuscript/inertial_twistor_energy.tex)

Only the flat chart contributes to either norm. Its polar measure gives
\[
 N^2=2\pi^2\int_0^2 r^5 f(r)^2\,dr,\qquad
 \lambda=\frac34
 \frac{\displaystyle\int_1^2 r^5(f'(r))^2\,dr}
      {\displaystyle\int_0^2 r^5 f(r)^2\,dr}>0 .
\]
These values have no dependence on \(k\). At \(q\), \(\psi(q)=0\), \(D_g\psi(q)=-4\eta/N\), and \(X\mapsto\nabla_X\psi(q)=c(X)\eta/N\) is a real isomorphism \(T_qZ\to S_q^+\). Hence this zero is simple even though the spinor also vanishes on the open set outside its support. The compulsory-zero theorem for positive spinors on a homotopy four-sphere gives a zero in general, and the present \(q\) is fixed by construction. [RTS §2, Chern class calculation](../../05_dirac_twistor_evolution/manuscript/inertial_twistor_energy.tex)

## Trace defect and constrained first variation

Write \(dv=dV_g\) and \(U=3|P_g\psi|^2-5\lambda|\psi|^2+2\lambda/V\). In the \(q\) chart this is
\[
 U=\frac{r^2}{N^2}\left[\tfrac94(f')^2-5\lambda f^2\right]+\frac{2\lambda}{V}.
\]
Off the spinor support it is \(2\lambda/V\). Its integral is \(3\lambda-5\lambda+2\lambda=0\), and \(U(q)=2\lambda/V>0\). Thus the exact flat twistor jet at \(q\) fails the necessary conformal identity for the normalized pair.

For a smooth real \(b\) take \(a_t=e^{tb}(V/\int_Z e^{4tb}dv)^{1/4}\) and let \(\mathcal B_t\) be the spin-frame isometry for rescaling from \(g\) to \(g_t=a_t^2g\). Use
\[
 \psi_t=\frac{a_t^{1/2}\mathcal B_t\psi}
                   {(\int_Z a_t^5|\psi|^2dv)^{1/2}},
 \qquad
 F(g_t,\psi_t)=\frac{\int_Z a_t^3|P_g\psi|^2dv}{2\int_Z a_t^5|\psi|^2dv}.
\]
The volume normalization uses \(dv_t=a_t^4dv\). The twistor operator on the spinor of weight \(1/2\) has residual weight \(-1/2\) in the rescaled orthonormal frame. The conformal connection term proportional to \(c(e_a)c(\nabla\log a_t)\psi\) is removed by \(\Pi\), so the covariance applies to the full residual even off the twistor locus. Together the weights give the numerator and denominator powers \(3,5\). These paths preserve both constraints exactly and use the original marked coordinates while varying the metric. [RTS §3, conformal variations at a zero](../../05_dirac_twistor_evolution/manuscript/inertial_twistor_energy.tex) · [Friedrich, §1](https://dml.cz/bitstream/handle/10338.dmlcz/701462/WSGP_09-1989-1_7.pdf#page=2)

With \(b_0=b-V^{-1}\int_Z b\,dv\), the metric tangent is \(2b_0g\) and the spinor tangent in the rescaling frame is \(\bigl(b_0/2-(5/2)\int_Z b_0|\psi|^2dv\bigr)\psi\). Differentiating the quotient at zero gives
\[
 \left.\frac{d}{dt}\right|_0 F(g_t,\psi_t)=\tfrac12\int_Z b_0 U\,dv.
\]
Choose \(b=-U\), so \(b_0=b\). The derivative is \(-\tfrac12\int_Z U^2dv\). The support ball \(r\le2\) has volume \(8\pi^2\), and \(U=2\lambda/V\) on its complement, which has positive volume. In particular the derivative is at most \(-2\lambda^2(V-8\pi^2)/V^2<0\). This verifies failure of stationarity with an explicit constrained path for every allowed background \(k\).

## Comparison returned to RTD, RTF and RTS

On this same cap, E18 gives \(\delta_p=0\) and \(m_q=1\) for the ordered form data. At \(r=3/2\) the cutoff gives \((dA_u)^2=-|u|^2dV_z\) in each nonzero direction. The vanishing seam flux rules out every separated-support interpolation retaining that flat q core. RTF-B02's exterior repair assumes an already positive interior triple. Its earlier matrix and wave controls concern the standard affine carrier with smooth data through q. The refined input with a witness spanning the seam remains open. [E18 exact algebra and Stokes obstruction](../../../../master-3/research-progress/handoffs/06_E18_REFINED_FORMS_REPLAY.md) · [RTF-B02, prescribed cutoff](../../02_two_puncture_form_flows/notes/03_B02_RELATIVE_CUTOFF.md) · [RTF standard-carrier control](09_FROM_RTF_TWO_MARKED_CUTS_20261204.md)

The spinor failure is for one supplied smooth pair. The round RTS solution moves an exact twistor's simple zero on an already round carrier. Its once-commuted energy estimate fails on the specified smooth jets, and RTD's transverse spectral infimum vanishes in the separate stationary linearized problem. Neither calculation evolves the native localized data here. The conditional compact-interval theorem requires a global classical damped orbit with marked late-time compactness, uniform metric positivity and a smooth subsequential metric limit. E23 tests a first variation and supplies none of those evolution premises. [RTS moving-zero result](16_FROM_RTS_MOVING_SIMPLE_ZERO_20261204.md) · [RTD transverse gap result](15_RETURN_RTD_E04_QUADRATIC_WEYL_20261204.md) · [RTS compact-interval criterion](11_FROM_RTS_COMPACT_INTERVALS_20261204.md)

The cell cost achieved on this input remains \(4\to16\). E23 keeps the 16-cell table and does not establish the relative map needed for the proposed two-cell output in E18. The conformal descent direction decreases the spinor energy of the pair, while a decrease in F1 rank needs a separate marked replacement. No case status changes from this test.
