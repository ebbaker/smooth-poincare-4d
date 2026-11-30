import DifferentialGeometry.Topology.FiberBundle.Separation
import SmoothPoincare.MasterTwo.CompactHodgeChartOrientation
import SmoothPoincare.MasterTwo.CompactHodgeSignedChartRows
import SmoothPoincare.MasterTwo.CompactHodgeSmoothDivergence
import SmoothPoincare.MasterTwo.CompactHodgeSmoothRows
import SmoothPoincare.MasterTwo.CompactHodgeChartDescent
import SmoothPoincare.MasterTwo.CompactHodgeInterior

/-! # Regularity of the original compact integrable weak negative two-form
Prepared for Edward B. Baker III with OpenAI assistance, 30 November 2026.
Return the real two-form itself to the original manifold with its original metric
volume. Equality for the measured input is almost everywhere, including on a chart
centered at the pole. The smooth representative is closed at every point. -/
noncomputable section
open DifferentialGeometry DifferentialGeometry.Integral.Measure MeasureTheory Metric Set Filter
  CategoryTheory.Limits TopologicalSpace
open scoped Manifold ContDiff Topology
namespace SmoothPoincare.MasterTwo
set_option backward.isDefEq.respectTransparency false
set_option maxHeartbeats 1200000
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  [SigmaCompactSpace M] {p z : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s}
private local instance : MeasurableSpace M := borel _
private local instance : BorelSpace M := ⟨rfl⟩
local notation "cᵢ" => (EuclideanSpace.proj (𝕜 := ℝ) (ι := Fin 4))

/-- One actual chart yields a closed smooth representative on an open neighborhood
of its center, for the original compact Riemannian volume. -/
theorem CompactPoleL1WeakNegative.chart_representative {F : M → PoleTwoForm}
    (hF : CompactPoleL1WeakNegative d F) (C : SmoothPoleChart I M z) :
    ∃ (U : Opens M) (_ : z ∈ U) (B : DifferentialForm I U 2), CompactHodgeLocalRepresentative g F U B := by
  have h0 : (0 : PoleModel) ∈ C.chart.target := C.pole_eq_zero ▸ C.chart.map_source C.pole_mem
  obtain ⟨ε, hε, he⟩ := compactHodge_chart_sign d C h0
  have hs : {y | compactPoleJacobian g C y = ε * compactTopCoefficient C ν y} ∈ 𝓝 0 := he
  obtain ⟨R, hRpos, hball⟩ := Metric.nhds_basis_closedBall.mem_iff.mp (inter_mem (C.chart.open_target.mem_nhds h0) hs)
  have hR : closedBall (0 : PoleModel) R ⊆ C.chart.target := hball.trans inter_subset_left
  let r := R / 2
  have hr : 0 < r := by dsimp [r]; positivity
  have hrR : r < R := by dsimp [r]; linarith
  have hrc := (closedBall_subset_closedBall hrR.le).trans hR
  obtain ⟨k, hk, hagree⟩ := hF.smooth_rows_on_ball C hR hr hrR
  let A := fun (q : M) => (d.scale q).formWedge
  let U := ball (0 : PoleModel) r
  have hskew (i j : Fin 4) : EqOn (k i j) (fun x => -k j i x) U := by
    apply Measure.eqOn_open_of_ae_eq (μ := (volume : Measure PoleModel)) ?_ isOpen_ball (hk i j).continuous.continuousOn (hk j i).continuous.neg.continuousOn
    filter_upwards [hagree] with x hx
    change k i j x = -(k j i x)
    rw [hx i j, hx j i]
    exact compactHodgeFlux_swap g C A F x _ _
  have hdiv (j : Fin 4) := (hF.chartTests C hR).1.smooth_column_divergence hrR.le j (fun i => hk i j)
    (fun i => hagree.mono fun x hx => hx i j)
  let b := ε • compactHodgeComplementaryForm k
  have hb : ContDiff ℝ ∞ b := (compactHodgeComplementaryForm_contDiff hk).const_smul ε
  have hd (x : PoleModel) (hx : x ∈ U) : extDeriv b x = 0 := by
    rw [show b = ε • compactHodgeComplementaryForm k from rfl, extDeriv_smul,
      compactHodgeComplementaryForm_extDeriv_eq_zero isOpen_ball hk hskew hdiv x hx, smul_zero]
  have hae : b =ᵐ[volume.restrict U] fun x => (F (C.chart.symm x)).compContinuousLinearMap
      (mfderiv 𝓘(ℝ, PoleModel) I C.chart.symm x) := by
    filter_upwards [hagree, ae_restrict_mem (μ := volume) (measurableSet_ball (x := (0 : PoleModel)) (ε := r))]
      with x hkx hx
    have hxb := ball_subset_closedBall ((ball_subset_ball hrR.le) hx)
    have hrows := compactHodgeSignedChartRows d C (hR hxb) ε (hball hxb).2 F
    let f := (F (C.chart.symm x)).compContinuousLinearMap (mfderiv 𝓘(ℝ, PoleModel) I C.chart.symm x)
    have heq : (fun a => k (increasingPair a 0) (increasingPair a 1) x) =
        ε • flatCoordinateStar (flatCoordinateFormEquiv f) :=
      (funext fun a => hkx _ _).trans hrows
    apply flatCoordinateFormEquiv.injective
    change flatCoordinateFormEquiv (ε • flatCoordinateFormEquiv.symm (flatCoordinateStar
      (fun a => k (increasingPair a 0) (increasingPair a 1) x))) = flatCoordinateFormEquiv f
    rw [map_smul, flatCoordinateFormEquiv.apply_symm_apply, heq, map_smul, flatCoordinateStar_star,
      smul_smul, ← sq, hε, one_smul]
  obtain ⟨B,hB⟩ := compactHodgeLocalRepresentative_of_chart g C hrc hb hd hae
  refine ⟨compactHodgeChartBall C hrc, ?_, B, hB⟩
  exact compactHodgeChartBall_center_mem C hr hrc

