import SmoothPoincare.MasterTwo.WeightedPartitionPotential

/-! # A single exterior radius for all differentiated source weights
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 5d8c849. The power weighting the jet lies outside every derivative. -/
noncomputable section
open DifferentialGeometry Filter Set
open scoped Manifold ContDiff Topology
namespace SmoothPoincare.MasterTwo
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C} {g : SmoothRiemannianMetric I M}
  (A : MarkedCartesianAtlas C e g)

omit [I.Boundaryless] in
private theorem sourceWeight_factor (δ : ℝ) (x : poleOpen p) (a b : poleGaugeTests I (p := p)) :
    (poleGaugePotentialPairing I e g δ).pairing x a b =
      (e.radius x ^ (-δ))^2 * (poleGaugePotentialPairing I e g 0).pairing x a b := by
  simp only [poleGaugePotentialPairing_eq, poleGaugeSobolevIntegrand, neg_zero, Real.rpow_zero,
    zero_sub, neg_neg, Real.rpow_one, one_pow, mul_one]
  rw [show -(δ-1) = -δ+1 by ring, Real.rpow_add (e.positive x), Real.rpow_one]
  ring

omit [I.Boundaryless] in
private theorem sourceEndWeight_factor (δ : ℝ) {x : PoleModel} (hx : A.R < ‖x‖) :
    A.sourceEndPairing δ x = (‖x‖ ^ (-δ))^2 • A.sourceEndPairing 0 x := by
  ext a b
  simp only [A.sourceEndPairing_apply _ (A.source_mem x hx), LinearMap.smul_apply, smul_eq_mul,
    MarkedCartesianAtlas.sourceDensity, neg_zero, Real.rpow_zero, one_pow, mul_one]
  ring

/-- Reweight one fixed overlap. Positivity of the smooth radius leaves the
same two-sided constants and the same compact transition at every weight. -/
def reweightedSourceOverlap (S : OverlapTestPairing (poleGaugePotentialPairing I e g 0)) (δ : ℝ) :
    OverlapTestPairing (poleGaugePotentialPairing I e g δ) where
  cutoff := S.cutoff
  cutoff_continuous := S.cutoff_continuous
  cutoff_nonneg := S.cutoff_nonneg
  cutoff_le_one := S.cutoff_le_one
  endPairing x := (e.radius x ^ (-δ))^2 • S.endPairing x
  end_symmetric x hx a b := congrArg ((e.radius x ^ (-δ))^2 * ·) (S.end_symmetric x hx a b)
  end_continuous a b := by
    have hw : Continuous (fun x => (e.radius x ^ (-δ))^2) := (e.smooth.continuous.rpow continuous_const (fun x => Or.inl (e.positive x).ne')).pow 2
    apply (hw.mul (S.end_continuous a b)).congr
    intro x
    change (e.radius x ^ (-δ))^2 * (S.cutoff x * S.endPairing x a b) = S.cutoff x * ((e.radius x ^ (-δ))^2 * S.endPairing x a b)
    ring
  constant := S.constant
  one_le_constant := S.one_le_constant
  compare x hx a := by
    rw [sourceWeight_factor]
    obtain ⟨hl,hr⟩ := S.compare x hx a
    let w := (e.radius x ^ (-δ))^2
    have hw : 0 ≤ w := sq_nonneg _
    change w * S.endPairing x a a ≤ _ ∧ _ ≤ S.constant * (w * S.endPairing x a a)
    constructor
    · exact (mul_le_mul_of_nonneg_left hl hw).trans_eq (by ring)
    · exact (mul_le_mul_of_nonneg_left hr hw).trans_eq (by ring)

/-- A common source comparison and one radius, selected before δ. -/
theorem MarkedCartesianAtlas.exists_uniformSourceProductNorm [T2Space (TangentBundle I M)]
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) :
    ∃ T ≥ A.R, ∃ S : ∀ δ, OverlapTestPairing (poleGaugePotentialPairing I e g δ),
      (∀ δ, IsMarkedProductNorm A (S δ) (A.sourceEndPairing δ)) ∧
      ∀ δ x, T < ‖x‖ → ∀ a b, (S δ).pairing.pairing (A.param x) a b = A.sourceEndPairing δ x a b := by
  obtain ⟨S,L,T,hL,hT,hs,hsub,hcomp,h1,he⟩ := A.existsSourceProductNorm F hn ho 0
  refine ⟨T,hL.trans hT.le,reweightedSourceOverlap S,?_,?_⟩
  · intro δ
    refine ⟨L,T,hL,hT,hs,hsub,hcomp,h1,?_⟩
    intro x hx
    change _ • S.endPairing (A.param x) = _
    rw [he x hx, A.radius_eq x (hL.trans_lt hx), sourceEndWeight_factor A δ (hL.trans_lt hx)]
  · intro δ x hx a b
    rw [OverlapTestPairing.pairing_apply]
    change (1-S.cutoff (A.param x))*_ + S.cutoff (A.param x)*_ = _
    rw [h1 x hx.le, sub_self, zero_mul, zero_add, one_mul]
    simp only [reweightedSourceOverlap, LinearMap.smul_apply, smul_eq_mul,
      he x (hT.trans hx), A.radius_eq x (hL.trans_lt (hT.trans hx)),
      sourceEndWeight_factor A δ (hL.trans_lt (hT.trans hx))]

end SmoothPoincare.MasterTwo
