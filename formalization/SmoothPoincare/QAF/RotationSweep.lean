import SmoothPoincare.QAF.SpinRotation
import DifferentialGeometry.Tensor.Exterior.ModelDifferentialForm

/-! # The cylinder swept out by a pair of quaternionic rotations
Prepared for Edward B. Baker III on 1 December 2026, with OpenAI Codex.
Smoothness in the generators is established before restricting their law
to the compact set of bounded imaginary pairs.
-/

noncomputable section
open scoped ContDiff Quaternion
open MeasureTheory NormedSpace Set ContinuousAlternatingMap
namespace SmoothPoincare.QAF.RoundRotation

set_option backward.isDefEq.respectTransparency false

abbrev Cylinder := ℍ × ℝ
abbrev Parameters := ℍ × ℍ
abbrev Alt (V : Type*) [NormedAddCommGroup V] [NormedSpace ℝ V] (k : ℕ) :=
  V [⋀^Fin k]→L[ℝ] ℝ

def sweep (g : Parameters) (z : Cylinder) : ℍ := path g.1 g.2 z.2 z.1

def sweepAll (w : Cylinder × Parameters) : ℍ := sweep w.2 w.1

theorem sweepAll_smooth : ContDiff ℝ ∞ sweepAll := by
  have he : ContDiff ℝ ∞ (exp : ℍ → ℍ) := contDiff_iff_contDiffAt.mpr fun x => (exp_analytic (𝕂 := ℝ) x).contDiffAt
  exact ((he.comp ((contDiff_snd.comp contDiff_fst).smul
    (contDiff_fst.comp contDiff_snd))).mul (contDiff_fst.comp contDiff_fst)).mul
    (he.comp ((contDiff_snd.comp contDiff_fst).smul (contDiff_snd.comp contDiff_snd)))

theorem sweep_smooth (g : Parameters) : ContDiff ℝ ∞ (sweep g) :=
by
  change ContDiff ℝ ∞ (sweepAll ∘ fun z : Cylinder => (z, g))
  apply ContDiff.comp sweepAll_smooth
  exact contDiff_id.prodMk contDiff_const

theorem sweep_ne_zero (g : Parameters) (z : Cylinder) (hx : z.1 ≠ 0) : sweep g z ≠ 0 := by
  have he (a : ℍ) : exp a ≠ 0 := by
    apply norm_ne_zero_iff.mp
    rw [Quaternion.norm_exp, norm_ne_zero_iff, ← Real.exp_eq_exp_ℝ]
    exact Real.exp_ne_zero _
  exact mul_ne_zero (mul_ne_zero (he _) hx) (he _)

/-- The actual derivative in the cylinder variables, before the generator integral. -/
def sweepD (w : Cylinder × Parameters) : Cylinder →L[ℝ] ℍ :=
  (fderiv ℝ sweepAll w).comp (ContinuousLinearMap.inl ℝ Cylinder Parameters)

theorem sweepD_eq (g : Parameters) (z : Cylinder) : sweepD (z,g) = fderiv ℝ (sweep g) z := by
  exact ((sweepAll_smooth.differentiable (by simp) (z,g)).hasFDerivAt.comp z
    (hasFDerivAt_prodMk_left (𝕜 := ℝ) z g)).fderiv.symm

def sweepForm (B : ℍ → Alt ℍ 2) (w : Cylinder × Parameters) : Alt Cylinder 2 :=
  (B (sweepAll w)).compContinuousLinearMap (sweepD w)

abbrev offZero : Set ℍ := {0}ᶜ
abbrev cylinderDomain : Set Cylinder := offZero ×ˢ univ

