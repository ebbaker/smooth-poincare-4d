import SmoothPoincare.QAF.RoundShellStokes
import SmoothPoincare.MasterTwo.PoleData
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-! # Subtraction of the value of a Cartesian test one-form

For Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
QAF-F14-E07, checkout `ef772fc2f015`. Effective serving settings unavailable.
The source is the point derivative argument of master R04 (SHA-256 prefix
`0f371b2609f1`). All norms are on the fixed real Euclidean pole chart.
-/

open Asymptotics ContinuousAlternatingMap DifferentialForm DifferentialGeometry
  Filter MeasureTheory Metric Set SmoothPoincare.MasterTwo
open scoped ContDiff Topology

noncomputable section

namespace SmoothPoincare.QAF

local notation "V" => PoleModel
local notation "Alt" k => V [⋀^Fin k]→L[ℝ] ℝ

/-- A scalar gauge has the usual Fréchet derivative as its one-form coefficient. -/
theorem cartesianGaugeDifferential_eq_fderiv (f : V → ℝ) (x : V) :
    cartesianGaugeDifferential f x =
      ofSubsingleton ℝ V ℝ (0 : Fin 1) (fderiv ℝ f x) :=
  extDeriv_constOfIsEmpty f x

/-- Prescribe the differential of a scalar at zero and confine its support to
an arbitrarily small prescribed ball. -/
theorem exists_cartesianGaugeDifferential_eq_at_origin (a : Alt 1) {R : ℝ} (hR : 0 < R) :
    ∃ f : V → ℝ, ContDiff ℝ ∞ f ∧ HasCompactSupport f ∧
      tsupport f ⊆ ball 0 R ∧ cartesianGaugeDifferential f 0 = a := by
  let equiv := ofSubsingletonLIE (𝕜 := ℝ) (E := V) (F := ℝ) (0 : Fin 1)
  let L := equiv.symm a
  let cutoff : ContDiffBump (0 : V) :=
    ⟨R / 4, R / 2, by positivity, by linarith⟩
  let f : V → ℝ := fun y => cutoff y * L y
  have hsupp : tsupport f ⊆ closedBall (0 : V) (R / 2) := by
    exact tsupport_mul_subset_left.trans (cutoff.tsupport_eq ▸ subset_rfl)
  have hnear : f =ᶠ[𝓝 (0 : V)] (L : V → ℝ) := by
    filter_upwards [ball_mem_nhds (0 : V) (show 0 < R / 4 by positivity)] with y hy
    change cutoff y * L y = L y
    rw [cutoff.one_of_mem_closedBall (ball_subset_closedBall hy), one_mul]
  refine ⟨f, cutoff.contDiff.mul L.contDiff, ?_, ?_, ?_⟩
  · exact (isCompact_closedBall (0 : V) (R / 2)).of_isClosed_subset
      (isClosed_tsupport f) hsupp
  · exact hsupp.trans (closedBall_subset_ball (by linarith))
  · rw [cartesianGaugeDifferential_eq_fderiv, hnear.fderiv_eq, L.fderiv]
    exact equiv.apply_symm_apply a

private theorem contDiff_cartesianGaugeDifferential {f : V → ℝ}
    (hf : ContDiff ℝ ∞ f) : ContDiff ℝ ∞ (cartesianGaugeDifferential f) := by
  let C := constOfIsEmptyLIE ℝ V ℝ (Fin 0)
  have hC : ContDiff ℝ ∞ (fun x => C (f x)) := C.toContinuousLinearEquiv.contDiff.comp hf
  exact contDiffOn_univ.mp (DifferentialForm.contDiffOn_extDeriv_infty _ hC.contDiffOn isOpen_univ)

private theorem hasCompactSupport_cartesianGaugeDifferential {f : V → ℝ}
    (hf : HasCompactSupport f) : HasCompactSupport (cartesianGaugeDifferential f) := by
  apply hf.of_isClosed_subset (isClosed_tsupport _)
  have h : cartesianGaugeDifferential f =
      fun x => (ofSubsingletonLIE (𝕜 := ℝ) (E := V) (F := ℝ) (0 : Fin 1)) (fderiv ℝ f x) :=
    funext (cartesianGaugeDifferential_eq_fderiv f)
  rw [h]
  exact (tsupport_comp_subset (g := ofSubsingletonLIE (𝕜 := ℝ) (E := V) (F := ℝ)
    (0 : Fin 1)) (map_zero _) _).trans (tsupport_fderiv_subset ℝ)

