import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Topology.Order.Monotone
import Mathlib.Tactic.Ring

/-! # Real variational bounds for the curvature cost of small twistor defect

Prepared for Edward B. Baker III with OpenAI Codex assistance, 4 December 2026
(America/New_York). The `gpt-6.2-astra` / ultra lead assigned both F3-VCC-E01 and
F3-VCC-E02 to `gpt-6.2-sol` / ultra. The proofs follow the scalar argument in
Master 3 §7.2 (`prop:case-slope`) and `selection.tex` (`thm:slope`) at source
checkout `d47e08f55576`. The recovery comparison is a hypothesis here.
-/

open Filter Set
open scoped Topology

namespace SmoothPoincare.Master3

noncomputable section

variable {A : Type*}

/-- The unrestricted curvature cost over all competitors. -/
def curvatureCostInf (C : A → ℝ) : ℝ := sInf (range C)

/-- The curvature costs attained by competitors with defect at most `s`. -/
def sublevelCostValues (F C : A → ℝ) (s : ℝ) : Set ℝ := C '' {q | F q ≤ s}

/-- The infimum of the curvature costs on the defect sublevel. -/
def sublevelCost (F C : A → ℝ) (s : ℝ) : ℝ := sInf (sublevelCostValues F C s)

/-- The supremum over strictly positive defect thresholds. -/
def smallDefectCost (F C : A → ℝ) : ℝ := sSup (sublevelCost F C '' Ioi 0)

/-- The infimum of the penalized defect over all competitors. -/
def penalizedInf (F C : A → ℝ) (ε : ℝ) : ℝ := sInf (range fun q => F q + ε * C q)

/-- Every competitor supplies a comparison at arbitrarily small positive defect
threshold and arbitrarily small positive additive error. -/
def SmallDefectRecovery (F C : A → ℝ) (D : ℝ) : Prop :=
  ∀ a s η, 0 < s → 0 < η → ∃ q, F q ≤ s ∧ C q ≤ C a + D + η

/-- A cost that depends only on the metric has the same unrestricted
infimum on pairs if every metric has a unit section. -/
theorem curvatureCostInf_comp_of_surjective {B : Type*} (π : A → B)
    (hπ : Function.Surjective π) (C : B → ℝ) :
    curvatureCostInf (C ∘ π) = curvatureCostInf C := by
  rw [curvatureCostInf, curvatureCostInf, range_comp, hπ.range_eq, image_univ]

/-- A trial at each background gives one competitor meeting both tolerances. -/
theorem smallDefectRecovery_of_background_trials {B : Type*} (π : A → B)
    (F : A → ℝ) (C : B → ℝ) (D : ℝ)
    (hTrial : ∀ b, ∃ q : ℕ → A,
      Tendsto (fun j => F (q j)) atTop (𝓝 0) ∧
      Tendsto (fun j => C (π (q j))) atTop (𝓝 (C b + D))) :
    SmallDefectRecovery F (C ∘ π) D := by
  intro a s η hs hη
  obtain ⟨q, hF, hC⟩ := hTrial (π a)
  obtain ⟨j, hjF, hjC⟩ := ((hF.eventually_lt_const hs).and
    (hC.eventually_lt_const (lt_add_of_pos_right (C (π a) + D) hη))).exists
  exact ⟨q j, hjF.le, hjC.le⟩

variable {F C : A → ℝ} {D : ℝ}

theorem sublevelCostValues_nonempty [Nonempty A] (hRecover : SmallDefectRecovery F C D)
    {s : ℝ} (hs : 0 < s) : (sublevelCostValues F C s).Nonempty := by
  obtain ⟨a⟩ := ‹Nonempty A›
  obtain ⟨q, hq, _⟩ := hRecover a s 1 hs zero_lt_one
  exact ⟨C q, q, hq, rfl⟩

theorem sublevelCostValues_bddBelow (hC : ∀ q, 0 ≤ C q) (s : ℝ) :
    BddBelow (sublevelCostValues F C s) :=
  ⟨0, by rintro _ ⟨q, _, rfl⟩; exact hC q⟩

theorem penalizedCostValues_bddBelow (hF : ∀ q, 0 ≤ F q) (hC : ∀ q, 0 ≤ C q)
    {ε : ℝ} (hε : 0 ≤ ε) : BddBelow (range fun q => F q + ε * C q) :=
  ⟨0, by rintro _ ⟨q, rfl⟩; exact add_nonneg (hF q) (mul_nonneg hε (hC q))⟩

theorem sublevelCost_antitoneOn [Nonempty A] (hC : ∀ q, 0 ≤ C q)
    (hRecover : SmallDefectRecovery F C D) : AntitoneOn (sublevelCost F C) (Ioi 0) := by
  intro s hs t _ hst
  apply csInf_le_csInf (sublevelCostValues_bddBelow hC t) (sublevelCostValues_nonempty hRecover hs)
  rintro _ ⟨q, hq, rfl⟩
  exact ⟨q, (show F q ≤ s from hq).trans hst, rfl⟩

