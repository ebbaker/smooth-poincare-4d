import SmoothPoincare.MasterTwo.WeightedNullDistributions
import SmoothPoincare.MasterTwo.WeightedPrimalCutoffStokes

/-! # Physical inputs for the midpoint primal kernel
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 2369602. The open analytic inputs concern the punctured metric and
the primitive of a closed form in the original marked chart. -/
noncomputable section
open DifferentialGeometry MeasureTheory Filter Set
open scoped Manifold ContDiff Topology
namespace SmoothPoincare.MasterTwo
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  [T2Space (TangentBundle I M)] {p : M} [SigmaCompactSpace (poleOpen p)]
  [PreconnectedSpace (poleOpen p)] [NoncompactSpace (poleOpen p)]
  {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale} {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}
  {d : RiemannianHodgeContract I g ν p s}
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
local notation "X" => poleOpen p
local notation "μ" => poleGaugeVolume I e g
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
local notation "mid" => (-(3/2) : ℝ)

/-- Local smoothness of a transpose-null value, a punctured primitive for
closed forms, and radial and angular control of that primitive suffice for
the completed primal midpoint kernel to vanish. -/
theorem midpoint_primal_kernel_of_regularity_and_primitive (A : MarkedCartesianAtlas C e g)
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ u v, g.inner p (F₀ u) (F₀ v) = inner ℝ u v)
    (smoothValue : ∀ (z : PoleGaugeSobolevCompletion I e g mid)
      (V : (x : X) → TangentSpace I x) (J : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x),
      RepresentsMarkedCovariantJet g e mid z V J →
      (∀ v : poleGaugeTargetTests I d, ∫ x, (hₑ).inner x (V x)
        (polePotentialSharp I hₑ (markedFullTranspose d e v).val x) ∂μ = 0) →
      ∃ a : DifferentialForm I X 1, ∀ᵐ x ∂μ, V x = polePotentialSharp I hₑ a x)
    (primitive : ∀ a : DifferentialForm I X 1, a.exteriorDerivative = 0 →
      ∃ F : C^∞⟮I, X; ℝ⟯, (DifferentialForm.ofFunctionMap F).exteriorDerivative = a)
    (oscillation : ∀ (a : DifferentialForm I X 1) (F : C^∞⟮I, X; ℝ⟯),
      IsMarkedSmoothPrimalNull d e mid a → (DifferentialForm.ofFunctionMap F).exteriorDerivative = a →
      ∃ (θ₀ : MarkedCrossSection) (R B D : ℝ),
        (∀ r ≥ R, ∀ t ≥ r, dist (F (A.param (t • (θ₀ : PoleModel))))
          (F (A.param (r • (θ₀ : PoleModel)))) ≤ B * r ^ (-(1/2) : ℝ)) ∧
        ∀ r ≥ R, ∀ θ : MarkedCrossSection, dist (F (A.param (r • (θ : PoleModel))))
          (F (A.param (r • (θ₀ : PoleModel)))) ≤ D * r ^ (-(1/2) : ℝ)) :
    (markedGaugeRealization d e mid).ker = ⊥ := by
  apply eq_bot_iff.mpr
  intro z hz
  obtain ⟨V,J,rep,ht⟩ := markedGauge_jet_and_transpose d e mid z
  obtain ⟨a,hV⟩ := smoothValue z V J rep (ht.mp hz)
  have hh := (rep.smooth_primalNull_of_fullTranspose d mid a hV (ht.mp hz)).2
  have hclosed := midpoint_primal_exteriorDerivative_zero d e A F₀ hn ho a hh.1
    (fun x => congrArg Prod.snd (hh.2 x))
  obtain ⟨F,hF⟩ := primitive a hclosed
  obtain ⟨θ,R,B,D,hr,hθ⟩ := oscillation a F hh hF
  have hzero := A.midpoint_exact_primitive_zero F a hF (fun x => congrArg Prod.fst (hh.2 x)) θ hr hθ
  apply (rep.eq_zero_iff_value_ae_zero mid).mpr
  simpa only [hzero,markedPolePotentialSharp_zero e,Pi.zero_apply] using hV
end SmoothPoincare.MasterTwo
