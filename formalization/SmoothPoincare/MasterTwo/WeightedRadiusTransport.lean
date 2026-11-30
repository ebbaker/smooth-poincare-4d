import SmoothPoincare.MasterTwo.WeightedMarkedWeakDomain

/-! # Multiplication by the marked radius on the physical target
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input bcacf7aa and its reviewed smooth-pencil working tree. -/

noncomputable section
open Bundle DifferentialGeometry MeasureTheory Filter
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p}
  (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

omit [I.Boundaryless] in
private theorem targetTest_ext {v w : poleGaugeTargetTests I d}
    (h : ∀ x, (v.val.1 x, (v.val.2 x : PoleTwoForm)) = (w.val.1 x, (w.val.2 x : PoleTwoForm))) :
    v = w := by
  apply Subtype.ext
  exact Prod.ext (ContMDiffMap.ext fun x => congrArg Prod.fst (h x))
    (ContMDiffSection.ext fun x => congrArg Prod.snd (h x))

set_option backward.isDefEq.respectTransparency false in
/-- The exponent is the difference of the two target indices. The physical
order-zero weight at index δ is δ−1. -/
def markedTargetShiftTest (δ η : ℝ) : poleGaugeTargetTests I d →ₗ[ℝ] poleGaugeTargetTests I d where
  toFun := poleGaugeAdjointTest d e ((η - δ - 2)/2)
  map_add' v w := by
    apply targetTest_ext d
    intro x
    apply Prod.ext
    · change _ * (v.val.1 x + w.val.1 x) = _ * _ + _ * _
      rw [mul_add]
    · change (e.radius x ^ (2*((η-δ-2)/2)+2)) • ((v.val.2 x : PoleTwoForm) + (w.val.2 x : PoleTwoForm)) = _
      exact smul_add _ _ _
  map_smul' c v := by
    apply targetTest_ext d
    intro x
    apply Prod.ext
    · change _ * (c * v.val.1 x) = c * (_ * _)
      ring
    · exact smul_comm (e.radius x ^ (2*((η-δ-2)/2)+2)) c (v.val.2 x : PoleTwoForm)

omit [I.Boundaryless] in
theorem markedTargetShiftTest_apply (δ η : ℝ) (u : poleGaugeTargetTests I d) (x : poleOpen p) :
    let v := markedTargetShiftTest d e δ η u
    (v.val.1 x, (v.val.2 x : PoleTwoForm)) =
      (e.radius x ^ (η-δ) * u.val.1 x, e.radius x ^ (η-δ) • (u.val.2 x : PoleTwoForm)) := by
  simpa only [markedTargetShiftTest, LinearMap.coe_mk, AddHom.coe_mk, show 2*((η-δ-2)/2)+2 = η-δ by ring] using
    poleGaugeAdjointTest_apply d e ((η-δ-2)/2) u x

omit [I.Boundaryless] in
theorem markedTargetShiftTest_inverse (δ η : ℝ) (u : poleGaugeTargetTests I d) :
    markedTargetShiftTest d e η δ (markedTargetShiftTest d e δ η u) = u := by
  apply targetTest_ext d
  intro x
  rw [markedTargetShiftTest_apply]
  have h := markedTargetShiftTest_apply d e δ η u x
  have h₁ := congrArg Prod.fst h
  have h₂ := congrArg Prod.snd h
  dsimp only at h₁ h₂
  rw [h₁, h₂]
  rw [← mul_assoc, smul_smul, ← Real.rpow_add (e.positive x),
    show δ-η+(η-δ)=0 by ring, Real.rpow_zero, one_mul, one_smul]

set_option backward.isDefEq.respectTransparency false in
omit [I.Boundaryless] in
private theorem shift_pairing (δ η : ℝ) (u : poleGaugeTargetTests I d) (x : poleOpen p) :
    (poleGaugeTargetPairing I d e η).pairing x (markedTargetShiftTest d e δ η u)
      (markedTargetShiftTest d e δ η u) = (poleGaugeTargetPairing I d e δ).pairing x u u := by
  rw [poleGaugeTargetPairing_eq, poleGaugeTargetPairing_eq]
  unfold poleGaugeTargetIntegrand
  have h := markedTargetShiftTest_apply d e δ η u x
  have h₁ := congrArg Prod.fst h
  have h₂ := congrArg Prod.snd h
  dsimp only at h₁ h₂ ⊢
  rw [h₁, h₂]
  simp only [map_smul, smul_apply, smul_eq_mul]
  have hpow : e.radius x ^ (-(η-1)) * e.radius x ^ (η-δ) = e.radius x ^ (-(δ-1)) := by
    rw [← Real.rpow_add (e.positive x)]
    congr 1; ring
  rw [← hpow]
  ring

variable [SigmaCompactSpace (poleOpen p)]
local notation "μ" => poleGaugeVolume I e g
local notation "ι" => integratedTestInclusion (poleGaugeTargetPairing I d e _) μ

private def completedShift (δ η : ℝ) : PoleGaugeL2Completion I d e δ →L[ℝ] PoleGaugeL2Completion I d e η :=
  (existsUnique_integratedTestExtension (poleGaugeTargetPairing I d e δ) μ
    (poleGaugeTargetPairing I d e η) μ (markedTargetShiftTest d e δ η) 1 zero_le_one
    (fun a => by simp only [one_mul, shift_pairing, le_refl])).exists.choose

omit [I.Boundaryless] in
private theorem completedShift_test (δ η : ℝ) (u : poleGaugeTargetTests I d) :
    completedShift d e δ η (ι u) = ι (markedTargetShiftTest d e δ η u) :=
  (existsUnique_integratedTestExtension (poleGaugeTargetPairing I d e δ) μ
    (poleGaugeTargetPairing I d e η) μ (markedTargetShiftTest d e δ η) 1 zero_le_one
    (fun a => by simp only [one_mul, shift_pairing, le_refl])).exists.choose_spec u

omit [I.Boundaryless] in
private theorem completedShift_inverse (δ η : ℝ) (u : PoleGaugeL2Completion I d e δ) :
    completedShift d e η δ (completedShift d e δ η u) = u := by
  exact congrFun ((denseRange_poleGaugeL2Tests I d e δ).equalizer
    ((completedShift d e η δ).continuous.comp (completedShift d e δ η).continuous) continuous_id
    (by funext a; dsimp only [Function.comp_apply, id_eq]; rw [completedShift_test d e δ η a, completedShift_test d e η δ, markedTargetShiftTest_inverse d e δ η a])) u

/-- Exact Hilbert isometry on all global target completions. -/
def markedTargetWeightIsometry (δ η : ℝ) : PoleGaugeL2Completion I d e δ ≃ₗᵢ[ℝ] PoleGaugeL2Completion I d e η where
  toFun := completedShift d e δ η
  invFun := completedShift d e η δ
  map_add' := map_add _
  map_smul' := map_smul _
  left_inv := completedShift_inverse d e δ η
  right_inv := completedShift_inverse d e η δ
  norm_map' := by
    intro z
    apply congrFun ((denseRange_poleGaugeL2Tests I d e δ).equalizer
      (completedShift d e δ η).continuous.norm continuous_norm ?_) z
    funext a
    change ‖completedShift d e δ η (ι a)‖ = ‖ι a‖
    rw [completedShift_test d e δ η a]
    have hs := norm_sq_integratedTestInclusion (poleGaugeTargetPairing I d e η) μ (markedTargetShiftTest d e δ η a)
    have ht := norm_sq_integratedTestInclusion (poleGaugeTargetPairing I d e δ) μ a
    simp_rw [shift_pairing d e δ η a] at hs
    exact (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp (hs.trans ht.symm)

omit [I.Boundaryless] in
theorem markedTargetWeightIsometry_test (δ η : ℝ) (u : poleGaugeTargetTests I d) :
    markedTargetWeightIsometry d e δ η (ι u) = ι (markedTargetShiftTest d e δ η u) :=
  completedShift_test d e δ η u

/-- Real cylinder operator at the common order-zero coefficient weight δ. -/
def markedRadiusRealization (δ : ℝ) :
    PoleGaugeSobolevCompletion I e g δ →L[ℝ] PoleGaugeL2Completion I d e (δ+1) :=
  (markedTargetWeightIsometry d e δ (δ+1)).toContinuousLinearEquiv.toContinuousLinearMap.comp
    (markedGaugeRealization d e δ)

theorem markedRadiusRealization_test (δ : ℝ) (a : poleGaugeTests I (p := p)) :
    markedRadiusRealization d e δ
      (integratedTestInclusion (poleGaugePotentialPairing I e g δ) μ a) =
    ι (markedTargetShiftTest d e δ (δ+1) (poleGaugeDifferential I d e a)) := by
  change markedTargetWeightIsometry d e δ (δ+1) (markedGaugeRealization d e δ _) = _
  rw [markedGaugeRealization_test, markedTargetWeightIsometry_test]

end SmoothPoincare.MasterTwo