theorem curvatureCostInf_le_sublevelCost [Nonempty A] (hC : ∀ q, 0 ≤ C q)
    (hRecover : SmallDefectRecovery F C D) {s : ℝ} (hs : 0 < s) :
    curvatureCostInf C ≤ sublevelCost F C s := by
  apply csInf_le_csInf (show BddBelow (range C) from ⟨0, by rintro _ ⟨q, rfl⟩; exact hC q⟩)
    (sublevelCostValues_nonempty hRecover hs)
  exact image_subset_range _ _

theorem sublevelCost_le_recoveryCost (hC : ∀ q, 0 ≤ C q)
    (hRecover : SmallDefectRecovery F C D) (a : A) {s : ℝ} (hs : 0 < s) :
    sublevelCost F C s ≤ C a + D := by
  refine le_of_forall_pos_le_add fun η hη => ?_
  obtain ⟨q, hq, hCost⟩ := hRecover a s η hs hη
  exact (csInf_le (sublevelCostValues_bddBelow hC s) ⟨q, hq, rfl⟩).trans hCost

theorem sublevelCost_le_curvatureCostInf_add [Nonempty A] (hC : ∀ q, 0 ≤ C q)
    (hRecover : SmallDefectRecovery F C D) {s : ℝ} (hs : 0 < s) :
    sublevelCost F C s ≤ curvatureCostInf C + D := by
  apply sub_le_iff_le_add.mp
  apply le_csInf (range_nonempty C)
  rintro _ ⟨a, rfl⟩
  exact sub_le_iff_le_add.mpr (sublevelCost_le_recoveryCost hC hRecover a hs)

theorem smallDefectCostValues_bddAbove [Nonempty A] (hC : ∀ q, 0 ≤ C q)
    (hRecover : SmallDefectRecovery F C D) : BddAbove (sublevelCost F C '' Ioi 0) := by
  refine ⟨curvatureCostInf C + D, ?_⟩
  rintro _ ⟨s, hs, rfl⟩
  exact sublevelCost_le_curvatureCostInf_add hC hRecover hs

theorem sublevelCost_le_smallDefectCost [Nonempty A] (hC : ∀ q, 0 ≤ C q)
    (hRecover : SmallDefectRecovery F C D) {s : ℝ} (hs : 0 < s) :
    sublevelCost F C s ≤ smallDefectCost F C :=
  le_csSup (smallDefectCostValues_bddAbove hC hRecover) (mem_image_of_mem _ hs)

/-- The antitone sublevel values converge to their supremum as the positive
defect threshold tends to zero. -/
theorem sublevelCost_tendsto [Nonempty A] (hC : ∀ q, 0 ≤ C q)
    (hRecover : SmallDefectRecovery F C D) :
    Tendsto (sublevelCost F C) (𝓝[>] 0) (𝓝 (smallDefectCost F C)) :=
  (sublevelCost_antitoneOn hC hRecover).tendsto_nhdsGT
    (smallDefectCostValues_bddAbove hC hRecover)

/-- The limiting cost lies between the unrestricted curvature cost and its
sum with the recovery budget. -/
theorem smallDefectCost_bounds [Nonempty A] (hC : ∀ q, 0 ≤ C q)
    (hRecover : SmallDefectRecovery F C D) :
    curvatureCostInf C ≤ smallDefectCost F C ∧
      smallDefectCost F C ≤ curvatureCostInf C + D := by
  have hOne : (0 : ℝ) < 1 := zero_lt_one
  refine ⟨(curvatureCostInf_le_sublevelCost hC hRecover hOne).trans
    (sublevelCost_le_smallDefectCost hC hRecover hOne), ?_⟩
  refine csSup_le ⟨sublevelCost F C 1, mem_image_of_mem _ hOne⟩ ?_
  rintro _ ⟨s, hs, rfl⟩
  exact sublevelCost_le_curvatureCostInf_add hC hRecover hs

private theorem exists_penalizedApproximationAt [Nonempty A] {ε : ℝ} (hε : 0 < ε) :
    ∃ q, F q + ε * C q ≤ penalizedInf F C ε + ε ^ 2 := by
  obtain ⟨_, ⟨q, rfl⟩, hq⟩ :=
    exists_lt_of_csInf_lt (range_nonempty fun q => F q + ε * C q)
      (lt_add_of_pos_right (penalizedInf F C ε) (sq_pos_of_pos hε))
  exact ⟨q, hq.le⟩

