import SmoothPoincare

/-! Independent E03 review examples for Edward B. Baker III, 30 November 2026.
Input 5d8c849 and the working atlas and Green milestone. OpenAI Codex
non-author reviewer. Actual serving model and effort unavailable. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Connection
  DifferentialGeometry.Geometry.Riemannian.NormalCoordinates
  DifferentialGeometry.Integral.Measure MeasureTheory Filter Set
open scoped Bundle ContDiff ENNReal Manifold RealInnerProductSpace Topology
open SmoothPoincare.MasterTwo

namespace AtlasGreenReview

-- At a two-patch overlap with equal cutoffs the two local entries of one
-- global scalar must agree. An independently chosen tuple can violate this.
example : (1, 0) ∉ Set.range (fun t : ℝ => (t/2, t/2)) := by
  rintro ⟨t, ht⟩
  have h₁ : t/2 = 1 := congrArg Prod.fst ht
  have h₂ : t/2 = 0 := congrArg Prod.snd ht
  linarith

-- A representative may be changed at one point without changing its
-- almost-everywhere class, even in the Euclidean chart used at the pole.
example : ∃ f : PoleModel → ℝ, f 0 = 1 ∧ f =ᵐ[volume] (fun _ => 0) := by
  classical
  refine ⟨fun x => if x = 0 then 1 else 0, by simp, ?_⟩
  filter_upwards [volume.ae_ne (0 : PoleModel)] with x hx
  simp [hx]

-- The polar link measure has area 2π² on the whole three-sphere. Treating
-- it as a probability measure would change the normalization of both norms.
example : (volume : Measure PoleModel).toSphere.real univ = 2 * Real.pi^2 := by
  rw [Measure.toSphere_real_apply_univ]
  have he : (volume : Measure PoleModel).real (Metric.ball 0 1) =
      (volume : Measure PoleModel).real (Metric.closedBall 0 1) := by
    exact (Measure.addHaar_real_closedBall_eq_addHaar_real_ball volume 0 1).symm
  rw [he, volume_real_closedBall_poleModel 1 (by norm_num)]
  norm_num [PoleModel]
  ring

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
  [SigmaCompactSpace (poleOpen p)]

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
local notation "μ" => poleGaugeVolume I e g

-- Choose the midpoint and two arbitrary jets. Both distinct radial powers
-- must survive the original physical norm with the same radius.
example (x : poleOpen p) (A B : TangentSpace I x)
    (J K : TangentSpace I x →L[ℝ] TangentSpace I x) :
    markedJetDistance g e (-(3/2)) x A B J K ^ 2 =
      (e.radius x)⁻¹ * (hₑ).inner x (A-B) (A-B) + e.radius x *
        ∑ i, (hₑ).inner x ((J-K) (normalBasis hₑ x i)) ((J-K) (normalBasis hₑ x i)) := by
  rw [markedJetDistance_sq]
  norm_num [Real.rpow_neg_one, Real.rpow_one]

-- Changing the representative of a smooth completed test cannot change
-- either physical slot on a set of positive measure.
example (δ : ℝ) (a : poleGaugeTests I (p := p))
    (A : (x : poleOpen p) → TangentSpace I x)
    (J : (x : poleOpen p) → TangentSpace I x →L[ℝ] TangentSpace I x)
    (hr : RepresentsMarkedCovariantJet g e δ
      (integratedTestInclusion (poleGaugePotentialPairing I e g δ) μ a) A J) :
    ∀ᵐ x ∂μ, A x = markedSmoothPotentialValue g e a x ∧
      ∀ v, J x v = markedSmoothCovariantJet g e a x v := by
  filter_upwards [hr.ae_unique δ (representsMarkedCovariantJet_smooth δ a)] with x hx
  exact ⟨hx.1, fun v => DFunLike.congr_fun hx.2 v⟩

-- One actual range of representatives works simultaneously for all compact
-- directions X, including tests by arbitrary noncompact smooth fields B.
example (δ : ℝ) (z : PoleGaugeSobolevCompletion I e g δ) :
    ∃ (A : (x : poleOpen p) → TangentSpace I x)
      (J : (x : poleOpen p) → TangentSpace I x →L[ℝ] TangentSpace I x),
      RepresentsMarkedValue e δ z A ∧
      ∀ (X B : MarkedSmoothTangentField (I := I) (p := p)), HasCompactSupport X →
        (∫ x, (hₑ).inner x (J x (X x)) (B x) ∂μ) +
          (∫ x, (hₑ).inner x (A x) (markedCovariantTransposeTest g e X B x) ∂μ) = 0 := by
  obtain ⟨A, J, h⟩ := exists_representsMarkedCovariantJet g e δ z
  refine ⟨A, J, h.representsMarkedValue δ, fun X B hX => ?_⟩
  rw [(h.integral_covariantAlong_eq_neg δ X B hX).2.2, neg_add_cancel]

