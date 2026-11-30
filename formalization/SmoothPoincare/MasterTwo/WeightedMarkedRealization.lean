import SmoothPoincare.MasterTwo.WeightedMarkedNormTransport
import SmoothPoincare.MasterTwo.WeightedMarkedTargetNorm
import SmoothPoincare.MasterTwo.WeightedMarkedDifferential
import SmoothPoincare.MasterTwo.WeightedMarkedFredholm
import SmoothPoincare.MasterTwo.WeightedMarkedCylinderIntegral

/-! # The completed marked operator in the weighted product norms
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
The source and target retain the full spaces of smooth compactly supported
tests on the puncture, with matching data on the overlap. -/
noncomputable section
open Bundle DifferentialGeometry MeasureTheory Filter Set Metric
open scoped Manifold ContDiff Topology ENNReal

namespace SmoothPoincare.MasterTwo
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T2Space M] [I.Boundaryless]
  [T2Space (TangentBundle I M)] {p : M} {g : SmoothRiemannianMetric I M}
  {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}

theorem MarkedCartesianAtlas.existsTargetProductNorm (A : MarkedCartesianAtlas C e g)
    (d : RiemannianHodgeContract I g ν p s) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) (δ : ℝ) :
    ∃ N : OverlapTestPairing (poleGaugeTargetPairing I d e δ),
      IsMarkedProductNorm A N (markedTargetEndPairing d A δ) := by
  obtain ⟨_, _, hρ⟩ := markedGaugeCoefficient_bounds g C F hn ho 0 0
  apply A.existsProductNorm _ _ (K := 4) (by norm_num)
  filter_upwards [hρ, markedTargetEndPairing_eventually_compare d A F hn ho,
    Filter.Eventually.comap (eventually_gt_atTop A.R) (fun x : PoleModel => ‖x‖)] with x hr he hx
  have hg := ((contDiffAt_parametricCartesianGram A.param _ (A.source_mem x hx)).congr_of_eventuallyEq
    (A.gram_germ hx).symm).continuousAt
  exact ⟨fun a b => ⟨markedTargetEndPairing_continuousAt d A δ a b hx hg
    (ne_of_gt (lt_of_lt_of_le (by norm_num) hr.1)), markedTargetEndPairing_comm d A δ x a b⟩, he δ⟩

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩

/-- Exact global norm formula on every sufficiently far cut. The product integral
uses the Cartesian surface measure and the unweighted coordinate squared energy J. -/
def HasMarkedCylinderNorm [SigmaCompactSpace (poleOpen p)] {V : Type*} [AddCommGroup V] [Module ℝ V]
    (A : MarkedCartesianAtlas C e g) (P : IntegratedTestPairing (poleOpen p) V) (δ : ℝ)
    (J : V → PoleModel → ℝ) : Prop :=
  ∃ R ≥ A.R, ∀ L ≥ R, ∀ a : V,
    ENNReal.ofReal (‖integratedTestInclusion P (poleGaugeVolume I e g) a‖ ^ 2) =
      (∫⁻ q in (A.param '' {x | L < ‖x‖})ᶜ, ENNReal.ofReal (P.pairing q a a) ∂poleGaugeVolume I e g) +
      ∫⁻ θ : sphere (0 : PoleModel) 1, ∫⁻ z in Ioi (Real.log L),
        ENNReal.ofReal (Real.exp (-(2*δ)*z)) * ENNReal.ofReal (J a (Real.exp z • (θ : PoleModel)))
        ∂volume ∂(volume : Measure PoleModel).toSphere

private theorem hasCylinderNorm [CompactSpace M] [SigmaCompactSpace (poleOpen p)]
    {V : Type*} [AddCommGroup V] [Module ℝ V] (A : MarkedCartesianAtlas C e g)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) (δ : ℝ)
    {P : IntegratedTestPairing (poleOpen p) V} (O : OverlapTestPairing P)
    {B : PoleModel → V →ₗ[ℝ] V →ₗ[ℝ] ℝ} (hO : IsMarkedProductNorm A O B)
    (J : V → PoleModel → ℝ) (hJ : ∀ a x, 0 ≤ J a x)
    (hB : ∀ x, A.R < ‖x‖ → ∀ a, B x a a = MarkedCartesianAtlas.sourceDensity (g := g) (C := C) δ x * J a x) :
    HasMarkedCylinderNorm A O.pairing δ J := by
  obtain ⟨r,hr,hs⟩ := A.integratedTestNormSq_cylinder F hn ho O.pairing
  obtain ⟨r', hf⟩ := eventually_atTop.mp (eventually_comap.mp hO.far_pairing)
  refine ⟨max r r',hr.trans (le_max_left ..),fun L hL a => ?_⟩
  apply hs L ((le_max_left ..).trans hL) δ a (J a) (fun x _ => hJ a x)
  intro x hx
  exact (hf ‖x‖ (((le_max_right ..).trans hL).trans hx.le) x rfl a a).trans
    (hB x ((hr.trans ((le_max_left ..).trans hL)).trans_lt hx) a)

