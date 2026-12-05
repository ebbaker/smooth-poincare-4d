import Mathlib.Analysis.Distribution.AEEqOfIntegralContDiff
import Mathlib.MeasureTheory.Measure.OpenPos

/-! # From smooth mean-zero tests to the pointwise conformal trace

Prepared for Edward B. Baker III with OpenAI Codex, 4 December 2026,
using the bounded `gpt-6.2-sol` / ultra configuration at `1c7c4dc8b301`.

This is the continuous-density step in `eq:conf-diff` of
`inertial_twistor_energy.tex` (SHA-256 prefix `8cddb6a89115`). It also applies
at the spatial `C¹` limit in Theorem `thm:windows`, where the densities
remain continuous.
-/

open MeasureTheory
open scoped ContDiff Manifold

namespace SmoothPoincare.Master3.RealTime

/-- A continuous density orthogonal to all mean-centered smooth tests on a
compact manifold with a finite full-support measure equals its mean everywhere. -/
theorem eq_mean_of_smooth_meanZero_tests
    {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
    [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
    [CompactSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M]
    (μ : Measure M) [IsFiniteMeasure μ] [μ.IsOpenPosMeasure]
    (q : M → ℝ) (hq : Continuous q)
    (htest : ∀ f : M → ℝ, ContMDiff I 𝓘(ℝ, ℝ) ∞ f →
      (∫ x, (f x - (∫ y, f y ∂μ) / μ.real Set.univ) * q x ∂μ) = 0) :
    ∀ x, q x = (∫ y, q y ∂μ) / μ.real Set.univ := by
  let mean := (∫ y, q y ∂μ) / μ.real Set.univ
  have hcentered : Continuous (fun x => q x - mean) :=
    hq.sub continuous_const
  have hintegrable {g : M → ℝ} (hg : Continuous g) : Integrable g μ :=
    hg.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace g)
  have hae : (fun x => q x - mean) =ᵐ[μ] (fun _ => 0) := by
    apply ae_eq_zero_of_integral_contMDiff_smul_eq_zero I (hintegrable hcentered).locallyIntegrable
    intro f hf _
    have hprod : Integrable (fun x => f x * q x) μ :=
      hintegrable (hf.continuous.mul hq)
    have hleft : Integrable (fun x => ((∫ y, f y ∂μ) / μ.real Set.univ) * q x) μ :=
      hintegrable (continuous_const.mul hq)
    have hright : Integrable (fun x => f x * mean) μ :=
      hintegrable (hf.continuous.mul continuous_const)
    have h := htest f hf
    simp only [sub_mul] at h
    rw [integral_sub hprod hleft, integral_const_mul, div_mul_eq_mul_div₀] at h
    simp only [smul_eq_mul, mul_sub]
    rw [integral_sub hprod hright, integral_mul_const]
    simpa only [mean, mul_div_assoc] using h
  have hpointwise := μ.eq_of_ae_eq hae hcentered continuous_const
  intro x
  exact sub_eq_zero.mp (congrFun hpointwise x)

end SmoothPoincare.Master3.RealTime
