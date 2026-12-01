import SmoothPoincare

/-! Independent bounded E replay for Edward B. Baker III with OpenAI Codex
assistance, 30 November 2026. Starting checkout fa997b9bb68c with the
working native-chart sources. Actual serving settings unavailable. -/

noncomputable section

open DifferentialGeometry Filter Set CategoryTheory.Limits
open scoped ContDiff Manifold RealInnerProductSpace Topology

namespace SmoothPoincare.MasterTwo.CoefficientCoreReplay

/-- The widened switch has its published contrast floor at the physical
midpoint of the tested strip. -/
theorem widened_midstrip_fixture :
    IntrinsicEntry.widenedPauseStripCoordinate (7 / 100 : ℝ) = 7 / 40 ∧
      114 < IntrinsicEntry.widenedPauseStripContrastFloor (7 / 40 : ℝ) := by
  refine ⟨by norm_num [IntrinsicEntry.widenedPauseStripCoordinate], ?_⟩
  exact IntrinsicEntry.widenedPauseStripContrastFloor_gt_114
    (by constructor <;> norm_num : (7 / 40 : ℝ) ∈ Icc (3 / 20) (1 / 5))

/-- The four signed frozen rows on a jet that exercises all four signs. -/
theorem signed_row_fixture :
    markedFourRows flatCartesianGram 0 (![7, 8, 9, 10] : Fin 4 → ℝ)
      (fun ij => (![1, -2, 3, -4] : Fin 4 → ℝ) ij.1 *
        (![2, 3, 5, 7] : Fin 4 → ℝ) ij.2) = ![17, 48, 1, -4] := by
  rw [markedFourRows, markedFramedJet_flat_rankOne, flatWeightedSymbol_mulVec]
  have hzero : Fin.cons (0 : ℝ) (0 : Fin 3 → ℝ) = (0 : Fin 4 → ℝ) := by
    funext i
    induction i using Fin.cases <;> rfl
  simp only [Pi.zero_apply, zero_mul, Finset.sum_const_zero, hzero, add_zero]
  funext i
  fin_cases i <;> norm_num [Fin.sum_univ_four]

section Inverse

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}

omit [I.Boundaryless] [T2Space M] in
theorem fixed_graph_fixture (annular : MarkedAnnularRemainingInputs g C) :
    (annular.toEuclideanInputs g C).graphConstant = 1 ∧
      (annular.toEuclideanInputs g C).cut = markedAnnularCutoffs ∧
      (annular.toEuclideanInputs g C).coefficientConstant * annular.tolerance ≤ 1 / 2 :=
  ⟨rfl, rfl, annular.absorptionSmall⟩

omit [I.Boundaryless] [T2Space M] in
/-- The ordered 2,1 derivative of the fourth row has the same defect
bound on and off the coefficient-control annulus. -/
theorem mixed_defect_fixture {R ε : ℝ} {w : AnnularColumn}
    (hw : ContDiff ℝ ∞ w) (hs : tsupport w ⊆ rescaledAnnulus)
    (hε : 0 ≤ ε) (hclose : MarkedAnnularCoefficientClose g C R ε)
    (hreg : ∀ a y, y ∈ rescaledClosedAnnulus → ContDiffAt ℝ 2 (rescaledAnnularRow g C R a) y)
    (y : PoleModel) :
    annularPartial (![2, 1] : Fin 2 → Fin 4)
        (fun x => (rescaledAnnularOperator g C R w - rescaledAnnularFlatOperator w) x 3) y ^ 2 ≤
      (80 * ε) ^ 2 * annularJetEnergy 3 w y := by
  exact annularOperatorDifference_partial_sq_le g C hw hs hε hclose hreg
    2 2 (by decide) ![2, 1] 3 y

variable [T2Space (TangentBundle I M)]

/-- The fixed tolerance spends exactly half the graph bound, uniformly in
the radius, derivative order and supported test. -/
theorem half_budget_product_fixture (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) :
    ∀ᶠ R : ℝ in atTop, ∀ (n : Fin 3) (w : AnnularColumn), ContDiff ℝ ∞ w →
      HasCompactSupport w → tsupport w ⊆ rescaledAnnulus →
      annularSobolevNorm n.val univ (rescaledAnnularFlatOperator w) ≤
        annularSobolevNorm n.val univ (rescaledAnnularOperator g C R w) +
          (1 / 2) * annularSobolevNorm (n.val + 1) univ w := by
  simpa only [show (800 : ℝ) * (1 / 1600) = 1 / 2 by norm_num] using
    markedAnnularCoefficientProduct_atTop g C F hn ho (by norm_num : (0 : ℝ) < 1 / 1600)

