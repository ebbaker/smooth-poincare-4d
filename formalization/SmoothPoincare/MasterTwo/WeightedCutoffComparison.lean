import SmoothPoincare.MasterTwo.WeightedSmoothNegativeFrame
import SmoothPoincare.MasterTwo.WeightedChiralUniform
import DifferentialGeometry.Topology.VectorField.PartialDiffeomorphLinearization
import Mathlib.Analysis.SpecialFunctions.SmoothTransition

/-! # The global cutoff comparison for the physical scaled gauge operator

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input checkout `bcacf7a`. Actual serving model and effort are unavailable.
The comparison uses the original puncture and the signed negative target. -/

noncomputable section
open Bundle DifferentialGeometry Filter Set
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}

local notation "X" => poleOpen p
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)

namespace MarkedCartesianAtlas

variable (A : MarkedCartesianAtlas C e g)

/-- A radial cutoff and a smooth global continuation of the inverse chart,
with exact agreement as germs throughout the support of the cutoff. -/
structure ComparisonCutoff (L : ℝ) where
  large : A.R ≤ L
  χ : X → ℝ
  χ_smooth : ContMDiff I 𝓘(ℝ) ∞ χ
  χ_range : ∀ q, χ q ∈ Icc (0 : ℝ) 1
  χ_support : tsupport χ ⊆ A.param '' {x | L < ‖x‖}
  far : ℝ
  far_large : L < far
  χ_far : ∀ x, far ≤ ‖x‖ → χ (A.param x) = 1
  coordinate : X → PoleModel
  coordinate_smooth : ContMDiff I 𝓘₄ ∞ coordinate
  coordinate_germ : ∀ q ∈ tsupport χ, coordinate =ᶠ[𝓝 q] A.param.symm

/-- A prescribed sufficiently distant cut admits such a comparison cutoff.
The original radius is bounded on the compact core of that cut. -/
theorem exists_comparisonCutoff (L : ℝ) (hL : A.R ≤ L) :
    Nonempty (A.ComparisonCutoff L) := by
  let W := A.param '' {x : PoleModel | L < ‖x‖}
  have hWt : W ⊆ A.param.target := by
    rintro _ ⟨x, hx, rfl⟩
    exact A.param.map_source (A.source_mem x (hL.trans_lt hx))
  have hr := e.smooth.continuous
  obtain ⟨b, hb⟩ := (A.compact_core L hL).bddAbove_image hr.continuousOn
  let t := max L b + 3
  have htL : L < t := by dsimp [t]; linarith [le_max_left L b]
  have htb : b < t - 2 := by dsimp [t]; linarith [le_max_right L b]
  have hlarge (q : X) (hq : t - 2 ≤ e.radius q) : q ∈ W := by
    by_contra! hc
    exact (not_lt_of_ge (hb (mem_image_of_mem e.radius hc))) (htb.trans_le hq)
  let χ : X → ℝ := fun q => Real.smoothTransition (e.radius q - t)
  let ψ : X → ℝ := fun q => Real.smoothTransition (e.radius q - (t - 2))
  have hsmooth (a : ℝ) : ContMDiff I 𝓘(ℝ) ∞ (fun q => Real.smoothTransition (e.radius q - a)) :=
    Real.smoothTransition.contDiff.contMDiff.comp (e.smooth.sub contMDiff_const)
  have hsupport (a : ℝ) :
      tsupport (fun q => Real.smoothTransition (e.radius q - a)) ⊆ e.radius ⁻¹' Ici a := by
    apply closure_minimal ?_ (isClosed_Ici.preimage hr)
    intro q hq
    change a ≤ e.radius q
    by_contra! hh
    exact hq (Real.smoothTransition.zero_of_nonpos (sub_nonpos.mpr hh.le))
  let κ : X → PoleModel := fun q => ψ q • A.param.symm q
  have hκ : ContMDiff I 𝓘₄ ∞ κ := by
    intro q
    by_cases hq : q ∈ tsupport ψ
    · have hqt := hWt (hlarge q (hsupport (t - 2) hq))
      exact (hsmooth (t - 2) q).smul
        (A.param.symm.contMDiffOn.contMDiffAt (A.param.open_target.mem_nhds hqt))
    · have hz := notMem_tsupport_iff_eventuallyEq.mp hq
      apply (contMDiffAt_const (c := (0 : PoleModel))).congr_of_eventuallyEq
      filter_upwards [hz] with y hy
      change ψ y = 0 at hy
      simp [κ, hy]
  refine ⟨⟨hL, χ, hsmooth t, fun q => ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩,
    fun q hq => hlarge q (by have hh := hsupport t hq; change t ≤ e.radius q at hh; linarith),
    t + 1, by linarith, ?_, κ, hκ, ?_⟩⟩
  · intro x hx
    have hxr : A.R < ‖x‖ := by linarith
    change Real.smoothTransition (e.radius (A.param x) - t) = 1
    rw [A.radius_eq x hxr]
    exact Real.smoothTransition.one_of_one_le (by linarith)
  · intro q hq
    have hh := hsupport t hq
    change t ≤ e.radius q at hh
    have hpre := hr.continuousAt.preimage_mem_nhds (isOpen_Ioi.mem_nhds (show t - 1 < e.radius q by linarith))
    filter_upwards [hpre] with y hy
    have hp : ψ y = 1 := Real.smoothTransition.one_of_one_le (by
      change t - 1 < e.radius y at hy
      linarith)
    simp [κ, hp]

