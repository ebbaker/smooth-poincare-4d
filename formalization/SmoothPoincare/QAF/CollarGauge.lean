import SmoothPoincare.QAF.DyadicGauge
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct

/-! # A real gauge on the two-sided Cartesian collar

Prepared for Edward B. Baker III on 1 December 2026 with OpenAI Codex assistance.
QAF-F10-E03c, input `e44375e3`. This is the final gauge step of `lem:ball-match`,
starting with a transported cap whose full curvature agrees with the exterior.
-/

noncomputable section

open Bundle ContinuousAlternatingMap DifferentialGeometry Filter Manifold Metric Set
  SmoothPoincare.MasterTwo TopologicalSpace
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.QAF

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
set_option backward.isDefEq.respectTransparency false

/-- The open Cartesian band about the physical sphere of radius `s`. -/
def collarOpen (s a : ℝ) : Opens PoleModel :=
  ⟨{x | s - a < ‖x‖ ∧ ‖x‖ < s + a}, (isOpen_lt continuous_const continuous_norm).inter
    (isOpen_lt continuous_norm continuous_const)⟩

theorem collarOpen_mono (s : ℝ) {a b : ℝ} (hab : a ≤ b) : collarOpen s a ≤ collarOpen s b :=
  fun _ hx => ⟨(sub_le_sub_left hab s).trans_lt hx.1, hx.2.trans_le (add_le_add_right hab s)⟩