theorem sweepForm_smooth {B : ℍ → Alt ℍ 2} (hB : ContDiffOn ℝ ∞ B offZero) :
    ContDiffOn ℝ ∞ (sweepForm B) (cylinderDomain ×ˢ univ) := by
  have hd : ContDiff ℝ ∞ sweepD :=
    (sweepAll_smooth.fderiv_right (by simp)).clm_comp contDiff_const
  have hc := (ContinuousAlternatingMap.compContinuousLinearMapCLM_contDiff_of_space_real
    (F₁ := Cylinder) (F₁' := ℍ) (F₂ := ℝ) (ι := Fin 2)).of_le
      (show (∞ : ℕ∞ω) ≤ ⊤ from le_top)
  exact (hc.comp hd).contDiffOn.clm_apply
    (hB.comp sweepAll_smooth.contDiffOn (fun w hw => sweep_ne_zero w.2 w.1 hw.1.1))

theorem sweepForm_closed {B : ℍ → Alt ℍ 2} (hB : ContDiffOn ℝ ∞ B offZero)
    (hclosed : ∀ x ∈ offZero, extDeriv B x = 0) (g : Parameters)
    (z : Cylinder) (hz : z ∈ cylinderDomain) :
    extDeriv (fun w => sweepForm B (w,g)) z = 0 := by
  have heq : (fun w => sweepForm B (w,g)) =
      fun w => (B (sweep g w)).compContinuousLinearMap (fderiv ℝ (sweep g) w) := by
    funext w
    simp [sweepForm, sweepAll, sweepD_eq]
  have hn := sweep_ne_zero g z hz.1
  rw [heq, extDeriv_pullback ((hB.contDiffAt (isClosed_singleton.isOpen_compl.mem_nhds hn)).differentiableAt
    (by simp)) (sweep_smooth g).contDiffAt (by simp), hclosed _ hn]
  rfl

theorem sweepD_space (g : Parameters) (x : ℍ) (t : ℝ) (v : ℍ) :
    sweepD ((x,t),g) (v,0) = path g.1 g.2 t v := by
  let A : ℍ →L[ℝ] ℍ := ((ContinuousLinearMap.mul ℝ ℍ).flip (exp (t • g.2))).comp
    (ContinuousLinearMap.mul ℝ ℍ (exp (t • g.1)))
  have hc := ((sweep_smooth g).differentiable (by simp) (x,t)).hasFDerivAt.comp x
    (hasFDerivAt_prodMk_left (𝕜 := ℝ) x t)
  have he : (fderiv ℝ (sweep g) (x,t)).comp (ContinuousLinearMap.inl ℝ ℍ ℝ) = A :=
    hc.unique A.hasFDerivAt
  exact (sweepD_eq g (x,t) ▸ DFunLike.congr_fun he v)

theorem sweepD_time (g : Parameters) (x : ℍ) (t : ℝ) :
    sweepD ((x,t),g) (0,1) = deriv (fun u => path g.1 g.2 u x) t := by
  have hc := ((sweep_smooth g).differentiable (by simp) (x,t)).hasFDerivAt.comp t
    (hasFDerivAt_prodMk_right (𝕜 := ℝ) x t)
  rw [sweepD_eq]
  exact hc.hasDerivAt.deriv.symm

theorem sweepForm_mixed_bound {B : ℍ → Alt ℍ 2} {C : ℝ} (hC : 0 ≤ C)
    (hB : ∀ y : ℍ, ‖y‖ = 1 → ∀ u v : ℍ, |B y ![u,v]| ≤ C * ‖u‖ * ‖v‖)
    (g : generators) {x : ℍ} (hx : ‖x‖ = 1) (t : ℝ) (v : ℍ) :
    |sweepForm B ((x,t),g.val) ![(0,1),(v,0)]| ≤ Real.pi * C * ‖v‖ := by
  let z := (x,t)
  have ht := path_speed g.property.1 g.property.2.1 t x
  rw [hx, mul_one] at ht
  have htime : ‖sweepD (z,g.val) (0,1)‖ ≤ Real.pi := by
    rw [sweepD_time]
    exact ht.trans g.property.2.2
  have hspace : ‖sweepD (z,g.val) (v,0)‖ = ‖v‖ := by
    rw [sweepD_space, path_norm g.property.1 g.property.2.1]
  have h := hB (sweep g.val z) ((path_norm g.property.1 g.property.2.1 t x).trans hx)
    (sweepD (z,g.val) (0,1)) (sweepD (z,g.val) (v,0))
  have hvec : (sweepD (z,g.val) ∘ ![(0,1),(v,0)]) =
      ![sweepD (z,g.val) (0,1), sweepD (z,g.val) (v,0)] := by funext i; fin_cases i <;> rfl
  change |B (sweep g.val z) (sweepD (z,g.val) ∘ ![(0,1),(v,0)])| ≤ _
  rw [hvec]
  rw [hspace] at h
  exact h.trans (mul_le_mul_of_nonneg_right ((mul_le_mul_of_nonneg_left htime hC).trans_eq
    (mul_comm _ _)) (norm_nonneg v))

end SmoothPoincare.QAF.RoundRotation
