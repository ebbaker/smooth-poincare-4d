import SmoothPoincare.QAF.SpinRotation
import Mathlib.Analysis.Normed.Module.Alternating.Basic
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

/-! # Endpoint averaging on the quaternion sphere

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
QAF-F10-E01. Two half-turns of the actual stabilizer force every coefficient
of the Haar average to vanish.
-/

noncomputable section

open MeasureTheory ContinuousAlternatingMap
open scoped Quaternion SmoothPoincare.QAF.RoundRotation

namespace SmoothPoincare.QAF.RoundRotation

/-- Real alternating two-forms on the quaternion vector space. -/
abbrev QuaternionTwoForm := ℍ [⋀^Fin 2]→L[ℝ] ℝ

private theorem integral_pair_translate (g h : UnitQuat) (f : UnitQuat × UnitQuat → ℝ) :
    (∫ p, f (p.1 * g, h * p.2) ∂pairHaar) = ∫ p, f p ∂pairHaar := by
  let e := (MeasurableEquiv.mulRight g).prodCongr (MeasurableEquiv.mulLeft h)
  let _ : Measure.IsMulLeftInvariant unitHaar := by
    unfold unitHaar
    infer_instance
  have he : MeasurePreserving e pairHaar pairHaar :=
    (measurePreserving_mul_right unitHaar.inv g).prod (measurePreserving_mul_left unitHaar h)
  exact he.integral_comp' f

private theorem endpointAverage_stabilizer (B : ℍ → QuaternionTwoForm)
    (A : QuaternionTwoForm) {x : ℍ}
    (hA : ∀ v : Fin 2 → ℍ, A v = ∫ p : UnitQuat × UnitQuat,
      B (p.1.val * x * p.2.val) (fun i => p.1.val * v i * p.2.val) ∂pairHaar)
    (g h : UnitQuat) (hfix : g.val * x * h.val = x) (v : Fin 2 → ℍ) :
    A (fun i => g.val * v i * h.val) = A v := by
  let f (p : UnitQuat × UnitQuat) :=
    B (p.1.val * x * p.2.val) (fun i => p.1.val * v i * p.2.val)
  rw [hA, hA]
  calc
    _ = ∫ p, f (p.1 * g, h * p.2) ∂pairHaar := by
      apply integral_congr_ae
      apply Filter.Eventually.of_forall
      intro p
      have hbase : p.1.val * g.val * x * (h.val * p.2.val) = p.1.val * x * p.2.val := by
        calc
          _ = p.1.val * (g.val * x * h.val) * p.2.val := by simp only [mul_assoc]
          _ = _ := by rw [hfix]
      change B (p.1.val * x * p.2.val) (fun i => p.1.val * (g.val * v i * h.val) * p.2.val) =
        B (p.1.val * g.val * x * (h.val * p.2.val))
          (fun i => p.1.val * g.val * v i * (h.val * p.2.val))
      rw [hbase]
      simp only [mul_assoc]
    _ = ∫ p, f p ∂pairHaar := integral_pair_translate g h f

private def quaternionBasis : Module.Basis (Fin 4) ℝ ℍ :=
  QuaternionAlgebra.basisOneIJK (-1) 0 (-1)

private def quaternionAxes : Fin 4 → ℍ :=
  ![⟨1, 0, 0, 0⟩, ⟨0, 1, 0, 0⟩, ⟨0, 0, 1, 0⟩, ⟨0, 0, 0, 1⟩]

private theorem quaternionBasis_apply (i : Fin 4) : quaternionBasis i = quaternionAxes i := by
  apply quaternionBasis.repr.injective
  rw [Module.Basis.repr_self]
  ext j
  change Finsupp.single i (1 : ℝ) j =
    (QuaternionAlgebra.basisOneIJK (-1 : ℝ) 0 (-1)).repr (quaternionAxes i) j
  rw [congrFun (QuaternionAlgebra.coe_basisOneIJK_repr
    (-1 : ℝ) 0 (-1) (quaternionAxes i)) j]
  fin_cases i <;> fin_cases j <;> norm_num [quaternionAxes, Finsupp.single_apply]

private def leftMultiplicationEquiv (x : ℍ) (hx : x ≠ 0) : ℍ ≃ₗ[ℝ] ℍ where
  toLinearMap := (ContinuousLinearMap.mul ℝ ℍ x).toLinearMap
  invFun := fun y => x⁻¹ * y
  left_inv := by
    intro y
    change x⁻¹ * (x * y) = y
    rw [← mul_assoc, inv_mul_cancel₀ hx, one_mul]
  right_inv := by
    intro y
    change x * (x⁻¹ * y) = y
    rw [← mul_assoc, mul_inv_cancel₀ hx, one_mul]

private def translatedBasis (x : ℍ) (hx : x ≠ 0) : Module.Basis (Fin 4) ℝ ℍ :=
  quaternionBasis.map (leftMultiplicationEquiv x hx)

