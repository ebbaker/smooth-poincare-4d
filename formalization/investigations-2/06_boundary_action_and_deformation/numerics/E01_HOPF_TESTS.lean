import SmoothPoincare.MasterTwo.BoundaryAction
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-! # E01 exact Hopf action and clock tests

Prepared for Edward B. Baker III, 30 November 2026, America/New_York, with OpenAI
Codex assistance. Actual serving model and effort unavailable. Input checkout
06ad1b0, Lean v4.35.0-rc3, mathlib c55e6e7, DifferentialGeometry 788efe9.
The unit sphere is the subset of two real coordinate planes of total squared radius
one. Rotation, primitive evaluation, the end terms and period measures are checked
in these coordinates. The tests use the clock Q(z) = 2πiz. The outward sign and contraction of the volume are checked in coordinates.
Invariant laws use the real flow on the unit-sphere subtype.
-/

noncomputable section

open MeasureTheory Real SmoothPoincare.MasterTwo.BoundaryAction

namespace SmoothPoincare.MasterTwo.BoundaryAction.HopfTests

theorem constant_common_time {H : Type*} [TopologicalSpace H] [Nonempty H] (φ : Flow ℝ H)
    (c : ℝ) : (∃ T : ℝ, 0 < T ∧ ∀ x, 0 < segmentAction φ (fun _ => c) T x) ↔ 0 < c := by
  simp only [segmentAction_const, forall_const]
  exact ⟨fun ⟨T, hT, h⟩ => (mul_pos_iff_of_pos_left hT).mp h,
    fun h => ⟨1, zero_lt_one, by simpa using h⟩⟩

example {H : Type*} [TopologicalSpace H] [Nonempty H] (φ : Flow ℝ H) :
    ¬ ∃ T : ℝ, 0 < T ∧ ∀ x, 0 < segmentAction φ (fun _ => 0) T x := by
  simp [constant_common_time]

theorem constant_weightedGauge {H : Type*} [TopologicalSpace H] (φ : Flow ℝ H)
    (c T : ℝ) (hT : 0 < T) (x : H) : weightedGauge φ (fun _ => c) T x = c*T/2 := by
  unfold weightedGauge
  rw [intervalIntegral.integral_mul_const, intervalIntegral.integral_sub
    (f := fun _ : ℝ => T) (g := fun x : ℝ => x) intervalIntegrable_const (continuous_id.intervalIntegrable 0 T)]
  simp only [intervalIntegral.integral_const, sub_zero, smul_eq_mul, integral_id]
  field_simp
  ring

abbrev Plane := ℝ × ℝ
abbrev Ambient := Plane × Plane

private def sqNorm (p : Plane) : ℝ := p.1^2+p.2^2
def UnitSphere (z : Ambient) : Prop := sqNorm z.1 + sqNorm z.2 = 1
private def rotate (a : ℝ) (p : Plane) : Plane :=
  (cos a*p.1 - sin a*p.2, sin a*p.1 + cos a*p.2)
def hopf (t : ℝ) (z : Ambient) : Ambient := (rotate (2*π*t) z.1, rotate (2*π*t) z.2)

private theorem rotate_sqNorm (a : ℝ) (p : Plane) : sqNorm (rotate a p) = sqNorm p := by
  dsimp [sqNorm,rotate]
  linear_combination (p.1^2+p.2^2) * sin_sq_add_cos_sq a

theorem sphere_preserved (z : Ambient) (hz : UnitSphere z) (t : ℝ) : UnitSphere (hopf t z) := by
  simpa only [UnitSphere, hopf, rotate_sqNorm] using hz

private def field (z : Ambient) : Ambient :=
  ((-(2*π)*z.1.2, 2*π*z.1.1), (-(2*π)*z.2.2, 2*π*z.2.1))
private def primitive (z w : Ambient) : ℝ :=
  (z.1.1*w.1.2 - z.1.2*w.1.1 + z.2.1*w.2.2 - z.2.2*w.2.1)/2

theorem primitive_field (z : Ambient) (hz : UnitSphere z) : primitive z (field z) = π := by
  dsimp [primitive, field]
  dsimp [UnitSphere,sqNorm] at hz
  linear_combination π * hz

private def gauge (z : Ambient) := -z.1.2
def changedObservable (z : Ambient) := π - (field z).1.2