/-- The original weak field has a smooth closed representative across the compact
pole. Local forms are glued using agreement for the original volume. -/
theorem CompactPoleL1WeakNegative.closed_representative [CompactSpace M]
    {F : M → PoleTwoForm} (hF : CompactPoleL1WeakNegative d F) :
    ∃ B : DifferentialForm I M 2, (fun q => (B q : PoleTwoForm)) =ᵐ[riemannianVolumeMeasure I M g] F ∧
      B.exteriorDerivative = 0 ∧ ∀ q, (d.scale q).formStar (B q) = -B q := by
  have hlocal : CompactHodgeHasLocalRepresentatives g F :=
    fun q => hF.chart_representative (framedNormalPoleChart g q (ContinuousLinearEquiv.refl ℝ PoleModel))
  obtain ⟨B,he,hB⟩ := (compactHodge_hasLocalRepresentatives_iff_exists_global g F).mp hlocal
  exact ⟨B, he, hB, compactPole_smooth_negative_of_ae_eq d hF.weakNegative.1 B he⟩

variable [T2Space (TangentBundle I M)] [CompactSpace M] [SigmaCompactSpace (poleOpen p)]
  [PreconnectedSpace (poleOpen p)] [NoncompactSpace (poleOpen p)]
  {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C} {A : MarkedCartesianAtlas C e g}
local notation "mid" => (-(3/2) : ℝ)

omit [SigmaCompactSpace M] in
/-- The compact regularity supplier is discharged for the actual marked inverse.
The remaining annular estimates, Fredholm and stability assumptions, and two
smooth de Rham vanishings are explicit. -/
theorem MarkedFiniteAtlasNorms.inverse_of_annular_and_global_inputs (N₀ : MarkedFiniteAtlasNorms d A)
    (δ : ℝ) (hl : -3 < δ) (hr : δ < 0)
    (fredholm : δ ∉ flatAngularExceptionalWeights → (N₀.complexOperator δ).IsFredholm)
    (stability : (∀ σ ∈ uIcc (3/2 : ℝ) (-δ), -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e δ ⊆ markedPrimalNullValues d e mid ∧
      N₀.formalAdjointNullTests δ ⊆ N₀.formalAdjointNullTests mid)
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ v w, g.inner p (F₀ v) (F₀ w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F₀) (annular : MarkedAnnularEuclideanInputs g C)
    (h₁ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := poleOpen p) 1))
    (h₂ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) 2)) :
    ∃ E : PoleGaugeSobolevCompletion I e g δ ≃L[ℝ] PoleGaugeL2Completion I d e δ,
      E.toContinuousLinearMap = markedGaugeRealization d e δ :=
  N₀.inverse_of_local_compact_hodge_germs δ hl hr fredholm stability F₀ hn ho hpos annular
    (fun _ h q => h.chart_representative (framedNormalPoleChart g q (ContinuousLinearEquiv.refl ℝ PoleModel))) h₁ h₂

end SmoothPoincare.MasterTwo