/-- The frozen scalar row is the negative trace of the ordinary scaled jet. -/
def comparisonFlatScalar (a : DifferentialForm I X 1) (x : PoleModel) : ℝ :=
  -(∑ i : Fin 4, A.potentialJet a x (i,i))

/-- The frozen chiral row uses the normalized three-coordinate target. -/
def comparisonFlatChiral (a : DifferentialForm I X 1) (x : PoleModel) : Fin 3 → ℝ :=
  cartesianChiralOutput flatCartesianGram (alternatingJet (A.potentialJet a x))

private theorem potentialJet_smooth (a : DifferentialForm I X 1) {x : PoleModel} (hx : A.R < ‖x‖)
    (ij : Fin 4 × Fin 4) : ContDiffAt ℝ ∞ (fun y => A.potentialJet a y ij) x := by
  have hnorm : ContDiffAt ℝ ∞ (fun y : PoleModel => ‖y‖) x :=
    contDiffAt_norm ℝ (norm_pos_iff.mp (A.positive.trans hx))
  exact hnorm.mul (((A.potentialValue_smooth a (A.source_mem x hx) ij.2).fderiv_right (m := ∞)
    (by simp)).clm_apply contDiffAt_const)

private theorem comparisonFlatScalar_smooth (a : DifferentialForm I X 1) {x : PoleModel}
    (hx : A.R < ‖x‖) : ContDiffAt ℝ ∞ (A.comparisonFlatScalar a) x :=
  (ContDiffAt.sum fun i _ => A.potentialJet_smooth a hx (i,i)).neg

private theorem comparisonFlatChiral_smooth (a : DifferentialForm I X 1) {x : PoleModel}
    (hx : A.R < ‖x‖) (j : Fin 3) : ContDiffAt ℝ ∞ (fun y => A.comparisonFlatChiral a y j) x := by
  let w := A.potentialJet a
  have h (ij : Fin 4 × Fin 4) := A.potentialJet_smooth a hx ij
  fin_cases j
  all_goals
    simp only [comparisonFlatChiral, cartesianChiralOutput_flat, alternatingJet]
  · exact ((h (0,1)).sub (h (1,0))).add ((h (2,3)).sub (h (3,2)))
  · exact ((h (0,2)).sub (h (2,0))).sub ((h (1,3)).sub (h (3,1)))
  · exact ((h (0,3)).sub (h (3,0))).add ((h (1,2)).sub (h (2,1)))

variable {A} {L : ℝ} (B : A.ComparisonCutoff L)

private theorem ComparisonCutoff.coord_exterior (q : X) (hq : q ∈ tsupport B.χ) :
    L < ‖B.coordinate q‖ := by
  obtain ⟨x, hx, he⟩ := B.χ_support hq
  have hleft : A.param.symm.toPartialEquiv (A.param x) = x :=
    A.param.left_inv (A.source_mem x (B.large.trans_lt hx))
  rw [(B.coordinate_germ q hq).eq_of_nhds, ← he, hleft]
  exact hx

