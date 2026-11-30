import DifferentialGeometry.External.DeGiorgi.SobolevSpace
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Dual
import Mathlib.Analysis.Normed.Module.HahnBanach
import Mathlib.LinearAlgebra.Isomorphisms
import Mathlib.MeasureTheory.Function.L2Space

/-! # Weak derivatives from bounded scalar tests

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 01ac1ed919b0. Actual serving metadata are unavailable.
-/

noncomputable section

open MeasureTheory Set TopologicalSpace
open scoped ENNReal ContDiff Distributions InnerProductSpace RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

variable {d : ℕ}

local notation "E" => EuclideanSpace ℝ (Fin d)

private theorem scalarTestMemLp (Ω : Opens E) (ψ : 𝓓(Ω, ℝ)) :
    MemLp ψ 2 (volume.restrict (Ω : Set E)) :=
  ψ.continuous.memLp_of_hasCompactSupport ψ.hasCompactSupport

private def scalarTestToLp (Ω : Opens E) : 𝓓(Ω, ℝ) →ₗ[ℝ] Lp ℝ 2
    (volume.restrict (Ω : Set E)) where
  toFun ψ := (scalarTestMemLp Ω ψ).toLp ψ
  map_add' ψ η := (scalarTestMemLp Ω ψ).toLp_add (scalarTestMemLp Ω η)
  map_smul' c ψ := MemLp.toLp_const_smul c (scalarTestMemLp Ω ψ)

private theorem realLp_inner_eq_integral_of_ae {μ : Measure E}
    (a b : Lp ℝ 2 μ) {f g : E → ℝ} (ha : (a : E → ℝ) =ᵐ[μ] f)
    (hb : (b : E → ℝ) =ᵐ[μ] g) :
    ⟪a, b⟫_ℝ = ∫ x, f x * g x ∂μ := by
  rw [L2.inner_def]
  refine integral_congr_ae ?_
  filter_upwards [ha, hb] with x hx hy
  rw [show ⟪a x, b x⟫_ℝ = b x * a x from RCLike.inner_apply (𝕜 := ℝ) (a x) (b x),
    hx, hy, mul_comm]

/-- A locally defined scalar in `L²` belongs to `W¹,²` if its distributional
partial derivatives are bounded on smooth compact tests in their `L²` norm.
Hahn–Banach extends the functional on the image of the tests, and its Riesz
representative is a weak derivative of the same scalar. -/
theorem memW1p_two_of_testPartial_bound [NeZero d] {Ω : Set E} (hΩ : IsOpen Ω)
    {u : E → ℝ} (hu : MemLp u 2 (volume.restrict Ω))
    (hbound : ∀ i : Fin d, ∃ C : ℝ, 0 ≤ C ∧ ∀ ψ : E → ℝ, ContDiff ℝ ∞ ψ →
      HasCompactSupport ψ → tsupport ψ ⊆ Ω →
      |∫ x in Ω, u x * (fderiv ℝ ψ x) (EuclideanSpace.single i 1)| ≤
        C * (eLpNorm ψ 2 (volume.restrict Ω)).toReal) : DeGiorgi.MemW1p 2 u Ω := by
  classical
  refine ⟨hu, fun i => ?_⟩
  obtain ⟨C, _, hbounded⟩ := hbound i
  let O : Opens E := ⟨Ω, hΩ⟩
  let T := 𝓓(O, ℝ)
  let L := Lp ℝ 2 (volume.restrict Ω)
  let J : T →ₗ[ℝ] L := scalarTestToLp O
  let D : T →L[ℝ] T := TestFunction.lineDerivCLM ℝ (EuclideanSpace.single i 1)
  let F : T →ₗ[ℝ] ℝ := -((InnerProductSpace.toDual ℝ L (hu.toLp u)).toLinearMap.comp
    (J.comp D.toLinearMap))
  have hJ (ψ : T) : (J ψ : E → ℝ) =ᵐ[volume.restrict Ω] (ψ : E → ℝ) :=
    (scalarTestMemLp O ψ).coeFn_toLp
  have hF (ψ : T) :
      F ψ = -∫ x in Ω, u x * (fderiv ℝ ψ x) (EuclideanSpace.single i 1) := by
    change -(InnerProductSpace.toDual ℝ L (hu.toLp u)) (J (D ψ)) = _
    rw [InnerProductSpace.toDual_apply_apply]
    rw [realLp_inner_eq_integral_of_ae _ _ hu.coeFn_toLp (hJ (D ψ))]
    congr 1
  have hnorm (ψ : T) : |F ψ| ≤ C * ‖J ψ‖ := by
    rw [hF, abs_neg]
    change _ ≤ C * ‖(scalarTestMemLp O ψ).toLp ψ‖
    rw [Lp.norm_toLp]
    exact hbounded ψ ψ.contDiff ψ.hasCompactSupport ψ.tsupport_subset
  have hker : LinearMap.ker J ≤ LinearMap.ker F := by
    intro ψ hψ
    rw [LinearMap.mem_ker] at hψ ⊢
    have h := hnorm ψ
    rwa [hψ, norm_zero, mul_zero, abs_nonpos_iff] at h
  let F₀ : LinearMap.range J →ₗ[ℝ] ℝ :=
    ((LinearMap.ker J).liftQ F hker).comp J.quotKerEquivRange.symm.toLinearMap
  have hF₀ (ψ : T) : F₀ (J.rangeRestrict ψ) = F ψ := by
    change (LinearMap.ker J).liftQ F hker (J.quotKerEquivRange.symm ⟨J ψ, _⟩) = _
    rw [J.quotKerEquivRange_symm_apply_image]
    rfl
  let F₁ : LinearMap.range J →L[ℝ] ℝ := F₀.mkContinuous C (by
    rintro ⟨_, ψ, rfl⟩
    change ‖F₀ (J.rangeRestrict ψ)‖ ≤ C * ‖J ψ‖
    rw [hF₀, Real.norm_eq_abs]
    exact hnorm ψ)
  obtain ⟨G, hG, _⟩ := exists_extension_norm_eq (LinearMap.range J) F₁
  let g : L := (InnerProductSpace.toDual ℝ L).symm G
  refine ⟨g, Lp.memLp g, fun ψ hsmooth hcompact hsupport => ?_⟩
  let test : T := ⟨ψ, hsmooth, hcompact, hsupport⟩
  have htest : G (J test) = F test := (hG (J.rangeRestrict test)).trans (hF₀ test)
  have hpair : G (J test) = ∫ x in Ω, g x * ψ x := by
    rw [← InnerProductSpace.toDual_symm_apply (𝕜 := ℝ)]
    exact realLp_inner_eq_integral_of_ae _ _ (Filter.EventuallyEq.rfl) (hJ test)
  rw [hpair, hF, show (test : E → ℝ) = ψ from rfl] at htest
  simpa only [neg_neg] using congrArg Neg.neg htest.symm

end SmoothPoincare.MasterTwo
