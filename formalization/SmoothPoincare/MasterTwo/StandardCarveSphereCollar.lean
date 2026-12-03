import SmoothPoincare.MasterTwo.StandardCarveOrder

/-! # The whole signed collar of the standard simultaneous carve

The CRV E01 parametrization uses the given unit direction on the flat sphere
and either enlarged attaching chart. The expansion is stationary in the
angular fringe, so the same radial collar extends across the common complement.
-/

open Filter Set
open scoped ComplexConjugate ContDiff Topology

namespace SmoothPoincare.MasterTwo

noncomputable section

private theorem standardRoundedCarve_collar_eq_self_of_height_eq_zero (w : ℂ) (s : ℝ)
    (h : standardRoundedCarve.height (Real.exp s • w) = 0) :
    standardRoundedCarve.shellExpand (w, -s) = (w, -s) :=
  (standardRoundedCarve.shellMaps_eq_self (w, -s) (.inr (by
    simpa only [RoundedCarveProfile.shellShear, neg_neg] using h))).1

/-- In the angular fringe the graph height vanishes and the physical lift is unchanged. -/
theorem standardRoundedCarve_collar_fringe (w : ℂ) {s : ℝ}
    (hu : 2 ≤ ‖Real.exp s • w‖) :
    standardRoundedCarve.height (Real.exp s • w) = 0 ∧
      standardRoundedCarve.shellExpand (w, -s) = (w, -s) := by
  have h := standardRoundedCarve_outer _ (roundedCarve_exp_delta_lt_two.le.trans hu)
  exact ⟨h, standardRoundedCarve_collar_eq_self_of_height_eq_zero w s h⟩

/-- The signed lift stays in the enlarged chart for its entire angular disk. -/
theorem standardRoundedCarve_collar_bounds_enlarged (w : ℂ) (hw : ‖w‖ < 4) {s : ℝ}
    (hs : |s| < 1 / 64) :
    let q := standardRoundedCarve.shellExpand (w, -s)
    (-(1 / 8 : ℝ) < q.2 ∧ q.2 < 5 / 8 ∧ ‖q.1‖ < 4) := by
  by_cases hu : ‖Real.exp s • w‖ < 2
  · rw [standardRoundedCarve.shellExpand_collar w hs]
    exact standardRoundedCarve_collar_bounds w hs hu
  · rw [(standardRoundedCarve_collar_fringe w (le_of_not_gt hu)).2]
    exact ⟨by linarith [(abs_lt.mp hs).2], by linarith [(abs_lt.mp hs).1], hw⟩

/-- The sign of the original collar parameter records which side of the rounded graph
the lift occupies. The zero slice is exactly on the graph in the sheared coordinates. -/
theorem standardRoundedCarve_collar_graph (w : ℂ) {s : ℝ} (hs : |s| < 1 / 64) :
    let q := standardRoundedCarve.shellExpand (w, -s)
    let u := (RoundedCarveProfile.shellShear q).1
    u = Real.exp s • w ∧
      (q.2 ≤ standardRoundedCarve.height u ↔ 0 ≤ s) ∧
      (q.2 = standardRoundedCarve.height u ↔ s = 0) := by
  rw [standardRoundedCarve.shellExpand_collar w hs]
  have hu : ∀ (t : ℝ) (u : ℂ),
      (RoundedCarveProfile.shellShear (Real.exp t • u, t)).1 = u := by
    intro t u
    change (RoundedCarveProfile.shellShear (RoundedCarveProfile.shellUnshear (u, t))).1 = u
    rw [RoundedCarveProfile.shellShear_unshear]
  dsimp only
  rw [hu]
  exact ⟨rfl, ⟨by intro h; linarith, by intro h; linarith⟩,
    ⟨by intro h; linarith, by intro h; linarith⟩⟩

private abbrev CarveCollarAmbient := (ℂ × ℂ) × ℝ

