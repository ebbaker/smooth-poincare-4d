import SmoothPoincare.MasterTwo.WeightedNullDistributions

/-! # One-sided weight comparisons on the original marked puncture

Prepared for Edward B. Baker III with Codex assistance, 1 December 2026,
on 7c644ba. The bounded changes use the identity on the fixed compact tests.
-/

noncomputable section
open DifferentialGeometry MeasureTheory Filter Set
open scoped Manifold ContDiff Topology
set_option backward.isDefEq.respectTransparency false
set_option maxHeartbeats 1500000

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s} {e : MarkedEndRadius I C}
  {A : MarkedCartesianAtlas C e g}
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
local notation "μ" => poleGaugeVolume I e g

omit [I.Boundaryless] in
/-- Positivity also gives a uniform lower bound, including for an arbitrary
smooth choice of radius on the compact core. -/
theorem MarkedCartesianAtlas.radius_bounded_below (A : MarkedCartesianAtlas C e g) :
    ∃ m > 0, ∀ x, m ≤ e.radius x := by
  let U := A.param '' {x | A.R < ‖x‖}
  have far (x) (hx : x ∈ U) : A.R ≤ e.radius x := by
    obtain ⟨y, hy, rfl⟩ := hx
    exact (A.radius_eq y hy).symm ▸ le_of_lt hy
  by_cases h : (Uᶜ).Nonempty
  · obtain ⟨q, _, hq⟩ := (A.compact_core A.R le_rfl).exists_isMinOn h e.smooth.continuous.continuousOn
    refine ⟨min A.R (e.radius q), lt_min A.positive (e.positive q), fun x => ?_⟩
    by_cases hx : x ∈ U
    · exact (min_le_left ..).trans (far x hx)
    · exact (min_le_right ..).trans (hq hx)
  · exact ⟨A.R, A.positive, fun x => far x (by by_contra hx; exact h ⟨x, hx⟩)⟩

section Extension
variable {X V : Type*} [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X]
  [AddCommGroup V] [Module ℝ V]

private theorem exists_weight_map (P Q : IntegratedTestPairing X V) (m : Measure X)
    [IsFiniteMeasureOnCompacts m] [m.IsOpenPosMeasure] {K : ℝ} (hK : 0 ≤ K)
    (bound : ∀ x a, Q.pairing x a a ≤ K * P.pairing x a a) :
    ∃ T : IntegratedTestCompletion P m →L[ℝ] IntegratedTestCompletion Q m,
      ∀ a : V, T (integratedTestInclusion P m a) = integratedTestInclusion Q m a := by
  apply (existsUnique_integratedTestExtension P m Q m LinearMap.id K hK ?_).exists
  intro a
  rw [← integral_const_mul]
  exact integral_mono ((Q.continuous a a).integrable_of_hasCompactSupport (Q.compact a a))
    (((P.continuous a a).integrable_of_hasCompactSupport (P.compact a a)).const_mul _)
    (fun x => bound x a)
end Extension

variable [SigmaCompactSpace (poleOpen p)]

private theorem mass_factor {r : ℝ} (hr : 0 < r) (a b k : ℝ) :
    (r ^ (-(b-k))) ^ 2 = (r ^ (a-b)) ^ 2 * (r ^ (-(a-k))) ^ 2 := by
  rw [← mul_pow, ← Real.rpow_add hr]
  congr 2
  ring

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem target_factor (a b : ℝ) (x : poleOpen p) (u : poleGaugeTargetTests I d) :
    (poleGaugeTargetPairing I d e b).pairing x u u =
      (e.radius x ^ (a-b))^2 * (poleGaugeTargetPairing I d e a).pairing x u u := by
  simp only [poleGaugeTargetPairing_eq, poleGaugeTargetIntegrand]
  rw [mass_factor (e.positive x) a b 1]
  ring

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem source_factor (a b : ℝ) (x : poleOpen p) (u : poleGaugeTests I (p := p)) :
    (poleGaugePotentialPairing I e g b).pairing x u u =
      (e.radius x ^ (a-b))^2 * (poleGaugePotentialPairing I e g a).pairing x u u := by
  simp only [poleGaugePotentialPairing_eq, poleGaugeSobolevIntegrand]
  rw [show (e.radius x ^ (-b))^2 =
    (e.radius x ^ (a-b))^2 * (e.radius x ^ (-a))^2 by simpa using mass_factor (e.positive x) a b 0,
    mass_factor (e.positive x) a b 1]
  ring

