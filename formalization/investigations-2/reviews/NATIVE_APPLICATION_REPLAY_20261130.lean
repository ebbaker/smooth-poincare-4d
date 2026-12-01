import SmoothPoincare.MasterTwo.AnnularFlatGraph
import SmoothPoincare.MasterTwo.CompactHodgeAnnularCutoffs
import SmoothPoincare.MasterTwo.SignedChartGeometry
import SmoothPoincare.MasterTwo.SignedClosedChartCartesian
import SmoothPoincare.MasterTwo.SignedMarkedNet
import SmoothPoincare.MasterTwo.SignedPoleEnd
import SmoothPoincare.MasterTwo.WeightedEndDomains
import SmoothPoincare.MasterTwo.WeightedFlatProjection
import SmoothPoincare.MasterTwo.WeightedNegativeFrameGram
import Mathlib.Analysis.Calculus.DifferentialForm.Basic

/-! Independent bounded E replay for Edward B. Baker III with OpenAI Codex assistance,
30 November 2026. Input 0e13b02 with the native chart and annular graph candidates.
Selected lead GPT-6.2 Astra/ultra, replay configured GPT-6.2 Sol/ultra.
Actual serving settings unavailable. -/

noncomputable section
open Filter Matrix Set MeasureTheory
open scoped BigOperators RealInnerProductSpace ContDiff Topology

namespace SmoothPoincare.MasterTwo.NativeApplicationReplay

theorem usual_positive_at_inverted_end (t : ℝ) :
    flatCoordinateStar (![t, 0, 0, 0, 0, t] : Fin 6 → ℝ) = ![t, 0, 0, 0, 0, t] := by
  funext j
  fin_cases j <;> simp [flatCoordinateStar]

/-- Pullback by reflection in the first coordinate changes the 01 coefficient's sign. -/
theorem reflected_first_positive_basis (t : ℝ) :
    flatCoordinateStar (![-t, 0, 0, 0, 0, t] : Fin 6 → ℝ) =
      -(![-t, 0, 0, 0, 0, t] : Fin 6 → ℝ) := by
  funext j
  fin_cases j <;> simp [flatCoordinateStar]

