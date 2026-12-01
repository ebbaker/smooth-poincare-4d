import SmoothPoincare.MasterTwo.ProperPatchTailBudget
import SmoothPoincare.MasterTwo.ProperPatchTrace

/-! # Signed enclosure of retained angular modes on the marked first cap

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
The same B08 weighted correction supplies the spherical coefficients, their
equations, and the discarded-mode bound. Full-rim coefficient errors and
verified lower reconstructions on the two closed faces are additional inputs.
-/

noncomputable section

open InnerProductSpace Set Metric
open scoped ContDiff

namespace SmoothPoincare.MasterTwo

/-- A subsolution of `Δ - κ` with nonpositive rim data stays nonpositive. -/
private theorem pilotHelmholtz_nonpos_of_rim {u : PilotPlane → ℝ} {r κ : ℝ}
    (hκ : 0 < κ) (hc : ContinuousOn u (closedBall 0 r))
    (hd : ∀ x ∈ ball 0 r, ContDiffAt ℝ 2 u x)
    (hL : ∀ x ∈ ball 0 r, κ * u x ≤ Laplacian.laplacian u x)
    (hb : ∀ x ∈ sphere 0 r, u x ≤ 0) {x : PilotPlane} (hx : x ∈ closedBall 0 r) :
    u x ≤ 0 := by
  obtain ⟨y, hy, hmax⟩ := (isCompact_closedBall 0 r).exists_isMaxOn ⟨x, hx⟩ hc
  by_contra! hn
  have hyPos : 0 < u y := hn.trans_le (hmax hx)
  have hyLe : dist y 0 ≤ r := hy
  have hyOpen : y ∈ ball (0 : PilotPlane) r := by
    apply lt_of_le_of_ne hyLe
    exact fun he => (hb y he).not_gt hyPos
  have hyMax : IsLocalMax u y := hmax.isLocalMax
    (Filter.mem_of_superset (isOpen_ball.mem_nhds hyOpen) ball_subset_closedBall)
  have hΔ := DifferentialGeometry.Analysis.laplacian_nonpos_of_localMax (hd y hyOpen) hyMax
  exact (hΔ.trans' (hL y hyOpen)).not_gt (mul_pos hκ hyPos)

/-- A quadratic supersolution for `Δ - κ` in the flat two-dimensional base. -/
def pilotHelmholtzRimFactor (r κ : ℝ) (x : PilotPlane) : ℝ :=
  (4 + κ * ‖x‖^2) / (4 + κ * r^2)

theorem pilotHelmholtzRimFactor_lt_one {r κ : ℝ} (hκ : 0 < κ)
    {x : PilotPlane} (hx : x ∈ ball 0 r) : pilotHelmholtzRimFactor r κ x < 1 := by
  unfold pilotHelmholtzRimFactor
  apply (div_lt_one (by positivity)).2
  have hnorm : ‖x‖ < r := by simpa [mem_ball] using hx
  have hsq : ‖x‖^2 < r^2 := pow_lt_pow_left₀ hnorm (norm_nonneg x) (by decide)
  linarith only [mul_lt_mul_of_pos_left hsq hκ]

theorem pilotHelmholtzRimFactor_le_one {r κ : ℝ} (hκ : 0 < κ)
    {x : PilotPlane} (hx : x ∈ closedBall 0 r) : pilotHelmholtzRimFactor r κ x ≤ 1 := by
  unfold pilotHelmholtzRimFactor
  apply (div_le_one (by positivity)).2
  have hnorm : ‖x‖ ≤ r := by simpa [mem_closedBall] using hx
  linarith only [mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg x) hnorm 2) hκ.le]

