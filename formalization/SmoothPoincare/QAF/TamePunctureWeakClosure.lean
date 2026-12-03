import SmoothPoincare.QAF.TameCutoffStokes
import SmoothPoincare.QAF.TamePointTest

/-! # Weak closure across the Cartesian puncture

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
QAF-F14-E07, checkout ef772fc2f015. Effective serving settings unavailable.
The source is the point derivative in master R04 (SHA-256 prefix 0f371b2609f1).
The wedge is evaluated in the positive Cartesian frame with no factor of one half.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry
  Filter MeasureTheory Metric Set SmoothPoincare.MasterTwo
open scoped BigOperators ContDiff Topology

namespace SmoothPoincare.QAF

local notation "V" => PoleModel
local notation "e" => weightedCartesianTangentBasis
local notation "Alt" k => V [⋀^Fin k]→L[ℝ] ℝ

private abbrev alternationOne : (V →L[ℝ] Alt 1) →L[ℝ] Alt 2 :=
  alternatizeUncurryFinCLM ℝ V ℝ (n := 1)

private def pointCutoffError (χ : V → ℝ) (β : V → Alt 1) (x : V) : Alt 2 :=
  alternationOne ((fderiv ℝ χ x).smulRight (β x))

private theorem extDeriv_pointCutoff (χ : V → ℝ) (β : V → Alt 1) (x : V)
    (hχ : DifferentiableAt ℝ χ x) (hβ : DifferentiableAt ℝ β x) :
    extDeriv (fun y => χ y • β y) x = χ x • extDeriv β x + pointCutoffError χ β x := by
  rw [extDeriv, fderiv_fun_smul hχ hβ, alternatizeUncurryFin_add,
    alternatizeUncurryFin_smul]
  rfl

private theorem fderiv_norm_eq_gauge_norm (χ : V → ℝ) (x : V) :
    ‖fderiv ℝ χ x‖ = ‖cartesianGaugeDifferential χ x‖ := by
  rw [cartesianGaugeDifferential_eq_fderiv]
  let L := ofSubsingletonLIE (𝕜 := ℝ) (E := V) (F := ℝ) (0 : Fin 1)
  exact (L.norm_map _).symm

private theorem pointCutoffError_norm_le (χ : V → ℝ) (β : V → Alt 1) (x : V) :
    ‖pointCutoffError χ β x‖ ≤ 2 *
      (‖cartesianGaugeDifferential χ x‖ * ‖β x‖) := by
  rw [← fderiv_norm_eq_gauge_norm]
  refine ContinuousAlternatingMap.opNorm_le_bound _ (by positivity) fun v => ?_
  unfold pointCutoffError alternationOne
  rw [alternatizeUncurryFinCLM_apply, alternatizeUncurryFin_apply]
  let L := (fderiv ℝ χ x).smulRight (β x)
  have hterm (i : Fin 2) :
      ‖(-1 : ℤ) ^ (i : ℕ) • L (v i) (i.removeNth v)‖ ≤ ‖L‖ * ∏ j, ‖v j‖ := by
    rw [norm_isUnit_zsmul _ (.pow _ isUnit_one.neg), i.prod_univ_succAbove, ← mul_assoc]
    exact (L (v i)).le_of_opNorm_le (L.le_opNorm (v i)) (i.removeNth v)
  calc
    _ ≤ ∑ i : Fin 2, ‖(-1 : ℤ) ^ (i : ℕ) • L (v i) (i.removeNth v)‖ :=
      norm_sum_le _ _
    _ ≤ ∑ _ : Fin 2, ‖L‖ * ∏ j, ‖v j‖ := Finset.sum_le_sum fun i _ => hterm i
    _ = _ := by
      simp [L, ContinuousLinearMap.norm_smulRight_apply]
      ring

private theorem pointCutoffError_eq_zero (χ : V → ℝ) (β : V → Alt 1) (x : V)
    (h : cartesianGaugeDifferential χ x = 0) : pointCutoffError χ β x = 0 := by
  apply norm_eq_zero.mp
  exact le_antisymm ((pointCutoffError_norm_le χ β x).trans_eq (by simp [h])) (norm_nonneg _)

