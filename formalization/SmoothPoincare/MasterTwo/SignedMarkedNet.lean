import SmoothPoincare.MasterTwo.SignedClosedChart
import SmoothPoincare.MasterTwo.SignedHarmonicBoundary
import SmoothPoincare.MasterTwo.MarkedConformalComparison

/-! # Signed boundary-net estimate for one original marked pole member

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 0e13b02. Selected lead GPT-6.2 Astra/ultra. Actual serving settings unavailable.
-/
noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Integral.Measure
  DifferentialGeometry.Geometry.Operator DifferentialGeometry.Geometry.Riemannian.NormalCoordinates
  MeasureTheory Filter Metric Set
open scoped Manifold ContDiff Topology ENNReal RealInnerProductSpace
namespace SmoothPoincare.MasterTwo
set_option backward.isDefEq.respectTransparency false
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale} {C : SmoothPoleChart I M p} (d : RiemannianHodgeContract I g ν p s)
  (e : MarkedEndRadius I C) [SigmaCompactSpace (poleOpen p)]
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

local notation "μ" => poleGaugeVolume I e g
local notation "gₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
private abbrev netScale (x : poleOpen p) : PoleFibreScale :=
  (d.scale x.val).conformal (e.logFactor x)
local notation "tₑ" => netScale d e
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)

variable (c : PartialDiffeomorph I 𝓘₄ (poleOpen p) PoleModel ∞)

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem endScale_flat (q : (poleOpen p)) (a b : PoleCovector) :
    (tₑ q).dualMetric a b = a ((metricFlatMap gₑ q).symm b) := by
  rw [poleGaugeConformalScale_cometric I d e, inner_metricSharp]
  rfl

/-- Middle-degree energy transport on the actual physical shell.
The conformal factor is only required to be continuous on the chart target. -/
theorem signedChart_poleShellEnergy {ψ : PoleModel → ℝ} (hψ : ContinuousOn ψ c.target)
    (hg : SignedChartConformal c gₑ ψ)
    {S : Set PoleModel} (hS : MeasurableSet S) (hs : S ⊆ c.target)
    (β : DifferentialForm I (poleOpen p) 2)
    (hi : IntegrableOn (poleResidualEnergy d e β) (c.symm '' S) μ) :
    MemLp (signedChartFormCoordinates c β) 2 (volume.restrict S) ∧
      (∫ z in S, ‖signedChartFormCoordinates c β z‖ ^ 2) =
        ∫ q in c.symm '' S, poleResidualEnergy d e β q ∂μ := by
  classical
  let ψ₀ := c.target.piecewise ψ (fun _ => 0)
  have hmeas : Measurable ψ₀ := hψ.measurable_piecewise continuousOn_const c.open_target.measurableSet
  have hg₀ : SignedChartConformal c gₑ ψ₀ := fun z hz i j => by
    simpa only [ψ₀, piecewise_eq_of_mem _ _ _ hz] using hg z hz i j
  obtain ⟨hc, hvol⟩ := signedChart_shellVolume c gₑ ψ₀ hg₀ hS hs
  have hT : c.symm '' S ⊆ c.source := by rintro _ ⟨z,hz,rfl⟩; exact c.map_target (hs hz)
  have hsource : ∀ᵐ q ∂(μ).restrict (c.symm '' S), q ∈ c.source :=
    Measure.absolutelyContinuous_of_le (Measure.restrict_mono_set _ hT) |>.ae_le
      (ae_restrict_mem c.open_source.measurableSet)
  have hm : AEStronglyMeasurable (signedChartFormCoordinates c β) (volume.restrict S) := (((signedChartFormCoordinates_contDiffOn c β).continuousOn.mono hs).aestronglyMeasurable hS)
  apply signedShell_conformalEnergy hc hmeas hvol hm _ hi
  filter_upwards [hsource] with q hq
  have henergy := signedChart_formEnergy c gₑ ψ₀ tₑ (endScale_flat d e) hg₀ β (c.map_source hq)
  have hinv : c.symm.toPartialEquiv (c.toPartialEquiv q) = q := c.toPartialEquiv.left_inv hq
  rw [hinv] at henergy
  exact henergy