omit [I.Boundaryless] in
private theorem exists_target_inclusion (A : MarkedCartesianAtlas C e g) {a b : ℝ} (hab : a ≤ b) :
    ∃ T : PoleGaugeL2Completion I d e a →L[ℝ] PoleGaugeL2Completion I d e b,
      ∀ u : poleGaugeTargetTests I d, T (integratedTestInclusion (poleGaugeTargetPairing I d e a) μ u) =
        integratedTestInclusion (poleGaugeTargetPairing I d e b) μ u := by
  obtain ⟨m, hm, hx⟩ := A.radius_bounded_below
  apply exists_weight_map _ _ _ (sq_nonneg (m ^ (a-b)))
  intro x u
  rw [target_factor a b x u]
  exact mul_le_mul_of_nonneg_right
    (pow_le_pow_left₀ (Real.rpow_nonneg (e.positive x).le _)
      (Real.rpow_le_rpow_of_nonpos hm (hx x) (sub_nonpos.mpr hab)) 2)
    ((poleGaugeTargetPairing I d e a).nonneg x u)

omit [I.Boundaryless] in
private theorem exists_source_inclusion (A : MarkedCartesianAtlas C e g) {a b : ℝ} (hab : a ≤ b) :
    ∃ T : PoleGaugeSobolevCompletion I e g a →L[ℝ] PoleGaugeSobolevCompletion I e g b,
      ∀ u : poleGaugeTests I (p := p), T (integratedTestInclusion (poleGaugePotentialPairing I e g a) μ u) =
        integratedTestInclusion (poleGaugePotentialPairing I e g b) μ u := by
  obtain ⟨m, hm, hx⟩ := A.radius_bounded_below
  apply exists_weight_map _ _ _ (sq_nonneg (m ^ (a-b)))
  intro x u
  rw [source_factor a b x u]
  exact mul_le_mul_of_nonneg_right
    (pow_le_pow_left₀ (Real.rpow_nonneg (e.positive x).le _)
      (Real.rpow_le_rpow_of_nonpos hm (hx x) (sub_nonpos.mpr hab)) 2)
    ((poleGaugePotentialPairing I e g a).nonneg x u)

/-- Primal null values include in order of increasing project weight.
The new completed vector represents precisely the original value and jet. -/
theorem MarkedCartesianAtlas.primalNullValues_mono (A : MarkedCartesianAtlas C e g)
    {a b : ℝ} (hab : a ≤ b) :
    markedPrimalNullValues d e a ⊆ markedPrimalNullValues d e b := by
  obtain ⟨S, hS⟩ := exists_source_inclusion A hab
  obtain ⟨T, hT⟩ := exists_target_inclusion (d := d) A hab
  have hh := (denseRange_poleGaugeSobolevTests I e g a).equalizer
    ((markedGaugeRealization d e b).continuous.comp S.continuous)
    (T.continuous.comp (markedGaugeRealization d e a).continuous) (by
      funext u
      change markedGaugeRealization d e b (S (integratedTestInclusion _ μ u)) =
        T (markedGaugeRealization d e a (integratedTestInclusion _ μ u))
      rw [hS u, markedGaugeRealization_test, markedGaugeRealization_test, hT])
  rintro V ⟨z, hz, J, h⟩
  refine ⟨S z, ?_, J, RepresentsMarkedCovariantJet.changeWeight S hS h⟩
  change markedGaugeRealization d e a z = 0 at hz
  change markedGaugeRealization d e b (S z) = 0
  exact (congrFun hh z).trans (by simp [Function.comp_apply, hz])

