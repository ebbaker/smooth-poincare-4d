import SmoothPoincare.MasterTwo.WeightedPhysicalEllipticity

/-! # The scalar principal square of the physical primal operator

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input `2fe7e31`. Actual serving model and effort unavailable. The pairings are in the
real covector and negative two-form fibres with the original normalization.
-/

noncomputable section

open DifferentialGeometry DifferentialGeometry.Geometry.Operator
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

/-- Pair two physical symbol values using the scalar metric and the physical
negative two-form metric. The derivative covectors may be different. -/
def PoleFibreScale.physicalGaugeSymbolPair (t : PoleFibreScale)
    (ξ η a b : PoleCovector) : ℝ :=
  let u := t.physicalGaugePrincipalSymbol ξ a
  let v := t.physicalGaugePrincipalSymbol η b
  u.1 * v.1 + t.formMetric (u.2 : PoleTwoForm) (v.2 : PoleTwoForm)

private theorem normalizedNegativeWedge_metric (t : PoleFibreScale) (ξ a : PoleCovector) :
    let A := physicalPrincipalWedge ξ a
    t.formMetric (t.normalizedNegativePart A) (t.normalizedNegativePart A) =
      t.formMetric A A := by
  let A := physicalPrincipalWedge ξ a
  have hz : t.formMetric (t.formStar A) A = 0 := by
    have he := DFunLike.congr_fun (t.formMetric_formStar A) A
    exact he.trans (physicalPrincipalWedge_pairing_zero t ξ a)
  have hstar : t.formMetric (t.formStar A) (t.formStar A) = t.formMetric A A := by
    rw [t.formStar_symmetric, t.formStar_formStar]
  have hs : (Real.sqrt 2) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  change t.formMetric ((Real.sqrt 2 / 2) • (A - t.formStar A))
    ((Real.sqrt 2 / 2) • (A - t.formStar A)) = t.formMetric A A
  simp only [map_smul, smul_apply, smul_eq_mul,
    map_sub, sub_apply, t.formMetric_symm A (t.formStar A), hstar, hz]
  ring_nf
  rw [hs]
  ring

private theorem physicalGaugeSymbolPair_diagonal (t : PoleFibreScale) (ξ a : PoleCovector) :
    t.physicalGaugeSymbolPair ξ ξ a a = t.dualMetric ξ ξ * t.dualMetric a a := by
  have h := t.physicalGaugePrincipalSymbol_rows ξ a
  unfold PoleFibreScale.physicalGaugeSymbolPair
  dsimp only
  rw [h.1, h.2, normalizedNegativeWedge_metric, physicalPrincipalWedge_metric, t.symmetric a ξ]
  ring

/-- The square of the normalized real principal symbol is the scalar cometric
norm times the original source fibre metric, as an identity of bilinear pairings. -/
theorem PoleFibreScale.physicalGaugeSymbolPair_square (t : PoleFibreScale) (ξ a b : PoleCovector) :
    t.physicalGaugeSymbolPair ξ ξ a b = t.dualMetric ξ ξ * t.dualMetric a b := by
  let A := t.physicalGaugePrincipalSymbol ξ a
  let B := t.physicalGaugePrincipalSymbol ξ b
  have hsum := physicalGaugeSymbolPair_diagonal t ξ (a + b)
  have ha := physicalGaugeSymbolPair_diagonal t ξ a
  have hb := physicalGaugeSymbolPair_diagonal t ξ b
  unfold PoleFibreScale.physicalGaugeSymbolPair at hsum
  dsimp only at hsum
  simp only [Prod.fst_add, Prod.snd_add, Submodule.coe_add, map_add, add_apply,
    LinearMap.add_apply] at hsum
  rw [t.formMetric_symm ((t.physicalGaugePrincipalSymbol ξ b).2 : PoleTwoForm)
    ((t.physicalGaugePrincipalSymbol ξ a).2 : PoleTwoForm), t.symmetric b a] at hsum
  change A.1 * A.1 + t.formMetric (A.2 : PoleTwoForm) (A.2 : PoleTwoForm) = _ at ha
  change B.1 * B.1 + t.formMetric (B.2 : PoleTwoForm) (B.2 : PoleTwoForm) = _ at hb
  change A.1 * B.1 + t.formMetric (A.2 : PoleTwoForm) (B.2 : PoleTwoForm) = _
  dsimp only [A, B] at ha hb ⊢
  nlinarith only [hsum, ha, hb]

private theorem physicalGaugePrincipalSymbol_add_covector (t : PoleFibreScale) (ξ η a : PoleCovector) :
    t.physicalGaugePrincipalSymbol (ξ + η) a =
      t.physicalGaugePrincipalSymbol ξ a + t.physicalGaugePrincipalSymbol η a := by
  have hW : physicalPrincipalWedge (ξ + η) a =
      physicalPrincipalWedge ξ a + physicalPrincipalWedge η a := by
    ext v
    simp only [ContinuousAlternatingMap.add_apply, physicalPrincipalWedge_apply, LinearMap.add_apply]
    ring
  have h := t.physicalGaugePrincipalSymbol_rows (ξ + η) a
  have hξ := t.physicalGaugePrincipalSymbol_rows ξ a
  have hη := t.physicalGaugePrincipalSymbol_rows η a
  apply Prod.ext
  · rw [Prod.fst_add, h.1, hξ.1, hη.1]
    simp only [map_add, LinearMap.add_apply, neg_add]
  · apply Subtype.ext
    rw [Prod.snd_add, Submodule.coe_add, h.2, hξ.2, hη.2, hW]
    unfold PoleFibreScale.normalizedNegativePart
    simp only [map_add, smul_sub, smul_add]
    abel

/-- Polarization in the derivative covectors gives the symmetric mixed
principal coefficient needed when contracting the Hessian slots. -/
theorem PoleFibreScale.physicalGaugeSymbolPair_polarized (t : PoleFibreScale) (ξ η a b : PoleCovector) :
    t.physicalGaugeSymbolPair ξ η a b + t.physicalGaugeSymbolPair η ξ a b =
      2 * t.dualMetric ξ η * t.dualMetric a b := by
  have h := t.physicalGaugeSymbolPair_square (ξ + η) a b
  have hξ := t.physicalGaugeSymbolPair_square ξ a b
  have hη := t.physicalGaugeSymbolPair_square η a b
  unfold PoleFibreScale.physicalGaugeSymbolPair at h hξ hη ⊢
  dsimp only at h hξ hη ⊢
  simp only [physicalGaugePrincipalSymbol_add_covector, Prod.fst_add, Prod.snd_add,
    Submodule.coe_add, map_add, add_apply, LinearMap.add_apply] at h
  rw [t.symmetric η ξ] at h
  nlinarith only [h, hξ, hη]

end SmoothPoincare.MasterTwo
