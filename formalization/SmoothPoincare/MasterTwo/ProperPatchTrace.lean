import SmoothPoincare.MasterTwo.SignedProductPatch
import Mathlib.Analysis.SpecialFunctions.Exp

/-! # The two trace faces of the fixed Miller–Schupp product patch

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input `8b71c689`. The marked physical correction supplies the harmonic scalar.
The local comparison function and the zero trial have separate roles.
-/

noncomputable section

open Set Metric
open scoped ContDiff

namespace SmoothPoincare.MasterTwo

def pilotProperPatch : Set PilotProductChart :=
  ball 0 (1/8) ×ˢ ball 0 (Real.sqrt (1/3))

def pilotProperPatchDiskFace : Set PilotProductChart :=
  sphere 0 (1/8) ×ˢ closedBall 0 (Real.sqrt (1/3))

def pilotProperPatchAngularFace : Set PilotProductChart :=
  closedBall 0 (1/8) ×ˢ sphere 0 (Real.sqrt (1/3))

def pilotProperPatchCorner : Set PilotProductChart :=
  pilotProperPatchDiskFace ∩ pilotProperPatchAngularFace

theorem pilotProperPatch_frontier :
    frontier pilotProperPatch = pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace := by
  have hr : Real.sqrt (1/3 : ℝ) ≠ 0 := by positivity
  have hb : (1/8 : ℝ) ≠ 0 := by norm_num
  unfold pilotProperPatch pilotProperPatchDiskFace pilotProperPatchAngularFace
  rw [frontier_prod_eq, closure_ball _ hb, closure_ball _ hr,
    frontier_ball _ hb, frontier_ball _ hr, union_comm]

/-- Separate lower measurements on the two closed faces give the patch lower bound. -/
theorem pilotProperPatch_lowerBound {f : PilotProductChart → ℝ}
    (hc : ContinuousOn f (closure pilotProperPatch))
    (hd : ∀ z ∈ pilotProperPatch, ContDiffAt ℝ 2 f z)
    (hL : ∀ z ∈ pilotProperPatch, pilotProductLaplacian f z = 0)
    {diskMargin angularMargin : ℝ}
    (hDisk : ∀ z ∈ pilotProperPatchDiskFace, diskMargin ≤ f z)
    (hAngular : ∀ z ∈ pilotProperPatchAngularFace, angularMargin ≤ f z)
    (z : PilotProductChart) (hz : z ∈ closure pilotProperPatch) :
    min diskMargin angularMargin ≤ f z := by
  have hopen : IsOpen pilotProperPatch := isOpen_ball.prod isOpen_ball
  have hcompact : IsCompact (closure pilotProperPatch) := by
    have hr : Real.sqrt (1/3 : ℝ) ≠ 0 := by positivity
    unfold pilotProperPatch
    rw [closure_prod_eq, closure_ball _ (by norm_num), closure_ball _ hr]
    exact (isCompact_closedBall _ _).prod (isCompact_closedBall _ _)
  have hsize (w : PilotProductChart) (hw : w ∈ frontier pilotProperPatch) :
      ‖w.1‖ ^ 2 ≤ (1/8 : ℝ) ^ 2 := by
    rw [pilotProperPatch_frontier] at hw
    have hbase : w.1 ∈ closedBall (0 : PilotPlane) (1/8) :=
      hw.elim (fun h => sphere_subset_closedBall h.1) (fun h => h.1)
    exact pow_le_pow_left₀ (norm_nonneg _) (by simpa [mem_closedBall] using hbase) 2
  have allFaces (w : PilotProductChart) (hw : w ∈ frontier pilotProperPatch) :
      min diskMargin angularMargin ≤ f w := by
    rw [pilotProperPatch_frontier] at hw
    exact hw.elim (fun h => (min_le_left _ _).trans (hDisk w h))
      (fun h => (min_le_right _ _).trans (hAngular w h))
  simpa using pilotProduct_patch_lowerBound hopen hcompact hc hd (B := 0) le_rfl hsize
    (fun w hw => (hL w hw).le) allFaces z hz

/-- The local harmonic comparison in stereographic coordinates about the chosen angular pole. -/
def pilotProperPatchTrial (z : PilotProductChart) : ℝ :=
  Real.sqrt 2 * Real.exp (Real.sqrt 2 * z.1 0) * ((1 - ‖z.2‖ ^ 2) / (1 + ‖z.2‖ ^ 2))

def pilotProperPatchTrialMin : ℝ := Real.exp (-Real.sqrt 2 / 8) / Real.sqrt 2

def pilotProperPatchDiskMax : ℝ := Real.sqrt 2 * Real.exp (Real.sqrt 2 / 8)