-- The target shift for rD at δ = -1 leaves target index zero. A nonzero
-- weight r² remains inside the r⁻⁴/density factor before changing measure.
example (atlas : MarkedCartesianAtlas C e g) (x : PoleModel) (u v : poleGaugeTargetTests I d) :
    let c := markedPartitionTargetRead d atlas x
    markedPartitionTargetEndPairing d atlas ((-1:ℝ)+1) x u v =
      (‖x‖ ^ (-4:ℝ) * ‖x‖^2 / cartesianVolumeRatio (invertedCartesianGram g C x)) *
        ((c u).1 * (c v).1 + ∑ i, (c u).2 i * (c v).2 i) := by
  rw [markedPartitionTargetEndPairing_apply]
  norm_num

-- On a core patch, polarization at two distinct inputs reads the same
-- physical scalar product for every target weight after density conversion.
example (u v : poleGaugeTargetTests I d) (q x : poleOpen p)
    (hx : x ∈ (chartAt H q).source) (δ δ' : ℝ) :
    markedCorePartitionTargetPairing e d δ q x u v =
      markedCorePartitionTargetPairing e d δ' q x u v := by
  have h₁ := markedCorePartitionTargetPairing_apply e d δ q x hx u v
  have h₂ := markedCorePartitionTargetPairing_apply e d δ' q x hx u v
  have hρ : 0 < chartDensity hₑ q x := by
    apply chartDensity_pos
    exact hx
  exact mul_left_cancel₀ hρ.ne' (h₁.trans h₂.symm)

-- A single family of smooth negative columns works on the whole closed
-- patch support. At every point, zero synthesis detects all three entries.
example (q : poleOpen p) {K : Set (poleOpen p)} (hK : IsClosed K)
    (hs : K ⊆ (markedCoreChart (I := I) q).source) :
    ∃ b : Fin 3 → DifferentialForm I (poleOpen p) 2, ∀ x ∈ K, ∀ c : Fin 3 → ℝ,
      (∑ j, c j • (b j x : PoleTwoForm)) = 0 ↔ c = 0 := by
  obtain ⟨V, _, hKV, _, b, _, _, hframe⟩ := exists_markedCoreProjectedFrame d e q hK hs
  refine ⟨b, fun x hx c => ?_⟩
  obtain ⟨F, hF⟩ := hframe x (hKV hx)
  rw [← hF c]
  constructor
  · intro hz
    apply F.injective
    rw [map_zero]
    exact Subtype.ext hz
  · rintro rfl
    rw [map_zero]
    rfl

-- Two overlapping compact charts compute the same corrected first-jet
-- energy at one physical point, although their Christoffel symbols differ.
example (δ : ℝ) (a : DifferentialForm I (poleOpen p) 1) (q q' x : poleOpen p)
    (hx : x ∈ (extChartAt I q).source) (hx' : x ∈ (extChartAt I q').source) :
    coreCoordinateSourceEnergy e g δ a q (extChartAt I q x) =
      coreCoordinateSourceEnergy e g δ a q' (extChartAt I q' x) := by
  rw [coreCoordinateSourceEnergy_eq e g δ a q ((extChartAt I q).map_source hx),
    coreCoordinateSourceEnergy_eq e g δ a q' ((extChartAt I q').map_source hx'),
    (extChartAt I q).left_inv hx, (extChartAt I q').left_inv hx']

-- The chart constants precede both the cutoff and the input potential and
-- control the ordinary localized jet by the physical corrected energy.
example (q : poleOpen p) (δ : ℝ) {K : Set PoleModel}
    (hK : IsCompact K) (hU : K ⊆ (extChartAt I q).target) :
    ∃ m > 0, ∀ (χ : C^∞⟮I, poleOpen p; ℝ⟯) (a : poleGaugeTests I (p := p)) (x : PoleModel), x ∈ K →
      let v := (markedLocalizedPotential χ a).val
      m * ‖coreOrdinaryJet e g q v x‖^2 ≤ poleGaugeSobolevIntegrand I e g δ v v ((extChartAt I q).symm x) := by
  obtain ⟨m, hm, _, _, h⟩ := coreJetQuadratic_compact_bounds e g q δ hK hU
  refine ⟨m, hm, fun χ a x hx => ?_⟩
  dsimp only
  rw [← coreOrdinaryJet_energy e g q δ _ (hU hx)]
  exact (h x hx _).1

