import DifferentialGeometry.Tensor.Exterior.Pullback
import Mathlib.MeasureTheory.Integral.DivergenceTheorem

/-! # Local Stokes formula for the compact period comparison

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 31ec30b9. Selected lead GPT-6.2 Astra/ultra. Actual serving settings unavailable.
-/

open MeasureTheory Set
open scoped ContDiff

namespace SmoothPoincare.MasterTwo

/-- Stokes on an oriented coordinate box, with all lower and upper face signs.
In dimensions two and three this computes the local boundary terms for the
degrees used by the compact period comparison. -/
theorem integral_extDeriv_coordinateBox {n : ℕ}
    (a b : Fin (n + 1) → ℝ) (hab : a ≤ b)
    (α : (Fin (n + 1) → ℝ) → (Fin (n + 1) → ℝ) [⋀^Fin n]→L[ℝ] ℝ)
    (hα : ContDiff ℝ 1 α) :
    let e : Fin (n + 1) → Fin (n + 1) → ℝ := fun i => Pi.single i 1
    (∫ x in Icc a b, extDeriv α x e) = ∑ i : Fin (n + 1),
      ((∫ y in Icc (a ∘ i.succAbove) (b ∘ i.succAbove),
        (-1 : ℝ) ^ i.val * α (i.insertNth (b i) y) (i.removeNth e)) -
       ∫ y in Icc (a ∘ i.succAbove) (b ∘ i.succAbove),
        (-1 : ℝ) ^ i.val * α (i.insertNth (a i) y) (i.removeNth e)) := by
  intro e
  let φ (i : Fin (n + 1)) (x : Fin (n + 1) → ℝ) :=
    (-1 : ℝ) ^ i.val * α x (i.removeNth e)
  have heval (i : Fin (n + 1)) :
      ContDiff ℝ 1 (fun x => α x (i.removeNth e)) :=
    ((ContinuousAlternatingMap.apply ℝ (Fin (n + 1) → ℝ) ℝ (i.removeNth e)).contDiff.comp hα)
  have hφ (i : Fin (n + 1)) : ContDiff ℝ 1 (φ i) := contDiff_const.mul (heval i)
  have hd (x : Fin (n + 1) → ℝ) :
      extDeriv α x e = ∑ i, fderiv ℝ (φ i) x (e i) := by
    rw [extDeriv_apply ((hα.differentiable (by decide)) x)]
    apply Finset.sum_congr rfl
    intro i _
    simp [φ, fderiv_const_mul, (heval i).differentiable (by decide) x, zsmul_eq_mul]
  simp_rw [hd]
  apply integral_divergence_of_hasFDerivAt_off_countable' a b hab φ
    (fun i x => fderiv ℝ (φ i) x) ∅ countable_empty
    (fun i => (hφ i).continuous.continuousOn)
    (fun x _ i => ((hφ i).differentiable (by decide) x).hasFDerivAt)
  apply ContinuousOn.integrableOn_compact isCompact_Icc
  exact (continuous_finsetSum _ fun i _ =>
    (((hφ i).continuous_fderiv (by decide)).clm_apply continuous_const)).continuousOn


open Bundle DifferentialGeometry Manifold
open scoped Manifold Bundle

set_option backward.isDefEq.respectTransparency false

private theorem periodModelTriv {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (k : ℕ) (x y : V) (c : V [⋀^Fin k]→L[ℝ] ℝ) :
    (trivializationAt (V [⋀^Fin k]→L[ℝ] ℝ) (Bundle.continuousAlternatingMap ℝ (Fin k) V
      (TangentSpace 𝓘(ℝ, V)) ℝ (Bundle.Trivial V ℝ)) x ⟨y, c⟩).2 = c := by
  rw [continuousAlternatingMap_trivializationAt_apply, TangentBundle.symmL_model_space]
  ext v
  rfl

/-- Stokes for an actual smooth singular cube in a boundaryless manifold, using the
pinned smooth exterior derivative and the induced orientation of each face. -/
theorem integral_exteriorDerivative_smoothCube {n : ℕ} {V H M : Type*}
    [NormedAddCommGroup V] [NormedSpace ℝ V] [TopologicalSpace H] [TopologicalSpace M]
    [ChartedSpace H M] {I : ModelWithCorners ℝ V H} [IsManifold I ∞ M] [BoundarylessManifold I M]
    (α : DifferentialForm I M n) (σ : (Fin (n + 1) → ℝ) → M) (hσ : ContMDiff 𝓘(ℝ, Fin (n + 1) → ℝ) I ∞ σ)
    (a b : Fin (n + 1) → ℝ) (hab : a ≤ b) :
    let e : Fin (n + 1) → Fin (n + 1) → ℝ := fun i => Pi.single i 1
    let τ := DifferentialForm.pullback σ hσ α
    (∫ x in Icc a b, DifferentialForm.pullback σ hσ α.exteriorDerivative x e) =
      ∑ i : Fin (n + 1),
        ((∫ y in Icc (a ∘ i.succAbove) (b ∘ i.succAbove),
          (-1 : ℝ) ^ i.val * τ (i.insertNth (b i) y) (i.removeNth e)) -
         ∫ y in Icc (a ∘ i.succAbove) (b ∘ i.succAbove),
          (-1 : ℝ) ^ i.val * τ (i.insertNth (a i) y) (i.removeNth e)) := by
  intro e τ
  rw [DifferentialForm.exteriorDerivative_pullback]
  let β : (Fin (n + 1) → ℝ) → (Fin (n + 1) → ℝ) [⋀^Fin n]→L[ℝ] ℝ := fun x => τ x
  have hβ : ContDiff ℝ 1 β := by
    have h := DifferentialForm.localRep_contDiffOn τ (0 : Fin (n + 1) → ℝ)
    simp only [periodModelTriv, extChartAt_model_space_eq_id, PartialEquiv.refl_target,
      contDiffOn_univ] at h
    exact h.of_le (by simp)
  have hd (x : Fin (n + 1) → ℝ) :
      (τ.exteriorDerivative x : (Fin (n + 1) → ℝ) [⋀^Fin (n+1)]→L[ℝ] ℝ) = extDeriv β x := by
    have h := DifferentialForm.exteriorDerivative_localRepresentation τ
      (show x ∈ (extChartAt 𝓘(ℝ, _) x).source by simp) BoundarylessManifold.isInteriorPoint
    simp only [periodModelTriv, extChartAt_model_space_eq_id, PartialEquiv.refl_coe, id_eq] at h
    have hrep : (fun y => (τ ((extChartAt 𝓘(ℝ, Fin (n + 1) → ℝ) x).symm y) :
        (Fin (n+1) → ℝ) [⋀^Fin n]→L[ℝ] ℝ)) = β := by
      funext y
      rfl
    rw [hrep] at h
    exact h
  change (∫ x in Icc a b, τ.exteriorDerivative x e) = _
  simp_rw [hd]
  exact integral_extDeriv_coordinateBox a b hab β hβ

end SmoothPoincare.MasterTwo