private theorem gauge_orbit_derivative (t : ℝ) (z : Ambient) :
    HasDerivAt (fun r => gauge (hopf r z)) (-(field (hopf t z)).1.2) t := by
  have ht := (hasDerivAt_id t).const_mul (2*π)
  have h := ((ht.sin.mul_const z.1.1).add (ht.cos.mul_const z.1.2)).neg
  convert h using 1
  · rfl
  · dsimp [gauge, hopf, field, rotate]
    ring

theorem raw_action (T : ℝ) (z : Ambient) :
    (∫ t in 0..T, changedObservable (hopf t z)) = π*T + gauge (hopf T z) - gauge z := by
  have hd (t : ℝ) : HasDerivAt (fun r => π*r + gauge (hopf r z))
      (changedObservable (hopf t z)) t := by
    convert ((hasDerivAt_id t).const_mul π).add (gauge_orbit_derivative t z) using 1
    · rfl
    · simp [changedObservable, sub_eq_add_neg]
  have hc : Continuous (fun t => changedObservable (hopf t z)) := by
    unfold changedObservable hopf rotate field
    fun_prop
  simpa [hopf, rotate, gauge] using intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun t _ => hd t) (hc.intervalIntegrable 0 T)

theorem hopf_one (z : Ambient) : hopf 1 z = z := by simp [hopf, rotate]
private def start : Ambient := ((1,0),(0,0))

theorem quarter_action :
    (∫ t in 0..(1/4:ℝ), changedObservable (hopf t start)) = π/4-1 ∧ π/4-1 < 0 := by
  constructor
  · rw [raw_action]
    norm_num [hopf, rotate, gauge, start, show (2*π*(1/4):ℝ) = π/2 by ring]
    ring
  · linarith [pi_lt_four]

theorem full_action (z : Ambient) (hz : UnitSphere z) :
    (∫ t in 0..1, changedObservable (hopf t z)) = primitive z (field z) := by
  rw [primitive_field z hz, raw_action, hopf_one]
  ring

theorem dirac_time_test :
    (Measure.dirac start).map (hopf 1) = Measure.dirac start ∧
    (Measure.dirac start).map (hopf (1/4)) ≠ Measure.dirac start ∧
    (∫ z, changedObservable z ∂Measure.dirac start) = -π := by
  simp only [Measure.map_dirac, hopf_one, integral_dirac]
  refine ⟨trivial, ?_, ?_⟩
  · intro h
    have hh := congrArg (fun μ : Measure Ambient => ∫ z, z.1.1 ∂μ) h
    simp only [integral_dirac, hopf, rotate, start, show (2*π*(1/4):ℝ) = π/2 by ring,
      cos_pi_div_two, sin_pi_div_two] at hh
    norm_num at hh
  · dsimp [changedObservable,field,start]
    ring

/-- Every invariant law on the sphere has the same changed-primitive mean.
The half turn negates the first real coordinate; its mean therefore vanishes. -/
theorem invariant_action (μ : Measure Ambient) [IsProbabilityMeasure μ]
    (hunit : ∀ᵐ z ∂μ, UnitSphere z) (hinv : ∀ t : ℝ, μ.map (hopf t) = μ) :
    (∫ z, changedObservable z ∂μ) = π := by
  let f : Ambient → ℝ := fun z => z.1.1
  have hfc : Continuous f := continuous_fst.comp continuous_fst
  have hf : Integrable f μ := (integrable_const (1 : ℝ)).mono' hfc.aestronglyMeasurable (by
    filter_upwards [hunit] with z hz
    dsimp [UnitSphere, sqNorm] at hz
    change ‖z.1.1‖ ≤ 1
    rw [Real.norm_eq_abs, abs_le]
    constructor <;> nlinarith [sq_nonneg z.1.2, sq_nonneg z.2.1, sq_nonneg z.2.2])
  have hc : Continuous (hopf (1/2)) := by
    unfold hopf rotate; fun_prop
  have hneg (z : Ambient) : f (hopf (1/2) z) = -f z := by
    simp only [f, hopf, rotate, show (2*π*(1/2):ℝ) = π by ring, cos_pi, sin_pi, neg_one_mul, zero_mul, sub_zero]
  have hz : (∫ z, f z ∂μ) = -(∫ z, f z ∂μ) := calc
    (∫ z, f z ∂μ) = ∫ z, f z ∂μ.map (hopf (1/2)) := by rw [hinv]
    _ = ∫ z, f (hopf (1/2) z) ∂μ := integral_map hc.aemeasurable hfc.aestronglyMeasurable
    _ = _ := by simp only [hneg, integral_neg]
  change (∫ z, π - (2*π) * f z ∂μ) = π
  rw [integral_sub (f := fun _ => π) (g := fun z => (2*π)*f z) (integrable_const _) (hf.const_mul _),
    integral_const_mul, integral_const]
  simp [show (∫ z, f z ∂μ) = 0 by linarith]

