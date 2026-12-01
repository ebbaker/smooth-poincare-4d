# M2F-03-E03 native chart harmonicity · return revision 1

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead GPT-6.2 Astra/ultra. Configured bounded proof helper GPT-6.2 Sol/ultra. Actual serving settings unavailable. Input checkout `0e13b02` plus the lead's `SignedChartGeometry.lean` supplying the shared chart coordinate vector. Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`, DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. [Request](NATIVE_HARMONIC_REQUEST_20261130.md) · [Owner register](../REGISTER.md)

## Cartesian equations

Let `eᵢ` be the four real Euclidean basis vectors. In the positive Cartesian orientation the six increasing coefficients of the pulled-back form are $(a,b,c,c,-b,a)$ in order $01,02,03,12,13,23$. The actual exterior derivative in the four increasing triples gives the following equations, with $D_i$ the Fréchet derivative evaluated on $e_i$.

\[
\begin{aligned}
F_0 &= D_0c - D_1b + D_2a = 0,\qquad
F_1 = -D_0b - D_1c + D_3a = 0,\\
F_2 &= D_0a - D_2c + D_3b = 0,\qquad
F_3 = D_1a + D_2b + D_3c = 0.
\end{aligned}
\]

For $a,b,c$ respectively, the second-order combinations are
$D_2F_0+D_3F_1+D_0F_2+D_1F_3$,
$-D_1F_0-D_0F_1+D_3F_2+D_2F_3$ and
$D_0F_0-D_1F_1-D_2F_2+D_3F_3$.
Smoothness makes the mixed derivatives commute, so each combination equals its coefficient's Euclidean Laplacian. The other three coefficients agree locally with $c,-b,a$. All six have zero Laplacian on the open set. Applying the fixed continuous linear pairing with $\gamma$ gives `signedCartesianProjection_harmonic`. The theorem allows every constant Euclidean $\gamma$ in the six-coefficient space, including the manuscript's unit self-dual test. [Cartesian proof](../../../../SmoothPoincare/MasterTwo/SignedClosedChartCartesian.lean) · [Manuscript, proof of the signed test](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) · [E08, harmonic scalar on the native second cap](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E08_SIGNED_COLLAR_MOMENTS.md)

## Original chart pullback

For a smooth inverse partial diffeomorphism $C^{-1}$ to a boundaryless real four-manifold, the chart vector consists of the six increasing evaluations of $(C^{-1})^*\beta$. At each point of the chart target its germ equals the standard local representative of $\beta$ pulled back through the smooth transition to the manifold chart. The derivative chain and the inverse tangent trivialization identify both covariant slots. Pinned exterior-derivative naturality then gives closedness whenever $d\beta=0$. The germ proof also gives `signedChartFormCoordinates_contDiffOn` for every smooth two-form throughout the chart target.

`signedChartProjection_harmonic` applies to this actual vector on any open subset of the chart target with positive flat star equality there. `signedMarkedProjection_harmonic` extracts closedness from the supplied `poleSpace` member and uses its unchanged field in the result. The lead's geometric bridge supplies the positive flat star equality from the actual Riemannian orientation and conformal chart. The local scalar proof has no dependence on growth bounds, a choice of a different member, a measure conversion or an inverse theorem. Existence of a member with specified principal part, a signed margin for an actual trial, and full coverage of the puncture require their own data. [Original-chart proof](../../../../SmoothPoincare/MasterTwo/SignedClosedChart.lean) · [Chart geometry](../../../../SmoothPoincare/MasterTwo/SignedChartGeometry.lean) · [Pole-space definition](../../../../SmoothPoincare/MasterTwo/MarkedPoleSpace.lean)

## Verification

From `formalization/`, `lake build SmoothPoincare.MasterTwo.SignedClosedChartCartesian` and `lake build SmoothPoincare.MasterTwo.SignedClosedChart` passed. A temporary direct-import client with `lake env lean` checked all four public theorem types, audited their axiom dependencies and used the marked theorem with the inverse derivative written out in both slots. Lean reported only `propext`, `Classical.choice` and `Quot.sound` for all four. The initial native build exposed explicit tangent-space casts in the eventual-equality derivative API. Evaluating the chain rule on each Cartesian vector removed the casts by definitional equality and preserved the actual inverse derivative.