private theorem translatedBasis_apply (x : ℍ) (hx : x ≠ 0) (i : Fin 4) :
    translatedBasis x hx i = x * quaternionAxes i := by
  rw [translatedBasis, Module.Basis.map_apply, quaternionBasis_apply]
  rfl

private def halfTurn (first : Bool) : UnitQuat :=
  ⟨if first then ⟨0, 1, 0, 0⟩ else ⟨0, 0, 1, 0⟩, by
    apply mem_sphere_zero_iff_norm.mpr
    rw [norm_eq_sqrt_real_inner, Quaternion.inner_self, Quaternion.normSq_def']
    cases first <;> norm_num⟩

private def halfTurnSign (first : Bool) : Fin 4 → ℝ :=
  if first then ![1, 1, -1, -1] else ![1, -1, 1, -1]

private theorem halfTurn_axis (first : Bool) (i : Fin 4) :
    (halfTurn first).val⁻¹ * quaternionAxes i * (halfTurn first).val =
      halfTurnSign first i • quaternionAxes i := by
  cases first <;> fin_cases i <;> ext <;>
    norm_num [halfTurn, quaternionAxes, halfTurnSign, Quaternion.inv_def, Quaternion.normSq_def',
      Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul]

private theorem exists_halfTurnSign {i j : Fin 4} (h : i ≠ j) :
    ∃ first, halfTurnSign first i * halfTurnSign first j = -1 := by
  refine ⟨decide ((i.val < 2) ≠ (j.val < 2)), ?_⟩
  fin_cases i <;> fin_cases j <;>
    first
    | exact (h rfl).elim
    | norm_num [halfTurnSign]

private def stabilizerLeft (x : ℍ) (hx : x ≠ 0) (h : UnitQuat) : UnitQuat :=
  ⟨x * h.val⁻¹ * x⁻¹, by
    apply mem_sphere_zero_iff_norm.mpr
    rw [norm_mul, norm_mul, norm_inv, norm_inv, mem_sphere_zero_iff_norm.mp h.property,
      inv_one, mul_one, mul_inv_cancel₀ (norm_ne_zero_iff.mpr hx)]⟩

private theorem stabilizerLeft_mul (x : ℍ) (hx : x ≠ 0) (h : UnitQuat) :
    (stabilizerLeft x hx h).val * x = x * h.val⁻¹ := by
  change x * h.val⁻¹ * x⁻¹ * x = _
  rw [mul_assoc (x * h.val⁻¹), inv_mul_cancel₀ hx, mul_one]

private theorem stabilizer_fix (x : ℍ) (hx : x ≠ 0) (h : UnitQuat) :
    (stabilizerLeft x hx h).val * x * h.val = x := by
  have hn : h.val ≠ 0 := norm_ne_zero_iff.mp
    ((mem_sphere_zero_iff_norm.mp h.property).trans_ne one_ne_zero)
  rw [stabilizerLeft_mul, mul_assoc, inv_mul_cancel₀ hn, mul_one]

private theorem stabilizer_axis (x : ℍ) (hx : x ≠ 0) (first : Bool) (i : Fin 4) :
    (stabilizerLeft x hx (halfTurn first)).val * translatedBasis x hx i * (halfTurn first).val =
      halfTurnSign first i • translatedBasis x hx i := by
  rw [translatedBasis_apply, ← mul_assoc _ x, stabilizerLeft_mul]
  calc
    _ = x * ((halfTurn first).val⁻¹ * quaternionAxes i * (halfTurn first).val) := by
      simp only [mul_assoc]
    _ = _ := by rw [halfTurn_axis, mul_smul_comm]

/-- The actual product Haar endpoint average vanishes, whenever the supplied
alternating map is given by scalar integration in each tuple. The stabilizer
argument works at every nonzero base point. -/
theorem endpointAverage_eq_zero_of_evaluation (B : ℍ → QuaternionTwoForm)
    (A : QuaternionTwoForm) {x : ℍ} (hx : x ≠ 0)
    (hA : ∀ v : Fin 2 → ℍ, A v = ∫ p : UnitQuat × UnitQuat,
      B (p.1.val * x * p.2.val) (fun i => p.1.val * v i * p.2.val) ∂pairHaar) :
    A = 0 := by
  apply ContinuousAlternatingMap.toAlternatingMap_injective
  apply AlternatingMap.coe_multilinearMap_injective
  refine Module.Basis.ext_multilinear (fun _ => translatedBasis x hx) ?_
  intro indices
  let v : Fin 2 → ℍ := fun i => translatedBasis x hx (indices i)
  change A v = 0
  by_cases hidx : indices 0 = indices 1
  · exact A.map_eq_zero_of_eq v (congrArg (translatedBasis x hx) hidx) (by decide)
  obtain ⟨first, hsign⟩ := exists_halfTurnSign hidx
  let h := halfTurn first
  let g := stabilizerLeft x hx h
  have hinv := endpointAverage_stabilizer B A hA g h (stabilizer_fix x hx h) v
  have hv : (fun i => g.val * v i * h.val) = fun i => halfTurnSign first (indices i) • v i :=
    funext (fun i => stabilizer_axis x hx first (indices i))
  rw [hv, A.map_smul_univ, Fin.prod_univ_two, hsign, neg_one_smul] at hinv
  linarith

/-- The Cartesian linear map for the endpoint action of the two unit factors. -/
def endpointLinear (p : UnitQuat × UnitQuat) : ℍ →L[ℝ] ℍ :=
  ((ContinuousLinearMap.mul ℝ ℍ).flip p.2.val).comp (ContinuousLinearMap.mul ℝ ℍ p.1.val)

@[simp] theorem endpointLinear_apply (p : UnitQuat × UnitQuat) (v : ℍ) :
    endpointLinear p v = p.1.val * v * p.2.val := rfl

private theorem continuous_endpointLinear : Continuous endpointLinear :=
  ((ContinuousLinearMap.mul ℝ ℍ).flip.continuous.comp
      (continuous_subtype_val.comp continuous_snd)).clm_comp
    ((ContinuousLinearMap.mul ℝ ℍ).continuous.comp
      (continuous_subtype_val.comp continuous_fst))

/-- The genuine alternating-map pullback in Cartesian coordinates. -/
def endpointPullback (B : ℍ → QuaternionTwoForm) (x : ℍ) (p : UnitQuat × UnitQuat) :
    QuaternionTwoForm :=
  (B (p.1.val * x * p.2.val)).compContinuousLinearMap (endpointLinear p)

section Bochner

set_option backward.isDefEq.respectTransparency false

local instance : TopologicalSpace QuaternionTwoForm :=
  (inferInstance : PseudoMetricSpace QuaternionTwoForm).toUniformSpace.toTopologicalSpace

local instance : ContinuousENorm QuaternionTwoForm :=
  @SeminormedAddGroup.toContinuousENorm QuaternionTwoForm inferInstance

private def evaluateTwoForm (v : Fin 2 → ℍ) : QuaternionTwoForm →L[ℝ] ℝ := by
  let L : QuaternionTwoForm →ₗ[ℝ] ℝ :=
    { toFun := fun A => A v
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  refine LinearMap.mkContinuous (𝕜 := ℝ) (𝕜₂ := ℝ) (E := QuaternionTwoForm) (F := ℝ)
    L (∏ i, ‖v i‖) ?_
  intro A
  change ‖A v‖ ≤ (∏ i, ‖v i‖) * ‖A‖
  rw [mul_comm]
  exact A.le_opNorm v

/-- An integrable endpoint pullback has zero Bochner average. -/
theorem endpointAverage_eq_zero_of_integrable (B : ℍ → QuaternionTwoForm) {x : ℍ} (hx : x ≠ 0)
    (hint : Integrable (endpointPullback B x) pairHaar) :
    (∫ p, endpointPullback B x p ∂pairHaar) = 0 := by
  refine endpointAverage_eq_zero_of_evaluation B _ hx ?_
  intro v
  have h := (ContinuousLinearMap.integral_comp_comm (𝕜 := ℝ) (E := QuaternionTwoForm)
    (evaluateTwoForm v) hint).symm
  change (∫ p, endpointPullback B x p ∂pairHaar) v =
    ∫ p, endpointPullback B x p v ∂pairHaar at h
  exact h

/-- The Bochner average on the actual product Haar probability has the same
vanishing. Continuity is required only along the orbit of the single point. -/
theorem endpointAverage_eq_zero (B : ℍ → QuaternionTwoForm) {x : ℍ} (hx : x ≠ 0)
    (hB : Continuous (fun p : UnitQuat × UnitQuat => B (p.1.val * x * p.2.val))) :
    (∫ p, endpointPullback B x p ∂pairHaar) = 0 := by
  have hCLM : Continuous
      (fun p => (compContinuousLinearMapCLM (endpointLinear p) :
        QuaternionTwoForm →L[ℝ] QuaternionTwoForm)) :=
    continuous_compContinuousLinearMapCLM.comp continuous_endpointLinear
  have hcont : Continuous (endpointPullback B x) :=
    Continuous.clm_apply (𝕜 := ℝ) (E := QuaternionTwoForm) (F := QuaternionTwoForm) hCLM hB
  have hint : Integrable (endpointPullback B x) pairHaar :=
    Continuous.integrable_of_hasCompactSupport (E := QuaternionTwoForm) (μ := pairHaar)
      hcont (HasCompactSupport.of_compactSpace _)
  exact endpointAverage_eq_zero_of_integrable B hx hint

end Bochner

end SmoothPoincare.QAF.RoundRotation
