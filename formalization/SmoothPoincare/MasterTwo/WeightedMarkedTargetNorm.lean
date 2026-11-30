import SmoothPoincare.MasterTwo.WeightedMarkedAtlas
import SmoothPoincare.MasterTwo.WeightedNegativeTargetEnergy
import SmoothPoincare.MasterTwo.WeightedPunctureCompletion
import DifferentialGeometry.Topology.Manifold.OpenSubtypeModel
import DifferentialGeometry.Topology.Manifold.PartialDiffeomorph.Opens
import DifferentialGeometry.Tensor.Exterior.Pullback

/-! # Cartesian target norm on the actual marked atlas
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
The scalar and six pulled-back components use the same global smooth negative
target test and the same conformally scaled physical metric. -/

noncomputable section
open Bundle Manifold Set Filter DifferentialGeometry DifferentialGeometry.Analysis
  DifferentialGeometry.Geometry.Operator DifferentialGeometry.Geometry.Metric
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
private abbrev CartesianTwo := Fin 6 → ℝ

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T2Space M] {p : M}
  {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}
  {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}

/-- Pull a two-form back through the actual marked parametrization. -/
def markedTargetForm (A : MarkedCartesianAtlas C e g)
    (b : DifferentialForm I (poleOpen p) 2) (x : PoleModel) : PoleTwoForm :=
  (b (A.param x)).compContinuousLinearMap (mfderiv 𝓘₄ I A.param x)

private def modelFormValue (U : TopologicalSpace.Opens PoleModel)
    (b : DifferentialForm 𝓘₄ U 2) (x : U) : PoleTwoForm := b x

set_option backward.isDefEq.respectTransparency false in
private theorem form_on_model_open_continuous
    (U : TopologicalSpace.Opens PoleModel) (b : DifferentialForm 𝓘₄ U 2) :
    Continuous (modelFormValue U b) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  let V := Bundle.continuousAlternatingMap ℝ (Fin 2) PoleModel (TangentSpace 𝓘₄) ℝ (Bundle.Trivial U ℝ)
  let T := trivializationAt PoleTwoForm V x
  have h := (T.contMDiffAt_section_iff
    (mem_baseSet_trivializationAt PoleTwoForm V x)).mp (b.contMDiff_toFun x)
  have ht (y : U) : (T ⟨y, b y⟩).2 = modelFormValue U b y := by
    dsimp only [T, V]
    rw [FiberBundle.trivializationAt_continuousAlternatingMap_apply]
    ext v
    simp [ContinuousAlternatingMap.inCoordinates, symmL_opens_model]
    rfl
  have heq : (fun y : U => (T ⟨y, b y⟩).2) = modelFormValue U b := funext ht
  exact heq ▸ h.continuousAt

set_option backward.isDefEq.respectTransparency false in
/-- The raw Cartesian two-form varies continuously on the actual tail. -/
theorem markedTargetForm_continuousOn (A : MarkedCartesianAtlas C e g)
    (b : DifferentialForm I (poleOpen p) 2) :
    ContinuousOn (markedTargetForm A b) {x | A.R < ‖x‖} := by
  let U : TopologicalSpace.Opens PoleModel := ⟨{x | A.R < ‖x‖},
    isOpen_lt continuous_const continuous_norm⟩
  have hsrc : (U : Set PoleModel) ⊆ A.param.source := fun x hx => A.source_mem x hx
  let V : TopologicalSpace.Opens (poleOpen p) :=
    ⟨A.param '' (U : Set PoleModel), image_opens_isOpen A.param hsrc⟩
  let Ψ : Diffeomorph 𝓘₄ I U V ∞ := A.param.toOpensDiffeo hsrc
  let f : U → poleOpen p := fun y => (Ψ y).val
  have hf : ContMDiff 𝓘₄ I ∞ f :=
    (contMDiff_subtype_val (U := V)).comp Ψ.contMDiff
  let β := DifferentialForm.pullback f hf b
  apply continuousOn_iff_continuous_domRestrict.mpr
  change Continuous (fun y : U => markedTargetForm A b y)
  have heq : (fun y : U => markedTargetForm A b y) = modelFormValue U β := by
    funext y
    have hv : MDifferentiableAt I I (Subtype.val : V → poleOpen p) (Ψ y) :=
      (contMDiff_subtype_val (n := ∞) (U := V)).mdifferentiable (by simp) (Ψ y)
    have hd := mfderiv_comp y hv (Ψ.contMDiff.mdifferentiable (by simp) y)
    ext v
    change b (A.param y) (fun i => mfderiv 𝓘₄ I A.param y (v i)) =
      b (A.param y) (fun i => mfderiv 𝓘₄ I f y (v i))
    congr 1
    funext i
    have hdi := DFunLike.congr_fun hd (v i)
    change mfderiv 𝓘₄ I f y (v i) =
      mfderiv I I Subtype.val (Ψ y) (mfderiv 𝓘₄ I Ψ y (v i)) at hdi
    rw [mfderiv_subtype_val_apply] at hdi
    exact (A.param.mfderiv_toOpensDiffeo hsrc y (v i)).symm.trans hdi.symm
  rw [heq]
  exact form_on_model_open_continuous U β

