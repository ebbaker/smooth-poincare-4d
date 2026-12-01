import SmoothPoincare.MasterTwo.FrozenCylinderKernel
import Mathlib.Analysis.Calculus.LineDeriv.IntegrationByParts

/-! # The regularized left convolution law on compact Cartesian tests

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input 726be8d23549b549f8fafc3fc5456986183eab08, M2F-01 E03. Bounded execution
configured as GPT-6.2 Sol/ultra. Independent serving telemetry unavailable.
-/

noncomputable section
open Matrix MeasureTheory
open scoped ContDiff Matrix.Norms.Elementwise

namespace SmoothPoincare.MasterTwo

private abbrev M₄ := Matrix (Fin 4) (Fin 4) ℝ
private abbrev Col := Fin 4 → ℝ
private abbrev e (j : Fin 4) : PoleModel := EuclideanSpace.single j 1
private abbrev S (j : Fin 4) : M₄ := flatWeightedSymbol (Pi.single j 1)

private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩

/-- Matrix multiplication on columns as a bounded bilinear map. -/
def frozenMatrixColumn : M₄ →L[ℝ] Col →L[ℝ] Col :=
  (LinearMap.toContinuousLinearMap.toLinearMap.comp
    (Matrix.mulVecBilin ℝ ℝ)).toContinuousLinearMap

theorem frozenMatrixColumn_apply (A : M₄) (u : Col) :
    frozenMatrixColumn A u = A.mulVec u := rfl

/-- A continuous matrix field times a continuous compact column is integrable. -/
theorem frozenMatrixColumn_integrable {A : PoleModel → M₄} {u : PoleModel → Col}
    (hA : Continuous A) (hu : Continuous u) (hc : HasCompactSupport u) :
    Integrable (fun y => (A y).mulVec (u y)) (volume : Measure PoleModel) := by
  simp_rw [← frozenMatrixColumn_apply]
  apply ((frozenMatrixColumn.continuous.comp hA).clm_apply hu).integrable_of_hasCompactSupport
  apply hc.mono'
  intro y hy
  by_contra h
  exact hy (by
    change frozenMatrixColumn (A y) (u y) = 0
    rw [Function.notMem_support.mp (fun h' => h (subset_tsupport _ h'))]
    simp)