/-- Subtract the differential of one compactly supported scalar on the given
chart. The corrected test is compactly supported, preserves the exterior
derivative, and vanishes at least linearly at the puncture. -/
theorem exists_tamePointTest_subtract_exact (α : V → Alt 1)
    (hα : ContDiff ℝ ∞ α) (hαc : HasCompactSupport α) {R : ℝ} (hR : 0 < R) :
    ∃ f : V → ℝ, ContDiff ℝ ∞ f ∧ HasCompactSupport f ∧ tsupport f ⊆ ball 0 R ∧
      cartesianGaugeDifferential f 0 = α 0 ∧
      let β := α - cartesianGaugeDifferential f
      ContDiff ℝ ∞ β ∧ HasCompactSupport β ∧ β 0 = 0 ∧ extDeriv β = extDeriv α ∧
        ∃ C r : ℝ, 0 ≤ C ∧ 0 < r ∧ ∀ x : V, ‖x‖ < r → ‖β x‖ ≤ C * ‖x‖ := by
  obtain ⟨f, hf, hfc, hfs, hmatch⟩ :=
    exists_cartesianGaugeDifferential_eq_at_origin (α 0) hR
  let β := α - cartesianGaugeDifferential f
  have hd := contDiff_cartesianGaugeDifferential hf
  have hβ : ContDiff ℝ ∞ β := hα.sub hd
  have hβ₀ : β 0 = 0 := by simp [β, hmatch]
  have hβd : extDeriv β = extDeriv α := by
    funext x
    let C := constOfIsEmptyLIE ℝ V ℝ (Fin 0)
    have hC : ContDiff ℝ ∞ (fun y => C (f y)) := C.toContinuousLinearEquiv.contDiff.comp hf
    have hdd : extDeriv (cartesianGaugeDifferential f) x = 0 :=
      extDeriv_extDeriv_apply hC.contDiffAt (by simp)
    have hneg : ContDiff ℝ ∞ ((-1 : ℝ) • cartesianGaugeDifferential f) := by
      exact hd.const_smul (-1 : ℝ)
    change extDeriv (α - cartesianGaugeDifferential f) x = extDeriv α x
    rw [sub_eq_add_neg, ← neg_one_smul ℝ (cartesianGaugeDifferential f),
      extDeriv_add (hα.differentiable (by simp) x) (hneg.differentiable (by simp) x),
      extDeriv_smul, hdd, smul_zero, add_zero]
  refine ⟨f, hf, hfc, hfs, hmatch, hβ, hαc.sub (hasCompactSupport_cartesianGaugeDifferential hfc),
    hβ₀, hβd, ?_⟩
  obtain ⟨C, hC⟩ := isBigO_iff.mp ((hβ.differentiable (by simp) 0).isBigO_sub)
  obtain ⟨r, hr, hbound⟩ := Metric.mem_nhds_iff.mp hC
  refine ⟨max C 0, r, le_max_right _ _, hr, fun x hx => ?_⟩
  have h := hbound (mem_ball_zero_iff.mpr hx)
  simpa only [hβ₀, sub_zero] using
    (le_trans h (mul_le_mul_of_nonneg_right (le_max_left C 0) (norm_nonneg _)))

