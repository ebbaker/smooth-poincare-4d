import SmoothPoincare.QAF.ContactCobordismFlow
import DifferentialGeometry.Topology.Manifold.CompactCutoff
import DifferentialGeometry.Topology.Manifold.OpenEmbedding

/-! # One Liouville flow along the specified inner rim

Prepared for Edward B. Baker III with OpenAI Codex assistance, 2 December 2026.
QAF-F-E06 and M2F-02-E13, checkout `da84286b`. Actual serving model and effort
are unavailable. A compactly supported extension agrees with the given field
on an open neighborhood of the entire physical rim.
-/

noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Analysis.ODE Filter Function
open Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.QAF.OutwardContactCut

set_option backward.isDefEq.respectTransparency false

local notation "I₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "I₁" => 𝓘(ℝ, ℝ)
local notation "I₄" => 𝓘(ℝ, PoleModel)
local notation "IS" => ModelWithCorners.prod 𝓘(ℝ, ℝ) 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p} {D : Set M}
  {A : DifferentialForm I (twicePunctured p q) 1} (C : OutwardContactCut T D A)

private theorem rimMap_mem_innerCollar (n : RoundLink) : (C.givenBall.rimMap n).val ∈ C.collar :=
  C.rim_in (C.givenBall.range_rimMap_eq_frontier ▸ mem_range_self n)

/-- The given ordinary-cut rim parametrization as a map to the original Liouville collar. -/
def innerRimMap : RoundLink → C.collar :=
  C.givenBall.rimMapOn C.collar C.rimMap_mem_innerCollar

theorem innerRimMap_smooth : ContMDiff I₃ I ∞ C.innerRimMap :=
  C.givenBall.rimMapOn_smooth C.rimMap_mem_innerCollar