theorem assembled_annular_floor_fixture (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (annular : MarkedAnnularCutoffEmbeddingInputs g C) :
    let data := annular.toRemainingInputs g C F hn ho
    annular.cutoffFloor ≤ data.radiusFloor ∧ data.coefficientConstant * data.tolerance = 1 / 2 := by
  constructor
  · change annular.cutoffFloor ≤ max 1 (max annular.cutoffFloor _)
    exact (le_max_left _ _).trans (le_max_right _ _)
  · change (800 : ℝ) * (1 / 1600) = 1 / 2
    norm_num

variable [CompactSpace M] [SigmaCompactSpace (poleOpen p)]
  [PreconnectedSpace (poleOpen p)] [NoncompactSpace (poleOpen p)]
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s} {e : MarkedEndRadius I C}
  {A : MarkedCartesianAtlas C e g}

/-- At the midpoint the stability implication is supplied by the identical
physical primal and adjoint null spaces. -/
theorem midpoint_inverse_fixture
    (N : MarkedFiniteAtlasNorms d A)
    (fredholm : (-(3 / 2) : ℝ) ∉ flatAngularExceptionalWeights →
      (N.complexOperator (-(3 / 2) : ℝ)).IsFredholm)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F) (annular : MarkedAnnularRemainingInputs g C)
    (h₁ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := poleOpen p) 1))
    (h₂ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) 2)) :
    ∃ E : PoleGaugeSobolevCompletion I e g (-(3 / 2) : ℝ) ≃L[ℝ]
        PoleGaugeL2Completion I d e (-(3 / 2) : ℝ),
      E.toContinuousLinearMap = markedGaugeRealization d e (-(3 / 2) : ℝ) :=
  N.inverse_of_remaining_annular_and_global_inputs (-(3 / 2) : ℝ)
    (by norm_num) (by norm_num) fredholm (fun _ => ⟨Subset.rfl, Subset.rfl⟩)
    F hn ho hpos annular h₁ h₂

/-- At the midpoint the coefficient estimate is internal to the inverse.
Only the cutoff and embedding estimates remain as annular inputs. -/
theorem midpoint_coefficient_inverse_fixture
    (N : MarkedFiniteAtlasNorms d A)
    (fredholm : (-(3 / 2) : ℝ) ∉ flatAngularExceptionalWeights →
      (N.complexOperator (-(3 / 2) : ℝ)).IsFredholm)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F) (annular : MarkedAnnularCutoffEmbeddingInputs g C)
    (h₁ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := poleOpen p) 1))
    (h₂ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) 2)) :
    ∃ E : PoleGaugeSobolevCompletion I e g (-(3 / 2) : ℝ) ≃L[ℝ]
        PoleGaugeL2Completion I d e (-(3 / 2) : ℝ),
      E.toContinuousLinearMap = markedGaugeRealization d e (-(3 / 2) : ℝ) :=
  N.inverse_of_cutoff_embedding_and_global_inputs (-(3 / 2) : ℝ)
    (by norm_num) (by norm_num) fredholm (fun _ => ⟨Subset.rfl, Subset.rfl⟩)
    F hn ho hpos annular h₁ h₂

end Inverse

section Core

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  [CompactSpace M]
  {p : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s}