private def carveCollarPlane (p : CarveCollarAmbient) : ℂ × ℝ :=
  standardRoundedCarve.shellExpand ((8 : ℝ) • conj p.1.2, -p.2)

private def carveCollarFirstValue (p : CarveCollarAmbient) : CarveCollarAmbient :=
  let q := carveCollarPlane p
  (roundedCarveFirstAttachment (p.1.1 / (‖p.1.1‖ : ℂ)) q.1, q.2)

private def carveCollarSwap (p : CarveCollarAmbient) : CarveCollarAmbient := (p.1.swap, p.2)

private def carveCollarSecondValue (p : CarveCollarAmbient) : CarveCollarAmbient :=
  carveCollarSwap (carveCollarFirstValue (carveCollarSwap p))

/-- The lifted collar as an angular direction and signed rounded level.
Its sphere and parameter constraints are stated in `standardCarveSphereCollarDomain`. -/
def standardCarveSphereCollarValue (p : (ℂ × ℂ) × ℝ) : (ℂ × ℂ) × ℝ := by
  classical
  exact if ‖p.1.2‖ < 1 / 2 then carveCollarFirstValue p
    else if ‖p.1.1‖ < 1 / 2 then carveCollarSecondValue p
    else (p.1, -p.2)

/-- The entire sphere with the fixed two-sided parameter interval. -/
def standardCarveSphereCollarDomain : Set ((ℂ × ℂ) × ℝ) :=
  {p | ‖p.1.1‖ ^ 2 + ‖p.1.2‖ ^ 2 = 1 ∧ |p.2| < 1 / 64}

/-- On the complement of the two enlarged charts, the lift has its original angular
direction and radial level. -/
theorem standardCarveSphereCollarValue_eq_self_off_charts (p : (ℂ × ℂ) × ℝ)
    (h₁ : 1 / 2 ≤ ‖p.1.2‖) (h₂ : 1 / 2 ≤ ‖p.1.1‖) :
    standardCarveSphereCollarValue p = (p.1, -p.2) := by
  simp only [standardCarveSphereCollarValue, ite_eq_right h₁.not_gt, ite_eq_right h₂.not_gt]

/-- The first chart of the collar keeps its unit phase and uses the physical shell expansion. -/
theorem standardCarveSphereCollarValue_first {θ w : ℂ} (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4)
    (s : ℝ) :
    let q := standardRoundedCarve.shellExpand (w, -s)
    standardCarveSphereCollarValue (roundedCarveFirstAttachment θ w, s) =
      (roundedCarveFirstAttachment θ q.1, q.2) := by
  have h := standardCarveFirstChart_recover hθ hw
  simp only [standardCarveSphereCollarValue,
    ite_eq_left (roundedCarveFirstAttachment_margin hθ hw).1, carveCollarFirstValue,
    carveCollarPlane, h.1, h.2]

/-- The second chart uses its own physical attaching parametrization. -/
theorem standardCarveSphereCollarValue_second {θ w : ℂ} (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4)
    (s : ℝ) :
    let q := standardRoundedCarve.shellExpand (w, -s)
    standardCarveSphereCollarValue (roundedCarveSecondAttachment θ w, s) =
      (roundedCarveSecondAttachment θ q.1, q.2) := by
  have hm := roundedCarveSecondAttachment_margin hθ hw
  rw [standardCarveSphereCollarValue, ite_eq_right hm.2.not_gt, ite_eq_left hm.1]
  have h := standardCarveFirstChart_recover hθ hw
  simp only [carveCollarSecondValue, carveCollarSwap, carveCollarFirstValue, carveCollarPlane,
    roundedCarveSecondAttachment, Prod.swap_swap, h.1, h.2]

