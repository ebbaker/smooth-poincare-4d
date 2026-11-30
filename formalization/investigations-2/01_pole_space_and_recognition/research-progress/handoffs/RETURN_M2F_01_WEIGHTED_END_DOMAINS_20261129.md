# E return · Weighted end measures and target domain

Prepared for Edward B. Baker III on 29 November 2026 (America/New_York)
with OpenAI Codex assistance. Serving model and effort are unavailable
to the packet worker. Input baseline `fa369bf7490a7ba00ac8cf7dbd36f5c47cc7d561`
and the weighted conventions in [E01 §2](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility).
This packet supplies the analytic degree-zero convention for the A1 operator.

## Definitions and weight shifts

[WeightedEndDomains.lean](../../../../SmoothPoincare/MasterTwo/WeightedEndDomains.lean)
takes an arbitrary measurable space `X`, physical measure `μ : Measure X`,
radius function `r : X → ℝ`, and real cutoff `R`. The shift and pairing
theorems assume `Measurable r` and `0 ≤ R`. Positivity on the restricted
measure follows from the strict exterior cut.

| Declaration | Type or defining relation |
| --- | --- |
| `physicalEndMeasure μ r R` | `Measure X`, `μ.restrict (r ⁻¹' Ioi R)` |
| `cylindricalEndDensity r x` | `ENNReal`, `ENNReal.ofReal (r x ^ (-4 : ℝ))` |
| `cylindricalEndMeasure μ r R` | `Measure X`, the physical restriction with that density |
| `weightedEndCoefficient r δ u x` | `E`, `r x ^ (-δ) • u x`, for a real normed space `E` |
| `WeightedEndL2 μ r R δ u` | `Prop`, `MemLp (weightedEndCoefficient r δ u) 2 (cylindricalEndMeasure μ r R)` |
| `weightedEndL2_radius_smul_iff hr hR δ u` | `WeightedEndL2 μ r R δ (fun x => r x • u x) ↔ WeightedEndL2 μ r R (δ - 1) u` |
| `endAdjointWeight δ` | `ℝ`, `-3 - δ` |
| `endAdjointWeight_involutive` | `Function.Involutive endAdjointWeight` |
| `endAdjointWeight_eq_self_iff δ` | `endAdjointWeight δ = δ ↔ δ = -3 / 2` |
| `endAdjointWeight_mem_Ioo_iff δ` | `endAdjointWeight δ ∈ Ioo (-3) 0 ↔ δ ∈ Ioo (-3) 0` |
| `endTargetWeight_mem_Ioo_iff δ` | `δ - 1 ∈ Ioo (-4) (-1) ↔ δ ∈ Ioo (-3) 0` |
| `endAdjointWeight_density_product hr δ` | For `0 < r`, `r^(-4) * (r^(-(δ - 1)) * r^(-endAdjointWeight δ)) = 1` |

## Pairing and radial mode

For a fixed real inner-product coefficient space `V` and
`u v : X → V`, the following signatures use the two restricted measures
above. In the table, `a = weightedEndCoefficient r (δ - 1) u`,
`b = weightedEndCoefficient r (endAdjointWeight δ) v`,
`ν = cylindricalEndMeasure μ r R), and
`μR = physicalEndMeasure μ r R`.

| Declaration | Conclusion |
| --- | --- |
| `weightedEnd_integrable_physical_inner hr hR hu hv` | `Integrable (fun x => inner ℝ (u x) (v x)) μR`, where `hu` and `hv` are membership at `δ - 1` and `endAdjointWeight δ`, respectively |
| `weightedEnd_physical_inner_eq hr hR δ u v` | `(∫ x, inner ℝ (u x) (v x) ∂μR) = ∫ x, inner ℝ (a x) (b x) ∂ν` |
| `weightedEnd_abs_physical_inner_le hr hR hu hv` | `(∫ x, |inner ℝ (u x) (v x)| ∂μR) ≤ (∫ x, ‖a x‖ ^ (2 : ℝ) ∂ν) ^ (1 / (2 : ℝ)) * (∫ x, ‖b x‖ ^ (2 : ℝ) ∂ν) ^ (1 / (2 : ℝ))` |
| `cylindricalHomogeneous_memLp_iff q δ T` | `MemLp (fun z : ℝ => Complex.exp ((q - (δ : ℂ)) * (z : ℂ))) 2 (volume.restrict (Ioi T)) ↔ q.re < δ` |

The pairing proof uses Cauchy–Schwarz in the coefficient space, Hölder
for the cylindrical measure, and the exact density cancellation.
The half-line test changes variables by the exponential map and uses
the pinned power-integrability criterion. It concerns the scalar radial
factor and leaves the angular eigenfunction and symbol arguments to
their own packets.

The pairing is on weighted L² data. A distributional adjoint annihilator
would be taken in this L² class. The strong (W^{1,2}) operator domain,
local regularity of an annihilator, and the Fredholm and inverse claims
on the actual puncture remain separate.

## Checks

`lake build +SmoothPoincare.MasterTwo.WeightedEndDomains` passed
with 3,040 jobs under Lean `4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. An isolated import
`#check`ed all 16 public declarations and found only `propext`,
`Classical.choice` and `Quot.sound` in each axiom audit.
