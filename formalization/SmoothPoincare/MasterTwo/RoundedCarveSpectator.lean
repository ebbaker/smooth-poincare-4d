import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Real.Sqrt

/-! # Separation of the two attaching charts in the rounded carve

These are the CRV E01 attaching parametrizations with unit complex phase and
normal radius four. The two open angular sectors also separate their
positive radial extensions, as used on the two-sided collar.
-/

open Filter Set
open scoped ComplexConjugate Topology

namespace SmoothPoincare.MasterTwo

noncomputable section

private def roundedCarveAttachingRadius (w : ℂ) : ℝ :=
  Real.sqrt (1 - (1 / 8 : ℝ) ^ 2 * ‖w‖ ^ 2)

/-- The enlarged attachment at the first Hopf component, with its prescribed
conjugation of the normal coordinate. Here the phase is a unit complex number. -/
def roundedCarveFirstAttachment (θ w : ℂ) : ℂ × ℂ :=
  (θ * (roundedCarveAttachingRadius w : ℂ), (1 / 8 : ℝ) • conj w)

/-- The enlarged attachment at the second Hopf component. -/
def roundedCarveSecondAttachment (θ w : ℂ) : ℂ × ℂ :=
  (roundedCarveFirstAttachment θ w).swap

/-- An open sector containing the first enlarged sphere chart and its radial collar. -/
def roundedCarveFirstSector : Set (ℂ × ℂ) :=
  {p | ‖p.2‖ < ‖p.1‖}

/-- An open sector containing the entire spectator chart and its radial collar. -/
def roundedCarveSecondSector : Set (ℂ × ℂ) :=
  {p | ‖p.1‖ < ‖p.2‖}

theorem isOpen_roundedCarveFirstSector : IsOpen roundedCarveFirstSector :=
  isOpen_lt continuous_snd.norm continuous_fst.norm

theorem isOpen_roundedCarveSecondSector : IsOpen roundedCarveSecondSector :=
  isOpen_lt continuous_fst.norm continuous_snd.norm

theorem roundedCarveSectors_disjoint : Disjoint roundedCarveFirstSector roundedCarveSecondSector := by
  rw [Set.disjoint_left]
  intro p hp₁ hp₂
  change ‖p.2‖ < ‖p.1‖ at hp₁
  change ‖p.1‖ < ‖p.2‖ at hp₂
  exact hp₁.asymm hp₂

private theorem roundedCarveAttachingRadicand_gt {w : ℂ} (hw : ‖w‖ < 4) :
    3 / 4 < 1 - (1 / 8 : ℝ) ^ 2 * ‖w‖ ^ 2 := by
  have hsq : ‖w‖ ^ 2 < (4 : ℝ) ^ 2 :=
    (sq_lt_sq₀ (norm_nonneg w) (by norm_num)).2 hw
  linarith

private theorem norm_roundedCarveFirstAttachment_fst {θ : ℂ} (hθ : ‖θ‖ = 1) (w : ℂ) :
    ‖(roundedCarveFirstAttachment θ w).1‖ = roundedCarveAttachingRadius w := by
  change ‖θ * (roundedCarveAttachingRadius w : ℂ)‖ = roundedCarveAttachingRadius w
  rw [norm_mul, hθ, one_mul, Complex.norm_real]
  exact Real.norm_of_nonneg (Real.sqrt_nonneg _)

private theorem norm_roundedCarveFirstAttachment_snd (θ w : ℂ) :
    ‖(roundedCarveFirstAttachment θ w).2‖ = (1 / 8 : ℝ) * ‖w‖ := by
  change ‖(1 / 8 : ℝ) • conj w‖ = _
  rw [norm_smul, Complex.norm_conj, Real.norm_of_nonneg (by norm_num)]