private theorem unit_standardCarveSphereCollarValue {p : (ℂ × ℂ) × ℝ}
    (hp : p ∈ standardCarveSphereCollarDomain) :
    ‖(standardCarveSphereCollarValue p).1.1‖ ^ 2 + ‖(standardCarveSphereCollarValue p).1.2‖ ^ 2 =
      1 := by
  rcases p with ⟨x, s⟩
  change (‖x.1‖ ^ 2 + ‖x.2‖ ^ 2 = 1) ∧ |s| < 1 / 64 at hp
  by_cases h₁ : ‖x.2‖ < 1 / 2
  · obtain ⟨θ, w, hθ, hw, rfl⟩ := standardCarveFirstChart_coverage hp.1 h₁
    rw [standardCarveSphereCollarValue_first hθ hw]
    exact roundedCarveFirstAttachment_norm_sq hθ (standardRoundedCarve_collar_bounds_enlarged w hw hp.2).2.2
  · by_cases h₂ : ‖x.1‖ < 1 / 2
    · obtain ⟨θ, w, hθ, hw, rfl⟩ := standardCarveSecondChart_coverage hp.1 h₂
      rw [standardCarveSphereCollarValue_second hθ hw]
      exact roundedCarveSecondAttachment_norm_sq hθ (standardRoundedCarve_collar_bounds_enlarged w hw hp.2).2.2
    · rw [standardCarveSphereCollarValue_eq_self_off_charts _ (le_of_not_gt h₁) (le_of_not_gt h₂)]
      exact hp.1

/-- The canonical lift for every unit complex pair and every signed collar parameter. -/
def standardCarveSphereCollarLift (p : StandardCarveDirectionLevel) (hs : |p.2| < 1 / 64) :
    StandardCarveDirectionLevel :=
  let q := standardCarveSphereCollarValue (p.1.val, p.2)
  (⟨q.1, unit_standardCarveSphereCollarValue ⟨p.1.property, hs⟩⟩, q.2)

/-- The lifted first-chart representative. -/
theorem standardCarveSphereCollarLift_first {θ w : ℂ} (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4)
    {s : ℝ} (hs : |s| < 1 / 64) :
    let q := standardRoundedCarve.shellExpand (w, -s)
    standardCarveSphereCollarLift (standardCarveFirstChartPoint θ w hθ hw s) hs =
      standardCarveFirstChartPoint θ q.1 hθ (standardRoundedCarve_collar_bounds_enlarged w hw hs).2.2
        q.2 := by
  have h := standardCarveSphereCollarValue_first hθ hw s
  exact Prod.ext (Subtype.ext (congrArg Prod.fst h)) (congrArg (fun q : CarveCollarAmbient => q.2) h)

/-- The lifted second-chart representative. -/
theorem standardCarveSphereCollarLift_second {θ w : ℂ} (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4)
    {s : ℝ} (hs : |s| < 1 / 64) :
    let q := standardRoundedCarve.shellExpand (w, -s)
    standardCarveSphereCollarLift (standardCarveSecondChartPoint θ w hθ hw s) hs =
      standardCarveSecondChartPoint θ q.1 hθ (standardRoundedCarve_collar_bounds_enlarged w hw hs).2.2
        q.2 := by
  have h := standardCarveSphereCollarValue_second hθ hw s
  exact Prod.ext (Subtype.ext (congrArg Prod.fst h)) (congrArg (fun q : CarveCollarAmbient => q.2) h)

/-- The unchanged piece of the collar is the original radial parametrization. -/
theorem standardCarveSphereCollarLift_eq_self_off_charts (p : StandardCarveDirectionLevel)
    (hs : |p.2| < 1 / 64) (h₁ : 1 / 2 ≤ ‖p.1.val.2‖) (h₂ : 1 / 2 ≤ ‖p.1.val.1‖) :
    standardCarveSphereCollarLift p hs = (p.1, -p.2) := by
  have h := standardCarveSphereCollarValue_eq_self_off_charts (p.1.val, p.2) h₁ h₂
  exact Prod.ext (Subtype.ext (congrArg Prod.fst h)) (congrArg (fun q : CarveCollarAmbient => q.2) h)

