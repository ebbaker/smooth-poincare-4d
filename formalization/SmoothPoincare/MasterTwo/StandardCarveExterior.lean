import SmoothPoincare.MasterTwo.StandardCarveInverse
import SmoothPoincare.MasterTwo.StandardCarveSphereCollar

/-! # The bounded exterior of the two canonical rounded carves

Use the physical unit direction and signed level on both enlarged charts.
The ordinary central point has level -1 in polar coordinates. The upper
bound is the actual sheared graph on each chart and zero off both charts.
-/

open scoped ComplexConjugate
open Set

namespace SmoothPoincare.MasterTwo

noncomputable section

/-- The upper graph read in the actual normal coordinate of the active chart. -/
def standardTwoCarveHeight (p : StandardCarveDirectionLevel) : ℝ :=
  let height (z : ℂ) := standardRoundedCarve.height (Real.exp (-p.2) • ((8 : ℝ) • conj z))
  if ‖p.1.val.2‖ < 1 / 2 then height p.1.val.2
  else if ‖p.1.val.1‖ < 1 / 2 then height p.1.val.1 else 0

/-- Both rounded graphs and the closed ball below them, in polar representatives. -/
def standardTwoCarveExterior : Set StandardCarveDirectionLevel :=
  {p | -1 ≤ p.2 ∧ p.2 ≤ standardTwoCarveHeight p}

/-- Check a statement on the two enlarged attaching charts and their common complement. -/
private theorem chart_cases {C : StandardCarveDirectionLevel → Prop}
    (h₁ : ∀ θ w hθ hw t, C (standardCarveFirstChartPoint θ w hθ hw t))
    (h₂ : ∀ θ w hθ hw t, C (standardCarveSecondChartPoint θ w hθ hw t))
    (h₀ : ∀ p, ¬ ‖p.1.val.2‖ < 1 / 2 → ¬ ‖p.1.val.1‖ < 1 / 2 → C p)
    (p : StandardCarveDirectionLevel) : C p := by
  by_cases h : ‖p.1.val.2‖ < 1 / 2
  · obtain ⟨θ, w, hθ, hw, he⟩ := standardCarveFirstChart_coverage p.1.property h
    have e : p = standardCarveFirstChartPoint θ w hθ hw p.2 := Prod.ext (Subtype.ext he) rfl
    exact e ▸ h₁ θ w hθ hw _
  by_cases h' : ‖p.1.val.1‖ < 1 / 2
  · obtain ⟨θ, w, hθ, hw, he⟩ := standardCarveSecondChart_coverage p.1.property h'
    have e : p = standardCarveSecondChartPoint θ w hθ hw p.2 := Prod.ext (Subtype.ext he) rfl
    exact e ▸ h₂ θ w hθ hw _
  exact h₀ p h h'

private theorem height_first {θ w : ℂ} (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4) (t : ℝ) :
    standardTwoCarveHeight (standardCarveFirstChartPoint θ w hθ hw t) =
      standardRoundedCarve.height (Real.exp (-t) • w) := by
  have hm := roundedCarveFirstAttachment_margin hθ hw
  simp only [standardTwoCarveHeight, standardCarveFirstChartPoint,
    ite_eq_left hm.1, (standardCarveFirstChart_recover hθ hw).2]

private theorem height_second {θ w : ℂ} (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4) (t : ℝ) :
    standardTwoCarveHeight (standardCarveSecondChartPoint θ w hθ hw t) =
      standardRoundedCarve.height (Real.exp (-t) • w) := by
  have hm := roundedCarveSecondAttachment_margin hθ hw
  simp only [standardTwoCarveHeight, standardCarveSecondChartPoint,
    ite_eq_right (not_lt_of_ge hm.2.le), ite_eq_left hm.1, (standardCarveSecondChart_recover hθ hw).2]

private theorem shellFlatten_lower (w : ℂ) (t : ℝ) :
    -1 ≤ (standardRoundedCarve.shellFlatten (w, t)).2 ↔ -1 ≤ t := by
  let q := RoundedCarveProfile.shellShear (w, t)
  have hd : standardRoundedCarve.fiber q.1 (-1) = -1 :=
    standardRoundedCarve.fiber_eq_self_of_deep _ (by norm_num)
  change -1 ≤ (standardRoundedCarve.flatten q).2 ↔ -1 ≤ q.2
  rw [← (standardRoundedCarve.fiber_strictMono q.1).le_iff_le (a := -1)
    (b := (standardRoundedCarve.flatten q).2), hd, standardRoundedCarve.fiber_flatten_snd]

