import SmoothPoincare.MasterTwo.WeightedNullRegularity
import DifferentialGeometry.Analysis.Integration.Measure.Chart.AbsoluteContinuity
import DifferentialGeometry.Analysis.Integration.Measure.ChartIntegral
import DifferentialGeometry.Analysis.Integration.Measure.Chart.Integrability

/-! # Chart tests and smooth representatives of a primal null
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input c74de3a. The local elliptic theorem is an explicit input on the original puncture. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator DifferentialGeometry.Geometry.Metric DifferentialGeometry.Integral.Measure MeasureTheory Filter Set
open scoped Manifold ContDiff Topology Bundle

namespace SmoothPoincare.MasterTwo
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} [SigmaCompactSpace (poleOpen p)] {C : SmoothPoleChart I M p}
  {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale} (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩
local notation "X" => poleOpen p
local notation "μ" => poleGaugeVolume I e g
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
local notation "One" => PoleModel [⋀^Fin 1]→L[ℝ] ℝ

/-- The homogeneous chart equation against every original target test supported in this
chart. Both rows of the physical transpose are evaluated before changing base measure. -/
def MarkedPrimalChartEquation (V : (x : X) → TangentSpace I x) (c : X) : Prop :=
  ∀ v : poleGaugeTargetTests I d,
    tsupport (fun x : poleOpen p => ((v.val.1 x, v.val.2 x) : ℝ × PoleTwoForm)) ⊆ (chartAt H c).source →
    let L := fun y : PoleModel => let x := (extChartAt I c).symm y
      chartDensity hₑ c x * (hₑ).inner x (V x) (polePotentialSharp I hₑ (markedFullTranspose d e v).val x)
    IntegrableOn L (extChartAt I c).target modelHaar ∧ (∫ y in (extChartAt I c).target, L y ∂modelHaar) = 0

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
/-- Localizing a smooth covector test localizes its pairing with any measured value. -/
theorem markedPrimalValuePair_tsupport_subset (V : (x : X) → TangentSpace I x)
    (b : poleGaugeTests I (p := p)) :
    tsupport (fun x => (hₑ).inner x (V x) (polePotentialSharp I hₑ b.val x)) ⊆
      tsupport (show X → One from fun x => b.val x) := by
  apply closure_mono
  intro x hx
  contrapose! hx
  apply Function.notMem_support.mpr
  have hz := Function.notMem_support.mp hx
  have hz' : b.val x = (0 : DifferentialForm I X 1) x := hz
  have hsharp : polePotentialSharp I hₑ b.val x = polePotentialSharp I hₑ (0 : DifferentialForm I X 1) x := by
    unfold polePotentialSharp
    rw [hz']
  change (hₑ).inner x (V x) (polePotentialSharp I hₑ b.val x) = 0
  rw [hsharp, markedPolePotentialSharp_zero e, Pi.zero_apply, map_zero]

/-- The weak Green equation on the completed value gives each chart equation with
ordinary Haar measure, including for representatives defined only almost everywhere. -/
theorem RepresentsMarkedValue.primalChartEquation {δ : ℝ}
    {z : PoleGaugeSobolevCompletion I e g δ} {V : (x : X) → TangentSpace I x}
    (rep : RepresentsMarkedValue e δ z V)
    (h : ∀ v : poleGaugeTargetTests I d, ∫ x, (hₑ).inner x (V x)
      (polePotentialSharp I hₑ (markedFullTranspose d e v).val x) ∂μ = 0) (c : X) :
    MarkedPrimalChartEquation d e V c := by
  intro v hv
  let b := markedFullTranspose d e v
  let P := fun x => (hₑ).inner x (V x) (polePotentialSharp I hₑ b.val x)
  have hsub := markedPrimalValuePair_tsupport_subset (g := g) e V b
  have hc := ((mem_poleGaugeTests I b.val).mp b.property).of_isClosed_subset
    (isClosed_tsupport P) hsub
  obtain ⟨_, _, htest⟩ := rep
  have hm := (htest b).1.aestronglyMeasurable.mono_ac
    (DifferentialGeometry.Geometry.Measure.chartLocalMeasure_absolutelyContinuous_riemannianVolumeMeasure hₑ c)
  have hs := hsub.trans ((markedFullTranspose_tsupport_subset d e v).trans hv)
  constructor
  · exact (integrable_riemannianVolumeMeasure_iff_chartDensity_of_tsupport_subset hₑ c hc
      (by simpa only [extChartAt_source] using hs)).mp (htest b).1
  · exact (integral_riemannianVolumeMeasure_eq_chartDensity_of_tsupport_subset hₑ c hc
      hs hm).symm.trans (h v)

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem form_eq_of_sharp_eq (a b : DifferentialForm I X 1) {x : X}
    (he : polePotentialSharp I hₑ a x = polePotentialSharp I hₑ b x) : a x = b x := by
  let L := (ContinuousAlternatingMap.ofSubsingletonLIE
    (𝕜 := ℝ) (E := TangentSpace I x) (F := ℝ) (0 : Fin 1)).symm
  apply L.injective
  apply ContinuousLinearMap.coe_injective (σ₁₂ := RingHom.id ℝ)
  exact (metricFlatMap hₑ x).symm.injective he

omit [I.Boundaryless] in
/-- Smooth germs agreeing with the represented value almost everywhere glue to one smooth
one-form. Each germ may be given by a smooth form cut off outside a smaller neighborhood. -/
theorem exists_smooth_primal_of_local_representatives (V : (x : X) → TangentSpace I x)
    (loc : ∀ q : X, ∃ (U : Set X) (b : DifferentialForm I X 1), IsOpen U ∧ q ∈ U ∧
      ∀ᵐ x ∂μ, x ∈ U → V x = polePotentialSharp I hₑ b x) :
    ∃ a : DifferentialForm I X 1, ∀ᵐ x ∂μ, V x = polePotentialSharp I hₑ a x := by
  classical
  choose U b hu hmem hrep using loc
  let : (μ).IsOpenPosMeasure := riemannianVolumeMeasure_isOpenPosMeasure _
  have agree (i j : X) : ∀ x ∈ U i ∩ U j, b i x = b j x := by
    let sec (i : X) := fun x => TotalSpace.mk' One x (b i x)
    have hae : sec i =ᵐ[(μ).restrict (U i ∩ U j)] sec j := by
      apply (ae_restrict_iff' ((hu i).inter (hu j)).measurableSet).mpr
      filter_upwards [hrep i, hrep j] with x hi hj hx
      exact congrArg (TotalSpace.mk' One x) (form_eq_of_sharp_eq e (b i) (b j)
        ((hi hx.1).symm.trans (hj hx.2)))
    have he := Measure.eqOn_open_of_ae_eq hae ((hu i).inter (hu j))
      (b i).contMDiff.continuous.continuousOn (b j).contMDiff.continuous.continuousOn
    intro x hx
    exact (TotalSpace.mk_inj.mp (he hx))
  let a : DifferentialForm I X 1 := ⟨fun x => b x x, by
    intro q
    apply ((b q).contMDiff q).congr_of_eventuallyEq
    filter_upwards [(hu q).mem_nhds (hmem q)] with x hx
    exact congrArg (TotalSpace.mk' One x) (agree x q x ⟨hmem x, hx⟩)⟩
  let : SecondCountableTopology H := I.secondCountableTopology
  let : SecondCountableTopology X := ChartedSpace.secondCountable_of_sigmaCompact H X
  obtain ⟨S, hS, cover⟩ := isLindelof_univ.elim_countable_subcover U hu
    (fun x _ => mem_iUnion_of_mem x (hmem x))
  have : Countable S := hS.to_subtype
  refine ⟨a, ?_⟩
  filter_upwards [ae_all_iff.mpr (fun i : S => hrep i.val)] with x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp (cover (mem_univ x))
  obtain ⟨hiS, hiU⟩ := mem_iUnion.mp hi
  refine (hx ⟨i, hiS⟩ hiU).trans ?_
  have eqv : b i x = a x := agree i x x ⟨hiU, hmem x⟩
  unfold polePotentialSharp
  rw [eqv]

/-- Applying the interior theorem chart by chart suffices for the full smooth-value
premise. Its input uses the Haar-density chart equation at the point in question. -/
theorem smooth_primal_of_chart_interior {δ : ℝ}
    {z : PoleGaugeSobolevCompletion I e g δ} {V : (x : X) → TangentSpace I x}
    {J : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z V J)
    (h : ∀ v : poleGaugeTargetTests I d, ∫ x, (hₑ).inner x (V x)
      (polePotentialSharp I hₑ (markedFullTranspose d e v).val x) ∂μ = 0)
    (interior : ∀ q : X, MarkedPrimalChartEquation d e V q →
      ∃ (U : Set X) (b : DifferentialForm I X 1), IsOpen U ∧ q ∈ U ∧
        ∀ᵐ x ∂μ, x ∈ U → V x = polePotentialSharp I hₑ b x) :
    ∃ a : DifferentialForm I X 1, ∀ᵐ x ∂μ, V x = polePotentialSharp I hₑ a x := by
  apply exists_smooth_primal_of_local_representatives e V
  exact fun q => interior q ((rep.representsMarkedValue δ).primalChartEquation d e h q)

end SmoothPoincare.MasterTwo