/-- Inner cutoffs in the same chart, with a uniform inverse-radius bound for
the gauge differential and its support in the closed transition annulus. -/
theorem exists_tamePointTest_innerCutoff :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ ε : ℝ, 0 < ε →
      ∃ χ : V → ℝ, ContDiff ℝ ∞ χ ∧ (∀ x, χ x ∈ Icc 0 1) ∧
        (∀ x, ‖x‖ ≤ ε → χ x = 0) ∧ (∀ x, 2 * ε ≤ ‖x‖ → χ x = 1) ∧
        (∀ x, ‖cartesianGaugeDifferential χ x‖ ≤ K / ε) ∧
        (∀ x, ¬(ε ≤ ‖x‖ ∧ ‖x‖ ≤ 2 * ε) → cartesianGaugeDifferential χ x = 0) := by
  let bump : ContDiffBump (0 : V) := ⟨1, 2, by norm_num, by norm_num⟩
  have hbump : ContDiff ℝ ∞ (bump : V → ℝ) := bump.contDiff
  obtain ⟨C, hC⟩ := (bump.hasCompactSupport.fderiv (𝕜 := ℝ)).exists_bound_of_continuous
    ((hbump.of_le (show (1 : ℕ∞ω) ≤ ∞ by simp)).continuous_fderiv one_ne_zero)
  refine ⟨max C 0, le_max_right _ _, fun ε hε => ?_⟩
  let L : V →L[ℝ] V := ε⁻¹ • ContinuousLinearMap.id ℝ V
  let χ : V → ℝ := fun x => 1 - bump (L x)
  have hL (x : V) : ‖L x‖ = ‖x‖ / ε := by
    simp [L, norm_smul, abs_of_pos hε, div_eq_inv_mul]
  have hinner (x : V) (hx : ‖x‖ ≤ ε) : χ x = 0 := by
    have h : L x ∈ closedBall (0 : V) bump.rIn := by
      rw [mem_closedBall, dist_zero_right, hL, div_le_iff₀ hε]
      simpa [bump] using hx
    simp [χ, bump.one_of_mem_closedBall h]
  have houter (x : V) (hx : 2 * ε ≤ ‖x‖) : χ x = 1 := by
    have h : bump.rOut ≤ dist (L x) 0 := by
      rw [dist_zero_right, hL, le_div_iff₀ hε]
      exact hx
    simp [χ, bump.zero_of_le_dist h]
  refine ⟨χ, contDiff_const.sub (hbump.comp L.contDiff), fun x => ?_, hinner, houter, ?_, ?_⟩
  · exact ⟨sub_nonneg.mpr bump.le_one, sub_le_self 1 bump.nonneg⟩
  · intro x
    rw [cartesianGaugeDifferential_eq_fderiv]
    let e := ofSubsingletonLIE (𝕜 := ℝ) (E := V) (F := ℝ) (0 : Fin 1)
    change ‖e (fderiv ℝ χ x)‖ ≤ max C 0 / ε
    rw [e.norm_map, show fderiv ℝ χ x = -fderiv ℝ (bump ∘ L) x from fderiv_const_sub 1,
      norm_neg, fderiv_comp x (hbump.differentiable (by simp) (L x)) L.differentiableAt, L.fderiv]
    have hLn : ‖L‖ ≤ ε⁻¹ := by
      rw [show ‖L‖ = ‖ε⁻¹‖ * ‖ContinuousLinearMap.id ℝ V‖ from norm_smul _ _,
        Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hε)]
      exact mul_le_of_le_one_right (inv_nonneg.mpr hε.le) ContinuousLinearMap.norm_id_le
    exact (ContinuousLinearMap.opNorm_comp_le _ _).trans (by
      rw [div_eq_mul_inv]
      exact mul_le_mul ((hC _).trans (le_max_left C 0)) hLn (norm_nonneg _) (le_max_right _ _))
  · intro x hx
    have hconst : ∃ c : ℝ, χ =ᶠ[𝓝 x] fun _ => c := by
      by_cases hlo : ‖x‖ < ε
      · refine ⟨0, ?_⟩
        filter_upwards [(isOpen_lt continuous_norm continuous_const).mem_nhds hlo] with y hy
        exact hinner y (le_of_lt hy)
      · have hhi : 2 * ε < ‖x‖ := lt_of_not_ge fun h => hx ⟨le_of_not_gt hlo, h⟩
        refine ⟨1, ?_⟩
        filter_upwards [(isOpen_lt continuous_const continuous_norm).mem_nhds hhi] with y hy
        exact houter y (le_of_lt hy)
    obtain ⟨c, hc⟩ := hconst
    rw [cartesianGaugeDifferential_eq_fderiv, hc.fderiv_eq, fderiv_const_apply]
    exact _root_.map_zero (ofSubsingletonLIE (𝕜 := ℝ) (E := V) (F := ℝ) (0 : Fin 1))