/-- A point is on the rounded exterior precisely when its physical image is
in the flat polar ball, including both boundary and center levels. -/
theorem standardTwoCarveExterior_iff (p : StandardCarveDirectionLevel) :
    p ∈ standardTwoCarveExterior ↔ (standardCarveFlattenBothOnDirectionLevel p).2 ∈ Icc (-1 : ℝ) 0 := by
  apply chart_cases (C := fun p ↦ p ∈ standardTwoCarveExterior ↔
    (standardCarveFlattenBothOnDirectionLevel p).2 ∈ Icc (-1 : ℝ) 0) _ _ _ p
  · intro θ w hθ hw t
    rw [standardCarveFlattenBothOnDirectionLevel_first hθ hw]
    change (-1 ≤ t ∧ t ≤ standardTwoCarveHeight _) ↔
      (-1 ≤ (standardRoundedCarve.shellFlatten (w, t)).2 ∧
        (standardRoundedCarve.shellFlatten (w, t)).2 ≤ 0)
    rw [height_first, shellFlatten_lower]
    exact and_congr_right fun _ ↦
      (standardRoundedCarve.flatten_snd_le_zero_iff (RoundedCarveProfile.shellShear (w, t))).symm
  · intro θ w hθ hw t
    rw [standardCarveFlattenBothOnDirectionLevel_second hθ hw]
    change (-1 ≤ t ∧ t ≤ standardTwoCarveHeight _) ↔
      (-1 ≤ (standardRoundedCarve.shellFlatten (w, t)).2 ∧
        (standardRoundedCarve.shellFlatten (w, t)).2 ≤ 0)
    rw [height_second, shellFlatten_lower]
    exact and_congr_right fun _ ↦
      (standardRoundedCarve.flatten_snd_le_zero_iff (RoundedCarveProfile.shellShear (w, t))).symm
  · intro p h₁ h₂
    rw [standardCarveFlattenBothOnDirectionLevel_eq_self h₁ h₂]
    simp only [standardTwoCarveExterior, mem_ofPred_eq, standardTwoCarveHeight, ite_eq_right h₁,
      ite_eq_right h₂, mem_Icc]

/-- A point of either upper graph or the unchanged spherical patch flattens
to the original level zero, with the converse on every unit direction. -/
theorem standardTwoCarve_boundary_iff (p : StandardCarveDirectionLevel) :
    (standardCarveFlattenBothOnDirectionLevel p).2 = 0 ↔ p.2 = standardTwoCarveHeight p := by
  apply chart_cases (C := fun p ↦ (standardCarveFlattenBothOnDirectionLevel p).2 = 0 ↔ p.2 = standardTwoCarveHeight p) _ _ _ p
  · intro θ w hθ hw t
    rw [standardCarveFlattenBothOnDirectionLevel_first hθ hw, height_first]
    exact standardRoundedCarve.shellFlatten_boundary_iff (w, t)
  · intro θ w hθ hw t
    rw [standardCarveFlattenBothOnDirectionLevel_second hθ hw, height_second]
    exact standardRoundedCarve.shellFlatten_boundary_iff (w, t)
  · intro p h₁ h₂
    simp only [standardCarveFlattenBothOnDirectionLevel_eq_self h₁ h₂, standardTwoCarveHeight,
      ite_eq_right h₁, ite_eq_right h₂]

/-- The unmodified deep ball is the same in both orders, including the polar center. -/
theorem standardTwoCarve_deep {p : StandardCarveDirectionLevel} (ht : p.2 ≤ -(1/16 : ℝ)) :
    standardCarveFlattenBothOnDirectionLevel p = p := by
  apply chart_cases (C := fun p ↦ p.2 ≤ -(1/16 : ℝ) → standardCarveFlattenBothOnDirectionLevel p = p) _ _ _ p ht
  · intro θ w hθ hw t h
    rw [standardCarveFlattenBothOnDirectionLevel_first hθ hw]
    have he := (standardRoundedCarve.shellMaps_eq_self (w, t) (Or.inl h)).2
    simp only [he]
  · intro θ w hθ hw t h
    rw [standardCarveFlattenBothOnDirectionLevel_second hθ hw]
    have he := (standardRoundedCarve.shellMaps_eq_self (w, t) (Or.inl h)).2
    simp only [he]
  · intro p h₁ h₂ _
    exact standardCarveFlattenBothOnDirectionLevel_eq_self h₁ h₂