private theorem ComparisonCutoff.localized_contMDiff (f : PoleModel → ℝ)
    (hf : ∀ x, L < ‖x‖ → ContDiffAt ℝ ∞ f x) :
    ContMDiff I 𝓘(ℝ) ∞ (fun q => B.χ q * f (B.coordinate q)) := by
  intro q
  by_cases hq : q ∈ tsupport B.χ
  · exact (B.χ_smooth q).mul ((hf _ (B.coord_exterior q hq)).contMDiffAt.comp q (B.coordinate_smooth q))
  · apply (contMDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq
    filter_upwards [notMem_tsupport_iff_eventuallyEq.mp hq] with y hy
    change B.χ y = 0 at hy
    rw [hy, zero_mul]

set_option backward.isDefEq.respectTransparency false in
private def cartesianConstantForm (u : PoleTwoForm) :
    DifferentialForm 𝓘₄ PoleModel 2 := by
  refine ⟨fun _ => u, ?_⟩
  intro x
  let E := trivializationAt PoleTwoForm (PoleFormBundle 𝓘₄ (M := PoleModel)) x
  apply (Bundle.Trivialization.contMDiffAt_section_iff E
    (mem_baseSet_trivializationAt _ _ _)).mpr
  have h (y : PoleModel) :
      (E ⟨y, u⟩).2 = u := by
    simp only [E, continuousAlternatingMap_trivializationAt_apply]
    let T := trivializationAt PoleModel (TangentSpace 𝓘₄) x
    have hy : y ∈ T.baseSet := by simp [T, TangentBundle.trivializationAt_baseSet]
    have hid : T.symmL ℝ y = ContinuousLinearMap.id ℝ PoleModel := by
      ext v
      rw [T.symmL_apply hy]
      exact congrArg Prod.snd ((trivializationAt_model_space_apply
        (p := ⟨y, T.symm y v⟩) x).symm.trans (T.apply_mk_symm hy v))
    rw [hid]
    ext v
    rfl
  exact (contMDiffAt_const (c := u)).congr_of_eventuallyEq (Eventually.of_forall h)

private def ComparisonCutoff.rawFrame (j : Fin 3) : DifferentialForm I X 2 :=
  DifferentialForm.pullback B.coordinate B.coordinate_smooth
    (cartesianConstantForm (flatCoordinateFormEquiv.symm (flatCoordinatePositiveBasis j)))

/-- Each constant frozen basis vector is pulled into the original puncture by
the continued inverse chart and projected through its physical signed star. -/
def ComparisonCutoff.comparisonFrame (d : RiemannianHodgeContract I g ν p s)
    (j : Fin 3) : DifferentialForm I X 2 :=
  (1/2 : ℝ) • (B.rawFrame j - (poleGaugeConformalScale_smooth I d e).star I (B.rawFrame j))

set_option backward.isDefEq.respectTransparency false in
theorem ComparisonCutoff.comparisonFrame_apply (d : RiemannianHodgeContract I g ν p s)
    (j : Fin 3) (q : X) :
    B.comparisonFrame d j q =
      negativeHodgeProjection (d.scale q.val).formStar.toContinuousLinearMap
        ((flatCoordinateFormEquiv.symm (flatCoordinatePositiveBasis j)).compContinuousLinearMap
          (mfderiv I 𝓘₄ B.coordinate q)) := by
  rw [ComparisonCutoff.comparisonFrame, DifferentialForm.smul_apply, DifferentialForm.sub_apply,
    SmoothHodgePairings.star_apply, PoleFibreScale.conformal_formStar, negativeHodgeProjection_apply,
    ComparisonCutoff.rawFrame, DifferentialForm.pullback_apply]
  let b : PoleTwoForm := (flatCoordinateFormEquiv.symm (flatCoordinatePositiveBasis j)).compContinuousLinearMap
    (mfderiv I 𝓘₄ B.coordinate q)
  change (1 / 2 : ℝ) • (b + (-1 : ℝ) • (d.scale q.val).formStar b) =
    (2 : ℝ)⁻¹ • (b - (d.scale q.val).formStar b)
  rw [one_div]
  congr 1
  exact (congrArg (b + ·) (neg_one_smul ℝ ((d.scale q.val).formStar b))).trans
    (sub_eq_add_neg b ((d.scale q.val).formStar b)).symm

set_option backward.isDefEq.respectTransparency false in
private theorem ComparisonCutoff.comparisonFrame_negative (d : RiemannianHodgeContract I g ν p s)
    (j : Fin 3) (q : X) :
    (B.comparisonFrame d j q : PoleTwoForm) ∈ (d.scale q.val).negativeForms := by
  rw [B.comparisonFrame_apply d j q]
  apply ((d.scale q.val).mem_negativeForms _).2
  exact (mem_negativeHodgeSpace (d.scale q.val).formStar.toContinuousLinearMap _).1
    (negativeHodgeProjection_mem (d.scale q.val).formStar.toContinuousLinearMap
      (d.scale q.val).formStar_formStar _)

private theorem potentialJet_zero_off_test (a : poleGaugeTests I (p := p)) {x : PoleModel}
    (hx : x ∈ A.param.source) (ha : A.param x ∉ closure {q | a.val q ≠ 0}) (ij : Fin 4 × Fin 4) :
    A.potentialJet a.val x ij = 0 := by
  let f : X → PoleModel [⋀^Fin 1]→L[ℝ] ℝ := fun q => a.val q
  have h := (notMem_tsupport_iff_eventuallyEq (f := f)).mp ha
  have hcont := (A.param.contMDiffOn.contMDiffAt (A.param.open_source.mem_nhds hx)).continuousAt
  have hg : (fun y => A.potentialValue a.val y ij.2) =ᶠ[𝓝 x] 0 := by
    filter_upwards [hcont.tendsto.eventually h] with y hy
    change a.val (A.param y) = 0 at hy
    simp [potentialValue, hy]
  rw [potentialJet, hg.fderiv_eq]
  simp

set_option backward.isDefEq.respectTransparency false in
private theorem ComparisonCutoff.localized_flat_zero (a : poleGaugeTests I (p := p))
    {q : X} (hq : q ∉ closure {q | a.val q ≠ 0}) :
    B.χ q * A.comparisonFlatScalar a.val (B.coordinate q) = 0 ∧
      ∀ j, B.χ q * A.comparisonFlatChiral a.val (B.coordinate q) j = 0 := by
  by_cases hc : B.χ q = 0
  · simp [hc]
  have hs := subset_tsupport B.χ hc
  obtain ⟨x, hx, he⟩ := B.χ_support hs
  have hx' := A.source_mem x (B.large.trans_lt hx)
  have hinv : B.coordinate q = x :=
    (B.coordinate_germ q hs).eq_of_nhds.trans (he ▸ A.param.left_inv hx')
  have hzero : A.potentialJet a.val x = 0 :=
    funext fun ij => A.potentialJet_zero_off_test a hx' (he ▸ hq) ij
  simp only [hinv, comparisonFlatScalar, comparisonFlatChiral, hzero, Pi.zero_apply,
    Finset.sum_const_zero, neg_zero, mul_zero, true_and]
  intro j
  fin_cases j <;> simp [cartesianChiralOutput_flat, alternatingJet]

variable [I.Boundaryless]

set_option backward.isDefEq.respectTransparency false in
/-- Globally smooth compact test action of the cutoff comparison to the scaled
physical gauge operator. The cutoff blends both rows in the physical target. -/
def ComparisonCutoff.comparison (d : RiemannianHodgeContract I g ν p s)
    (a : poleGaugeTests I (p := p)) : poleGaugeTargetTests I d := by
  let u := poleGaugeDifferential I d e a
  let c : X → ℝ := fun q => (1 - B.χ q) * e.radius q
  let j₀ : X → ℝ := fun q => B.χ q * A.comparisonFlatScalar a.val (B.coordinate q)
  let jc (i : Fin 3) : X → ℝ := fun q => B.χ q * A.comparisonFlatChiral a.val (B.coordinate q) i
  have hc : ContMDiff I 𝓘(ℝ) ∞ c := (contMDiff_const.sub B.χ_smooth).mul e.smooth
  have hj₀ : ContMDiff I 𝓘(ℝ) ∞ j₀ :=
    B.localized_contMDiff _ fun x hx => A.comparisonFlatScalar_smooth a.val (B.large.trans_lt hx)
  have hjc (i : Fin 3) : ContMDiff I 𝓘(ℝ) ∞ (jc i) :=
    B.localized_contMDiff _ fun x hx => A.comparisonFlatChiral_smooth a.val (B.large.trans_lt hx) i
  let f : C^∞⟮I, X; 𝓘(ℝ), ℝ⟯ :=
    ⟨fun q => c q * u.val.1 q + j₀ q, (hc.mul u.val.1.contMDiff).add hj₀⟩
  let β : DifferentialForm I X 2 := ⟨fun q => c q • u.val.2 q +
      ∑ i, jc i q • B.comparisonFrame d i q,
    (hc.smul_section u.val.2.contMDiff_toFun).add_section
      (.sum_section fun i _ => (hjc i).smul_section (B.comparisonFrame d i).contMDiff_toFun)⟩
  have hu := (mem_poleGaugeTargetTests I d _).1 u.property
  refine ⟨(f, β), (mem_poleGaugeTargetTests I d _).2 ⟨?_, ?_⟩⟩
  · let K : Set X := closure {q : X | a.val q ≠ 0} ∪
      closure {q : X | (u.val.1 q, u.val.2 q) ≠ (0 : ℝ × PoleTwoForm)}
    have hK : IsCompact K := a.property.union hu.1
    change IsCompact (closure {q : X | (f q, (β q : PoleTwoForm)) ≠ (0 : ℝ × PoleTwoForm)})
    apply hK.of_isClosed_subset isClosed_closure
    apply closure_minimal _ (isClosed_closure.union isClosed_closure)
    intro q hq
    by_contra! h
    have hs : q ∉ closure {q | a.val q ≠ 0} := fun H => h (Or.inl H)
    have ht : (u.val.1 q, u.val.2 q) = (0 : ℝ × PoleTwoForm) := by
      by_contra! ht
      exact h (Or.inr (subset_closure ht))
    have hz₀ : u.val.1 q = 0 := congrArg Prod.fst ht
    have hzc : (u.val.2 q : PoleTwoForm) = 0 := congrArg Prod.snd ht
    obtain ⟨hj0, hjn⟩ := B.localized_flat_zero a hs
    have hf : f q = 0 := by change c q * u.val.1 q + j₀ q = 0; simp [hz₀, j₀, hj0]
    have hb : (β q : PoleTwoForm) = 0 := by
      change c q • (u.val.2 q : PoleTwoForm) + ∑ i, jc i q • (B.comparisonFrame d i q : PoleTwoForm) = 0
      simp [hzc, jc, hjn]
    exact hq (Prod.ext hf hb)
  · intro q
    let N := (d.scale q.val).negativeForms
    apply ((d.scale q.val).mem_negativeForms _).mp
    change c q • (u.val.2 q : PoleTwoForm) + ∑ i, jc i q • (B.comparisonFrame d i q : PoleTwoForm) ∈ N
    apply N.add_mem (N.smul_mem (c q) (((d.scale q.val).mem_negativeForms _).2 (hu.2 q)))
    exact N.sum_mem fun i _ => N.smul_mem (jc i q) (B.comparisonFrame_negative d i q)

set_option backward.isDefEq.respectTransparency false in
theorem ComparisonCutoff.comparison_apply (d : RiemannianHodgeContract I g ν p s)
    (a : poleGaugeTests I (p := p)) (q : X) :
    ((B.comparison d a).val.1 q, ((B.comparison d a).val.2 q : PoleTwoForm)) =
      let u := poleGaugeOperator I d e.logFactor e.smooth_logFactor a.val q
      (((1 - B.χ q) * e.radius q) * u.1 + B.χ q * A.comparisonFlatScalar a.val (B.coordinate q),
        ((1 - B.χ q) * e.radius q) • u.2 +
          (∑ i : Fin 3, (B.χ q * A.comparisonFlatChiral a.val (B.coordinate q) i) •
            (B.comparisonFrame d i q : PoleTwoForm) : PoleTwoForm)) := by
  let c := (1 - B.χ q) * e.radius q
  let f := B.χ q * A.comparisonFlatScalar a.val (B.coordinate q)
  let β : PoleTwoForm := ∑ i : Fin 3, (B.χ q * A.comparisonFlatChiral a.val (B.coordinate q) i) •
      (B.comparisonFrame d i q : PoleTwoForm)
  exact congrArg (fun u : ℝ × PoleTwoForm => (c * u.1 + f, c • u.2 + β))
    (poleGaugeDifferential_eq I d e a q)

private def comparisonJetLinear (x : PoleModel) (hx : x ∈ A.param.source) :
    poleGaugeTests I (p := p) →ₗ[ℝ] (Fin 4 × Fin 4 → ℝ) :=
  LinearMap.pi fun ij => {
    toFun := fun a => A.potentialJet a.val x ij
    map_add' := fun a b => by
      change ‖x‖ * fderiv ℝ ((fun y => A.potentialValue a.val y ij.2) +
        fun y => A.potentialValue b.val y ij.2) x _ = _
      rw [fderiv_add ((A.potentialValue_smooth a.val hx _).differentiableAt (by simp))
        ((A.potentialValue_smooth b.val hx _).differentiableAt (by simp)), _root_.add_apply, mul_add]
      rfl
    map_smul' := fun c a => by
      change ‖x‖ * fderiv ℝ (c • fun y => A.potentialValue a.val y ij.2) x _ = _
      rw [fderiv_const_smul ((A.potentialValue_smooth a.val hx _).differentiableAt (by simp))]
      change ‖x‖ * (c * _) = c * (‖x‖ * _)
      exact mul_left_comm .. }

private def comparisonAlternatingLinear : (Fin 4 × Fin 4 → ℝ) →ₗ[ℝ] (Fin 6 → ℝ) where
  toFun := alternatingJet
  map_add' w v := by
    funext i
    fin_cases i <;> simp [alternatingJet] <;> ring
  map_smul' t w := by
    funext i
    fin_cases i <;> simp [alternatingJet] <;> ring

private def ComparisonCutoff.comparisonFrozenLinear (d : RiemannianHodgeContract I g ν p s)
    (q : X) (x : PoleModel) (hx : x ∈ A.param.source) :
    poleGaugeTests I (p := p) →ₗ[ℝ] (ℝ × PoleTwoForm) :=
  let J := comparisonJetLinear x hx
  let S : (Fin 3 → ℝ) →ₗ[ℝ] PoleTwoForm :=
    ∑ i : Fin 3, (LinearMap.proj i).smulRight (B.comparisonFrame d i q : PoleTwoForm)
  let Ch := (cartesianChiralCoefficientMatrix flatCartesianGram).mulVecLin.comp
    (comparisonAlternatingLinear.comp J)
  (-∑ i : Fin 4, (LinearMap.proj (i,i)).comp J).prod (S.comp Ch)

omit [I.Boundaryless] in
set_option backward.isDefEq.respectTransparency false in
private theorem ComparisonCutoff.comparisonFrozenLinear_apply (d : RiemannianHodgeContract I g ν p s)
    (q : X) (x : PoleModel) (hx : x ∈ A.param.source) (a : poleGaugeTests I (p := p)) :
    B.comparisonFrozenLinear d q x hx a =
      (A.comparisonFlatScalar a.val x, ∑ i, A.comparisonFlatChiral a.val x i •
        (B.comparisonFrame d i q : PoleTwoForm)) := by
  simp only [ComparisonCutoff.comparisonFrozenLinear, LinearMap.prod_apply, Function.prod, LinearMap.neg_apply,
    LinearMap.sum_apply, LinearMap.comp_apply, LinearMap.proj_apply, Matrix.mulVecLin_apply,
    cartesianChiralCoefficientMatrix_mulVec, LinearMap.smulRight_apply, comparisonFlatScalar,
    comparisonFlatChiral]
  rfl

private def comparisonTargetEval (d : RiemannianHodgeContract I g ν p s) (q : X) :
    poleGaugeTargetTests I d →ₗ[ℝ] (ℝ × PoleTwoForm) where
  toFun u := (u.val.1 q, u.val.2 q)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

private def ComparisonCutoff.comparisonEvalLinear (d : RiemannianHodgeContract I g ν p s) (q : X) :
    poleGaugeTests I (p := p) →ₗ[ℝ] (ℝ × PoleTwoForm) := by
  classical
  let core := ((1-B.χ q) * e.radius q) • ((comparisonTargetEval d q).comp (poleGaugeDifferential I d e))
  exact if hχ : B.χ q = 0 then core else
    core + B.χ q • B.comparisonFrozenLinear d q (B.coordinate q)
      (A.source_mem _ (B.large.trans_lt (B.coord_exterior q (subset_tsupport B.χ hχ))))

set_option backward.isDefEq.respectTransparency false in
private theorem ComparisonCutoff.comparisonEvalLinear_apply (d : RiemannianHodgeContract I g ν p s)
    (q : X) (a : poleGaugeTests I (p := p)) :
    B.comparisonEvalLinear d q a = comparisonTargetEval d q (B.comparison d a) := by
  change B.comparisonEvalLinear d q a =
    ((B.comparison d a).val.1 q, ((B.comparison d a).val.2 q : PoleTwoForm))
  rw [B.comparison_apply]
  by_cases hc : B.χ q = 0
  · unfold ComparisonCutoff.comparisonEvalLinear
    rw [dite_eq_left hc]
    simp only [LinearMap.smul_apply, LinearMap.comp_apply, hc, sub_zero, one_mul, zero_mul, zero_smul, add_zero]
    change e.radius q • ((poleGaugeDifferential I d e a).val.1 q,
      ((poleGaugeDifferential I d e a).val.2 q : PoleTwoForm)) = _
    rw [poleGaugeDifferential_eq I d e a]
    apply Prod.ext
    · rfl
    · let u := poleGaugeOperator I d e.logFactor e.smooth_logFactor a.val q
      change e.radius q • u.2 = e.radius q • u.2 + (∑ _ : Fin 3, (0 : PoleTwoForm))
      rw [Finset.sum_const_zero, add_zero]
  · simp only [ComparisonCutoff.comparisonEvalLinear, dite_eq_right hc, LinearMap.add_apply,
      LinearMap.smul_apply, LinearMap.comp_apply, B.comparisonFrozenLinear_apply]
    change ((1-B.χ q)*e.radius q) • ((poleGaugeDifferential I d e a).val.1 q,
      ((poleGaugeDifferential I d e a).val.2 q : PoleTwoForm)) + _ = _
    rw [poleGaugeDifferential_eq I d e a]
    apply Prod.ext
    · rfl
    · change _ + B.χ q • (∑ i, A.comparisonFlatChiral a.val (B.coordinate q) i •
        (B.comparisonFrame d i q : PoleTwoForm)) = _
      rw [Finset.smul_sum]
      simp only [smul_smul]
      rfl

omit [I.Boundaryless] in
private theorem comparisonTarget_ext (d : RiemannianHodgeContract I g ν p s)
    {u v : poleGaugeTargetTests I d} (h : ∀ q, comparisonTargetEval d q u = comparisonTargetEval d q v) :
    u = v := by
  apply Subtype.ext
  apply Prod.ext
  · exact ContMDiffMap.ext fun q => congrArg Prod.fst (h q)
  · exact ContMDiffSection.ext fun q => congrArg Prod.snd (h q)

/-- The same comparison is a real linear map between the original spaces of
compact smooth source tests and physical negative target tests. -/
def ComparisonCutoff.comparisonLinear (d : RiemannianHodgeContract I g ν p s) :
    poleGaugeTests I (p := p) →ₗ[ℝ] poleGaugeTargetTests I d where
  toFun := B.comparison d
  map_add' a b := by
    apply comparisonTarget_ext d
    intro q
    rw [map_add, ← B.comparisonEvalLinear_apply, ← B.comparisonEvalLinear_apply,
      ← B.comparisonEvalLinear_apply, map_add]
  map_smul' t a := by
    apply comparisonTarget_ext d
    intro q
    rw [map_smul, ← B.comparisonEvalLinear_apply, ← B.comparisonEvalLinear_apply, map_smul]
    rfl

@[simp] theorem ComparisonCutoff.comparisonLinear_apply (d : RiemannianHodgeContract I g ν p s)
    (a : poleGaugeTests I (p := p)) : B.comparisonLinear d a = B.comparison d a := rfl

/-- On the entire compact core of the chosen exterior, the comparison agrees
pointwise with the physical gauge operator multiplied by the original radius. -/
theorem ComparisonCutoff.comparison_eq_scaledGauge_on_core (d : RiemannianHodgeContract I g ν p s)
    (a : poleGaugeTests I (p := p)) {q : X} (hq : q ∉ A.param '' {x | L < ‖x‖}) :
    ((B.comparison d a).val.1 q, (B.comparison d a).val.2 q) =
      e.radius q • poleGaugeOperator I d e.logFactor e.smooth_logFactor a.val q := by
  have hc : B.χ q = 0 := by
    by_contra hc
    exact hq (B.χ_support (subset_tsupport B.χ hc))
  rw [B.comparison_apply]
  simp only [hc, sub_zero, one_mul, zero_mul, zero_smul, add_zero]
  apply Prod.ext
  · rfl
  · let u := poleGaugeOperator I d e.logFactor e.smooth_logFactor a.val q
    change e.radius q • u.2 + (∑ _ : Fin 3, (0 : PoleTwoForm)) = e.radius q • u.2
    rw [Finset.sum_const_zero, add_zero]

omit [I.Boundaryless] in
private theorem ComparisonCutoff.coordinate_eq_on_support {x : PoleModel} (hx : A.R < ‖x‖)
    (hχ : B.χ (A.param x) ≠ 0) : B.coordinate (A.param x) = x :=
  (B.coordinate_germ (A.param x) (subset_tsupport B.χ hχ)).eq_of_nhds.trans
    (A.param.left_inv (A.source_mem x hx))

set_option backward.isDefEq.respectTransparency false in
/-- On the entire farther exterior the frozen rows give the global comparison,
with the chiral coefficients synthesized in the original projected frame. -/
theorem ComparisonCutoff.comparison_eq_frozen_on_tail (d : RiemannianHodgeContract I g ν p s)
    (a : poleGaugeTests I (p := p)) {x : PoleModel} (hx : B.far ≤ ‖x‖) :
    ((B.comparison d a).val.1 (A.param x), (B.comparison d a).val.2 (A.param x)) =
      (A.comparisonFlatScalar a.val x, ∑ i,
        A.comparisonFlatChiral a.val x i • (B.comparisonFrame d i (A.param x) : PoleTwoForm)) := by
  have hχ := B.χ_far x hx
  have hxA : A.R < ‖x‖ := B.large.trans_lt (B.far_large.trans_le hx)
  have hcoord := B.coordinate_eq_on_support hxA (by simp [hχ])
  rw [B.comparison_apply]
  simp [hχ, hcoord]

omit [I.Boundaryless] in
private theorem twoFormCoordinates_eq_inverted_for_comparison {x : PoleModel} (hx : A.R < ‖x‖)
    (h0 : x ≠ 0) (hC : poleInversion x ∈ C.chart.target) (v : PoleTwoForm) :
    A.twoFormCoordinates x v = flatCoordinateFormEquiv (C.invertedFormPullback x h0 hC v) := by
  have he : Subtype.val ∘ A.param =ᶠ[𝓝 x] C.chart.symm ∘ poleInversion :=
    (show ∀ᶠ y in 𝓝 x, A.R < ‖y‖ from (isOpen_lt continuous_const continuous_norm).mem_nhds hx).mono
      fun y hy => A.marked y hy
  have hd := he.mfderiv_eq (I := 𝓘₄) (I' := I)
  rw [mfderiv_comp x ((contMDiff_subtype_val (U := X) (I := I) (n := ∞)).mdifferentiableAt (by simp))
    (A.param.mdifferentiableAt (by simp) (A.source_mem x hx))] at hd
  have h : mfderiv 𝓘₄ I A.param x = mfderiv 𝓘₄ I (C.chart.symm ∘ poleInversion) x := by
    ext w
    have hw := DFunLike.congr_fun hd w
    change mfderiv I I (Subtype.val : X → M) (A.param x) _ = _ at hw
    rwa [mfderiv_subtype_val_apply] at hw
  rw [twoFormCoordinates, C.invertedFormPullback_apply, h]
  rfl

omit [I.Boundaryless] in
set_option backward.isDefEq.respectTransparency false in
private theorem ComparisonCutoff.comparisonFrame_coordinates
    (d : RiemannianHodgeContract I g ν p s) {x : PoleModel} (hx : A.R < ‖x‖)
    (hχ : B.χ (A.param x) ≠ 0) (h0 : x ≠ 0) (hC : poleInversion x ∈ C.chart.target)
    (hproject : ∀ u : PoleTwoForm,
      flatCoordinateFormEquiv (negativeHodgeProjection (d.invertedFormStar C x h0 hC) u) =
        cartesianEndNegativePart (invertedCartesianGram g C x) (flatCoordinateFormEquiv u))
    (j : Fin 3) :
    A.twoFormCoordinates x (B.comparisonFrame d j (A.param x)) =
      cartesianEndNegativePart (invertedCartesianGram g C x) (flatCoordinatePositiveBasis j) := by
  let P := C.invertedFormPullback x h0 hC
  let a := flatCoordinateFormEquiv.symm (flatCoordinatePositiveBasis j)
  let b := a.compContinuousLinearMap (mfderiv I 𝓘₄ B.coordinate (A.param x))
  have hderivative := (B.coordinate_germ (A.param x) (subset_tsupport B.χ hχ)).mfderiv_eq
    (I := I) (I' := 𝓘₄)
  have hderivative' : (mfderiv I 𝓘₄ B.coordinate (A.param x) :
      TangentSpace I (A.param x) →L[ℝ] PoleModel) = mfderiv I 𝓘₄ A.param.symm (A.param x) := by
    ext v
    exact DFunLike.congr_fun hderivative v
  have hinv := DifferentialGeometry.VectorField.inverse_mfderiv_partialDiffeomorph A.param
    (by simp) (A.source_mem x hx)
  have hleft := (DifferentialGeometry.VectorField.isInvertible_mfderiv_partialDiffeomorph A.param
    (by simp) (A.source_mem x hx)).inverse_comp_self
  have hflat : A.twoFormCoordinates x b = flatCoordinatePositiveBasis j := by
    rw [twoFormCoordinates]
    change flatCoordinateFormEquiv (ContinuousAlternatingMap.compContinuousLinearMap
      (a.compContinuousLinearMap (mfderiv I 𝓘₄ B.coordinate (A.param x)))
      (mfderiv 𝓘₄ I A.param x)) = _
    rw [hderivative', ← hinv, ContinuousAlternatingMap.compContinuousLinearMap_compContinuousLinearMap, hleft]
    calc
      _ = flatCoordinateFormEquiv a := congrArg flatCoordinateFormEquiv (by ext v; rfl)
      _ = _ := flatCoordinateFormEquiv.apply_symm_apply _
  have hp (u : PoleTwoForm) : A.twoFormCoordinates x u = flatCoordinateFormEquiv (P u) :=
    twoFormCoordinates_eq_inverted_for_comparison hx h0 hC u
  have hproj (u : PoleTwoForm) :
      P (negativeHodgeProjection (d.scale (A.param x).val).formStar.toContinuousLinearMap u) =
        negativeHodgeProjection (d.invertedFormStar C x h0 hC) (P u) := by
    rw [A.marked x hx, negativeHodgeProjection_apply, negativeHodgeProjection_apply, map_smul, map_sub]
    let t := d.scale (C.chart.symm (poleInversion x))
    change (2 : ℝ)⁻¹ • (P u - P (t.formStar u)) =
      (2 : ℝ)⁻¹ • (P u - P (t.formStar (P.symm (P u))))
    rw [P.symm_apply_apply]
  rw [B.comparisonFrame_apply d j, hp]
  change flatCoordinateFormEquiv (P (negativeHodgeProjection
    (d.scale (A.param x).val).formStar.toContinuousLinearMap b)) = _
  rw [hproj, hproject, ← hp, hflat]

private def twoFormCoordinatesLinear (x : PoleModel) : PoleTwoForm →ₗ[ℝ] (Fin 6 → ℝ) :=
  flatCoordinateFormEquiv.toLinearMap.comp
    (ContinuousAlternatingMap.compContinuousLinearMapCLM (mfderiv 𝓘₄ I A.param x)).toLinearMap

variable [T2Space (TangentBundle I M)]

set_option backward.isDefEq.respectTransparency false in
/-- On a uniform exterior, reading the actual comparison in the signed smooth
frame gives precisely the interpolated scalar and three chiral rows.
The conclusion holds for every chosen cut and every global potential test. -/
theorem eventually_cutoffComparison_rows
    (d : RiemannianHodgeContract I g ν p s)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v)
    (hpos : 0 < poleTopFrameValue ν F) :
    ∀ᶠ x in poleCoordinateInfinity, ∀ (L : ℝ) (B : A.ComparisonCutoff L)
      (a : poleGaugeTests I (p := p)),
      let q := A.param x
      let χ := B.χ q
      let Q := invertedCartesianGram g C x
      let w := A.potentialJet a.val x
      (B.comparison d a).val.1 q =
        (1-χ) * (-(∑ i, ∑ j, cartesianCometric Q i j * w (i,j)) +
          ∑ j, cylindricalGaugeDrift (invertedCartesianGram g C) j x * A.potentialValue a.val x j) +
          χ * A.comparisonFlatScalar a.val x ∧
      cartesianNegativeFrameRead Q (A.twoFormCoordinates x ((B.comparison d a).val.2 q)) =
        (1-χ) • cartesianChiralOutput Q (alternatingJet w) + χ • A.comparisonFlatChiral a.val x := by
  obtain ⟨_, _, hdet⟩ := markedChiralCoefficient_bounds g C F hn ho 0 0
  filter_upwards [Filter.Eventually.comap (eventually_gt_atTop A.R) (fun x : PoleModel => ‖x‖),
    A.scaledGaugeRows d F hn ho hpos, A.eventually_scaledChiralFrameOutput d F hn ho hpos,
    d.eventually_atInfinity_invertedProjection_eq_cartesian C e F hn hpos, hdet]
    with x hx hs hf hp hd
  obtain ⟨h0, hC, hp⟩ := hp
  intro L B a
  dsimp only
  let q := A.param x
  let χ := B.χ q
  let Q := invertedCartesianGram g C x
  let u := poleGaugeOperator I d e.logFactor e.smooth_logFactor a.val q
  let w := A.potentialJet a.val x
  let f := A.comparisonFlatChiral a.val x
  let b (i : Fin 3) : PoleTwoForm := B.comparisonFrame d i q
  let lin := twoFormCoordinatesLinear (A := A) x
  have hscalar := (hs a.val).1
  have hchiral := hf a.val
  have hpairs := B.comparison_apply d a q
  have hscalar' : (B.comparison d a).val.1 q =
      ((1-χ)*e.radius q)*u.1 + χ*A.comparisonFlatScalar a.val (B.coordinate q) := congrArg Prod.fst hpairs
  have hchiral' : ((B.comparison d a).val.2 q : PoleTwoForm) =
      ((1-χ)*e.radius q) • u.2 +
        ∑ i, (χ*A.comparisonFlatChiral a.val (B.coordinate q) i) • b i := congrArg Prod.snd hpairs
  have hcoord (F' : PoleModel → ℝ) :
      χ * F' (B.coordinate q) = χ * F' x := by
    by_cases hc : χ = 0
    · simp [hc]
    · rw [B.coordinate_eq_on_support hx hc]
  constructor
  · rw [hscalar', hcoord]
    rw [A.radius_eq x hx, mul_assoc, hscalar]
  · have hsum : lin (∑ i, (χ*A.comparisonFlatChiral a.val (B.coordinate q) i) • b i) =
        χ • cartesianNegativeFrameSynthesis Q f := by
      by_cases hc : χ = 0
      · simp [hc]
      have hcoordC (i : Fin 3) :
          χ * A.comparisonFlatChiral a.val (B.coordinate q) i = χ * f i :=
        hcoord (fun y => A.comparisonFlatChiral a.val y i)
      simp only [map_sum, map_smul, hcoordC]
      have hb (i : Fin 3) : lin (b i) =
          cartesianEndNegativePart Q (flatCoordinatePositiveBasis i) :=
        B.comparisonFrame_coordinates d hx hc h0 hC hp i
      simp_rw [hb]
      funext k
      simp only [cartesianNegativeFrameSynthesis, LinearMap.coe_mk, AddHom.coe_mk, Finset.sum_apply,
        Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i _
      ring
    change cartesianNegativeFrameRead Q (lin ((B.comparison d a).val.2 q)) = _
    rw [hchiral', map_add, map_smul, hsum, A.radius_eq x hx, map_add, map_smul, map_smul,
      cartesianNegativeFrameRead_synthesis Q hd.1, mul_smul]
    change (1-χ) • (‖x‖ • cartesianNegativeFrameRead Q (A.twoFormCoordinates x u.2)) + χ • f = _
    rw [← map_smul, hchiral]

end MarkedCartesianAtlas
end SmoothPoincare.MasterTwo
