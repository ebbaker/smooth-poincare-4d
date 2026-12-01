import DifferentialGeometry.Analysis.Integration.Measure.Parametric.FiniteIntegral
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

/-! # Averaging smooth coordinate forms over a compact parameter

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
-/

open MeasureTheory Set ContinuousAlternatingMap
open scoped ContDiff

noncomputable section

namespace SmoothPoincare.QAF

variable {V P : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  [NormedAddCommGroup P] [NormedSpace ℝ P] [MeasurableSpace P] [BorelSpace P]
  {K : Set P} {n : ℕ}

/-- Bochner average in the norm of continuous alternating forms. The supplied
measure may be a probability measure. -/
def averageModelForm (μ : Measure K) (F : V × P → V [⋀^Fin n]→L[ℝ] ℝ) (x : V) :
    V [⋀^Fin n]→L[ℝ] ℝ :=
  ∫ p : K, F (x, p) ∂μ

/-- The parameter average is smooth on the same spatial domain. -/
theorem contDiffOn_averageModelForm (hK : IsCompact K) (μ : Measure K) [IsFiniteMeasure μ]
    {U : Set V} {Ω : Set (V × P)} (hU : IsOpen U) (hΩ : IsOpen Ω) (hsub : U ×ˢ K ⊆ Ω)
    {F : V × P → V [⋀^Fin n]→L[ℝ] ℝ} (hF : ContDiffOn ℝ ∞ F Ω) :
    ContDiffOn ℝ ∞ (averageModelForm μ F) U :=
  DifferentialGeometry.Integral.Measure.contDiffOn_integral_subtype_of_isCompact
    ⊤ hK μ hU hΩ hsub hF

variable [SecondCountableTopology P]

/-- Exterior differentiation in space commutes with fixed compact-parameter averaging. -/
theorem extDeriv_averageModelForm_eq_integral
    (hK : IsCompact K) (μ : Measure K) [IsFiniteMeasure μ]
    {U : Set V} {Ω : Set (V × P)} (hU : IsOpen U) (hΩ : IsOpen Ω) (hsub : U ×ˢ K ⊆ Ω)
    {F : V × P → V [⋀^Fin n]→L[ℝ] ℝ} (hF : ContDiffOn ℝ ∞ F Ω)
    {x : V} (hx : x ∈ U) :
    extDeriv (averageModelForm μ F) x = ∫ p : K, extDeriv (fun y => F (y, p)) x ∂μ := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let spatial := ContinuousLinearMap.inl ℝ V P
  let D (z : V × P) := (fderiv ℝ F z).comp spatial
  have hD : ContinuousOn D Ω :=
    (hF.continuousOn_fderiv_of_isOpen hΩ (by simp)).clm_comp continuousOn_const
  have hspatial (y : V) (hy : y ∈ U) (p : K) :
      HasFDerivAt (fun z => F (z, p)) (D (y, p)) y := by
    have hz : (y, (p : P)) ∈ Ω := hsub ⟨hy, p.property⟩
    have hdf := ((hF.contDiffAt (hΩ.mem_nhds hz)).differentiableAt
      (by simp : (∞ : WithTop ℕ∞) ≠ 0)).hasFDerivAt
    have hpath : HasFDerivAt (fun z : V => (z, (p : P))) spatial y :=
      (hasFDerivAt_id y).prodMk (hasFDerivAt_const (p : P) y)
    exact hdf.comp y hpath
  have hd : HasFDerivAt (averageModelForm μ F) (∫ p : K, D (x, p) ∂μ) x := by
    apply DifferentialGeometry.Integral.Measure.hasFDerivAt_integral_compactOn μ hU
      (fun y (p : K) => F (y, p)) (fun y (p : K) => D (y, p))
    · exact hF.continuousOn.comp (by fun_prop) (fun p hp => hsub ⟨hp.1, p.2.property⟩)
    · exact hD.comp (by fun_prop) (fun p hp => hsub ⟨hp.1, p.2.property⟩)
    · exact hspatial
    · exact hx
  let : NormedAddCommGroup (V →L[ℝ] V [⋀^Fin n]→L[ℝ] ℝ) :=
    ContinuousLinearMap.toNormedAddCommGroup
  have hDslice : Continuous (fun p : K => D (x, p)) := by
    rw [← continuousOn_univ]
    exact hD.comp
      (continuousOn_const.prodMk continuous_subtype_val.continuousOn)
      (fun p _ => hsub ⟨hx, p.property⟩)
  have hint : Integrable (fun p : K => D (x, p)) μ :=
    integrableOn_univ.mp (hDslice.continuousOn.integrableOn_compact isCompact_univ)
  let L := alternatizeUncurryFinCLM (n := n) ℝ V ℝ
  calc
    extDeriv (averageModelForm μ F) x = L (∫ p : K, D (x, p) ∂μ) :=
      congrArg L hd.fderiv
    _ = ∫ p : K, L (D (x, p)) ∂μ := by
      exact (ContinuousLinearMap.integral_comp_comm
        (𝕜 := ℝ) (E := V →L[ℝ] V [⋀^Fin n]→L[ℝ] ℝ)
        (Fₗ := V [⋀^Fin (n + 1)]→L[ℝ] ℝ) (μ := μ) L hint).symm
    _ = _ := by
      congr 1
      funext p
      exact congrArg L (hspatial x hx p).fderiv.symm

/-- Closed spatial sections have a closed parameter average. -/
theorem extDeriv_averageModelForm_eq_zero
    (hK : IsCompact K) (μ : Measure K) [IsFiniteMeasure μ]
    {U : Set V} {Ω : Set (V × P)} (hU : IsOpen U) (hΩ : IsOpen Ω) (hsub : U ×ˢ K ⊆ Ω)
    {F : V × P → V [⋀^Fin n]→L[ℝ] ℝ} (hF : ContDiffOn ℝ ∞ F Ω)
    (hclosed : ∀ (y : V), y ∈ U → ∀ p : K, extDeriv (fun z => F (z, p)) y = 0)
    {x : V} (hx : x ∈ U) :
    extDeriv (averageModelForm μ F) x = 0 := by
  rw [extDeriv_averageModelForm_eq_integral hK μ hU hΩ hsub hF hx]
  simp only [hclosed x hx, integral_zero]

end SmoothPoincare.QAF