/-- Each positive parameter sequence admits competitors within quadratic
tolerance of the penalized infimum. -/
theorem exists_penalizedApproximation [Nonempty A] (ε : ℕ → ℝ) (hε : ∀ j, 0 < ε j) :
    ∃ q : ℕ → A, ∀ j, F (q j) + ε j * C (q j) ≤ penalizedInf F C (ε j) + ε j ^ 2 := by
  choose q hq using fun j => exists_penalizedApproximationAt (F := F) (C := C) (hε j)
  exact ⟨q, hq⟩

private theorem penalizedInf_div_le [Nonempty A] (hF : ∀ q, 0 ≤ F q) (hC : ∀ q, 0 ≤ C q)
    (hRecover : SmallDefectRecovery F C D) {ε : ℝ} (hε : 0 < ε) :
    penalizedInf F C ε / ε ≤ smallDefectCost F C + 2 * ε := by
  have hεsq := sq_pos_of_pos hε
  obtain ⟨_, ⟨q, hq, rfl⟩, hCost⟩ := exists_lt_of_csInf_lt
    (sublevelCostValues_nonempty hRecover hεsq)
    (lt_add_of_pos_right (sublevelCost F C (ε ^ 2)) hε)
  have hCostBound : C q ≤ smallDefectCost F C + ε :=
    hCost.le.trans (add_le_add_left (sublevelCost_le_smallDefectCost hC hRecover hεsq) ε)
  apply (div_le_iff₀ hε).2
  calc
    penalizedInf F C ε ≤ F q + ε * C q :=
      csInf_le (penalizedCostValues_bddBelow hF hC hε.le) ⟨q, rfl⟩
    _ ≤ ε ^ 2 + ε * (smallDefectCost F C + ε) :=
      add_le_add hq (mul_le_mul_of_nonneg_left hCostBound hε.le)
    _ = (smallDefectCost F C + 2 * ε) * ε := by ring