set_option backward.isDefEq.respectTransparency false in
private def targetCartesianEval (d : RiemannianHodgeContract I g ν p s)
    (A : MarkedCartesianAtlas C e g) (x : PoleModel) :
    ↥(poleGaugeTargetTests I d) →ₗ[ℝ] ℝ × CartesianTwo := by
  let ev : ↥(poleGaugeTargetTests I d) →ₗ[ℝ] (ℝ × PoleTwoForm) :=
    { toFun := fun u => (u.val.1 (A.param x), u.val.2 (A.param x))
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  let F : PoleModel →L[ℝ] PoleModel := mfderiv 𝓘₄ I A.param x
  let B := flatCoordinateFormEquiv.toLinearEquiv.toLinearMap.comp
    (ContinuousAlternatingMap.compContinuousLinearMapCLM F).toLinearMap
  exact ((‖x‖ • LinearMap.fst ℝ ℝ PoleTwoForm).prod
    (‖x‖ • B.comp (LinearMap.snd ℝ ℝ PoleTwoForm))).comp ev

private def targetCartesianDot : (ℝ × CartesianTwo) →ₗ[ℝ] (ℝ × CartesianTwo) →ₗ[ℝ] ℝ :=
  (LinearMap.mul ℝ ℝ).compl₁₂ (LinearMap.fst ℝ ℝ CartesianTwo) (LinearMap.fst ℝ ℝ CartesianTwo) +
    ∑ i : Fin 6, (LinearMap.mul ℝ ℝ).compl₁₂
      ((LinearMap.proj i).comp (LinearMap.snd ℝ ℝ CartesianTwo))
      ((LinearMap.proj i).comp (LinearMap.snd ℝ ℝ CartesianTwo))

/-- Product target pairing as a density against physical Riemannian volume.
Radius multiplication acts on both the scalar and the negative two-form. -/
def markedTargetEndPairing (d : RiemannianHodgeContract I g ν p s)
    (A : MarkedCartesianAtlas C e g) (δ : ℝ) (x : PoleModel) :
    ↥(poleGaugeTargetTests I d) →ₗ[ℝ] ↥(poleGaugeTargetTests I d) →ₗ[ℝ] ℝ :=
  (‖x‖ ^ (-4 : ℝ) * (‖x‖ ^ (-δ)) ^ 2 /
    cartesianVolumeRatio (invertedCartesianGram g C x)) •
      targetCartesianDot.compl₁₂ (targetCartesianEval d A x) (targetCartesianEval d A x)

theorem markedTargetEndPairing_apply (d : RiemannianHodgeContract I g ν p s)
    (A : MarkedCartesianAtlas C e g) (δ : ℝ) (x : PoleModel) (u v : ↥(poleGaugeTargetTests I d)) :
    markedTargetEndPairing d A δ x u v =
    (‖x‖ ^ (-4 : ℝ) * (‖x‖ ^ (-δ)) ^ 2 /
      cartesianVolumeRatio (invertedCartesianGram g C x)) *
      ((‖x‖ * u.val.1 (A.param x)) * (‖x‖ * v.val.1 (A.param x)) +
      ∑ i : Fin 6, (‖x‖ * flatCoordinateFormEquiv (markedTargetForm A u.val.2 x) i) *
        (‖x‖ * flatCoordinateFormEquiv (markedTargetForm A v.val.2 x) i)) := by
  change _ * targetCartesianDot (targetCartesianEval d A x u) (targetCartesianEval d A x v) = _
  congr 1

set_option backward.isDefEq.respectTransparency false in
/-- The full physical two-form pairing pulls back to the inverse-Gram minors
in the six actual basis components. -/
theorem markedTargetForm_pairing (d : RiemannianHodgeContract I g ν p s)
    (A : MarkedCartesianAtlas C e g) {x : PoleModel} (hx : A.R < ‖x‖)
    (u v : DifferentialForm I (poleOpen p) 2) :
    ((d.scale (A.param x).val).conformal (e.logFactor (A.param x))).formMetric
      (u (A.param x)) (v (A.param x)) =
    ∑ i : Fin 6, ∑ j : Fin 6, cartesianExteriorCometric (invertedCartesianGram g C x) i j *
      flatCoordinateFormEquiv (markedTargetForm A u x) i *
      flatCoordinateFormEquiv (markedTargetForm A v x) j := by
  let U : TopologicalSpace.Opens PoleModel := ⟨A.param.source, A.param.open_source⟩
  have hU : (U : Set PoleModel) ⊆ A.param.source := Subset.rfl
  let Ψ := A.param.toOpensDiffeo hU
  let y : U := ⟨x, A.source_mem x hx⟩
  let F : PoleModel ≃L[ℝ] PoleModel := Ψ.mfderivToContinuousLinearEquiv (by simp) y
  have hF (w : PoleModel) : F w = mfderiv 𝓘₄ I A.param x w := by
    have he := DFunLike.congr_fun (Ψ.mfderivToContinuousLinearEquiv_coe (by simp) (x := y)) w
    exact he.trans (A.param.mfderiv_toOpensDiffeo hU y w)
  let q := A.param x
  let ϕ := e.logFactor q
  let t := (d.scale q.val).conformal ϕ
  let L : PoleModel ≃ₗ[ℝ] PoleCovector := (metricFlatMap g q.val).trans
    (LinearEquiv.smulOfNeZero ℝ PoleCovector (Real.exp (2 * ϕ)) (Real.exp_ne_zero _))
  have hL (a c : PoleCovector) : t.dualMetric a c = a (L.symm c) := by
    change ((d.scale q.val).conformal ϕ).dualMetric a c = a (L.symm c)
    rw [PoleFibreScale.conformal_dualMetric, LinearMap.smul_apply, LinearMap.smul_apply,
      smul_eq_mul, d.dualMetric_eq, inner_metricSharp]
    change Real.exp (-(2 * ϕ)) * a ((metricFlatMap g q.val).symm c) =
      a ((metricFlatMap g q.val).symm ((Real.exp (2 * ϕ))⁻¹ • c))
    rw [map_smul, map_smul, Real.exp_neg, smul_eq_mul]
  let Q := invertedCartesianGram g C x
  have hQ (i j : Fin 4) :
      Q i j = L (F (weightedCartesianTangentBasis j)) (F (weightedCartesianTangentBasis i)) := by
    have hb (k : Fin 4) : weightedCartesianTangentBasis k = EuclideanSpace.single k 1 := by simp
    rw [hb, hb, hF, hF]
    let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
    apply (A.gram x hx i j).symm.trans
    change h.inner q _ _ = _
    rw [h.symm q]
    dsimp only [h]
    rw [poleEndMetric, conformalMetricOfContDiff_inner]
    rfl
  let E : PoleTwoForm ≃L[ℝ] PoleTwoForm := F.symm.continuousAlternatingMapCongrLeft
  let B := pullPairing t.formMetric.toContinuousLinearMap E.symm.toContinuousLinearMap
  have hB (i j : Fin 6) : B (flatCartesianWedgeForm i) (flatCartesianWedgeForm j) =
      cartesianExteriorCometric Q i j := by
    exact formMetric_cartesian_minors t F L hL Q hQ i j
  have hE (b : DifferentialForm I (poleOpen p) 2) : E (b q) = markedTargetForm A b x := by
    ext w
    change b q (fun i => F (w i)) = b q (fun i => mfderiv 𝓘₄ I A.param x (w i))
    simp_rw [hF]
  change t.formMetric (u q) (v q) = _
  rw [← hE u, ← hE v, ← formPairing_eq_exteriorContraction B Q hB]
  rw [show B (E (u q)) (E (v q)) = t.formMetric (E.symm (E (u q))) (E.symm (E (v q))) from rfl,
    E.symm_apply_apply, E.symm_apply_apply]

variable [I.Boundaryless] [T2Space (TangentBundle I M)]

private theorem markedExteriorEnergy_bounds
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) :
    ∀ᶠ x in poleCoordinateInfinity, ∀ a : Fin 6 → ℝ,
      cartesianEnergy a / 2 ≤
        cartesianContraction (cartesianExteriorCometric (invertedCartesianGram g C x)) a ∧
      cartesianContraction (cartesianExteriorCometric (invertedCartesianGram g C x)) a ≤
        2 * cartesianEnergy a := by
  apply cartesianNearIdentityContraction
  intro i j
  have hmat : Matrix.of flatCartesianGram = 1 := by ext k l; rfl
  have hentry (k l : Fin 4) : ContDiffAt ℝ ∞ (fun Q => cartesianCometric Q k l) flatCartesianGram :=
    contDiffAt_inv_of_entries _ (by intro a b; change ContDiff ℝ ∞ fun Q : PoleCartesianGram => Q a b; fun_prop)
      (by simp [hmat]) k l
  have he : ContDiffAt ℝ ∞ (fun Q => cartesianExteriorCometric Q i j) flatCartesianGram :=
    ((hentry _ _).mul (hentry _ _)).sub ((hentry _ _).mul (hentry _ _))
  obtain ⟨K, _, hb⟩ := smooth_invertedGram_bounds g C F hn ho _ (he.of_le (by simp))
  have ht : Tendsto (fun x : PoleModel => ‖x‖⁻¹) poleCoordinateInfinity (𝓝 0) :=
    tendsto_inv_atTop_zero.comp tendsto_comap
  have hs : Tendsto (fun x : PoleModel => K * ‖x‖⁻¹ ^ 2) poleCoordinateInfinity (𝓝 0) := by
    simpa using (ht.pow 2).const_mul K
  rw [← cartesianExteriorCometric_flat i j, ← tendsto_sub_nhds_zero_iff, tendsto_zero_iff_norm_tendsto_zero]
  exact squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) (hb.mono fun _ h => h.1) hs