-- Solving for the measured defect tests the side of the equation and
-- the coefficient sqrt(2), while allowing both rows to be nonzero.
example (a : poleGaugeTests I (p := p)) (v : poleGaugeTargetTests I d) :
    (∫ x, markedTopCoefficient d e (DifferentialForm.wedge a.val v.val.2).exteriorDerivative x ∂μ) =
      ((∫ x, (hₑ).inner x (polePotentialSharp I hₑ a.val x)
        (polePotentialSharp I hₑ (markedFullTranspose d e v).val x) ∂μ) -
       (∫ x, physicalAdjointTestIntegrand d e a (fun y => v.val.1 y) (fun y => v.val.2 y) x ∂μ)) /
        Real.sqrt 2 := by
  apply (eq_div_iff (Real.sqrt_ne_zero'.mpr (by norm_num : (0:ℝ) < 2))).mpr
  rw [markedFullGreen_with_defect, sub_sub_cancel]
  ring

-- A scalar-only target has a vanishing chiral defect, without supplying
-- compact Stokes for arbitrary smooth three-forms.
example (v : poleGaugeTargetTests I d) (hβ : v.val.2 = 0) :
    IsMarkedTransposeTest d e v (markedFullTranspose d e v) := by
  apply (markedFullTranspose_isMarkedTransposeTest_iff d e v).mpr
  intro a
  have hw : DifferentialForm.wedge a.val v.val.2 = 0 := by
    apply ContMDiffSection.ext
    intro x
    rw [hβ]
    change ContinuousAlternatingMap.wedgeProduct (a.val x) 0 (ContinuousLinearMap.mul ℝ ℝ) = 0
    rw [← ContinuousAlternatingMap.wedge_productL_apply, map_zero]
  have he : (DifferentialForm.wedge a.val v.val.2).exteriorDerivative = 0 := by
    rw [hw]
    exact (DifferentialForm.exteriorDerivativeLinearMap (IM := I) (M := poleOpen p) 3).map_zero
  rw [he]
  have hz (x : poleOpen p) : markedTopCoefficient d e 0 x = 0 := by
    unfold markedTopCoefficient
    exact map_zero _
  simp only [hz, integral_zero]

-- The same primal representative is selected before the test. Compact
-- Stokes is discharged on the actual puncture for the full mixed target.
example (δ : ℝ) (z : PoleGaugeSobolevCompletion I e g δ) :
    ∃ A J, RepresentsMarkedCovariantJet g e δ z A J ∧
      (z ∈ (markedGaugeRealization d e δ).ker ↔ ∀ v : poleGaugeTargetTests I d,
        ∫ x, (hₑ).inner x (A x) (polePotentialSharp I hₑ (markedFullTranspose d e v).val x) ∂μ = 0) := by
  obtain ⟨A, J, h⟩ := exists_representsMarkedCovariantJet g e δ z
  exact ⟨A, J, h, (h.representsMarkedValue δ).ker_iff_fullTranspose d e δ⟩

-- The radii ε and 2ε on a fixed unit vector test both cutoff conventions.
example (θ : MarkedCrossSection) (ε : ℝ) (he : 0 < ε) :
    compactPoleCutoff ε (ε • (θ : PoleModel)) = 0 ∧
      compactPoleCutoff ε ((2*ε) • (θ : PoleModel)) = 1 := by
  have hθ : ‖(θ : PoleModel)‖ = 1 := mem_sphere_zero_iff_norm.mp θ.property
  constructor
  · apply compactPoleUnitCutoff_inner
    rw [smul_smul, inv_mul_cancel₀ he.ne', one_smul, hθ]
  · apply compactPoleUnitCutoff_outer
    rw [smul_smul, show ε⁻¹ * (2*ε) = 2 by field_simp, norm_smul, hθ]
    norm_num

-- Actual compact pole data supplies one regular chart ball, zero atom,
-- inverse-radius integrability and a constant valid at every scale.
example :
    ∃ (R : ℝ), 0 < R ∧ Metric.closedBall 0 R ⊆ C.chart.target ∧
      (∀ᵐ x ∂compactPoleBallVolume g C R, x ≠ 0) ∧
      Integrable (fun x : PoleModel => ‖x‖⁻¹) (compactPoleBallVolume g C R) ∧
      ∃ D : ℝ, ∀ ε > 0, (compactPoleBallVolume g C R).real (flatCutoffAnnulus ε) ≤ D * ε^4 := by
  obtain ⟨R, hR, hchart, K, _, hK⟩ := compactPoleJacobian_ball g C
  obtain ⟨hz, hi, ha⟩ := compactPoleBallVolume_cutoff_estimates g C hK
  exact ⟨R, hR, hchart, hz, hi, _, fun ε hε => (ha ε hε).2⟩

-- Test the mixed adjoint null equation using the original scalar and
-- its cocompact decay, without extending either field through the pole.
example [PreconnectedSpace (poleOpen p)] [NoncompactSpace (poleOpen p)]
    (F : C^∞⟮I, poleOpen p; ℝ⟯) (β : poleOpen p → PoleTwoForm)
    (hn : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) F β)
    (hl : Tendsto F (cocompact (poleOpen p)) (𝓝 0)) (q : poleOpen p) :
    F q = 0 :=
  midpoint_adjoint_scalar_zero_of_limit d F β hn hl q

-- Norm-equivalence from the localized global source requires genuine
-- differentiation. Reverse comparison reconstructs the original test before
-- applying its uncut physical pairing.
example {J : Type*} [Fintype J] (χ : SmoothPartitionOfUnity J I (poleOpen p) univ)
    (δ : ℝ) (x : poleOpen p) (a : poleGaugeTests I (p := p)) :
    let P := poleGaugePotentialPairing I e g δ
    P.pairing x a a ≤ (Fintype.card J : ℝ) *
      ∑ j, P.pairing x (markedLocalizedPotential (χ j) a) (markedLocalizedPotential (χ j) a) := by
  let P := poleGaugePotentialPairing I e g δ
  simpa only [markedLocalizedPotential_sum] using
    P.finite_reconstruction x (fun j => markedLocalizedPotential (χ j) a)

-- Choose the finite atlas before asking for Fredholm transport at two
-- different weights. Its cutoffs and its derivative bound work at both.
example [CompactSpace M] [T2Space (TangentBundle I M)] (atlas : MarkedCartesianAtlas C e g)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) (hp : 0 < poleTopFrameValue ν F) :
    ∃ N : MarkedFiniteAtlasNorms d atlas, ∀ δ₁ δ₂ : ℝ,
      ((N.complexOperator δ₁).IsFredholm ∧ (N.complexOperator δ₂).IsFredholm) ↔
        (hilbertComplexOperator (markedRadiusRealization d e δ₁)).IsFredholm ∧
        (hilbertComplexOperator (markedRadiusRealization d e δ₂)).IsFredholm := by
  obtain ⟨N⟩ := nonempty_markedFiniteAtlasNorms d atlas F hn ho hp
  exact ⟨N, fun a b => and_congr (N.complexFredholm_iff a) (N.complexFredholm_iff b)⟩

-- For an entirely imaginary input on that same atlas, the target compact
-- test is rD in its imaginary slot at the shifted index.
example [T2Space (TangentBundle I M)] (atlas : MarkedCartesianAtlas C e g)
    (N : MarkedFiniteAtlasNorms d atlas) (δ : ℝ) (b : poleGaugeTests I (p := p)) :
    let i := integratedTestInclusion (N.source δ).pairing μ
    let j := integratedTestInclusion (N.target (δ+1)).pairing μ
    N.complexOperator δ (hilbertComplexPair (i (0 : poleGaugeTests I (p := p))) (i b)) =
      hilbertComplexPair (j (0 : poleGaugeTargetTests I d))
        (j (markedTargetShiftTest d e δ (δ+1) (poleGaugeDifferential I d e b))) := by
  simpa only [map_zero] using N.complexOperator_test δ 0 b

-- The exterior is selected before δ. In the transition region the core
-- cutoffs still use the physical source and angular cutoffs use the product
-- source model. Both entries of each mixed term use the original cutoff.
example [T2Space (TangentBundle I M)] (atlas : MarkedCartesianAtlas C e g)
    (N : MarkedFiniteAtlasNorms d atlas) (x : PoleModel) (hx : N.L < ‖x‖) :
    ∀ δ : ℝ, ∀ a b : poleGaugeTests I (p := p),
      let loc := fun i => markedLocalizedPotential (N.cutoff i)
      (N.source δ).pairing.pairing (atlas.param x) a b =
        (∑ j : N.core.centers, (poleGaugePotentialPairing I e g δ).pairing (atlas.param x)
          (loc (.inl j) a) (loc (.inl j) b)) +
        ∑ j : N.link.centers, atlas.sourceEndPairing δ x (loc (.inr j) a) (loc (.inr j) b) := by
  intro δ a b
  dsimp only
  rw [MarkedFiniteAtlasNorms.source, markedSplitSource_pairing]
  apply congrArg (_ + ·)
  exact Finset.sum_congr rfl fun i _ => N.sourceExterior δ x hx _ _

-- At the common midpoint the two physical stability maps really are
-- identities on the same fields. The remaining independent analytic and
-- geometric premises give a bijection for the unscaled real operator.
example (atlas : MarkedCartesianAtlas C e g) (N : MarkedFiniteAtlasNorms d atlas)
    (hF : (N.complexOperator (-(3/2))).IsFredholm)
    (hR : ∀ z ∈ (markedGaugeRealization d e (-(3/2))).ker, ∃ a,
      RepresentsMarkedPotential e (-(3/2)) z a ∧ IsMarkedSmoothPrimalNull d e (-(3/2)) a)
    (hp : ∀ a, IsMarkedSmoothPrimalNull d e (-(3/2)) a → a = 0)
    (ha : ∀ f β, IsPoleGaugeWeakAdjointNull I d e (-(3/2)) f β →
      ∀ᵐ x ∂μ, f x = 0 ∧ β x = 0) :
    Function.Bijective (markedGaugeRealization d e (-(3/2))) := by
  obtain ⟨T, hT⟩ := MarkedFiniteAtlasNorms.inverse_of_physical_inputs
    (d := d) (N := N) (δ := -(3/2)) (by norm_num) (by norm_num) (fun _ => hF)
    (fun _ => ⟨fun _ h => h, fun _ _ h => h⟩) hR hp ha
  rw [← hT]
  exact T.bijective

-- At source label zero and target label one both product densities lose
-- their exponential factor on exactly the same angular patch.
example (atlas : MarkedCartesianAtlas C e g) (N : MarkedFiniteAtlasNorms d atlas)
    (a : poleGaugeTests I (p := p)) (u : poleGaugeTargetTests I d) (i : N.link.centers) :
    let χ := N.cutoff (.inr i)
    let b := markedLocalizedPotential χ a
    let U := atlas.param '' {x | N.L < ‖x‖}
    ((∫⁻ q in U, ENNReal.ofReal ((N.sourceModel 0).pairing.pairing q b b) ∂μ) =
      ∫⁻ θ : MarkedCrossSection, ∫⁻ z in Ioi (Real.log N.L),
        let x := Real.exp z • (θ : PoleModel)
        ENNReal.ofReal ((∑ j, atlas.potentialValue b.val x j ^ 2) + ∑ ij, atlas.potentialJet b.val x ij ^ 2)
        ∂volume ∂(volume : Measure PoleModel).toSphere) ∧
    ((∫⁻ q in U, ENNReal.ofReal ((χ q)^2 * markedPartitionTargetEndPairing d atlas 1 (atlas.param.symm q) u u) ∂μ) =
      ∫⁻ θ : MarkedCrossSection, ∫⁻ z in Ioi (Real.log N.L),
        let x := Real.exp z • (θ : PoleModel)
        let c := markedPartitionTargetRead d atlas x u
        ENNReal.ofReal ((χ (atlas.param x))^2 * (c.1^2 + cartesianEnergy c.2))
        ∂volume ∂(volume : Measure PoleModel).toSphere) := by
  constructor
  · simpa only [mul_zero, neg_zero, zero_mul, Real.exp_zero, ENNReal.ofReal_one, one_mul]
      using N.sourceCylinder 0 a i
  · simpa only [sub_self, mul_zero, neg_zero, zero_mul, Real.exp_zero, ENNReal.ofReal_one, one_mul]
      using N.targetCylinder 1 u i

section LinkMeasure
private abbrev LinkModel := EuclideanSpace ℝ (Fin 3)
private local instance : MeasurableSpace LinkModel := borel _
private local instance : BorelSpace LinkModel := ⟨rfl⟩

-- One pair of positive constants compares polar area and chart Haar
-- measure for every measurable subset of this fixed compact chart support.
example (q : MarkedCrossSection) {K : Set LinkModel} (hK : IsCompact K)
    (hU : K ⊆ (extChartAt (𝓡 3) q).target) :
    ∃ m M : ℝ, 0 < m ∧ 0 < M ∧ ∀ b ⊆ K, MeasurableSet b →
      ENNReal.ofReal m * (modelHaar (E := LinkModel)) b ≤
        (volume : Measure PoleModel).toSphere ((extChartAt (𝓡 3) q).symm '' b) ∧
      (volume : Measure PoleModel).toSphere ((extChartAt (𝓡 3) q).symm '' b) ≤
        ENNReal.ofReal M * (modelHaar (E := LinkModel)) b := by
  obtain ⟨m, M, hm, hM, h⟩ := markedLinkChartHaarDensity_compact_bounds q hK hU
  refine ⟨m, M, hm, hM, fun b hb hmeas => ?_⟩
  have he := markedLinkChart_toSphere_image q hmeas (hb.trans hU)
  change (volume : Measure PoleModel).toSphere ((extChartAt (𝓡 3) q).symm '' b) =
    ∫⁻ u in b, ENNReal.ofReal (markedLinkChartHaarDensity q u) ∂modelHaar at he
  rw [he]
  constructor
  · calc
      _ = ∫⁻ _ in b, ENNReal.ofReal m ∂modelHaar := by simp
      _ ≤ _ := setLIntegral_mono' hmeas fun x hx => ENNReal.ofReal_le_ofReal (h x (hb hx)).1
  · calc
      _ ≤ ∫⁻ _ in b, ENNReal.ofReal M ∂modelHaar :=
        setLIntegral_mono' hmeas fun x hx => ENNReal.ofReal_le_ofReal (h x (hb hx)).2
      _ = _ := by simp

-- One pair of constants controls the weighted ordinary log/angular differential
-- of the actual partition-localized coefficient from both sides, at all radii
-- beyond the common threshold, all four components and all real weights.
example (atlas : MarkedCartesianAtlas C e g) (N : MarkedFiniteAtlasNorms d atlas)
    (i : N.link.centers) :
    ∃ m > 0, ∃ M > 0, ∀ δ z : ℝ, N.L < Real.exp z →
      ∀ θ ∈ tsupport (N.link.partition i), ∀ a : poleGaugeTests I (p := p), ∀ j : Fin 4,
        let q : MarkedCrossSection := i
        let c := (z,(extChartAt (𝓡 3) q) θ)
        let b := markedLocalizedPotential (N.cutoff (.inr i)) a
        let f := fun y => atlas.potentialValue b.val y j
        Real.exp (-δ*z) * (m * ‖Real.exp z • fderiv ℝ f (markedLogChartMap q c)‖) ≤
          Real.exp (-δ*z) * ‖fderiv ℝ (f ∘ markedLogChartMap q) c‖ ∧
        Real.exp (-δ*z) * ‖fderiv ℝ (f ∘ markedLogChartMap q) c‖ ≤
          Real.exp (-δ*z) * (M * ‖Real.exp z • fderiv ℝ f (markedLogChartMap q c)‖) := by
  let q : MarkedCrossSection := i
  let c := extChartAt (𝓡 3) q
  let S := tsupport (N.link.partition i)
  have hs : S ⊆ c.source := by
    simpa only [c, extChartAt_source] using N.link.subordinate i
  have hK : IsCompact (c '' S) :=
    (isClosed_tsupport _).isCompact.image_of_continuousOn ((continuousOn_extChartAt (I := 𝓡 3) q).mono hs)
  have ht : c '' S ⊆ c.target := fun _ ⟨θ,hθ,he⟩ => he ▸ c.map_source (hs hθ)
  obtain ⟨m,hm,M,hM,h⟩ := atlas.logChartPotential_bounds q hK ht
  refine ⟨m,hm,M,hM,fun δ z hz θ hθ a j => ?_⟩
  have hb := h (c θ) ⟨θ,hθ,rfl⟩ z (N.exterior.trans_lt hz)
    (markedLocalizedPotential (N.cutoff (.inr i)) a).val j
  exact ⟨mul_le_mul_of_nonneg_left hb.1 (Real.exp_pos _).le,
    mul_le_mul_of_nonneg_left hb.2 (Real.exp_pos _).le⟩

end LinkMeasure

end AtlasGreenReview
