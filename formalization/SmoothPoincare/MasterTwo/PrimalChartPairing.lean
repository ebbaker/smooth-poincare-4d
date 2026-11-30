import SmoothPoincare.MasterTwo.WeightedPrimalChartGerms
import DifferentialGeometry.Analysis.Integration.Measure.LocalRestriction

/-! # Coordinates of the original primal Green pairing

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input `2fe7e31`. Actual serving model and effort unavailable. The identities concern
the same represented value and the actual physical transpose on the marked puncture.
-/

noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Integral.Measure DifferentialGeometry.Tensor.Coordinates
  MeasureTheory Set Filter
open DifferentialGeometry.Analysis.Laplacian.MetricExtension
open scoped Manifold ContDiff Topology Bundle Matrix

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} [SigmaCompactSpace (poleOpen p)] {C : SmoothPoleChart I M p}
  {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale} (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩

local notation "X" => poleOpen p
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
local notation "One" => PoleModel [⋀^Fin 1]→L[ℝ] ℝ
local notation "Fib" => Bundle.continuousAlternatingMap ℝ (Fin 1) PoleModel
    (TangentSpace I : X → Type _) ℝ (Bundle.Trivial X ℝ)
local notation "Idx" => Fin (Module.finrank ℝ PoleModel)
local notation "E₄" => EuclideanSpace ℝ Idx
local notation "μ" => poleGaugeVolume I e g
private local instance : NeZero (Module.finrank ℝ PoleModel) := ⟨by simp [PoleModel]⟩

/-- Evaluation of the existing lowered chart value on one model basis vector. -/
def markedPrimalChartComponent (V : (x : X) → TangentSpace I x)
    (q : X) (y : PoleModel) (i : Idx) : ℝ :=
  markedPrimalChartValue (g := g) e V q y (fun _ => chartModelBasis PoleModel i)

/-- The covector components of a genuine one-form on the chart tangent frame. -/
def markedPrimalFormComponent (a : DifferentialForm I X 1)
    (q : X) (y : PoleModel) (i : Idx) : ℝ :=
  let x := (extChartAt I q).symm y
  a x (fun _ => chartBasisVecFiber (I := I) q i x)

/-- The vector components in the same chart frame. -/
def markedPrimalVectorComponent (A : (x : X) → TangentSpace I x)
    (q : X) (y : PoleModel) (i : Idx) : ℝ :=
  let x := (extChartAt I q).symm y
  (chartModelBasis PoleModel).equivFun
    ((trivializationAt PoleModel (TangentSpace I) q).continuousLinearMapAt ℝ x (A x)) i

/-- Both rows of the full physical transpose, raised using the physical metric. -/
def markedPrimalChartTranspose (q : X) (v : poleGaugeTargetTests I d)
    (y : PoleModel) (i : Idx) : ℝ :=
  markedPrimalVectorComponent (polePotentialSharp I hₑ (markedFullTranspose d e v).val) q y i

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem markedPrimalFormCoordinates_apply (q : X) {y : PoleModel}
    (hy : y ∈ (extChartAt I q).target) (i : Idx)
    (a : Fib ((extChartAt I q).symm y)) :
    (trivializationAt One Fib q).continuousLinearMapAt ℝ ((extChartAt I q).symm y) a
        (fun _ => chartModelBasis PoleModel i) =
      a (fun _ => chartBasisVecFiber (I := I) q i ((extChartAt I q).symm y)) := by
  let x := (extChartAt I q).symm y
  have ht := extChartAt_symm_mem_trivializationAt_baseSet (I := I) q hy
  have hx : x ∈ (trivializationAt One Fib q).baseSet := by
    change x ∈ (trivializationAt PoleModel (TangentSpace I) q).baseSet ∩ Set.univ
    exact ⟨ht, mem_univ _⟩
  change (trivializationAt One Fib q).continuousLinearMapAt ℝ x a _ = _
  rw [Trivialization.continuousLinearMapAt_apply_of_mem ℝ _ hx]
  change ((trivializationAt PoleModel (TangentSpace I) q).continuousAlternatingMap ℝ _
    (trivializationAt ℝ (Bundle.Trivial X ℝ) q) (TotalSpace.mk' One x a)).2 _ = _
  rw [Trivialization.continuousAlternatingMap_apply]
  change ((Bundle.Trivial.trivialization X ℝ).continuousLinearMapAt ℝ x
    (a (fun _ => chartBasisVecFiber (I := I) q i x))) = _
  rw [Bundle.Trivial.continuousLinearMapAt_trivialization]
  rfl

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
/-- The lowered values in the existing one-form trivialization are the covector
values on the chart frame, on the entire original chart target. -/
theorem markedPrimalChartComponent_eq (V : (x : X) → TangentSpace I x)
    (q : X) {y : PoleModel} (hy : y ∈ (extChartAt I q).target) (i : Idx) :
    let x := (extChartAt I q).symm y
    markedPrimalChartComponent (g := g) e V q y i =
      (hₑ).inner x (V x) (chartBasisVecFiber (I := I) q i x) :=
  markedPrimalFormCoordinates_apply q hy i
    (ContinuousAlternatingMap.ofSubsingletonLIE (0 : Fin 1)
      ((hₑ).inner ((extChartAt I q).symm y) (V ((extChartAt I q).symm y))))

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem markedPrimalVector_eq_sum (A : (x : X) → TangentSpace I x)
    (q : X) {y : PoleModel} (hy : y ∈ (extChartAt I q).target) :
    let x := (extChartAt I q).symm y
    (∑ i, markedPrimalVectorComponent A q y i • chartBasisVecFiber (I := I) q i x) = A x := by
  let x := (extChartAt I q).symm y
  let T := trivializationAt PoleModel (TangentSpace I) q
  have hx : x ∈ T.baseSet := extChartAt_symm_mem_trivializationAt_baseSet (I := I) q hy
  let z := T.continuousLinearMapAt ℝ x (A x)
  have hs := congrArg (T.symmL ℝ x) ((chartModelBasis PoleModel).sum_equivFun z)
  rw [map_sum] at hs
  simpa only [z, map_smul, chartBasisVecFiber, markedPrimalVectorComponent,
    T.symmL_continuousLinearMapAt hx] using hs

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
/-- Evaluation of the very same represented covector on a physical tangent field. -/
theorem markedPrimalChartPair (V A : (x : X) → TangentSpace I x)
    (q : X) {y : PoleModel} (hy : y ∈ (extChartAt I q).target) :
    let x := (extChartAt I q).symm y
    (hₑ).inner x (V x) (A x) =
      ∑ i, markedPrimalChartComponent (g := g) e V q y i *
        markedPrimalVectorComponent A q y i := by
  dsimp only
  simp_rw [markedPrimalChartComponent_eq (g := g) e V q hy, mul_comm]
  rw [← markedPrimalVector_eq_sum A q hy, map_sum]
  simp only [map_smul, smul_eq_mul]

/-- Green's chart integrand in the four lowered components and the full physical
transpose, with the actual chart density. -/
def markedPrimalChartGreen (V : (x : X) → TangentSpace I x)
    (q : X) (v : poleGaugeTargetTests I d) (y : PoleModel) : ℝ :=
  chartDensityOnE hₑ q y *
    ∑ i, markedPrimalChartComponent (g := g) e V q y i * markedPrimalChartTranspose d e q v y i

omit [SigmaCompactSpace (poleOpen p)] in
/-- Pointwise on the actual chart target the Euclidean coefficient expression is
the original density-weighted physical pairing. -/
theorem markedPrimalChartGreen_eq (V : (x : X) → TangentSpace I x)
    (q : X) (v : poleGaugeTargetTests I d) {y : PoleModel}
    (hy : y ∈ (extChartAt I q).target) :
    markedPrimalChartGreen d e V q v y =
      markedPrimalColumnDensity (g := g) e q (markedFullTranspose d e v) V y := by
  unfold markedPrimalChartGreen markedPrimalColumnDensity markedPrimalChartTranspose
  rw [← markedPrimalChartPair (g := g) e V _ q hy]
  rfl

omit [SigmaCompactSpace (poleOpen p)] in
/-- Every original compact chart-supported target test gives the coefficient
integral identity on the whole chart target with Haar measure. -/
theorem MarkedPrimalChartEquation.coefficientEquation {V : (x : X) → TangentSpace I x}
    {q : X} (weak : MarkedPrimalChartEquation d e V q) (v : poleGaugeTargetTests I d)
    (hv : tsupport (fun x : X => ((v.val.1 x, v.val.2 x) : ℝ × PoleTwoForm)) ⊆
      (chartAt H q).source) :
    IntegrableOn (markedPrimalChartGreen d e V q v) (extChartAt I q).target modelHaar ∧
      (∫ y in (extChartAt I q).target, markedPrimalChartGreen d e V q v y ∂modelHaar) = 0 := by
  have heq : EqOn (markedPrimalChartGreen d e V q v)
      (markedPrimalColumnDensity (g := g) e q (markedFullTranspose d e v) V)
      (extChartAt I q).target :=
    fun _ hy => markedPrimalChartGreen_eq d e V q v hy
  have hm := (isOpen_extChartAt_target (I := I) q).measurableSet
  obtain ⟨hi, hz⟩ := weak v hv
  exact ⟨(integrableOn_congr_fun heq hm).mpr hi, (setIntegral_congr_fun hm heq).trans hz⟩

omit [SigmaCompactSpace (poleOpen p)] in
/-- The same coefficient equation uses Lebesgue measure after the fixed isometry
from the model Haar basis to the Euclidean model. -/
theorem MarkedPrimalChartEquation.euclideanCoefficientEquation {V : (x : X) → TangentSpace I x}
    {q : X} (weak : MarkedPrimalChartEquation d e V q) (v : poleGaugeTargetTests I d)
    (hv : tsupport (fun x : X => ((v.val.1 x, v.val.2 x) : ℝ × PoleTwoForm)) ⊆
      (chartAt H q).source) :
    let U := chartTargetEuclid (I := I) q
    let L := fun w => markedPrimalChartGreen d e V q v (toEuclidean.symm w)
    IntegrableOn L U volume ∧ (∫ w in U, L w) = 0 := by
  let E := toEuclidean (E := PoleModel)
  let U := chartTargetEuclid (I := I) q
  let L := fun w => markedPrimalChartGreen d e V q v (E.symm w)
  have hpre : E ⁻¹' U = (extChartAt I q).target := by
    change E ⁻¹' (E '' (extChartAt I q).target) = (extChartAt I q).target
    exact E.injective.preimage_image _
  have hm : MeasurePreserving E modelHaar volume :=
    ⟨E.continuous.measurable, map_toEuclidean_modelHaar_eq_volume⟩
  have hr := hm.restrict_preimage (chartTargetEuclid_isOpen (I := I) q).measurableSet
  rw [hpre] at hr
  have hb : MeasurableEmbedding E := E.toHomeomorph.measurableEmbedding
  have hL : L ∘ E = markedPrimalChartGreen d e V q v := by
    funext y
    simp [L]
  obtain ⟨hi, hz⟩ := weak.coefficientEquation d e v hv
  change Integrable L (volume.restrict U) ∧ (∫ w, L w ∂volume.restrict U) = 0
  constructor
  · apply (hr.integrable_comp_emb hb).mp
    rw [hL]
    exact hi
  · rw [← hr.integral_comp hb L]
    change (∫ y in (extChartAt I q).target, (L ∘ E) y ∂modelHaar) = 0
    rw [hL]
    exact hz

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
/-- The covector components of a physical one-form are obtained by multiplying
the raised vector coordinates by the metric's Gram matrix in that same frame. -/
theorem markedPrimalFormComponent_eq_gram (a : DifferentialForm I X 1)
    (q : X) {y : PoleModel} (hy : y ∈ (extChartAt I q).target) :
    let x := (extChartAt I q).symm y
    markedPrimalFormComponent a q y =
      (chartGramMatrix hₑ q x) *ᵥ markedPrimalVectorComponent (polePotentialSharp I hₑ a) q y := by
  dsimp only
  funext i
  let x := (extChartAt I q).symm y
  let A := polePotentialSharp I hₑ a
  have hp := markedPrimalChartPair (g := g) e (fun z => chartBasisVecFiber (I := I) q i z) A q hy
  simp_rw [markedPrimalChartComponent_eq (g := g) e _ q hy] at hp
  change a x (fun _ => chartBasisVecFiber (I := I) q i x) =
    ∑ j, (hₑ).inner x (chartBasisVecFiber (I := I) q i x)
      (chartBasisVecFiber (I := I) q j x) * markedPrimalVectorComponent A q y j
  rw [← hp, (hₑ).symm x]
  unfold A polePotentialSharp
  rw [inner_metricSharp]
  rfl

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
/-- Raising one form in coordinates is multiplication by the inverse Gram of
the actual physical metric. -/
theorem markedPrimalVectorComponent_sharp (a : DifferentialForm I X 1)
    (q : X) {y : PoleModel} (hy : y ∈ (extChartAt I q).target) :
    let x := (extChartAt I q).symm y
    markedPrimalVectorComponent (polePotentialSharp I hₑ a) q y =
      (chartGramMatrix hₑ q x)⁻¹ *ᵥ markedPrimalFormComponent a q y := by
  dsimp only
  have hx := extChartAt_symm_mem_trivializationAt_baseSet (I := I) q hy
  have hu := isUnit_iff_ne_zero.mpr ((chartGramMatrix_det_pos hₑ q hx).ne')
  rw [markedPrimalFormComponent_eq_gram (g := g) e a q hy,
    Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ hu, Matrix.one_mulVec]

omit [SigmaCompactSpace (poleOpen p)] in
/-- The full transpose's vector components apply the source inverse Gram to
both actual covector rows together. -/
theorem markedPrimalChartTranspose_eq_inv_gram (q : X) (v : poleGaugeTargetTests I d)
    {y : PoleModel} (hy : y ∈ (extChartAt I q).target) :
    let x := (extChartAt I q).symm y
    markedPrimalChartTranspose d e q v y =
      (chartGramMatrix hₑ q x)⁻¹ *ᵥ markedPrimalFormComponent (markedFullTranspose d e v).val q y :=
  markedPrimalVectorComponent_sharp (g := g) e (markedFullTranspose d e v).val q hy

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem smoothPrimalPair_continuousOn (q : X) (i : Idx)
    (a : poleGaugeTests I (p := p)) :
    ContinuousOn (fun x => (hₑ).inner x (markedSmoothPotentialValue g e a x)
      (chartBasisVecFiber (I := I) q i x))
      (trivializationAt PoleModel (TangentSpace I) q).baseSet := by
  have hp := (hₑ).contMDiff.contMDiffOn.clm_bundle_apply₂
    (b := id) (F₁ := PoleModel) (F₂ := PoleModel) (F₃ := ℝ) (E₃ := Bundle.Trivial X ℝ)
    (contMDiff_polePotentialSharp I hₑ a.val).contMDiffOn (chartBasisVec_contMDiffOn q i)
  exact fun x hx => (Bundle.contMDiffWithinAt_totalSpace.mp (hp x hx)).2.continuousWithinAt

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem markedPrimalComponent_weighted_bound (δ : ℝ) (q : X) (i : Idx)
    (V : (x : X) → TangentSpace I x)
    {y : PoleModel} (hy : y ∈ (extChartAt I q).target) :
    let x := (extChartAt I q).symm y
    let b := chartBasisVecFiber (I := I) q i x
    (Real.sqrt (e.radius x ^ (-2 * δ - 4))) * ‖markedPrimalChartComponent (g := g) e V q y i‖ ≤
      (Real.sqrt (e.radius x ^ (-2 * δ - 4) * (hₑ).inner x (V x) (V x))) *
        Real.sqrt ((hₑ).inner x b b) := by
  dsimp only
  rw [markedPrimalChartComponent_eq (g := g) e V q hy, Real.norm_eq_abs,
    Real.sqrt_mul (Real.rpow_nonneg (e.positive _).le _)]
  rw [mul_assoc]
  exact mul_le_mul_of_nonneg_left
    (SmoothRiemannianMetric.abs_metric_inner_le_sqrt_metric_quadratic hₑ _ _ _) (Real.sqrt_nonneg _)

omit [I.Boundaryless] in
set_option maxHeartbeats 600000 in
/-- Every lowered coefficient of the represented value is in local Euclidean
L². The compact patch lies strictly inside the original chart and the only
global norm used is the physical weighted jet distance to the zero test. -/
theorem RepresentsMarkedCovariantJet.chartComponent_memLp {δ : ℝ}
    {z : PoleGaugeSobolevCompletion I e g δ} {V : (x : X) → TangentSpace I x}
    {J : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z V J) (q : X) (i : Idx)
    {Ω : Set E₄} (hΩ : MeasurableSet Ω) (hΩc : IsCompact (closure Ω))
    (hΩs : closure Ω ⊆ chartTargetEuclid (I := I) q) :
    MemLp (fun w => markedPrimalChartComponent (g := g) e V q (toEuclidean.symm w) i)
      2 (volume.restrict Ω) := by
  let x (w : E₄) := (extChartAt I q).symm (toEuclidean.symm w)
  let a₀ : poleGaugeTests I (p := p) := 0
  let D (u : X) := markedJetDistance g e δ u (markedSmoothPotentialValue g e a₀ u)
    (V u) (markedSmoothCovariantJet g e a₀ u) (J u)
  have hD : MemLp D 2 μ := (rep.2 a₀).1
  have hR := chartRestrictionLp_coeFn hₑ q hΩ hΩc hΩs 2 (hD.toLp D)
  have hto := ae_chartInverse_of_ae hₑ q hΩ hΩc hΩs hD.coeFn_toLp
  have hDw : MemLp (D ∘ x) 2 (volume.restrict Ω) :=
    (Lp.memLp _).ae_eq (hR.trans hto)
  have ht {w : E₄} (hw : w ∈ closure Ω) :
      toEuclidean.symm w ∈ (extChartAt I q).target := toEuclidean_symm_mem_target (hΩs hw)
  have hx : ContinuousOn x (closure Ω) :=
    (continuousOn_extChartAt_symm (I := I) q).comp toEuclidean.symm.continuous.continuousOn
      (fun _ hw => ht hw)
  let f (w : E₄) := markedPrimalChartComponent (g := g) e V q (toEuclidean.symm w) i
  obtain ⟨a, _, ha⟩ := rep.exists_pointwise δ
  have hac := ae_chartInverse_of_ae hₑ q hΩ hΩc hΩs ha
  have hf : AEStronglyMeasurable f (volume.restrict Ω) := by
    let fn (n : ℕ) (w : E₄) := (hₑ).inner (x w) (markedSmoothPotentialValue g e (a n) (x w))
      (chartBasisVecFiber (I := I) q i (x w))
    apply aestronglyMeasurable_of_tendsto_ae atTop (f := fn)
    · intro n
      exact (((smoothPrimalPair_continuousOn (g := g) e q i (a n)).comp hx (fun _ hw =>
        extChartAt_symm_mem_trivializationAt_baseSet (I := I) q (ht hw))).mono
        subset_closure).aestronglyMeasurable hΩ
    · filter_upwards [hac, ae_restrict_mem hΩ] with w hw hwm
      rw [show f w = _ from markedPrimalChartComponent_eq (g := g) e V q (ht (subset_closure hwm)) i]
      let hlin := ((hₑ).inner (x w)).flip (chartBasisVecFiber (I := I) q i (x w))
      change Tendsto (fun n => hlin (markedSmoothPotentialValue g e (a n) (x w))) atTop
        (𝓝 (hlin (V (x w))))
      exact hlin.continuous.continuousAt.tendsto.comp hw.1
  let r (w : E₄) := Real.sqrt (e.radius (x w) ^ (-2 * δ - 4))
  let N (w : E₄) := Real.sqrt ((chartGramMatrix hₑ q (x w)) i i)
  have hrpos (w : E₄) : 0 < r w :=
    Real.sqrt_pos.mpr (Real.rpow_pos_of_pos (e.positive _) _)
  have hrc : ContinuousOn r (closure Ω) := Real.continuous_sqrt.comp_continuousOn
    ((e.smooth.continuous.comp_continuousOn hx).rpow_const
      (fun w _ => Or.inl (e.positive (x w)).ne'))
  have hNc : ContinuousOn N (closure Ω) := Real.continuous_sqrt.comp_continuousOn
    (((chartGramMatrix_entry_contMDiffOn hₑ q i i).continuousOn).comp hx
      (fun _ hw => extChartAt_symm_mem_trivializationAt_baseSet (I := I) q (ht hw)))
  obtain ⟨B, hB⟩ := hΩc.exists_bound_of_continuousOn
    ((hrc.inv₀ (fun w _ => (hrpos w).ne')).mul hNc)
  apply hDw.of_le_mul (c := B) hf
  filter_upwards [ae_restrict_mem hΩ] with w hw
  have ht' := ht (subset_closure hw)
  have hδ : 0 ≤ D (x w) := dist_nonneg
  have h0 : markedSmoothPotentialValue g e a₀ (x w) = 0 := by
    change polePotentialSharp I hₑ 0 (x w) = 0
    rw [markedPolePotentialSharp_zero e, Pi.zero_apply]
  have hsq : e.radius (x w) ^ (-2 * δ - 4) * (hₑ).inner (x w) (V (x w)) (V (x w)) ≤
      D (x w) ^ 2 := by
    dsimp only [D]
    rw [markedJetDistance_sq, h0, zero_sub]
    have hn : (hₑ).inner (x w) (-V (x w)) (-V (x w)) =
        (hₑ).inner (x w) (V (x w)) (V (x w)) := by simp
    rw [hn]
    exact le_add_of_nonneg_right (mul_nonneg (Real.rpow_nonneg (e.positive _).le _)
      (Finset.sum_nonneg fun _ _ => metric_inner_self_nonneg hₑ _ _))
  have hpair := markedPrimalComponent_weighted_bound (g := g) e δ q i V ht'
  change r w * ‖f w‖ ≤ _ * N w at hpair
  have hle := (Real.sqrt_le_sqrt hsq).trans_eq (Real.sqrt_sq hδ)
  have hN : 0 ≤ N w := Real.sqrt_nonneg _
  have hB' := hB w (subset_closure hw)
  change ‖(r w)⁻¹ * N w‖ ≤ B at hB'
  have hBN : (r w)⁻¹ * N w ≤ B :=
    (le_abs_self _).trans (by simpa only [Real.norm_eq_abs] using hB')
  change ‖f w‖ ≤ B * ‖D (x w)‖
  rw [Real.norm_of_nonneg hδ]
  calc
    ‖f w‖ ≤ (r w)⁻¹ * (D (x w) * N w) :=
      (le_inv_mul_iff₀ (hrpos w)).mpr
        (hpair.trans (mul_le_mul_of_nonneg_right hle hN))
    _ = ((r w)⁻¹ * N w) * D (x w) := by ring
    _ ≤ B * D (x w) := mul_le_mul_of_nonneg_right hBN hδ

private def primalChartReadLinear : One →ₗ[ℝ] (Idx → ℝ) where
  toFun A i := A (fun _ => chartModelBasis PoleModel i)
  map_add' A B := by ext i; rfl
  map_smul' c A := by ext i; rfl

/-- The four evaluations used in Green's identity are complete coordinates of
the one-form model fibre. -/
def primalChartRead : One ≃L[ℝ] (Idx → ℝ) :=
  (LinearEquiv.ofBijective primalChartReadLinear (by
    constructor
    · intro A B h
      let L := (ContinuousAlternatingMap.ofSubsingletonLIE
        (𝕜 := ℝ) (E := PoleModel) (F := ℝ) (0 : Fin 1)).symm
      apply L.injective
      have hlin : (L A).toLinearMap = (L B).toLinearMap := by
        apply (chartModelBasis PoleModel).ext
        exact congrFun h
      ext w
      exact congrArg (fun F : PoleModel →ₗ[ℝ] ℝ => F w) hlin
    · intro c
      refine ⟨ContinuousAlternatingMap.ofSubsingletonLIE (0 : Fin 1)
        (((chartModelBasis PoleModel).constr ℝ c).toContinuousLinearMap), ?_⟩
      funext i
      change (chartModelBasis PoleModel).constr ℝ c (chartModelBasis PoleModel i) = c i
      exact (chartModelBasis PoleModel).constr_basis ℝ c i)).toContinuousLinearEquiv

@[simp] theorem primalChartRead_apply (A : One) (i : Idx) :
    primalChartRead A i = A (fun _ => chartModelBasis PoleModel i) := rfl

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
/-- Smooth representatives of the four coefficients for Euclidean volume
reconstruct the same lowered chart value in chart Haar measure. -/
theorem HasSmoothPrimalChartGerm.of_euclidean_components
    (V : (x : X) → TangentSpace I x) (q : X) {Ω : Set E₄}
    (ho : IsOpen Ω) (hq : toEuclidean (extChartAt I q q) ∈ Ω)
    (hΩ : Ω ⊆ chartTargetEuclid (I := I) q) (G : E₄ → Idx → ℝ)
    (hs : ∀ i, ContDiffOn ℝ ∞ (fun w => G w i) Ω)
    (ha : ∀ i, (fun w => markedPrimalChartComponent (g := g) e V q (toEuclidean.symm w) i)
      =ᵐ[volume.restrict Ω] (fun w => G w i)) :
    HasSmoothPrimalChartGerm (g := g) e V q := by
  let W := toEuclidean ⁻¹' Ω
  let B : PoleModel → One := fun y => primalChartRead.symm (G (toEuclidean y))
  refine ⟨W, B, ho.preimage toEuclidean.continuous, hq, ?_, ?_, ?_⟩
  · intro y hy
    exact (toEuclidean_symm_mem_target (hΩ hy))
      |> fun h => by simpa only [ContinuousLinearEquiv.symm_apply_apply] using h
  · exact primalChartRead.symm.contDiff.comp_contDiffOn
      ((contDiffOn_pi.mpr hs).comp toEuclidean.contDiff.contDiffOn (fun _ h => h))
  · have hm : MeasurePreserving (toEuclidean (E := PoleModel)) modelHaar volume :=
      ⟨toEuclidean.continuous.measurable, map_toEuclidean_modelHaar_eq_volume⟩
    have he := (hm.restrict_preimage ho.measurableSet).quasiMeasurePreserving.ae
      (ae_all_iff.mpr ha)
    filter_upwards [he] with y hy
    apply primalChartRead.injective
    funext i
    rw [show primalChartRead (B y) = G (toEuclidean y) from primalChartRead.apply_symm_apply _]
    simpa only [ContinuousLinearEquiv.symm_apply_apply, markedPrimalChartComponent, primalChartRead_apply]
      using hy i

end SmoothPoincare.MasterTwo