/-- The two components satisfy the unit-sphere equation in the first chart. -/
theorem roundedCarveFirstAttachment_norm_sq {θ w : ℂ} (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4) :
    ‖(roundedCarveFirstAttachment θ w).1‖ ^ 2 +
      ‖(roundedCarveFirstAttachment θ w).2‖ ^ 2 = 1 := by
  rw [norm_roundedCarveFirstAttachment_fst hθ, norm_roundedCarveFirstAttachment_snd,
    roundedCarveAttachingRadius]
  rw [Real.sq_sqrt ((by norm_num : (0 : ℝ) ≤ 3 / 4).trans (roundedCarveAttachingRadicand_gt hw).le)]
  ring

/-- The second chart also takes values in the unit sphere. -/
theorem roundedCarveSecondAttachment_norm_sq {θ w : ℂ} (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4) :
    ‖(roundedCarveSecondAttachment θ w).1‖ ^ 2 +
      ‖(roundedCarveSecondAttachment θ w).2‖ ^ 2 = 1 := by
  simpa only [roundedCarveSecondAttachment, Prod.fst_swap, Prod.snd_swap, add_comm] using
    roundedCarveFirstAttachment_norm_sq hθ hw

/-- The first chart has a strict half-radius margin in each coordinate. -/
theorem roundedCarveFirstAttachment_margin {θ w : ℂ} (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4) :
    ‖(roundedCarveFirstAttachment θ w).2‖ < 1 / 2 ∧
      1 / 2 < ‖(roundedCarveFirstAttachment θ w).1‖ := by
  constructor
  · rw [norm_roundedCarveFirstAttachment_snd]
    linarith
  · rw [norm_roundedCarveFirstAttachment_fst hθ, roundedCarveAttachingRadius,
      Real.lt_sqrt (by norm_num)]
    exact (by norm_num : (1 / 2 : ℝ) ^ 2 < 3 / 4).trans (roundedCarveAttachingRadicand_gt hw)

/-- The margin reverses in the second chart. -/
theorem roundedCarveSecondAttachment_margin {θ w : ℂ} (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4) :
    ‖(roundedCarveSecondAttachment θ w).1‖ < 1 / 2 ∧
      1 / 2 < ‖(roundedCarveSecondAttachment θ w).2‖ :=
  roundedCarveFirstAttachment_margin hθ hw

theorem roundedCarveFirstAttachment_mem_sector {θ w : ℂ} (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4) :
    roundedCarveFirstAttachment θ w ∈ roundedCarveFirstSector :=
  (roundedCarveFirstAttachment_margin hθ hw).1.trans
    (roundedCarveFirstAttachment_margin hθ hw).2

theorem roundedCarveSecondAttachment_mem_sector {θ w : ℂ} (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4) :
    roundedCarveSecondAttachment θ w ∈ roundedCarveSecondSector :=
  (roundedCarveSecondAttachment_margin hθ hw).1.trans
    (roundedCarveSecondAttachment_margin hθ hw).2

/-- The first sector contains the radial thickening of the first chart. -/
theorem roundedCarveFirstAttachment_radial_mem_sector {θ w : ℂ} (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4)
    {r : ℝ} (hr : 0 < r) :
    r • roundedCarveFirstAttachment θ w ∈ roundedCarveFirstSector := by
  have h := roundedCarveFirstAttachment_mem_sector hθ hw
  change ‖(roundedCarveFirstAttachment θ w).2‖ < ‖(roundedCarveFirstAttachment θ w).1‖ at h
  change ‖r • (roundedCarveFirstAttachment θ w).2‖ <
    ‖r • (roundedCarveFirstAttachment θ w).1‖
  simpa only [norm_smul, Real.norm_of_nonneg hr.le] using mul_lt_mul_of_pos_left h hr