/-- Old uniform physical time on the orbit of (1,0); the old period is one. -/
def mean (f : ℝ → ℝ) : ℝ := ∫ t in 0..1, f t
def firstReal (t : ℝ) : ℝ := (hopf t start).1.1
def factor (t : ℝ) : ℝ := 2+firstReal t
def newMean (f : ℝ → ℝ) : ℝ := mean (fun t => factor t * f t) / mean factor

private theorem firstReal_eq (t : ℝ) : firstReal t = cos (t*(2*π)) := by
  simp [firstReal, hopf, rotate, start, mul_comm t]

private theorem mean_firstReal : mean firstReal = 0 := by
  simp only [mean, firstReal_eq, intervalIntegral.integral_comp_mul_right _ (by positivity : 2*π ≠ 0),
    zero_mul, one_mul, integral_cos, sin_two_pi, sin_zero, sub_zero, smul_zero]

private theorem mean_firstReal_sq : mean (fun t => (firstReal t)^2) = 1/2 := by
  simp only [mean, firstReal_eq]
  rw [intervalIntegral.integral_comp_mul_right (fun u => cos u ^ 2) (by positivity : 2*π ≠ 0)]
  simp only [zero_mul, one_mul, integral_cos_sq, sin_two_pi, sin_zero, mul_zero, sub_zero,
    zero_add, smul_eq_mul]
  field_simp

private theorem continuous_firstReal : Continuous firstReal := by
  rw [funext firstReal_eq]
  fun_prop
private theorem factor_pos (t : ℝ) : 0 < factor t := by
  rw [factor, firstReal_eq]
  linarith [neg_one_le_cos (t*(2*π))]

theorem clock_mass : mean factor = 2 := by
  unfold factor mean
  rw [intervalIntegral.integral_add (f := fun _ => (2 : ℝ))
    intervalIntegrable_const (continuous_firstReal.intervalIntegrable 0 1)]
  simpa [mean] using congrArg (fun a : ℝ => 2+a) mean_firstReal

theorem reweighted_firstReal : newMean firstReal = 1/4 := by
  have h (t : ℝ) : factor t * firstReal t = 2*firstReal t+(firstReal t)^2 := by
    rw [factor]; ring
  rw [newMean, clock_mass]
  simp only [h, mean]
  rw [intervalIntegral.integral_add (f := fun t => 2*firstReal t) (g := fun t => (firstReal t)^2)
    ((continuous_const.mul continuous_firstReal).intervalIntegrable 0 1)
    ((continuous_firstReal.pow 2).intervalIntegrable 0 1), intervalIntegral.integral_const_mul]
  change (2*mean firstReal + mean (fun t => firstReal t ^2))/2 = 1/4
  rw [mean_firstReal, mean_firstReal_sq]
  norm_num

