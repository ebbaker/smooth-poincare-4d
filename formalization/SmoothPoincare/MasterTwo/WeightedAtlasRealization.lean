import SmoothPoincare.MasterTwo.WeightedSplitPatchSource
import SmoothPoincare.MasterTwo.WeightedCommonExterior
import SmoothPoincare.MasterTwo.WeightedPartitionFrames
import SmoothPoincare.MasterTwo.WeightedPartitionCutoffBound
import SmoothPoincare.MasterTwo.WeightedPartitionImport

/-! # The completed operator on one finite marked cover
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 5d8c849. The differentiated potential cutoffs and the target frame
patches use one set of functions, selected before either real weight. -/
noncomputable section
open DifferentialGeometry MeasureTheory Filter Set
open scoped Manifold ContDiff Topology
namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  [T2Space (TangentBundle I M)] {p : M} [SigmaCompactSpace (poleOpen p)]
  {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale} {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}
  (d : RiemannianHodgeContract I g ν p s) (A : MarkedCartesianAtlas C e g)
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩
local notation "X" => poleOpen p
local notation "μ" => poleGaugeVolume I e g

structure MarkedFiniteAtlasNorms where
  L : ℝ
  t : ℝ
  exterior : A.R ≤ L
  changeover : L < t
  core : FiniteChartPartition I ((A.param '' {x | t + 1 < ‖x‖})ᶜ)
  link : FiniteChartPartition (𝓡 3) (univ : Set MarkedCrossSection)
  cutoff : SmoothPartitionOfUnity (core.centers ⊕ link.centers) I X univ
  coreSupport : ∀ i : core.centers, HasCompactSupport (cutoff (.inl i)) ∧
    tsupport (cutoff (.inl i)) ⊆ (chartAt H (i : X)).source
  endSupport : ∀ i : link.centers, tsupport (cutoff (.inr i)) ⊆
    (A.param '' {x | L < ‖x‖}) ∩ A.angularProjection ⁻¹'
      (chartAt (EuclideanSpace ℝ (Fin 3)) (i : MarkedCrossSection)).source
  stationary : ∀ (z : ℝ) (θ : MarkedCrossSection), L < Real.exp z → ∀ i : link.centers,
    cutoff (.inr i) (A.param (Real.exp z • (θ : PoleModel))) =
      Real.smoothTransition (Real.exp z - t) * link.partition i θ
  derivativeBound : ℝ
  derivativeBound_nonneg : 0 ≤ derivativeBound
  derivative_le : ∀ i x, markedCutoffDerivativeEnergy e g (cutoff i) x ≤ derivativeBound
  sourceModel : ∀ δ, OverlapTestPairing (poleGaugePotentialPairing I e g δ)
  sourceModel_spec : ∀ δ, IsMarkedProductNorm A (sourceModel δ) (A.sourceEndPairing δ)
  sourceExterior : ∀ δ x, L < ‖x‖ → ∀ a b,
    (sourceModel δ).pairing.pairing (A.param x) a b = A.sourceEndPairing δ x a b
  target : ∀ η, OverlapTestPairing (poleGaugeTargetPairing I d e η)
  target_spec : ∀ η q u v, (target η).pairing.pairing q u v =
    (∑ i : core.centers, (cutoff (.inl i) q)^2 * markedCorePartitionTargetPairing e d η i q u v) +
    ∑ i : link.centers, (cutoff (.inr i) q)^2 * markedPartitionTargetEndPairing d A η (A.param.symm q) u v

  sourceCylinder : ∀ δ (a : poleGaugeTests I (p := p)) (i : link.centers),
    let b := markedLocalizedPotential (cutoff (.inr i)) a
    (∫⁻ q in A.param '' {x | L < ‖x‖}, ENNReal.ofReal
      ((sourceModel δ).pairing.pairing q b b) ∂μ) =
    ∫⁻ θ : MarkedCrossSection, ∫⁻ z in Ioi (Real.log L),
      let x := Real.exp z • (θ : PoleModel)
      ENNReal.ofReal (Real.exp (-(2*δ)*z)) * ENNReal.ofReal
        ((∑ j, (A.potentialValue b.val x j)^2) + ∑ ij, (A.potentialJet b.val x ij)^2)
      ∂volume ∂(volume : Measure PoleModel).toSphere

  targetCylinder : ∀ η (u : poleGaugeTargetTests I d) (i : link.centers),
    (∫⁻ q in A.param '' {x | L < ‖x‖}, ENNReal.ofReal
      ((cutoff (.inr i) q)^2 * markedPartitionTargetEndPairing d A η (A.param.symm q) u u) ∂μ) =
    ∫⁻ θ : MarkedCrossSection, ∫⁻ z in Ioi (Real.log L),
      let x := Real.exp z • (θ : PoleModel)
      let c := markedPartitionTargetRead d A x u
      ENNReal.ofReal (Real.exp (-(2*(η-1))*z)) *
        ENNReal.ofReal ((cutoff (.inr i) (A.param x))^2 * (c.1 ^ 2 + cartesianEnergy c.2))
      ∂volume ∂(volume : Measure PoleModel).toSphere