/-- The linear vanishing of the corrected test compensates for an inverse
radius bound on the differential of the inner cutoff. -/
theorem tamePointTest_annular_norm_product_le
    (β : V → Alt 1) (χ : V → ℝ) (x : V) {ε C K : ℝ}
    (hε : 0 < ε) (hC : 0 ≤ C) (hK : 0 ≤ K) (hx : ‖x‖ ≤ 2 * ε)
    (hβ : ‖β x‖ ≤ C * ‖x‖)
    (hχ : ‖cartesianGaugeDifferential χ x‖ ≤ K / ε) :
    ‖cartesianGaugeDifferential χ x‖ * ‖β x‖ ≤ 2 * K * C := by
  calc
    _ ≤ (K / ε) * (C * ‖x‖) :=
      mul_le_mul hχ hβ (norm_nonneg _) (div_nonneg hK hε.le)
    _ ≤ (K / ε) * (C * (2 * ε)) :=
      mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hx hC) (div_nonneg hK hε.le)
    _ = 2 * K * C := by field_simp

/-- For an annular error dominated by one integrable scalar coefficient, its
integral tends to zero as the support shrinks to the centre. -/
theorem tendsto_integral_tamePointTest_annularError {μ : Measure V}
    {a : V → ℝ} (ha : Integrable a μ) {K : ℝ} (hK : 0 ≤ K)
    (error : ℝ → V → ℝ)
    (hmeas : ∀ᶠ ε in 𝓝[>] (0 : ℝ), AEStronglyMeasurable (error ε) μ)
    (hsupport : ∀ ε > 0, ∀ x : V, ¬(ε ≤ ‖x‖ ∧ ‖x‖ ≤ 2 * ε) → error ε x = 0)
    (hbound : ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ x : V,
      ε ≤ ‖x‖ → ‖x‖ ≤ 2 * ε → ‖error ε x‖ ≤ K * ‖a x‖) :
    Tendsto (fun ε => ∫ x, error ε x ∂μ) (𝓝[>] (0 : ℝ)) (𝓝 0) := by
  have hεpos : ∀ᶠ ε in 𝓝[>] (0 : ℝ), 0 < ε := self_mem_nhdsWithin
  suffices hlim :
      Tendsto (fun ε => ∫ x, error ε x ∂μ) (𝓝[>] (0 : ℝ))
        (𝓝 (∫ _ : V, (0 : ℝ) ∂μ)) by simpa using hlim
  refine tendsto_integral_filter_of_dominated_convergence (fun x => K * ‖a x‖)
    hmeas ?_ (ha.norm.const_mul K) ?_
  · filter_upwards [hεpos, hbound] with ε hε hb
    filter_upwards with x
    by_cases hx : ε ≤ ‖x‖ ∧ ‖x‖ ≤ 2 * ε
    · exact hb x hx.1 hx.2
    · rw [hsupport ε hε x hx, norm_zero]
      positivity
  · filter_upwards with x
    have heq : (fun ε => error ε x) =ᶠ[𝓝[>] (0 : ℝ)] fun _ => (0 : ℝ) := by
      by_cases hx : x = 0
      · filter_upwards [hεpos] with ε hε
        exact hsupport ε hε x fun h => (not_le_of_gt hε) (by simpa [hx] using h.1)
      · have hsmall : ∀ᶠ ε in 𝓝[>] (0 : ℝ), ε < ‖x‖ / 2 :=
          nhdsWithin_le_nhds (Iio_mem_nhds (half_pos (norm_pos_iff.mpr hx)))
        filter_upwards [hεpos, hsmall] with ε hε hs
        exact hsupport ε hε x fun h => by linarith [h.2]
    exact tendsto_const_nhds.congr' heq.symm

end SmoothPoincare.QAF