theorem flat_symbol_nonaxis_replay :
    let S := flatWeightedSymbol (![1, -2, 3, -4] : Fin 4 → ℝ)
    Sᵀ * S = (30 : ℝ) • (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
  dsimp only
  rw [flatWeightedSymbol_transpose_mul]
  norm_num [flatWeightedNormSq, Fin.sum_univ_four]

/-- The flat test already has the actual inverted end's signed matrix. -/
theorem annular_flat_signed_row_replay (w : AnnularColumn) (x : PoleModel)
    (hw : DifferentiableAt ℝ w x) :
    rescaledAnnularFlatOperator w x = flatWeightedD0 w x := by
  rw [rescaledAnnularFlatOperator, markedFourRows_flat, flatWeightedD0]
  apply Finset.sum_congr rfl
  intro j _
  congr 1
  ext k
  let ev : (Fin 4 → ℝ) →L[ℝ] ℝ := ContinuousLinearMap.proj k
  have he : HasFDerivAt (fun z => w z k) (ev.comp (fderiv ℝ w x)) x :=
    ev.hasFDerivAt.comp x hw.hasFDerivAt
  unfold rescaledOrdinaryJet
  rw [he.fderiv]
  rfl


theorem midpoint_pairing_replay {r : ℝ} (h : 0 < r) :
    endAdjointWeight (-(3 / 2) : ℝ) = -(3 / 2) ∧
      r ^ (-4 : ℝ) * (r ^ (5 / 2 : ℝ) * r ^ (3 / 2 : ℝ)) = 1 := by
  refine ⟨(endAdjointWeight_eq_self_iff _).2 (by ring), ?_⟩
  have ht := endAdjointWeight_density_product h (-(3 / 2) : ℝ)
  rw [show -( -(3 / 2 : ℝ) - 1) = 5 / 2 by ring,
    show -endAdjointWeight (-(3 / 2) : ℝ) = 3 / 2 by unfold endAdjointWeight; ring] at ht
  exact ht

theorem midpoint_mass_density_replay {r : ℝ} (h : 0 < r) :
    r ^ (-4 : ℝ) * (r ^ (3 / 2 : ℝ)) ^ (2 : ℕ) = r⁻¹ := by
  rw [pow_two, ← Real.rpow_add h, ← Real.rpow_add h,
    show (-4 : ℝ) + (3 / 2 + 3 / 2) = -1 by norm_num, Real.rpow_neg_one]

private def coordLinear (i : Fin 4) : PoleModel →L[ℝ] ℝ :=
  (weightedCartesianTangentBasis.dualBasis i).toContinuousLinearMap

-- In the increasing 01, 02, 03, 12, 13, 23 slots this is (x₀,-x₃,0,0,x₃,x₀).
private def affinePositive : PoleModel →L[ℝ] PoleTwoForm :=
  (coordLinear 0).smulRight (flatCartesianWedgeForm 0 + flatCartesianWedgeForm 5) -
  (coordLinear 3).smulRight (flatCartesianWedgeForm 1 - flatCartesianWedgeForm 4)

private theorem wedge_evaluation (a : Fin 6) (v : Fin 2 → PoleModel) :
    flatCartesianWedgeForm a v =
      coordLinear (increasingPair a 0) (v 0) * coordLinear (increasingPair a 1) (v 1) -
      coordLinear (increasingPair a 0) (v 1) * coordLinear (increasingPair a 1) (v 0) := by
  simp [flatCartesianWedgeForm, covariantExteriorBridge_apply_ιMulti, Matrix.det_fin_two,
    coordLinear, mul_comm]

theorem affinePositive_closed (x : PoleModel) : extDeriv affinePositive x = 0 := by
  rw [extDeriv, affinePositive.hasFDerivAt.fderiv]
  ext v
  have h0 : (0 : Fin 3).removeNth v = ![v 1, v 2] := by
    ext i
    fin_cases i <;> rfl
  have h1 : (1 : Fin 3).removeNth v = ![v 0, v 2] := by
    ext i
    fin_cases i <;> rfl
  have h2 : (2 : Fin 3).removeNth v = ![v 0, v 1] := by
    ext i
    fin_cases i <;> rfl
  rw [ContinuousAlternatingMap.alternatizeUncurryFin_apply, Fin.sum_univ_three, h0, h1, h2]
  simp [affinePositive, wedge_evaluation, increasingPair]
  ring

theorem affinePositive_selfDual (x : PoleModel) :
    flatCoordinateStar (flatCoordinateFormEquiv (affinePositive x)) =
      flatCoordinateFormEquiv (affinePositive x) := by
  simp only [affinePositive, _root_.sub_apply, ContinuousLinearMap.smulRight_apply,
    map_sub, map_smul, map_add, flatCartesianWedgeForm_coordinates]
  funext i
  fin_cases i <;> simp [flatCoordinateStar, Pi.smul_apply]

theorem affinePositive_harmonic (γ : EuclideanSpace ℝ (Fin 6)) :
    InnerProductSpace.HarmonicOnNhd
      (fun x => ⟪signedCartesianCoefficients (affinePositive x), γ⟫) univ :=
  signedCartesianProjection_harmonic isOpen_univ affinePositive
    (fun _ _ => affinePositive.contDiff.contDiffAt)
    (fun x _ => affinePositive_closed x) (fun x _ => affinePositive_selfDual x) γ

theorem constant_conformal_volume_energy_replay :
    (Matrix.of (signedConformalGram (Real.log 2))).det = 256 ∧
      cartesianExteriorCometric (signedConformalGram (Real.log 2)) 0 0 = 1 / 16 ∧
      cartesianExteriorCometric (signedConformalGram (Real.log 2)) 0 5 = 0 := by
  have h : Real.exp (4 * Real.log 2) = 16 := by
    rw [show (4 : ℝ) = (4 : ℕ) by norm_num, Real.exp_nat_mul, Real.exp_log (by norm_num)]
    norm_num
  rw [signedConformalGram_det, signedConformalGram_minors, signedConformalGram_minors,
    h, Real.exp_neg, h]
  norm_num

theorem annular_flat_graph_all_orders_replay (w : AnnularColumn)
    (hw : ContDiff ℝ ∞ w) (hc : HasCompactSupport w) (hs : tsupport w ⊆ rescaledAnnulus) :
    annularSobolevNorm 1 univ w ≤ annularSobolevNorm 0 univ (rescaledAnnularFlatOperator w) +
        annularSobolevNorm 0 univ w ∧
    annularSobolevNorm 2 univ w ≤ annularSobolevNorm 1 univ (rescaledAnnularFlatOperator w) +
        annularSobolevNorm 1 univ w ∧
    annularSobolevNorm 3 univ w ^ 2 = annularSobolevNorm 2 univ (rescaledAnnularFlatOperator w) ^ 2 +
        annularSobolevNorm 0 univ w ^ 2 :=
  ⟨by simpa using annularFlatGraph 0 w hw hc hs,
    by simpa using annularFlatGraph 1 w hw hc hs, annularFlatGraph_sq 2 hw hc⟩

section Native
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Riemannian.NormalCoordinates
open scoped Manifold

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale} {C : SmoothPoleChart I M p} (d : RiemannianHodgeContract I g ν p s)
  (e : MarkedEndRadius I C) [SigmaCompactSpace (poleOpen p)] [CompactSpace M]
  [T2Space (TangentBundle I M)]

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