theorem IsMarkedProductNorm.sourceCylinder [CompactSpace M] [SigmaCompactSpace (poleOpen p)]
    {A : MarkedCartesianAtlas C e g} (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) {δ : ℝ}
    {O : OverlapTestPairing (poleGaugePotentialPairing I e g δ)}
    (hO : IsMarkedProductNorm A O (A.sourceEndPairing δ)) :
    HasMarkedCylinderNorm A O.pairing δ (fun a x => cartesianEnergy (A.potentialValue a.val x) +
      cartesianEnergy (A.potentialJet a.val x)) := by
  apply hasCylinderNorm A F hn ho δ O hO
  · intro a x
    unfold cartesianEnergy
    positivity
  · intro x hx a
    simp only [A.sourceEndPairing_apply δ (A.source_mem x hx), cartesianEnergy, sq]

theorem IsMarkedProductNorm.targetCylinder [CompactSpace M] [SigmaCompactSpace (poleOpen p)]
    {A : MarkedCartesianAtlas C e g} (d : RiemannianHodgeContract I g ν p s)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) {δ : ℝ}
    {N : OverlapTestPairing (poleGaugeTargetPairing I d e δ)}
    (hN : IsMarkedProductNorm A N (markedTargetEndPairing d A δ)) :
    HasMarkedCylinderNorm A N.pairing δ (fun u x => (‖x‖ * u.val.1 (A.param x)) ^ 2 +
      cartesianEnergy (fun i => ‖x‖ * flatCoordinateFormEquiv (markedTargetForm A u.val.2 x) i)) := by
  apply hasCylinderNorm A F hn ho δ N hN
  · intro a x
    unfold cartesianEnergy
    positivity
  · intro x hx a
    simp only [markedTargetEndPairing_apply, MarkedCartesianAtlas.sourceDensity, cartesianEnergy, sq]

set_option maxHeartbeats 1600000 in
set_option backward.isDefEq.respectTransparency false in
/-- For every weight the concrete Cartesian product norms exist on both global test
spaces. The conjugate of the original bounded map uniquely realizes the same
geometric differential there. Its cylindrical output coefficients include r. -/
theorem MarkedCartesianAtlas.completedGaugeTransport [SigmaCompactSpace (poleOpen p)]
    (A : MarkedCartesianAtlas C e g) (d : RiemannianHodgeContract I g ν p s)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) (δ : ℝ) :
    ∃ (O : OverlapTestPairing (poleGaugePotentialPairing I e g δ))
      (N : OverlapTestPairing (poleGaugeTargetPairing I d e δ)),
      IsMarkedProductNorm A O (A.sourceEndPairing δ) ∧
      IsMarkedProductNorm A N (markedTargetEndPairing d A δ) ∧
      let μ := poleGaugeVolume I e g
      let S := integratedOverlapOperator O μ N (markedGaugeRealization d e δ)
      (∀ a : poleGaugeTests I (p := p), S (integratedTestInclusion O.pairing μ a) =
        integratedTestInclusion N.pairing μ (poleGaugeDifferential I d e a)) ∧
      ∀ T : IntegratedTestCompletion O.pairing μ →L[ℝ] IntegratedTestCompletion N.pairing μ,
        (∀ a : poleGaugeTests I (p := p), T (integratedTestInclusion O.pairing μ a) =
          integratedTestInclusion N.pairing μ (poleGaugeDifferential I d e a)) → T = S := by
  obtain ⟨O,hO⟩ := A.existsSourceProductNorm F hn ho δ
  obtain ⟨N,hN⟩ := A.existsTargetProductNorm d F hn ho δ
  let μ := poleGaugeVolume I e g
  let T := markedGaugeRealization d e δ
  have hT := markedGaugeRealization_test d e δ
  let S := integratedOverlapOperator O μ N T
  have hS := integratedOverlapOperator_apply_test O μ N (poleGaugeDifferential I d e) T hT
  refine ⟨O,N,hO,hN,hS,fun U hU => ?_⟩
  exact (integratedOverlapOperator_unique O μ N (poleGaugeDifferential I d e) T hT).unique hU hS

end SmoothPoincare.MasterTwo