private theorem norm_sq_radial (r : ℝ) (x : {x : ℂ × ℂ // ‖x.1‖ ^ 2 + ‖x.2‖ ^ 2 = 1}) :
    ‖(r • x.val).1‖ ^ 2 + ‖(r • x.val).2‖ ^ 2 = r ^ 2 := by
  change ‖r • x.val.1‖ ^ 2 + ‖r • x.val.2‖ ^ 2 = _
  rw [norm_smul, norm_smul, Real.norm_eq_abs, mul_pow, mul_pow, ← mul_add, x.property,
    mul_one, sq_abs]

/-- The polar ball has exactly one physical point at its bottom level.
At every other level its physical value determines the unit direction. -/
theorem standardCarve_polar_eq_iff {p q : StandardCarveDirectionLevel}
    (hp : -1 ≤ p.2) (hq : -1 ≤ q.2) :
    (1 + p.2) • p.1.val = (1 + q.2) • q.1.val ↔
      p = q ∨ (p.2 = -1 ∧ q.2 = -1) := by
  constructor
  · intro he
    have hsq := congrArg (fun z : ℂ × ℂ => ‖z.1‖ ^ 2 + ‖z.2‖ ^ 2) he
    change ‖((1 + p.2) • p.1.val).1‖ ^ 2 + ‖((1 + p.2) • p.1.val).2‖ ^ 2 =
      ‖((1 + q.2) • q.1.val).1‖ ^ 2 + ‖((1 + q.2) • q.1.val).2‖ ^ 2 at hsq
    rw [norm_sq_radial, norm_sq_radial] at hsq
    have hr : 1 + p.2 = 1 + q.2 := (sq_eq_sq₀ (by linarith) (by linarith)).mp hsq
    have ht : p.2 = q.2 := by linarith
    by_cases hz : 1 + p.2 = 0
    · right
      constructor <;> linarith
    · rw [← hr] at he
      have hdir := congrArg (fun z : ℂ × ℂ => (1 + p.2)⁻¹ • z) he
      simp only [smul_smul, inv_mul_cancel₀ hz, one_smul] at hdir
      exact Or.inl (Prod.ext (Subtype.ext hdir) ht)
  · rintro (rfl | ⟨hp', hq'⟩)
    · rfl
    · simp [hp', hq']

/-- Every point of the ordinary closed complex two-ball has a flat polar representative. -/
theorem standardCarve_ball_polar {z : ℂ × ℂ}
    (hz : ‖z.1‖ ^ 2 + ‖z.2‖ ^ 2 ≤ 1) :
    ∃ p : StandardCarveDirectionLevel, p.2 ∈ Icc (-1 : ℝ) 0 ∧ (1 + p.2) • p.1.val = z := by
  let r := Real.sqrt (‖z.1‖ ^ 2 + ‖z.2‖ ^ 2)
  have hnon : 0 ≤ ‖z.1‖ ^ 2 + ‖z.2‖ ^ 2 := by positivity
  have hr : 0 ≤ r := Real.sqrt_nonneg _
  have hr2 : r ^ 2 = ‖z.1‖ ^ 2 + ‖z.2‖ ^ 2 := Real.sq_sqrt hnon
  by_cases h0 : r = 0
  · have hz₁ : z.1 = 0 := norm_eq_zero.mp (by nlinarith [sq_nonneg ‖z.2‖, norm_nonneg z.1])
    have hz₂ : z.2 = 0 := norm_eq_zero.mp (by nlinarith [sq_nonneg ‖z.1‖, norm_nonneg z.2])
    refine ⟨(⟨(1, 0), by simp⟩, -1), ⟨le_rfl, by norm_num⟩, ?_⟩
    have he : z = 0 := Prod.ext hz₁ hz₂
    simp [he]
  · let x := r⁻¹ • z
    have hx : ‖x.1‖ ^ 2 + ‖x.2‖ ^ 2 = 1 := by
      change ‖r⁻¹ • z.1‖ ^ 2 + ‖r⁻¹ • z.2‖ ^ 2 = _
      rw [norm_smul, norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr hr), mul_pow, mul_pow,
        ← mul_add, ← hr2, ← mul_pow, inv_mul_cancel₀ h0, one_pow]
    refine ⟨(⟨x, hx⟩, r - 1), ⟨by change -1 ≤ r - 1; linarith,
      by change r - 1 ≤ 0; nlinarith⟩, ?_⟩
    change (1 + (r - 1)) • (r⁻¹ • z) = z
    rw [show 1 + (r - 1) = r by ring, smul_smul, mul_inv_cancel₀ h0, one_smul]

/-- The two physical flattenings restrict to a bijection on the whole bounded polar model. -/
theorem standardTwoCarveExterior_bijOn :
    BijOn standardCarveFlattenBothOnDirectionLevel standardTwoCarveExterior
      {p | p.2 ∈ Icc (-1 : ℝ) 0} := by
  refine ⟨fun p hp ↦ (standardTwoCarveExterior_iff p).mp hp,
    standardCarveFlattenBothOnDirectionLevel_injective.injOn, ?_⟩
  intro p (hp : p.2 ∈ Icc (-1 : ℝ) 0)
  obtain ⟨q, hq⟩ := standardCarveFlattenBothOnDirectionLevel_exists_preimage p hp.2
  exact ⟨q, (standardTwoCarveExterior_iff q).mpr (hq ▸ hp), hq⟩

/-- In Cartesian coordinates the image is exactly the ordinary closed four-ball. -/
theorem standardTwoCarveExterior_ball_image :
    (standardCarveDirectionLevelPhysical ∘ standardCarveFlattenBothOnDirectionLevel) ''
      standardTwoCarveExterior = {z : ℂ × ℂ | ‖z.1‖ ^ 2 + ‖z.2‖ ^ 2 ≤ 1} := by
  ext z
  constructor
  · rintro ⟨p, hp, rfl⟩
    let q := standardCarveFlattenBothOnDirectionLevel p
    obtain ⟨hl, hu⟩ := (standardTwoCarveExterior_iff p).mp hp
    change -1 ≤ q.2 at hl
    change q.2 ≤ 0 at hu
    change ‖((1 + q.2) • q.1.val).1‖ ^ 2 + ‖((1 + q.2) • q.1.val).2‖ ^ 2 ≤ 1
    rw [norm_sq_radial]
    nlinarith [mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ 2 + q.2 by linarith) hu]
  · intro hz
    obtain ⟨p, hp, he⟩ := standardCarve_ball_polar hz
    obtain ⟨q, hq, heq⟩ := standardTwoCarveExterior_bijOn.surjOn hp
    exact ⟨q, hq, (congrArg standardCarveDirectionLevelPhysical heq).trans he⟩

