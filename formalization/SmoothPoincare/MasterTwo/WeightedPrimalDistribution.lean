import SmoothPoincare.MasterTwo.WeightedDistributionTests
import DifferentialGeometry.Analysis.Integration.DivergenceTheorem.Global.IntegrationByParts
import DifferentialGeometry.Geometry.Connection.DivergenceCovariantTrace

/-! # Transposition on a represented Sobolev potential
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input bcacf7aa and the reviewed smooth marked pencil. -/
noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Integral.DivergenceTheorem
  DifferentialGeometry.Geometry.Connection DifferentialGeometry.Geometry.Operator MeasureTheory Filter
open scoped Bundle Manifold ContDiff Topology RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} [SigmaCompactSpace (poleOpen p)]
  (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
local notation "μ" => poleGaugeVolume I e g
local notation "h" => poleEndMetric I g p e.logFactor e.smooth_logFactor
local notation "ι" => integratedTestInclusion (poleGaugePotentialPairing I e g _) μ

/-- The scalar row of the integration-by-parts identity uses the physical
volume and the derivative of the scalar test along the raised potential. -/
theorem markedScalarGreen (a : poleGaugeTests I (p := p))
    (φ : C^∞⟮I, poleOpen p; ℝ⟯) :
    ∫ x, poleGaugeCodifferential I h a.val x * φ x ∂μ =
      ∫ x, mfderiv I 𝓘(ℝ) φ x (polePotentialSharp I h a.val x) ∂μ := by
  let A : Cₛ^∞⟮I; PoleModel, (TangentSpace I : poleOpen p → Type _)⟯ :=
    ⟨polePotentialSharp I h a.val, contMDiff_polePotentialSharp I h a.val⟩
  have hc : HasCompactSupport A := by
    apply IsCompact.of_isClosed_subset ((mem_poleGaugeTests I a.val).mp a.property) isClosed_closure
    apply closure_mono
    intro x hx
    contrapose! hx
    have hz : a.val x = 0 := by simpa using hx
    apply Function.notMem_support.mpr
    change polePotentialSharp I h a.val x = 0
    unfold polePotentialSharp metricSharp
    rw [hz, map_zero, ContinuousLinearMap.toLinearMap_zero, map_zero]
  have he := integral_tangentSectionAction_eq_neg_integral_smul_divergence
    (I := I) h φ.contMDiff A hc
  change _ = ∫ x, tangentSectionAction (I := I) A (⇑φ) x ∂μ
  unfold poleGaugeVolume
  rw [he, ← integral_neg]
  apply integral_congr_ae
  apply Eventually.of_forall
  intro x
  change (-divergence (I := I) (leviCivitaConnectionOfMetric (I := I) h) A x) * φ x =
    -(φ x * divergenceG (I := I) h A x)
  rw [divergence_g_eq_leviCivita_divergence_of_isInteriorPoint h A (x := x) (by rw [I.interior_eq_univ]; trivial)]
  ring

/-- A compact negative target test and its smooth compact formal transpose
are related by Green's identity on all original smooth potentials. -/
def IsMarkedTransposeTest (v : poleGaugeTargetTests I d) (b : poleGaugeTests I (p := p)) : Prop :=
  ∀ a : poleGaugeTests I (p := p),
    ∫ x, physicalAdjointTestIntegrand d e a (fun q => v.val.1 q) (fun q => v.val.2 q) x ∂μ =
      ∫ x, (h).inner x (polePotentialSharp I h a.val x) (polePotentialSharp I h b.val x) ∂μ

/-- A distributional value for a completed potential is identified using
only its value tested against compact one-forms. The same approximants
converge to z in the original Sobolev completion. -/
def RepresentsMarkedValue (δ : ℝ) (z : PoleGaugeSobolevCompletion I e g δ)
    (A : (x : poleOpen p) → TangentSpace I x) : Prop :=
  ∃ a : ℕ → poleGaugeTests I (p := p), Tendsto (fun n => ι (a n)) atTop (𝓝 z) ∧
    ∀ b : poleGaugeTests I (p := p),
      Integrable (fun x => (h).inner x (A x) (polePotentialSharp I h b.val x)) μ ∧
      Tendsto (fun n => ∫ x, (h).inner x (polePotentialSharp I h (a n).val x)
        (polePotentialSharp I h b.val x) ∂μ) atTop
        (𝓝 (∫ x, (h).inner x (A x) (polePotentialSharp I h b.val x) ∂μ))

theorem RepresentsMarkedValue.transpose (δ : ℝ) {z : PoleGaugeSobolevCompletion I e g δ}
    {A : (x : poleOpen p) → TangentSpace I x} (rep : RepresentsMarkedValue e δ z A)
    (v : poleGaugeTargetTests I d) (b : poleGaugeTests I (p := p)) (hb : IsMarkedTransposeTest d e v b) :
    markedWeakDifferential d e δ z v = ∫ x, (h).inner x (A x) (polePotentialSharp I h b.val x) ∂μ := by
  obtain ⟨a,ha,hb'⟩ := rep
  exact tendsto_nhds_unique ((markedWeakDifferential_limit d e δ z a ha v).congr
    (fun n => hb (a n))) (hb' b).2

/-- Once all physical test transposes are furnished, the null equation for a
represented value is exactly its unweighted distributional equation. -/
theorem RepresentsMarkedValue.ker_iff (δ : ℝ) {z : PoleGaugeSobolevCompletion I e g δ}
    {A : (x : poleOpen p) → TangentSpace I x} (rep : RepresentsMarkedValue e δ z A)
    (green : ∀ v : poleGaugeTargetTests I d, ∃ b, IsMarkedTransposeTest d e v b) :
    z ∈ (markedGaugeRealization d e δ).ker ↔
      ∀ v b, IsMarkedTransposeTest d e v b →
        ∫ x, (h).inner x (A x) (polePotentialSharp I h b.val x) ∂μ = 0 := by
  rw [← markedWeakDifferential_zero_iff]
  constructor
  · intro hz v b hb
    rw [← rep.transpose d e δ v b hb, hz v]
  · intro hz v
    obtain ⟨b,hb⟩ := green v
    rw [rep.transpose d e δ v b hb, hz v b hb]

end SmoothPoincare.MasterTwo
