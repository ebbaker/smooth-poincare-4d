import SmoothPoincare.MasterTwo.WeightedPrimalChartInterior
import DifferentialGeometry.Analysis.Elliptic.TensorRegularity.WeakSolution.WeakSolutionHeadline
import Mathlib.Analysis.Distribution.Distribution
import DifferentialGeometry.Analysis.Integration.Measure.Chart.Integrability

/-! # Euclidean test columns for the original primal Green equation
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026. Input c74de3a. -/

noncomputable section
open DifferentialGeometry DifferentialGeometry.Integral.Measure MeasureTheory Set
open DifferentialGeometry.Analysis.Laplacian.ChartLocalLaplacian
  DifferentialGeometry.Analysis.Laplacian.TensorRegularity
  DifferentialGeometry.Analysis.Laplacian.MetricExtension
open scoped Manifold ContDiff Topology Distributions

namespace SmoothPoincare.MasterTwo
set_option backward.isDefEq.respectTransparency false
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} [SigmaCompactSpace (poleOpen p)] {C : SmoothPoleChart I M p}
  {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale} (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
local notation "X" => poleOpen p
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩
private local instance : NeZero (Module.finrank ℝ PoleModel) := ⟨by simp [PoleModel]⟩

omit [SigmaCompactSpace (poleOpen p)] in
/-- Local scalar and negative columns, extended by zero, are members of the
original global target test space. -/
theorem exists_markedPrimal_targetColumn (q : X)
    (k : ℝ) (b : DifferentialForm I X 2) (hb : ∀ x, (d.scale x.val).formStar (b x) = -b x)
    (ψ : 𝓓(⟨chartTargetEuclid (I := I) q, chartTargetEuclid_isOpen q⟩, ℝ)) :
    ∃ v : poleGaugeTargetTests I d,
      (∀ x : X, (v.val.1 x, v.val.2 x) =
        (chartTestPullback (I := I) q ψ x * k,
          chartTestPullback (I := I) q ψ x • (b x : PoleTwoForm))) ∧
      tsupport (fun x : X => ((v.val.1 x, v.val.2 x) : ℝ × PoleTwoForm)) ⊆ (chartAt H q).source := by
  let φ : C^∞⟮I, X; ℝ⟯ := ⟨chartTestPullback (I := I) q ψ,
    chartTestPullback_contMDiff (I := I) q ψ.contDiff ψ.hasCompactSupport ψ.tsupport_subset⟩
  have hc : HasCompactSupport (⇑φ) := HasCompactSupport.of_support_subset_isCompact
    (euclTestLift_isCompact (I := I) q ψ.hasCompactSupport ψ.tsupport_subset)
    (chartTestPullback_support_subset (I := I) q ψ)
  let a : C^∞⟮I, X; ℝ⟯ := ⟨fun x => φ x * k, φ.contMDiff.mul contMDiff_const⟩
  let B : DifferentialForm I X 2 := ⟨fun x => φ x • b x, φ.contMDiff.smul_section b.contMDiff⟩
  let w := fun x : X => ((a x, B x) : ℝ × PoleTwoForm)
  have supp : tsupport w ⊆ tsupport (⇑φ) := by
    apply closure_mono
    intro x hx hz
    apply hx
    change (φ x * k, φ x • (b x : PoleTwoForm)) = 0
    rw [hz, zero_mul, zero_smul]
    rfl
  let v : poleGaugeTargetTests I d := ⟨(a,B), (mem_poleGaugeTargetTests I d _).mpr
    ⟨hc.of_isClosed_subset (isClosed_tsupport w) supp, fun x => by
      change (d.scale x.val).formStar (φ x • (b x : PoleTwoForm)) = -(φ x • (b x : PoleTwoForm))
      rw [map_smul, hb, smul_neg]⟩⟩
  have hs := supp.trans (chartTestPullback_tsupport_subset_source (I := I) q ψ.hasCompactSupport ψ.tsupport_subset)
  exact ⟨v, fun _ => rfl, hs⟩

omit [SigmaCompactSpace (poleOpen p)] in
/-- Every Euclidean test times an actual smooth target column extends by zero to
one original global target test. Its physical transpose has the same chart equation.
Take the scalar unit or any smooth column of the local negative frame. -/
theorem MarkedPrimalChartEquation.testColumn {V : (x : X) → TangentSpace I x} {q : X}
    (weak : MarkedPrimalChartEquation d e V q)
    (k : ℝ) (b : DifferentialForm I X 2) (hb : ∀ x, (d.scale x.val).formStar (b x) = -b x)
    (ψ : 𝓓(⟨chartTargetEuclid (I := I) q, chartTargetEuclid_isOpen q⟩, ℝ)) :
    ∃ v : poleGaugeTargetTests I d,
      (∀ x : X, (v.val.1 x, v.val.2 x) =
        (chartTestPullback (I := I) q ψ x * k,
          chartTestPullback (I := I) q ψ x • (b x : PoleTwoForm))) ∧
      (tsupport (fun x : X => ((v.val.1 x, v.val.2 x) : ℝ × PoleTwoForm)) ⊆ (chartAt H q).source) ∧
      (let L := fun y : PoleModel => let x := (extChartAt I q).symm y
         chartDensity hₑ q x * (hₑ).inner x (V x) (polePotentialSharp I hₑ (markedFullTranspose d e v).val x)
       IntegrableOn L (extChartAt I q).target modelHaar ∧ (∫ y in (extChartAt I q).target, L y ∂modelHaar) = 0) := by
  obtain ⟨v, he, hs⟩ := exists_markedPrimal_targetColumn d q k b hb ψ
  exact ⟨v, he, hs, weak v hs⟩

/-- Density of a localized primal value in an ordinary source test column. Choosing
four covector tests dual to a local frame reads all four distribution components. -/
def markedPrimalColumnDensity (q : X) (b : poleGaugeTests I (p := p))
    (V : (x : X) → TangentSpace I x) (y : PoleModel) : ℝ :=
  let x := (extChartAt I q).symm y
  chartDensity hₑ q x * (hₑ).inner x (V x) (polePotentialSharp I hₑ b.val x)

/-- The represented value induces an actual order-zero Euclidean distribution.
Integrability is deduced from the original physical completion on chart-supported tests. -/
theorem RepresentsMarkedValue.chartColumn_distribution {δ : ℝ}
    {z : PoleGaugeSobolevCompletion I e g δ} {V : (x : X) → TangentSpace I x}
    (rep : RepresentsMarkedValue e δ z V) (q : X) (b : poleGaugeTests I (p := p))
    (hs : tsupport (show X → PoleModel [⋀^Fin 1]→L[ℝ] ℝ from fun x => b.val x) ⊆ (extChartAt I q).source) :
    let Ω : TopologicalSpace.Opens PoleModel := ⟨(extChartAt I q).target, isOpen_extChartAt_target q⟩
    let f := markedPrimalColumnDensity (g := g) e q b V
    IntegrableOn f Ω modelHaar ∧ ∀ ψ : 𝓓^{0}(Ω, ℝ),
      Distribution.ofFun Ω f modelHaar 0 ψ = ∫ y, ψ y * f y ∂modelHaar := by
  let P := fun x => (hₑ).inner x (V x) (polePotentialSharp I hₑ b.val x)
  have hsub := markedPrimalValuePair_tsupport_subset (g := g) e V b
  have hc := ((mem_poleGaugeTests I b.val).mp b.property).of_isClosed_subset (isClosed_tsupport P) hsub
  obtain ⟨_, _, htest⟩ := rep
  have hi : IntegrableOn (markedPrimalColumnDensity (g := g) e q b V) (extChartAt I q).target modelHaar :=
    (integrable_riemannianVolumeMeasure_iff_chartDensity_of_tsupport_subset hₑ q hc (hsub.trans hs)).mp (htest b).1
  exact ⟨hi, fun _ => Distribution.ofFun_apply hi.locallyIntegrableOn⟩

end SmoothPoincare.MasterTwo
