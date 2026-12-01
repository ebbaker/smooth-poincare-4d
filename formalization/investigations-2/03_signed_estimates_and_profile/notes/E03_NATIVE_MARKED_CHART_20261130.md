# Signed boundary tests on the original marked member

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Starting checkout `0e13b02f16fa92df595e5daab4e13a3df39ae233`. Selected lead GPT-6.2 Astra/ultra. Actual serving settings unavailable. The B decision fixes the two geometric charts, the incoming member and the scope of the conclusion. Bounded E work proves the chart equations and the separate marked-end consequence. The statement being applied is the second master's Proposition on signed tests, under its residual and chart hypotheses. [Manuscript](../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) · [Scientific residual handoff](../../../../papers/master-2/research-progress/handoffs/TO_FORMALIZATION_B08_SIGNED_RESIDUAL_20261129.md)

## Metric and orientation

Fix a compact smooth oriented Riemannian four-manifold, its marked puncture $X$, end metric $h$, and one actual closed self-dual member $\omega_u$. Its negative residue $u$, marked normal frame and prescribed principal part accompany the same member throughout. For the smooth inverse chart $f$ assume $f^*h=e^{2\psi}g_E$. In the ordered chart frame the Gram determinant is $e^{8\psi}$ and the density relative to Cartesian Lebesgue measure is $e^{4\psi}$. The inverse metric minors on two covariant slots give $e^{-4\psi}$. Their product is one. For measurable $S$ in the chart target, this identifies the trial and residual squared integrals on the exact shell $f(S)$ with their Euclidean squared integrals. Measurability of coordinate coefficients follows from smoothness on the chart. The chart volume test can be unsigned. The Hodge star identification uses positivity of the original unit volume on the ordered frame. The marked inverse uses a different chart, because inversion reverses orientation. [Density, metric and star](../../../SmoothPoincare/MasterTwo/SignedChartGeometry.lean) · [Frame calculation](../../../SmoothPoincare/MasterTwo/SignedConformalFrame.lean)

## Trial, residual and net

Assume $\omega_u=d(A+a)$ and the physical estimates $|a|_h=O(r^{-3/2})$ and $|da|_h=O(r^{-5/2})$. Set $Q=P_h^+dA$. Cutoff Stokes gives $\|\omega_u-Q\|_{L^2(X,h)}=\|P_h^-dA\|_{L^2(X,h)}=E$. In the positive chart the pulled-back two-form has coefficients $(a_0,b,c,c,-b,a_0)$ in increasing wedge order. Pullback commutes with $d$ in the chart germ. Differentiation of the four closure equations gives vanishing Euclidean Laplacian for each coefficient. Pairing with a constant Euclidean unit six-vector gives the required scalar harmonic function. A unit self-dual test is allowed. The open radius-$\ell$ balls centered on the entire frontier must lie in $S$. Shell integrability supplies the mean on the limiting open ball from its strict subballs. [Harmonic calculation](../research-progress/handoffs/NATIVE_HARMONIC_RETURN_20261130.md) · [Open-ball propagation](../../../SmoothPoincare/MasterTwo/SignedHarmonicBoundary.lean)

Write $H=\|Q\|_{L^2(f(S),h)}$ and take a nonempty finite $\eta$-net on the frontier. The smallest quartic trial moment over the net bounds the projection throughout the closure after subtracting
$$
\frac{\sqrt{24/5}}{\pi\ell^2}E+
\frac{\eta\sqrt{96/5}}{\pi\ell^3}H.
$$
The first cost uses the full physical residual. The second uses the same shell trial as the moments. [Native application](../../../SmoothPoincare/MasterTwo/SignedMarkedNet.lean)

## From the end to the core

For nonzero $u$, the norm of the leading two-form pulled back by inversion becomes constant after multiplication by $|y|^4$. The rescaled error tends uniformly to zero in the punctured-neighborhood sense. This gives a positive-radius, zero-free marked end for $\omega_u$. Its exact complement in $X$ is compact. Chart domains with strict positive margins must cover this entire complement for the same physical form. Different domains may use different test directions. A covering or numerical margin on any arbitrary smooth type is additional evidence. [Marked-end proof](../../../SmoothPoincare/MasterTwo/SignedPoleEnd.lean) · [Independent replay](../../reviews/NATIVE_APPLICATION_REPLAY_20261130.md)
