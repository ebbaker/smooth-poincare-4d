# M2F-01-B02 · Fourier entry for compact Hodge coefficients · Checked return

30 November 2026 (America/New_York), prepared for Edward B. Baker III with
OpenAI Codex assistance. Selected lead Astra/ultra. Bounded E execution
routed to Sol 6.2/ultra. Actual serving configuration unavailable. The
[request](REQUEST_M2F_01_FOURIER_ENTRY_20261130.md) has blob
`64be1d294bfbfbbf940b6305f14787860b858ef5` at input checkout
`6f2dc19bfafd8acd4351a652b9194feb419c966d`. The fixed E task is the
Euclidean `L¹` to negative-order Sobolev implication for the coefficients
in the compact integrable Hodge problem. [B02 derivation, blob `a3d6e932ad569a110df563d4c49626c2e94a48fb`](../../notes/B02_PRIMAL_CHART_SYSTEM_20261130.md) · [Compact Hodge continuation](../../../continuation-notes/PRIMAL_CHART_SYSTEM_20261130.md)

## Fourier bound and distribution

The chart is the existing `PoleModel = EuclideanSpace ℝ (Fin 4)` with
Lebesgue volume. Write `W(ξ) = (1 + ‖ξ‖²)⁻³`, the square of
mathlib's order-minus-three Bessel multiplier. The Fourier convention
uses the kernel `exp(−2π i ⟪x, ξ⟫)`. Its modulus is one, which bounds
`‖𝓕 f ξ‖` pointwise by the integral of `‖f‖`. The weight is integrable
by `integrable_rpow_neg_one_add_norm_sq` with real exponent parameter
`r = 6 > 4`. Continuity of the Fourier integral and domination prove
integrability of `W ‖𝓕 f‖²` and the estimate with constant `∫ W`
multiplying `(∫ ‖f‖)²`. The constant is given by this dimension-only
integral. [Pinned Fourier source](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Analysis/Fourier/FourierTransform.lean) · [Pinned weight source](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Analysis/SpecialFunctions/JapaneseBracket.lean)

For the actual `TemperedDistribution.MemSobolev (-3) 2` statement,
the witness in Fourier space is the `Lp` class of
`(1 + ‖ξ‖²)⁻³ᐟ² 𝓕 f ξ`. Its squared norm is the integrable function
above. On each complex Schwartz test, distributional multiplication of
the transform is transposed to multiplication of the test by the
Bessel symbol. Fourier Fubini with that transformed Schwartz test and
the original integrable coefficient identifies this pairing with the
pairing against the weighted Fourier function. The application of
`memSobolev_iff_exists_smulLeftCLM_fourier` uses exactly that equality.
[Pinned Sobolev API](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Analysis/Distribution/Sobolev.lean)

The ball theorem uses the indicator of the real coefficient's
complexification on the same open ball, with an arbitrary center and
radius. The global norm of the indicator integrates to the ball integral
of the original real norm. The hypothesis for this entry is only
`IntegrableOn`. Applying it to each component of the actual compact
Hodge chart and obtaining any interior regularity of that field are
subsequent steps. [Lean module, blob `498481200b30b5afeb93a0f44ef3b05f18f54cf3`](../../../../SmoothPoincare/MasterTwo/CompactHodgeFourierEntry.lean)

## Pinned package check

The module imports `Mathlib.Analysis.Distribution.Sobolev` and
`SmoothPoincare.MasterTwo.PoleData`. Lean `4.35.0-rc3` reported commit
`470d5ce1400764999581fd26d5d72b00d990b0f4`. The pinned mathlib and
DifferentialGeometry revisions were `c55e6e786f49471c72fbddbec5415808896aec1e`
and `788efe97894474c032de6dfb1289d515f613d15a`. The toolchain and manifest
matched the input checkout.

- `lake env lean SmoothPoincare/MasterTwo/CompactHodgeFourierEntry.lean` passed without warnings.
- `lake build +SmoothPoincare.MasterTwo.CompactHodgeFourierEntry` passed with 3232 jobs.

The initial API checks resolved Fourier continuity through
`VectorFourier.fourierIntegral_continuous`, used temperate growth for
continuity of the negative Bessel power, and converted the weighted
Fubini pairing with the real bilinear inner-product identities.

## Public type check

A temporary audit file imported the module directly and checked each
exported declaration.

```text
@compactHodgeFourierEntry_estimate : ∀ {f : PoleModel → ℂ},
  MeasureTheory.Integrable f MeasureTheory.volume →
    MeasureTheory.Integrable (fun ξ => (1 + ‖ξ‖ ^ 2) ^ (-3) * ‖FourierTransform.fourier f ξ‖ ^ 2) MeasureTheory.volume ∧
      ∫ (ξ : PoleModel), (1 + ‖ξ‖ ^ 2) ^ (-3) * ‖FourierTransform.fourier f ξ‖ ^ 2 ≤
        (∫ (x : PoleModel), ‖f x‖) ^ 2 * ∫ (ξ : PoleModel), (1 + ‖ξ‖ ^ 2) ^ (-3)
@compactHodgeFourierEntry_memSobolev : ∀ {f : PoleModel → ℂ} (hf : MeasureTheory.Integrable f MeasureTheory.volume),
  TemperedDistribution.MemSobolev (-3) 2 (MeasureTheory.Lp.toTemperedDistribution (MeasureTheory.Integrable.toL1 f hf))
@compactHodgeFourierEntry_onBall : ∀ {f : PoleModel → ℝ} {c : PoleModel} {R : ℝ}
  (hf : MeasureTheory.IntegrableOn f (Metric.ball c R) MeasureTheory.volume),
  let F := (Metric.ball c R).indicator fun x => ↑(f x);
  TemperedDistribution.MemSobolev (-3) 2 (MeasureTheory.Lp.toTemperedDistribution (MeasureTheory.Integrable.toL1 F ⋯)) ∧
    MeasureTheory.Integrable (fun ξ => (1 + ‖ξ‖ ^ 2) ^ (-3) * ‖FourierTransform.fourier F ξ‖ ^ 2) MeasureTheory.volume ∧
      ∫ (ξ : PoleModel), (1 + ‖ξ‖ ^ 2) ^ (-3) * ‖FourierTransform.fourier F ξ‖ ^ 2 ≤
        (∫ (x : PoleModel) in Metric.ball c R, ‖f x‖) ^ 2 * ∫ (ξ : PoleModel), (1 + ‖ξ‖ ^ 2) ^ (-3)
```

## Axiom check

All three `#print axioms` commands returned only
`[propext, Classical.choice, Quot.sound]`.
