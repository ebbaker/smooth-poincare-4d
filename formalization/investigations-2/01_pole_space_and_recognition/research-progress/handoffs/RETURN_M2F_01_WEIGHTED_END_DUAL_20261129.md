# E return · Riesz representation on the weighted end

Prepared for Edward B. Baker III on 29 November 2026 (America/New_York)
with OpenAI Codex assistance. Serving model and effort are unavailable
to the packet worker. Input baseline `fa369bf7490a7ba00ac8cf7dbd36f5c47cc7d561`
and [E01 §2](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility).
The [weighted end domain](RETURN_M2F_01_WEIGHTED_END_DOMAINS_20261129.md)
used here has source SHA-256
`9e93ab1c398ddef8c38431602b03b11149206b6beb3f1c0ca44189fd1f95866e`.

[WeightedEndDual.lean](../../../../SmoothPoincare/MasterTwo/WeightedEndDual.lean)
uses `μR = physicalEndMeasure μ r R` and
`ν = cylindricalEndMeasure μ r R` on a measurable space `X).
For measurable `r` and `0 ≤ R), their null sets agree because
the density (r^{-4}) is positive `μR`-almost everywhere.
The renormalized coefficients are bundled as `Lp E 2 ν` for any
real normed space `E`. The Riesz part takes a finite-dimensional
real inner-product coefficient space `V` so that `Lp V 2 ν`
is Hilbert. There is no finiteness assumption on either measure.

## Bundled and unbundled coefficients

| Declaration | Type or relation |
| --- | --- |
| `weightedEndToLp hu` | `Lp E 2 ν` for `hu : WeightedEndL2 μ r R δ u` |
| `weightedEndToLp_coe_ae hu` | `weightedEndToLp hu =ᵐ[ν] weightedEndCoefficient r δ u` |
| `weightedEndDeweight r δ a x` | `E`, defined by `r x ^ δ • a x` |
| `weightedEndL2_deweight hr hR δ a` | For `a : Lp E 2 ν`, `WeightedEndL2 μ r R δ (weightedEndDeweight r δ a)` |
| `weightedEndToLp_deweight hr hR δ a` | Bundling the deweighted coefficient returns exactly `a` |
| `weightedEndToLp_eq_iff hr hR hu hv` | `weightedEndToLp hu = weightedEndToLp hv ↔ u =ᵐ[μR] v` at the same weight |

## Dual of the target

For `hv : WeightedEndL2 μ r R (endAdjointWeight δ) v`, the
declaration `weightedEndDualFunctional hv : Lp V 2 ν →L[ℝ] ℝ`
takes the real Riesz functional of the renormalized coefficient.
`weightedEndDualFunctional_apply hr hR hu hv` gives the exact
formula below, with `hu : WeightedEndL2 μ r R (δ - 1) u`.

```lean
weightedEndDualFunctional hv (weightedEndToLp hu) =
  ∫ x, inner ℝ (u x) (v x) ∂physicalEndMeasure μ r R
```

`norm_weightedEndDualFunctional hv` proves
`‖weightedEndDualFunctional hv‖ = ‖weightedEndToLp hv‖`.
`weightedEndDualFunctional_surjective hr hR δ` is surjectivity of
the functional map on the subtype of raw coefficients satisfying the
complementary weight. It constructs a coefficient explicitly by taking
`InnerProductSpace.toDual.symm` of the given functional in `Lp V 2 ν`
and multiplying its representative by (r^{-3-delta}).
`weightedEndDualFunctional_eq_iff hr hR hv hw` identifies equality of
two such functionals exactly with `v =ᵐ[μR] w`.

The main result `exists_weightedEndDualPairing hr hR δ Λ` gives
for any `Λ : Lp V 2 ν →L[ℝ] ℝ` a coefficient
`v : X → V` with `WeightedEndL2 μ r R (endAdjointWeight δ) v`.
For every target coefficient `u` with membership `hu` at weight
`δ - 1`, it proves
`Λ (weightedEndToLp hu) = ∫ x, inner ℝ (u x) (v x) ∂μR`.
Any `w` in the same complementary class representing `Λ` on all
those coefficients is `μR`-almost everywhere equal to `v`.
The proof realizes every bundled target class by deweighting at
`δ - 1` before invoking uniqueness in the Riesz representation.

This supplies the degree-zero dual in fixed Hilbert coefficient spaces.
For the geometric application, the pointwise metric pairing must be
expressed in such coefficients and the compact part included separately.
A distributional annihilator obtained from a dual functional thereby has
a weighted L² coefficient. Its local regularity and membership in a
strong adjoint operator domain remain separate obligations.

## Checks

`lake build +SmoothPoincare.MasterTwo.WeightedEndDual` passed with
3,041 jobs under Lean `4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. An isolated import
`#check`ed all 12 public declarations and found only `propext`,
`Classical.choice` and `Quot.sound` in each axiom audit.
