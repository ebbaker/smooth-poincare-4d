# M2F-03 E-EXTERIOR · One mixed direction for the original first-cap correction

1 December 2026, UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance, using checkout `6945e9e9c890f5326ae83daf277f01591caeb7c4` and the checked localized observation return. The handoff specifies GPT-6.2 Astra/ultra for the lead and GPT-6.2 Sol/ultra for bounded execution. Actual serving model and effort are unavailable. The packet tests one compact direction that combines disjoint cap and exterior potentials. [Sole progress register](../research-progress/REGISTER.md) · [Localized observation](LOCALIZED_OBSERVATION_20261201.md) · [Original B08 trial](../../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md)

## An exterior direction with nonzero pairing

Keep the original oriented smooth Riemannian minus Miller–Schupp puncture \((X,h)\), pole, unit residue \(u_1\) and trial \(A\). Take the given weight \(-3/2\) correction \(b_0\) to the same self-dual form \(Lu_1=d(A+b_0)\). Here the primal trial change is \(B=0\). Set \(r=P_h^-dA\), \(R=P_h^+db_0\) and \(E=\|r\|_2=\|R\|_2\). All norms are physical \(L^2(X,h)\). On the product first cap use the same compact degree-one potential \(C_{\rm cap}\), and the same two-form kernel \(k_z=K_zJ\), lifted by zero from that product. Its norm is \(C_*\), independent of the centre. [Correction and physical kernel](LOCALIZED_OBSERVATION_20261201.md#projected-observation-and-both-faces)

Use the original exterior product patch \(3/32<\rho<1/8\), \(1/12<\phi<1/8\), with both angles unrestricted. This is the interior of the B08 patch on which \(A\) is the original chordal primitive with planar cutoff equal to one. In the product metric \(g\) before conformal blowup, put \(s=\rho^2\), \(z_0=1-\cos\phi\) and \(\Delta=s+2z_0\). For the planar polar angle \(\theta\), the coefficient \(A_\theta\) equals \(s/(2\sqrt2\Delta^2)\). Its exterior derivative and the diagonal product metric give

\[
(d_g^*dA)(\partial_\theta)
=-\bigl(\partial_\rho^2-\rho^{-1}\partial_\rho+\partial_\phi^2+\cot\phi\,\partial_\phi\bigr) A_\theta
=-\frac{2\sqrt2\,s z_0 (s-z_0)}{\Delta^4}<0.
\]

Indeed \(s>9/1024\) and \(0<z_0<1/128\). Use the companion calculation's smooth nonnegative bump \(\chi\), the product of the two functions \(\exp(-1/((x-a)(b-x)))\) on \((a,b)\) with their zero extensions. Its support is \([7/64,15/128]\times[3/32,7/64]\) in \((\rho,\phi)\). The global smooth compact potential \(D=-\chi\,d\theta\) is zero off this patch. The angular one-form is smooth there because the planar radii are positive. The support of \(dD\) is disjoint from that of \(dC_{\rm cap}\) and from the full product observation region. [Original exterior patch](../../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md#allowing-arbitrary-changes-inside-the-outer-trace) · [Exterior pairing derivation](EXTERIOR_COMPACT_DIRECTION_20261201.md)

Compact integration by parts gives

\[
P:=\langle r,P_h^-dD\rangle_h
   =\tfrac12\int_X\langle d_g^*dA,D\rangle_g\,dV_g>0.
\]

The factor \(1/2\) uses \(dA\) closed and \(d_h^*(*_h dA)=0\). In four dimensions the conformal factors in the pairing of the one-forms \(d_h^*dA\) and \(D\) cancel those in the volume. The signed formula uses only the explicit exterior trial and patch. The transfer to \(R\) uses the given original weighted correction and mixed compact Stokes. [Exterior physical calculation](EXTERIOR_COMPACT_DIRECTION_20261201.md) · [Physical mixed Stokes](../../../SmoothPoincare/MasterTwo/FirstCapLocalizedObservation.lean)

## Exact centre and the sharp interval obstruction

For each real \(t\) take the single direction \(C_t=C_{\rm cap}+tD\). Write \(v_{\rm cap}=P_h^+dC_{\rm cap}\), \(v_{\rm ext}=P_h^+d(tD)\), \(a=\|v_{\rm cap}\|_2>0\), \(b=\|v_{\rm ext}\|_2\) and \(N=\|v_{\rm cap}+v_{\rm ext}\|_2\). Disjoint supports give \(N^2=a^2+b^2\). The original residual \(r\) vanishes near \(C_{\rm cap}\), so mixed Stokes gives \(\langle v_{\rm cap},R\rangle_h=0\). The kernel is supported in the first cap and \(\langle k_z,v_{\rm ext}\rangle_h=0\). Therefore the mixed residual pairing is \(p=\langle v_{\rm ext},R\rangle_h=-tP\), and the mixed kernel pairing is

\[
q(z)=\langle k_z,v_{\rm cap}\rangle_h
     =\sqrt2 e^{\sqrt2\zeta_1}(p_0\cdot n)>1/2
\]

at each \(z=(\zeta,n)\) of the two closed faces, including their corner. The projected centre is \(m_t(z)=p q(z)/N^2\). For every \(t\ne0\) this is nonzero with sign opposite to \(t\). For example \(t=-1\) gives a strictly positive centre on the entire pair of faces. This is an exact sign of the centre and does not need a numerical enclosure of the global correction. [Cap profile and pairings](LOCALIZED_OBSERVATION_20261201.md#evaluation-on-the-original-trial-and-its-local-perturbation) · [Mixed-direction Lean estimate](../../../SmoothPoincare/MasterTwo/ExteriorCoupledObservation.lean)

For the actual retained value \(F_{319}(z)\), the projected interval \(m_t(z)\pm\rho_t(z)\) has radius

\[
\rho_t(z)=\sqrt{E^2-p^2/N^2}\,\sqrt{C_*^2-q(z)^2/N^2}.
\]

Both \(p^2\le E^2b^2\) and \(q(z)^2\le C_*^2 a^2\) follow from the corresponding component pairings. The exact pointwise difference is

\[
\rho_t(z)^2-m_t(z)^2
=\frac{C_*^2(E^2b^2-p^2)+E^2(C_*^2a^2-q(z)^2)}{N^2}\ge0.
\]

Thus the interval contains zero at each face point for every real \(t\), even with exact \(E\), \(C_*\), \(p\) and \(q\). The estimate is sharp under these hypotheses. For positive \(E,C_*\), equality holds exactly when both separate Cauchy–Schwarz bounds saturate. For example in a real two-dimensional inner-product space, take \(v_{\rm cap}=a e_1\), \(v_{\rm ext}=b e_2\), \(k_z=C_* e_1\) and \(R=E e_2\) for orthonormal \(e_1,e_2\) and positive \(a,b\). This example gives a nonzero centre and exact equality. It models the inequalities without asserting saturation of the physical data. [Checked squared identity, equality and interval implication](../../../SmoothPoincare/MasterTwo/ExteriorCoupledObservation.lean)

For the actual \(D\), a positive part of the original residual energy lies outside its support. Take the unused exterior rectangle \(25/256\le\rho\le51/512\), \(3/32\le\phi\le7/64\), with both angles unrestricted. On this rectangle the original B08 anti-self-dual diagonal coefficient has magnitude at least \(12/25\). Its product volume is at least \(\pi^2(101/262144)(13/8192)\), from \(\sin\phi\ge\phi/2\). Middle-form energy is conformally invariant. Hence the physical squared norm of \(r\) there is greater than \((12/25)^2(9\cdot1313/2147483648)>10^{-6}\). Since \(dD\) is zero there, Cauchy–Schwarz on its support and compact Stokes for \(tD\) give \(p^2\le(E^2-10^{-6})b^2\). The resulting gap is

\[
\rho_t(z)^2-m_t(z)^2\ge \frac{C_*^2\,10^{-6} b^2}{N^2}.
\]

For each \(t\ne0\), \(P>0\) forces \(b>0\), and the gap is positive on both faces and the corner. This accounts for energy outside the chosen direction's support without introducing another fitted direction. [Original diagonal coefficient](../../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md#allowing-arbitrary-changes-inside-the-outer-trace) · [Checked unused energy gap](../../../SmoothPoincare/MasterTwo/ExteriorCoupledObservation.lean)

## Closed faces, interpolation and scope

The same formula holds on the closed disk face \(\partial D_{1/8}\times\bar V\), the closed angular face \(\bar D_{1/8}\times\partial V\) and their common corner. Here \(V=\{n:p_0\cdot n>1/2\}\). The common scalar is the physical parallel positive-chiral projection, and the two tangential coefficients each equal that scalar divided by \(\sqrt2\) at the corner. For either common sign, a complete-face lower floor from finite samples must subtract the quadrature and covering-radius allowances before taking the lesser of the face floors. A uniform charge for the projected radius must be at least \(\rho_t(z)\) at each face point. Since every pointwise signed centre is at most its radius, even the exact centre with zero quadrature and interpolation losses gives a nonpositive signed lower endpoint. The propagated lower bracket subtracts the original strict discarded-mode allowance \(1/256\) once at each point, including the corner. There is consequently no strict positive bracket from this one mixed direction with separated supports. The actual first-cap retained sign, the mixed components at scalar zeros and positive margins on the remaining compact core and marked-end overlap are still open. [Original interpolation and tail](LOCALIZED_OBSERVATION_20261201.md#projected-observation-and-both-faces) · [Checked face-floor obstruction](../../../SmoothPoincare/MasterTwo/ExteriorCoupledObservation.lean)

## Verification scope

Lean checks the exact difference of squares, equality case, unused energy gap, nonzero centre, the inner-product application to an orthogonal pair, and the obstruction for interpolated face floors. The physical chart derivative, bump and pairing use the written calculation cited above. The inherited physical weighted correction, signed kernel identity and energy ledger are the same inputs as before. The pins are Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. The targeted `lake build SmoothPoincare.MasterTwo.ExteriorCoupledObservation` passed. A separate import checked the eight public types, the rational unused-energy comparison and the dependencies on `propext`, `Classical.choice` and `Quot.sound`. [Pins](../../../lake-manifest.json) · [Lean module](../../../SmoothPoincare/MasterTwo/ExteriorCoupledObservation.lean)