theorem reweighted_action :
    mean (fun t => factor t * (π/factor t)) = π ∧ newMean (fun t => π/factor t) = π/2 := by
  have h (t : ℝ) : factor t * (π/factor t) = π := by field_simp [(factor_pos t).ne']
  simp only [newMean, h, clock_mass]
  simp [mean]

theorem clock_inverse (f : ℝ → ℝ) :
    newMean (fun t => f t / factor t) / newMean (fun t => 1 / factor t) = mean f := by
  have hf (t : ℝ) : factor t * (f t/factor t) = f t := by field_simp [(factor_pos t).ne']
  have h₁ (t : ℝ) : factor t * (1/factor t) = 1 := by field_simp [(factor_pos t).ne']
  simp only [newMean, hf, h₁, clock_mass]
  simp [mean]

theorem constant_double_clock :
    mean (fun _ => 2) = 2 ∧ (∫ _s in (0:ℝ)..2, π/2) = π ∧ π/2 > 0 := by
  simp [mean, pi_pos]

/-- The Hopf circle action on the unit sphere with its actual one-period clock. -/
def sphereFlow : Flow ℝ {z : Ambient // UnitSphere z} where
  toFun t z := ⟨hopf t z.val, sphere_preserved z.val z.property t⟩
  cont' := by
    apply Continuous.subtype_mk
    change Continuous (fun p : ℝ × {z : Ambient // UnitSphere z} => hopf p.1 p.2.val)
    unfold hopf rotate
    fun_prop
  map_zero' z := Subtype.ext (by simp [hopf, rotate])
  map_add' s t z := by
    apply Subtype.ext
    change hopf (s+t) z.val = hopf s (hopf t z.val)
    ext <;> simp only [hopf, rotate, mul_add, cos_add, sin_add] <;> ring

theorem sphere_full_action (z : {z : Ambient // UnitSphere z}) :
    segmentAction sphereFlow (fun y => changedObservable y.val) 1 z = π :=
  (full_action z.val z.property).trans (primitive_field z.val z.property)

/-- Pushforward by the inclusion identifies a law of this actual flow with a
sphere-supported law in the coordinate calculation. -/
theorem sphereFlow_mean (μ : invariantProbabilities sphereFlow) :
    (∫ z, changedObservable z.val ∂(μ.val : Measure {z : Ambient // UnitSphere z})) = π := by
  let ν := (μ.val : Measure {z : Ambient // UnitSphere z}).map Subtype.val
  have hunit : ∀ᵐ z ∂ν, UnitSphere z := by
    apply (ae_map_iff measurable_subtype_coe.aemeasurable ?_).mpr
    · exact ae_of_all _ fun z => z.property
    · change MeasurableSet {z : Ambient | sqNorm z.1 + sqNorm z.2 = 1}
      exact (isClosed_eq (by unfold sqNorm; fun_prop) continuous_const).measurableSet
  have hm (t : ℝ) : Measurable (hopf t) := by unfold hopf rotate; fun_prop
  have hinv (t : ℝ) : ν.map (hopf t) = ν := by
    have heq := congrArg ProbabilityMeasure.toMeasure (μ.property t)
    change (μ.val : Measure {z : Ambient // UnitSphere z}).map (sphereFlow t) = μ.val at heq
    unfold ν
    rw [Measure.map_map (hm t) measurable_subtype_coe]
    change (μ.val : Measure {z : Ambient // UnitSphere z}).map (Subtype.val ∘ sphereFlow t) = _
    rw [← Measure.map_map measurable_subtype_coe (sphereFlow.continuous_toFun t).measurable, heq]
  let : IsProbabilityMeasure ν := by dsimp [ν]; infer_instance
  have h := invariant_action ν hunit hinv
  have hc : Continuous changedObservable := by unfold changedObservable field; fun_prop
  dsimp only [ν] at h
  rwa [
    integral_map measurable_subtype_coe.aemeasurable hc.aestronglyMeasurable] at h

/-- Euclidean orthogonality to the radial normal, the tangent condition on the unit sphere. -/
def radialPairing (z u : Ambient) : ℝ :=
  z.1.1*u.1.1 + z.1.2*u.1.2 + z.2.1*u.2.1 + z.2.2*u.2.2

/-- The coordinate differential of the radial primitive, dx₁∧dy₁ + dx₂∧dy₂. -/
def standardTwoForm (u w : Ambient) : ℝ :=
  u.1.1*w.1.2 - u.1.2*w.1.1 + u.2.1*w.2.2 - u.2.2*w.2.1

/-- The alternating evaluation of (a ∧ da) / π on three labelled vectors. -/
def hopfVolume (z u w k : Ambient) : ℝ :=
  (primitive z u * standardTwoForm w k - primitive z w * standardTwoForm u k
    + primitive z k * standardTwoForm u w) / π

theorem standardTwoForm_field (z u : Ambient) :
    standardTwoForm (field z) u = -(2*π) * radialPairing z u := by
  unfold standardTwoForm field radialPairing
  ring

/-- Contract the physical field in the first slot, on actual tangent vectors. -/
theorem hopfVolume_contract (z u w : Ambient) (hz : UnitSphere z)
    (hu : radialPairing z u = 0) (hw : radialPairing z w = 0) :
    hopfVolume z (field z) u w = standardTwoForm u w := by
  simp [hopfVolume, primitive_field z hz, standardTwoForm_field, hu, hw, pi_ne_zero]

/-- Ambient coordinates in their complex orientation, (x₁,y₁,x₂,y₂). -/
private def coords (z : Ambient) : Fin 4 → ℝ := ![z.1.1,z.1.2,z.2.1,z.2.2]

/-- On a radial-first positive frame, the boundary volume has the outward sign. -/
theorem hopfVolume_outward (z u w k : Ambient)
    (hframe : 0 < Matrix.det (![coords z, coords u, coords w, coords k] :
      Matrix (Fin 4) (Fin 4) ℝ)) : 0 < hopfVolume z u w k := by
  have he : hopfVolume z u w k * (2*π) =
      Matrix.det (![coords z, coords u, coords w, coords k] : Matrix (Fin 4) (Fin 4) ℝ) := by
    rw [Matrix.det_succ_row_zero (n := 3) (![coords z, coords u, coords w, coords k] : Matrix (Fin 4) (Fin 4) ℝ)]
    simp [Fin.sum_univ_succ, Matrix.det_fin_three, Matrix.submatrix, Fin.succAbove,
      coords, hopfVolume, primitive, standardTwoForm]
    field_simp [Real.pi_ne_zero]
    ring
  exact pos_of_mul_pos_left (he.symm ▸ hframe) (by positivity)

/-- The actual initial point of the marked coordinate orbit. -/
def sphereStart : {z : Ambient // UnitSphere z} :=
  ⟨start, by norm_num [start, UnitSphere, sqNorm]⟩

theorem sphere_quarter_action :
    segmentAction sphereFlow (fun y => changedObservable y.val) (1/4) sphereStart = π/4-1 ∧
      segmentAction sphereFlow (fun y => changedObservable y.val) (1/4) sphereStart < 0 :=
  ⟨quarter_action.1, quarter_action.1.trans_lt quarter_action.2⟩

/-- The unit-sphere Dirac law distinguishes a full-period sample from a quarter-period sample. -/
theorem sphere_dirac_time_test :
    let ν : ProbabilityMeasure {z : Ambient // UnitSphere z} :=
      ⟨Measure.dirac sphereStart, inferInstance⟩
    ν.map (sphereFlow 1) = ν ∧ ν.map (sphereFlow (1/4)) ≠ ν ∧
      (∫ z, changedObservable z.val ∂(ν : Measure {z : Ambient // UnitSphere z})) = -π := by
  dsimp only
  constructor
  · apply ProbabilityMeasure.toMeasure_injective
    change (Measure.dirac sphereStart).map (sphereFlow 1) = Measure.dirac sphereStart
    rw [Measure.map_dirac]
    have hs : sphereFlow 1 sphereStart = sphereStart := Subtype.ext (hopf_one _)
    rw [hs]
  constructor
  · intro he
    have hm := congrArg ProbabilityMeasure.toMeasure he
    change (Measure.dirac sphereStart).map (sphereFlow (1/4)) = Measure.dirac sphereStart at hm
    rw [Measure.map_dirac] at hm
    have h := congrArg (fun μ : Measure {z : Ambient // UnitSphere z} => ∫ z, z.val.1.1 ∂μ) hm
    simp only [integral_dirac] at h
    change (hopf (1/4) start).1.1 = start.1.1 at h
    norm_num [hopf, rotate, start, show (2*π*(1/4):ℝ) = π/2 by ring] at h
  · change (∫ z, changedObservable z.val ∂Measure.dirac sphereStart) = _
    rw [integral_dirac]
    change changedObservable start = _
    dsimp [changedObservable, field, start]
    ring

open scoped Manifold ContDiff

/-- A pure smooth coboundary has zero invariant mean, and zero raw action at a return. -/
theorem pure_coboundary_control {H : Type*} [MetricSpace H] [CompactSpace H]
    [MeasurableSpace H] [BorelSpace H] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) H]
    [IsManifold (𝓡 3) ∞ H] (D : PhysicalBoundary H) (f : C^∞⟮𝓡 3, H; ℝ⟯)
    (μ : invariantProbabilities D.flow) (T : ℝ) (x : H) (hclose : D.flow T x = x) :
    (∫ y, generator D f y ∂(μ.val : Measure H)) = 0 ∧ segmentAction D.flow (generator D f) T x = 0 :=
  ⟨integral_generator_zero D f μ, by rw [segmentAction_generator, hclose, sub_self]⟩

/-- A constant observable gives a spatially constant weighted primitive at every positive time. -/
theorem constant_weightedGauge_generator {H : Type*} [TopologicalSpace H]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) H] [IsManifold (𝓡 3) ∞ H]
    (D : PhysicalBoundary H) (c T : ℝ) (hT : 0 < T) (x : H) :
    generator D (weightedGauge D.flow (fun _ => c) T) x = 0 := by
  rw [show weightedGauge D.flow (fun _ => c) T = (fun _ => c*T/2) from
    funext (constant_weightedGauge D.flow c T hT)]
  simp [generator, mfderiv_const]
  rfl

end SmoothPoincare.MasterTwo.BoundaryAction.HopfTests
