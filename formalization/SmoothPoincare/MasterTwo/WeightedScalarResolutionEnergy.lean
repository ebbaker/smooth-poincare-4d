import SmoothPoincare.MasterTwo.WeightedScalarResolution

/-! # Radial energy bound for the flat first-order system

Prepared for Edward B. Baker III, 29–30 November 2026, with OpenAI Codex assistance.
Actual serving model and effort unavailable. Source baseline 75adc0e.
The estimate uses the same Cartesian symbol and compares its radial action
to the three-dimensional tangential contribution at a unit vector.
-/

noncomputable section
open Filter Set InnerProductSpace Laplacian Matrix
open scoped Topology BigOperators RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

private abbrev e (i : Fin 4) : PoleModel := EuclideanSpace.single i 1

private theorem sum_coordinate_smul (x : PoleModel) : ∑ i : Fin 4, x i • e i = x := by
  simpa only [EuclideanSpace.basisFun_repr, EuclideanSpace.basisFun_apply] using
    OrthonormalBasis.sum_repr (EuclideanSpace.basisFun (Fin 4) ℝ) x

private abbrev tangent (x : PoleModel) (i : Fin 4) : PoleModel := e i - x i • x

private theorem sum_coordinate_sq {x : PoleModel} (hx : ‖x‖ = 1) :
    (∑ i : Fin 4, x i ^ 2) = 1 := by
  rw [← EuclideanSpace.real_norm_sq_eq, hx, one_pow]

private theorem sum_smul_tangent {x : PoleModel} (hx : ‖x‖ = 1) :
    ∑ i : Fin 4, x i • tangent x i = 0 := by
  simp only [tangent, smul_sub, smul_smul, ← sq, Finset.sum_sub_distrib,
    sum_coordinate_smul, ← Finset.sum_smul, sum_coordinate_sq hx, one_smul, sub_self]

private theorem sum_sq_tangent_apply {x : PoleModel} (hx : ‖x‖ = 1)
    (L : PoleModel →L[ℝ] PoleModel) :
    ∑ i : Fin 4, ‖L (tangent x i)‖ ^ 2 =
      (∑ i : Fin 4, ‖L (e i)‖ ^ 2) - ‖L x‖ ^ 2 := by
  simp only [tangent, map_sub, map_smul, norm_sub_sq_real, real_inner_smul_right, norm_smul,
    mul_pow, Real.norm_eq_abs, sq_abs, Finset.sum_add_distrib, Finset.sum_sub_distrib]
  rw [← Finset.sum_mul, sum_coordinate_sq hx, one_mul]
  have hInner : ∑ i : Fin 4, x i * ⟪L (e i), L x⟫_ℝ = ‖L x‖ ^ 2 := by
    calc
      _ = ⟪L x, L (∑ i : Fin 4, x i • e i)⟫_ℝ := by
        rw [map_sum]
        simp only [inner_sum, map_smul, real_inner_smul_right]
        exact Finset.sum_congr rfl fun i _ => by rw [real_inner_comm]
      _ = _ := by rw [sum_coordinate_smul, real_inner_self_eq_norm_sq]
  simp only [mul_left_comm (2 : ℝ), ← mul_assoc]
  simp_rw [mul_comm (x _) (2 : ℝ), mul_assoc]
  rw [← Finset.mul_sum, hInner]
  ring

private def symbolAction (x z : PoleModel) : PoleModel :=
  WithLp.toLp 2 ((flatWeightedSymbol x.ofLp).mulVec z.ofLp)

private def symbolActionL (z : PoleModel) : PoleModel →ₗ[ℝ] PoleModel where
  toFun x := symbolAction x z
  map_add' x y := by simp [symbolAction, Matrix.add_mulVec, WithLp.toLp_add]
  map_smul' c x := by simp [symbolAction, Matrix.smul_mulVec, WithLp.toLp_smul]

private def symbolActionR (x : PoleModel) : PoleModel →ₗ[ℝ] PoleModel :=
  (WithLp.linearEquiv 2 ℝ (Fin 4 → ℝ)).symm.toLinearMap.comp <|
    (flatWeightedSymbol x.ofLp).mulVecLin.comp
      (WithLp.linearEquiv 2 ℝ (Fin 4 → ℝ)).toLinearMap

private theorem symbolAction_norm (x z : PoleModel) :
    ‖symbolAction x z‖ = ‖x‖ * ‖z‖ := by
  apply (sq_eq_sq₀ (norm_nonneg _) (mul_nonneg (norm_nonneg _) (norm_nonneg _))).mp
  rw [mul_pow, EuclideanSpace.real_norm_sq_eq, EuclideanSpace.real_norm_sq_eq,
    EuclideanSpace.real_norm_sq_eq]
  let A := flatWeightedSymbol x.ofLp
  change (∑ i, (A.mulVec z.ofLp i) ^ 2) = (∑ i, x i ^ 2) * ∑ i, z i ^ 2
  simp only [sq]
  change (A *ᵥ z.ofLp) ⬝ᵥ (A *ᵥ z.ofLp) = (∑ i, x i * x i) * (z.ofLp ⬝ᵥ z.ofLp)
  rw [← Matrix.dotProduct_transpose_mulVec, Matrix.mulVec_mulVec]
  change z.ofLp ⬝ᵥ ((flatWeightedSymbol x.ofLp)ᵀ * flatWeightedSymbol x.ofLp) *ᵥ z.ofLp = _
  simp [flatWeightedSymbol_transpose_mul, flatWeightedNormSq, Matrix.smul_mulVec,
    dotProduct_smul, pow_two]

