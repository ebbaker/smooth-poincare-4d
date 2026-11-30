import SmoothPoincare.MasterTwo.WeightedAdjointScalarEnergy
import SmoothPoincare.MasterTwo.WeightedCompactWedgeGlobal

/-! # Local compact removability from a smooth representative of the scalar slot
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 2369602 and the checked punctured scalar and original compact ball tests. -/
noncomputable section
open DifferentialGeometry DifferentialGeometry.Integral.Measure MeasureTheory Set Filter Metric
open scoped Manifold Topology ContDiff
namespace SmoothPoincare.MasterTwo
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} [SigmaCompactSpace (poleOpen p)] {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C} {d : RiemannianHodgeContract I g ν p s}
private local instance : MeasurableSpace M := borel _
private local instance : BorelSpace M := ⟨rfl⟩
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩
local notation "μ" => poleGaugeVolume I e g

/-- Physical weak nullity is unchanged by a.e. replacement of its scalar
slot. The negative field is the same in the mass and in every mixed test. -/
theorem IsPoleGaugeWeakAdjointNull.congr_scalar {δ : ℝ} {f F : poleOpen p → ℝ}
    {β : poleOpen p → PoleTwoForm} (h : IsPoleGaugeWeakAdjointNull I d e δ f β)
    (hf : f =ᵐ[μ] F) : IsPoleGaugeWeakAdjointNull I d e δ F β := by
  obtain ⟨hc,hs,hβ,hm,ht⟩ := h
  refine ⟨hc,hs.congr hf,hβ,?_,?_⟩
  · apply (memLp_congr_ae ?_).mp hm
    have hr : f =ᵐ[physicalEndMeasure μ e.radius 0] F := ae_restrict_of_ae hf
    have hw := (withDensity_absolutelyContinuous (physicalEndMeasure μ e.radius 0)
      (cylindricalEndDensity e.radius)).ae_le hr
    filter_upwards [hw] with x hx
    simp only [weightedEndCoefficient,hx]
  · intro a ha
    obtain ⟨hint,hint0⟩ := ht a ha
    have heq : (fun x => (poleGaugeOperator I d e.logFactor e.smooth_logFactor a x).1 * f x +
        ((d.scale x.val).conformal (e.logFactor x)).formMetric
          (poleGaugeOperator I d e.logFactor e.smooth_logFactor a x).2 (β x)) =ᵐ[μ]
        (fun x => (poleGaugeOperator I d e.logFactor e.smooth_logFactor a x).1 * F x +
        ((d.scale x.val).conformal (e.logFactor x)).formMetric
          (poleGaugeOperator I d e.logFactor e.smooth_logFactor a x).2 (β x)) :=
      hf.mono fun x hx => by dsimp only; rw [hx]
    exact ⟨hint.congr heq,(integral_congr_ae heq.symm).trans hint0⟩

variable [T2Space (TangentBundle I M)] [CompactSpace M]
  [PreconnectedSpace (poleOpen p)]

/-- Fix the original compact ball first. A physical weak midpoint adjoint
with a smooth scalar representative has a.e. zero scalar and its unchanged
two-form extends weakly across the pole on every test in that ball. -/
theorem midpoint_adjoint_removal_of_smooth_scalar (A : MarkedCartesianAtlas C e g)
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ u v, g.inner p (F₀ u) (F₀ v) = inner ℝ u v) :
    ∃ R > 0, closedBall (0 : PoleModel) R ⊆ C.chart.target ∧
      ∀ (f : poleOpen p → ℝ) (β : poleOpen p → PoleTwoForm),
        IsPoleGaugeWeakAdjointNull I d e (-(3/2)) f β →
        (∃ F : C^∞⟮I, poleOpen p; ℝ⟯, f =ᵐ[μ] F) →
        f =ᵐ[μ] 0 ∧ ∀ a : DifferentialForm I M 1,
          IsCompact (closure {q | a q ≠ 0}) → closure {q | a q ≠ 0} ⊆ C.chart.symm '' ball 0 R →
          Integrable (compactPoleTestBulk d C a (compactPoleExtendTwoForm β)) (compactPoleBallVolume g C R) ∧
          (∫ x, compactPoleTestBulk d C a (compactPoleExtendTwoForm β) x ∂compactPoleBallVolume g C R) = 0 := by
  obtain ⟨R,hR,hc,⟨K,_,hK⟩,he⟩ := e.exists_compactPoleTestBall (g:=g)
  refine ⟨R,hR,hc,?_⟩
  rintro f β h ⟨F,hF⟩
  have hz := midpoint_adjoint_scalar_zero_of_weighted_energy d e A F₀ hn ho F β (h.congr_scalar hF)
  have h0 : f =ᵐ[μ] 0 := hF.trans (Eventually.of_forall hz)
  exact ⟨h0,fun a ha hs => compactPoleBallVolume_weak_adjoint_wedge d e β (h.congr_scalar h0)
    hR hc hK he a ha hs⟩

omit [T2Space (TangentBundle I M)] [PreconnectedSpace (poleOpen p)] in
/-- A smooth negative compact representative with an exact primitive
vanishes by testing global weak closure. The original measurable field
enters through its a.e. equality with the compact representative. -/
theorem compact_adjoint_zero_of_smooth_exact {β : poleOpen p → PoleTwoForm}
    (hnull : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) 0 β)
    (B : DifferentialForm I M 2) (a : DifferentialForm I M 1) (ha : a.exteriorDerivative = B)
    (hB : (fun q => (B q : PoleTwoForm)) =ᵐ[riemannianVolumeMeasure I M g] compactPoleExtendTwoForm β)
    (hneg : ∀ q, (d.scale q).formStar (B q) = - B q) : B = 0 := by
  apply midpoint_compact_exact_negative_eq_zero d B a ha hneg
  intro u
  exact (integral_congr_ae (hB.mono fun q hq => congrArg
    (fun v : PoleTwoForm => (d.scale q).formWedge (u.exteriorDerivative q) v) hq)).trans
      (compactPole_weak_adjoint_wedge_global d e β hnull u).2

end SmoothPoincare.MasterTwo