/-- One strict signed bound implies nonvanishing of the original marked member. -/
theorem native_positive_margin_replay
    (c : PartialDiffeomorph I (𝓘(ℝ, PoleModel)) (poleOpen p) PoleModel ∞)
    (atlas : MarkedCartesianAtlas C e g) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[nhds p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (u : s.negativeResidue) (ω₀ : {w : poleSpace I d // C.HasMarkedPrincipalPart F w.val u.val})
    (A a : DifferentialForm I (poleOpen p) 1) (hω : ω₀.val.val = (A + a).exteriorDerivative)
    {Ca Cd R₀ : ℝ} (hCa : 0 ≤ Ca) (hCd : 0 ≤ Cd)
    (ha : ∀ q, R₀ ≤ e.radius q → poleResidualPotentialLength (g := g) e a q ≤ Ca * e.radius q ^ (-(3 : ℝ)/2))
    (hd : ∀ q, R₀ ≤ e.radius q → poleResidualDerivativeLength d e a q ≤ Cd * e.radius q ^ (-(5 : ℝ)/2))
    {ψ : PoleModel → ℝ} (hψ : ContinuousOn ψ c.target)
    (hg : SignedChartConformal c (poleEndMetric I g p e.logFactor e.smooth_logFactor) ψ)
    (hpos : SignedChartPositive c fun q => (d.scale q.val).conformal (e.logFactor q))
    {S Ω : Set PoleModel} (hS : MeasurableSet S) (hs : S ⊆ c.target)
    (hTrial : IntegrableOn (poleResidualEnergy d e (poleResidualPositivePart d e A.exteriorDerivative))
      (c.symm '' S) (poleGaugeVolume I e g))
    {ℓ η : ℝ} (hℓ : 0 < ℓ) (hΩ : IsOpen Ω) (hb : Bornology.IsBounded Ω)
    (hDom : closure Ω ⊆ c.target) (hCover : ∀ x ∈ frontier Ω, Metric.ball x ℓ ⊆ S)
    (γ : EuclideanSpace ℝ (Fin 6)) (hγ : ‖γ‖ = 1)
    (net : Finset (frontier Ω)) (hne : net.Nonempty)
    (hnet : ∀ x ∈ frontier Ω, ∃ y ∈ net, dist x (y : PoleModel) ≤ η)
    (hmargin :
      0 < net.inf' hne (fun y => quarticBallKernelShellMoment ℓ S
        (fun x => ⟪signedChartFormCoordinates c (poleResidualPositivePart d e A.exteriorDerivative) x, γ⟫) y) -
        (Real.sqrt (24 / 5) / (Real.pi * ℓ ^ 2)) *
          poleResidualL2Norm d e (poleResidualNegativePart d e A.exteriorDerivative) -
        η * (Real.sqrt (96 / 5) / (Real.pi * ℓ ^ 3)) *
          Real.sqrt (∫ q in c.symm '' S,
            poleResidualEnergy d e (poleResidualPositivePart d e A.exteriorDerivative) q
              ∂poleGaugeVolume I e g)) :
    ∀ z ∈ closure Ω, ω₀.val.val (c.symm z) ≠ 0 := by
  intro z hz
  have hsigned := poleSignedNetLowerBound d e c atlas F hn ho u ω₀ A a hω hCa hCd ha hd
    hψ hg hpos hS hs hTrial hℓ hΩ hb hDom hCover γ hγ net hne hnet z hz
  exact ne_zero_of_signedChartFormCoordinates_pos c ω₀.val.val z γ (hmargin.trans_le hsigned)

omit [SigmaCompactSpace (poleOpen p)] [T2Space (TangentBundle I M)] in
/-- A two-chart cover may use two different test directions of the same member.
The two regions must cover the exact compact complement of the chosen end. -/
theorem marked_end_two_chart_replay
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (u : s.negativeResidue) (hu : u.val ≠ 0)
    (ω₀ : {w : poleSpace I d // C.HasMarkedPrincipalPart F w.val u.val}) :
    ∃ r > 0, (∀ q ∈ C.markedPoleEnd r, ω₀.val.val q ≠ 0) ∧
      IsCompact (C.markedPoleEnd r)ᶜ ∧
      ∀ (c : Fin 2 → PartialDiffeomorph I (𝓘(ℝ, PoleModel)) (poleOpen p) PoleModel ∞)
        (D : Fin 2 → Set PoleModel) (γ : Fin 2 → EuclideanSpace ℝ (Fin 6)),
        (∀ i, D i ⊆ (c i).target) →
        ((C.markedPoleEnd r)ᶜ ⊆ (c 0).symm '' D 0 ∪ (c 1).symm '' D 1) →
        (∀ i z, z ∈ D i → 0 < ⟪signedChartFormCoordinates (c i) ω₀.val.val z, γ i⟫) →
        ∀ q, ω₀.val.val q ≠ 0 := by
  obtain ⟨r, hr, _, hend, hcompact, happly⟩ := ω₀.property.exists_end_with_signedCover hu
  refine ⟨r, hr, hend, hcompact, fun c D γ htarget hcover hpos => ?_⟩
  refine happly c D γ htarget (fun q hq => Set.mem_iUnion.mpr ?_) hpos
  rcases hcover hq with h₀ | h₁
  · exact ⟨0, h₀⟩
  · exact ⟨1, h₁⟩

end Native

#check norm_rescaled_poleInversion_pullback
#print axioms norm_rescaled_poleInversion_pullback
#check SmoothPoleChart.HasMarkedPrincipalPart.exists_end_with_signedCover
#print axioms SmoothPoleChart.HasMarkedPrincipalPart.exists_end_with_signedCover
#check signedChartProjection_harmonic
#print axioms signedChartProjection_harmonic
#check signedChart_poleShellEnergy
#print axioms signedChart_poleShellEnergy
#check markedPoleResidualNormEq
#print axioms markedPoleResidualNormEq
#check poleSignedNetLowerBound
#print axioms poleSignedNetLowerBound
#print axioms native_positive_margin_replay
#print axioms marked_end_two_chart_replay
#check signedChart_shellVolume
#print axioms signedChart_shellVolume
#check signedChart_formEnergy
#print axioms signedChart_formEnergy
#check signedChart_formSelfDual
#print axioms signedChart_formSelfDual
#check annularFlatGraph
#print axioms annularFlatGraph
#check annularFlatGraph_sq
#print axioms annularFlatGraph_sq
#print axioms affinePositive_harmonic
#print axioms constant_conformal_volume_energy_replay
#print axioms annular_flat_graph_all_orders_replay
#print axioms flat_symbol_nonaxis_replay
#print axioms usual_positive_at_inverted_end
#print axioms reflected_first_positive_basis
#print axioms annular_flat_signed_row_replay
#print axioms midpoint_pairing_replay
#print axioms midpoint_mass_density_replay

end SmoothPoincare.MasterTwo.NativeApplicationReplay