/-- A positive lower bound can come from each closed region's own margin.
The covered set is the complement of the end of the same marked member. -/
theorem closed_core_fixture (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (u : s.negativeResidue) (hu : u.val ≠ 0)
    (poleForm : {w : poleSpace I d // C.HasMarkedPrincipalPart F w.val u.val}) :
    ∃ r > 0, Metric.ball (0 : PoleModel) r ⊆ C.chart.target ∧
      IsCompact (C.markedPoleEnd r)ᶜ ∧
      ∀ (n : ℕ) (c : Fin n → PartialDiffeomorph I 𝓘(ℝ, PoleModel) (poleOpen p) PoleModel ∞)
        (Ω : Fin n → Set PoleModel) (γ : Fin n → EuclideanSpace ℝ (Fin 6)) (m : Fin n → ℝ),
        (∀ i, closure (Ω i) ⊆ (c i).target) →
        ((C.markedPoleEnd r)ᶜ ⊆ ⋃ i, (c i).symm '' closure (Ω i)) →
        (∀ i, 0 < m i) →
        (∀ i z, z ∈ closure (Ω i) → m i ≤
          ⟪signedChartFormCoordinates (c i) poleForm.val.val z, γ i⟫) →
        ∀ q, poleForm.val.val q ≠ 0 := by
  obtain ⟨r, hr, htarget, _, hcompact, happly⟩ := poleForm.property.exists_end_with_signedCover hu
  refine ⟨r, hr, htarget, hcompact, fun _ c Ω γ m hsub hcover hpos hpoint => ?_⟩
  exact happly c (fun i => closure (Ω i)) γ hsub hcover
    (fun i z hz => (hpos i).trans_le (hpoint i z hz))

end Core

/-- The measured round cost gives both its exact value and its strict margin. -/
theorem round_bracket_fixture :
    let m := 1 - (1 / 1024 : ℝ) * (Real.sqrt (96 / 5) / (Real.pi * (1 / 4 : ℝ) ^ 3)) *
      Real.sqrt (5 * Real.pi ^ 2 / 2)
    m = 1 - Real.sqrt 3 / 4 ∧ 1 / 2 < m :=
  ⟨roundCoreTrialBracket, roundCoreTrialBracket_gt_half⟩

/-- The signed cap lower bound is used in squared norm form, as in Stokes. -/
theorem cap_bracket_fixture {E H η : ℝ} (hEnonneg : 0 ≤ E)
    (hE : 191 < E ^ 2) (hH : 0 ≤ H) (hη : 0 ≤ η) :
    1 - (Real.sqrt (24 / 5) / (Real.pi * (1 / 50 : ℝ) ^ 2)) * E -
      η * (Real.sqrt (96 / 5) / (Real.pi * (1 / 50 : ℝ) ^ 3)) * H < -20000 := by
  apply nativeSecondCapTrialBracket_lt_negTwentyThousand _ hH hη
  by_contra! h
  have hsq := mul_le_mul h h hEnonneg (by norm_num : (0 : ℝ) ≤ 13)
  nlinarith

/-- A finite net with exact unit moments gives a strict positive margin
on the entire concrete closed unit ball and in particular at its center. -/
theorem round_chart_positive_fixture (γ : EuclideanSpace ℝ (Fin 6)) (hγ : ‖γ‖ = 1) :
    let Ω := Metric.ball (0 : BallKernelSpace) 1
    let S := Metric.ball (0 : BallKernelSpace) (3 / 2) \ Metric.closedBall 0 (1 / 2)
    ∃ net : Finset (frontier Ω), net.Nonempty ∧
      (∀ x ∈ frontier Ω, ∃ y ∈ net, dist x (y : BallKernelSpace) ≤ 1 / 1024) ∧
      (∀ y ∈ net, quarticBallKernelShellMoment (1 / 4) S (fun _ => ⟪γ, γ⟫) y = 1) ∧
      (∀ z ∈ closure Ω, (1 / 2 : ℝ) < ⟪(fun _ : BallKernelSpace => γ) z, γ⟫) := by
  obtain ⟨net, hne, hnet, hm, hmargin⟩ := roundCoreTrialChart γ hγ
  have h := roundCoreTrialBracket_gt_half
  rw [roundCoreTrialBracket] at h
  exact ⟨net, hne, hnet, hm, fun z hz => h.trans_le (hmargin z hz)⟩

#check @MarkedAnnularRemainingInputs.toEuclideanInputs
#print axioms MarkedAnnularRemainingInputs.toEuclideanInputs
#check @MarkedFiniteAtlasNorms.inverse_of_remaining_annular_and_global_inputs
#print axioms MarkedFiniteAtlasNorms.inverse_of_remaining_annular_and_global_inputs
#check @SmoothPoleChart.HasMarkedPrincipalPart.exists_end_with_signedCover
#print axioms SmoothPoleChart.HasMarkedPrincipalPart.exists_end_with_signedCover
#print axioms signed_row_fixture
#print axioms widened_midstrip_fixture
#print axioms fixed_graph_fixture
#print axioms midpoint_inverse_fixture
#print axioms closed_core_fixture
#check @annularOperatorDifference_partial_sq_le
#print axioms annularOperatorDifference_partial_sq_le
#print axioms mixed_defect_fixture
#check @eventually_markedAnnularCoefficientProduct
#print axioms eventually_markedAnnularCoefficientProduct
#check @markedAnnularCoefficientProduct_atTop
#print axioms markedAnnularCoefficientProduct_atTop
#check @MarkedAnnularCutoffEmbeddingInputs.toRemainingInputs
#print axioms MarkedAnnularCutoffEmbeddingInputs.toRemainingInputs
#check @MarkedFiniteAtlasNorms.inverse_of_cutoff_embedding_and_global_inputs
#print axioms MarkedFiniteAtlasNorms.inverse_of_cutoff_embedding_and_global_inputs
#print axioms half_budget_product_fixture
#print axioms assembled_annular_floor_fixture
#print axioms midpoint_coefficient_inverse_fixture
#check roundCoreTrialBracket
#print axioms roundCoreTrialBracket
#check roundCoreTrialBracket_gt_half
#print axioms roundCoreTrialBracket_gt_half
#check @nativeSecondCapTrialBracket_lt_negTwentyThousand
#print axioms nativeSecondCapTrialBracket_lt_negTwentyThousand
#print axioms round_bracket_fixture
#print axioms cap_bracket_fixture
#check @roundCoreTrialChart
#print axioms roundCoreTrialChart
#print axioms round_chart_positive_fixture

end SmoothPoincare.MasterTwo.CoefficientCoreReplay
