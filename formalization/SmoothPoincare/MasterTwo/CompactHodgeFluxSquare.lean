import SmoothPoincare.MasterTwo.CompactHodgeSymbol
import SmoothPoincare.MasterTwo.PrimalSymbolSquare

/-! # Physical principal square on the compact negative field
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 6f2dc19b. The field is in the negative two-form fibre and the unscaled
flux is the signed wedge functional at the specified real cotangent vector. -/

noncomputable section
namespace SmoothPoincare.MasterTwo

/-- The covector representing the compact wedge-flux row in the physical
cometric has squared length exactly half the squared frequency times the
squared length of the negative input. Applying the physical gauge symbol
to this representative recovers the signed scalar multiple of that input. -/
theorem PoleFibreScale.compactHodgeFlux_square (t : PoleFibreScale)
    {ξ : PoleCovector} (hξ : ξ ≠ 0) (B : t.negativeForms) :
    ∃ v : PoleCovector,
      (∀ η, t.dualMetric η v = t.formWedge (physicalPrincipalWedge ξ η) (B : PoleTwoForm)) ∧
      t.physicalGaugePrincipalSymbol ξ v =
        (-Real.sqrt 2 / 2 * t.dualMetric ξ ξ) • (0, B) ∧
      t.dualMetric v v = t.dualMetric ξ ξ * t.formMetric (B : PoleTwoForm) B / 2 := by
  obtain ⟨a, ha⟩ := (t.physicalGaugePrincipalSymbol_bijective hξ).surjective (0, B)
  let k := -Real.sqrt 2 / 2 * t.dualMetric ξ ξ
  have hs : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have negB := (t.mem_negativeForms _).mp B.property
  have row (η : PoleCovector) :
      -Real.sqrt 2 * t.formWedge (physicalPrincipalWedge ξ η) (B : PoleTwoForm) =
        t.dualMetric ξ ξ * t.dualMetric η a := by
    have h := t.physicalGaugeSymbolPair_square ξ η a
    unfold physicalGaugeSymbolPair at h
    rw [ha] at h
    simpa only [mul_zero, zero_add, (t.physicalGaugePrincipalSymbol_rows ξ η).2,
      midpoint_normalized_pairing_eq_wedge _ _ _ negB] using h
  have normA : t.formMetric (B : PoleTwoForm) B = t.dualMetric ξ ξ * t.dualMetric a a := by
    have h := t.physicalGaugeSymbolPair_square ξ a a
    unfold physicalGaugeSymbolPair at h
    simpa only [ha, zero_mul, zero_add] using h
  refine ⟨k • a, ?_, ?_, ?_⟩
  · intro η
    rw [map_smul, smul_eq_mul]
    dsimp [k]
    linear_combination (-Real.sqrt 2 / 2) * (row η).symm +
      (t.formWedge (physicalPrincipalWedge ξ η) (B : PoleTwoForm) / 2) * hs
  · rw [map_smul, ha]
  · simp only [map_smul, LinearMap.smul_apply, smul_eq_mul, normA, k]
    linear_combination (t.dualMetric ξ ξ ^ 2 * t.dualMetric a a / 4) * hs

end SmoothPoincare.MasterTwo