private theorem flatten_at_center_iff (p : StandardCarveDirectionLevel) :
    (standardCarveFlattenBothOnDirectionLevel p).2 = -1 ↔ p.2 = -1 := by
  constructor
  · intro h
    let q := standardCarveFlattenBothOnDirectionLevel p
    have hd : q.2 ≤ -(1/16 : ℝ) := by change q.2 = -1 at h; linarith
    have he : q = p := standardCarveFlattenBothOnDirectionLevel_injective (standardTwoCarve_deep hd)
    exact (congrArg Prod.snd he).symm.trans h
  · intro h
    rw [standardTwoCarve_deep (p := p) (by rw [h]; norm_num), h]

/-- On the actual exterior the only repeated physical point comes from the polar center. -/
theorem standardTwoCarveExterior_physical_eq_iff {p q : StandardCarveDirectionLevel}
    (hp : p ∈ standardTwoCarveExterior) (hq : q ∈ standardTwoCarveExterior) :
    standardCarveDirectionLevelPhysical (standardCarveFlattenBothOnDirectionLevel p) =
      standardCarveDirectionLevelPhysical (standardCarveFlattenBothOnDirectionLevel q) ↔
        p = q ∨ (p.2 = -1 ∧ q.2 = -1) := by
  unfold standardCarveDirectionLevelPhysical
  rw [standardCarve_polar_eq_iff ((standardTwoCarveExterior_iff p).mp hp).1
    ((standardTwoCarveExterior_iff q).mp hq).1, standardCarveFlattenBothOnDirectionLevel_injective.eq_iff,
    flatten_at_center_iff, flatten_at_center_iff]

/-- The lifted signed collar lies in the compact exterior exactly on its inward half. -/
theorem standardTwoCarveExterior_collar_iff (p : StandardCarveDirectionLevel) (hs : |p.2| < 1 / 64) :
    standardCarveSphereCollarLift p hs ∈ standardTwoCarveExterior ↔ 0 ≤ p.2 := by
  rw [standardTwoCarveExterior_iff, standardCarveSphereCollarLift_flatten]
  change -1 ≤ -p.2 ∧ -p.2 ≤ 0 ↔ 0 ≤ p.2
  have hbound := (abs_lt.mp hs).2
  constructor
  · intro ⟨_, h⟩
    linarith
  · intro h
    constructor <;> linarith

/-- Every point of the rounded graph is the lift of the original boundary
direction read from the flattened point. This checks exhaustion of the graph. -/
theorem standardTwoCarve_boundary_lift_iff (p : StandardCarveDirectionLevel) :
    p.2 = standardTwoCarveHeight p ↔
      p = standardCarveSphereCollarLift ((standardCarveFlattenBothOnDirectionLevel p).1, 0)
        (by norm_num) := by
  rw [← standardTwoCarve_boundary_iff]
  constructor
  · intro hp
    apply standardCarveFlattenBothOnDirectionLevel_injective
    rw [standardCarveSphereCollarLift_flatten]
    exact Prod.ext rfl (hp.trans (neg_zero : -(0 : ℝ) = 0).symm)
  · intro he
    have h := congrArg (fun q => (standardCarveFlattenBothOnDirectionLevel q).2) he
    simpa only [standardCarveSphereCollarLift_flatten, neg_zero] using h

end
end SmoothPoincare.MasterTwo
