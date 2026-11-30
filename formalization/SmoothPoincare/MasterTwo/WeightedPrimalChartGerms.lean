import SmoothPoincare.MasterTwo.WeightedPrimalChartTests
import DifferentialGeometry.Analysis.Integration.Measure.Chart.Null

/-! # From Euclidean coefficient regularity to the physical one-form
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026. Input c74de3a. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator DifferentialGeometry.Integral.Measure
  MeasureTheory Filter Set
open scoped Manifold ContDiff Topology Bundle

namespace SmoothPoincare.MasterTwo
set_option backward.isDefEq.respectTransparency false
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
local notation "Fib" => Bundle.continuousAlternatingMap ℝ (Fin 1) PoleModel
    (TangentSpace I : X → Type _) ℝ (Bundle.Trivial X ℝ)

private def lowerPrimalValue (V : (x : X) → TangentSpace I x) (x : X) : Fib x :=
  ContinuousAlternatingMap.ofSubsingletonLIE (0 : Fin 1) ((hₑ).inner x (V x))

/-- Four chart coefficients of the physical lowered value in the one-form
bundle trivialization, evaluated on the original chart target. -/
def markedPrimalChartValue (V : (x : X) → TangentSpace I x) (q : X) (y : PoleModel) : One :=
  let x := (extChartAt I q).symm y
  (trivializationAt One Fib q).continuousLinearMapAt ℝ x (lowerPrimalValue (g := g) e V x)

/-- The local analytic conclusion only concerns ordinary coefficient functions on
a Euclidean neighborhood. Equality uses chart Haar measure. -/
def HasSmoothPrimalChartGerm (V : (x : X) → TangentSpace I x) (q : X) : Prop :=
  ∃ (W : Set PoleModel) (G : PoleModel → One), IsOpen W ∧ extChartAt I q q ∈ W ∧
    W ⊆ (extChartAt I q).target ∧ ContDiffOn ℝ ∞ G W ∧
    markedPrimalChartValue (g := g) e V q =ᵐ[(modelHaar (E := PoleModel)).restrict W] G