/-- Pullback of a null functional retains its restriction to every fixed
complex target test. The dual inclusion runs opposite to the primal inclusion. -/
theorem MarkedFiniteAtlasNorms.formalAdjointNullTests_antitone (N : MarkedFiniteAtlasNorms d A)
    {a b : ℝ} (hab : a ≤ b) : N.formalAdjointNullTests b ⊆ N.formalAdjointNullTests a := by
  let P := N.target (a+1)
  let Q := N.target (b+1)
  obtain ⟨m, hm, hmle⟩ := A.radius_bounded_below
  let K := (m ^ (a-b))^2
  have hK : 0 ≤ K := sq_nonneg _
  have bound (x) (u : poleGaugeTargetTests I d) :
      Q.pairing.pairing x u u ≤ Q.constant * K * P.constant * P.pairing.pairing x u u := by
    have weight := Real.rpow_le_rpow_of_nonpos hm (hmle x) (sub_nonpos.mpr hab)
    have hw := pow_le_pow_left₀ (Real.rpow_nonneg (e.positive x).le _) weight 2
    have hq := (Q.pairing_bounds x u).1
    have hp := (P.pairing_bounds x u).2
    rw [target_factor (a+1) (b+1) x u, show a+1-(b+1) = a-b by ring] at hq
    calc
      _ ≤ _ := hq
      _ ≤ Q.constant * (K * (P.constant * P.pairing.pairing x u u)) :=
        mul_le_mul_of_nonneg_left (mul_le_mul hw hp ((poleGaugeTargetPairing I d e (a+1)).nonneg x u) hK)
          (zero_le_one.trans Q.one_le_constant)
      _ = _ := by ring
  obtain ⟨U, hU⟩ := exists_weight_map P.pairing Q.pairing μ
    (mul_nonneg (mul_nonneg (zero_le_one.trans Q.one_le_constant) hK)
      (zero_le_one.trans P.one_le_constant)) bound
  let J := hilbertComplexOperator U
  have hj (v : poleGaugeTargetTests I d × poleGaugeTargetTests I d) :
      J (complexSobolevTest P.pairing μ v) = complexSobolevTest Q.pairing μ v :=
    (hilbertComplexOperator_pair U _ _).trans (congrArg₂ hilbertComplexPair (hU v.1) (hU v.2))
  rintro w ⟨L, hann, htest⟩
  refine ⟨L.comp J, ?_, fun v => (congrArg L (hj v)).trans (htest v)⟩
  have eqzero := (denseRange_complexSobolevTest (N.source a).pairing μ).equalizer
    ((L.comp J).continuous.comp (N.complexOperator a).continuous)
    (continuous_const (y := (0 : ℂ))) (by
      funext v
      let D (c : ℝ) := (markedTargetShiftTest d e c (c+1)).comp (poleGaugeDifferential I d e)
      have he (u : poleGaugeTests I (p := p)) : D a u = D b u := by
        simp only [D, LinearMap.comp_apply, markedTargetShiftTest, LinearMap.coe_mk, AddHom.coe_mk,
          show a+1-a-2 = b+1-b-2 by ring]
      have hx (c : ℝ) := N.complexOperator_test c v.1 v.2
      change ∀ c : ℝ, N.complexOperator c (complexSobolevTest (N.source c).pairing μ v) =
        complexSobolevTest (N.target (c+1)).pairing μ (D c v.1, D c v.2) at hx
      change L (J (N.complexOperator a (complexSobolevTest (N.source a).pairing μ v))) = 0
      rw [hx a, hj, he v.1, he v.2, ← hx b]
      exact hann _)
  exact congrFun eqzero


end SmoothPoincare.MasterTwo
