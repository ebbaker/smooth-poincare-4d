import SmoothPoincare.MasterTwo.WeightedNegativeFrameGram

/-! # The signed Hodge star and two-form metric in a conformal frame

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 0e13b02. Selected lead GPT-6.2 Astra/ultra. Actual serving settings unavailable.
-/
noncomputable section
open Module Matrix DifferentialGeometry
open scoped BigOperators
namespace SmoothPoincare.MasterTwo
set_option backward.isDefEq.respectTransparency false

/-- Gram matrix of a conformal Cartesian frame in dimension four. -/
def signedConformalGram (ψ : ℝ) : PoleCartesianGram :=
  fun i j => Real.exp (2 * ψ) * flatCartesianGram i j

private theorem signedConformalGram_matrix (ψ : ℝ) :
    Matrix.of (signedConformalGram ψ) = Matrix.diagonal (fun _ : Fin 4 => Real.exp (2 * ψ)) := by
  ext i j
  simp [signedConformalGram, flatCartesianGram, Matrix.diagonal_apply, mul_ite]

theorem signedConformalGram_det (ψ : ℝ) :
    (Matrix.of (signedConformalGram ψ)).det = Real.exp (4 * ψ) ^ 2 := by
  rw [signedConformalGram_matrix, Matrix.det_diagonal]
  simp only [Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  rw [← Real.exp_nat_mul, ← Real.exp_nat_mul]
  congr 1
  ring

private theorem signedConformalGram_inverse (ψ : ℝ) (i j : Fin 4) :
    cartesianCometric (signedConformalGram ψ) i j =
      Real.exp (-(2 * ψ)) * cartesianCometric flatCartesianGram i j := by
  have h : Matrix.of flatCartesianGram = 1 := by ext i j; rfl
  rw [cartesianCometric, signedConformalGram_matrix, Matrix.inv_diagonal, cartesianCometric,
    h, inv_one, Matrix.diagonal_apply, Matrix.one_apply, mul_ite, mul_one, mul_zero, Real.exp_neg]
  split_ifs
  · let u : (Fin 4 → ℝ)ˣ :=
      ⟨fun _ => Real.exp (2 * ψ), fun _ => (Real.exp (2 * ψ))⁻¹,
        by ext; simp, by ext; simp⟩
    change Ring.inverse (↑u : Fin 4 → ℝ) i = _
    rw [Ring.inverse_unit]
    rfl
  · rfl

theorem signedConformalGram_minors (ψ : ℝ) (a b : Fin 6) :
    cartesianExteriorCometric (signedConformalGram ψ) a b =
      Real.exp (-(4 * ψ)) * (if a = b then 1 else 0) := by
  rw [← cartesianExteriorCometric_flat]
  simp only [cartesianExteriorCometric, signedConformalGram_inverse]
  have he : Real.exp (-(4 * ψ)) = Real.exp (-(2 * ψ)) ^ 2 := by
    rw [← Real.exp_nat_mul]
    congr 1
    ring
  rw [he]
  ring

private theorem expand_form (u : PoleTwoForm) :
    (∑ a, flatCoordinateFormEquiv u a • flatCartesianWedgeForm a) = u := by
  apply flatCoordinateFormEquiv.injective
  rw [map_sum]
  simp only [map_smul, flatCartesianWedgeForm_coordinates]
  funext j
  simp [Finset.sum_apply, Pi.smul_apply, Pi.single_apply, smul_eq_mul, mul_ite]

variable (s : PoleFibreScale) (F : PoleModel ≃L[ℝ] PoleModel)
  (L : PoleModel ≃ₗ[ℝ] PoleCovector) (hL : ∀ a c, s.dualMetric a c = a (L.symm c))
  (ψ : ℝ) (hG : ∀ i j, signedConformalGram ψ i j =
    L (F (weightedCartesianTangentBasis j)) (F (weightedCartesianTangentBasis i)))

include hG hL

/-- Polarized physical two-form metric in the six increasing chart coordinates. -/
theorem signedConformal_formMetric (u v : PoleTwoForm) :
    let A : PoleTwoForm ≃L[ℝ] PoleTwoForm := F.symm.continuousAlternatingMapCongrLeft
    s.formMetric (A.symm u) (A.symm v) =
      Real.exp (-(4 * ψ)) * ∑ a, flatCoordinateFormEquiv u a * flatCoordinateFormEquiv v a := by
  let A : PoleTwoForm ≃L[ℝ] PoleTwoForm := F.symm.continuousAlternatingMapCongrLeft
  let G := pullPairing s.formMetric.toContinuousLinearMap A.symm.toContinuousLinearMap
  change G u v = _
  have hb (a b : Fin 6) : G (flatCartesianWedgeForm a) (flatCartesianWedgeForm b) =
      Real.exp (-(4 * ψ)) * (if a = b then 1 else 0) :=
    (formMetric_cartesian_minors s F L hL _ hG a b).trans (signedConformalGram_minors ψ a b)
  calc
    G u v = G (∑ a, flatCoordinateFormEquiv u a • flatCartesianWedgeForm a)
        (∑ b, flatCoordinateFormEquiv v b • flatCartesianWedgeForm b) := by rw [expand_form, expand_form]
    _ = _ := by
      simp only [map_sum, map_smul, _root_.sum_apply, _root_.smul_apply,
        smul_eq_mul, hb, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i _
      ring

/-- A physically self-dual form has the ordinary positive Cartesian star on
a positive conformal frame. The unit top form determines the sign. -/
theorem signedConformal_selfDual_coordinates (u : PoleTwoForm)
    (hpos : 0 < covariantExteriorBridge PoleModel (finrank ℝ PoleCovector) (s.volume.symm 1)
        (fun i => F (cartesianTopBasis i)))
    (hself : s.formStar (u.compContinuousLinearMap F.symm.toContinuousLinearMap) =
       u.compContinuousLinearMap F.symm.toContinuousLinearMap) :
    flatCoordinateStar (flatCoordinateFormEquiv u) = flatCoordinateFormEquiv u := by
  let A : PoleTwoForm ≃L[ℝ] PoleTwoForm := F.symm.continuousAlternatingMapCongrLeft
  change s.formStar (A.symm u) = A.symm u at hself
  have hvol := volume_cartesian_top_sq s F L hL _ hG
  rw [signedConformalGram_det] at hvol
  have heq := (sq_eq_sq₀ hpos.le (Real.exp_pos _).le).mp hvol
  funext j
  have hw := wedge_times_signed_top s F u (flatCartesianWedgeForm j)
  rw [heq, flatCartesianWedgeForm_coordinates, cartesianWedge_single] at hw
  change s.formWedge (A.symm u) (A.symm (flatCartesianWedgeForm j)) * _ = _ at hw
  rw [← s.formMetric_formStar, hself, signedConformal_formMetric s F L hL ψ hG,
    flatCartesianWedgeForm_coordinates] at hw
  simpa [Pi.single_apply, mul_ite, Real.exp_neg, mul_right_comm, mul_comm, mul_assoc] using hw.symm

end SmoothPoincare.MasterTwo
