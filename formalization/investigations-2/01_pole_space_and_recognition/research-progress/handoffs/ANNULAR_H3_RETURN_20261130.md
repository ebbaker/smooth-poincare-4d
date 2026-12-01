# M2F-01-H3 · Pointwise embedding in the original annular norm

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Input checkout `8b71c689c1c9ab14ede69f89ce90d875f74320cc`. Selected lead GPT-6.2 Astra/ultra. Bounded E writer configured GPT-6.2 Sol/ultra. Actual serving settings unavailable. [Owner register](../REGISTER.md) · [Fixed-annulus estimate in the manuscript proof](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility)

## Checked statement

`annularPointwiseEstimate` bounds every evaluation of a smooth compactly supported real four-column on `PoleModel = EuclideanSpace ℝ (Fin 4)` by the full-space `annularSobolevNorm 3 Set.univ`. The column length is the square root of the original `cartesianEnergy`. One nonnegative constant works for every column and evaluation point. The constant is
\[
2\sqrt{3}\left(\int_{\mathbb R^4}(1+|\xi|^2)^{-3}\,d\xi\right)^{1/2}.
\]
The global estimate supplies `markedAnnularEmbeddingInput : MarkedAnnularEmbeddingInput` with the exact annular support and inner-region quantifiers of its `innerEmbedding` field. [Original field](../../../../SmoothPoincare/MasterTwo/AnnularCutoffInverse.lean) · [Pointwise theorem and supplier](../../../../SmoothPoincare/MasterTwo/AnnularPointwiseEmbedding.lean)

## Ordered derivative comparison

Apply Fourier inversion and Cauchy–Schwarz to the complexification of each real component. The square of the inverse Fourier weight is integrable because the Euclidean dimension is four and $6>4$. The outer factor uses the same Euclidean volume and Borel measurable structure as the original annular norm. [Cauchy–Schwarz and inversion](../../../../SmoothPoincare/MasterTwo/AnnularPointwiseFourierBound.lean) · [Pinned Mathlib weight integrability application](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Analysis/Distribution/Sobolev.lean#L241)

For a Schwartz component $f$, the length-$k$ sum of squared Fourier transforms of all ordered Cartesian derivatives at $\xi$ equals $((2\pi)^2|\xi|^2)^k|\widehat f(\xi)|^2$. Induction splits a derivative word into its first direction and remaining word using `Fin.consEquiv`. The basis sum recovers $|\xi|^2$. Since $(2\pi)^2\ge1$ and $(1+a)^3\le3(1+a+a^2+a^3)$ for $a\ge0$, the weighted Fourier energy is at most three times the ordered physical energy by Plancherel. The real-component derivative lists commute with inclusion into the complex scalars term by term. Each physical energy is bounded by the full column energy of exactly the same ordered indices. Summing the four squared component bounds supplies the factor two after taking square roots. [Ordered comparison](../../../../SmoothPoincare/MasterTwo/AnnularPointwiseEmbedding.lean) · [Pinned Mathlib derivative multiplier](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Analysis/Distribution/SchwartzSpace/Fourier.lean#L193) · [Pinned Mathlib Plancherel](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Analysis/Distribution/SchwartzSpace/Fourier.lean#L306)

## Pinned verification

From `formalization/`, `lake build +SmoothPoincare.MasterTwo.AnnularPointwiseEmbedding` passed without warnings with 10,019 jobs. A `lake env lean` probe checked the constant, the all-points estimate, the supplier and its projected field. Each of the three declarations reports exactly `propext`, `Classical.choice` and `Quot.sound` under `#print axioms`. Pins are Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. [Lake manifest](../../../../lake-manifest.json)