private abbrev topPair (F D : Alt 2) : ℝ := (F ∧[ℝ] D) e

private theorem exists_topPair_norm_bound :
    ∃ b : ℝ, 0 ≤ b ∧ ∀ F D : Alt 2, ‖topPair F D‖ ≤ b * ‖F‖ * ‖D‖ := by
  let q : ℝ := Fintype.card (Equiv.Perm.ModSumCongr (Fin 2) (Fin 2))
  let m := ContinuousLinearMap.mul ℝ ℝ
  refine ⟨q * ‖m‖ * ∏ i, ‖e i‖, by positivity, fun F D => ?_⟩
  have h₁ : ‖F ∧[ℝ] D‖ ≤ q * (‖m‖ * ‖F‖ * ‖D‖) := norm_wedge_product_le F D m
  change ‖(F ∧[ℝ] D) e‖ ≤ _
  calc
    _ ≤ ‖F ∧[ℝ] D‖ * ∏ i, ‖e i‖ := (F ∧[ℝ] D).le_opNorm _
    _ ≤ (q * (‖m‖ * ‖F‖ * ‖D‖)) * ∏ i, ‖e i‖ :=
      mul_le_mul_of_nonneg_right h₁ (by positivity)
    _ = _ := by ring

private theorem exists_ball_tsupport_subset {α : V → Alt 1} {R : ℝ}
    (hR : 0 < R) (hc : HasCompactSupport α) (hs : tsupport α ⊆ ball 0 R) :
    ∃ ρ : ℝ, 0 < ρ ∧ ρ < R ∧ tsupport α ⊆ ball 0 ρ := by
  by_cases h : (tsupport α).Nonempty
  · obtain ⟨y, hy, hmax⟩ := hc.exists_isMaxOn h continuous_norm.continuousOn
    have hyR := mem_ball_zero_iff.mp (hs hy)
    refine ⟨(‖y‖ + R) / 2, by positivity, by linarith, fun x hx => ?_⟩
    have hxy : ‖x‖ ≤ ‖y‖ := hmax hx
    exact mem_ball_zero_iff.mpr (by linarith)
  · refine ⟨R / 2, by positivity, by linarith, ?_⟩
    rw [Set.not_nonempty_iff_eq_empty.mp h]
    exact empty_subset _

private theorem isOpen_roundShell (r R : ℝ) : IsOpen (roundShell r R) :=
  (isOpen_lt continuous_const continuous_norm).inter (isOpen_lt continuous_norm continuous_const)

