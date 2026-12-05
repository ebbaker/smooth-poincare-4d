import SmoothPoincare.Master3.NormalChartTrialFactor
import SmoothPoincare.Master3.NormalChartTrialDensity
import DifferentialGeometry.Geometry.Exponential.NormalChartCompatibility
import DifferentialGeometry.Geometry.Exponential.NormalCoordinates.Jacobian.Transport

/-! # The radial Laplacian in the actual exponential chart

5 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex.
F3-CHI-E02 revision 5, baseline `7ec81814aea7`. The issue specifies
gpt-6.2-sol / ultra. The Laplacian is `div grad`, and the density and
distance are those of the given smooth Riemannian background.
-/

set_option autoImplicit false
noncomputable section

open Bundle Manifold DifferentialGeometry DifferentialGeometry.Topology
  DifferentialGeometry.Geometry.Connection DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Geometry.Riemannian DifferentialGeometry.Geometry.Riemannian.Exponential
  DifferentialGeometry.Geometry.Riemannian.NormalCoordinates
  DifferentialGeometry.Geometry.Riemannian.VolumeComparison DifferentialGeometry.Integral.Measure
open Filter Set
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.Master3

universe u
variable {M : ConnectedClosedOrientedManifold.{u} 4}

local notation "I₄" => 𝓡 4
local notation "E₄" => EuclideanSpace ℝ (Fin 4)

private theorem model_norm_lt_expMapC2Radius (b : NormalizedMetric M) (p : M.Carrier)
    {z : E₄} (hz : ‖z‖ < metricCoerciveExpRadius (I := I₄) b.val p) :
    ‖(show E₄ from normalFrame b.val p z)‖ < expMapC2Radius b.val p := by
  apply norm_lt_expMapC2Radius_of_sqrt_inner_lt b.val p
  rwa [normalFrame_sqrt]

private theorem trialJacobian_eq_normalJacobian (b : NormalizedMetric M) (p : M.Carrier)
    {z : E₄} (hz : ‖z‖ < metricCoerciveExpRadius (I := I₄) b.val p) :
    normalChartTrialJacobian b p z = normalJacobian b.val p (normalFrame b.val p z) := by
  let Φ := expMapDiffeo b.val p
  let L : E₄ ≃L[ℝ] E₄ := (normalFrame b.val p).trans (tangentSpaceModelContinuousLinearEquiv p)
  have hsource : L z ∈ Φ.source :=
    mem_expMapDiffeo_source_of_norm_lt_radius b.val p (model_norm_lt_expMapC2Radius b p hz)
  have hd {v : E₄} (hv : v ∈ Φ.source) : MDifferentiableAt 𝓘(ℝ, E₄) I₄ Φ v :=
    (Φ.contMDiffOn_toFun.contMDiffAt (Φ.open_source.mem_nhds hv)).mdifferentiableAt (by simp)
  exact paramDensity_ratio_comp_continuousLinearEquiv b.val L (hd hsource)
    (hd (zero_mem_expMapDiffeo_source b.val p))

attribute [-instance] Tensor0SBundle.tangentSpaceNormedAddCommGroup
  Tensor0SBundle.tangentSpaceNormedSpace in
