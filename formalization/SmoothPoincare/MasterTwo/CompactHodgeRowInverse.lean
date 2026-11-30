import SmoothPoincare.MasterTwo.CompactHodgeFluxSquare

/-! # Recovering a prescribed negative-field measurement in any coframe
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input a3373c7d. The coefficients depend on the metric and the frequency, independently
of the weak input field. -/

noncomputable section
open Module
namespace SmoothPoincare.MasterTwo

/-- The reconstruction coefficient uses the metric-dual coframe, an actual negative
test value and the original physical normalization. -/
def compactHodgeRowCoefficient (t : PoleFibreScale) (ξ l : PoleCovector) (T : PoleTwoForm) : ℝ :=
  t.formMetric (t.normalizedNegativePart (physicalPrincipalWedge ξ l))
    (t.normalizedNegativePart T) / t.dualMetric ξ ξ

/-- In each physical fibre every prescribed wedge measurement of a negative field
is a combination of the four rows at one nonzero frequency. This is an explicit
right inverse on tests. Its coefficients are independent of the field. -/
theorem PoleFibreScale.compactHodgeFlux_reconstruct (t : PoleFibreScale)
    {ξ : PoleCovector} (hξ : ξ ≠ 0) (e : Basis (Fin 4) ℝ PoleCovector)
    (l : Fin 4 → PoleCovector) (hl : ∀ i a, t.dualMetric (l i) a = e.repr a i)
    (T : PoleTwoForm) (B : t.negativeForms) :
    t.formWedge T (B : PoleTwoForm) = ∑ i, compactHodgeRowCoefficient t ξ (l i) T *
      t.formWedge (physicalPrincipalWedge ξ (e i)) B := by
  have hn : t.normalizedNegativePart T ∈ t.negativeForms := by
    rw [t.mem_negativeForms, PoleFibreScale.normalizedNegativePart, map_smul, map_sub,
      t.formStar_formStar, ← neg_sub, smul_neg]
  obtain ⟨a,ha⟩ := (t.physicalGaugePrincipalSymbol_bijective hξ).surjective
    (0, ⟨_, hn⟩)
  have hc (i : Fin 4) : compactHodgeRowCoefficient t ξ (l i) T = e.repr a i := by
    have h := t.physicalGaugeSymbolPair_square ξ (l i) a
    unfold physicalGaugeSymbolPair at h
    rw [ha] at h
    simp only [mul_zero, zero_add, (t.physicalGaugePrincipalSymbol_rows ξ (l i)).2, hl] at h
    apply (div_eq_iff (t.positive ξ hξ).ne').mpr
    exact h.trans (mul_comm _ _)
  let L := (t.formWedge.toContinuousLinearMap.flip (B : PoleTwoForm)).toLinearMap.comp
    (physicalPrincipalWedge ξ)
  have he := congrArg L (e.sum_repr a)
  simp only [map_sum, map_smul, smul_eq_mul] at he
  simp_rw [hc]
  change t.formWedge T (B : PoleTwoForm) = ∑ i, e.repr a i * L (e i)
  rw [he]
  have hx := (t.physicalGaugePrincipalSymbol_rows ξ a).2
  rw [ha] at hx
  have hB := (t.mem_negativeForms _).mp B.property
  have h1 := midpoint_normalized_pairing_eq_wedge t T B hB
  have h2 := midpoint_normalized_pairing_eq_wedge t (physicalPrincipalWedge ξ a) B hB
  change t.normalizedNegativePart T = _ at hx
  change t.formWedge T (B : PoleTwoForm) = t.formWedge (physicalPrincipalWedge ξ a) B
  rw [hx, h2] at h1
  exact ((mul_left_cancel₀ (neg_ne_zero.mpr (Real.sqrt_pos.2 (by norm_num)).ne') h1)).symm

/-- In ordinary coframe coordinates the test inverse uses the inverse of the
four by four cometric matrix and a nonzero scalar frequency length. -/
theorem PoleFibreScale.compactHodgeFlux_matrixReconstruct (t : PoleFibreScale)
    {ξ : PoleCovector} (hξ : ξ ≠ 0) (e : Basis (Fin 4) ℝ PoleCovector)
    (T : PoleTwoForm) (B : t.negativeForms) :
    let G : Matrix (Fin 4) (Fin 4) ℝ := fun i j => t.dualMetric (e i) (e j)
    let y : Fin 4 → ℝ := fun i => compactHodgeRowCoefficient t ξ (e i) T
    IsUnit G.det ∧ t.formWedge T (B : PoleTwoForm) =
      ∑ i, G⁻¹.mulVec y i * t.formWedge (physicalPrincipalWedge ξ (e i)) B := by
  intro G y
  let l (i : Fin 4) := (LinearEquiv.ofBijective t.dualMetric t.nonsingular).symm (e.coord i)
  have hl (i : Fin 4) (a : PoleCovector) : t.dualMetric (l i) a = e.repr a i := by
    have h := (LinearEquiv.ofBijective t.dualMetric t.nonsingular).apply_symm_apply (e.coord i)
    exact LinearMap.congr_fun h a
  let L : Matrix (Fin 4) (Fin 4) ℝ := fun i j => e.repr (l i) j
  have hLG : L * G = 1 := by
    ext i j
    calc
      _ = ∑ k, e.repr (l i) k * t.dualMetric (e k) (e j) := rfl
      _ = t.dualMetric (l i) (e j) := by
        have h := congrArg (fun v : PoleCovector => t.dualMetric v (e j)) (e.sum_repr (l i))
        simpa only [map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply, smul_eq_mul] using h
      _ = _ := by rw [hl]; simp [Matrix.one_apply, Finsupp.single_apply, eq_comm]
  have hdet : IsUnit G.det := by
    apply isUnit_of_mul_isUnit_right (x := L.det)
    rw [← Matrix.det_mul, hLG, Matrix.det_one]
    exact isUnit_one
  have hL : L = G⁻¹ := by
    calc
      L = L * (G * G⁻¹) := by rw [Matrix.mul_nonsing_inv G hdet, mul_one]
      _ = G⁻¹ := by rw [← mul_assoc,hLG,one_mul]
  have hc (i : Fin 4) : compactHodgeRowCoefficient t ξ (l i) T = (L.mulVec y) i := by
    have hn : t.normalizedNegativePart T ∈ t.negativeForms := by
      rw [t.mem_negativeForms, PoleFibreScale.normalizedNegativePart, map_smul, map_sub,
        t.formStar_formStar, ← neg_sub, smul_neg]
    obtain ⟨a,ha⟩ := (t.physicalGaugePrincipalSymbol_bijective hξ).surjective (0, ⟨_,hn⟩)
    have hrow (b : PoleCovector) : compactHodgeRowCoefficient t ξ b T = t.dualMetric b a := by
      have h := t.physicalGaugeSymbolPair_square ξ b a
      unfold physicalGaugeSymbolPair at h
      rw [ha] at h
      simp only [mul_zero, zero_add, (t.physicalGaugePrincipalSymbol_rows ξ b).2] at h
      exact (div_eq_iff (t.positive ξ hξ).ne').mpr (h.trans (mul_comm _ _))
    change _ = ∑ j, e.repr (l i) j * compactHodgeRowCoefficient t ξ (e j) T
    simp_rw [hrow]
    have h := congrArg (fun b : PoleCovector => t.dualMetric b a) (e.sum_repr (l i))
    simpa only [map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply, smul_eq_mul] using h.symm
  refine ⟨hdet,?_⟩
  rw [← hL,t.compactHodgeFlux_reconstruct hξ e l hl T B]
  simp_rw [hc]

end SmoothPoincare.MasterTwo
