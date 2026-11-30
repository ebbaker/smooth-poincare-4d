import SmoothPoincare.MasterTwo.CompactHodgeRowInverse
import SmoothPoincare.MasterTwo.CompactHodgeOscillatory

/-! # The frequency, coordinate coframe and a.e. negative field in the compact chart
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026. Input a3373c7d. -/
noncomputable section
open DifferentialGeometry DifferentialGeometry.Integral.Measure MeasureTheory Metric Set Filter Module
open scoped ContDiff Manifold Topology
namespace SmoothPoincare.MasterTwo
set_option backward.isDefEq.respectTransparency false
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {z p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
local notation "Cov" => (PoleModel →L[ℝ] ℝ)
local notation "cᵢ" => (EuclideanSpace.proj (𝕜 := ℝ) (ι := Fin 4))

omit [IsManifold I ∞ M] in
/-- The coordinate covectors are a basis in the physical cotangent fibre. -/
theorem compactHodge_chartCoframe (C : SmoothPoleChart I M z) {x : PoleModel}
    (hx : x ∈ C.chart.target) :
    ∃ e : Basis (Fin 4) ℝ PoleCovector, ∀ i,
      e i = ((cᵢ i).comp (mfderiv I 𝓘(ℝ, PoleModel) C.chart (C.chart.symm x))).toLinearMap := by
  let D : PoleModel ≃L[ℝ] PoleModel :=
    (C.chart.isLocalDiffeomorphAt _ _ _ (C.chart.map_target hx)).mfderivToContinuousLinearEquiv (by simp)
  let b := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
  refine ⟨b.dualBasis.map D.toLinearEquiv.dualMap,fun i => ?_⟩
  ext v
  change (b.dualBasis i) (D v) = _
  rw [b.dualBasis_apply]
  rfl

/-- In an actual coframe a unit Euclidean direction has a strictly positive
physical squared length. -/
theorem PoleFibreScale.compactHodge_directionNorm_pos (t : PoleFibreScale)
    (e : Basis (Fin 4) ℝ PoleCovector) (θ : PoleModel) (hθ : θ ≠ 0) :
    0 < ∑ i : Fin 4, ∑ j : Fin 4, θ i * θ j * t.dualMetric (e i) (e j) := by
  let ξ := ∑ i : Fin 4, θ i • e i
  have hξ : ξ ≠ 0 := by
    intro h
    apply hθ
    ext i
    have hh := congrArg (e.coord i) h
    simpa [ξ, Basis.coord_apply, Finsupp.single_apply] using hh
  have hh := t.positive ξ hξ
  simp only [ξ, map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply, smul_eq_mul,
    Finset.mul_sum, mul_assoc] at hh ⊢
  convert hh using 1
  congr 1
  funext k
  apply Finset.sum_congr rfl
  intro l _
  rw [t.symmetric (e k) (e l)]

/-- Writing the coframe formula wholly in the smooth primitive chart entries. -/
theorem PoleFibreScale.compactHodge_coframe_formula (t : PoleFibreScale)
    (e : Basis (Fin 4) ℝ PoleCovector) (θ : PoleModel) (hθ : θ ≠ 0)
    (i j : Fin 4) (B : t.negativeForms) :
    let ξ := ∑ n : Fin 4, θ n • e n
    let G : Matrix (Fin 4) (Fin 4) ℝ := fun k l => t.dualMetric (e k) (e l)
    let N := fun n m => t.formMetric (t.normalizedNegativePart (physicalPrincipalWedge (e n) (e m)))
      (t.normalizedNegativePart (physicalPrincipalWedge (e i) (e j)))
    let v := fun m => (∑ n : Fin 4, θ n * N n m) / (∑ k : Fin 4, ∑ n : Fin 4, θ k * θ n * G k n)
    IsUnit G.det ∧ t.formWedge (physicalPrincipalWedge (e i) (e j)) (B : PoleTwoForm) =
      ∑ m, G⁻¹.mulVec v m * t.formWedge (physicalPrincipalWedge ξ (e m)) B := by
  intro ξ G N v
  have he : t.dualMetric ξ ξ = ∑ k : Fin 4, ∑ n : Fin 4, θ k * θ n * G k n := by
    simp only [ξ, G, map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply, smul_eq_mul,
      Finset.mul_sum, mul_assoc]
    apply Finset.sum_congr rfl
    intro k _
    apply Finset.sum_congr rfl
    intro l _
    rw [t.symmetric (e k) (e l)]
  have hp := t.compactHodge_directionNorm_pos e θ hθ
  have hξ : ξ ≠ 0 := by
    intro hz
    change 0 < ∑ k, ∑ n, θ k * θ n * G k n at hp
    rw [← he, hz] at hp
    simp at hp
  have swap (α β : PoleCovector) : physicalPrincipalWedge α β = -(physicalPrincipalWedge β α) := by
    ext a
    simp only [ContinuousAlternatingMap.neg_apply, physicalPrincipalWedge_apply]
    ring
  have hy (m : Fin 4) : compactHodgeRowCoefficient t ξ (e m) (physicalPrincipalWedge (e i) (e j)) = v m := by
    unfold compactHodgeRowCoefficient
    rw [he]
    congr 1
    let Nmap : PoleTwoForm →ₗ[ℝ] PoleTwoForm :=
      (Real.sqrt 2 / 2) • (LinearMap.id - t.formStar.toContinuousLinearMap.toLinearMap)
    let L := (t.formMetric.toContinuousLinearMap.flip (t.normalizedNegativePart (physicalPrincipalWedge (e i) (e j)))).toLinearMap.comp
      (Nmap.comp (-(physicalPrincipalWedge (e m))))
    have hL (a : PoleCovector) : L a = t.formMetric
        (t.normalizedNegativePart (physicalPrincipalWedge a (e m)))
        (t.normalizedNegativePart (physicalPrincipalWedge (e i) (e j))) := by
      rw [swap a]
      rfl
    change _ = ∑ n, θ n * N n m
    rw [← hL]
    change L (∑ n, θ n • e n) = _
    rw [map_sum]
    apply Finset.sum_congr rfl
    intro n _
    rw [map_smul, smul_eq_mul, hL]
  exact (t.compactHodgeFlux_matrixReconstruct hξ e (physicalPrincipalWedge (e i) (e j)) B).imp_right
    (by rw [show (fun m => compactHodgeRowCoefficient t ξ (e m) (physicalPrincipalWedge (e i) (e j))) = v from funext hy]; exact id)

private local instance : MeasurableSpace M := borel _
private local instance : BorelSpace M := ⟨rfl⟩

/-- Transfer any a.e. predicate of the original field to ordinary Lebesgue
measure on the compact chart ball, using positivity of its physical Jacobian. -/
theorem compactHodge_chart_ae [T2Space M] [SigmaCompactSpace M]
    (C : SmoothPoleChart I M z) {R : ℝ} (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target)
    {P : M → Prop} (hP : ∀ᵐ q ∂riemannianVolumeMeasure I M g, P q) :
    ∀ᵐ x ∂volume.restrict (ball (0 : PoleModel) R), P (C.chart.symm x) := by
  let μ := compactPoleBallVolume g C R
  let B : Set PoleModel := ball 0 R
  have hsub := ball_subset_closedBall.trans hR
  have hi : AEMeasurable C.chart.symm μ :=
    ((C.chart.symm.contMDiffOn.continuousOn.mono hsub).aemeasurable (μ := volume) measurableSet_ball)
      |>.mono_ac (withDensity_absolutelyContinuous _ _)
  have hm : ∀ᵐ q ∂Measure.map C.chart.symm μ, P q := by
    rw [compactPoleBallVolume_map g C hR]
    exact ae_restrict_of_ae hP
  have hp' := ae_of_ae_map (p := P) hi hm
  apply Filter.Eventually.filter_mono _ hp'
  apply Measure.AbsolutelyContinuous.ae_le
  apply withDensity_absolutelyContinuous'
  · have hj : ContinuousOn (compactPoleJacobian g C) B :=
      continuousOn_const.mul ((paramDensity_contOn g (C.chart.symm.ofLE (m := 1) (by simp))).mono hsub)
    exact (hj.aemeasurable measurableSet_ball).ennreal_ofReal
  · filter_upwards [ae_restrict_mem (μ := volume) measurableSet_ball] with x hx
    apply ENNReal.ofReal_ne_zero_iff.mpr
    apply mul_pos _ (paramDensity_pos g (C.chart.symm.ofLE (m := 1) (by simp)) (hsub hx))
    let : MeasurableSpace PoleModel := borel _
    let : BorelSpace PoleModel := ⟨rfl⟩
    exact_mod_cast Measure.addHaarScalarFactor_pos_of_isAddHaarMeasure (modelHaar (E := PoleModel)) volume

end SmoothPoincare.MasterTwo
