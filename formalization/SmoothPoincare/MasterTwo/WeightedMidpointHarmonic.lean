import SmoothPoincare.MasterTwo.WeightedMidpointGeometry
import SmoothPoincare.MasterTwo.WeightedPartitionCover
import DifferentialGeometry.Analysis.Elliptic.HarmonicRigidity
import DifferentialGeometry.Geometry.Operator.Scalar.Calculus
import Mathlib.Analysis.SpecialFunctions.SmoothTransition

/-! # Harmonic truncation on the original puncture
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 5d8c849. A smooth representative with the compact-test Laplace
equation and one limit at infinity is determined by that limit. -/
noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Integral.Measure DifferentialGeometry.Integral.DivergenceTheorem
  MeasureTheory Filter Set
open scoped Manifold ContDiff Topology
namespace SmoothPoincare.MasterTwo

variable {H X : Type*} [TopologicalSpace H] [TopologicalSpace X] [ChartedSpace H X]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ X] [I.Boundaryless] [T2Space X]
  [SigmaCompactSpace X]
private local instance : MeasurableSpace X := borel _
private local instance : BorelSpace X := ⟨rfl⟩

/-- Compact-test harmonicity forces a compactly supported smooth monotone
function of the scalar to be locally constant. Green's identity puts the
derivative on the compact test, so no global energy of the scalar is required. -/
theorem midpoint_harmonic_truncation (h : SmoothRiemannianMetric I X) (F : C^∞⟮I, X; ℝ⟯)
    (hweak : ∀ φ : C^∞⟮I, X; ℝ⟯, HasCompactSupport (⇑φ) →
      (∫ x, F x * ΔG (I := I) h φ x ∂riemannianVolumeMeasure I X h) = 0)
    (b : ℝ → ℝ) (hb : ContDiff ℝ ∞ b) (hm : Monotone b)
    (hc : HasCompactSupport (fun x => b (F x))) :
    IsLocallyConstant (fun x => b (F x)) := by
  let φ : C^∞⟮I, X; ℝ⟯ := ⟨fun x => b (F x), hb.contMDiff.comp F.contMDiff⟩
  let μ := riemannianVolumeMeasure I X h
  let L := fun x => h.inner x (gradientFun h F x) (gradientFun h φ x)
  have hchain (x : X) : gradientFun h φ x = deriv b (F x) • gradientFun h F x :=
    gradientFun_comp h (hb.differentiable (by simp) _) (F.contMDiff.mdifferentiable (by simp) _)
  have hL (x : X) : L x = deriv b (F x) * h.inner x (gradientFun h F x) (gradientFun h F x) := by
    dsimp only [L]
    rw [hchain, map_smul, smul_eq_mul]
  have hn (x : X) : 0 ≤ L x := by
    rw [hL]
    exact mul_nonneg hm.deriv_nonneg (metric_inner_self_nonneg h x _)
  have hzero : (∫ x, L x ∂μ) = 0 := by
    have hg := green_first_integral_inner_grad_eq_neg_integral_smul_laplacian
      h F.contMDiff φ.contMDiff hc
    exact hg.trans (neg_eq_zero.mpr (hweak φ hc))
  have hcont : Continuous L :=
    (DifferentialGeometry.Geometry.Metric.contMDiff_metric_inner h (gradG h F) (gradG h φ)).continuous
  have hs : HasCompactSupport L := by
    apply HasCompactSupport.of_support_subset_isCompact (hasCompactSupport_grad_g h φ hc)
    intro x hx
    apply subset_tsupport
    contrapose! hx
    have hz : gradientFun h φ x = 0 := Function.notMem_support.mp hx
    apply Function.notMem_support.mpr
    change h.inner x (gradientFun h F x) (gradientFun h φ x) = 0
    rw [hz, map_zero]
  let : IsFiniteMeasureOnCompacts μ := riemannianVolumeMeasure_isFiniteMeasureOnCompacts _
  let : μ.IsOpenPosMeasure := riemannianVolumeMeasure_isOpenPosMeasure _
  have heq : L = 0 := Measure.eq_of_ae_eq
    ((integral_eq_zero_iff_of_nonneg_ae (Eventually.of_forall hn)
      (hcont.integrable_of_hasCompactSupport hs)).mp hzero) hcont continuous_zero
  apply isLocallyConstant_of_mfderiv_eq_zero (I := I) (φ.contMDiff.mdifferentiable (by simp))
  intro x
  have hy : gradientFun h φ x = 0 := by
    have hx : L x = 0 := congrFun heq x
    rw [hL] at hx
    rcases mul_eq_zero.mp hx with hc' | hz
    · rw [hchain, hc', zero_smul]
    · by_cases hv : gradientFun h F x = 0
      · rw [hchain, hv, smul_zero]
      · exact ((h.pos x _ hv).ne' hz).elim
  ext v
  change (mfderiv I 𝓘(ℝ) φ x) v = 0
  rw [← inner_gradFun h φ x v]
  change h.inner x (gradientFun h φ x) v = 0
  rw [hy]
  exact congrArg (fun t : TangentSpace I x →L[ℝ] ℝ => t v) (map_zero (h.inner x))

/-- The two truncations above and below any neighbourhood of the limiting
constant prove uniqueness on the puncture without a maximum-principle input. -/
theorem midpoint_harmonic_eq_limit [PreconnectedSpace X] [NoncompactSpace X]
    (h : SmoothRiemannianMetric I X) (F : C^∞⟮I, X; ℝ⟯) (c : ℝ)
    (hweak : ∀ φ : C^∞⟮I, X; ℝ⟯, HasCompactSupport (⇑φ) →
      (∫ x, F x * ΔG (I := I) h φ x ∂riemannianVolumeMeasure I X h) = 0)
    (hlim : Tendsto F (cocompact X) (𝓝 c)) : ∀ x, F x = c := by
  have test (b : ℝ → ℝ) (hb : ContDiff ℝ ∞ b) (hm : Monotone b)
      (hz : b =ᶠ[𝓝 c] 0) : ∀ x, b (F x) = 0 := by
    have hev : (fun x => b (F x)) =ᶠ[cocompact X] 0 := hlim.eventually hz
    have hc : HasCompactSupport (fun x => b (F x)) := by
      exact hasCompactSupport_iff_eventuallyEq.mpr (by rwa [Filter.coclosedCompact_eq_cocompact])
    have ha := midpoint_harmonic_truncation h F hweak b hb hm hc
    obtain ⟨v, hv⟩ := ha.exists_eq_const
    obtain ⟨y,hy⟩ := hev.exists
    intro x
    exact (congrFun hv x).trans ((congrFun hv y).symm.trans hy)
  intro x
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlo | hhi
  · obtain ⟨t,hxt,htc⟩ := exists_between hlo
    let b := fun s : ℝ => -expNegInvGlue (t-s)
    have hb : ContDiff ℝ ∞ b := (expNegInvGlue.contDiff.comp (contDiff_const.sub contDiff_id)).neg
    have hm : Monotone b := fun a a' haa => neg_le_neg (expNegInvGlue.monotone (sub_le_sub_left haa t))
    have hz : b =ᶠ[𝓝 c] 0 := (lt_mem_nhds htc).mono fun y hy => by
      simp [b, expNegInvGlue.zero_of_nonpos (sub_nonpos.mpr hy.le)]
    have hx := test b hb hm hz x
    exact (neg_ne_zero.mpr (expNegInvGlue.pos_of_pos (sub_pos.mpr hxt)).ne') hx
  · obtain ⟨t,hct,htx⟩ := exists_between hhi
    let b := fun s : ℝ => expNegInvGlue (s-t)
    have hb : ContDiff ℝ ∞ b := expNegInvGlue.contDiff.comp (contDiff_id.sub contDiff_const)
    have hm : Monotone b := fun a a' haa => expNegInvGlue.monotone (sub_le_sub_right haa t)
    have hz : b =ᶠ[𝓝 c] 0 := (gt_mem_nhds hct).mono fun y hy =>
      expNegInvGlue.zero_of_nonpos (sub_nonpos.mpr hy.le)
    exact (expNegInvGlue.pos_of_pos (sub_pos.mpr htx)).ne' (test b hb hm hz x)

section Marked
variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
  {p : M} {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C} {g : SmoothRiemannianMetric I M}
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

omit [I.Boundaryless] in
/-- Every far exterior is a neighbourhood of infinity on the original puncture. -/
theorem MarkedCartesianAtlas.eventually_exterior (A : MarkedCartesianAtlas C e g) (L : ℝ) :
    ∀ᶠ q in cocompact (poleOpen p), q ∈ A.param '' {x | L < ‖x‖} := by
  have ht := (A.compact_core (max A.R L) (le_max_left ..)).compl_mem_cocompact
  simp only [compl_compl] at ht
  filter_upwards [ht] with q hq
  exact Set.image_mono (fun x hx => (le_max_right A.R L).trans_lt hx) hq

omit [I.Boundaryless] in
/-- Uniform bounds in the marked radial and angular variables give the
intrinsic limit outside compact sets, using the actual compact cores. -/
theorem MarkedCartesianAtlas.tendsto_of_uniform_rays (A : MarkedCartesianAtlas C e g)
    (F : poleOpen p → ℝ) (c : ℝ) {b : ℝ → ℝ} (hb : Tendsto b atTop (𝓝 0))
    (ht : ∀ᶠ r in atTop, ∀ θ : MarkedCrossSection, dist (F (A.param (r • (θ : PoleModel)))) c ≤ b r) :
    Tendsto F (cocompact (poleOpen p)) (𝓝 c) := by
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  obtain ⟨L,hL⟩ := eventually_atTop.mp (ht.and (hb.eventually (gt_mem_nhds hε)))
  filter_upwards [A.eventually_exterior (max L 0)] with q hq
  obtain ⟨x,hx,rfl⟩ := hq
  have hr : 0 < ‖x‖ := (le_max_right L 0).trans_lt hx
  let θ : MarkedCrossSection := ⟨‖x‖⁻¹ • x, by
    rw [Metric.mem_sphere, dist_zero_right, norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr hr.le),
      inv_mul_cancel₀ hr.ne']⟩
  obtain ⟨hh,he⟩ := hL ‖x‖ ((le_max_left ..).trans (le_of_lt hx))
  have heq : ‖x‖ • (θ : PoleModel) = x := by
    change ‖x‖ • ‖x‖⁻¹ • x = x
    rw [smul_smul, mul_inv_cancel₀ hr.ne', one_smul]
  simpa only [heq, zero_add] using (hh θ).trans_lt he

variable [SigmaCompactSpace (poleOpen p)] [PreconnectedSpace (poleOpen p)] [NoncompactSpace (poleOpen p)]

/-- The common primitive limit at the actual marked end determines its
differential, given its compact-test harmonic equation on the puncture. -/
theorem MarkedCartesianAtlas.midpoint_exact_primitive_zero (A : MarkedCartesianAtlas C e g)
    (F : C^∞⟮I, poleOpen p; ℝ⟯) (a : DifferentialForm I (poleOpen p) 1)
    (ha : DifferentialForm.exteriorDerivative (DifferentialForm.ofFunctionMap F) = a)
    (hdiv : ∀ x, poleGaugeCodifferential I (poleEndMetric I g p e.logFactor e.smooth_logFactor) a x = 0)
    (θ₀ : MarkedCrossSection) {R B D : ℝ}
    (hr : ∀ r ≥ R, ∀ t ≥ r, dist (F (A.param (t • (θ₀ : PoleModel))))
      (F (A.param (r • (θ₀ : PoleModel)))) ≤ B * r ^ (-(1/2) : ℝ))
    (hθ : ∀ r ≥ R, ∀ θ : MarkedCrossSection, dist (F (A.param (r • (θ : PoleModel))))
      (F (A.param (r • (θ₀ : PoleModel)))) ≤ D * r ^ (-(1/2) : ℝ)) : a = 0 := by
  obtain ⟨c,hc⟩ := midpoint_primitive_common_limit θ₀
    (fun r θ => F (A.param (r • (θ : PoleModel)))) hr hθ
  have ht := A.tendsto_of_uniform_rays F c (show Tendsto (fun r : ℝ => (B+D) * r ^ (-(1/2) : ℝ)) atTop (𝓝 0) by
      simpa using (tendsto_rpow_neg_atTop (show (0 : ℝ) < 1/2 by norm_num)).const_mul (B+D))
    ((eventually_ge_atTop R).mono hc)
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  have hΔ (x) : ΔG (I := I) h F x = 0 := by
    have hx := hdiv x
    unfold poleGaugeCodifferential at hx
    rw [← ha, polePotentialSharp_exteriorDerivative_ofFunction h F] at hx
    exact (laplacian_levi_eq (I := I) h F.contMDiff x).symm.trans (neg_eq_zero.mp hx)
  apply midpoint_potential_eq_zero_of_const_primitive a F F.contMDiff ha c
  apply funext
  apply midpoint_harmonic_eq_limit h F c _ ht
  intro φ hφ
  have hg := green_second_identity_of_hasCompactSupport h F.contMDiff φ.contMDiff (Or.inr hφ)
  change (∫ x, F x * ΔG (I := I) h φ x - φ x * ΔG (I := I) h F x
    ∂riemannianVolumeMeasure I (poleOpen p) h) = 0 at hg
  simpa only [hΔ, mul_zero, sub_zero] using hg

/-- A smooth representative of the adjoint scalar with limit zero vanishes
on the puncture. Its compact Laplace tests come directly from the mixed
physical null equation. -/
theorem midpoint_adjoint_scalar_zero_of_limit
    {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
    (d : RiemannianHodgeContract I g ν p s) (F : C^∞⟮I, poleOpen p; ℝ⟯)
    (β : poleOpen p → PoleTwoForm)
    (hnull : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) F β)
    (hlim : Tendsto F (cocompact (poleOpen p)) (𝓝 0)) : ∀ x, F x = 0 := by
  apply midpoint_harmonic_eq_limit (poleEndMetric I g p e.logFactor e.smooth_logFactor) F 0 _ hlim
  intro φ hφ
  simpa only [poleGaugeVolume, mul_comm] using (midpoint_weak_adjoint_scalar_test d e F β hnull φ hφ).2

end Marked
end SmoothPoincare.MasterTwo