private theorem sum_symbolAction {x : PoleModel} (hx : ‖x‖ = 1)
    (L : PoleModel →L[ℝ] PoleModel)
    (hL : ∑ i : Fin 4, symbolAction (e i) (L (e i)) = 0) :
    (∑ i : Fin 4, symbolAction (tangent x i) (L (tangent x i))) =
      -symbolAction x (L x) := by
  let v := tangent x
  have hs : ∑ i : Fin 4, x i • L (v i) = 0 := by
    simp only [← map_smul, ← map_sum, v, sum_smul_tangent hx, map_zero]
  have hsplit (i : Fin 4) :
      symbolAction (v i) (L (v i)) =
        symbolAction (e i) (L (e i)) - x i • symbolAction (e i) (L x) -
          x i • symbolAction x (L (v i)) := by
    simp [symbolAction, v, tangent, map_sub, map_smul, Matrix.sub_mulVec, Matrix.mulVec_sub,
      Matrix.smul_mulVec, Matrix.mulVec_smul, WithLp.toLp_sub, WithLp.toLp_smul, smul_sub]
    abel
  change (∑ i : Fin 4, symbolAction (v i) (L (v i))) = _
  rw [Finset.sum_congr rfl fun i _ => hsplit i, Finset.sum_sub_distrib,
    Finset.sum_sub_distrib, hL]
  have hsum' : ∑ i : Fin 4, x i • symbolAction (e i) (L x) = symbolAction x (L x) := by
    change (∑ i : Fin 4, x i • symbolActionL (L x) (e i)) = symbolActionL (L x) x
    simp only [← map_smul, ← map_sum, sum_coordinate_smul]
  have hs' : ∑ i : Fin 4, x i • symbolAction x (L (v i)) = 0 := by
    change (∑ i : Fin 4, x i • symbolActionR x (L (v i))) = 0
    simpa only [map_sum, map_smul, map_zero] using congrArg (symbolActionR x) hs
  rw [hsum', hs', sub_zero, zero_sub]

/-- The radial derivative of a field satisfying the flat equation has at most
three quarters of its full squared derivative norm. This is a pointwise
estimate for arbitrary real coefficient derivatives at a unit vector. -/
theorem flatWeighted_radial_derivative_bound {x : PoleModel} (hx : ‖x‖ = 1)
    (L : PoleModel →L[ℝ] (Fin 4 → ℝ))
    (hL : (∑ i : Fin 4, (flatWeightedSymbol (Pi.single i 1)).mulVec
      (L (EuclideanSpace.single i 1))) = 0) :
    4 * ‖(WithLp.toLp 2 (L x) : PoleModel)‖ ^ 2 ≤
      3 * ∑ i : Fin 4, ‖(WithLp.toLp 2 (L (EuclideanSpace.single i 1)) : PoleModel)‖ ^ 2 := by
  let L' : PoleModel →L[ℝ] PoleModel :=
    ((WithLp.linearEquiv 2 ℝ (Fin 4 → ℝ)).symm.toLinearMap.toContinuousLinearMap).comp L
  have hL' : ∑ i : Fin 4, symbolAction (e i) (L' (e i)) = 0 := by
    change (∑ i : Fin 4, WithLp.toLp 2
      ((flatWeightedSymbol (Pi.single i 1)).mulVec (L (e i)))) = 0
    rw [← WithLp.toLp_sum, hL]
    rfl
  have hnorm : ‖L' x‖ ≤ ∑ i : Fin 4, ‖tangent x i‖ * ‖L' (tangent x i)‖ := by
    simpa only [sum_symbolAction hx L' hL', norm_neg, symbolAction_norm, hx, one_mul]
      using norm_sum_le Finset.univ (fun i => symbolAction (tangent x i) (L' (tangent x i)))
  have hsq := (pow_le_pow_left₀ (norm_nonneg _) hnorm (2 : ℕ)).trans
    (Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (fun i => ‖tangent x i‖)
      (fun i => ‖L' (tangent x i)‖))
  have h3 : ∑ i : Fin 4, ‖tangent x i‖ ^ 2 = 3 := by
    have heq := sum_sq_tangent_apply hx (ContinuousLinearMap.id ℝ PoleModel)
    simpa [e, hx, show (4 : ℝ) - 1 = 3 by norm_num] using heq
  rw [h3, sum_sq_tangent_apply hx L'] at hsq
  change 4 * ‖L' x‖ ^ 2 ≤ 3 * ∑ i : Fin 4, ‖L' (e i)‖ ^ 2
  linarith

end SmoothPoincare.MasterTwo
