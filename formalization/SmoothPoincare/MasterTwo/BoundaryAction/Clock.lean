import SmoothPoincare.MasterTwo.BoundaryAction.Occupation
import DifferentialGeometry.Analysis.ODE.Flow.CompactSupport
import Mathlib.Geometry.Manifold.Algebra.LieGroup
import Mathlib.Analysis.Calculus.Deriv.Inverse
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.MeasureTheory.Measure.Tilted
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts

/-! # Changing the physical clock on the same boundary

M2F-06-E01, 30 November 2026. Positive rescaling preserves each oriented orbit
and its raw action. The invariant probability changes by its normalized density.
-/

noncomputable section
open DifferentialGeometry DifferentialGeometry.Analysis.ODE Filter MeasureTheory Set
open scoped Topology ContDiff Manifold
namespace SmoothPoincare.MasterTwo.BoundaryAction

variable {H : Type*} [MetricSpace H] [CompactSpace H]
  [MeasurableSpace H] [BorelSpace H]

/-- Physical elapsed time of the second clock on an oriented first-clock segment. -/
def elapsed (φ : Flow ℝ H) (b : H → ℝ) (x : H) (t : ℝ) : ℝ :=
  ∫ r in 0..t, b (φ r x)

/-- The same segment has the indicated endpoint on the second physical flow. -/
def ClocksMatch (φ ψ : Flow ℝ H) (b : H → ℝ) : Prop :=
  ∀ x t, ψ (elapsed φ b x t) x = φ t x

private theorem clockIntegrable {b : H → ℝ} (hb : Continuous b) (μ : ProbabilityMeasure H) :
    Integrable b (μ : Measure H) :=
  hb.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)

private theorem clockExpIntegrable {b : H → ℝ} (hb : Continuous b) (hp : ∀ x, 0 < b x)
    (μ : ProbabilityMeasure H) :
    Integrable (fun x => Real.exp (Real.log (b x))) (μ : Measure H) := by
  simpa only [Real.exp_log (hp _)] using clockIntegrable hb μ

/-- The second-clock law has density b divided by its old mean. -/
def reweight (b : H → ℝ) (hb : Continuous b) (hp : ∀ x, 0 < b x)
    (μ : ProbabilityMeasure H) : ProbabilityMeasure H :=
  ⟨(μ : Measure H).tilted (fun x => Real.log (b x)),
    isProbabilityMeasure_tilted (clockExpIntegrable hb hp μ)⟩

theorem reweight_density {b : H → ℝ} (hb : Continuous b) (hp : ∀ x, 0 < b x)
    (μ : ProbabilityMeasure H) :
    (reweight b hb hp μ : Measure H) =
      (μ : Measure H).withDensity (fun x => ENNReal.ofReal (b x / ∫ y, b y ∂(μ : Measure H))) := by
  simp only [reweight, Measure.tilted, Real.exp_log (hp _)]
  rfl

theorem integral_reweight {b : H → ℝ} (hb : Continuous b) (hp : ∀ x, 0 < b x)
    (μ : ProbabilityMeasure H) (u : H → ℝ) :
    (∫ x, u x ∂(reweight b hb hp μ : Measure H)) =
    (∫ x, b x * u x ∂(μ : Measure H)) / (∫ x, b x ∂(μ : Measure H)) := by
  change (∫ x, u x ∂(μ : Measure H).tilted _) = _
  rw [integral_tilted]
  simp only [Real.exp_log (hp _), smul_eq_mul]
  rw [← integral_div]
  congr 1
  funext x
  ring