def pilotProperPatchAngularMax : ℝ := Real.exp (Real.sqrt 2 / 8) / Real.sqrt 2

private theorem half_sqrt_two_mul (x : ℝ) : Real.sqrt 2 * x * (1/2) = x / Real.sqrt 2 := by
  have hs : Real.sqrt (2 : ℝ) ≠ 0 := by positivity
  have hs2 := Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)
  apply (eq_div_iff hs).2
  calc
    Real.sqrt 2 * x * (1/2) * Real.sqrt 2 = (Real.sqrt 2) ^ 2 * x * (1/2) := by ring
    _ = x := by rw [hs2]; ring

private theorem fraction_bounds {t : PilotPlane} (ht : ‖t‖ ≤ Real.sqrt (1/3)) :
    1/2 ≤ (1 - ‖t‖ ^ 2) / (1 + ‖t‖ ^ 2) ∧
      (1 - ‖t‖ ^ 2) / (1 + ‖t‖ ^ 2) ≤ 1 := by
  have hs := Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 1/3)
  have ht2 := pow_le_pow_left₀ (norm_nonneg _) ht 2
  rw [hs] at ht2
  constructor
  · apply (le_div_iff₀ (by positivity)).2
    linarith
  · apply (div_le_iff₀ (by positivity)).2
    linarith [sq_nonneg ‖t‖]

private theorem angular_fraction {t : PilotPlane} (ht : ‖t‖ = Real.sqrt (1/3)) :
    (1 - ‖t‖ ^ 2) / (1 + ‖t‖ ^ 2) = 1/2 := by
  rw [ht, Real.sq_sqrt (by norm_num)]
  norm_num

private theorem exp_bounds {z : PilotPlane} (hz : ‖z‖ ≤ 1/8) :
    Real.exp (-Real.sqrt 2 / 8) ≤ Real.exp (Real.sqrt 2 * z 0) ∧
      Real.exp (Real.sqrt 2 * z 0) ≤ Real.exp (Real.sqrt 2 / 8) := by
  have hcoord : |z 0| ≤ 1/8 := (PiLp.norm_apply_le z 0).trans hz
  have hs := Real.sqrt_nonneg (2 : ℝ)
  have hl := mul_le_mul_of_nonneg_left (abs_le.mp hcoord).1 hs
  have hu := mul_le_mul_of_nonneg_left (abs_le.mp hcoord).2 hs
  exact ⟨Real.exp_le_exp.mpr (by linarith), Real.exp_le_exp.mpr (by linarith)⟩