/-- The marked geometry supplies every field of the finite-cover data at
once, with no assumed local maps or bounds on the cutoffs. -/
theorem nonempty_markedFiniteAtlasNorms [CompactSpace M]
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F) : Nonempty (MarkedFiniteAtlasNorms d A) := by
  classical
  obtain ⟨R₁,h₁,S,hS,hfar⟩ := A.exists_uniformSourceProductNorm F hn ho
  obtain ⟨R₂,h₂,hT⟩ := markedPartitionTargetEndPairing_exterior d A F hn ho hpos
  obtain ⟨R₃,_,hInt⟩ := exists_markedPartitionTargetCylinderIntegral d A F hn ho hpos
  obtain ⟨R₄,_,hSourceInt⟩ := A.exists_exteriorPairingIntegral (V := poleGaugeTests I (p := p)) F hn ho
  let L := max R₁ (max R₂ (max R₃ R₄))
  have hL₁ : R₁ ≤ L := le_max_left ..
  have hL₂ : R₂ ≤ L := (le_max_left ..).trans (le_max_right ..)
  have hTail : max R₃ R₄ ≤ L := (le_max_right ..).trans (le_max_right ..)
  have hL₃ := (le_max_left R₃ R₄).trans hTail
  have hL₄ := (le_max_right R₃ R₄).trans hTail
  have hL := h₁.trans hL₁
  obtain ⟨t,ht,P,Q,χ,hc,he,hstat,_⟩ := A.exists_finiteSmoothCover hL
  obtain ⟨B,hB,hχ⟩ := A.exists_markedPartitionPhysicalCutoffBound Q χ hL ht (fun i => (hc i).1) hstat F hn ho
  have hY (η : ℝ) := exists_markedCoordinateTargetPairing d A (fun i : P.centers => (i : X))
    χ hL hc (fun i => (he i).trans inter_subset_left) η
    (fun u v => ((hT η).1 u v).mono (fun x hx => hL₂.trans_lt hx))
    (fun x hx => (hT η).2 x (hL₂.trans_lt hx))
  choose Y hY using hY
  refine ⟨⟨L,t,hL,ht,P,Q,χ,hc,he,hstat,B,hB,hχ,S,hS,
    fun δ x hx => hfar δ x (hL₁.trans_lt hx),Y,?_,?_,?_⟩⟩
  · intro η q u v
    rw [hY, Fintype.sum_sum_type]
    rfl
  · intro δ a i
    let b := markedLocalizedPotential (χ (.inr i)) a
    refine hSourceInt L hL₄ (S δ).pairing δ b (fun x =>
      (∑ j, (A.potentialValue b.val x j)^2) + ∑ ij, (A.potentialJet b.val x ij)^2) ?_ ?_
    · intro x _
      positivity
    · intro x hx
      rw [hfar δ x (hL₁.trans_lt hx), A.sourceEndPairing_apply δ (A.source_mem x (hL.trans_lt hx))]
      simp only [MarkedCartesianAtlas.sourceDensity, pow_two]
  · intro η u i
    exact hInt L hL₃ η u (χ (.inr i)) ((he i).trans inter_subset_left)

namespace MarkedFiniteAtlasNorms
variable {A d} (N : MarkedFiniteAtlasNorms d A)
abbrev source (δ : ℝ) := markedSplitSource e g N.cutoff δ (N.sourceModel δ)
  N.derivativeBound_nonneg N.derivative_le

omit [I.Boundaryless] [T2Space (TangentBundle I M)] in
/-- Both parts of the sum localize the same two global test sections. -/
theorem source_pairing (δ : ℝ) (q : X) (a b : poleGaugeTests I (p := p)) :
    (N.source δ).pairing.pairing q a b =
      (∑ i : N.core.centers, (poleGaugePotentialPairing I e g δ).pairing q
        (markedLocalizedPotential (N.cutoff (.inl i)) a) (markedLocalizedPotential (N.cutoff (.inl i)) b)) +
      ∑ i : N.link.centers, (N.sourceModel δ).pairing.pairing q
        (markedLocalizedPotential (N.cutoff (.inr i)) a) (markedLocalizedPotential (N.cutoff (.inr i)) b) :=
  markedSplitSource_pairing e g N.cutoff δ _ _ _ q a b

abbrev realOperator (δ : ℝ) := integratedOverlapOperator (N.source δ) μ (N.target (δ+1))
  (markedRadiusRealization d e δ)

abbrev complexOperator (δ : ℝ) := hilbertComplexOperator (N.realOperator δ)

omit [T2Space (TangentBundle I M)] in
theorem complexFredholm_iff (δ : ℝ) : (N.complexOperator δ).IsFredholm ↔
    (hilbertComplexOperator (markedRadiusRealization d e δ)).IsFredholm := by
  apply hilbertComplexFredholm_iff_of_equiv _ _ (integratedOverlapEquiv (N.source δ) μ)
    (integratedOverlapEquiv (N.target (δ+1)) μ)
  exact fun x => DFunLike.congr_fun (integratedOverlapOperator_comp _ _ _ _) x

omit [T2Space (TangentBundle I M)] in
/-- Exact action on both real and imaginary original compact tests. -/
theorem complexOperator_test (δ : ℝ) (a b : poleGaugeTests I (p := p)) :
    let i := integratedTestInclusion (N.source δ).pairing μ
    let j := integratedTestInclusion (N.target (δ+1)).pairing μ
    let D := fun u => markedTargetShiftTest d e δ (δ+1) (poleGaugeDifferential I d e u)
    N.complexOperator δ (hilbertComplexPair (i a) (i b)) =
      hilbertComplexPair (j (D a)) (j (D b)) := by
  let D := (markedTargetShiftTest d e δ (δ+1)).comp (poleGaugeDifferential I d e)
  have ht (u : poleGaugeTests I (p := p)) := integratedOverlapOperator_apply_test
    (N.source δ) μ (N.target (δ+1)) D (markedRadiusRealization d e δ)
    (markedRadiusRealization_test d e δ) u
  exact (hilbertComplexOperator_pair (N.realOperator δ) _ _).trans
    (congrArg₂ hilbertComplexPair (ht a) (ht b))

end MarkedFiniteAtlasNorms
end SmoothPoincare.MasterTwo
