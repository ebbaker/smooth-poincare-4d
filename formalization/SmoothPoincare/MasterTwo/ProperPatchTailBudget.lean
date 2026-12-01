import SmoothPoincare.MasterTwo.SignedProductPatch
import Mathlib.Analysis.Real.Pi.Bounds

/-! # The discarded spherical degrees on the marked first-cap patch

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 8b71c689. Selected lead GPT-6.2 Astra/ultra. Actual serving settings unavailable.
The geometric mode estimates use the real unit sphere and the centered disk of radius 1/8.
-/
noncomputable section
open Set Filter
open scoped Topology

namespace SmoothPoincare.MasterTwo

/-- Sum the discarded degrees starting at `N+1`. The mode and energy inequalities
are inputs, as is convergence to the actual trace tail. -/
theorem pilotAngularTail_le_of_modes (N : ℕ) (mode energy : ℕ → ℝ) {C E tail : ℝ}
    (hC : 0 ≤ C) (hE : 0 ≤ E) (he : ∀ j, 0 ≤ energy j)
    (hm : ∀ j : ℕ, let l : ℝ := N + 1 + (j : ℝ)
      |mode j| ≤ C * Real.sqrt ((2*l + 1) / (l * (l+1))^2) * Real.sqrt (energy j))
    (hSum : ∀ n, ∑ j ∈ Finset.range n, energy j ≤ E^2)
    (hlim : Tendsto (fun n => ∑ j ∈ Finset.range n, mode j) atTop (𝓝 tail)) :
    |tail| ≤ C / ((N : ℝ) + 1) * E := by
  let v (j : ℕ) : ℝ := 1 / ((N : ℝ) + 1 + j)^2
  have hv (j) : 0 ≤ v j := by dsimp [v]; positivity
  have hdiff (j : ℕ) : v j - v (j+1) =
      (2 * ((N : ℝ) + 1 + j) + 1) /
        (((N : ℝ) + 1 + j) * (((N : ℝ) + 1 + j)+1))^2 := by
    dsimp [v]
    push_cast
    have h : (N : ℝ) + 1 + j ≠ 0 := by positivity
    have h' : (N : ℝ) + 1 + j + 1 ≠ 0 := by positivity
    rw [show (N : ℝ) + 1 + (j + 1) = N + 1 + j + 1 by ring]
    field_simp
    ring
  have hd (j) : 0 ≤ v j - v (j+1) := by rw [hdiff]; positivity
  have htel (n : ℕ) : ∑ j ∈ Finset.range n, (v j - v (j+1)) = v 0 - v n := by
    induction n with
    | zero => simp
    | succ n ih => rw [Finset.sum_range_succ, ih]; ring
  apply le_of_tendsto hlim.abs
  apply Eventually.of_forall
  intro n
  have hcs := Real.sum_sqrt_mul_sqrt_le (Finset.range n) hd he
  rw [htel] at hcs
  have hw : Real.sqrt (v 0 - v n) ≤ 1 / ((N : ℝ) + 1) := by
    apply (Real.sqrt_le_sqrt (sub_le_self _ (hv n))).trans_eq
    simp [v, Real.sqrt_sq (by positivity : (0:ℝ) ≤ N+1)]
  have he' := Real.sqrt_le_sqrt (hSum n)
  rw [Real.sqrt_sq hE] at he'
  calc
    |∑ j ∈ Finset.range n, mode j| ≤ ∑ j ∈ Finset.range n, |mode j| := Finset.abs_sum_le_sum_abs ..
    _ ≤ ∑ j ∈ Finset.range n, C * (Real.sqrt (v j-v (j+1)) * Real.sqrt (energy j)) := by
      exact Finset.sum_le_sum fun j _ => by simpa only [hdiff, mul_assoc] using hm j
    _ ≤ C * (1 / ((N : ℝ)+1) * E) := by
      rw [← Finset.mul_sum]
      exact mul_le_mul_of_nonneg_left (hcs.trans (mul_le_mul hw he' (Real.sqrt_nonneg _)
        (by positivity))) hC
    _ = _ := by ring

/-- Degree 320 begins the tail. The sixteenth term of the circular mean
series gives the power 33 of the reciprocal disk radius. -/
def pilotAngularTailBudget (E : ℝ) : ℝ :=
  E * Real.sqrt 33 * 2^31 * (Nat.factorial 16 : ℝ)^2 * 8^33 /
    (Real.pi * 320 * (320 * 321)^15)

theorem pilotAngularTailBudget_lt {E : ℝ} (hE : E ≤ 1500000000) :
    pilotAngularTailBudget E < 1 / 256 := by
  unfold pilotAngularTailBudget
  apply (div_lt_iff₀ (by positivity)).2
  have hroot : Real.sqrt 33 ≤ 6 := (Real.sqrt_le_iff).2 ⟨by norm_num, by norm_num⟩
  calc
    _ ≤ 1500000000 * 6 * 2^31 * (Nat.factorial 16 : ℝ)^2 * 8^33 := by gcongr
    _ < (1 / 256 : ℝ) * (3 * 320 * (320 * 321)^15) := by norm_num [Nat.factorial]
    _ ≤ _ := by gcongr; exact Real.pi_gt_three.le

/-- A signed lower enclosure of the retained degrees on both faces, together
with the discarded-mode bound there, propagates inside the patch. -/
theorem pilotProduct_lowerBound_of_low_modes {U : Set PilotProductChart}
    (hU : IsOpen U) (hK : IsCompact (closure U)) {f low : PilotProductChart → ℝ}
    (hc : ContinuousOn f (closure U)) (hd : ∀ z ∈ U, ContDiffAt ℝ 2 f z)
    (hL : ∀ z ∈ U, pilotProductLaplacian f z = 0)
    (hsize : ∀ z ∈ frontier U, ‖z.1‖^2 ≤ (1/8 : ℝ)^2)
    {E m : ℝ} (hE : E ≤ 1500000000)
    (hTail : ∀ z ∈ frontier U, |f z - low z| ≤ pilotAngularTailBudget E)
    (hLow : ∀ z ∈ frontier U, m ≤ low z) (z : PilotProductChart) (hz : z ∈ closure U) :
    m - 1/256 ≤ f z := by
  have hb (x) (hx : x ∈ frontier U) : m - 1/256 ≤ f x := by
    have h := (abs_le.mp (hTail x hx)).1
    linarith only [h, hLow x hx, pilotAngularTailBudget_lt hE]
  simpa using pilotProduct_patch_lowerBound hU hK hc hd (B := 0) le_rfl hsize
    (fun x hx => (hL x hx).le) hb z hz

end SmoothPoincare.MasterTwo