private def collarRescale {s a : ℝ} (h : 0 < s + a) :
    collarOpen s a ≃ₜ {x : PoleModel // (s - a) / (s + a) < ‖x‖ ∧ ‖x‖ < 1} where
  toFun x := ⟨(s + a)⁻¹ • x.val, by
    rw [norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr h.le), ← div_eq_inv_mul]
    exact ⟨div_lt_div_of_pos_right x.property.1 h, (div_lt_one h).mpr x.property.2⟩⟩
  invFun x := ⟨(s + a) • x.val, by
    change s - a < ‖(s + a) • x.val‖ ∧ ‖(s + a) • x.val‖ < s + a
    rw [norm_smul, Real.norm_of_nonneg h.le, mul_comm]
    exact ⟨(div_lt_iff₀ h).mp x.property.1, by simpa using mul_lt_mul_of_pos_right x.property.2 h⟩⟩
  left_inv x := Subtype.ext (smul_inv_smul₀ h.ne' x.val)
  right_inv x := Subtype.ext (inv_smul_smul₀ h.ne' x.val)
  continuous_toFun := (continuous_subtype_val.const_smul (s + a)⁻¹).subtype_mk _
  continuous_invFun := (continuous_subtype_val.const_smul (s + a)).subtype_mk _

theorem collarOpen_simplyConnected {s a : ℝ} (ha : 0 < a) (has : a < s) :
    SimplyConnectedSpace (collarOpen s a) := by
  have h : 0 < s + a := by linarith
  let : SimplyConnectedSpace RoundLink :=
    DifferentialGeometry.Topology.simplyConnectedSpace_sphere_of_two_le (by decide : 2 ≤ 3)
  let := DifferentialGeometry.Topology.simplyConnectedSpace_annulus (E := PoleModel)
    (div_nonneg (sub_nonneg.mpr has.le) h.le) ((div_lt_one h).mpr (by linarith))
  exact (collarRescale h).toHomotopyEquiv.simplyConnectedSpace

/-- Equal full curvatures on the whole open band give one smooth real gauge. -/
theorem exists_twoSidedCollarGauge {s a : ℝ} (ha : 0 < a) (has : a < s)
    (A E : DifferentialForm 𝓘₄ (collarOpen s a) 1)
    (hF : A.exteriorDerivative = E.exteriorDerivative) :
    ∃ f : C^∞⟮𝓘₄, collarOpen s a; ℝ⟯,
      E = A + (DifferentialForm.ofFunctionMap f).exteriorDerivative := by
  let := collarOpen_simplyConnected ha has
  have hd : (E - A).exteriorDerivative = 0 := by
    change DifferentialForm.exteriorDerivativeLinearMap 1 (E - A) = 0
    rw [map_sub]
    change E.exteriorDerivative - A.exteriorDerivative = 0
    rw [hF, sub_self]
  obtain ⟨f, hf⟩ := exists_function_primitive_of_simplyConnected (E - A) hd
  exact ⟨f, by rw [hf]; abel⟩

private def gaugeBump {s a : ℝ} (ha : 0 < a) : ContDiffBump s where
  rIn := a / 2
  rOut := 3 * a / 4
  rIn_pos := by linarith
  rIn_lt_rOut := by linarith

private def gaugeExtension {s a : ℝ} (ha : 0 < a) (f : C^∞⟮𝓘₄, collarOpen s a; ℝ⟯)
    (x : PoleModel) : ℝ :=
  open Classical in
  if hx : x ∈ collarOpen s a then gaugeBump (s := s) ha ‖x‖ * f ⟨x, hx⟩ else 0

private theorem gaugeExtension_eq_zero {s a : ℝ} (ha : 0 < a)
    (f : C^∞⟮𝓘₄, collarOpen s a; ℝ⟯) {x : PoleModel} (hx : 3 * a / 4 ≤ dist ‖x‖ s) :
    gaugeExtension ha f x = 0 := by
  classical
  unfold gaugeExtension
  split
  · rw [(gaugeBump ha).zero_of_le_dist hx, zero_mul]
  · rfl

private theorem gaugeExtension_smooth {s a : ℝ} (ha : 0 < a) (has : a < s)
    (f : C^∞⟮𝓘₄, collarOpen s a; ℝ⟯) :
    ContMDiff 𝓘₄ 𝓘(ℝ, ℝ) ∞ (gaugeExtension ha f) := by
  intro x
  by_cases hx : x ∈ collarOpen s a
  · let y : collarOpen s a := ⟨x, hx⟩
    apply (contMDiffAt_subtype_iff (x := y)).mp
    have heq : (fun z : collarOpen s a => gaugeExtension ha f z.val) =
        fun z : collarOpen s a => gaugeBump (s := s) ha ‖z.val‖ * f z := by
      funext z
      simp [gaugeExtension, z.property]
    rw [heq]
    have hx₀ : x ≠ 0 := norm_pos_iff.mp ((sub_pos.mpr has).trans hx.1)
    have hcut : ContDiffAt ℝ ∞ (fun z : PoleModel => gaugeBump (s := s) ha ‖z‖) x :=
      (gaugeBump ha).contDiffAt.comp x (contDiffAt_norm ℝ hx₀)
    exact (contMDiffAt_subtype_iff.mpr hcut.contMDiffAt).mul (f.contMDiff y)
  · have hfar : 3 * a / 4 < dist ‖x‖ s := by
      rw [Real.dist_eq, lt_abs]
      change ¬ (s - a < ‖x‖ ∧ ‖x‖ < s + a) at hx
      push Not at hx
      rcases le_or_gt ‖x‖ (s - a) with hlo | hlo
      · right
        linarith
      · left
        linarith [hx hlo]
    apply (contMDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq
    filter_upwards [(isOpen_lt continuous_const (continuous_norm.dist continuous_const)).mem_nhds
      hfar] with z hz
    exact gaugeExtension_eq_zero ha f hz.le

private theorem oneForm_function_apply {U : Opens PoleModel} (f : C^∞⟮𝓘₄, U; ℝ⟯)
    (x : U) (v : Fin 1 → PoleModel) :
    (DifferentialForm.ofFunctionMap f).exteriorDerivative x v =
      mfderiv 𝓘₄ 𝓘(ℝ, ℝ) f x (v 0) := by
  have hv : v = fun _ => v 0 := funext fun i => congrArg v (Fin.eq_zero i)
  conv_lhs => rw [hv]
  exact DifferentialForm.exteriorDerivative_ofFunction_apply f f.contMDiff x (v 0)

/-- Localize the gauge, keeping the transported cap's full curvature and center
germ. The corrected cap equals the very same exterior on the open half-width
band. The transported cap may be supplied on any open neighborhood containing
the original band, including a neighborhood of the closed ball. -/
theorem exists_twoSidedCollarGaugeReplacement {s a : ℝ} (ha : 0 < a) (has : a < s)
    {U V : Opens PoleModel} (hcap : collarOpen s a ≤ U) (hext : collarOpen s a ≤ V)
    (A : DifferentialForm 𝓘₄ U 1) (E : DifferentialForm 𝓘₄ V 1)
    (hF : ∀ x : collarOpen s a, A.exteriorDerivative (Opens.inclusion hcap x) =
      E.exteriorDerivative (Opens.inclusion hext x)) :
    ∃ A' : DifferentialForm 𝓘₄ U 1,
      A'.exteriorDerivative = A.exteriorDerivative ∧
      (∀ x : U, ‖x.val‖ < s - a → A' x = A x) ∧
      (∀ x : collarOpen s a, x.val ∈ collarOpen s (a / 2) →
        A' (Opens.inclusion hcap x) = E (Opens.inclusion hext x)) := by
  have hmatch : (restrictSmoothFormOfLE hcap A).exteriorDerivative =
      (restrictSmoothFormOfLE hext E).exteriorDerivative := by
    rw [curvature_restrict, curvature_restrict]
    exact ContMDiffSection.ext (fun x => by simpa only [restrictSmoothFormOfLE_apply] using hF x)
  obtain ⟨f, hf⟩ := exists_twoSidedCollarGauge ha has
    (restrictSmoothFormOfLE hcap A) (restrictSmoothFormOfLE hext E) hmatch
  let g := gaugeExtension ha f
  let G : C^∞⟮𝓘₄, U; ℝ⟯ := ⟨fun x => g x.val,
    (gaugeExtension_smooth ha has f).comp contMDiff_subtype_val⟩
  refine ⟨A + (DifferentialForm.ofFunctionMap G).exteriorDerivative, ?_, ?_, ?_⟩
  · rw [DifferentialForm.exteriorDerivative_add, DifferentialForm.exteriorDerivative_sq, add_zero]
  · intro x hx
    have hG : (G : U → ℝ) =ᶠ[𝓝 x] fun _ => 0 := by
      filter_upwards [(isOpen_lt continuous_subtype_val.norm continuous_const).mem_nhds hx] with y hy
      apply gaugeExtension_eq_zero ha f
      rw [Real.dist_eq, le_abs]
      exact Or.inr (by linarith)
    have hdG : (DifferentialForm.ofFunctionMap G).exteriorDerivative x = 0 := by
      ext v
      rw [oneForm_function_apply, hG.mfderiv_eq, mfderiv_const]
      rfl
    change A x + (DifferentialForm.ofFunctionMap G).exteriorDerivative x = A x
    rw [hdG, add_zero]
  · intro x hx
    have hg : (fun y : collarOpen s a => g y.val) =ᶠ[𝓝 x] (f : collarOpen s a → ℝ) := by
      filter_upwards [((collarOpen s (a / 2)).isOpen.preimage continuous_subtype_val).mem_nhds hx]
        with y hy
      change y.val ∈ collarOpen s (a / 2) at hy
      have hone : gaugeBump (s := s) ha ‖y.val‖ = 1 := by
        apply (gaugeBump ha).one_of_mem_closedBall
        change dist ‖y.val‖ s ≤ a / 2
        rw [Real.dist_eq, abs_le]
        exact ⟨by linarith [hy.1], by linarith [hy.2]⟩
      simp [g, gaugeExtension, y.property, hone]
    have hdG : (DifferentialForm.ofFunctionMap G).exteriorDerivative (Opens.inclusion hcap x) =
        (DifferentialForm.ofFunctionMap f).exteriorDerivative x := by
      apply ContinuousAlternatingMap.ext
      intro v
      refine (oneForm_function_apply G _ v).trans (Eq.trans ?_ (oneForm_function_apply f x v).symm)
      change mfderiv 𝓘₄ 𝓘(ℝ, ℝ) (fun y : U => g y.val) (Opens.inclusion hcap x) (v 0) =
        mfderiv 𝓘₄ 𝓘(ℝ, ℝ) f x (v 0)
      rw [mfderiv_restrict_open, ← mfderiv_restrict_open g (collarOpen s a) x, hg.mfderiv_eq]
      rfl
    have hfx := DFunLike.congr_fun hf x
    change restrictSmoothFormOfLE hext E x = restrictSmoothFormOfLE hcap A x +
      (DifferentialForm.ofFunctionMap f).exteriorDerivative x at hfx
    simp only [restrictSmoothFormOfLE_apply] at hfx
    change A (Opens.inclusion hcap x) +
      (DifferentialForm.ofFunctionMap G).exteriorDerivative (Opens.inclusion hcap x) = _
    rw [hdG]
    exact hfx.symm

end SmoothPoincare.QAF