theorem reweight_inverse {b : H → ℝ} (hb : Continuous b) (hp : ∀ x, 0 < b x)
    (μ : ProbabilityMeasure H) :
    reweight (fun x => (b x)⁻¹) (hb.inv₀ fun x => (hp x).ne') (fun x => inv_pos.mpr (hp x))
      (reweight b hb hp μ) = μ := by
  apply ProbabilityMeasure.toMeasure_injective
  change ((μ : Measure H).tilted (fun x => Real.log (b x))).tilted
    (fun x => Real.log (b x)⁻¹) = _
  simpa only [Real.log_inv, Pi.neg_def] using tilted_neg_same (clockExpIntegrable hb hp μ)

theorem clock_mean {b : H → ℝ} (hb : Continuous b) (hp : ∀ x, 0 < b x)
    (μ : ProbabilityMeasure H) (g : H → ℝ) :
    (∫ x, g x / b x ∂(reweight b hb hp μ : Measure H)) =
    (∫ x, g x ∂(μ : Measure H)) / (∫ x, b x ∂(μ : Measure H)) := by
  rw [integral_reweight]
  congr 1
  apply integral_congr_ae
  exact ae_of_all _ fun x => by field_simp [ne_of_gt (hp x)]

omit [CompactSpace H] [MeasurableSpace H] [BorelSpace H] in
private theorem clockSubstitution {φ ψ : Flow ℝ H} {b : H → ℝ} (hb : Continuous b)
    (hmatch : ClocksMatch φ ψ b) (u : H → ℝ) (hu : Continuous u) (x : H) (T : ℝ) :
    (∫ t in 0..T, u (φ t x) * b (φ t x)) =
      ∫ r in 0..elapsed φ b x T, u (ψ r x) := by
  let w := fun t : ℝ => b (φ t x)
  have hw : Continuous w := hb.comp (φ.continuous continuous_id continuous_const)
  have hd (t : ℝ) : HasDerivAt (elapsed φ b x) (w t) t :=
    intervalIntegral.integral_hasDerivAt_right (hw.intervalIntegrable 0 t)
      hw.stronglyMeasurable.stronglyMeasurableAtFilter hw.continuousAt
  have hh := intervalIntegral.integral_comp_mul_deriv (a := 0) (b := T)
    (g := fun r => u (ψ r x)) (fun t _ => hd t) hw.continuousOn
    (hu.comp (ψ.continuous continuous_id continuous_const))
  have hzero : elapsed φ b x 0 = 0 := by simp [elapsed]
  simpa only [Function.comp_apply, hmatch x, hzero, w] using hh

omit [CompactSpace H] [MeasurableSpace H] [BorelSpace H] in
private theorem clockSegmentDefect {φ ψ : Flow ℝ H} {b : H → ℝ} (hb : Continuous b)
    (hmatch : ClocksMatch φ ψ b) {u : H → ℝ} (hu : Continuous u) (x : H) (s T : ℝ) :
    segmentAction φ (fun y => (u (ψ s y) - u y) * b y) T x =
      segmentAction ψ u s (φ T x) - segmentAction ψ u s x := by
  rw [segmentAction, clockSubstitution hb hmatch (fun y => u (ψ s y) - u y) ((hu.comp (ψ.continuous_toFun s)).sub hu)]
  let B := elapsed φ b x T
  let U := fun r : ℝ => u (ψ r x)
  have hU : Continuous U := hu.comp (ψ.continuous continuous_id continuous_const)
  have hint : ∀ a b, IntervalIntegrable U volume a b := hU.intervalIntegrable
  simp_rw [← ψ.map_add]
  change (∫ r in 0..B, U (s+r) - U r) = _
  rw [intervalIntegral.integral_sub (f := fun r => U (s+r)) (g := U) ((hU.comp (continuous_const.add continuous_id)).intervalIntegrable _ _)
    (hint _ _), intervalIntegral.integral_comp_add_left, add_zero]
  change _ = (∫ t in 0..s, u (ψ t (φ T x))) - ∫ t in 0..s, U t
  rw [← hmatch x T]
  simp_rw [← ψ.map_add]
  change _ = (∫ t in 0..s, U (t+B)) - _
  rw [intervalIntegral.integral_comp_add_right, zero_add]
  have h1 := intervalIntegral.integral_add_adjacent_intervals (hint 0 s) (hint s (s+B))
  have h2 := intervalIntegral.integral_add_adjacent_intervals (hint 0 B) (hint B (s+B))
  linarith

theorem reweight_mem_invariantProbabilities {φ ψ : Flow ℝ H} {b : H → ℝ}
    (hb : Continuous b) (hp : ∀ x, 0 < b x) (hmatch : ClocksMatch φ ψ b)
    (μ : ProbabilityMeasure H) (hμ : μ ∈ invariantProbabilities φ) :
    reweight b hb hp μ ∈ invariantProbabilities ψ := by
  intro s
  let ν := reweight b hb hp μ
  suffices (ν.map (ψ s)).toFiniteMeasure = ν.toFiniteMeasure by
    exact ProbabilityMeasure.toMeasure_injective (congrArg FiniteMeasure.toMeasure this)
  apply FiniteMeasure.ext_of_forall_integral_eq
  intro u
  change (∫ x, u x ∂((ν : Measure H).map (ψ s))) = ∫ x, u x ∂(ν : Measure H)
  rw [integral_map (ψ.continuous_toFun s).aemeasurable u.continuous.aestronglyMeasurable]
  dsimp only [ν]
  rw [integral_reweight, integral_reweight]
  congr 1
  let F := fun y => (u (ψ s y) - u y) * b y
  let h := segmentAction ψ u s
  have hF : Continuous F := ((u.continuous.comp (ψ.continuous_toFun s)).sub u.continuous).mul hb
  have hh : Continuous h := segmentAction_continuous ψ u.toContinuousMap s
  have hz : (∫ x, F x ∂(μ : Measure H)) = 0 := by
    have hmean : (∫ x, segmentAction φ F 1 x ∂(μ : Measure H)) = ∫ x, F x ∂(μ : Measure H) :=
      (invariant_segment_integral φ ⟨μ, hμ⟩ (⟨F, hF⟩ : C(H, ℝ)) 1).trans (one_mul _)
    rw [← hmean]
    change (∫ x, segmentAction φ (fun y => (u (ψ s y) - u y) * b y) 1 x ∂(μ : Measure H)) = 0
    simp_rw [clockSegmentDefect hb hmatch u.continuous]
    change (∫ x, h (φ 1 x) - h x ∂(μ : Measure H)) = 0
    rw [integral_sub (f := fun x => h (φ 1 x)) (g := h) (clockIntegrable (hh.comp (φ.continuous_toFun 1)) μ) (clockIntegrable hh μ),
      sub_eq_zero]
    exact integral_invariant_slice φ ⟨μ, hμ⟩ (⟨h, hh⟩ : C(H, ℝ)) 1
  change (∫ x, (u (ψ s x) - u x) * b x ∂(μ : Measure H)) = 0 at hz
  simp_rw [sub_mul, mul_comm _ (b _)] at hz
  rw [integral_sub (f := fun x => b x * u (ψ s x)) (g := fun x => b x * u x)
    (clockIntegrable (hb.mul (u.continuous.comp (ψ.continuous_toFun s))) μ)
    (clockIntegrable (hb.mul u.continuous) μ)] at hz
  exact sub_eq_zero.mp hz

omit [MeasurableSpace H] [BorelSpace H] in
/-- The integrated new clock is an increasing bijection on each entire real orbit. -/
private theorem elapsed_orderIso (φ : Flow ℝ H) (b : H → ℝ) (hb : Continuous b)
    (hp : ∀ x, 0 < b x) (x : H) :
    ∃ B : ℝ ≃o ℝ, (∀ t, B t = elapsed φ b x t) ∧
      ∀ r, HasDerivAt B.symm (b (φ (B.symm r) x))⁻¹ r := by
  let f := elapsed φ b x
  let w := fun t => b (φ t x)
  have hw : Continuous w := hb.comp (φ.continuous continuous_id continuous_const)
  have hd (t : ℝ) : HasDerivAt f (w t) t :=
    intervalIntegral.integral_hasDerivAt_right (hw.intervalIntegrable 0 t)
      hw.stronglyMeasurable.stronglyMeasurableAtFilter hw.continuousAt
  have hdiff : Differentiable ℝ f := fun t => (hd t).differentiableAt
  obtain ⟨p, _, hmin⟩ := isCompact_univ.exists_isMinOn ⟨x, mem_univ x⟩ hb.continuousOn
  have hlin {a c : ℝ} (h : a ≤ c) : b p * (c - a) ≤ f c - f a :=
    mul_sub_le_image_sub_of_le_deriv hdiff (fun t => (hd t).deriv ▸ hmin (mem_univ (φ t x))) h
  have hz : f 0 = 0 := by simp [f, elapsed]
  have ht : Tendsto f atTop atTop := by
    apply tendsto_atTop_mono' atTop _ ((tendsto_const_mul_atTop_of_pos (hp p)).2 tendsto_id)
    filter_upwards [eventually_ge_atTop (0 : ℝ)] with t ht
    simpa only [hz, sub_zero, id_eq] using hlin ht
  have hb' : Tendsto f atBot atBot := by
    apply tendsto_atBot_mono' atBot _ ((tendsto_const_mul_atBot_of_pos (hp p)).2 tendsto_id)
    filter_upwards [eventually_le_atBot (0 : ℝ)] with t ht
    have := hlin ht
    rw [hz] at this
    change f t ≤ b p * t
    linarith
  have hm := strictMono_of_hasDerivAt_pos hd (fun t => hp (φ t x))
  let B := hm.orderIsoOfSurjective f (hdiff.continuous.surjective ht hb')
  refine ⟨B, fun _ => rfl, fun r => ?_⟩
  apply HasDerivAt.of_local_left_inverse B.symm.continuous.continuousAt (hd (B.symm r))
    (hp _).ne'
  exact Eventually.of_forall B.apply_symm_apply

omit [MeasurableSpace H] [BorelSpace H] in
theorem ClocksMatch.reverse {φ ψ : Flow ℝ H} {b : H → ℝ}
    (hb : Continuous b) (hp : ∀ x, 0 < b x) (hmatch : ClocksMatch φ ψ b) :
    ClocksMatch ψ φ (fun x => (b x)⁻¹) := by
  intro x s
  obtain ⟨B, hB, _⟩ := elapsed_orderIso φ b hb hp x
  obtain ⟨T, rfl⟩ : ∃ t, elapsed φ b x t = s := ⟨B.symm s, (hB _).symm.trans (B.apply_symm_apply s)⟩
  have hi := clockSubstitution hb hmatch (fun y => (b y)⁻¹)
    (hb.inv₀ fun y => (hp y).ne') x T
  simp only [inv_mul_cancel₀ (hp _).ne', intervalIntegral.integral_const, sub_zero,
    smul_eq_mul, mul_one] at hi
  change φ (∫ r in 0..elapsed φ b x T, (b (ψ r x))⁻¹) x = _
  rw [← hi, hmatch x T]

/-- The normalized clock change, in both directions, for the same physical orbits. -/
def invariantClockEquiv {φ ψ : Flow ℝ H} {b : H → ℝ}
    (hb : Continuous b) (hp : ∀ x, 0 < b x) (hmatch : ClocksMatch φ ψ b) :
    invariantProbabilities φ ≃ invariantProbabilities ψ where
  toFun μ := ⟨_, reweight_mem_invariantProbabilities hb hp hmatch μ.1 μ.2⟩
  invFun ν := ⟨_, reweight_mem_invariantProbabilities (hb.inv₀ fun x => (hp x).ne')
    (fun x => inv_pos.mpr (hp x)) (hmatch.reverse hb hp) ν.1 ν.2⟩
  left_inv μ := Subtype.ext (reweight_inverse hb hp μ.1)
  right_inv ν := by
    apply Subtype.ext
    simpa only [Pi.inv_apply, inv_inv] using reweight_inverse (hb.inv₀ fun x => (hp x).ne')
      (fun x => inv_pos.mpr (hp x)) ν.1

omit [MeasurableSpace H] [BorelSpace H] [CompactSpace H] in
/-- In either time direction a segment's raw integral uses the corresponding physical endpoint. -/
theorem segmentAction_rescale {φ ψ : Flow ℝ H} {b g : H → ℝ} (hb : Continuous b)
    (hp : ∀ x, 0 < b x) (hg : Continuous g) (hmatch : ClocksMatch φ ψ b) (x : H) (t : ℝ) :
    segmentAction ψ (fun y => g y / b y) (elapsed φ b x t) x = segmentAction φ g t x := by
  have heq := clockSubstitution hb hmatch (fun y => g y / b y)
    (hg.div hb fun y => (hp y).ne') x t
  simpa only [segmentAction, div_mul_cancel₀ _ (hp _).ne'] using heq.symm

variable [ChartedSpace (EuclideanSpace ℝ (Fin 3)) H] [IsManifold (𝓡 3) ∞ H]

/-- In three dimensions a nonzero top form distinguishes vectors by contraction. -/
private theorem three_form_separates {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (e : Module.Basis (Fin 3) ℝ E) (vol : E [⋀^Fin 3]→L[ℝ] ℝ) (hvol : vol e ≠ 0)
    {v w : E} (h : ∀ u z : E, vol ![v,u,z] = vol ![w,u,z]) : v = w := by
  classical
  have hd (u z : E) : e.det ![v,u,z] = e.det ![w,u,z] := by
    have he := h u z
    change vol.toAlternatingMap ![v,u,z] = vol.toAlternatingMap ![w,u,z] at he
    rw [vol.toAlternatingMap.eq_smul_basis_det e] at he
    exact mul_left_cancel₀ hvol he
  have h0 := hd (e 1) (e 2)
  have h1 := hd (e 0) (e 2)
  have h2 := hd (e 0) (e 1)
  simp [Module.Basis.det_apply, Matrix.det_fin_three, Module.Basis.toMatrix_apply] at h0 h1 h2
  apply e.repr.injective
  ext i
  fin_cases i <;> assumption

/-- Rescale the outward volume by a smooth positive factor and take the complete flow
of the resulting characteristic field on the same compact boundary. -/
def rescaledBoundary (D : PhysicalBoundary H) (b : C^∞⟮𝓡 3, H; ℝ⟯) (hp : ∀ x, 0 < b x) :
    PhysicalBoundary H := by
  let V : ContMDiffSection (𝓡 3) (EuclideanSpace ℝ (Fin 3)) ∞ (TangentSpace (𝓡 3) : H → Type _) :=
    ⟨fun x => (b x)⁻¹ • D.field x, (b.contMDiff.inv₀ fun x => (hp x).ne').smul_section D.field.contMDiff⟩
  let v : DifferentialForm (𝓡 3) H 3 :=
    ⟨fun x => b x • D.vol x, b.contMDiff.smul_section D.vol.contMDiff⟩
  have hs : IsCompact (tsupport V.toFun) := (isClosed_tsupport _).isCompact
  let complete := exists_globalIntegralCurve_of_compactSupport V V.contMDiff hs
  have smooth := contMDiff_globalFlow_joint_of_compactSupport V V.contMDiff hs
  let ψ : Flow ℝ H :=
    { toFun := fun t x => curveAt V complete x t
      cont' := smooth.continuous
      map_add' := fun s t x => (add_comm s t) ▸ curveAt_add V (V.contMDiff.of_le (by simp)) complete x t s
      map_zero' := fun x => curveAt_zero V complete x }
  refine {
    outward := D.outward
    primitive := D.primitive
    vol := v
    field := V
    flow := ψ
    smooth_flow := smooth
    orbit := fun x => curveAt_integralCurve V complete x
    vol_pos := ?_
    field_ne_zero := ?_
    clock := ?_ }
  · intro x e he
    exact mul_pos (hp x) (D.vol_pos x e he)
  · intro x
    exact smul_ne_zero (inv_ne_zero (hp x).ne') (D.field_ne_zero x)
  · intro x u z
    change b x * (D.vol x).toAlternatingMap ![(b x)⁻¹ • D.field x, u,z] = _
    rw [(D.vol x).toAlternatingMap.map_vecCons_smul ![u,z]]
    change b x * ((b x)⁻¹ * ((D.vol x) ![D.field x,u,z] : ℝ)) = _
    rw [mul_inv_cancel_left₀ (hp x).ne']
    exact D.clock x u z

omit [MeasurableSpace H] [BorelSpace H] in
/-- The rescaled data preserve the outward orientation and the actual boundary primitive. -/
theorem rescaledBoundary_data (D : PhysicalBoundary H) (b : C^∞⟮𝓡 3, H; ℝ⟯) (hp : ∀ x, 0 < b x) :
    (rescaledBoundary D b hp).outward = D.outward ∧ (rescaledBoundary D b hp).primitive = D.primitive ∧
    (∀ x, (rescaledBoundary D b hp).vol x = b x • D.vol x) ∧
    ∀ x, (rescaledBoundary D b hp).field x = (b x)⁻¹ • D.field x :=
  ⟨rfl, rfl, fun _ => rfl, fun _ => rfl⟩

omit [CompactSpace H] [MeasurableSpace H] [BorelSpace H] in
/-- For the same primitive, positive volume rescaling divides the characteristic field by b. -/
theorem field_eq_smul_of_volume (D D' : PhysicalBoundary H) (b : H → ℝ)
    (hprim : D'.primitive = D.primitive) (hvol : ∀ x, D'.vol x = b x • D.vol x) (x : H) :
    D.field x = b x • D'.field x := by
  let e₀ : Module.Basis (Fin 3) ℝ (TangentSpace (𝓡 3) x) :=
    (EuclideanSpace.basisFun (Fin 3) ℝ).toBasis
  let e := e₀.adjustToOrientation (D.outward x)
  apply three_form_separates e (D.vol x) (D.vol_pos x e (e₀.orientation_adjustToOrientation _)).ne'
  intro u z
  calc
    _ = DifferentialForm.exteriorDerivative D.primitive x ![u,z] := D.clock x u z
    _ = D'.vol x ![D'.field x,u,z] := hprim ▸ (D'.clock x u z).symm
    _ = _ := by
      rw [hvol]
      exact ((D.vol x).toAlternatingMap.map_vecCons_smul ![u,z] (b x) (D'.field x)).symm

omit [MeasurableSpace H] [BorelSpace H] in
/-- Identifying the rescaled fields identifies the two physical flows at corresponding times. -/
theorem clocksMatch_of_fields (D D' : PhysicalBoundary H) (b : H → ℝ) (hb : Continuous b)
    (hp : ∀ x, 0 < b x) (hfield : ∀ x, D.field x = b x • D'.field x) :
    ClocksMatch D.flow D'.flow b := by
  intro x t
  obtain ⟨B, hB, hI⟩ := elapsed_orderIso D.flow b hb hp x
  have h0 : B 0 = 0 := by simp [hB, elapsed]
  let γ (r : ℝ) := D.flow (B.symm r) x
  have hγ : IsMIntegralCurve (I := 𝓡 3) γ D'.field := by
    intro r
    have hc := (D.orbit x (B.symm r)).comp r (hI r).hasFDerivAt.hasMFDerivAt
    apply hc.congr_mfderiv
    apply ContinuousLinearMap.ext
    intro a
    let ar : ℝ := a
    change (ar * (b (D.flow (B.symm r) x))⁻¹) • D.field (D.flow (B.symm r) x) =
      ar • D'.field (D.flow (B.symm r) x)
    rw [hfield, smul_smul, mul_assoc, inv_mul_cancel₀ (hp _).ne', mul_one]
  have hi : B.symm 0 = 0 := B.injective (by rw [B.apply_symm_apply, h0])
  have heq : γ = fun r => D'.flow r x :=
    Analysis.ODE.integralCurve_eq_of_agree_zero D'.field (D'.field.contMDiff.of_le (by simp))
      hγ (D'.orbit x) (by simp [γ, hi, Flow.map_zero_apply])
  simpa only [γ, B.symm_apply_apply, ← hB] using (congrFun heq (B t)).symm

omit [MeasurableSpace H] [BorelSpace H] in
/-- Geometric application with the same primitive and the rescaled physical volume. -/
theorem clocksMatch_of_volume (D D' : PhysicalBoundary H) (b : H → ℝ) (hb : Continuous b)
    (hp : ∀ x, 0 < b x) (hprim : D'.primitive = D.primitive)
    (hvol : ∀ x, D'.vol x = b x • D.vol x) : ClocksMatch D.flow D'.flow b :=
  clocksMatch_of_fields D D' b hb hp (field_eq_smul_of_volume D D' b hprim hvol)



omit [MeasurableSpace H] [BorelSpace H] [CompactSpace H] in
/-- Rescaling the actual vector field divides the observable in the unchanged primitive. -/
theorem observable_rescale (D D' : PhysicalBoundary H) {b : H → ℝ} (hp : ∀ x, 0 < b x)
    (hα : D'.primitive = D.primitive) (hfield : ∀ x, D.field x = b x • D'.field x)
    (x : H) : observable D' x = observable D x / b x := by
  apply (eq_div_iff (hp x).ne').mpr
  rw [observable, observable, hα, hfield]
  have heq : (fun _ : Fin 1 => b x • D'.field x) =
      Function.update (fun _ : Fin 1 => D'.field x) 0 (b x • D'.field x) := by
    funext i; fin_cases i; simp
  rw [heq, ContinuousAlternatingMap.map_update_smul]
  simp [mul_comm]

theorem integral_clockEquiv (D D' : PhysicalBoundary H) {b : H → ℝ}
    (hb : Continuous b) (hp : ∀ x, 0 < b x) (hα : D'.primitive = D.primitive)
    (hfield : ∀ x, D.field x = b x • D'.field x) (hmatch : ClocksMatch D.flow D'.flow b)
    (μ : invariantProbabilities D.flow) :
    (∫ x, observable D' x ∂((invariantClockEquiv hb hp hmatch μ).val : Measure H)) =
      (∫ x, observable D x ∂(μ.val : Measure H)) / ∫ x, b x ∂(μ.val : Measure H) := by
  simp_rw [observable_rescale D D' hp hα hfield]
  exact clock_mean hb hp μ.val (observable D)

theorem leastAction_rescale (D D' : PhysicalBoundary H) {b : H → ℝ}
    (hb : Continuous b) (hp : ∀ x, 0 < b x) (hα : D'.primitive = D.primitive)
    (hfield : ∀ x, D.field x = b x • D'.field x) (hmatch : ClocksMatch D.flow D'.flow b) :
    leastAction D' = ⨅ μ : invariantProbabilities D.flow,
      (∫ x, observable D x ∂(μ.val : Measure H)) / ∫ x, b x ∂(μ.val : Measure H) := by
  let e := invariantClockEquiv hb hp hmatch
  simp_rw [← integral_clockEquiv D D' hb hp hα hfield hmatch]
  exact (e.surjective.iInf_comp (fun ν => ∫ x, observable D' x ∂(ν.val : Measure H))).symm

theorem allInvariantMeans_pos_rescale_iff (D D' : PhysicalBoundary H) {b : H → ℝ}
    (hb : Continuous b) (hp : ∀ x, 0 < b x) (hα : D'.primitive = D.primitive)
    (hfield : ∀ x, D.field x = b x • D'.field x) (hmatch : ClocksMatch D.flow D'.flow b) :
    (∀ ν : invariantProbabilities D'.flow, 0 < ∫ x, observable D' x ∂(ν.val : Measure H)) ↔
      ∀ μ : invariantProbabilities D.flow, 0 < ∫ x, observable D x ∂(μ.val : Measure H) := by
  let e := invariantClockEquiv hb hp hmatch
  refine (e.surjective.forall (p := fun ν => 0 < ∫ x, observable D' x ∂(ν.val : Measure H))).trans ?_
  apply forall_congr'
  intro μ
  rw [integral_clockEquiv D D' hb hp hα hfield hmatch]
  have hmean : 0 < ∫ x, b x ∂(μ.val : Measure H) := by
    simpa only [Real.exp_log (hp _)] using integral_exp_pos (clockExpIntegrable hb hp μ.val)
  exact div_pos_iff_of_pos_right hmean

end SmoothPoincare.MasterTwo.BoundaryAction
