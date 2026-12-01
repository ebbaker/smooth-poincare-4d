import SmoothPoincare.QAF.ShellEstimate
import DifferentialGeometry.Analysis.Calculus.Derivative.Coordinates.JacobianSign
import DifferentialGeometry.Tensor.Exterior.Model

/-! # The original positive cap pulled back by the inverse diffeomorphism

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
QAF-F10-E03f, for `lem:ball-match`.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry Filter Manifold Set
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.QAF

local notation "OneForm" => PoleModel [⋀^Fin 1]→L[ℝ] ℝ

/-- The coefficient of the pulled-back top form acquires the signed Jacobian. -/
theorem orientedSquare_compContinuousLinearMap (F : PoleTwoForm) (L : PoleModel →L[ℝ] PoleModel) :
    orientedSquare (F.compContinuousLinearMap L) = L.toLinearMap.det * orientedSquare F := by
  let b := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
  let τ := wedgeProduct F F (ContinuousLinearMap.mul ℝ ℝ)
  rw [orientedSquare, ← DifferentialForm.wedge_product_compContinuousLinearMap]
  change τ (L.toLinearMap ∘ b) = L.toLinearMap.det * τ b
  have he : τ (L.toLinearMap ∘ b) = τ b * b.det (L.toLinearMap ∘ b) :=
    DFunLike.congr_fun (τ.toAlternatingMap.eq_smul_basis_det b) (L.toLinearMap ∘ b)
  rw [he, Module.Basis.det_comp, Module.Basis.det_self, mul_one, mul_comm]

/-- The Cartesian cap coefficient pulled back by the inverse time-one map. -/
def collarInverseCap (A : PoleModel → OneForm) (φ : PoleModel → PoleModel) (x : PoleModel) : OneForm :=
  (A (φ x)).compContinuousLinearMap (fderiv ℝ φ x)

private theorem mapsTo_of_eqOn_compl {U K : Set PoleModel} (hKU : K ⊆ U)
    (φ : PoleModel ≃ₘ[ℝ] PoleModel) (hfix : EqOn φ id Kᶜ) : MapsTo φ U U := by
  intro x hx
  by_cases hy : φ x ∈ K
  · exact hKU hy
  · have he : φ (φ x) = φ x := hfix hy
    rw [φ.injective he]
    exact hx

private theorem collarInverseCap_eqOn_compl {K : Set PoleModel} (hK : IsClosed K)
    (A : PoleModel → OneForm) {φ : PoleModel → PoleModel} (hfix : EqOn φ id Kᶜ) :
    EqOn (collarInverseCap A φ) A Kᶜ := by
  intro x hx
  have he : φ =ᶠ[𝓝 x] id := by
    filter_upwards [hK.isOpen_compl.mem_nhds hx] with y hy using hfix hy
  rw [collarInverseCap, hfix hx, he.fderiv_eq, fderiv_id, compContinuousLinearMap_id, id_eq]

/-- A compactly supported inverse diffeomorphism inside the working band
preserves the cap domain and its positive curvature, and leaves the center germ fixed. -/
theorem collarInverseCap_spec {U K : Set PoleModel} (hU : IsOpen U)
    (A : PoleModel → OneForm) (hA : ContDiffOn ℝ ∞ A U)
    (hpos : ∀ x ∈ U, 0 < orientedSquare (extDeriv A x))
    (φ : PoleModel ≃ₘ[ℝ] PoleModel) (hK : IsCompact K) {s d : ℝ}
    (hsub : K ⊆ {x | |‖x‖ - s| < 2*d}) (hband : {x | |‖x‖ - s| < 2*d} ⊆ U)
    (hfix : EqOn φ id Kᶜ) (hds : 2*d < s) :
    MapsTo φ U U ∧ ContDiffOn ℝ ∞ (collarInverseCap A φ) U ∧
      (∀ x ∈ U, extDeriv (collarInverseCap A φ) x =
        (extDeriv A (φ x)).compContinuousLinearMap (fderiv ℝ φ x)) ∧
      (∀ x ∈ U, 0 < orientedSquare (extDeriv (collarInverseCap A φ) x)) ∧
      EqOn (collarInverseCap A φ) A {x | ‖x‖ < s - 2*d} ∧
      (collarInverseCap A φ =ᶠ[𝓝 0] A) := by
  have hmap : MapsTo φ U U := mapsTo_of_eqOn_compl (hsub.trans hband) φ hfix
  have hφ : ContDiff ℝ ∞ (φ : PoleModel → PoleModel) := φ.contMDiff.contDiff
  have hcurv (x : PoleModel) (hx : x ∈ U) : extDeriv (collarInverseCap A φ) x =
      (extDeriv A (φ x)).compContinuousLinearMap (fderiv ℝ φ x) :=
    extDeriv_pullback ((hA.contDiffAt (hU.mem_nhds (hmap hx))).differentiableAt (by simp))
      hφ.contDiffAt (by simp [minSmoothness_of_isRCLikeNormedField])
  have hcenter : EqOn (collarInverseCap A φ) A {x | ‖x‖ < s - 2*d} := by
    intro x hx
    apply collarInverseCap_eqOn_compl hK.isClosed A hfix
    intro hxK
    have h₁ : |‖x‖ - s| < 2*d := hsub hxK
    have h₂ : ‖x‖ < s - 2*d := hx
    linarith [(abs_lt.mp h₁).1]
  refine ⟨hmap, DifferentialForm.contDiffOn_pullback_infty φ A hφ.contDiffOn hA hmap hU,
    hcurv, ?_, hcenter, ?_⟩
  · intro x hx
    rw [hcurv x hx, orientedSquare_compContinuousLinearMap]
    exact mul_pos (φ.det_fderiv_pos_of_eqOn_compl_isCompact hK hfix x) (hpos _ (hmap hx))
  · have hinner : IsOpen {x : PoleModel | ‖x‖ < s - 2*d} :=
      isOpen_lt continuous_norm continuous_const
    have hzero : (0 : PoleModel) ∈ {x : PoleModel | ‖x‖ < s - 2*d} := by
      simp [sub_pos.mpr hds]
    filter_upwards [hinner.mem_nhds hzero] with x hx using hcenter hx

end SmoothPoincare.QAF
