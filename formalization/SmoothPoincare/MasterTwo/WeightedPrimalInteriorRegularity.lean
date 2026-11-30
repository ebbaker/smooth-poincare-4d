import SmoothPoincare.MasterTwo.PrimalHessianCancellation
import SmoothPoincare.MasterTwo.PrimalSquareTests
import SmoothPoincare.MasterTwo.WeightedScalarInteriorInverse

/-! # Interior regularity of the represented physical primal value

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 2fe7e3148bd4. Actual serving settings unavailable.
-/

noncomputable section
open DifferentialGeometry DifferentialGeometry.Integral.Measure Set MeasureTheory Filter
open DifferentialGeometry.Analysis.Laplacian.ChartLocalLaplacian
  DifferentialGeometry.Analysis.Laplacian.MetricExtension
  DifferentialGeometry.Analysis.Sobolev.NirenbergEuclidean
open CategoryTheory.Limits
open scoped Manifold ContDiff Topology
namespace SmoothPoincare.MasterTwo
set_option backward.isDefEq.respectTransparency false
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {C : SmoothPoleChart I M p} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
local notation "X" => poleOpen p
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
local notation "N" => Module.finrank ℝ PoleModel
local notation "Idx" => Fin N
local notation "E₄" => EuclideanSpace ℝ Idx
local notation "κ" => toEuclidean (E := PoleModel)
private local instance : NeZero N := ⟨by simp [PoleModel]⟩

/-- The physical Green equation regularizes the original lowered primal value
on a neighborhood of the chart center. The weight is arbitrary and finite;
no local regularity or test-column identity is required of the caller. -/
theorem represented_primal_chart_smooth_germ [SigmaCompactSpace X] {δ : ℝ}
    {z : PoleGaugeSobolevCompletion I e g δ} {V : (x : X) → TangentSpace I x}
    {J : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z V J) (q : X)
    (h : MarkedPrimalChartEquation d e V q) : HasSmoothPrimalChartGerm (g := g) e V q := by
  classical
  let c := extChartAt I q
  let z₀ := κ (c q)
  obtain ⟨R, hR, hball, t, hn, ht⟩ := exists_markedPrimalSquareFrame d e q
  let Ω := Metric.ball z₀ R
  have hsub : closure Ω ⊆ chartTargetEuclid (I := I) q := Metric.closure_ball_subset_closedBall.trans hball
  have hK : IsCompact (closure Ω) := (isCompact_closedBall z₀ R).of_isClosed_subset
    isClosed_closure Metric.closure_ball_subset_closedBall
  obtain ⟨_, _, _, _, _, B, hB, _⟩ := exists_chart_metric_bilinearForm (I := I) hₑ q hK hsub
  let a (i k : Idx) : ℝ := -(if k = i then 1 else 0)
  obtain ⟨b, hb, tests⟩ := primalSquareTests_of_principal_contraction d e q hK hsub B a t hn (by
    intro y hy i j S hs
    let x := c.symm ((κ).symm y)
    have hchart : (κ).symm y ∈ c.target := toEuclidean_symm_mem_target (hsub (subset_closure hy))
    have hx : x ∈ c.source := c.map_target hchart
    simp_rw [hB y (subset_closure hy)]
    exact markedTransposeEuclideanPrincipalCoeff_contract d e q (hsub (subset_closure hy))
      a t i j S hs (fun k => (markedPrimalSquareFrame_scalar d e hx i k).symm)
      (fun k => ht i k hy))
  exact represented_primal_germ_of_square_tests d e rep q h hR hsub B
    (fun y hy => hB y (subset_closure hy)) b hb tests

private local instance : MeasurableSpace M := borel _
private local instance : BorelSpace M := ⟨rfl⟩
private local instance : MeasurableSpace X := borel _
private local instance : BorelSpace X := ⟨rfl⟩

/-- A represented weak null has the same value almost everywhere as the sharp
of a global smooth one-form on the puncture, at every real weight. -/
theorem smooth_represented_primal_null [SigmaCompactSpace X] {δ : ℝ}
    {z : PoleGaugeSobolevCompletion I e g δ} {V : (x : X) → TangentSpace I x}
    {J : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z V J)
    (weak : ∀ v : poleGaugeTargetTests I d, ∫ x, (hₑ).inner x (V x)
      (polePotentialSharp I hₑ (markedFullTranspose d e v).val x) ∂poleGaugeVolume I e g = 0) :
    ∃ a : DifferentialForm I X 1, ∀ᵐ x ∂poleGaugeVolume I e g,
      V x = polePotentialSharp I hₑ a x :=
  smooth_primal_of_euclidean_chart_germs d e rep weak
    (fun q hq => represented_primal_chart_smooth_germ d e rep q hq)

/-- The midpoint primal germ implication for the marked inverse. -/
theorem marked_primal_interior_entry [SigmaCompactSpace X] : MarkedPrimalInteriorEntry d e :=
  fun _ _ _ rep q h => represented_primal_chart_smooth_germ d e rep q h

variable {d e} [T2Space (TangentBundle I M)] [CompactSpace M] [SigmaCompactSpace (poleOpen p)]
  [PreconnectedSpace (poleOpen p)] [NoncompactSpace (poleOpen p)]
  {A : MarkedCartesianAtlas C e g}
local notation "mid" => (-(3/2) : ℝ)

/-- The original marked inverse after both local puncture regularity inputs
have been proved. Compact Hodge regularity, annular estimates, cohomology
and the two separate weighted operator hypotheses remain explicit. -/
theorem MarkedFiniteAtlasNorms.inverse_of_compact_and_annular_inputs (N₀ : MarkedFiniteAtlasNorms d A)
    (δ : ℝ) (hl : -3 < δ) (hr : δ < 0)
    (fredholm : δ ∉ flatAngularExceptionalWeights → (N₀.complexOperator δ).IsFredholm)
    (stability : (∀ σ ∈ uIcc (3/2 : ℝ) (-δ), -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e δ ⊆ markedPrimalNullValues d e mid ∧
      N₀.formalAdjointNullTests δ ⊆ N₀.formalAdjointNullTests mid)
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ v w, g.inner p (F₀ v) (F₀ w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F₀) (annular : MarkedAnnularEuclideanInputs g C)
    (compactReg : ∀ F : M → PoleTwoForm, CompactPoleL1WeakNegative d F →
      ∃ B : DifferentialForm I M 2,
        (fun q => (B q : PoleTwoForm)) =ᵐ[riemannianVolumeMeasure I M g] F ∧ B.exteriorDerivative = 0)
    (h₁ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := X) 1))
    (h₂ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) 2)) :
    ∃ E : PoleGaugeSobolevCompletion I e g δ ≃L[ℝ] PoleGaugeL2Completion I d e δ,
      E.toContinuousLinearMap = markedGaugeRealization d e δ :=
  N₀.inverse_of_primal_and_compact_inputs δ hl hr fredholm stability F₀ hn ho
    (marked_primal_interior_entry d e) hpos annular compactReg h₁ h₂

end SmoothPoincare.MasterTwo
