import SmoothPoincare.MasterTwo.StandardCarveSpectator

/-! # The two canonical flattenings on the common direction/level carrier

The enlarged charts are precisely the two half-radius conditions on the
unit direction. The second flattening conjugates the first by the complex
factor interchange and keeps the signed level in the same carrier.
-/

open scoped ComplexConjugate

namespace SmoothPoincare.MasterTwo

noncomputable section

private theorem one_half_lt_first_norm {x : ℂ × ℂ}
    (hx : ‖x.1‖ ^ 2 + ‖x.2‖ ^ 2 = 1) (h : ‖x.2‖ < 1 / 2) :
    1 / 2 < ‖x.1‖ := by
  have h₂ := (sq_lt_sq₀ (norm_nonneg x.2) (by norm_num : (0 : ℝ) ≤ 1 / 2)).2 h
  apply (sq_lt_sq₀ (by norm_num) (norm_nonneg x.1)).1
  linarith

/-- Read off the phase and normal coordinate of a unit direction in the first chart. -/
theorem standardCarveFirstChart_coordinates {x : ℂ × ℂ}
    (hx : ‖x.1‖ ^ 2 + ‖x.2‖ ^ 2 = 1) (h : ‖x.2‖ < 1 / 2) :
    let θ : ℂ := x.1 / (‖x.1‖ : ℂ)
    let w : ℂ := (8 : ℝ) • conj x.2
    ‖θ‖ = 1 ∧ ‖w‖ < 4 ∧ x = roundedCarveFirstAttachment θ w := by
  intro θ w
  have hx₁ : 0 < ‖x.1‖ := (by norm_num : (0 : ℝ) < 1 / 2).trans
    (one_half_lt_first_norm hx h)
  have hθ : ‖θ‖ = 1 := by
    change ‖x.1 / (‖x.1‖ : ℂ)‖ = 1
    rw [norm_div, Complex.norm_real, Real.norm_of_nonneg hx₁.le, div_self hx₁.ne']
  have hw_norm : ‖w‖ = 8 * ‖x.2‖ := by
    change ‖(8 : ℝ) • conj x.2‖ = _
    rw [norm_smul, Complex.norm_conj, Real.norm_of_nonneg (by norm_num)]
  have hw : ‖w‖ < 4 := by
    rw [hw_norm]
    linarith
  refine ⟨hθ, hw, Prod.ext ?_ ?_⟩
  · have hr : 1 - (1 / 8 : ℝ) ^ 2 * ‖w‖ ^ 2 = ‖x.1‖ ^ 2 := by
      rw [hw_norm]
      nlinarith
    change x.1 = x.1 / (‖x.1‖ : ℂ) *
      (Real.sqrt (1 - (1 / 8 : ℝ) ^ 2 * ‖w‖ ^ 2) : ℂ)
    rw [hr, Real.sqrt_sq hx₁.le, div_mul_cancel₀ _ (by exact_mod_cast hx₁.ne')]
  · change x.2 = (1 / 8 : ℝ) • conj ((8 : ℝ) • conj x.2)
    have hc : conj ((8 : ℝ) • conj x.2) = (8 : ℝ) • x.2 := by
      simp only [Complex.real_smul, map_mul, Complex.conj_ofReal, Complex.conj_conj]
    rw [hc, smul_smul, show (1 / 8 : ℝ) * 8 = 1 by norm_num, one_smul]

/-- Read off the two coordinates in the second chart by interchanging the factors. -/
theorem standardCarveSecondChart_coordinates {x : ℂ × ℂ}
    (hx : ‖x.1‖ ^ 2 + ‖x.2‖ ^ 2 = 1) (h : ‖x.1‖ < 1 / 2) :
    let θ : ℂ := x.2 / (‖x.2‖ : ℂ)
    let w : ℂ := (8 : ℝ) • conj x.1
    ‖θ‖ = 1 ∧ ‖w‖ < 4 ∧ x = roundedCarveSecondAttachment θ w := by
  have hx' : ‖x.swap.1‖ ^ 2 + ‖x.swap.2‖ ^ 2 = 1 :=
    (add_comm _ _).trans hx
  obtain ⟨hθ, hw, heq⟩ := standardCarveFirstChart_coordinates hx' h
  exact ⟨hθ, hw, congrArg Prod.swap heq⟩

/-- Every unit direction with small second coordinate has first attaching coordinates. -/
theorem standardCarveFirstChart_coverage {x : ℂ × ℂ}
    (hx : ‖x.1‖ ^ 2 + ‖x.2‖ ^ 2 = 1) (h : ‖x.2‖ < 1 / 2) :
    ∃ θ w : ℂ, ‖θ‖ = 1 ∧ ‖w‖ < 4 ∧ x = roundedCarveFirstAttachment θ w :=
  ⟨_, _, standardCarveFirstChart_coordinates hx h⟩

/-- Every unit direction with small first coordinate has second attaching coordinates. -/
theorem standardCarveSecondChart_coverage {x : ℂ × ℂ}
    (hx : ‖x.1‖ ^ 2 + ‖x.2‖ ^ 2 = 1) (h : ‖x.1‖ < 1 / 2) :
    ∃ θ w : ℂ, ‖θ‖ = 1 ∧ ‖w‖ < 4 ∧ x = roundedCarveSecondAttachment θ w :=
  ⟨_, _, standardCarveSecondChart_coordinates hx h⟩

/-- The phase and normal recovery formulas invert the first attachment chart. -/
theorem standardCarveFirstChart_recover {θ w : ℂ} (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4) :
    let x := roundedCarveFirstAttachment θ w
    x.1 / (‖x.1‖ : ℂ) = θ ∧ (8 : ℝ) • conj x.2 = w := by
  let r := Real.sqrt (1 - (1 / 8 : ℝ) ^ 2 * ‖w‖ ^ 2)
  have hn : ‖θ * (r : ℂ)‖ = r := by
    rw [norm_mul, hθ, one_mul, Complex.norm_real, Real.norm_of_nonneg (Real.sqrt_nonneg _)]
  have hr : 0 < r := by
    have hm := (roundedCarveFirstAttachment_margin hθ hw).2
    change 1 / 2 < ‖θ * (r : ℂ)‖ at hm
    rw [hn] at hm
    linarith
  constructor
  · change θ * (r : ℂ) / (‖θ * (r : ℂ)‖ : ℂ) = θ
    rw [hn, mul_div_cancel_right₀ _ (by exact_mod_cast hr.ne')]
  · change (8 : ℝ) • conj ((1 / 8 : ℝ) • conj w) = w
    have hc : conj ((1 / 8 : ℝ) • conj w) = (1 / 8 : ℝ) • w := by
      simp only [Complex.real_smul, map_mul, Complex.conj_ofReal, Complex.conj_conj]
    rw [hc, smul_smul, show (8 : ℝ) * (1 / 8) = 1 by norm_num, one_smul]

/-- The interchanged recovery formulas invert the second attachment chart. -/
theorem standardCarveSecondChart_recover {θ w : ℂ} (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4) :
    let x := roundedCarveSecondAttachment θ w
    x.2 / (‖x.2‖ : ℂ) = θ ∧ (8 : ℝ) • conj x.1 = w :=
  standardCarveFirstChart_recover hθ hw

/-- First enlarged attaching coordinates on the direction/level carrier. -/
def standardCarveFirstChartPoint (θ w : ℂ) (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4)
    (t : ℝ) : StandardCarveDirectionLevel :=
  (⟨roundedCarveFirstAttachment θ w, roundedCarveFirstAttachment_norm_sq hθ hw⟩, t)

/-- Second enlarged attaching coordinates on the same carrier. -/
def standardCarveSecondChartPoint (θ w : ℂ) (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4)
    (t : ℝ) : StandardCarveDirectionLevel :=
  (⟨roundedCarveSecondAttachment θ w, roundedCarveSecondAttachment_norm_sq hθ hw⟩, t)

/-- The small-coordinate chart regions on the signed-level carrier are disjoint. -/
theorem standardCarveDirectionLevel_charts_disjoint (p : StandardCarveDirectionLevel) :
    ¬(‖p.1.val.2‖ < 1 / 2 ∧ ‖p.1.val.1‖ < 1 / 2) :=
  fun h => (one_half_lt_first_norm p.1.property h.1).asymm h.2

/-- Interchange the angular factors while retaining the level. -/
def standardCarveDirectionLevelSwap (p : StandardCarveDirectionLevel) :
    StandardCarveDirectionLevel :=
  (⟨p.1.val.swap, (add_comm _ _).trans p.1.property⟩, p.2)

@[simp] theorem standardCarveDirectionLevelSwap_swap (p : StandardCarveDirectionLevel) :
    standardCarveDirectionLevelSwap (standardCarveDirectionLevelSwap p) = p := by
  rcases p with ⟨⟨⟨x₁, x₂⟩, hx⟩, t⟩
  rfl

/-- The second physical flattening is the first in the interchanged coordinates. -/
def standardCarveFlattenSecondOnDirectionLevel (p : StandardCarveDirectionLevel) :
    StandardCarveDirectionLevel :=
  standardCarveDirectionLevelSwap
    (standardCarveFlattenOnDirectionLevel (standardCarveDirectionLevelSwap p))

private theorem norm_standardRoundedCarve_shellFlatten_le (p : ℂ × ℝ) :
    ‖(standardRoundedCarve.shellFlatten p).1‖ ≤ ‖p.1‖ := by
  let q := RoundedCarveProfile.shellShear p
  have ht := standardRoundedCarve.flatten_snd_le_target q
  have hn (r : ℝ) : ‖Real.exp r • q.1‖ = Real.exp r * ‖q.1‖ := by
    rw [norm_smul, Real.norm_of_nonneg (Real.exp_nonneg _)]
  have hp := congrArg Prod.fst (RoundedCarveProfile.shellUnshear_shear p)
  change Real.exp q.2 • q.1 = p.1 at hp
  change ‖Real.exp (standardRoundedCarve.flatten q).2 • (standardRoundedCarve.flatten q).1‖ ≤ ‖p.1‖
  rw [standardRoundedCarve.flatten_fst, ← hp, hn, hn]
  exact mul_le_mul_of_nonneg_right (Real.exp_le_exp_of_le ht) (norm_nonneg _)

/-- The physical shell flattening stays within the enlarged normal disk. -/
theorem norm_standardRoundedCarve_shellFlatten_lt_four {w : ℂ} (hw : ‖w‖ < 4) (t : ℝ) :
    ‖(standardRoundedCarve.shellFlatten (w, t)).1‖ < 4 :=
  (norm_standardRoundedCarve_shellFlatten_le (w, t)).trans_lt hw

/-- The first chart formula retains phase and uses the physical shell flattening. -/
theorem standardCarveFlattenOnDirectionLevel_first {θ w : ℂ} (hθ : ‖θ‖ = 1)
    (hw : ‖w‖ < 4) (t : ℝ) :
    let q := standardRoundedCarve.shellFlatten (w, t)
    standardCarveFlattenOnDirectionLevel (standardCarveFirstChartPoint θ w hθ hw t) =
      standardCarveFirstChartPoint θ q.1 hθ
        (norm_standardRoundedCarve_shellFlatten_lt_four hw t) q.2 := by
  have h := standardCarveDirectionLevelFlatten_first hθ hw t
  exact Prod.ext (Subtype.ext (congrArg Prod.fst h))
    (congrArg (fun q : (ℂ × ℂ) × ℝ => q.2) h)

/-- The second chart has the same physical shell formula in its own normal coordinate. -/
theorem standardCarveFlattenSecondOnDirectionLevel_second {θ w : ℂ} (hθ : ‖θ‖ = 1)
    (hw : ‖w‖ < 4) (t : ℝ) :
    let q := standardRoundedCarve.shellFlatten (w, t)
    standardCarveFlattenSecondOnDirectionLevel (standardCarveSecondChartPoint θ w hθ hw t) =
      standardCarveSecondChartPoint θ q.1 hθ
        (norm_standardRoundedCarve_shellFlatten_lt_four hw t) q.2 := by
  exact congrArg standardCarveDirectionLevelSwap
    (standardCarveFlattenOnDirectionLevel_first hθ hw t)

/-- The first flattening is the identity off its enlarged chart. -/
theorem standardCarveFlattenOnDirectionLevel_eq_self {p : StandardCarveDirectionLevel}
    (hp : ¬ ‖p.1.val.2‖ < 1 / 2) :
    standardCarveFlattenOnDirectionLevel p = p := by
  have h : standardCarveDirectionLevelFlatten (p.1.val, p.2) = (p.1.val, p.2) := by
    unfold standardCarveDirectionLevelFlatten
    split
    · rename_i hin
      change p.1.val ∈ roundedCarveFirstSector ∧ ‖p.1.val.2‖ < 1 / 2 at hin
      exact (hp hin.2).elim
    · rfl
  exact Prod.ext (Subtype.ext (congrArg Prod.fst h))
    (congrArg (fun q : (ℂ × ℂ) × ℝ => q.2) h)

/-- The second flattening is the identity off its enlarged chart. -/
theorem standardCarveFlattenSecondOnDirectionLevel_eq_self {p : StandardCarveDirectionLevel}
    (hp : ¬ ‖p.1.val.1‖ < 1 / 2) :
    standardCarveFlattenSecondOnDirectionLevel p = p := by
  rw [standardCarveFlattenSecondOnDirectionLevel,
    standardCarveFlattenOnDirectionLevel_eq_self (p := standardCarveDirectionLevelSwap p) hp,
    standardCarveDirectionLevelSwap_swap]

/-- A first-chart point remains in the first enlarged chart after flattening. -/
theorem standardCarveFlattenOnDirectionLevel_preserves_first {p : StandardCarveDirectionLevel}
    (hp : ‖p.1.val.2‖ < 1 / 2) :
    ‖(standardCarveFlattenOnDirectionLevel p).1.val.2‖ < 1 / 2 := by
  obtain ⟨θ, w, hθ, hw, heq⟩ := standardCarveFirstChart_coverage p.1.property hp
  have hpoint : p = standardCarveFirstChartPoint θ w hθ hw p.2 :=
    Prod.ext (Subtype.ext heq) rfl
  rw [hpoint, standardCarveFlattenOnDirectionLevel_first hθ hw]
  exact (roundedCarveFirstAttachment_margin hθ
    (norm_standardRoundedCarve_shellFlatten_lt_four hw p.2)).1

/-- A second-chart point remains in the second enlarged chart after flattening. -/
theorem standardCarveFlattenSecondOnDirectionLevel_preserves_second
    {p : StandardCarveDirectionLevel} (hp : ‖p.1.val.1‖ < 1 / 2) :
    ‖(standardCarveFlattenSecondOnDirectionLevel p).1.val.1‖ < 1 / 2 :=
  standardCarveFlattenOnDirectionLevel_preserves_first (p := standardCarveDirectionLevelSwap p) hp

/-- Both orders agree on the same unit direction and signed level. The
disjoint regions and their preservation follow from the actual attachments. -/
theorem standardCarveFlattenOnDirectionLevel_commute :
    Function.Commute standardCarveFlattenOnDirectionLevel standardCarveFlattenSecondOnDirectionLevel := by
  intro p
  by_cases h₁ : ‖p.1.val.2‖ < 1 / 2
  · have hn : ¬ ‖p.1.val.1‖ < 1 / 2 :=
      fun h₂ => standardCarveDirectionLevel_charts_disjoint p ⟨h₁, h₂⟩
    have hn' : ¬ ‖(standardCarveFlattenOnDirectionLevel p).1.val.1‖ < 1 / 2 :=
      fun h₂ => standardCarveDirectionLevel_charts_disjoint _
        ⟨standardCarveFlattenOnDirectionLevel_preserves_first h₁, h₂⟩
    rw [standardCarveFlattenSecondOnDirectionLevel_eq_self hn,
      standardCarveFlattenSecondOnDirectionLevel_eq_self hn']
  · by_cases h₂ : ‖p.1.val.1‖ < 1 / 2
    · have hn : ¬ ‖(standardCarveFlattenSecondOnDirectionLevel p).1.val.2‖ < 1 / 2 :=
        fun h => standardCarveDirectionLevel_charts_disjoint _
          ⟨h, standardCarveFlattenSecondOnDirectionLevel_preserves_second h₂⟩
      rw [standardCarveFlattenOnDirectionLevel_eq_self hn,
        standardCarveFlattenOnDirectionLevel_eq_self h₁]
    · rw [standardCarveFlattenSecondOnDirectionLevel_eq_self h₂,
        standardCarveFlattenOnDirectionLevel_eq_self h₁,
        standardCarveFlattenSecondOnDirectionLevel_eq_self h₂]

/-- Apply both canonical flattenings to the shared direction/level carrier. -/
def standardCarveFlattenBothOnDirectionLevel : StandardCarveDirectionLevel → StandardCarveDirectionLevel :=
  standardCarveFlattenSecondOnDirectionLevel ∘ standardCarveFlattenOnDirectionLevel

/-- On the first chart the composite is exactly the first physical flattening. -/
theorem standardCarveFlattenBothOnDirectionLevel_first {θ w : ℂ} (hθ : ‖θ‖ = 1)
    (hw : ‖w‖ < 4) (t : ℝ) :
    let q := standardRoundedCarve.shellFlatten (w, t)
    standardCarveFlattenBothOnDirectionLevel (standardCarveFirstChartPoint θ w hθ hw t) =
      standardCarveFirstChartPoint θ q.1 hθ
        (norm_standardRoundedCarve_shellFlatten_lt_four hw t) q.2 := by
  let p := standardCarveFirstChartPoint θ w hθ hw t
  have h₁ : ‖p.1.val.2‖ < 1 / 2 := (roundedCarveFirstAttachment_margin hθ hw).1
  have h₂ : ¬ ‖p.1.val.1‖ < 1 / 2 :=
    fun h => standardCarveDirectionLevel_charts_disjoint p ⟨h₁, h⟩
  change standardCarveFlattenSecondOnDirectionLevel (standardCarveFlattenOnDirectionLevel p) = _
  rw [← standardCarveFlattenOnDirectionLevel_commute p,
    standardCarveFlattenSecondOnDirectionLevel_eq_self h₂]
  exact standardCarveFlattenOnDirectionLevel_first hθ hw t

/-- On the second chart the composite is exactly the second physical flattening. -/
theorem standardCarveFlattenBothOnDirectionLevel_second {θ w : ℂ} (hθ : ‖θ‖ = 1)
    (hw : ‖w‖ < 4) (t : ℝ) :
    let q := standardRoundedCarve.shellFlatten (w, t)
    standardCarveFlattenBothOnDirectionLevel (standardCarveSecondChartPoint θ w hθ hw t) =
      standardCarveSecondChartPoint θ q.1 hθ
        (norm_standardRoundedCarve_shellFlatten_lt_four hw t) q.2 := by
  let p := standardCarveSecondChartPoint θ w hθ hw t
  have h₂ : ‖p.1.val.1‖ < 1 / 2 := (roundedCarveSecondAttachment_margin hθ hw).1
  have h₁ : ¬ ‖p.1.val.2‖ < 1 / 2 :=
    fun h => standardCarveDirectionLevel_charts_disjoint p ⟨h, h₂⟩
  change standardCarveFlattenSecondOnDirectionLevel (standardCarveFlattenOnDirectionLevel p) = _
  rw [standardCarveFlattenOnDirectionLevel_eq_self h₁]
  exact standardCarveFlattenSecondOnDirectionLevel_second hθ hw t

/-- On the common complement the direction and signed level are unchanged. -/
theorem standardCarveFlattenBothOnDirectionLevel_eq_self {p : StandardCarveDirectionLevel}
    (h₁ : ¬ ‖p.1.val.2‖ < 1 / 2) (h₂ : ¬ ‖p.1.val.1‖ < 1 / 2) :
    standardCarveFlattenBothOnDirectionLevel p = p := by
  change standardCarveFlattenSecondOnDirectionLevel (standardCarveFlattenOnDirectionLevel p) = p
  rw [standardCarveFlattenOnDirectionLevel_eq_self h₁,
    standardCarveFlattenSecondOnDirectionLevel_eq_self h₂]

end
end SmoothPoincare.MasterTwo