/-- The global residual cost of this marked input equals the physical negative
trial cost. Both squared energies are integrable on the original puncture. -/
theorem markedPoleResidualNormEq [CompactSpace M] [T2Space (TangentBundle I M)]
    (atlas : MarkedCartesianAtlas C e g) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (u : s.negativeResidue) (ω₀ : {w : poleSpace I d // C.HasMarkedPrincipalPart F w.val u.val})
    (A a : DifferentialForm I (poleOpen p) 1) (hω₀ : ω₀.val.val = (A + a).exteriorDerivative)
    {Ca Cd R₀ : ℝ} (hCa : 0 ≤ Ca) (hCd : 0 ≤ Cd)
    (ha : ∀ q, R₀ ≤ e.radius q → poleResidualPotentialLength (g := g) e a q ≤ Ca * e.radius q ^ (-(3 : ℝ)/2))
    (hd : ∀ q, R₀ ≤ e.radius q → poleResidualDerivativeLength d e a q ≤ Cd * e.radius q ^ (-(5 : ℝ)/2))
    : Integrable (poleResidualEnergy d e (ω₀.val.val - poleResidualPositivePart d e A.exteriorDerivative)) μ ∧
      Integrable (poleResidualEnergy d e (poleResidualNegativePart d e A.exteriorDerivative)) μ ∧
      poleResidualL2Norm d e (ω₀.val.val - poleResidualPositivePart d e A.exteriorDerivative) =
        poleResidualL2Norm d e (poleResidualNegativePart d e A.exteriorDerivative) := by
  apply poleResidualNormEq d e atlas F hn ho A a ω₀.val.val hω₀ _ hCa hCd ha hd
  intro q
  rw [PoleFibreScale.conformal_formStar]
  exact ((mem_poleSpace I d ω₀.val.val).mp ω₀.val.property).2.1 q

/-- The signed net estimate for the supplied member with the specified native principal
part. The same member occurs in the global end correction and at every chart point.
The test may be any constant Euclidean unit vector, including any self-dual unit form. -/
theorem poleSignedNetLowerBound [CompactSpace M] [T2Space (TangentBundle I M)]
    (atlas : MarkedCartesianAtlas C e g) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (u : s.negativeResidue) (ω₀ : {w : poleSpace I d // C.HasMarkedPrincipalPart F w.val u.val})
    (A a : DifferentialForm I (poleOpen p) 1) (hω₀ : ω₀.val.val = (A + a).exteriorDerivative)
    {Ca Cd R₀ : ℝ} (hCa : 0 ≤ Ca) (hCd : 0 ≤ Cd)
    (ha : ∀ q, R₀ ≤ e.radius q → poleResidualPotentialLength (g := g) e a q ≤ Ca * e.radius q ^ (-(3 : ℝ)/2))
    (hd : ∀ q, R₀ ≤ e.radius q → poleResidualDerivativeLength d e a q ≤ Cd * e.radius q ^ (-(5 : ℝ)/2))
    {ψ : PoleModel → ℝ} (hψ : ContinuousOn ψ c.target) (hg : SignedChartConformal c gₑ ψ)
    (hpos : SignedChartPositive c (fun q => (d.scale q.val).conformal (e.logFactor q))) {S Ω : Set PoleModel} (hS : MeasurableSet S) (hs : S ⊆ c.target)
    (hTrial : IntegrableOn (poleResidualEnergy d e (poleResidualPositivePart d e A.exteriorDerivative))
      (c.symm '' S) μ)
    {ℓ η : ℝ} (hℓ : 0 < ℓ) (hΩ : IsOpen Ω) (hb : Bornology.IsBounded Ω)
    (hDom : closure Ω ⊆ c.target) (hCover : ∀ x ∈ frontier Ω, ball x ℓ ⊆ S)
    (γ : EuclideanSpace ℝ (Fin 6)) (hγ : ‖γ‖ = 1)
    (net : Finset (frontier Ω)) (hne : net.Nonempty)
    (hnet : ∀ x ∈ frontier Ω, ∃ y ∈ net, dist x (y : PoleModel) ≤ η) :
    let Q := poleResidualPositivePart d e A.exteriorDerivative
    let E := poleResidualL2Norm d e (poleResidualNegativePart d e A.exteriorDerivative)
    let H := Real.sqrt (∫ q in c.symm '' S, poleResidualEnergy d e Q q ∂μ)
    ∀ z ∈ closure Ω,
      net.inf' hne (fun y => quarticBallKernelShellMoment ℓ S
        (fun x => ⟪signedChartFormCoordinates c Q x, γ⟫) y) -
        (Real.sqrt (24 / 5) / (Real.pi * ℓ ^ 2)) * E -
        η * (Real.sqrt (96 / 5) / (Real.pi * ℓ ^ 3)) * H ≤
          ⟪signedChartFormCoordinates c ω₀.val.val z, γ⟫ := by
  let W := ω₀.val.val
  let Q := poleResidualPositivePart d e A.exteriorDerivative
  let E := poleResidualL2Norm d e (poleResidualNegativePart d e A.exteriorDerivative)
  have hself : ∀ q, (tₑ q).formStar (W q) = W q := by
    intro q
    rw [PoleFibreScale.conformal_formStar]
    exact ((mem_poleSpace I d W).mp ω₀.val.property).2.1 q
  have hHarm := signedMarkedProjection_harmonic d ω₀.val c c.open_target Subset.rfl
    (fun _ hx => signedChart_formSelfDual c gₑ ψ tₑ (endScale_flat d e) hg hpos W hself hx) γ
  obtain ⟨hri, _, herr⟩ := markedPoleResidualNormEq d e atlas F hn ho u ω₀ A a hω₀ hCa hCd ha hd
  have energy (β : DifferentialForm I (poleOpen p) 2) (hβ : IntegrableOn (poleResidualEnergy d e β) (c.symm '' S) μ) :=
    signedChart_poleShellEnergy d e c hψ hg hS hs β hβ
  obtain ⟨hq, hqeq⟩ := energy Q hTrial
  obtain ⟨hr, hreq⟩ := energy (W - Q) hri.integrableOn
  have hsub : signedChartFormCoordinates c (W - Q) = fun z =>
      signedChartFormCoordinates c W z - signedChartFormCoordinates c Q z := by
    funext z
    apply WithLp.ofLp_injective
    let D : PoleModel →L[ℝ] PoleModel := mfderiv 𝓘₄ I c.symm z
    let L : PoleTwoForm →L[ℝ] PoleTwoForm :=
      ContinuousAlternatingMap.compContinuousLinearMapCLM D
    have hev : (W-Q) (c.symm z) = W (c.symm z) - Q (c.symm z) := by
      calc
        _ = W (c.symm z) + (-1 : ℝ) • Q (c.symm z) := DifferentialForm.sub_apply W Q _
        _ = _ := by
          rw [sub_eq_add_neg]
          exact congrArg (fun v => W (c.symm z) + v) (neg_one_smul ℝ (Q (c.symm z)))
    change flatCoordinateFormEquiv (L ((W-Q) (c.symm z))) =
      flatCoordinateFormEquiv (L (W (c.symm z))) - flatCoordinateFormEquiv (L (Q (c.symm z)))
    rw [hev, map_sub, map_sub]
  rw [hsub] at hr hreq
  apply quarticBallKernel_open_harmonic_signed_closure_lowerBound hℓ hS hΩ hb hDom
    (fun x hx => (hCover x hx).trans hs) hCover hγ hHarm hq hr _ _ net hne hnet
  · rw [hreq, ← herr]
    apply Real.sqrt_le_sqrt
    apply setIntegral_le_integral hri
    exact .of_forall fun q => (tₑ q).formMetric_nonneg _
  · exact (congrArg Real.sqrt hqeq).le

end SmoothPoincare.MasterTwo