/-- The spherical latitude bound and the disk radius give a common comparison margin. -/
theorem pilotProperPatch_trial_minBound (z : PilotProductChart) (hz : z ∈ closure pilotProperPatch) :
    pilotProperPatchTrialMin ≤ pilotProperPatchTrial z := by
  have hr : Real.sqrt (1/3 : ℝ) ≠ 0 := by positivity
  have hz' := hz
  unfold pilotProperPatch at hz'
  rw [closure_prod_eq, closure_ball _ (by norm_num), closure_ball _ hr] at hz'
  have hx := exp_bounds (show ‖z.1‖ ≤ 1/8 by simpa [mem_closedBall] using hz'.1)
  have ht := fraction_bounds (show ‖z.2‖ ≤ Real.sqrt (1/3) by
    simpa [mem_closedBall] using hz'.2)
  unfold pilotProperPatchTrial pilotProperPatchTrialMin
  rw [← half_sqrt_two_mul]
  exact mul_le_mul (mul_le_mul_of_nonneg_left hx.1 (by positivity)) ht.1
    (by norm_num) (by positivity)

/-- This local comparison attains its disk-face maximum at base `(1/8,0)` and angular pole. -/
theorem pilotProperPatch_disk_max :
    IsGreatest (pilotProperPatchTrial '' pilotProperPatchDiskFace) pilotProperPatchDiskMax := by
  constructor
  · let z : PilotProductChart := (EuclideanSpace.single 0 (1/8), 0)
    refine ⟨z, ⟨by simp [z], by simp [z, mem_closedBall, Real.sqrt_nonneg]⟩, ?_⟩
    simp [z, pilotProperPatchTrial, pilotProperPatchDiskMax, div_eq_mul_inv]
  · rintro _ ⟨z, hz, rfl⟩
    have hx := exp_bounds (show ‖z.1‖ ≤ 1/8 by
      simpa [mem_closedBall] using (sphere_subset_closedBall
        (show z.1 ∈ sphere (0 : PilotPlane) (1/8) from hz.1)))
    have ht := fraction_bounds (show ‖z.2‖ ≤ Real.sqrt (1/3) by
      simpa [mem_closedBall] using (show z.2 ∈ closedBall (0 : PilotPlane) (Real.sqrt (1/3)) from hz.2))
    unfold pilotProperPatchTrial pilotProperPatchDiskMax
    simpa only [mul_one] using mul_le_mul (mul_le_mul_of_nonneg_left hx.2 (by positivity : 0 ≤ Real.sqrt 2))
      ht.2 (ht.1.trans' (by norm_num)) (by positivity)

private theorem corner_witness :
    pilotProperPatchAngularMax ∈ pilotProperPatchTrial '' pilotProperPatchCorner := by
  let z : PilotProductChart :=
    (EuclideanSpace.single 0 (1/8), EuclideanSpace.single 0 (Real.sqrt (1/3)))
  have hx : z.1 ∈ sphere (0 : PilotPlane) (1/8) := by simp [z]
  have ht : z.2 ∈ sphere (0 : PilotPlane) (Real.sqrt (1/3)) := by
    simp [z, Real.sqrt_nonneg]
  refine ⟨z, ⟨⟨hx, sphere_subset_closedBall ht⟩, ⟨sphere_subset_closedBall hx, ht⟩⟩, ?_⟩
  unfold pilotProperPatchTrial pilotProperPatchAngularMax
  rw [angular_fraction (by simpa [mem_sphere] using ht), half_sqrt_two_mul]
  simp [z, div_eq_mul_inv]

/-- The angular face has half the disk-face maximum and attains it at the corner. -/
theorem pilotProperPatch_angular_max :
    IsGreatest (pilotProperPatchTrial '' pilotProperPatchAngularFace) pilotProperPatchAngularMax := by
  constructor
  · exact image_mono inter_subset_right corner_witness
  · rintro _ ⟨z, hz, rfl⟩
    have hx := exp_bounds (show ‖z.1‖ ≤ 1/8 by
      simpa [mem_closedBall] using (show z.1 ∈ closedBall (0 : PilotPlane) (1/8) from hz.1))
    have ht : ‖z.2‖ = Real.sqrt (1/3) := by
      simpa [mem_sphere] using (show z.2 ∈ sphere (0 : PilotPlane) (Real.sqrt (1/3)) from hz.2)
    unfold pilotProperPatchTrial pilotProperPatchAngularMax
    rw [angular_fraction ht, half_sqrt_two_mul]
    exact div_le_div_of_nonneg_right hx.2 (by positivity)

theorem pilotProperPatch_corner_max :
    IsGreatest (pilotProperPatchTrial '' pilotProperPatchCorner) pilotProperPatchAngularMax :=
  ⟨corner_witness, fun _ hx => pilotProperPatch_angular_max.2 (image_mono inter_subset_right hx)⟩

/-- Even a zero allowance around the identically zero reconstruction cannot keep the
separate losses below the common positive comparison margin. Each loss must bound the
comparison minus the reconstruction on its own physical face or corner. -/
theorem pilotProperPatch_zeroReconstructionFails {diskError angularError cornerError : ℝ}
    (hDisk : ∀ z ∈ pilotProperPatchDiskFace, pilotProperPatchTrial z ≤ diskError)
    (hAngular : ∀ z ∈ pilotProperPatchAngularFace, pilotProperPatchTrial z ≤ angularError)
    (hCorner : ∀ z ∈ pilotProperPatchCorner, pilotProperPatchTrial z ≤ cornerError) :
    pilotProperPatchTrialMin < diskError ∧ pilotProperPatchTrialMin < angularError ∧
      pilotProperPatchTrialMin < cornerError := by
  have hs : 0 < Real.sqrt (2 : ℝ) := by positivity
  have hExp : Real.exp (-Real.sqrt 2 / 8) < Real.exp (Real.sqrt 2 / 8) :=
    Real.exp_lt_exp.mpr (by linarith)
  have hAngularMin : pilotProperPatchTrialMin < pilotProperPatchAngularMax :=
    div_lt_div_of_pos_right hExp hs
  have hMax : pilotProperPatchAngularMax ≤ pilotProperPatchDiskMax := by
    unfold pilotProperPatchAngularMax pilotProperPatchDiskMax
    rw [← half_sqrt_two_mul]
    exact mul_le_of_le_one_right (by positivity) (by norm_num)
  obtain ⟨d, hd, hde⟩ := pilotProperPatch_disk_max.1
  obtain ⟨a, ha, hae⟩ := pilotProperPatch_angular_max.1
  obtain ⟨c, hc, hce⟩ := pilotProperPatch_corner_max.1
  exact ⟨hAngularMin.trans_le (hMax.trans (hde ▸ hDisk d hd)),
    hAngularMin.trans_le (hae ▸ hAngular a ha), hAngularMin.trans_le (hce ▸ hCorner c hc)⟩

end SmoothPoincare.MasterTwo