/-- Integration by parts for smooth matrix multiplication against a compact column. -/
theorem frozenMatrixColumn_ibp {A : PoleModel → M₄} {u : PoleModel → Col}
    (hA : ContDiff ℝ ∞ A) (hu : ContDiff ℝ ∞ u) (hc : HasCompactSupport u) (v : PoleModel) :
    (∫ y, (A y).mulVec (fderiv ℝ u y v) ∂(volume : Measure PoleModel)) =
      -(∫ y, (fderiv ℝ A y v).mulVec (u y) ∂(volume : Measure PoleModel)) := by
  simp_rw [← frozenMatrixColumn_apply]
  apply integral_bilinear_fderiv_right_eq_neg_left_of_integrable (B := frozenMatrixColumn)
  · exact frozenMatrixColumn_integrable ((hA.fderiv_right (m := ∞) (by simp)).clm_apply
      contDiff_const).continuous hu.continuous hc
  · exact frozenMatrixColumn_integrable hA.continuous
      ((hu.fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const).continuous
      (hc.fderiv_apply ℝ v)
  · exact frozenMatrixColumn_integrable hA.continuous hu.continuous hc
  · exact fun y _ => hA.differentiable (by simp) y
  · exact fun y _ => hu.differentiable (by simp) y

private theorem shiftedKernel_derivative {K : PoleModel → M₄} (hK : ContDiff ℝ ∞ K)
    (x y v : PoleModel) :
    fderiv ℝ (fun z => K (x - z)) y v = -(fderiv ℝ K (x - y) v) := by
  have htr : HasFDerivAt (fun z : PoleModel => x - z)
      (-ContinuousLinearMap.id ℝ PoleModel) y :=
    (hasFDerivAt_id y).const_sub x
  have hk := (hK.differentiable (by simp) (x - y)).hasFDerivAt.comp y htr
  have he := DFunLike.congr_fun hk.fderiv v
  change fderiv ℝ (fun z => K (x - z)) y v =
    fderiv ℝ K (x - y) ((-ContinuousLinearMap.id ℝ PoleModel) v) at he
  simpa using he

/-- A fixed directional derivative transfers from the compact test to its
translated kernel. -/
theorem frozenTest_convolution_direction (K : PoleModel → M₄) (hK : ContDiff ℝ ∞ K)
    (u : PoleModel → Col) (hu : ContDiff ℝ ∞ u) (hc : HasCompactSupport u)
    (x v : PoleModel) :
    (∫ y, (K (x - y)).mulVec (fderiv ℝ u y v) ∂(volume : Measure PoleModel)) =
      ∫ y, (fderiv ℝ K (x - y) v).mulVec (u y) ∂(volume : Measure PoleModel) := by
  have hA : ContDiff ℝ ∞ (fun y : PoleModel => K (x - y)) :=
    hK.comp (contDiff_const.sub contDiff_id)
  have h := frozenMatrixColumn_ibp hA hu hc v
  simp_rw [shiftedKernel_derivative hK x, neg_mulVec, integral_neg, neg_neg] at h
  exact h

/-- The derivative of a smooth matrix kernel transfers off a compact source
column. The translated argument reverses the integration-by-parts sign. -/
theorem frozenTest_left_convolution (K : PoleModel → M₄)
    (hK : ContDiff ℝ ∞ K) (u : PoleModel → Col) (hu : ContDiff ℝ ∞ u)
    (hc : HasCompactSupport u) (x : PoleModel) :
    (∫ y, (K (x - y)).mulVec (flatWeightedD0 u y) ∂(volume : Measure PoleModel)) =
      ∫ y, (∑ j, fderiv ℝ K (x - y) (e j) * S j).mulVec (u y)
        ∂(volume : Measure PoleModel) := by
  let R (j : Fin 4) : M₄ →L[ℝ] M₄ := (LinearMap.mulRight ℝ (S j)).toContinuousLinearMap
  let A (j : Fin 4) (y : PoleModel) : M₄ := R j (K (x - y))
  have hA (j : Fin 4) : ContDiff ℝ ∞ (A j) :=
    (R j).contDiff.comp (hK.comp (contDiff_const.sub contDiff_id))
  have hd (j : Fin 4) (y : PoleModel) :
      fderiv ℝ (A j) y (e j) = -(fderiv ℝ K (x - y) (e j) * S j) := by
    have htr : HasFDerivAt (fun z : PoleModel => x - z)
        (-ContinuousLinearMap.id ℝ PoleModel) y :=
      (hasFDerivAt_id y).const_sub x
    have hk := ((hK.differentiable (by simp) (x - y)).hasFDerivAt.comp y htr)
    have he := DFunLike.congr_fun ((R j).hasFDerivAt.comp y hk).fderiv (e j)
    change fderiv ℝ (A j) y (e j) = R j
      (fderiv ℝ K (x - y) ((-ContinuousLinearMap.id ℝ PoleModel) (e j))) at he
    rw [he]
    simp [R, LinearMap.mulRight_apply, neg_mul]
  have huv (j : Fin 4) : Continuous (fun y => fderiv ℝ u y (e j)) :=
    ((hu.fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const).continuous
  have hdcont (j : Fin 4) : Continuous (fun y => fderiv ℝ (A j) y (e j)) :=
    (((hA j).fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const).continuous
  have hleft (y : PoleModel) :
      (K (x - y)).mulVec (flatWeightedD0 u y) =
        ∑ j, (A j y).mulVec (fderiv ℝ u y (e j)) := by
    simp [flatWeightedD0, mulVec_sum, mulVec_mulVec, A, R, LinearMap.mulRight_apply]
  have hright (y : PoleModel) :
      (∑ j, fderiv ℝ K (x - y) (e j) * S j).mulVec (u y) =
        -(∑ j, (fderiv ℝ (A j) y (e j)).mulVec (u y)) := by
    simp [hd, sum_mulVec, neg_mulVec, Finset.sum_neg_distrib]
  simp_rw [hleft, hright]
  rw [integral_neg,
    integral_finsetSum _ (fun j _ => frozenMatrixColumn_integrable (hA j).continuous
      (huv j) (hc.fderiv_apply ℝ (e j))),
    integral_finsetSum _ (fun j _ => frozenMatrixColumn_integrable (hdcont j) hu.continuous hc),
    ← Finset.sum_neg_distrib]
  exact Finset.sum_congr rfl fun j _ => frozenMatrixColumn_ibp (hA j) hu hc (e j)

/-- On every compact smooth Cartesian column, left convolution with the
regularized kernel gives convolution with its scalar approximate identity. -/
theorem signedFrozenKernel_test_left (ε : ℝ) (hε : ε ≠ 0)
    (u : PoleModel → Col) (hu : ContDiff ℝ ∞ u) (hc : HasCompactSupport u) (x : PoleModel) :
    (∫ y, (signedFrozenKernel ε (x - y)).mulVec (flatWeightedD0 u y)
      ∂(volume : Measure PoleModel)) =
      ∫ y, (2 * ε ^ 2 / (Real.pi ^ 2 * (‖x - y‖ ^ 2 + ε ^ 2) ^ 3)) • u y
        ∂(volume : Measure PoleModel) := by
  rw [frozenTest_left_convolution _ (signedFrozenKernel_contDiff hε) u hu hc x]
  apply integral_congr_ae
  filter_upwards with y
  have hb : ‖x - y‖ ^ 2 + ε ^ 2 ≠ 0 :=
    (add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero hε)).ne'
  rw [(signedFrozenKernel_differential_products ε (x - y) hb).2, smul_mulVec, one_mulVec]

end SmoothPoincare.MasterTwo