private theorem normalChart_radialLaplacian_data (b : NormalizedMetric M) (p : M.Carrier)
    {z : E₄} (hz : ‖z‖ < metricCoerciveExpRadius (I := I₄) b.val p) :
    let ρ := fun y => (riemannianEDistOf b.val p y).toReal
    let q := framedExpMap b.val p z
    let L := laplacian (LeviCivita b.val) b.val
    HasDerivAt (fun t : ℝ => Real.log (normalChartTrialJacobian b p (t • z)))
      (L (fun y => (1 / 2 : ℝ) * ρ y ^ 2) q - 4) 1 ∧
      (0 < ‖z‖ → L (fun y => (1 / 2 : ℝ) * ρ y ^ 2) q = ‖z‖ * L ρ q + 1) := by
  dsimp only
  let g := b.val
  let : RiemannianBundle (TangentSpace I₄ : M.Carrier → Type _) := ⟨g.toRiemannianMetric⟩
  let : IsContinuousRiemannianBundle E₄ (TangentSpace I₄ : M.Carrier → Type _) :=
    ⟨⟨g.inner, g.contMDiff.continuous, by intro x v w; rfl⟩⟩
  let : PseudoEMetricSpace M.Carrier := PseudoEMetricSpace.ofRiemannianMetric I₄ M.Carrier
  let : IsRiemannianManifold I₄ M.Carrier := ⟨fun _ _ => rfl⟩
  let : UniformSpace M.Carrier := PseudoEMetricSpace.toUniformSpace
  let : CompleteSpace M.Carrier := inferInstance
  have hEnorm : IsMetricNorm g := isMetricNorm_of_riemannianBundle g
  let x : E₄ := normalFrame g p z
  let q := framedExpMap g p z
  have hx : ‖x‖ < expMapC2Radius g p := model_norm_lt_expMapC2Radius b p hz
  let F : E₄ → M.Carrier := fun w => expMapIntrinsic g hEnorm p
    ((tangentSpaceModelContinuousLinearEquiv (I := I₄) p).symm w)
  have hF (w : E₄) : F w = expMap g p (show TangentSpace I₄ p from w) := by
    exact (congrFun (expMap_eq_expMapIntrinsic g hEnorm p) (show TangentSpace I₄ p from w)).symm
  have hq : F x = q := hF x
  have hloc : IsLocalDiffeomorphAt 𝓘(ℝ, E₄) I₄ 1 F x := by
    refine ⟨expMapDiffeo g p, mem_expMapDiffeo_source_of_norm_lt_radius g p hx, ?_⟩
    intro v hv
    exact (hF v).trans (expMapDiffeo_apply_eq g p hv).symm
  have hnot : ¬ IsConjVec g hEnorm p x := by
    unfold IsConjVec
    intro hn
    apply hn
    have hcoe := hloc.mfderivToContinuousLinearEquiv_coe (by simp)
    rw [← hcoe]
    exact (hloc.mfderivToContinuousLinearEquiv (by simp)).injective.comp
      (tangentSpaceModelContinuousLinearEquiv (I := 𝓘(ℝ, E₄)) x).symm.injective
  obtain ⟨B, hB⟩ := branch_of_not_conj g hEnorm (u := (show TangentSpace I₄ p from x)) hnot
  have hB' : x ∈ B.hom.source := hB
  have hqin : q ∈ B.dom := by
    have hFB : F x = B.hom x := B.hom_eq hB'
    rw [← hq, hFB]
    exact B.hom.map_source hB'
  have hinv : B.inv =ᶠ[𝓝 q] normalChartAt g p := by
    rw [← hq]
    exact B.inv_eventuallyEq_normalChartAt hx hB'
  let ρ : M.Carrier → ℝ := fun y => (riemannianEDistOf g p y).toReal
  have hρ : Continuous ρ := by
    let : PseudoMetricSpace M.Carrier := g.toPseudoMetricSpace
    exact continuous_const.dist continuous_id
  have hρq : ρ q < metricCoerciveExpRadius g p := by
    change (riemannianEDistOf b.val p (framedExpMap b.val p z)).toReal < _
    rwa [normalChart_radialDist_eq_norm b p hz]
  have henergy : branchEnergy g B =ᶠ[𝓝 q] (fun y => (1 / 2 : ℝ) * ρ y ^ 2) := by
    filter_upwards [hinv, (isOpen_lt hρ continuous_const).mem_nhds hρq] with y hy hsmall
    have hyRadius := (normalChart_radialDist_eq_norm_chart b p hsmall).1
    let v := (tangentSpaceModelContinuousLinearEquiv (I := I₄) p).symm (normalChartAt g p y)
    have hnorm : ρ y = Real.sqrt (g.inner p v v) := by
      rw [show ρ y = ‖framedChartAt g p y‖ from hyRadius, framedChart_apply]
      have h := normalFrame_sqrt g p ((normalFrame g p).symm v)
      rw [(normalFrame g p).apply_symm_apply] at h
      exact h.symm
    change (1 / 2 : ℝ) * g.inner p
      ((tangentSpaceModelContinuousLinearEquiv (I := I₄) p).symm (B.inv y))
      ((tangentSpaceModelContinuousLinearEquiv (I := I₄) p).symm (B.inv y)) = _
    rw [hy, hnorm, Real.sq_sqrt (metric_inner_self_nonneg g p v)]
  have hSmooth := (contMDiffOn_branchEnergy B).contMDiffAt (B.hom.open_target.mem_nhds hqin)
  have hL := laplacian_congr_of_eventuallyEq (LeviCivita g) g hSmooth
    (hSmooth.congr_of_eventuallyEq henergy.symm) henergy
  have hd := hasDerivAt_normalJacobian_radial_one B hx hB'
  change HasDerivAt (fun t : ℝ => normalJacobian g p (t • x))
    ((laplacian (LeviCivita g) g (branchEnergy g B) (F x) - (Module.finrank ℝ E₄ : ℝ)) *
      normalJacobian g p x) 1 at hd
  rw [hq, hL, finrank_euclideanSpace_fin, Nat.cast_ofNat] at hd
  have hNear : ∀ᶠ t : ℝ in 𝓝 1, ‖t • z‖ < metricCoerciveExpRadius g p :=
    (isOpen_lt (by fun_prop) continuous_const).mem_nhds (by
      change ‖(1 : ℝ) • z‖ < metricCoerciveExpRadius g p
      simpa only [one_smul] using hz)
  have hJac : (fun t : ℝ => normalJacobian g p (t • x)) =ᶠ[𝓝 1]
      fun t : ℝ => normalChartTrialJacobian b p (t • z) := by
    filter_upwards [hNear] with t ht
    rw [trialJacobian_eq_normalJacobian b p ht, map_smul]
    rfl
  have hpositive : 0 < normalJacobian g p x := normalJacobian_pos g p
    (mem_expMapDiffeo_source_of_norm_lt_radius g p hx)
  have hden : normalJacobian g p ((1 : ℝ) • x) ≠ 0 := by
    simpa only [one_smul] using hpositive.ne'
  have hlog := hd.log hden
  have hlog' := hlog.congr_of_eventuallyEq (hJac.fun_comp Real.log).symm
  refine ⟨?_, ?_⟩
  · exact hlog'.congr_deriv (by rw [one_smul, mul_div_cancel_right₀ _ hpositive.ne'])
  · intro hzpos
    have hxx : g.inner p x x = ‖z‖ ^ 2 := by
      rw [← Real.sq_sqrt (metric_inner_self_nonneg g p x)]
      exact congrArg (· ^ 2) (normalFrame_sqrt g p z)
    have hxpos : 0 < g.inner p x x := hxx ▸ pow_pos hzpos 2
    have hrad : branchRadius g B =ᶠ[𝓝 q] ρ := by
      rw [branchRadius_eq]
      filter_upwards [henergy] with y hy
      rw [hy, show (2 : ℝ) * (1 / 2 * ρ y ^ 2) = ρ y ^ 2 by ring]
      exact Real.sqrt_sq ENNReal.toReal_nonneg
    obtain ⟨U, hU, hqU, hUsmooth⟩ := branchRadius_open B hB hxpos
    have hqU' : q ∈ U := hq ▸ hqU
    have hρSmooth := ((hUsmooth q hqU').contMDiffAt (hU.mem_nhds hqU')).congr_of_eventuallyEq hrad.symm
    have hρDiff : ∀ᶠ y in 𝓝 q, MDifferentiableAt I₄ 𝓘(ℝ, ℝ) ρ y := by
      filter_upwards [hU.mem_nhds hqU', hrad.eventuallyEq_nhds] with y hy hye
      exact ((hUsmooth y hy).contMDiffAt (hU.mem_nhds hy)).mdifferentiableAt (by simp)
        |>.congr_of_eventuallyEq hye.symm
    have hgradEq : gradientFun g ρ q = gradientFun g (branchRadius g B) q := by
      apply metricFlatLinear_injective g q
      ext w
      change g.inner q (gradientFun g ρ q) w = g.inner q (gradientFun g (branchRadius g B) q) w
      rw [inner_gradientFun, inner_gradientFun, mvfderiv_real_eq_mfderiv,
        mvfderiv_real_eq_mfderiv, hrad.mfderiv_eq]
      rfl
    have heikonal : g.inner q (gradientFun g ρ q) (gradientFun g ρ q) = 1 := by
      let V : TangentSpace I₄ (F x) := (intrinsicVelocityLift g hEnorm p
        (show TangentSpace I₄ p from x) 1).snd
      have hradgrad : gradientFun g (branchRadius g B) (F x) =
          (Real.sqrt (g.inner p x x))⁻¹ • V :=
        grad_branchRadius B hB hxpos
      have hspeed : g.inner (F x) V V = g.inner p x x :=
        intrinsicGeodesic_speedSq_eq g hEnorm p (show TangentSpace I₄ p from x) 1
      rw [hgradEq, ← hq, hradgrad, gInner_smul_self g (F x) _ V, hspeed]
      simp only [inv_pow, Real.sq_sqrt hxpos.le]
      exact inv_mul_cancel₀ hxpos.ne'
    have hφ : ∀ t : ℝ, deriv (fun s : ℝ => (1 / 2 : ℝ) * s ^ 2) t = t := by
      intro t
      rw [deriv_const_mul_field, deriv_pow_field]
      norm_num
      ring
    have hφ' : deriv (fun s : ℝ => (1 / 2 : ℝ) * s ^ 2) = fun t => t := funext hφ
    have hlap := laplacian_comp_at (LeviCivita g) g (phi := fun s : ℝ => (1 / 2 : ℝ) * s ^ 2)
      (by fun_prop) (by rw [hφ']; fun_prop) hρDiff
      ((gradientFun_contMDiffAt g hρSmooth).mdifferentiableAt (by simp))
    rw [hφ', deriv_id'', heikonal, one_mul,
      show ρ q = ‖z‖ from normalChart_radialDist_eq_norm b p hz] at hlap
    exact hlap

/-- The actual half squared distance has Laplacian equal to four plus the
logarithmic derivative of the framed Jacobian under radial dilation. The
identity includes the center. -/
theorem normalChart_laplacian_halfSqDist_eq (b : NormalizedMetric M) (p : M.Carrier)
    {z : E₄} (hz : ‖z‖ < metricCoerciveExpRadius (I := I₄) b.val p) :
    laplacian (LeviCivita b.val) b.val
        (fun y => (1 / 2 : ℝ) * (riemannianEDistOf b.val p y).toReal ^ 2)
        (framedExpMap b.val p z) =
      4 + deriv (fun t : ℝ => Real.log (normalChartTrialJacobian b p (t • z))) 1 := by
  rw [(normalChart_radialLaplacian_data b p hz).1.deriv]
  ring

/-- On each punctured unit ray in the metric normal ball, the Laplacian of
the actual distance is the logarithmic derivative of the polar density. -/
theorem normalChart_laplacian_dist_eq_polarLogDerivative
    (b : NormalizedMetric M) (p : M.Carrier) (v : E₄) (hv : ‖v‖ = 1) {r : ℝ}
    (hr : 0 < r) (hradius : r < metricCoerciveExpRadius (I := I₄) b.val p) :
    laplacian (LeviCivita b.val) b.val (fun y => (riemannianEDistOf b.val p y).toReal)
        (framedExpMap b.val p (r • v)) =
      deriv (fun t : ℝ => Real.log (t ^ 3 * normalChartTrialJacobian b p (t • v))) r := by
  let J := normalChartTrialJacobian b p
  let ρ := fun y => (riemannianEDistOf b.val p y).toReal
  let q := framedExpMap b.val p (r • v)
  let L := laplacian (LeviCivita b.val) b.val
  let a := L (fun y => (1 / 2 : ℝ) * ρ y ^ 2) q
  have hnorm : ‖r • v‖ = r := by rw [norm_smul, Real.norm_of_nonneg hr.le, hv, mul_one]
  have hd := normalChart_radialLaplacian_data b p (hnorm.trans_lt hradius)
  have hScale : HasDerivAt (fun t : ℝ => t / r) (1 / r) r := (hasDerivAt_id' r).div_const r
  have ha : HasDerivAt (fun t : ℝ => Real.log (J (t • v))) ((a - 4) * (1 / r)) r := by
    have h := hd.1.comp_of_eq r hScale (div_self hr.ne').symm
    change HasDerivAt (fun t : ℝ => Real.log (J ((t / r) • (r • v)))) ((a - 4) * (1 / r)) r at h
    simpa only [smul_smul, div_mul_cancel₀ _ hr.ne'] using h
  have hpow : HasDerivAt (fun t : ℝ => Real.log (t ^ 3)) (3 / r) r := by
    apply ((hasDerivAt_pow 3 r).log (pow_ne_zero _ hr.ne')).congr_deriv
    norm_num
    field_simp
  have hnear : ∀ᶠ t : ℝ in 𝓝 r, ‖t • v‖ < metricCoerciveExpRadius (I := I₄) b.val p :=
    (isOpen_lt (by fun_prop) continuous_const).mem_nhds (by
      change ‖r • v‖ < metricCoerciveExpRadius b.val p
      exact hnorm.trans_lt hradius)
  have heq : (fun t : ℝ => Real.log (t ^ 3 * J (t • v))) =ᶠ[𝓝 r]
      fun t : ℝ => Real.log (t ^ 3) + Real.log (J (t • v)) := by
    filter_upwards [hnear, isOpen_Ioi.mem_nhds hr] with t ht htpos
    have hJ : 0 < J (t • v) := by
      change 0 < normalChartTrialJacobian b p (t • v)
      rw [trialJacobian_eq_normalJacobian b p ht]
      exact normalJacobian_pos b.val p (mem_expMapDiffeo_source_of_norm_lt_radius b.val p
        (model_norm_lt_expMapC2Radius b p ht))
    exact Real.log_mul (pow_ne_zero _ (ne_of_gt htpos)) hJ.ne'
  have hderiv := ((hpow.add ha).congr_of_eventuallyEq heq).deriv
  have hchain : a = r * L ρ q + 1 := by
    have h := hd.2 (hnorm.symm ▸ hr)
    rw [hnorm] at h
    exact h
  change L ρ q = deriv (fun t : ℝ => Real.log (t ^ 3 * J (t • v))) r
  rw [hderiv, hchain]
  field_simp
  ring

/-- The `O(r)` correction to `3/r` is uniform over all unit rays within
a sufficiently small ball for the specified background and center. -/
theorem normalChart_laplacian_dist_sub_three_div_bound
    (b : NormalizedMetric M) (p : M.Carrier) :
    ∃ δ > 0, ∃ K : ℝ, 0 ≤ K ∧ ∀ (v : E₄), ‖v‖ = 1 → ∀ r ∈ Ioo (0 : ℝ) δ,
      |laplacian (LeviCivita b.val) b.val (fun y => (riemannianEDistOf b.val p y).toReal)
          (framedExpMap b.val p (r • v)) - 3 / r| ≤ K * r := by
  obtain ⟨δ, hδ, K, hK, hbound⟩ := normalChartTrial_polarLogDerivative b p
  let R := metricCoerciveExpRadius (I := I₄) b.val p
  refine ⟨min δ R, lt_min hδ (metricCoerciveExpRadius_pos b.val p), K, hK, ?_⟩
  intro v hv r hr
  rw [normalChart_laplacian_dist_eq_polarLogDerivative b p v hv hr.1
    (hr.2.trans_le (min_le_right δ R))]
  exact hbound v hv r ⟨hr.1, hr.2.trans_le (min_le_left δ R)⟩

end SmoothPoincare.Master3