/-- The actual ordered flattening recovers the original unit direction and level `-s`. -/
theorem standardCarveSphereCollarLift_flatten (p : StandardCarveDirectionLevel) (hs : |p.2| < 1 / 64) :
    standardCarveFlattenBothOnDirectionLevel (standardCarveSphereCollarLift p hs) = (p.1, -p.2) := by
  rcases p with ⟨⟨x, hx⟩, s⟩
  change |s| < 1 / 64 at hs
  by_cases h₁ : ‖x.2‖ < 1 / 2
  · obtain ⟨θ, w, hθ, hw, rfl⟩ := standardCarveFirstChart_coverage hx h₁
    let q := standardRoundedCarve.shellExpand (w, -s)
    have hq := (standardRoundedCarve_collar_bounds_enlarged w hw hs).2.2
    change standardCarveFlattenBothOnDirectionLevel
      (standardCarveSphereCollarLift (standardCarveFirstChartPoint θ w hθ hw s) hs) =
        standardCarveFirstChartPoint θ w hθ hw (-s)
    rw [standardCarveSphereCollarLift_first hθ hw hs,
      standardCarveFlattenBothOnDirectionLevel_first hθ hq q.2]
    have h : standardRoundedCarve.shellFlatten q = (w, -s) :=
      standardRoundedCarve.shellFlatten_expand (w, -s)
    apply Prod.ext
    · apply Subtype.ext
      change roundedCarveFirstAttachment θ (standardRoundedCarve.shellFlatten q).1 =
        roundedCarveFirstAttachment θ w
      rw [h]
    · change (standardRoundedCarve.shellFlatten q).2 = -s
      rw [h]
  · by_cases h₂ : ‖x.1‖ < 1 / 2
    · obtain ⟨θ, w, hθ, hw, rfl⟩ := standardCarveSecondChart_coverage hx h₂
      let q := standardRoundedCarve.shellExpand (w, -s)
      have hq := (standardRoundedCarve_collar_bounds_enlarged w hw hs).2.2
      change standardCarveFlattenBothOnDirectionLevel
        (standardCarveSphereCollarLift (standardCarveSecondChartPoint θ w hθ hw s) hs) =
          standardCarveSecondChartPoint θ w hθ hw (-s)
      rw [standardCarveSphereCollarLift_second hθ hw hs,
        standardCarveFlattenBothOnDirectionLevel_second hθ hq q.2]
      have h : standardRoundedCarve.shellFlatten q = (w, -s) :=
        standardRoundedCarve.shellFlatten_expand (w, -s)
      apply Prod.ext
      · apply Subtype.ext
        change roundedCarveSecondAttachment θ (standardRoundedCarve.shellFlatten q).1 =
          roundedCarveSecondAttachment θ w
        rw [h]
      · change (standardRoundedCarve.shellFlatten q).2 = -s
        rw [h]
    · rw [standardCarveSphereCollarLift_eq_self_off_charts _ hs (le_of_not_gt h₁) (le_of_not_gt h₂)]
      exact standardCarveFlattenBothOnDirectionLevel_eq_self h₁ h₂

/-- Applying the two actual flattenings in the reverse order recovers the same collar. -/
theorem standardCarveSphereCollarLift_flatten_reverse (p : StandardCarveDirectionLevel)
    (hs : |p.2| < 1 / 64) :
    standardCarveFlattenOnDirectionLevel
      (standardCarveFlattenSecondOnDirectionLevel (standardCarveSphereCollarLift p hs)) =
      (p.1, -p.2) :=
  (standardCarveFlattenOnDirectionLevel_commute _).trans (standardCarveSphereCollarLift_flatten p hs)

/-- The physical point of a unit direction at signed level `t`. -/
def standardCarveDirectionLevelPhysical (p : StandardCarveDirectionLevel) : ℂ × ℂ :=
  (1 + p.2) • p.1.val

