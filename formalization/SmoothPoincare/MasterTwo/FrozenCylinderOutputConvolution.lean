import SmoothPoincare.MasterTwo.FrozenCylinderTestConvolution
import Mathlib.Analysis.Calculus.ContDiff.Convolution
import Mathlib.MeasureTheory.Measure.Haar.Unique

/-! # Differentiation of the signed kernel against compact Cartesian tests
Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
The derivative of the convolution is taken on its compact smooth argument. -/

noncomputable section
open Matrix MeasureTheory ContinuousLinearMap
open scoped Matrix.Norms.Elementwise Convolution ContDiff

namespace SmoothPoincare.MasterTwo

private abbrev Column := Fin 4 → ℝ
private abbrev Matrix4 := Matrix (Fin 4) (Fin 4) ℝ
private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩
local notation "vol" => (volume : Measure PoleModel)

/-- The output of the smooth regularized signed kernel on Cartesian columns. -/
def signedFrozenConvolution (ε : ℝ) (f : PoleModel → Column) (x : PoleModel) : Column :=
  ∫ y, (signedFrozenKernel ε (x - y)).mulVec (f y) ∂vol

/-- Differentiation transfers to the compact Cartesian input, with the matrix
factor still acting on its left. -/
theorem fderiv_signedFrozenConvolution {ε : ℝ} (hε : ε ≠ 0)
    {f : PoleModel → Column} (hf : ContDiff ℝ 1 f) (hfc : HasCompactSupport f)
    (x v : PoleModel) :
    fderiv ℝ (signedFrozenConvolution ε f) x v =
      ∫ y, (signedFrozenKernel ε (x - y)).mulVec (fderiv ℝ f y v) ∂vol := by
  let K : PoleModel → Matrix4 := signedFrozenKernel ε
  let L := frozenMatrixColumn
  have hKs : ContDiff ℝ ∞ K := signedFrozenKernel_contDiff hε
  let _ : ContinuousENorm Matrix4 := SeminormedAddGroup.toContinuousENorm
  have hk : LocallyIntegrable K vol := hKs.continuous.locallyIntegrable
  have hG : signedFrozenConvolution ε f = K ⋆[L, vol] f := by
    rw [← convolution_flip L]
    rfl
  rw [hG, (hfc.hasFDerivAt_convolution_right L hk hf x).fderiv,
    convolution_precompR_apply L hk (hfc.fderiv ℝ) (hf.continuous_fderiv (by simp))]
  rw [← convolution_flip L]
  rfl

/-- Applying the signed flat differential to the regularized convolution
acts by scalar convolution with its approximate identity. -/
theorem signedFrozenKernel_test_right (ε : ℝ) (hε : ε ≠ 0)
    (f : PoleModel → Column) (hf : ContDiff ℝ ∞ f) (hfc : HasCompactSupport f) (x : PoleModel) :
    flatWeightedD0 (signedFrozenConvolution ε f) x =
      ∫ y, (2 * ε ^ 2 / (Real.pi ^ 2 * (‖x - y‖ ^ 2 + ε ^ 2) ^ 3)) • f y ∂vol := by
  let K : PoleModel → Matrix4 := signedFrozenKernel ε
  let S (j : Fin 4) := flatWeightedSymbol (Pi.single j 1)
  let e (j : Fin 4) : PoleModel := EuclideanSpace.single j 1
  let J (j : Fin 4) (y : PoleModel) : Matrix4 := fderiv ℝ K (x - y) (e j)
  let A (j : Fin 4) : Column →L[ℝ] Column := (S j).mulVecLin.toContinuousLinearMap
  have hKs : ContDiff ℝ ∞ K := signedFrozenKernel_contDiff hε
  have hJ (j : Fin 4) : Continuous (J j) :=
    (((hKs.fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const).comp
      (contDiff_const.sub contDiff_id)).continuous
  have hA (j : Fin 4) : Continuous (fun y => S j * J j y) := by
    let L : Matrix4 →L[ℝ] Matrix4 := (LinearMap.mulLeft ℝ (S j)).toContinuousLinearMap
    exact L.continuous.comp (hJ j)
  have hD (j : Fin 4) : fderiv ℝ (signedFrozenConvolution ε f) x (e j) =
      ∫ y, (J j y).mulVec (f y) ∂vol :=
    (fderiv_signedFrozenConvolution hε (hf.of_le (by simp)) hfc x (e j)).trans
      (frozenTest_convolution_direction K hKs f hf hfc x (e j))
  change (∑ j, A j (fderiv ℝ (signedFrozenConvolution ε f) x (e j))) = _
  simp_rw [hD, ← (A _).integral_comp_comm
    (frozenMatrixColumn_integrable (hJ _) hf.continuous hfc)]
  have hmul (j : Fin 4) (y : PoleModel) :
      A j ((J j y).mulVec (f y)) = (S j * J j y).mulVec (f y) := by
    change (S j).mulVec ((J j y).mulVec (f y)) = _
    exact mulVec_mulVec (f y) (S j) (J j y)
  simp_rw [hmul]
  rw [← integral_finsetSum _ (fun j _ => frozenMatrixColumn_integrable (hA j) hf.continuous hfc)]
  apply integral_congr_ae
  filter_upwards with y
  rw [← sum_mulVec]
  have hb : ‖x - y‖ ^ 2 + ε ^ 2 ≠ 0 :=
    (add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero hε)).ne'
  change (∑ j, S j * fderiv ℝ (signedFrozenKernel ε) (x - y) (e j)).mulVec (f y) = _
  rw [(signedFrozenKernel_differential_products ε (x - y) hb).1, smul_mulVec, one_mulVec]

end SmoothPoincare.MasterTwo