private theorem scaledPenalized_le_of_near {q : A} {ε e : ℝ} (hε : 0 < ε)
    (h : F q + ε * C q ≤ penalizedInf F C ε + e) :
    F q / ε + C q ≤ penalizedInf F C ε / ε + e / ε := by
  simpa only [add_div, mul_div_cancel_left₀ _ hε.ne'] using div_le_div_of_nonneg_right h hε.le

private theorem curvatureCost_and_scaledDefect_tendsto_of_eventually_pos [Nonempty A]
    (hF : ∀ q, 0 ≤ F q) (hC : ∀ q, 0 ≤ C q) (hRecover : SmallDefectRecovery F C D)
    {ι : Type*} {l : Filter ι} (ε : ι → ℝ) (q : ι → A) (e : ι → ℝ)
    (hε : ∀ᶠ j in l, 0 < ε j) (hε0 : Tendsto ε l (𝓝 0))
    (he : Tendsto (fun j => e j / ε j) l (𝓝 0))
    (hNear : ∀ᶠ j in l, F (q j) + ε j * C (q j) ≤ penalizedInf F C (ε j) + e j) :
    Tendsto (fun j => C (q j)) l (𝓝 (smallDefectCost F C)) ∧
      Tendsto (fun j => F (q j) / ε j) l (𝓝 0) := by
  let upper := fun j => smallDefectCost F C + 2 * ε j + e j / ε j
  have hUpper : Tendsto upper l (𝓝 (smallDefectCost F C)) := by
    simpa [upper] using (tendsto_const_nhds.add (hε0.const_mul 2)).add he
  have hSum : ∀ᶠ j in l, F (q j) / ε j + C (q j) ≤ upper j := by
    filter_upwards [hε, hNear] with j hεj hNearj
    exact (scaledPenalized_le_of_near hεj hNearj).trans
      (add_le_add_left (penalizedInf_div_le hF hC hRecover hεj) (e j / ε j))
  have hF0 : Tendsto (fun j => F (q j)) l (𝓝 0) := by
    have hUpperMul : Tendsto (fun j => upper j * ε j) l (𝓝 0) := by
      simpa using hUpper.mul hε0
    refine tendsto_const_nhds.squeeze' hUpperMul (Eventually.of_forall fun j => hF (q j)) ?_
    filter_upwards [hε, hSum] with j hεj hSumj
    exact (div_le_iff₀ hεj).1 ((le_add_of_nonneg_right (hC (q j))).trans hSumj)
  have hCLimit : Tendsto (fun j => C (q j)) l (𝓝 (smallDefectCost F C)) := by
    refine tendsto_order.2 ⟨?_, ?_⟩
    · intro b hb
      obtain ⟨_, ⟨s, hs, rfl⟩, hsCost⟩ :=
        exists_lt_of_lt_csSup (nonempty_Ioi.image (sublevelCost F C)) hb
      filter_upwards [(tendsto_order.1 hF0).2 s hs] with j hFj
      exact hsCost.trans_le (csInf_le (sublevelCostValues_bddBelow hC s) ⟨q j, hFj.le, rfl⟩)
    · intro b hb
      filter_upwards [hε, hSum, (tendsto_order.1 hUpper).2 b hb] with j hεj hSumj hUpperj
      exact ((le_add_of_nonneg_left (div_nonneg (hF (q j)) hεj.le)).trans hSumj).trans_lt hUpperj
  refine ⟨hCLimit, ?_⟩
  have hDifference : Tendsto (fun j => upper j - C (q j)) l (𝓝 0) := by
    simpa using hUpper.sub hCLimit
  refine tendsto_const_nhds.squeeze' hDifference ?_ ?_
  · exact hε.mono fun j hεj => div_nonneg (hF (q j)) hεj.le
  · exact hSum.mono fun _ hj => le_sub_iff_add_le.mpr hj

/-- Every positive null sequence and every sequence within a scaled vanishing
error of the penalized infimum has the limiting curvature cost and vanishing
scaled defect. -/
theorem curvatureCost_and_scaledDefect_tendsto [Nonempty A]
    (hF : ∀ q, 0 ≤ F q) (hC : ∀ q, 0 ≤ C q) (hRecover : SmallDefectRecovery F C D)
    (ε : ℕ → ℝ) (q : ℕ → A) (e : ℕ → ℝ) (hε : ∀ j, 0 < ε j)
    (hε0 : Tendsto ε atTop (𝓝 0)) (he : Tendsto (fun j => e j / ε j) atTop (𝓝 0))
    (hNear : ∀ᶠ j in atTop, F (q j) + ε j * C (q j) ≤ penalizedInf F C (ε j) + e j) :
    Tendsto (fun j => C (q j)) atTop (𝓝 (smallDefectCost F C)) ∧
      Tendsto (fun j => F (q j) / ε j) atTop (𝓝 0) :=
  curvatureCost_and_scaledDefect_tendsto_of_eventually_pos hF hC hRecover ε q e
    (Eventually.of_forall hε) hε0 he hNear

/-- The penalized value divided by its parameter converges to the small-defect
cost on the full positive right filter. -/
theorem penalizedInf_div_tendsto [Nonempty A]
    (hF : ∀ q, 0 ≤ F q) (hC : ∀ q, 0 ≤ C q) (hRecover : SmallDefectRecovery F C D) :
    Tendsto (fun ε => penalizedInf F C ε / ε) (𝓝[>] 0) (𝓝 (smallDefectCost F C)) := by
  have hSelect (ε : ℝ) : ∃ q, 0 < ε → F q + ε * C q ≤ penalizedInf F C ε + ε ^ 2 := by
    by_cases hε : 0 < ε
    · obtain ⟨q, hq⟩ := exists_penalizedApproximationAt (F := F) (C := C) hε
      exact ⟨q, fun _ => hq⟩
    · obtain ⟨q⟩ := ‹Nonempty A›
      exact ⟨q, fun h => (hε h).elim⟩
  choose q hq using hSelect
  have hPos : ∀ᶠ ε : ℝ in 𝓝[>] 0, 0 < ε := self_mem_nhdsWithin
  have hZero : Tendsto (id : ℝ → ℝ) (𝓝[>] 0) (𝓝 0) := tendsto_id'.2 nhdsWithin_le_nhds
  have hError : Tendsto (fun ε : ℝ => ε ^ 2 / ε) (𝓝[>] 0) (𝓝 0) := by
    apply hZero.congr'
    filter_upwards [hPos] with ε hε
    exact (show ε ^ 2 / ε = ε by rw [pow_two, mul_div_cancel_right₀ _ hε.ne']).symm
  obtain ⟨hCost, _⟩ := curvatureCost_and_scaledDefect_tendsto_of_eventually_pos hF hC hRecover
    id q (fun ε => ε ^ 2) hPos hZero hError (hPos.mono hq)
  have hLower : Tendsto (fun ε : ℝ => C (q ε) - ε ^ 2 / ε) (𝓝[>] 0) (𝓝 (smallDefectCost F C)) := by
    simpa using hCost.sub hError
  have hUpper : Tendsto (fun ε : ℝ => smallDefectCost F C + 2 * ε)
      (𝓝[>] 0) (𝓝 (smallDefectCost F C)) := by
    simpa using tendsto_const_nhds.add (hZero.const_mul 2)
  refine hLower.squeeze' hUpper ?_ (hPos.mono fun _ => penalizedInf_div_le hF hC hRecover)
  filter_upwards [hPos] with ε hε
  exact sub_le_iff_le_add.mpr ((le_add_of_nonneg_left (div_nonneg (hF (q ε)) hε.le)).trans
    (scaledPenalized_le_of_near hε (hq ε hε)))

end

end SmoothPoincare.Master3