omit [I.Boundaryless] [T2Space (TangentBundle I M)] in
/-- The product target pairing is symmetric for every pair of actual tests. -/
theorem markedTargetEndPairing_comm (d : RiemannianHodgeContract I g ν p s)
    (A : MarkedCartesianAtlas C e g) (δ : ℝ) (x : PoleModel) (u v : ↥(poleGaugeTargetTests I d)) :
    markedTargetEndPairing d A δ x u v = markedTargetEndPairing d A δ x v u := by
  rw [markedTargetEndPairing_apply, markedTargetEndPairing_apply]
  congr 2
  · exact mul_comm _ _
  · exact Finset.sum_congr rfl fun i _ => mul_comm _ _

/-- The target comparison holds simultaneously for all weights and global tests,
with the inverse physical density included. -/
theorem markedTargetEndPairing_eventually_compare (d : RiemannianHodgeContract I g ν p s)
    (A : MarkedCartesianAtlas C e g)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) :
    ∀ᶠ x in poleCoordinateInfinity, ∀ (δ : ℝ) (u : ↥(poleGaugeTargetTests I d)),
      markedTargetEndPairing d A δ x u u ≤ 4 * (poleGaugeTargetPairing I d e δ).pairing (A.param x) u u ∧
      (poleGaugeTargetPairing I d e δ).pairing (A.param x) u u ≤ 4 * markedTargetEndPairing d A δ x u u := by
  obtain ⟨_, _, hρ⟩ := markedGaugeCoefficient_bounds g C F hn ho 0 0
  filter_upwards [hρ, markedExteriorEnergy_bounds F hn ho,
    Filter.Eventually.comap (eventually_gt_atTop A.R) (fun x : PoleModel => ‖x‖)] with x hd hE hx
  intro δ u
  let r := ‖x‖
  let w := r ^ (-4 : ℝ) * (r ^ (-(δ - 1))) ^ 2
  let z := u.val.1 (A.param x)
  let b := flatCoordinateFormEquiv (markedTargetForm A u.val.2 x)
  let ρ := cartesianVolumeRatio (invertedCartesianGram g C x)
  have hr : 0 < r := A.positive.trans hx
  have hw : 0 ≤ w := by dsimp [w]; positivity
  have hρp : 0 < ρ := lt_of_lt_of_le (by norm_num) hd.1
  have hlo : (1/2 : ℝ) ≤ ρ := hd.1
  have hhi : ρ ≤ 2 := hd.2.1
  have hphysical := markedTargetForm_pairing d A hx u.val.2 u.val.2
  change _ = cartesianContraction (cartesianExteriorCometric (invertedCartesianGram g C x)) b at hphysical
  let E := z ^ 2 + cartesianEnergy b
  let P := z ^ 2 + cartesianContraction (cartesianExteriorCometric (invertedCartesianGram g C x)) b
  have hE' : 0 ≤ E := add_nonneg (sq_nonneg _) (Finset.sum_nonneg fun _ _ => sq_nonneg _)
  have hP : E / 2 ≤ P ∧ P ≤ 2 * E := by
    dsimp [E, P]
    constructor <;> linarith [(hE b).1, (hE b).2, sq_nonneg z]
  have hphys : (poleGaugeTargetPairing I d e δ).pairing (A.param x) u u = w * P := by
    rw [poleGaugeTargetPairing_eq, poleGaugeTargetIntegrand, A.radius_eq x hx, hphysical]
    dsimp [w, r, P, z]
    ring
  have hcart : markedTargetEndPairing d A δ x u u = w * (E / ρ) := by
    rw [markedTargetEndPairing_apply]
    change (r ^ (-4 : ℝ) * (r ^ (-δ)) ^ 2 / ρ) *
      ((r * z) * (r * z) + ∑ i, (r * b i) * (r * b i)) = _
    have hdot : (r * z) * (r * z) + ∑ i, (r * b i) * (r * b i) = r ^ 2 * E := by
      unfold E cartesianEnergy
      rw [mul_add, Finset.mul_sum]
      congr 1
      · ring
      · exact Finset.sum_congr rfl fun i _ => by ring
    rw [hdot]
    dsimp [w]
    rw [show -(δ - 1) = -δ + 1 by ring, Real.rpow_add hr, Real.rpow_one]
    ring
  rw [hphys, hcart]
  have hleft : E / ρ ≤ 4 * P := by
    rw [div_le_iff₀ hρp]
    have h₁ := mul_le_mul_of_nonneg_left hlo (show 0 ≤ 4 * P by linarith only [hP.1, hE'])
    linarith only [h₁, hP.1]
  have hright : P ≤ 4 * (E / ρ) := by
    rw [← mul_div_assoc, le_div_iff₀ hρp]
    have h₁ := mul_le_mul_of_nonneg_left hhi (show 0 ≤ P by linarith only [hP.1, hE'])
    linarith only [h₁, hP.2]
  constructor
  · nlinarith only [mul_le_mul_of_nonneg_left hleft hw]
  · nlinarith only [mul_le_mul_of_nonneg_left hright hw]

omit [I.Boundaryless] [T2Space (TangentBundle I M)] in
/-- Continuity of the Cartesian product target pairing wherever the physical
Gram is continuous and its volume density is positive. -/
theorem markedTargetEndPairing_continuousAt (d : RiemannianHodgeContract I g ν p s)
    (A : MarkedCartesianAtlas C e g) (δ : ℝ) (u v : ↥(poleGaugeTargetTests I d)) {x : PoleModel}
    (hx : A.R < ‖x‖) (hG : ContinuousAt (invertedCartesianGram g C) x)
    (hρ : cartesianVolumeRatio (invertedCartesianGram g C x) ≠ 0) :
    ContinuousAt (fun y => markedTargetEndPairing d A δ y u v) x := by
  have hopen : IsOpen {x : PoleModel | A.R < ‖x‖} := isOpen_lt continuous_const continuous_norm
  have htail := hopen.mem_nhds hx
  have hr : 0 < ‖x‖ := A.positive.trans hx
  have hρ' : ContinuousAt (fun y => cartesianVolumeRatio (invertedCartesianGram g C y)) x := by
    apply Real.continuous_sqrt.continuousAt.comp
    exact continuous_id.matrix_det.continuousAt.comp (continuousAt_pi.mpr fun i =>
      continuousAt_pi.mpr fun j => continuousAt_pi.mp (continuousAt_pi.mp hG i) j)
  have hw : ContinuousAt (fun y : PoleModel => ‖y‖ ^ (-4 : ℝ) * (‖y‖ ^ (-δ)) ^ 2 /
      cartesianVolumeRatio (invertedCartesianGram g C y)) x :=
    ((continuous_norm.continuousAt.rpow_const (Or.inl hr.ne')).mul
      ((continuous_norm.continuousAt.rpow_const (Or.inl hr.ne')).pow 2)).div hρ' hρ
  have ha : ContinuousAt (A.param : PoleModel → poleOpen p) x :=
    (A.param.contMDiffOn.contMDiffAt (A.param.open_source.mem_nhds (A.source_mem x hx))).continuousAt
  have hscalar (a : ↥(poleGaugeTargetTests I d)) : ContinuousAt (fun y => ‖y‖ * a.val.1 (A.param y)) x :=
    continuous_norm.continuousAt.mul (a.val.1.contMDiff.continuous.continuousAt.comp ha)
  have hform (a : ↥(poleGaugeTargetTests I d)) (i : Fin 6) :
      ContinuousAt (fun y => ‖y‖ * flatCoordinateFormEquiv (markedTargetForm A a.val.2 y) i) x :=
    continuous_norm.continuousAt.mul ((continuous_apply i).continuousAt.comp
      (flatCoordinateFormEquiv.continuous.continuousAt.comp
        ((markedTargetForm_continuousOn A a.val.2).continuousAt htail)))
  simp_rw [markedTargetEndPairing_apply]
  exact hw.mul (((hscalar u).mul (hscalar v)).add
    (tendsto_finsetSum Finset.univ fun i _ => (hform u i).mul (hform v i)))

/-- One exterior gives the required continuity and norm comparison on every
pair of global target tests, at every weight. -/
theorem markedTargetEndPairing_exists_exterior (d : RiemannianHodgeContract I g ν p s)
    (A : MarkedCartesianAtlas C e g)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) :
    ∃ L ≥ A.R, ∀ δ : ℝ,
      (∀ u v : ↥(poleGaugeTargetTests I d), ContinuousOn (fun x => markedTargetEndPairing d A δ x u v) {x | L < ‖x‖}) ∧
      (∀ x, L < ‖x‖ → ∀ u : ↥(poleGaugeTargetTests I d),
        markedTargetEndPairing d A δ x u u ≤ 4 * (poleGaugeTargetPairing I d e δ).pairing (A.param x) u u ∧
        (poleGaugeTargetPairing I d e δ).pairing (A.param x) u u ≤ 4 * markedTargetEndPairing d A δ x u u) := by
  obtain ⟨_, _, hρ⟩ := markedGaugeCoefficient_bounds g C F hn ho 0 0
  obtain ⟨_, _, hG⟩ := invertedCartesianGram_bounds g C F hn ho
  have hall := hρ.and (hG.and (markedTargetEndPairing_eventually_compare d A F hn ho))
  obtain ⟨R, hR⟩ := eventually_atTop.mp (eventually_comap.mp hall)
  refine ⟨max A.R R, le_max_left .., fun δ => ⟨?_, ?_⟩⟩
  · intro u v x hx
    have hs := hR ‖x‖ ((le_max_right ..).trans hx.le) x rfl
    exact (markedTargetEndPairing_continuousAt d A δ u v ((le_max_left ..).trans_lt hx)
      hs.2.1.2.2.continuousAt (ne_of_gt (lt_of_lt_of_le (by norm_num) hs.1.1))).continuousWithinAt
  · intro x hx
    exact (hR ‖x‖ ((le_max_right ..).trans hx.le) x rfl).2.2 δ

end SmoothPoincare.MasterTwo
