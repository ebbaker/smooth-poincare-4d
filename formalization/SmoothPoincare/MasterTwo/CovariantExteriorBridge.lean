import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.LinearAlgebra.ExteriorPower.Basis
import Mathlib.Topology.Algebra.Module.Alternating.Basic

/-! # Covariant exterior powers and continuous alternating forms -/

open scoped BigOperators

namespace SmoothPoincare.MasterTwo

variable {E F : Type*}
  [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]

private theorem continuous_alternating_of_finiteDimensional {n : ℕ}
    (f : E [⋀^Fin n]→ₗ[ℝ] ℝ) : Continuous f := by
  classical
  let b := Module.finBasis ℝ E
  have hEval (v : Fin n → E) :
      f v = ∑ j : Fin n → Fin (Module.finrank ℝ E),
        (∏ i, b.coord (j i) (v i)) • f (fun i => b (j i)) := by
    have hExpand : v = fun i => ∑ j, b.coord j (v i) • b j := by
      funext i
      exact (b.sum_repr (v i)).symm
    calc
      f v = f (fun i => ∑ j, b.coord j (v i) • b j) := congrArg f hExpand
      _ = _ := by
        change f.toMultilinearMap _ = _
        rw [MultilinearMap.map_sum]
        simp only [MultilinearMap.map_smul_univ]
        rfl
  change Continuous (fun v => f v)
  rw [funext hEval]
  exact continuous_finsetSum _ fun j _ =>
    (continuous_finsetProd _ fun i _ =>
      (b.coord (j i)).continuous_of_finiteDimensional.comp (continuous_apply i)).smul
        continuous_const

private noncomputable def continuousAlternatingEquiv (n : ℕ) :
    (E [⋀^Fin n]→ₗ[ℝ] ℝ) ≃ₗ[ℝ] (E [⋀^Fin n]→L[ℝ] ℝ) where
  toFun f := { f with cont := continuous_alternating_of_finiteDimensional f }
  invFun f := f.toAlternatingMap
  left_inv _ := AlternatingMap.ext fun _ => rfl
  right_inv _ := ContinuousAlternatingMap.ext fun _ => rfl
  map_add' _ _ := ContinuousAlternatingMap.ext fun _ => rfl
  map_smul' _ _ := ContinuousAlternatingMap.ext fun _ => rfl

/-- The canonical covariant exterior pairing, viewed as a continuous alternating form
on a finite-dimensional real normed space. -/
noncomputable def covariantExteriorBridge (E : Type*)
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] (n : ℕ) :
    (⋀[ℝ]^n (Module.Dual ℝ E)) ≃ₗ[ℝ] (E [⋀^Fin n]→L[ℝ] ℝ) :=
  (LinearEquiv.ofBijective (exteriorPower.pairingDual ℝ E n)
    (exteriorPower.bijective_pairingDual ℝ E n)).trans
    (exteriorPower.alternatingMapLinearEquiv.symm.trans (continuousAlternatingEquiv n))

/-- Evaluation of the bridge is the canonical pairing with the decomposable tangent tensor. -/
theorem covariantExteriorBridge_apply {n : ℕ} (η : ⋀[ℝ]^n (Module.Dual ℝ E))
    (v : Fin n → E) :
    covariantExteriorBridge E n η v =
      exteriorPower.pairingDual ℝ E n η (exteriorPower.ιMulti ℝ n v) := by
  change exteriorPower.alternatingMapLinearEquiv.symm
    (exteriorPower.pairingDual ℝ E n η) v = _
  rw [exteriorPower.alternatingMapLinearEquiv_symm_apply]
  rfl

/-- A decomposable covariant tensor evaluates as the determinant of the matrix
with entries `f j (v i)`. -/
theorem covariantExteriorBridge_apply_ιMulti {n : ℕ}
    (f : Fin n → Module.Dual ℝ E) (v : Fin n → E) :
    covariantExteriorBridge E n (exteriorPower.ιMulti ℝ n f) v =
      Matrix.det (Matrix.of fun i j => f j (v i)) := by
  rw [covariantExteriorBridge_apply, exteriorPower.pairingDual_ιMulti_ιMulti]

/-- Exterior covariant pullback agrees with precomposition of alternating forms. -/
theorem covariantExteriorBridge_pullback {n : ℕ} (A : E →L[ℝ] F)
    (η : ⋀[ℝ]^n (Module.Dual ℝ F)) :
    covariantExteriorBridge E n (exteriorPower.map n A.toLinearMap.dualMap η) =
      (covariantExteriorBridge F n η).compContinuousLinearMap A := by
  have hMap :
      (covariantExteriorBridge E n).toLinearMap.comp (exteriorPower.map n A.toLinearMap.dualMap) =
        (ContinuousAlternatingMap.compContinuousLinearMapₗ A).comp
          (covariantExteriorBridge F n).toLinearMap := by
    apply exteriorPower.linearMap_ext
    ext f v
    change covariantExteriorBridge E n (exteriorPower.map n A.toLinearMap.dualMap
      (exteriorPower.ιMulti ℝ n f)) v =
        (covariantExteriorBridge F n (exteriorPower.ιMulti ℝ n f)).compContinuousLinearMap A v
    rw [exteriorPower.map_apply_ιMulti, ContinuousAlternatingMap.compContinuousLinearMap_apply,
      covariantExteriorBridge_apply_ιMulti, covariantExteriorBridge_apply_ιMulti]
    rfl
  exact DFunLike.congr_fun hMap η

end SmoothPoincare.MasterTwo