/-- Both orders send the lifted collar to the point of the original radial collar. -/
theorem standardCarveSphereCollarLift_physical (p : StandardCarveDirectionLevel) (hs : |p.2| < 1 / 64) :
    standardCarveDirectionLevelPhysical
        (standardCarveFlattenBothOnDirectionLevel (standardCarveSphereCollarLift p hs)) =
        (1 - p.2) • p.1.val ∧
      standardCarveDirectionLevelPhysical (standardCarveFlattenOnDirectionLevel
        (standardCarveFlattenSecondOnDirectionLevel (standardCarveSphereCollarLift p hs))) =
        (1 - p.2) • p.1.val := by
  rw [standardCarveSphereCollarLift_flatten p hs, standardCarveSphereCollarLift_flatten_reverse p hs]
  exact ⟨by simp [standardCarveDirectionLevelPhysical, sub_eq_add_neg],
    by simp [standardCarveDirectionLevelPhysical, sub_eq_add_neg]⟩

/-- The physical boundary value is the original unit direction on the entire sphere. -/
theorem standardCarveSphereCollarLift_boundary (x : {x : ℂ × ℂ // ‖x.1‖ ^ 2 + ‖x.2‖ ^ 2 = 1}) :
    standardCarveDirectionLevelPhysical (standardCarveFlattenBothOnDirectionLevel
      (standardCarveSphereCollarLift (x, 0) (by norm_num))) = x.val ∧
    standardCarveDirectionLevelPhysical (standardCarveFlattenOnDirectionLevel
      (standardCarveFlattenSecondOnDirectionLevel
        (standardCarveSphereCollarLift (x, 0) (by norm_num)))) = x.val := by
  simpa using standardCarveSphereCollarLift_physical (x, 0) (by norm_num)

/-- The canonical lift is injective on the entire signed collar. -/
theorem standardCarveSphereCollarLift_injective :
    Function.Injective (fun p : {p : StandardCarveDirectionLevel // |p.2| < 1 / 64} =>
      standardCarveSphereCollarLift p.val p.property) := by
  intro p q h
  have h' := congrArg standardCarveFlattenBothOnDirectionLevel h
  rw [standardCarveSphereCollarLift_flatten, standardCarveSphereCollarLift_flatten] at h'
  have hfst := congrArg (fun v : StandardCarveDirectionLevel => v.1) h'
  have hsnd := congrArg (fun v : StandardCarveDirectionLevel => v.2) h'
  change p.val.1 = q.val.1 at hfst
  change -p.val.2 = -q.val.2 at hsnd
  exact Subtype.ext (Prod.ext hfst (neg_injective hsnd))

private theorem contDiff_carveCollarPlane : ContDiff ℝ ∞ carveCollarPlane :=
  standardRoundedCarve.contDiff_shellExpand.comp
    (((contDiff_const (c := (8 : ℝ))).smul
      ((Complex.conjCLE : ℂ →L[ℝ] ℂ).contDiff.comp contDiff_fst.snd)).prodMk contDiff_snd.neg)

private theorem contDiffAt_carveCollarFirstValue {p : CarveCollarAmbient}
    (hp : p.1.1 ≠ 0) (hq : ‖(carveCollarPlane p).1‖ < 4) :
    ContDiffAt ℝ ∞ carveCollarFirstValue p := by
  let z : CarveCollarAmbient → ℂ := fun y => y.1.1
  let w : CarveCollarAmbient → ℂ := fun y => (carveCollarPlane y).1
  let radicand : CarveCollarAmbient → ℝ := fun y => 1 - (1 / 8 : ℝ) ^ 2 * ‖w y‖ ^ 2
  have hz : ContDiff ℝ ∞ z := contDiff_fst.fst
  have hw : ContDiff ℝ ∞ w := contDiff_carveCollarPlane.fst
  have hnormReal : ContDiffAt ℝ ∞ (fun y => ‖z y‖) p :=
    (show ContDiffAt ℝ ∞ (norm : ℂ → ℝ) (z p) from contDiffAt_norm ℝ hp).comp p hz.contDiffAt
  have hnorm : ContDiffAt ℝ ∞ (fun y => (‖z y‖ : ℂ)) p :=
    Complex.ofRealCLM.contDiff.contDiffAt.comp p hnormReal
  have hnorm_ne : (‖z p‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.mpr hp
  have hphase : ContDiffAt ℝ ∞ (fun y => z y / (‖z y‖ : ℂ)) p := by
    simpa only [div_eq_mul_inv] using hz.contDiffAt.mul (hnorm.fun_inv hnorm_ne)
  have hw_sq : ContDiff ℝ ∞ (fun y => ‖w y‖ ^ 2) :=
    (contDiff_norm_sq ℝ : ContDiff ℝ ∞ (fun v : ℂ => ‖v‖ ^ 2)).comp hw
  have hradicand : ContDiff ℝ ∞ radicand :=
    contDiff_const.sub (contDiff_const.mul hw_sq)
  have hradicand_pos : 0 < radicand p := by
    have hsq : ‖w p‖ ^ 2 < (4 : ℝ) ^ 2 :=
      (sq_lt_sq₀ (norm_nonneg _) (by norm_num)).mpr hq
    change 0 < 1 - (1 / 8 : ℝ) ^ 2 * ‖w p‖ ^ 2
    linarith
  have hrad : ContDiffAt ℝ ∞ (fun y => (Real.sqrt (radicand y) : ℂ)) p :=
    Complex.ofRealCLM.contDiff.contDiffAt.comp p
      (hradicand.contDiffAt.sqrt hradicand_pos.ne')
  have hnormal : ContDiff ℝ ∞ (fun y => (1 / 8 : ℝ) • conj (w y)) :=
    (contDiff_const (c := (1 / 8 : ℝ))).smul ((Complex.conjCLE : ℂ →L[ℝ] ℂ).contDiff.comp hw)
  exact ((hphase.mul hrad).prodMk hnormal.contDiffAt).prodMk
    contDiff_carveCollarPlane.snd.contDiffAt

private theorem contDiff_carveCollarSwap : ContDiff ℝ ∞ carveCollarSwap :=
  (contDiff_fst.snd.prodMk contDiff_fst.fst).prodMk contDiff_snd

private theorem contDiffAt_carveCollarSecondValue {p : CarveCollarAmbient}
    (hp : p.1.2 ≠ 0) (hq : ‖(carveCollarPlane (carveCollarSwap p)).1‖ < 4) :
    ContDiffAt ℝ ∞ carveCollarSecondValue p :=
  contDiff_carveCollarSwap.contDiffAt.comp p
    ((contDiffAt_carveCollarFirstValue hp hq).comp p contDiff_carveCollarSwap.contDiffAt)

private theorem standardRoundedCarve_collar_eq_self_of_two_le_norm (w : ℂ) {s : ℝ}
    (hw : 2 ≤ ‖w‖) (hs : |s| < 1 / 64) :
    standardRoundedCarve.shellExpand (w, -s) = (w, -s) := by
  apply standardRoundedCarve_collar_eq_self_of_height_eq_zero
  apply standardRoundedCarve_outer
  have he : Real.exp (1 / 32 - s) < 2 := by
    have hlevel : (1 / 32 : ℝ) - s ≤ 5 / 8 := by linarith [(abs_lt.mp hs).1]
    apply (Real.exp_le_exp_of_le hlevel).trans_lt
    refine (Real.exp_lt_two_add_div_two_sub (by norm_num) (by norm_num)).trans ?_
    norm_num
  rw [Real.exp_sub] at he
  rw [norm_smul, Real.norm_of_nonneg (Real.exp_nonneg _), mul_comm]
  exact (div_le_iff₀ (Real.exp_pos s)).mp (he.le.trans hw)

private theorem two_le_norm_carveCollarNormal {z : ℂ} (hz : 1 / 4 ≤ ‖z‖) :
    2 ≤ ‖(8 : ℝ) • conj z‖ := by
  rw [norm_smul, Complex.norm_conj, Real.norm_of_nonneg (by norm_num)]
  linarith

/-- The angular fringe supplies an overlap wider than the common complement, on which
the spherical collar is stationary in both charts. -/
theorem standardCarveSphereCollarValue_eq_self_on_fringe {p : (ℂ × ℂ) × ℝ}
    (hp : p ∈ standardCarveSphereCollarDomain) (h₁ : 1 / 4 ≤ ‖p.1.2‖) (h₂ : 1 / 4 ≤ ‖p.1.1‖) :
    standardCarveSphereCollarValue p = (p.1, -p.2) := by
  rcases p with ⟨x, s⟩
  change (‖x.1‖ ^ 2 + ‖x.2‖ ^ 2 = 1) ∧ |s| < 1 / 64 at hp
  by_cases h₁' : ‖x.2‖ < 1 / 2
  · obtain ⟨hθ, hw, hx⟩ := standardCarveFirstChart_coordinates hp.1 h₁'
    let θ : ℂ := x.1 / (‖x.1‖ : ℂ)
    let w : ℂ := (8 : ℝ) • conj x.2
    have hq : standardRoundedCarve.shellExpand (w, -s) = (w, -s) :=
      standardRoundedCarve_collar_eq_self_of_two_le_norm w (two_le_norm_carveCollarNormal h₁) hp.2
    have hv := standardCarveSphereCollarValue_first hθ hw s
    change x = roundedCarveFirstAttachment θ w at hx
    change standardCarveSphereCollarValue (roundedCarveFirstAttachment θ w, s) = _ at hv
    rw [hq] at hv
    rw [hx]
    exact hv
  · by_cases h₂' : ‖x.1‖ < 1 / 2
    · obtain ⟨hθ, hw, hx⟩ := standardCarveSecondChart_coordinates hp.1 h₂'
      let θ : ℂ := x.2 / (‖x.2‖ : ℂ)
      let w : ℂ := (8 : ℝ) • conj x.1
      have hq : standardRoundedCarve.shellExpand (w, -s) = (w, -s) :=
        standardRoundedCarve_collar_eq_self_of_two_le_norm w (two_le_norm_carveCollarNormal h₂) hp.2
      have hv := standardCarveSphereCollarValue_second hθ hw s
      change x = roundedCarveSecondAttachment θ w at hx
      change standardCarveSphereCollarValue (roundedCarveSecondAttachment θ w, s) = _ at hv
      rw [hq] at hv
      rw [hx]
      exact hv
    · exact standardCarveSphereCollarValue_eq_self_off_charts _ (le_of_not_gt h₁') (le_of_not_gt h₂')

/-- Every point on the collar has a local smooth ambient extension, including both
angular chart rims. -/
theorem standardCarveSphereCollarValue_local_smooth {p : (ℂ × ℂ) × ℝ}
    (hp : p ∈ standardCarveSphereCollarDomain) :
    ∃ f : ((ℂ × ℂ) × ℝ) → (ℂ × ℂ) × ℝ, ContDiffAt ℝ ∞ f p ∧
      standardCarveSphereCollarValue =ᶠ[𝓝[standardCarveSphereCollarDomain] p] f := by
  have hunit : ‖p.1.1‖ ^ 2 + ‖p.1.2‖ ^ 2 = 1 := hp.1
  have hs : |p.2| < 1 / 64 := hp.2
  by_cases h₁ : ‖p.1.2‖ < 1 / 2
  · have hw := (standardCarveFirstChart_coordinates hunit h₁).2.1
    have hq : ‖(carveCollarPlane p).1‖ < 4 :=
      (standardRoundedCarve_collar_bounds_enlarged _ hw hs).2.2
    have hx : p.1.1 ≠ 0 := by
      obtain ⟨θ, w, hθ, hw, hx⟩ := standardCarveFirstChart_coverage hunit h₁
      have hm := (roundedCarveFirstAttachment_margin hθ hw).2
      rw [← hx] at hm
      exact norm_pos_iff.mp ((by norm_num : (0 : ℝ) < 1 / 2).trans hm)
    refine ⟨carveCollarFirstValue, contDiffAt_carveCollarFirstValue hx hq, ?_⟩
    apply Filter.Eventually.filter_mono nhdsWithin_le_nhds
    filter_upwards [(isOpen_lt continuous_fst.snd.norm continuous_const).mem_nhds h₁] with y hy
    simp only [standardCarveSphereCollarValue, ite_eq_left hy]
  · by_cases h₂ : ‖p.1.1‖ < 1 / 2
    · have hw := (standardCarveSecondChart_coordinates hunit h₂).2.1
      have hq : ‖(carveCollarPlane (carveCollarSwap p)).1‖ < 4 :=
        (standardRoundedCarve_collar_bounds_enlarged _ hw hs).2.2
      have hm : 1 / 2 < ‖p.1.2‖ := by
        obtain ⟨θ, w, hθ, hw, hx⟩ := standardCarveSecondChart_coverage hunit h₂
        rw [hx]
        exact (roundedCarveSecondAttachment_margin hθ hw).2
      have hx := norm_pos_iff.mp ((by norm_num : (0 : ℝ) < 1 / 2).trans hm)
      refine ⟨carveCollarSecondValue, contDiffAt_carveCollarSecondValue hx hq, ?_⟩
      apply Filter.Eventually.filter_mono nhdsWithin_le_nhds
      filter_upwards [(isOpen_lt continuous_const continuous_fst.snd.norm).mem_nhds hm,
        (isOpen_lt continuous_fst.fst.norm continuous_const).mem_nhds h₂] with y hy₁ hy₂
      simp only [standardCarveSphereCollarValue, ite_eq_right hy₁.not_gt, ite_eq_left hy₂]
    · have hm₁ : 1 / 4 < ‖p.1.2‖ := (by norm_num : (1 / 4 : ℝ) < 1 / 2).trans_le (le_of_not_gt h₁)
      have hm₂ : 1 / 4 < ‖p.1.1‖ := (by norm_num : (1 / 4 : ℝ) < 1 / 2).trans_le (le_of_not_gt h₂)
      have hr : ContDiff ℝ ∞ (fun y : CarveCollarAmbient => (y.1, -y.2)) :=
        contDiff_fst.prodMk contDiff_snd.neg
      refine ⟨_, hr.contDiffAt, ?_⟩
      filter_upwards [self_mem_nhdsWithin,
        mem_nhdsWithin_of_mem_nhds ((isOpen_lt continuous_const continuous_fst.snd.norm).mem_nhds hm₁),
        mem_nhdsWithin_of_mem_nhds ((isOpen_lt continuous_const continuous_fst.fst.norm).mem_nhds hm₂)]
        with y hy hy₁ hy₂
      exact standardCarveSphereCollarValue_eq_self_on_fringe hy hy₁.le hy₂.le

/-- The ambient collar coordinates are smooth on the unit sphere times the full
two-sided strip. -/
theorem contDiffOn_standardCarveSphereCollarValue :
    ContDiffOn ℝ ∞ standardCarveSphereCollarValue standardCarveSphereCollarDomain := by
  intro p hp
  obtain ⟨f, hf, heq⟩ := standardCarveSphereCollarValue_local_smooth hp
  exact hf.contDiffWithinAt.congr_of_eventuallyEq_of_mem heq hp

end
end SmoothPoincare.MasterTwo