theorem innerRimMap_injective : Injective C.innerRimMap := by
  intro u v huv
  let Q := C.givenBall
  let f := Q.cut.singleSphereChart Q.radius_pos Q.closedBall_subset
  let e := Q.cut.chart.chart
  have h := congrArg (fun z : C.collar => z.val) huv
  change (e.symm (f u).val).val = (e.symm (f v).val).val at h
  have he : e.symm (f u).val = e.symm (f v).val := Subtype.ext h
  have hz := e.symm.injOn (f u).property.1 (f v).property.1 he
  change Q.radius • u.val = Q.radius • v.val at hz
  have hz' := congrArg (fun z : PoleModel => Q.radius⁻¹ • z) hz
  exact Subtype.ext (by simpa [smul_smul, Q.radius_pos.ne'] using hz')

theorem innerRimMap_mfderiv_injective (n : RoundLink) :
    Injective (mfderiv I₃ I C.innerRimMap n) := by
  let Q := C.givenBall
  let f := Q.cut.singleSphereChart Q.radius_pos Q.closedBall_subset
  let e := Q.cut.chart.chart
  have hR : mfderiv I₃ I C.innerRimMap n = mfderiv I₃ I Q.rimMap n :=
    (mfderiv_subtypeVal_comp (I := I₃) (J := I) C.innerRimMap n).symm.trans
      (mfderiv_subtypeVal_comp (I := I₃) (J := I) Q.rimMap n)
  have hf : mfderiv I₃ I₄ f n = mfderiv I₃ I₄ (shellSphereParameter Q.radius) n :=
    (mfderiv_subtypeVal_comp (I := I₃) (J := I₄) f n).symm
  rw [hR, ContactBallChart.rimMap, mfderiv_comp n
    (Q.cut.chartExteriorMap_smooth.mdifferentiableAt (by simp))
    ((Q.cut.singleSphereChart_smooth Q.radius_pos Q.closedBall_subset).mdifferentiableAt (by simp)),
    Q.cut.mfderiv_chartExteriorMap]
  change Injective ((mfderiv I₄ I e.symm (f n).val).comp (mfderiv I₃ I₄ f n))
  rw [hf, mfderiv_shellSphereParameter]
  have he : e.symm.toOpenPartialHomeomorph.MDifferentiable I₄ I :=
    ⟨e.symm.mdifferentiableOn (by simp), e.mdifferentiableOn (by simp)⟩
  apply (he.mfderiv_bijective (f n).property.1).injective.comp
  intro v w hvw
  exact injective_mvfderiv_subtypeVal_sphere (n := 3) n
    ((smul_right_injective _ Q.radius_pos.ne') hvw)

private theorem innerRim_level_zero (n : RoundLink) : C.level (C.innerRimMap n) = 0 :=
  (C.rim (C.innerRimMap n)).mp
    (C.givenBall.range_rimMap_eq_frontier ▸ mem_range_self n)

private def levelRate (x : C.collar) : ℝ :=
  mfderiv I I₁ C.level x (C.liouville x)

private theorem levelRate_continuous : Continuous C.levelRate := by
  have h := C.level.contMDiff.contMDiff_tangentMap (m := ∞) (by simp)
  exact ((contMDiff_snd_tangentBundle_modelSpace ℝ I₁).comp
    (h.comp C.liouville.contMDiff)).continuous

private theorem innerRim_levelRate_pos (n : RoundLink) : 0 < C.levelRate (C.innerRimMap n) :=
  C.outward (C.innerRimMap n) (C.givenBall.range_rimMap_eq_frontier ▸ mem_range_self n)

private theorem exists_innerAmbientFlow :
    ∃ ε > 0, ∃ F : ℝ × C.collar → C.collar,
      ContMDiff ((I₁).prod I) I ∞ F ∧
      (∀ x, F (0, x) = x) ∧
      (∀ s t x, F (t, F (s, x)) = F (s + t, x)) ∧
      (∀ t, Injective (fun x => F (t, x))) ∧
      ∀ n : RoundLink, ∀ t ∈ Icc (-(2 * ε)) (2 * ε),
        HasMFDerivAt I₁ I (fun s => F (s, C.innerRimMap n)) t
          ((ContinuousLinearMap.id ℝ ℝ).smulRight
            (C.liouville (F (t, C.innerRimMap n)))) ∧
        0 < deriv (fun s => C.level (F (s, C.innerRimMap n))) t := by
  let K : Set C.collar := range C.innerRimMap
  have hK : IsCompact K := isCompact_range C.innerRimMap_smooth.continuous
  let G : Set C.collar := {x | 0 < C.levelRate x}
  have hG : IsOpen G := isOpen_lt continuous_const C.levelRate_continuous
  have hKG : K ⊆ G := by
    rintro _ ⟨n, rfl⟩
    exact C.innerRim_levelRate_pos n
  obtain ⟨W, hW, hWc, _, hWnear, _⟩ :=
    DifferentialGeometry.Topology.exists_compactSupport_vectorField_eq_near
      C.liouville.contMDiff hK hG hKG
  obtain ⟨U, hU, hKU, hUW⟩ := eventually_nhdsSet_iff_exists.mp hWnear
  let V := U ∩ G
  have hV : IsOpen V := hU.inter hG
  have hKV : K ⊆ V := fun _ hx => ⟨hKU hx, hKG hx⟩
  let hc := exists_globalIntegralCurve_of_compactSupport W hW hWc
  let Ψ (x : C.collar) (t : ℝ) := curveAt W hc x t
  let F (a : ℝ × C.collar) := Ψ a.2 a.1
  have hF : ContMDiff ((I₁).prod I) I ∞ F := contMDiff_curveAt W hW hc
  have h0 : ∀ x, Ψ x 0 = x := curveAt_zero W hc
  have hF' : Continuous (fun x : C.collar × ℝ => Ψ x.1 x.2) :=
    hF.continuous.comp (continuous_snd.prodMk continuous_fst)
  obtain ⟨L, J, _, hJ, hKL, h0J, hprod⟩ := generalized_tube_lemma hK
    (isCompact_singleton (x := (0 : ℝ))) (hV.preimage hF') (by
      rintro ⟨x, t⟩ ⟨hx, ht⟩
      have ht' : t = 0 := ht
      change Ψ x t ∈ V
      rw [ht', h0]
      exact hKV hx)
  obtain ⟨δ, hδ, hδJ⟩ := Metric.mem_nhds_iff.mp (hJ.mem_nhds (h0J (mem_singleton 0)))
  let ε := δ / 3
  have hε : 0 < ε := by dsimp [ε]; positivity
  have hW₁ : ContMDiff I I.tangent 1 (T% W) := hW.of_le (by simp)
  refine ⟨ε, hε, F, hF, h0, fun s t x => (curveAt_add W hW₁ hc x s t).symm,
    curveAt_injective W hW₁ hc, fun n t ht => ?_⟩
  have hx : C.innerRimMap n ∈ K := mem_range_self n
  have htt : t ∈ ball 0 δ := by
    rw [mem_ball, Real.dist_eq, sub_zero, abs_lt]
    constructor <;> dsimp [ε] at ht <;> linarith [ht.1, ht.2]
  have hy : Ψ (C.innerRimMap n) t ∈ V :=
    hprod (show (C.innerRimMap n, t) ∈ L ×ˢ J from ⟨hKL hx, hδJ htt⟩)
  have hvel := curveAt_integralCurve W hc (C.innerRimMap n) t
  have hval : W (Ψ (C.innerRimMap n) t) = C.liouville (Ψ (C.innerRimMap n) t) := hUW _ hy.1
  have hd := hasDerivAt_df_comp_integralCurve C.level C.level.contMDiff W
    (curveAt_integralCurve W hc (C.innerRimMap n)) t
  refine ⟨?_, ?_⟩
  · rw [← hval]
    exact hvel
  · change 0 < deriv (C.level ∘ Ψ (C.innerRimMap n)) t
    rw [hd.deriv, hval]
    exact hy.2

private theorem innerFlow_isLocalDiffeomorph
    (F : ℝ × C.collar → C.collar) (hF : ContMDiff ((I₁).prod I) I ∞ F)
    (hzero : ∀ x, F (0, x) = x)
    (hadd : ∀ s t x, F (t, F (s, x)) = F (s + t, x))
    (hvel : ∀ n : RoundLink,
      HasMFDerivAt I₁ I (fun s => F (s, C.innerRimMap n)) 0
        ((ContinuousLinearMap.id ℝ ℝ).smulRight (C.liouville (F (0, C.innerRimMap n))))) :
    IsLocalDiffeomorph IS I ∞ (fun a : ℝ × RoundLink => F (a.1, C.innerRimMap a.2)) := by
  let Φ (a : ℝ × RoundLink) := F (a.1, C.innerRimMap a.2)
  have hΦ : ContMDiff IS I ∞ Φ :=
    hF.comp (contMDiff_fst.prodMk (C.innerRimMap_smooth.comp contMDiff_snd))
  rintro ⟨t, n⟩
  let D := mfderiv IS I Φ (0, n)
  let L := mfderiv I₃ I C.innerRimMap n
  let η : PoleModel →L[ℝ] ℝ := mfderiv I I₁ C.level (C.innerRimMap n)
  let Z := C.liouville (C.innerRimMap n)
  have hslice : (fun z => Φ (0, z)) = C.innerRimMap := funext fun z => hzero _
  have htime : mfderiv I₁ I (fun s => Φ (s, n)) 0 =
      (ContinuousLinearMap.id ℝ ℝ).smulRight Z := by
    have hh := (hvel n).mfderiv
    change mfderiv I₁ I (fun s => Φ (s, n)) 0 =
      (ContinuousLinearMap.id ℝ ℝ).smulRight (C.liouville (F (0, C.innerRimMap n))) at hh
    rw [show F (0, C.innerRimMap n) = C.innerRimMap n from hzero _] at hh
    exact hh
  have hη (w : TangentSpace I₃ n) : η (L w) = 0 := by
    change mfderiv I I₁ C.level (C.innerRimMap n) (mfderiv I₃ I C.innerRimMap n w) = 0
    rw [← mfderiv_comp_apply n (C.level.contMDiff.mdifferentiableAt (by simp))
      (C.innerRimMap_smooth.mdifferentiableAt (by simp)) w, show C.level ∘ C.innerRimMap = fun _ => 0 from
        funext C.innerRim_level_zero, mfderiv_const]
    rfl
  have hZ : 0 < (η Z : ℝ) := C.innerRim_levelRate_pos n
  have hD (v : ℝ × EuclideanSpace ℝ (Fin 3)) :
      D v = v.1 • Z + L v.2 := by
    change mfderiv IS I Φ (0, n) v = _
    rw [mfderiv_prod_eq_add_apply (hΦ.mdifferentiableAt (by simp)), htime, hslice]
    rfl
  have hDinj : Injective D := by
    intro v w hvw
    have hh := congrArg (fun u : PoleModel => (η u : ℝ)) ((hD v).symm.trans (hvw.trans (hD w)))
    have ht : v.1 = w.1 := by
      change η (v.1 • Z + L v.2) = η (w.1 • Z + L w.2) at hh
      rw [map_add, map_add, map_smul, map_smul, hη, hη, add_zero, add_zero] at hh
      exact (mul_right_cancel₀ hZ.ne' hh)
    have hvw' := (hD v).symm.trans (hvw.trans (hD w))
    rw [ht, add_right_inj] at hvw'
    exact Prod.ext ht (C.innerRimMap_mfderiv_injective n hvw')
  let E := ℝ × EuclideanSpace ℝ (Fin 3)
  have hdim : Module.finrank ℝ E = Module.finrank ℝ PoleModel := by
    simp [E, PoleModel, Module.finrank_prod]
  let D' : E →L[ℝ] PoleModel := D
  let L' := (D'.toLinearMap.linearEquivOfInjective hDinj hdim).toContinuousLinearEquiv
  have hloc₀ : IsLocalDiffeomorphAt IS I ∞ Φ (0, n) :=
    DifferentialGeometry.Topology.Manifold.isLocalDiffeomorphAt_of_hasMFDerivAt_equiv
      Φ hΦ (0, n) L' (hΦ.mdifferentiableAt (by simp)).hasMFDerivAt
  let τ : Diffeomorph IS IS (ℝ × RoundLink) (ℝ × RoundLink) ∞ :=
    { toFun := fun a => (a.1 - t, a.2)
      invFun := fun a => (a.1 + t, a.2)
      left_inv := by intro a; simp
      right_inv := by intro a; simp
      contMDiff_toFun := (contMDiff_fst.sub contMDiff_const).prodMk contMDiff_snd
      contMDiff_invFun := (contMDiff_fst.add contMDiff_const).prodMk contMDiff_snd }
  let Ft : Diffeomorph I I C.collar C.collar ∞ :=
    { toFun := fun x => F (t, x)
      invFun := fun x => F (-t, x)
      left_inv := by
        intro x
        change F (-t, F (t, x)) = x
        rw [hadd, add_neg_cancel, hzero]
      right_inv := by
        intro x
        change F (t, F (-t, x)) = x
        rw [hadd, neg_add_cancel, hzero]
      contMDiff_toFun := hF.comp (contMDiff_const.prodMk contMDiff_id)
      contMDiff_invFun := hF.comp (contMDiff_const.prodMk contMDiff_id) }
  have hτ : τ (t, n) = (0, n) := by
    change (t - t, n) = (0, n)
    rw [sub_self]
  have hcomp := (τ.isLocalDiffeomorph (t, n)).comp I C.collar (hτ.symm ▸ hloc₀)
  have htotal := hcomp.comp I C.collar (Ft.isLocalDiffeomorph _)
  convert htotal using 1
  funext a
  change F (a.1, C.innerRimMap a.2) = F (t, F (a.1 - t, C.innerRimMap a.2))
  rw [hadd, sub_add_cancel]

/-- A single smooth two-sided flow from the actual rim, restricted to a
uniform open strip. The strip map is a topological embedding and each
orbit solves the original Liouville equation on the entire strip. -/
theorem exists_innerLiouvilleEmbedding :
    ∃ ε > 0, ∃ Φ : ℝ × RoundLink → C.collar,
      ContMDiff ((I₁).prod I₃) I ∞ Φ ∧
      (∀ n, Φ (0, n) = C.innerRimMap n) ∧
      Topology.IsEmbedding (fun (tn : Ioo (-ε) ε × RoundLink) => Φ (tn.1.val, tn.2)) ∧
      IsLocalDiffeomorph IS I ∞ Φ ∧
      ∀ n : RoundLink, ∀ t ∈ Ioo (-ε) ε,
        HasMFDerivAt I₁ I (fun s => Φ (s, n)) t
          ((ContinuousLinearMap.id ℝ ℝ).smulRight (C.liouville (Φ (t, n)))) ∧
        ((Φ (t, n)).val ∈ D ↔ t ≤ 0) ∧
        ((Φ (t, n)).val ∈ frontier D ↔ t = 0) := by
  obtain ⟨ε, hε, F, hF, h0, hadd, hi, hvel⟩ := C.exists_innerAmbientFlow
  let Φ (a : ℝ × RoundLink) := F (a.1, C.innerRimMap a.2)
  have hΦ : ContMDiff ((I₁).prod I₃) I ∞ Φ :=
    hF.comp (contMDiff_fst.prodMk (C.innerRimMap_smooth.comp contMDiff_snd))
  let J := Icc (-ε) ε
  let Ic := Icc (-(2 * ε)) (2 * ε)
  have hJc : J ⊆ Ic := fun t ht => ⟨by linarith [ht.1], by linarith [ht.2]⟩
  have hzero : (0 : ℝ) ∈ Ic := ⟨by linarith, by linarith⟩
  have hmono (n : RoundLink) :
      StrictMonoOn (fun s => C.level (F (s, C.innerRimMap n))) Ic := by
    apply strictMonoOn_of_deriv_pos (convex_Icc _ _)
      ((C.level.contMDiff.continuous.comp (hF.continuous.comp (continuous_id.prodMk continuous_const))).continuousOn)
    exact fun t ht => (hvel n t (interior_subset ht)).2
  let Γ (tn : J × RoundLink) := Φ (tn.1.val, tn.2)
  have hΓinj : Injective Γ := by
    rintro ⟨s, n⟩ ⟨t, m⟩ hn
    have hdiff : s.val - t.val ∈ Ic := by
      have hs := s.property
      have ht := t.property
      exact ⟨by linarith [hs.1, ht.2], by linarith [hs.2, ht.1]⟩
    have hh : F (s.val - t.val, C.innerRimMap n) = C.innerRimMap m := by
      have he := congrArg (fun x => F (-t.val, x)) hn
      change F (-t.val, F (s.val, C.innerRimMap n)) =
        F (-t.val, F (t.val, C.innerRimMap m)) at he
      rw [hadd, hadd, add_neg_cancel, h0, ← sub_eq_add_neg] at he
      exact he
    have hzerot : C.level (F (s.val - t.val, C.innerRimMap n)) =
      C.level (F (0, C.innerRimMap n)) := by
      rw [hh, h0, C.innerRim_level_zero, C.innerRim_level_zero]
    have hst := sub_eq_zero.mp ((hmono n).injOn hdiff hzero hzerot)
    have hnm : n = m := by
      rw [hst, sub_self, h0] at hh
      exact C.innerRimMap_injective hh
    exact Prod.ext (Subtype.ext hst) hnm
  have hΓcont : Continuous Γ :=
    hΦ.continuous.comp ((continuous_subtype_val.comp continuous_fst).prodMk continuous_snd)
  let : CompactSpace J := isCompact_iff_compactSpace.mp isCompact_Icc
  have hΓ := (hΓcont.isClosedEmbedding hΓinj).isEmbedding
  let k (t : Ioo (-ε) ε) : J := ⟨t.val, ⟨t.property.1.le, t.property.2.le⟩⟩
  have hk : Topology.IsEmbedding k :=
    Topology.IsEmbedding.of_comp (continuous_subtype_val.subtype_mk _)
      continuous_subtype_val Topology.IsEmbedding.subtypeVal
  have hj := hk.prodMap (Topology.IsEmbedding.id (X := RoundLink))
  refine ⟨ε, hε, Φ, hΦ, fun n => h0 (C.innerRimMap n), hΓ.comp hj,
    C.innerFlow_isLocalDiffeomorph F hF h0 hadd (fun n => (hvel n 0 hzero).1), fun n t ht => ?_⟩
  have hthird := hJc ⟨ht.1.le, ht.2.le⟩
  have hle := (hmono n).le_iff_le hthird hzero
  have heq := (hmono n).eq_iff_eq hthird hzero
  rw [h0, C.innerRim_level_zero] at hle heq
  exact ⟨(hvel n t hthird).1, (C.inside (Φ (t, n))).trans hle,
    (C.rim (Φ (t, n))).trans heq⟩

/-- The actual open product strip in the original time and round-rim coordinates. -/
def innerLiouvilleStrip (ε : ℝ) : Opens (ℝ × RoundLink) :=
  ⟨Ioo (-ε) ε ×ˢ univ, isOpen_Ioo.prod isOpen_univ⟩

/-- The actual inner Liouville flow identifies one two-sided product collar
diffeomorphically with an open neighborhood of the whole given rim. -/
theorem exists_innerLiouvilleCollar :
    ∃ ε > 0, ∃ (Φ : ℝ × RoundLink → C.collar) (U : Opens C.collar)
      (e : Diffeomorph IS I (innerLiouvilleStrip ε) U ∞),
      ContMDiff IS I ∞ Φ ∧
      (∀ z : innerLiouvilleStrip ε, (e z).val = Φ z.val) ∧
      (∀ n, Φ (0, n) = C.innerRimMap n ∧ C.innerRimMap n ∈ U) ∧
      ∀ n : RoundLink, ∀ t ∈ Ioo (-ε) ε,
        HasMFDerivAt I₁ I (fun s => Φ (s, n)) t
          ((ContinuousLinearMap.id ℝ ℝ).smulRight (C.liouville (Φ (t, n)))) ∧
        ((Φ (t, n)).val ∈ D ↔ t ≤ 0) ∧
        ((Φ (t, n)).val ∈ frontier D ↔ t = 0) := by
  obtain ⟨ε, hε, Φ, hΦ, hzero, hemb, hloc, hvel⟩ := C.exists_innerLiouvilleEmbedding
  let J := innerLiouvilleStrip ε
  let f (z : J) := Φ z.val
  have hfs : ContMDiff IS I ∞ f := hΦ.comp contMDiff_subtype_val
  have hf : Injective f := by
    intro x y hxy
    let x' : Ioo (-ε) ε × RoundLink := (⟨x.val.1, x.property.1⟩, x.val.2)
    let y' : Ioo (-ε) ε × RoundLink := (⟨y.val.1, y.property.1⟩, y.val.2)
    have h' : x' = y' := hemb.injective hxy
    exact Subtype.ext (congrArg (fun z : Ioo (-ε) ε × RoundLink => (z.1.val, z.2)) h')
  have hD (x : J) : Injective (mfderiv IS I f x) := by
    rw [show mfderiv IS I f x = mfderiv IS I Φ x.val from mfderiv_restrict_open Φ J x]
    exact ((hloc x.val).mfderivToContinuousLinearEquiv (by simp)).injective
  have hdim : Module.finrank ℝ (ℝ × EuclideanSpace ℝ (Fin 3)) = Module.finrank ℝ PoleModel := by
    simp [PoleModel, Module.finrank_prod]
  obtain ⟨U, e, _, he, _⟩ :=
    DifferentialGeometry.Topology.Manifold.exists_diffeomorph_onto_range_of_injective_immersion
      f hfs hf hD hdim
  refine ⟨ε, hε, Φ, U, e, hΦ, he, fun n => ⟨hzero n, ?_⟩, hvel⟩
  let z : J := ⟨(0, n), ⟨⟨by linarith, hε⟩, mem_univ _⟩⟩
  have hz : (e z).val = C.innerRimMap n := (he z).trans (hzero n)
  rw [← hz]
  exact (e z).property

end SmoothPoincare.QAF.OutwardContactCut