/-- A bound for one coefficient's absolute error on the full base rim
extends to the closed base disk, with an explicit gain in the interior. -/
theorem pilotHelmholtz_rimError {g q : PilotPlane → ℝ} {r κ e : ℝ}
    (hκ : 0 < κ) (he : 0 ≤ e)
    (hg : ContinuousOn g (closedBall 0 r)) (hq : ContinuousOn q (closedBall 0 r))
    (hdg : ∀ x ∈ ball 0 r, ContDiffAt ℝ 2 g x)
    (hdq : ∀ x ∈ ball 0 r, ContDiffAt ℝ 2 q x)
    (hLg : ∀ x ∈ ball 0 r, Laplacian.laplacian g x = κ * g x)
    (hLq : ∀ x ∈ ball 0 r, Laplacian.laplacian q x = κ * q x)
    (hb : ∀ x ∈ sphere 0 r, |g x - q x| ≤ e) {x : PilotPlane} (hx : x ∈ closedBall 0 r) :
    |g x - q x| ≤ e * pilotHelmholtzRimFactor r κ x := by
  let c := e / (4 + κ * r^2)
  let w : PilotPlane → ℝ := fun y => 4 * c + (κ * c) * ‖y‖^2
  have hc : 0 ≤ c := div_nonneg he (by positivity)
  have hw (y : PilotPlane) : w y = e * pilotHelmholtzRimFactor r κ y := by
    unfold pilotHelmholtzRimFactor
    dsimp [w, c]
    ring
  have hwd : ContDiff ℝ 2 w := contDiff_const.add (contDiff_const.mul (contDiff_id.norm_sq ℝ))
  have hLw (y : PilotPlane) : Laplacian.laplacian w y ≤ κ * w y := by
    have hs : ContDiffAt ℝ 2 (fun z : PilotPlane => ‖z‖^2) y := contDiffAt_id.norm_sq ℝ
    have hScale : Laplacian.laplacian (fun z : PilotPlane => (κ * c) * ‖z‖^2) y =
        (κ * c) * Laplacian.laplacian (fun z : PilotPlane => ‖z‖^2) y :=
      laplacian_smul (κ * c) hs
    change Laplacian.laplacian ((fun _ : PilotPlane => 4 * c) +
      fun z : PilotPlane => (κ * c) * ‖z‖^2) y ≤ _
    rw [contDiffAt_const.laplacian_add (contDiffAt_const.mul hs), hScale]
    simp only [laplacian_const, Pi.zero_apply, zero_add, laplacian_norm_sq,
      show Module.finrank ℝ PilotPlane = 2 from finrank_euclideanSpace_fin, Nat.cast_ofNat]
    dsimp [w]
    nlinarith only [mul_nonneg hκ.le (mul_nonneg (mul_nonneg hκ.le hc) (sq_nonneg ‖y‖))]
  have hwb (y : PilotPlane) (hy : y ∈ sphere 0 r) : w y = e := by
    have hy' : ‖y‖ = r := by simpa [mem_sphere] using hy
    rw [hw, pilotHelmholtzRimFactor, hy', div_self (by positivity : 4 + κ * r^2 ≠ 0), mul_one]
  have hupper {a b : PilotPlane → ℝ}
      (ha : ContinuousOn a (closedBall 0 r)) (hb' : ContinuousOn b (closedBall 0 r))
      (hda : ∀ y ∈ ball 0 r, ContDiffAt ℝ 2 a y)
      (hdb : ∀ y ∈ ball 0 r, ContDiffAt ℝ 2 b y)
      (hLa : ∀ y ∈ ball 0 r, Laplacian.laplacian a y = κ * a y)
      (hLb : ∀ y ∈ ball 0 r, Laplacian.laplacian b y = κ * b y)
      (hrim : ∀ y ∈ sphere 0 r, a y - b y ≤ e) : a x - b x ≤ w x := by
    have hn := pilotHelmholtz_nonpos_of_rim (u := a - b - w) hκ
      ((ha.sub hb').sub hwd.continuous.continuousOn)
      (fun y hy => ((hda y hy).sub (hdb y hy)).sub hwd.contDiffAt) ?_ ?_ hx
    · simpa using sub_nonpos.mp hn
    · intro y hy
      change κ * (a y - b y - w y) ≤ Laplacian.laplacian ((fun v => a v - b v) - w) y
      rw [((hda y hy).sub (hdb y hy)).laplacian_sub hwd.contDiffAt]
      change _ ≤ Laplacian.laplacian (a - b) y - _
      rw [(hda y hy).laplacian_sub (hdb y hy), hLa y hy, hLb y hy]
      linarith only [hLw y]
    · intro y hy
      simpa [hwb y hy] using sub_nonpos.mpr (hrim y hy)
  rw [abs_le, ← hw]
  exact ⟨by linarith only [hupper hq hg hdq hdg hLq hLg (fun y hy => by
      linarith only [(abs_le.mp (hb y hy)).1])],
    hupper hg hq hdg hdq hLg hLq (fun y hy => (abs_le.mp (hb y hy)).2)⟩

/-- A net can supply the full-rim error when measurement, fitting, and
interpolation each have a verified allowance. -/
theorem pilotRimError_of_net {g q sample : PilotPlane → ℝ} {r τ a L η : ℝ}
    (net : Finset PilotPlane) (hL : 0 ≤ L)
    (hcover : ∀ x ∈ sphere (0 : PilotPlane) r, ∃ y ∈ net, dist x y ≤ η)
    (hmeasure : ∀ y ∈ net, |g y - sample y| ≤ τ)
    (hfit : ∀ y ∈ net, |sample y - q y| ≤ a)
    (hmod : ∀ x ∈ sphere (0 : PilotPlane) r, ∀ y ∈ net,
      |(g x - q x) - (g y - q y)| ≤ L * dist x y)
    {x : PilotPlane} (hx : x ∈ sphere 0 r) : |g x - q x| ≤ τ + a + L * η := by
  obtain ⟨y, hy, hd⟩ := hcover x hx
  have hyError : |g y - q y| ≤ τ + a := by
    rw [show g y - q y = (g y - sample y) + (sample y - q y) by ring]
    exact (abs_add_le _ _).trans (add_le_add (hmeasure y hy) (hfit y hy))
  have hxError : |g x - q x| ≤ |g y - q y| + |(g x - q x) - (g y - q y)| := by
    convert abs_add_le (g y - q y) ((g x - q x) - (g y - q y)) using 2
    ring
  exact hxError.trans (add_le_add hyError ((hmod x hx y hy).trans (mul_le_mul_of_nonneg_left hd hL)))

/-- Real spherical degrees 1 through 319, each with `2ℓ+1` components. -/
abbrev PilotRetainedAngularMode := Σ l : Fin 319, Fin (2 * (l.val + 1) + 1)

def pilotRetainedAngularEigenvalue (i : PilotRetainedAngularMode) : ℝ :=
  ((i.1.val : ℝ) + 1) * ((i.1.val : ℝ) + 2)

/-- The degreewise squared coefficient of the norm estimate, with the common
`π⁻²` removed. Index zero represents degree one. -/
def pilotRetainedAngularNormWeight (j : ℕ) : ℝ :=
  if j < 20 then 16 * (2 * (j : ℝ) + 3)
  else 3145728 * (2 * (j : ℝ) + 3) / (((j : ℝ) + 1) * ((j : ℝ) + 2))^2

private theorem pilotRetainedAngularNormWeight_nonneg (j : ℕ) :
    0 ≤ pilotRetainedAngularNormWeight j := by
  unfold pilotRetainedAngularNormWeight
  split <;> positivity

private theorem pilotRetainedAngularNormWeight_sum :
    ∑ j ∈ Finset.range 319, pilotRetainedAngularNormWeight j < 14400 := by
  let v (j : ℕ) : ℝ := 1 / ((j : ℝ) + 21)^2
  have hweight (j : ℕ) : pilotRetainedAngularNormWeight (20 + j) =
      3145728 * (v j - v (j + 1)) := by
    rw [pilotRetainedAngularNormWeight, ite_eq_right (by omega)]
    dsimp [v]
    push_cast
    have h1 : (j : ℝ) + 21 ≠ 0 := by positivity
    have h2 : (j : ℝ) + 22 ≠ 0 := by positivity
    rw [show (20 + (j : ℝ) + 1) = j + 21 by ring,
      show (20 + (j : ℝ) + 2) = j + 22 by ring,
      show ((j : ℝ) + 1 + 21) = j + 22 by ring]
    field_simp [h1, h2]
    ring
  have ht (n : ℕ) : ∑ j ∈ Finset.range n, (v j - v (j + 1)) = v 0 - v n := by
    induction n with
    | zero => simp
    | succ n ih => rw [Finset.sum_range_succ, ih]; ring
  have hfirst : ∑ j ∈ Finset.range 20, pilotRetainedAngularNormWeight j = 7040 := by
    norm_num [Finset.sum_range_succ, pilotRetainedAngularNormWeight]
  rw [show (319 : ℕ) = 20 + 299 by decide, Finset.sum_range_add, hfirst]
  simp_rw [hweight]
  rw [← Finset.mul_sum, ht]
  norm_num [v]

/-- The retained sum has a symmetric enclosure from energy alone. The mode
and energy hypotheses are furnished by the circular-mean estimate with the
constant Bessel term through degree 20 and the quadratic term above it. -/
theorem pilotRetainedAngularDegreeSum_abs_lt (mode energy : ℕ → ℝ) {E : ℝ}
    (hE0 : 0 ≤ E) (hE : E ≤ 1500000000) (he : ∀ j, 0 ≤ energy j)
    (hmode : ∀ j ∈ Finset.range 319,
      |mode j| ≤ (Real.sqrt (pilotRetainedAngularNormWeight j) / Real.pi) * Real.sqrt (energy j))
    (htotal : ∑ j ∈ Finset.range 319, energy j ≤ E^2) :
    |∑ j ∈ Finset.range 319, mode j| < 60000000000 := by
  have hroot : Real.sqrt (∑ j ∈ Finset.range 319, pilotRetainedAngularNormWeight j) < 120 := by
    have hs := Real.sqrt_lt_sqrt
      (Finset.sum_nonneg (fun j _ => pilotRetainedAngularNormWeight_nonneg j))
      pilotRetainedAngularNormWeight_sum
    rw [show (14400 : ℝ) = 120^2 by norm_num, Real.sqrt_sq (by norm_num)] at hs
    exact hs
  have hcoef : (Real.sqrt (∑ j ∈ Finset.range 319, pilotRetainedAngularNormWeight j) / Real.pi) < 40 :=
    (div_lt_iff₀ Real.pi_pos).2 (by linarith only [hroot, Real.pi_gt_three])
  have hcs := Real.sum_sqrt_mul_sqrt_le (Finset.range 319) pilotRetainedAngularNormWeight_nonneg he
  have hsqrt : Real.sqrt (∑ j ∈ Finset.range 319, energy j) ≤ 1500000000 := by
    exact (Real.sqrt_le_sqrt htotal).trans (by simpa only [Real.sqrt_sq hE0] using hE)
  calc
    |∑ j ∈ Finset.range 319, mode j| ≤ ∑ j ∈ Finset.range 319, |mode j| :=
      Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ j ∈ Finset.range 319,
        (Real.pi)⁻¹ * (Real.sqrt (pilotRetainedAngularNormWeight j) * Real.sqrt (energy j)) :=
      Finset.sum_le_sum (fun j hj => by
        convert hmode j hj using 1
        ring)
    _ ≤ (Real.pi)⁻¹ * (Real.sqrt (∑ j ∈ Finset.range 319, pilotRetainedAngularNormWeight j) *
        Real.sqrt (∑ j ∈ Finset.range 319, energy j)) := by
      rw [← Finset.mul_sum]
      exact mul_le_mul_of_nonneg_left hcs (by positivity)
    _ = (Real.sqrt (∑ j ∈ Finset.range 319, pilotRetainedAngularNormWeight j) / Real.pi) *
        Real.sqrt (∑ j ∈ Finset.range 319, energy j) := by ring
    _ ≤ (Real.sqrt (∑ j ∈ Finset.range 319, pilotRetainedAngularNormWeight j) / Real.pi) *
        1500000000 := mul_le_mul_of_nonneg_left hsqrt (by positivity)
    _ < 40 * 1500000000 := mul_lt_mul_of_pos_right hcoef (by norm_num)
    _ = 60000000000 := by norm_num

/-- The common reconstruction on both closed faces in the first-cap chart. -/
def pilotRetainedAngularSum (g Y : PilotRetainedAngularMode → PilotPlane → ℝ)
    (z : PilotProductChart) : ℝ := ∑ i, g i z.1 * Y i z.2

/-- A pointwise error budget that retains the angular weights and the improved
planar comparison for bases strictly inside the rim. -/
def pilotRetainedAngularError (e : PilotRetainedAngularMode → ℝ)
    (Y : PilotRetainedAngularMode → PilotPlane → ℝ) (z : PilotProductChart) : ℝ :=
  ∑ i, e i * pilotHelmholtzRimFactor (1/8) (pilotRetainedAngularEigenvalue i) z.1 * |Y i z.2|

theorem pilotRetainedAngularSum_rimError {g q Y : PilotRetainedAngularMode → PilotPlane → ℝ}
    {e : PilotRetainedAngularMode → ℝ} (he : ∀ i, 0 ≤ e i)
    (hg : ∀ i, ContinuousOn (g i) (closedBall 0 (1/8)))
    (hq : ∀ i, ContinuousOn (q i) (closedBall 0 (1/8)))
    (hdg : ∀ i, ∀ x ∈ ball 0 (1/8), ContDiffAt ℝ 2 (g i) x)
    (hdq : ∀ i, ∀ x ∈ ball 0 (1/8), ContDiffAt ℝ 2 (q i) x)
    (hLg : ∀ i, ∀ x ∈ ball 0 (1/8), Laplacian.laplacian (g i) x =
      pilotRetainedAngularEigenvalue i * g i x)
    (hLq : ∀ i, ∀ x ∈ ball 0 (1/8), Laplacian.laplacian (q i) x =
      pilotRetainedAngularEigenvalue i * q i x)
    (hb : ∀ i, ∀ x ∈ sphere 0 (1/8), |g i x - q i x| ≤ e i)
    {z : PilotProductChart} (hz : z.1 ∈ closedBall 0 (1/8)) :
    |pilotRetainedAngularSum g Y z - pilotRetainedAngularSum q Y z| ≤
      pilotRetainedAngularError e Y z := by
  unfold pilotRetainedAngularSum pilotRetainedAngularError
  rw [← Finset.sum_sub_distrib]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  rw [← sub_mul, abs_mul]
  have hκ : 0 < pilotRetainedAngularEigenvalue i := by
    unfold pilotRetainedAngularEigenvalue
    positivity
  exact mul_le_mul_of_nonneg_right
    (pilotHelmholtz_rimError hκ (he i) (hg i) (hq i) (hdg i) (hdq i)
      (hLg i) (hLq i) (hb i) hz) (abs_nonneg _)

/-- Lower enclosures of the same signed reconstruction on both complete faces
give a lower bound on the full patch, including the shared corner. The angular
tail of the original scalar consumes the separately checked tail budget. -/
theorem pilotProperPatch_lowerBound_of_rim_modes {f : PilotProductChart → ℝ}
    {g q Y : PilotRetainedAngularMode → PilotPlane → ℝ} {e : PilotRetainedAngularMode → ℝ}
    (hc : ContinuousOn f (closure pilotProperPatch))
    (hd : ∀ z ∈ pilotProperPatch, ContDiffAt ℝ 2 f z)
    (hL : ∀ z ∈ pilotProperPatch, pilotProductLaplacian f z = 0)
    (he : ∀ i, 0 ≤ e i)
    (hg : ∀ i, ContinuousOn (g i) (closedBall 0 (1/8)))
    (hq : ∀ i, ContinuousOn (q i) (closedBall 0 (1/8)))
    (hdg : ∀ i, ∀ x ∈ ball 0 (1/8), ContDiffAt ℝ 2 (g i) x)
    (hdq : ∀ i, ∀ x ∈ ball 0 (1/8), ContDiffAt ℝ 2 (q i) x)
    (hLg : ∀ i, ∀ x ∈ ball 0 (1/8), Laplacian.laplacian (g i) x =
      pilotRetainedAngularEigenvalue i * g i x)
    (hLq : ∀ i, ∀ x ∈ ball 0 (1/8), Laplacian.laplacian (q i) x =
      pilotRetainedAngularEigenvalue i * q i x)
    (hb : ∀ i, ∀ x ∈ sphere 0 (1/8), |g i x - q i x| ≤ e i)
    {E diskMargin angularMargin : ℝ} (hE : E ≤ 1500000000)
    (hTail : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      |f z - pilotRetainedAngularSum g Y z| ≤ pilotAngularTailBudget E)
    (hDisk : ∀ z ∈ pilotProperPatchDiskFace,
      diskMargin ≤ pilotRetainedAngularSum q Y z - pilotRetainedAngularError e Y z)
    (hAngular : ∀ z ∈ pilotProperPatchAngularFace,
      angularMargin ≤ pilotRetainedAngularSum q Y z - pilotRetainedAngularError e Y z)
    (z : PilotProductChart) (hz : z ∈ closure pilotProperPatch) :
    min diskMargin angularMargin - 1/256 < f z := by
  have faceBound (w : PilotProductChart)
      (hface : w ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace)
      {m : ℝ} (hm : m ≤ pilotRetainedAngularSum q Y w - pilotRetainedAngularError e Y w) :
      m - pilotAngularTailBudget E ≤ f w := by
    have hbase : w.1 ∈ closedBall (0 : PilotPlane) (1/8) :=
      hface.elim (fun hw => sphere_subset_closedBall hw.1) (fun hw => hw.1)
    have herr := pilotRetainedAngularSum_rimError (Y := Y) he hg hq hdg hdq hLg hLq hb hbase
    linarith only [hm, (abs_le.mp herr).1, (abs_le.mp (hTail w hface)).1]
  have h := pilotProperPatch_lowerBound hc hd hL
    (fun w hw => faceBound w (Or.inl hw) (hDisk w hw))
    (fun w hw => faceBound w (Or.inr hw) (hAngular w hw)) z hz
  rw [min_sub_sub_right] at h
  exact (sub_lt_sub_left (pilotAngularTailBudget_lt hE) _).trans_le h

end SmoothPoincare.MasterTwo