/-- The second sector contains the radial thickening of the entire enlarged spectator. -/
theorem roundedCarveSecondAttachment_radial_mem_sector {θ w : ℂ} (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4)
    {r : ℝ} (hr : 0 < r) :
    r • roundedCarveSecondAttachment θ w ∈ roundedCarveSecondSector := by
  have h := roundedCarveSecondAttachment_mem_sector hθ hw
  change ‖(roundedCarveSecondAttachment θ w).1‖ < ‖(roundedCarveSecondAttachment θ w).2‖ at h
  change ‖r • (roundedCarveSecondAttachment θ w).1‖ <
    ‖r • (roundedCarveSecondAttachment θ w).2‖
  simpa only [norm_smul, Real.norm_of_nonneg hr.le] using mul_lt_mul_of_pos_left h hr

theorem eq_self_off_roundedCarveFirstSector {X : Type*}
    {q : X → ℂ × ℂ} {F : X → X} {x : X} (hx : q x ∈ roundedCarveSecondSector)
    (hF : ∀ y, q y ∉ roundedCarveFirstSector → F y = y) : F x = x :=
  hF x fun hx₁ => Set.disjoint_left.mp roundedCarveSectors_disjoint hx₁ hx

/-- Any extension supported in the first sector agrees with the identity on a
neighborhood of each point whose continuous collar coordinate lies in the second sector. -/
theorem eventuallyEq_off_roundedCarveFirstSector {X : Type*} [TopologicalSpace X]
    {q : X → ℂ × ℂ} {F : X → X} {x : X} (hq : ContinuousAt q x)
    (hx : q x ∈ roundedCarveSecondSector)
    (hF : ∀ y, q y ∉ roundedCarveFirstSector → F y = y) : F =ᶠ[𝓝 x] id := by
  have hs := hq.eventually (isOpen_roundedCarveSecondSector.mem_nhds hx)
  exact hs.mono fun _ hy => eq_self_off_roundedCarveFirstSector hy hF

/-- Pointwise and neighborhood identity on the entire enlarged second attaching
chart, including any positive radial collar level. -/
theorem roundedCarveSpectator_fixed {X : Type*} [TopologicalSpace X]
    {q : X → ℂ × ℂ} {F : X → X} {x : X} {θ w : ℂ} {r : ℝ}
    (hq : ContinuousAt q x) (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4) (hr : 0 < r)
    (hx : q x = r • roundedCarveSecondAttachment θ w)
    (hF : ∀ y, q y ∉ roundedCarveFirstSector → F y = y) :
    F x = x ∧ F =ᶠ[𝓝 x] id := by
  have hm : q x ∈ roundedCarveSecondSector :=
    hx ▸ roundedCarveSecondAttachment_radial_mem_sector hθ hw hr
  exact ⟨eq_self_off_roundedCarveFirstSector hm hF,
    eventuallyEq_off_roundedCarveFirstSector hq hm hF⟩

private theorem roundedCarve_exp_shell_lt_two : Real.exp (5 / 8) < 2 := by
  refine (Real.exp_lt_two_add_div_two_sub (by norm_num) (by norm_num)).trans ?_
  norm_num

/-- The radial support of the height is contained strictly inside `‖u‖ < 2`. -/
theorem roundedCarve_exp_delta_lt_two : Real.exp (1 / 32) < 2 :=
  (Real.exp_le_exp_of_le (by norm_num : (1 / 32 : ℝ) ≤ 5 / 8)).trans_lt
    roundedCarve_exp_shell_lt_two

/-- The shear maps the entire designated shell into the enlarged normal disk. -/
theorem roundedCarve_shear_norm_lt_four (u : ℂ) (t : ℝ)
    (hu : ‖u‖ < 2) (ht : t < 5 / 8) : ‖Real.exp t • u‖ < 4 := by
  have he := (Real.exp_le_exp_of_le ht.le).trans_lt roundedCarve_exp_shell_lt_two
  rw [norm_smul, Real.norm_of_nonneg (Real.exp_nonneg t)]
  calc
    Real.exp t * ‖u‖ < Real.exp t * 2 := mul_lt_mul_of_pos_left hu (Real.exp_pos t)
    _ < 4 := by linarith

end
end SmoothPoincare.MasterTwo