omit [I.Boundaryless] in
/-- Pull back the regular chart representative, synthesize with the same one-form
frame, and cut off on a smaller neighborhood to obtain a smooth physical germ. -/
theorem HasSmoothPrimalChartGerm.physical {V : (x : X) → TangentSpace I x} {q : X}
    (germ : HasSmoothPrimalChartGerm (g := g) e V q) :
    ∃ (U : Set X) (a : DifferentialForm I X 1), IsOpen U ∧ q ∈ U ∧
      ∀ᵐ x ∂μ, x ∈ U → V x = polePotentialSharp I hₑ a x := by
  classical
  obtain ⟨W, G, ho, hq, _, hG, hae⟩ := germ
  let c := extChartAt I q
  let E := trivializationAt One Fib q
  let O := (c.source ∩ c ⁻¹' W) ∩ E.baseSet
  have hO : IsOpen O := ((continuousOn_extChartAt q).isOpen_inter_preimage
    (isOpen_extChartAt_source q) ho).inter E.open_baseSet
  have hqO : q ∈ O := ⟨⟨mem_extChartAt_source q, hq⟩, mem_baseSet_trivializationAt _ _ _⟩
  let : LocallyCompactSpace X := Manifold.locallyCompact_of_finiteDimensional I
  obtain ⟨K,hK,hqK,hKO⟩ := exists_compact_subset hO hqO
  obtain ⟨χ, hχ1, hχ0, _⟩ := exists_contMDiffMap_one_nhds_of_subset_interior I
    (n := (⊤ : ℕ∞)) (isClosed_singleton (x := q)) (singleton_subset_iff.mpr hqK)
  have supp : tsupport (⇑χ) ⊆ K :=
    closure_minimal (fun x hx => by by_contra hn; exact hx (hχ0 x hn)) hK.isClosed
  let raw (x : X) : Fib x := E.symmL ℝ x (G (c x))
  have hsm : ContMDiffOn I (I.prod 𝓘(ℝ, One)) ∞ (fun x => TotalSpace.mk' One x (raw x)) O := by
    apply (E.contMDiffOn_section_iff hO (fun _ hx => hx.2)).mpr
    have hc : ContMDiffOn I 𝓘(ℝ, PoleModel) ∞ c O :=
      contMDiffOn_extChartAt.mono fun _ hx => by simpa only [c, extChartAt_source] using hx.1.1
    apply (hG.contMDiffOn.comp hc fun _ hx => hx.1.2).congr
    intro x hx
    rw [← E.continuousLinearMapAt_apply_of_mem ℝ hx.2, E.continuousLinearMapAt_symmL hx.2]
    rfl
  let a : DifferentialForm I X 1 := ⟨(⇑χ) • raw,
    χ.contMDiff.contMDiffOn.smul_section_of_tsupport hO (supp.trans hKO) hsm⟩
  let U := interior K ∩ interior {x : X | χ x = 1}
  have hq1 : χ =ᶠ[𝓝 q] (1 : X → ℝ) := nhds_le_nhdsSet (mem_singleton q) hχ1
  refine ⟨U, a, isOpen_interior.inter isOpen_interior, ⟨hqK, mem_interior_iff_mem_nhds.mpr hq1⟩, ?_⟩
  let bad := {x : X | x ∈ K ∧ lowerPrimalValue (g := g) e V x ≠ raw x}
  have hybad : modelHaar {y : PoleModel | y ∈ W ∧ markedPrimalChartValue (g := g) e V q y ≠ G y} = 0 := by
    apply measure_eq_zero_iff_ae_notMem.mpr
    filter_upwards [(ae_restrict_iff' ho.measurableSet).mp hae] with y hy
    exact fun hh => hh.2 (hy hh.1)
  have hbad : chartLocalMeasure hₑ q bad = 0 := by
    apply DifferentialGeometry.Geometry.Measure.chartLocalMeasure_null_of_chart_image_null
    apply measure_mono_null _ hybad
    rintro _ ⟨x, ⟨⟨hxK,hneq⟩, _⟩, rfl⟩
    have hxo := hKO hxK
    refine ⟨hxo.1.2, fun he => hneq ?_⟩
    change E.continuousLinearMapAt ℝ (c.symm (c x)) (lowerPrimalValue (g := g) e V (c.symm (c x))) = G (c x) at he
    rw [c.left_inv hxo.1.1] at he
    exact (E.symmL_continuousLinearMapAt hxo.2 _).symm.trans (congrArg (E.symmL ℝ x) he)
  have haek : ∀ᵐ x ∂(μ).restrict K, lowerPrimalValue (g := g) e V x = raw x := by
    change ∀ᵐ x ∂(riemannianVolumeMeasure I X hₑ).restrict K, _
    rw [riemannianVolumeMeasure_restrict_eq_chartLocalMeasure_restrict hₑ q hK
      (fun x hx => by simpa only [c, extChartAt_source] using (hKO hx).1.1), ae_restrict_iff' hK.measurableSet]
    filter_upwards [measure_eq_zero_iff_ae_notMem.mp hbad] with x hx hxK
    exact Classical.byContradiction fun hn => hx ⟨hxK, hn⟩
  filter_upwards [(ae_restrict_iff' hK.measurableSet).mp haek] with x hx hxU
  have eqv : a x = lowerPrimalValue (g := g) e V x := by
    change χ x • raw x = _
    rw [show χ x = 1 from (interior_subset (s := {y : X | χ y = 1}) hxU.2), one_smul, hx (interior_subset hxU.1)]
  unfold polePotentialSharp
  rw [eqv]
  change V x = (metricFlatMap hₑ x).symm
    (((ContinuousAlternatingMap.ofSubsingletonLIE (0 : Fin 1)).symm
      (ContinuousAlternatingMap.ofSubsingletonLIE (0 : Fin 1) ((hₑ).inner x (V x)))).toLinearMap)
  rw [LinearIsometryEquiv.symm_apply_apply]
  exact ((metricFlatMap hₑ x).symm_apply_apply (V x)).symm

/-- Interior ellipticity on represented values is required only in Euclidean chart
coordinates. The conversion of the null equation and the physical gluing are checked. -/
theorem smooth_primal_of_euclidean_chart_germs {δ : ℝ}
    {z : PoleGaugeSobolevCompletion I e g δ} {V : (x : X) → TangentSpace I x}
    {J : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z V J)
    (weak : ∀ v : poleGaugeTargetTests I d, ∫ x, (hₑ).inner x (V x)
      (polePotentialSharp I hₑ (markedFullTranspose d e v).val x) ∂μ = 0)
    (interior : ∀ q : X, MarkedPrimalChartEquation d e V q → HasSmoothPrimalChartGerm (g := g) e V q) :
    ∃ a : DifferentialForm I X 1, ∀ᵐ x ∂μ, V x = polePotentialSharp I hₑ a x :=
  smooth_primal_of_chart_interior d e rep weak fun q hq => (interior q hq).physical e

end SmoothPoincare.MasterTwo