/-- A Cartesian curvature with integrable norm is weakly closed on the
punctured-ball measure when tested against any compactly supported smooth
one-form on the full ball. All derivatives on the puncture use the given
primitive. -/
theorem integral_roundShell_curvature_wedge_test_eq_zero
    {A α : V → Alt 1} {R : ℝ} (hR : 0 < R)
    (hA : ContDiffOn ℝ ∞ A (roundShell 0 R))
    (hL1 : IntegrableOn (fun x => ‖extDeriv A x‖) (roundShell 0 R))
    (hα : ContDiff ℝ ∞ α) (hαc : HasCompactSupport α) (hαs : tsupport α ⊆ ball 0 R) :
    (∫ x in roundShell 0 R, ((extDeriv A x) ∧[ℝ] (extDeriv α x)) e) = 0 := by
  let S := roundShell 0 R
  let μ : Measure V := volume.restrict S
  let F := extDeriv A
  let dα := extDeriv α
  let P (x : V) := topPair (F x) (dα x)
  have hS : IsOpen S := isOpen_roundShell 0 R
  have hF : ContDiffOn ℝ ∞ F S := DifferentialForm.contDiffOn_extDeriv_infty A hA hS
  have hdα : ContDiff ℝ ∞ dα :=
    contDiffOn_univ.mp (DifferentialForm.contDiffOn_extDeriv_infty α hα.contDiffOn isOpen_univ)
  have hcontP : ContinuousOn P S := by
    change ContinuousOn (fun x => (F x ∧[ℝ] dα x) e) S
    have hf := hF.continuousOn
    have hd := hdα.continuous.continuousOn (s := S)
    simp only [← wedge_productL_apply]
    fun_prop
  obtain ⟨ρ, hρ, hρR, hαρ⟩ := exists_ball_tsupport_subset hR hαc hαs
  obtain ⟨f, hf, hfc, hfs, hmatch, hβ, hβc, hβ₀, hβd, C, r, hC, hr, hβnorm⟩ :=
    exists_tamePointTest_subtract_exact α hα hαc hρ
  let β := α - cartesianGaugeDifferential f
  have hβ_wall {x : V} (hx : ρ ≤ ‖x‖) : β =ᶠ[𝓝 x] (0 : V → Alt 1) := by
    have hn : x ∉ ball (0 : V) ρ := fun h => (not_lt_of_ge hx) (mem_ball_zero_iff.mp h)
    have ha0 := notMem_tsupport_iff_eventuallyEq.mp (fun ht => hn (hαρ ht))
    have hf0 := notMem_tsupport_iff_eventuallyEq.mp (fun ht => hn (hfs ht))
    have hd0 : cartesianGaugeDifferential f =ᶠ[𝓝 x] (0 : V → Alt 1) := by
      filter_upwards [isClosed_tsupport f |>.isOpen_compl.mem_nhds (fun ht => hn (hfs ht))]
        with y hy
      rw [Pi.zero_apply, cartesianGaugeDifferential_eq_fderiv, fderiv_of_notMem_tsupport ℝ hy]
      exact _root_.map_zero (ofSubsingletonLIE (𝕜 := ℝ) (E := V) (F := ℝ) (0 : Fin 1))
    simpa [β] using ha0.sub hd0
  obtain ⟨K, hK, hcut⟩ := exists_tamePointTest_innerCutoff
  choose χ hsmooth hvalues hinner houter hχnorm hχsupport using hcut
  let cutoff (ε : ℝ) : V → ℝ := if h : 0 < ε then χ ε h else 0
  have hcutoff {ε : ℝ} (h : 0 < ε) : cutoff ε = χ ε h := by simp [cutoff, h]
  let err (ε : ℝ) (x : V) := topPair (F x) (pointCutoffError (cutoff ε) β x)
  let bulk (ε : ℝ) (x : V) := cutoff ε x * P x
  obtain ⟨B, hB, hPair⟩ := exists_topPair_norm_bound
  obtain ⟨M, hM⟩ := (isCompact_closedBall (0 : V) R).exists_bound_of_continuousOn
    hdα.continuous.continuousOn
  have hP_bound {x : V} (hx : x ∈ S) : ‖P x‖ ≤ (B * |M|) * ‖F x‖ := by
    have hx' : x ∈ closedBall (0 : V) R := mem_closedBall_zero_iff.mpr hx.2.le
    calc
      _ ≤ B * ‖F x‖ * ‖dα x‖ := hPair _ _
      _ ≤ B * ‖F x‖ * |M| :=
        mul_le_mul_of_nonneg_left ((hM x hx').trans (le_abs_self _)) (by positivity)
      _ = _ := by ring
  have hpint : Integrable P μ :=
    (hL1.const_mul (B * |M|)).mono' (hcontP.aestronglyMeasurable hS.measurableSet)
      ((ae_restrict_mem hS.measurableSet).mono fun _ hx => hP_bound hx)
  have hBulk_meas {ε : ℝ} (hε : 0 < ε) : AEStronglyMeasurable (bulk ε) μ :=
    ((hsmooth ε hε).continuous.continuousOn.mul hcontP).aestronglyMeasurable hS.measurableSet
      |>.congr (Eventually.of_forall fun x => by simp [bulk, hcutoff hε])
  have hBulk_bound {ε : ℝ} (hε : 0 < ε) (x : V) : ‖bulk ε x‖ ≤ ‖P x‖ := by
    rw [show bulk ε x = χ ε hε x * P x from by simp [bulk, hcutoff hε],
      norm_mul, Real.norm_eq_abs (χ ε hε x), abs_of_nonneg (hvalues ε hε x).1]
    exact mul_le_of_le_one_left (norm_nonneg _) (hvalues ε hε x).2
  have hErr_meas {ε : ℝ} (hε : 0 < ε) : AEStronglyMeasurable (err ε) μ := by
    have hc : ContDiff ℝ ∞ (cutoff ε) := hcutoff hε ▸ hsmooth ε hε
    have hdc := hc.continuous_fderiv (by simp)
    have hbc : Continuous β := hβ.continuous
    have hE : Continuous (pointCutoffError (cutoff ε) β) := by
      unfold pointCutoffError
      exact alternationOne.continuous.comp
        (((ContinuousLinearMap.smulRightL ℝ V (Alt 1)).continuous.comp hdc).clm_apply hbc)
    have hcont : ContinuousOn (err ε) S := by
      change ContinuousOn (fun x => (F x ∧[ℝ] pointCutoffError (cutoff ε) β x) e) S
      have hf := hF.continuousOn
      have he := hE.continuousOn (s := S)
      simp only [← wedge_productL_apply]
      fun_prop
    exact hcont.aestronglyMeasurable hS.measurableSet
  have hErr_support (ε : ℝ) (hε : 0 < ε) (x : V) (hx : ¬(ε ≤ ‖x‖ ∧ ‖x‖ ≤ 2 * ε)) :
      err ε x = 0 := by
    have hg : cartesianGaugeDifferential (cutoff ε) x = 0 := hcutoff hε ▸ hχsupport ε hε x hx
    simp [err, topPair, pointCutoffError_eq_zero _ _ _ hg, ← wedge_productL_apply]
  let D := B * (2 * (2 * K * C))
  have hD : 0 ≤ D := by dsimp [D]; positivity
  have hErr_bound {ε : ℝ} (hε : 0 < ε) (he : 2 * ε < r) {x : V} (hx : ‖x‖ ≤ 2 * ε) :
      ‖err ε x‖ ≤ D * ‖F x‖ := by
    have hprod := tamePointTest_annular_norm_product_le β (cutoff ε) x hε hC hK hx
      (hβnorm x (hx.trans_lt he)) (hcutoff hε ▸ hχnorm ε hε x)
    calc
      _ ≤ B * ‖F x‖ * ‖pointCutoffError (cutoff ε) β x‖ := hPair _ _
      _ ≤ B * ‖F x‖ * (2 * (2 * K * C)) :=
        mul_le_mul_of_nonneg_left ((pointCutoffError_norm_le _ _ _).trans
          (mul_le_mul_of_nonneg_left hprod (by norm_num))) (by positivity)
      _ = _ := by dsimp [D]; ring
  have hErr_bound_all {ε : ℝ} (hε : 0 < ε) (he : 2 * ε < r) (x : V) :
      ‖err ε x‖ ≤ D * ‖F x‖ := by
    by_cases hx : ε ≤ ‖x‖ ∧ ‖x‖ ≤ 2 * ε
    · exact hErr_bound hε he hx.2
    · rw [hErr_support ε hε x hx, norm_zero]
      positivity
  have hεpos : ∀ᶠ ε in 𝓝[>] (0 : ℝ), 0 < ε := self_mem_nhdsWithin
  have hεsmall : ∀ᶠ ε in 𝓝[>] (0 : ℝ), ε < r / 2 :=
    nhdsWithin_le_nhds (Iio_mem_nhds (half_pos hr))
  have hErrLim : Tendsto (fun ε => ∫ x, err ε x ∂μ) (𝓝[>] (0 : ℝ)) (𝓝 0) :=
    tendsto_integral_tamePointTest_annularError hL1 hD err
      (hεpos.mono fun _ hε => hErr_meas hε) hErr_support
      (by
        filter_upwards [hεpos, hεsmall] with ε hε hs x _ hx
        change ‖err ε x‖ ≤ D * ‖‖F x‖‖
        rw [Real.norm_of_nonneg (norm_nonneg (F x))]
        exact hErr_bound hε (by linarith) hx)
  have hBulkLim : Tendsto (fun ε => ∫ x, bulk ε x ∂μ) (𝓝[>] (0 : ℝ))
      (𝓝 (∫ x, P x ∂μ)) := by
    refine tendsto_integral_filter_of_dominated_convergence (fun x => ‖P x‖)
      (hεpos.mono fun _ hε => hBulk_meas hε)
      (hεpos.mono fun _ hε => Eventually.of_forall (hBulk_bound hε)) hpint.norm ?_
    filter_upwards [ae_restrict_mem hS.measurableSet] with x hx
    have heq : (fun ε => bulk ε x) =ᶠ[𝓝[>] (0 : ℝ)] fun _ => P x := by
      have hsmall : ∀ᶠ ε in 𝓝[>] (0 : ℝ), ε < ‖x‖ / 2 :=
        nhdsWithin_le_nhds (Iio_mem_nhds (half_pos hx.1))
      filter_upwards [hεpos, hsmall] with ε hε he
      simp [bulk, hcutoff hε, houter ε hε x (by linarith)]
    exact tendsto_const_nhds.congr' heq.symm
  have hCombine (ε : ℝ) (hε : 0 < ε) (he : ε / 2 < ρ) (hrsmall : 2 * ε < r) :
      (∫ x, bulk ε x ∂μ) + (∫ x, err ε x ∂μ) = 0 := by
    let θ (x : V) := cutoff ε x • β x
    let shell := roundShell (ε / 2) ρ
    have hc : ContDiff ℝ ∞ (cutoff ε) := hcutoff hε ▸ hsmooth ε hε
    have hθ : ContDiff ℝ ∞ θ := hc.smul hβ
    have hini : EqOn θ 0 (sphere 0 (ε / 2)) := by
      intro x hx
      have hn : ‖x‖ = ε / 2 := by simpa only [mem_sphere, dist_zero_right] using hx
      simp [θ, hcutoff hε, hinner ε hε x (by linarith)]
    have hout : EqOn θ 0 (sphere 0 ρ) := by
      intro x hx
      have hn : ‖x‖ = ρ := by simpa only [mem_sphere, dist_zero_right] using hx
      have hz : β x = 0 := (hβ_wall hn.ge).eq_of_nhds
      simp [θ, hz]
    have hShell_stokes : (∫ x in shell, topPair (F x) (extDeriv θ x)) = 0 := by
      have hKU : {x : V | ε / 2 ≤ ‖x‖ ∧ ‖x‖ ≤ ρ} ⊆ S :=
        fun _ hx => ⟨lt_of_lt_of_le (half_pos hε) hx.1, lt_of_le_of_lt hx.2 hρR⟩
      have h := integral_roundShell_curvature_wedge_extDeriv_eq_outwardFlux hS
        (half_pos hε) he hKU hA hθ.contDiffOn hini hout
      simpa [shell, topPair, F, outwardRoundFlux, cartesianFluxCoefficient, ← wedge_productL_apply]
        using h
    have hθ_deriv_zero {x : V} (hx : x ∉ shell) : extDeriv θ x = 0 := by
      have hconst : θ =ᶠ[𝓝 x] (0 : V → Alt 1) := by
        by_cases hlo : ‖x‖ ≤ ε / 2
        · have hs : x ∈ ball (0 : V) ε := mem_ball_zero_iff.mpr (by linarith)
          filter_upwards [Metric.isOpen_ball.mem_nhds hs] with y hy
          simp [θ, hcutoff hε, hinner ε hε y (mem_ball_zero_iff.mp hy).le]
        · have hz : ρ ≤ ‖x‖ := le_of_not_gt fun h => hx ⟨lt_of_not_ge hlo, h⟩
          filter_upwards [hβ_wall hz] with y hy
          simp [θ, hy]
      rw [hconst.extDeriv_eq]
      simp [extDeriv, ← alternatizeUncurryFinCLM_apply]
    have hIntegral_zero : (∫ x, topPair (F x) (extDeriv θ x) ∂μ) = 0 := by
      change (∫ x in S, topPair (F x) (extDeriv θ x)) = 0
      have hsubset : shell ⊆ S := fun _ hx => ⟨(half_pos hε).trans hx.1, hx.2.trans hρR⟩
      rw [setIntegral_eq_of_subset_of_forall_sdiff_eq_zero hS.measurableSet hsubset
        (fun x hx => by simp [hθ_deriv_zero hx.2, topPair, ← wedge_productL_apply])]
      exact hShell_stokes
    have hbulkInt : Integrable (bulk ε) μ := hpint.mono (hBulk_meas hε)
      (Eventually.of_forall (hBulk_bound hε))
    have herrInt : Integrable (err ε) μ := (hL1.const_mul D).mono' (hErr_meas hε)
      (Eventually.of_forall (hErr_bound_all hε hrsmall))
    rw [← integral_add hbulkInt herrInt]
    convert hIntegral_zero using 1
    apply integral_congr_ae
    filter_upwards with x
    rw [extDeriv_pointCutoff _ _ _ (hc.differentiable (by simp) x) (hβ.differentiable (by simp) x),
      hβd]
    simp [bulk, err, P, topPair, wedge_add, wedge_smul, smul_eq_mul, β, dα]
  have hεwall : ∀ᶠ ε in 𝓝[>] (0 : ℝ), ε < ρ :=
    nhdsWithin_le_nhds (Iio_mem_nhds hρ)
  have hzero : (fun ε => (∫ x, bulk ε x ∂μ) + (∫ x, err ε x ∂μ)) =ᶠ[𝓝[>] (0 : ℝ)]
      fun _ => (0 : ℝ) := by
    filter_upwards [hεpos, hεwall, hεsmall] with ε hε hw hs
    exact hCombine ε hε (by linarith) (by linarith)
  have hSum := hBulkLim.add hErrLim
  have hSum0 := tendsto_const_nhds.congr' hzero.symm
  change (∫ x, P x ∂μ) = 0
  simpa only [add_zero] using tendsto_nhds_unique hSum hSum0

/-- A punctured open ball and the corresponding full ball differ by a null set. -/
theorem roundShell_ae_eq_ball (R : ℝ) :
    roundShell 0 R =ᵐ[(volume : Measure V)] ball 0 R := by
  have away : ∀ᵐ x : V ∂volume, x ∉ ({0} : Set V) :=
    measure_eq_zero_iff_ae_notMem.mp (measure_singleton (0 : V))
  filter_upwards [away] with x hx
  apply propext
  constructor
  · intro h
    exact mem_ball_zero_iff.mpr h.2
  · intro h
    exact ⟨norm_pos_iff.mpr (by simpa using hx), mem_ball_zero_iff.mp h⟩

/-- The same current identity on the full ball. A value assigned to the
curvature at the centre has zero contribution to the integral. -/
theorem integral_ball_curvature_wedge_test_eq_zero
    {A α : V → Alt 1} {R : ℝ} (hR : 0 < R)
    (hA : ContDiffOn ℝ ∞ A (roundShell 0 R))
    (hL1 : IntegrableOn (fun x => ‖extDeriv A x‖) (roundShell 0 R))
    (hα : ContDiff ℝ ∞ α) (hαc : HasCompactSupport α) (hαs : tsupport α ⊆ ball 0 R) :
    (∫ x in ball 0 R, ((extDeriv A x) ∧[ℝ] (extDeriv α x)) e) = 0 := by
  rw [← setIntegral_congr_set (roundShell_ae_eq_ball R)]
  exact integral_roundShell_curvature_wedge_test_eq_zero hR hA hL1 hα hαc hαs

end SmoothPoincare.QAF
