import SmoothPoincare.MasterTwo.CarveOneSurvivorInversion
import SmoothPoincare.MasterTwo.CarveOneSurvivorShell
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Inv

/-! # Three one-sided tangents at the one-survivor rim

For Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
Owner 19-E02 at 28f3f69e6ee6. Independent serving and effort data unavailable.
The domain here uses the ambient coordinates on one unrounded half-ball.
-/

noncomputable section

open Set
namespace SmoothPoincare.MasterTwo.OneSurvivor

open CarveOneSurvivorShell (hemisphere hemisphere_rim)

/-- Retain the closed exterior of the open unit half-ball in the upper half-space. -/
def rayExterior : Set Point := {p | 0 ≤ p.2 ∧ 1 ≤ square p}

private theorem unit_smul_square (x : Horizontal) (hx : ‖x‖ = 1) (a : ℝ) :
    ‖a • x‖ ^ 2 = a ^ 2 := by simp [norm_smul, hx, sq_abs]

private theorem rimFace_derivative (x : Horizontal) (hx : ‖x‖ = 1) :
    HasDerivAt (fun s : ℝ => hemisphere ((1-s) • x)) ((0,1) : Point) 0 := by
  have hl : HasDerivAt (fun s : ℝ => 1-s) (-1) 0 := (hasDerivAt_id 0).const_sub 1
  have hq : HasDerivAt (fun s : ℝ => (1-s)^2) (-2) 0 := by convert! hl.pow 2 using 1; norm_num
  have hd : HasDerivAt (fun s : ℝ => 1+(1-s)^2) (-2) 0 := hq.const_add 1
  have denom : (1:ℝ)+(1-0)^2 ≠ 0 := by norm_num
  have hhor : HasDerivAt (fun s : ℝ => 2*(1-s)/(1+(1-s)^2)) 0 0 := by
    convert! ((hl.const_mul 2).div hd denom) using 1; norm_num
  have hvert : HasDerivAt (fun s : ℝ => (1-(1-s)^2)/(1+(1-s)^2)) 1 0 := by
    convert! ((hq.const_sub 1).div hd denom) using 1; norm_num
  convert! (hhor.smul_const x).prodMk hvert using 1
  · funext s
    simp only [hemisphere, unit_smul_square x hx, smul_smul]
    congr 2
    ring
  · simp

/-- Height readouts on the flat wall, the rim ray and the attaching disk
are incompatible with an ambient first derivative on the retained quarter-space. -/
theorem no_rawRim_height_derivative (x : Horizontal) (hx : ‖x‖ = 1)
    (H : Point → ℝ)
    (wall : ∀ s ∈ Icc (0:ℝ) 1, H ((1+s) • x, 0) = 0)
    (ray : ∀ s ∈ Icc (0:ℝ) 1, H ((1+s) • x, s) = s)
    (disk : ∀ s ∈ Icc (0:ℝ) 1, H (hemisphere ((1-s) • x)) = 0) :
    ¬ DifferentiableWithinAt ℝ H rayExterior (x,0) := by
  intro hf
  let A := fderivWithin ℝ H rayExterior (x,0)
  have hA : HasFDerivWithinAt H A rayExterior (x,0) := hf.hasFDerivWithinAt
  have h0 : (0:ℝ) ∈ Icc (0:ℝ) 1 := by constructor <;> norm_num
  have measure (c : ℝ → Point) (v : Point) (g : ℝ → ℝ) (d : ℝ)
      (hc : HasDerivAt c v 0) (hz : c 0 = (x,0)) (hm : MapsTo c (Icc 0 1) rayExterior)
      (hg : HasDerivAt g d 0) (he : ∀ s ∈ Icc (0:ℝ) 1, H (c s) = g s) : A v = d := by
    have hcA := (hz ▸ hA : HasFDerivWithinAt H A rayExterior (c 0))
    have hcH := hcA.comp_hasDerivWithinAt 0 hc.hasDerivWithinAt hm
    have hdg : HasDerivWithinAt g (A v) (Icc 0 1) 0 :=
      hcH.congr (fun s hs => (he s hs).symm) (he 0 h0).symm
    exact (hdg.derivWithin (uniqueDiffOn_Icc_zero_one _ h0)).symm.trans
      (hg.hasDerivWithinAt.derivWithin (uniqueDiffOn_Icc_zero_one _ h0))
  have hlin : HasDerivAt (fun s : ℝ => (1+s) • x) x 0 := by
    simpa using ((hasDerivAt_id (0:ℝ)).const_add 1).smul_const x
  have hwall := measure (fun s => ((1+s) • x,0)) (x,0) (fun _ => 0) 0
    (hlin.prodMk (hasDerivAt_const _ _)) (by simp) (by
      intro s hs
      simp only [rayExterior, mem_ofPred_eq, square, unit_smul_square x hx]
      exact ⟨by norm_num, by nlinarith [hs.1]⟩) (hasDerivAt_const _ _) wall
  have hray := measure (fun s => ((1+s) • x,s)) (x,1) id 1
    (hlin.prodMk (hasDerivAt_id 0)) (by simp) (by
      intro s hs
      simp only [rayExterior, mem_ofPred_eq, square, unit_smul_square x hx]
      exact ⟨hs.1, by nlinarith [hs.1, sq_nonneg s]⟩) (hasDerivAt_id _) ray
  have hface := measure (fun s => hemisphere ((1-s) • x)) (0,1) (fun _ => 0) 0
    (rimFace_derivative x hx) (by simp [hemisphere_rim hx]) (by
      intro s hs
      have hn : ‖(1-s) • x‖ ≤ 1 := by
        rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by linarith [hs.2]), hx, mul_one]
        linarith [hs.1]
      have hsphere := CarveOneSurvivorShell.radius_hemisphere ((1-s) • x)
      change Real.sqrt (square _) = 1 at hsphere
      have hsq : square (hemisphere ((1-s) • x)) = 1 := by
        rw [← Real.sq_sqrt (show 0 ≤ square (hemisphere ((1-s) • x)) by unfold square; positivity), hsphere]
        norm_num
      exact ⟨(CarveOneSurvivorShell.hemisphere_height_nonneg_iff _).2 hn, hsq.ge⟩)
    (hasDerivAt_const _ _) disk
  have hadd : (x,0) + ((0,1) : Point) = (x,1) := by simp
  rw [← hadd, map_add, hwall, hface] at hray
  norm_num at hray

end SmoothPoincare.MasterTwo.OneSurvivor
