import SmoothPoincare.QAF.OrdinaryContactCut
import SmoothPoincare.MasterTwo.EnclosingLiouvilleFrame
import Mathlib.Geometry.Manifold.VectorField.Pullback

/-! # Liouville data at the two specified contact cuts

Prepared for Edward B. Baker III with OpenAI Codex assistance on 2 December 2026.
QAF-F-E06 and M2F-02-E13, checkout `da84286b`. Actual serving model and effort
are unavailable. The computation is on the given inner collar and the marked
neighborhood of the actual radius-`T.held / 2` outer sphere.
-/

noncomputable section

open Bundle ContinuousAlternatingMap DifferentialGeometry Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold RealInnerProductSpace

namespace SmoothPoincare.QAF

open SecondPuncture

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "𝓘₁" => 𝓘(ℝ, ℝ)
set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M}

namespace MarkedEnd

variable (T : MarkedEnd I p)

/-- The given compactifying chart restricted to the marked open. -/
def compactCoord (x : T.neighborhood) : PoleModel := T.poleChart.chart x.val

omit [I.Boundaryless] in
private theorem compactCoord_smooth : ContMDiff I 𝓘₄ ∞ T.compactCoord :=
  fun x => (T.poleChart.chart.contMDiffOn.contMDiffAt
    (T.poleChart.chart.open_source.mem_nhds x.property.2.1)).comp x
      contMDiff_subtype_val.contMDiffAt

private def compactCoordDerivative (x : T.neighborhood) :
    TangentSpace I x ≃L[ℝ] PoleModel :=
  let C := T.poleChart.chart
  let hC : C.toOpenPartialHomeomorph.MDifferentiable I 𝓘₄ :=
    ⟨C.mdifferentiableOn (by simp), C.symm.mdifferentiableOn (by simp)⟩
  hC.mfderiv x.property.2.1

omit [I.Boundaryless] in
private theorem compactCoordDerivative_eq (x : T.neighborhood) :
    (T.compactCoordDerivative x).toContinuousLinearMap = mfderiv I 𝓘₄ T.compactCoord x := by
  change mfderiv I 𝓘₄ T.poleChart.chart x.val =
    mfderiv I 𝓘₄ (fun y : T.neighborhood => T.poleChart.chart y.val) x
  exact (mfderiv_restrict_open T.poleChart.chart T.neighborhood x).symm

private def compactEuler (y : PoleModel) : TangentSpace 𝓘₄ y := (-(1 / 2 : ℝ)) • y

private theorem compactEuler_smooth : ContMDiff 𝓘₄ (𝓘₄).tangent ∞ (T% compactEuler) := by
  intro y
  rw [Bundle.contMDiffAt_totalSpace]
  refine ⟨contMDiffAt_id, ?_⟩
  simpa only [trivializationAt_model_space_apply, Function.comp_def, compactEuler, id_eq] using
    ((contDiff_id.const_smul (-(1 / 2 : ℝ))).contMDiff.contMDiffAt (x := y))

/-- The actual smooth vector field on the marked punctured neighborhood.
Its compactifying coordinate representative is `-y/2`. -/
def outerLiouville : ContMDiffSection I PoleModel ∞ (TangentSpace I : T.neighborhood → Type _) :=
  ⟨VectorField.mpullback I 𝓘₄ T.compactCoord compactEuler,
    compactEuler_smooth.mpullback_vectorField T.compactCoord_smooth
      (fun x => T.compactCoordDerivative_eq x ▸
        ContinuousLinearMap.isInvertible_equiv (f := T.compactCoordDerivative x)) (by simp)⟩

omit [I.Boundaryless] in
/-- The original compactifying chart sends the outer field to minus half its Euler field. -/
theorem mfderiv_compactCoord_outerLiouville (x : T.neighborhood) :
    mfderiv I 𝓘₄ T.compactCoord x (T.outerLiouville x) =
      (-(1 / 2 : ℝ)) • T.poleChart.chart x.val := by
  change mfderiv I 𝓘₄ T.compactCoord x
    ((mfderiv I 𝓘₄ T.compactCoord x).inverse (compactEuler (T.compactCoord x))) = _
  rw [← T.compactCoordDerivative_eq x, ContinuousLinearMap.inverse_equiv]
  exact (T.compactCoordDerivative x).apply_symm_apply _

omit [I.Boundaryless] in
/-- The inverted coordinate sends the same field to positive half the raw Euler field. -/
theorem mfderiv_invertedCoord_outerLiouville (x : T.neighborhood) :
    mfderiv I 𝓘₄ T.invertedCoord x (T.outerLiouville x) =
      (1 / 2 : ℝ) • T.invertedCoord x := by
  let y := T.compactCoord x
  have hy : y ≠ 0 := fun hz =>
    x.property.1 (T.poleChart.chart.injOn x.property.2.1 T.poleChart.pole_mem
      (hz.trans T.poleChart.pole_eq_zero.symm))
  have hI := hasFDerivAt_poleInversion hy
  change mfderiv I 𝓘₄ (poleInversion ∘ T.compactCoord) x (T.outerLiouville x) = _
  rw [mfderiv_comp x hI.differentiableAt.mdifferentiableAt
    (T.compactCoord_smooth.mdifferentiableAt (by simp))]
  change mfderiv 𝓘₄ 𝓘₄ poleInversion y
    (mfderiv I 𝓘₄ T.compactCoord x (T.outerLiouville x)) = _
  rw [T.mfderiv_compactCoord_outerLiouville, mfderiv_eq_fderiv, hI.fderiv]
  change ((‖y‖ ^ 2)⁻¹ • ((ℝ ∙ y)ᗮ.reflection : PoleModel →L[ℝ] PoleModel))
      ((-(1 / 2 : ℝ)) • y) = (1 / 2 : ℝ) • poleInversion y
  rw [_root_.smul_apply, map_smul]
  change (‖y‖ ^ 2)⁻¹ • (-(1 / 2 : ℝ)) • (ℝ ∙ y)ᗮ.reflection y = _
  rw [Submodule.reflection_orthogonalComplement_singleton_eq_neg, poleInversion_eq,
    smul_neg, ← neg_smul, neg_neg, smul_comm]

omit [I.Boundaryless] in
/-- The retained side of the marked pole ball is the nonpositive side. -/
def outerLevel : C^∞⟮I, T.neighborhood; ℝ⟯ :=
  ⟨fun x => (T.held / 2) ^ 2 - ‖T.compactCoord x‖ ^ 2,
    contMDiff_const.sub ((contDiff_norm_sq ℝ).contMDiff.comp T.compactCoord_smooth)⟩

omit [I.Boundaryless] in
theorem outerLevel_zero_iff (a : Fin 3 → ℝ) (x : T.neighborhood) :
    T.outerLevel x = 0 ↔ x.val ∈ (contactOuterGerm T a).sphere := by
  change (T.held / 2) ^ 2 - ‖T.compactCoord x‖ ^ 2 = 0 ↔
    x.val ∈ T.neighborhood ∧ ‖T.compactCoord x‖ = T.held / 2
  rw [and_iff_right x.property, sub_eq_zero, eq_comm,
    sq_eq_sq₀ (norm_nonneg _) (div_nonneg T.held_pos.le (by norm_num))]

omit [I.Boundaryless] in
theorem mfderiv_outerLevel_outerLiouville (x : T.neighborhood) :
    (show ℝ from mfderiv I 𝓘₁ T.outerLevel x (T.outerLiouville x)) =
      ‖T.poleChart.chart x.val‖ ^ 2 := by
  let y := T.compactCoord x
  have hd := (hasStrictFDerivAt_norm_sq y).hasFDerivAt.const_sub ((T.held / 2) ^ 2)
  change mfderiv I 𝓘₁ ((fun z : PoleModel => (T.held / 2) ^ 2 - ‖z‖ ^ 2) ∘
    T.compactCoord) x (T.outerLiouville x) = ‖y‖ ^ 2
  rw [mfderiv_comp x hd.differentiableAt.mdifferentiableAt
    (T.compactCoord_smooth.mdifferentiableAt (by simp))]
  change mfderiv 𝓘₄ 𝓘₁ (fun z : PoleModel => (T.held / 2) ^ 2 - ‖z‖ ^ 2) y
    (mfderiv I 𝓘₄ T.compactCoord x (T.outerLiouville x)) = _
  rw [T.mfderiv_compactCoord_outerLiouville, mfderiv_eq_fderiv, hd.fderiv]
  change (-(2 • innerSL ℝ y) : PoleModel →L[ℝ] ℝ) ((-(1 / 2 : ℝ)) • y) = ‖y‖ ^ 2
  simp [innerSL_apply_apply, real_inner_smul_right]

omit [I.Boundaryless] in
/-- Strictly out of the compact cobordism at the actual marked sphere. -/
theorem outerLiouville_outward (a : Fin 3 → ℝ) (x : T.neighborhood)
    (hx : x.val ∈ (contactOuterGerm T a).sphere) :
    0 < (show ℝ from mfderiv I 𝓘₁ T.outerLevel x (T.outerLiouville x)) := by
  rw [T.mfderiv_outerLevel_outerLiouville, hx.2]
  exact pow_pos (by linarith [T.held_pos]) 2

/-- Contraction with the radial curvature recovers the original radial primitive. -/
theorem outerLiouville_contracts_radial (a : Fin 3 → ℝ) (x : T.neighborhood)
    (w : TangentSpace I x) :
    radial T a x ![w] = (radial T a).exteriorDerivative x ![T.outerLiouville x, w] := by
  rw [radial_curvature, radial, DifferentialForm.pullback_apply]
  let D := mfderiv I 𝓘₄ T.invertedCoord x
  let β := reflectedEndForm a
  change (constantEulerPrimitive β) (T.invertedCoord x) (D ∘ ![w]) =
    β (D ∘ ![T.outerLiouville x, w])
  have h₁ : D ∘ (![w] : Fin 1 → TangentSpace I x) = ![D w] := by
    funext i
    fin_cases i
    rfl
  have h₂ : D ∘ (![T.outerLiouville x, w] : Fin 2 → TangentSpace I x) =
      ![(1 / 2 : ℝ) • T.invertedCoord x, D w] := by
    funext i
    fin_cases i
    · exact T.mfderiv_invertedCoord_outerLiouville x
    · rfl
  rw [h₁, h₂, constantEulerPrimitive, compactHodgeEuclideanForm_apply]
  change ((1 / 2 : ℝ) • β.curryLeft (T.invertedCoord x)) ![D w] = _
  rw [← β.curryLeft.map_smul, curryLeft_apply_apply]

/-- The outer primitive and field satisfy the Liouville equations for the
restriction of the given curvature, using the E13 marked-end equality. -/
theorem outerLiouville_equations (a : Fin 3 → ℝ)
    (A : DifferentialForm I (twicePunctured p q) 1)
    (hNV : T.neighborhood ≤ twicePunctured p q)
    (hcurv : restrictSmoothFormOfLE hNV A.exteriorDerivative = (radial T a).exteriorDerivative) :
    (contactOuterGerm T a).alpha.exteriorDerivative =
      restrictSmoothFormOfLE hNV A.exteriorDerivative ∧
    ∀ (x : T.neighborhood) (w : TangentSpace I x), (contactOuterGerm T a).alpha x ![w] =
      (restrictSmoothFormOfLE hNV A.exteriorDerivative) x ![T.outerLiouville x, w] :=
  ⟨hcurv.symm, fun x w => hcurv.symm ▸ T.outerLiouville_contracts_radial a x w⟩


omit [I.Boundaryless] in
/-- On the given marked open the defining function has the correct side for
the precise compact region in the Floer readback. -/
theorem outerLevel_nonpositive_iff_mem_region {D : Set M} (hD : IsClosed D)
    (hclear : T.neighborhood ≤ exterior p D hD) (x : T.neighborhood) :
    T.outerLevel x ≤ 0 ↔ x.val ∈ contactCobordismRegion T D := by
  let e := T.poleChart.chart.toOpenPartialHomeomorph
  have hball : ball (0 : PoleModel) (T.held / 2) ⊆ e.target :=
    (ball_subset_closedBall.trans (closedBall_subset_closedBall
      (show T.held / 2 ≤ T.outer by linarith [T.held_pos, T.margin]))).trans T.ball_in_chart
  have hDout : x.val ∉ interior D := fun hx => (hclear x.property).2 (interior_subset hx)
  change (T.held / 2) ^ 2 - ‖T.compactCoord x‖ ^ 2 ≤ 0 ↔
    x.val ∉ interior D ∪ e.symm '' ball 0 (T.held / 2)
  rw [mem_union, not_or, and_iff_right hDout, e.symm_image_eq_source_inter_preimage hball]
  rw [show x.val ∈ e.source ∩ e ⁻¹' ball 0 (T.held / 2) ↔
    ‖T.compactCoord x‖ < T.held / 2 from
      ⟨fun h => mem_ball_zero_iff.mp h.2, fun h => ⟨x.property.2.1, mem_ball_zero_iff.mpr h⟩⟩,
    not_lt, sub_nonpos, sq_le_sq₀ (div_nonneg T.held_pos.le (by norm_num)) (norm_nonneg _)]

end MarkedEnd

private theorem sum_perm_fin_succ {n : ℕ} (f : Equiv.Perm (Fin (n + 1)) → ℝ) :
    (∑ σ, f σ) = ∑ i, ∑ σ : Equiv.Perm (Fin n), f (Equiv.Perm.decomposeFin.symm (i, σ)) := by
  have h := Fintype.sum_equiv (Equiv.Perm.decomposeFin : Equiv.Perm (Fin (n + 1)) ≃
    Fin (n + 1) × Equiv.Perm (Fin n)) f (fun a => f (Equiv.Perm.decomposeFin.symm a))
    (fun σ => (congrArg f (Equiv.Perm.decomposeFin.symm_apply_apply σ)).symm)
  rwa [Fintype.sum_prod_type] at h

private theorem twoForm_skew (F : PoleTwoForm) (u v : PoleModel) : F ![v, u] = -F ![u, v] := by
  simpa using F.toAlternatingMap.map_swap (v := ![u, v]) (i := (0 : Fin 2)) (j := 1) (by decide)

private theorem wedge_one_two_apply (α : PoleModel [⋀^Fin 1]→L[ℝ] ℝ)
    (F : PoleTwoForm) (u v w : PoleModel) :
    wedgeProduct α F (ContinuousLinearMap.mul ℝ ℝ) ![u, v, w] =
      α ![u] * F ![v, w] - α ![v] * F ![u, w] + α ![w] * F ![u, v] := by
  let z : Fin 3 → PoleModel := ![u, v, w]
  have h := factorial_nsmul_wedge_product_eq_alternatization α F
    (ContinuousLinearMap.mul ℝ ℝ) z
  rw [MultilinearMap.alternatization_apply] at h
  simp only [MultilinearMap.domDomCongr_apply] at h
  have hterm (σ : Equiv.Perm (Fin 3)) :
      (tensorProductMap α F (ContinuousLinearMap.mul ℝ ℝ)).toMultilinearMap
        (fun i => z (σ i)) =
      α ![z (σ 0)] * F ![z (σ (Fin.succ 0)), z (σ (Fin.succ (Fin.succ 0)))] := by
    change tensorProductMap α F (ContinuousLinearMap.mul ℝ ℝ) (fun i => z (σ i)) = _
    have hl : ((fun i => z (σ i)) ∘ Fin.castAdd 2 : Fin 1 → PoleModel) =
        ![z (σ 0)] := by
      funext i
      fin_cases i
      rfl
    have hr : ((fun i => z (σ i)) ∘ Fin.natAdd 1 : Fin 2 → PoleModel) =
        ![z (σ (Fin.succ 0)), z (σ (Fin.succ (Fin.succ 0)))] := by
      funext i
      fin_cases i <;> rfl
    rw [tensorProductMap_apply, hl, hr]
    rfl
  simp_rw [hterm] at h
  rw [sum_perm_fin_succ (n := 2)] at h
  simp_rw [sum_perm_fin_succ (n := 1)] at h
  have hbase (σ : Equiv.Perm (Fin 1)) : σ = 1 := Subsingleton.elim _ _
  simp only [hbase, Finset.sum_const, Finset.card_univ, Fintype.card_perm,
    Fintype.card_fin, Nat.factorial_one, one_nsmul] at h
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, add_zero,
    Equiv.Perm.decomposeFin.symm_sign, Equiv.Perm.decomposeFin_symm_apply_zero,
    Equiv.Perm.decomposeFin_symm_apply_succ] at h
  norm_num [Equiv.swap_apply_def, z] at h
  simp only [twoForm_skew F u v, twoForm_skew F u w, twoForm_skew F v w] at h
  change 2 * _ = _ at h
  ring_nf at h ⊢
  linarith only [h]

omit [T2Space M] in
/-- In any frame with the Liouville vector first and positive four-volume,
the contact three-form evaluates to half the curvature square. -/
theorem contactVolume_of_liouville_frame {U : Opens M}
    (ν : DifferentialForm I M 4) (α : DifferentialForm I U 1) (x : U)
    (Z : TangentSpace I x) (v : Fin 3 → TangentSpace I x)
    (hpos : 0 < ν x.val (Fin.cons Z v))
    (hZ : ∀ w : TangentSpace I x, α x ![w] = α.exteriorDerivative x ![Z, w]) :
    2 * (α.wedge α.exteriorDerivative) x v =
      (α.exteriorDerivative.wedge α.exteriorDerivative) x (Fin.cons Z v) := by
  let z : Fin 4 → PoleModel := Fin.cons Z v
  have hli : LinearIndependent ℝ z := by
    by_contra hn
    exact hpos.ne' ((ν x.val).toAlternatingMap.map_linearDependent _ hn)
  let b := Module.Basis.mk hli (hli.span_eq_top_of_card_eq_finrank' (by simp [PoleModel])).ge
  have hb (i : Fin 4) : b i = z i := Module.Basis.mk_apply hli _ i
  let a : PoleModel [⋀^Fin 1]→L[ℝ] ℝ := α x
  let F : PoleTwoForm := α.exteriorDerivative x
  let t : Fin 3 → PoleModel := v
  have hcontract (w : PoleModel) : a ![w] = F ![Z, w] := hZ w
  change 2 * wedgeProduct a F (ContinuousLinearMap.mul ℝ ℝ) t =
    wedgeProduct F F (ContinuousLinearMap.mul ℝ ℝ) z
  rw [show z = (b : Fin 4 → PoleModel) from funext (fun i => (hb i).symm),
    enclosingFrame_wedge_square, enclosingFramePfaffian]
  have hv : t = ![t 0, t 1, t 2] := by
    funext i
    fin_cases i <;> rfl
  conv_lhs => rw [hv]
  simp only [wedge_one_two_apply, hcontract, hb]
  rfl

namespace OutwardContactCut

variable {T : MarkedEnd I p} {D : Set M} {A : DifferentialForm I (twicePunctured p q) 1}
  (C : OutwardContactCut T D A)

/-- The defining function with the cobordism on the nonpositive side
of the inner rim. -/
def innerLevel : C^∞⟮I, C.collar; ℝ⟯ :=
  ⟨-C.level, C.level.contMDiff.neg⟩

theorem innerLevel_zero_iff (x : C.collar) : C.innerLevel x = 0 ↔ x.val ∈ C.innerGerm.sphere := by
  change -C.level x = 0 ↔ x.val ∈ frontier D
  rw [neg_eq_zero, C.rim]

/-- The inner sign is a strict inward derivative of the defining function. -/
theorem innerLiouville_inward (x : C.collar) (hx : x.val ∈ C.innerGerm.sphere) :
    (show ℝ from mfderiv I 𝓘₁ C.innerLevel x (C.liouville x)) < 0 := by
  change (show ℝ from mfderiv I 𝓘₁ (-(C.level : C.collar → ℝ)) x (C.liouville x)) < 0
  rw [mfderiv_neg]
  exact C.concave_sign x hx

/-- Near the inner rim, away from the deleted pole ball, the defining
function detects membership in the precise compact Floer region. -/
theorem innerLevel_nonpositive_iff_mem_region (x : C.collar)
    (hx : x.val ∉ T.poleChart.chart.symm '' ball 0 (T.held / 2)) :
    C.innerLevel x ≤ 0 ↔ x.val ∈ contactCobordismRegion T D := by
  have hi : x.val ∈ interior D ↔ C.level x < 0 := by
    constructor
    · intro h
      refine lt_of_le_of_ne ((C.inside x).mp (interior_subset h)) ?_
      exact fun he => ((C.rim x).mpr he).2 h
    · intro h
      exact (mem_interior_iff_notMem_frontier ((C.inside x).mpr h.le)).mpr
        (fun hf => h.ne ((C.rim x).mp hf))
  change -C.level x ≤ 0 ↔ x.val ∉ interior D ∪ _
  rw [mem_union, not_or, and_iff_left hx, hi, not_lt, neg_nonpos]

/-- The given inner primitive and vector satisfy the actual exterior
Liouville equations, with strict negative derivative against the outward
covector of the cobordism at the inner rim. -/
theorem innerLiouville_equations :
    C.innerGerm.alpha.exteriorDerivative =
      restrictSmoothFormOfLE C.collar_in A.exteriorDerivative ∧
    (∀ (x : C.collar) (w : TangentSpace I x), C.innerGerm.alpha x ![w] =
      (restrictSmoothFormOfLE C.collar_in A.exteriorDerivative) x ![C.liouville x, w]) ∧
    ∀ x : C.collar, x.val ∈ C.innerGerm.sphere →
      (show ℝ from mfderiv I 𝓘₁ C.innerLevel x (C.liouville x)) < 0 :=
  ⟨C.curvature, C.contraction, C.innerLiouville_inward⟩

/-- The inner contact three-form is positive in each frame positive
after prepending the given field. At the rim that field is outward from
the ball and inward to the physical cobordism. -/
theorem innerContactVolume_pos (hA : PositivePrimitive T A) (x : C.collar)
    (v : Fin 3 → TangentSpace I x)
    (hv : 0 < T.volume x.val (Fin.cons (C.liouville x) v)) :
    0 < (C.alpha.wedge C.alpha.exteriorDerivative) x v := by
  have hZ w := C.contraction x w
  simp_rw [← C.curvature] at hZ
  have he := contactVolume_of_liouville_frame T.volume C.alpha x (C.liouville x) v hv hZ
  have hF : 0 < (C.alpha.exteriorDerivative.wedge C.alpha.exteriorDerivative) x
      (Fin.cons (C.liouville x) v) := by
    change 0 < wedgeProduct (C.alpha.exteriorDerivative x) (C.alpha.exteriorDerivative x)
      (ContinuousLinearMap.mul ℝ ℝ) (Fin.cons (C.liouville x) v)
    simp only [C.curvature, restrictSmoothFormOfLE_apply]
    exact hA (Opens.inclusion C.collar_in x) (Fin.cons (C.liouville x) v) hv
  linarith only [he, hF]

end OutwardContactCut

namespace MarkedEnd

/-- The outer primitive is positive in each frame positive after prepending
the outer Liouville field. At the marked sphere the field points out of
the physical cobordism. -/
theorem outerContactVolume_pos (T : MarkedEnd I p) (a : Fin 3 → ℝ)
    (A : DifferentialForm I (twicePunctured p q) 1) (hA : PositivePrimitive T A)
    (hNV : T.neighborhood ≤ twicePunctured p q)
    (hcurv : restrictSmoothFormOfLE hNV A.exteriorDerivative = (radial T a).exteriorDerivative)
    (x : T.neighborhood) (v : Fin 3 → TangentSpace I x)
    (hv : 0 < T.volume x.val (Fin.cons (T.outerLiouville x) v)) :
    0 < ((radial T a).wedge (radial T a).exteriorDerivative) x v := by
  have he := contactVolume_of_liouville_frame T.volume (radial T a) x
    (T.outerLiouville x) v hv (T.outerLiouville_contracts_radial a x)
  have hF : 0 < ((radial T a).exteriorDerivative.wedge (radial T a).exteriorDerivative) x
      (Fin.cons (T.outerLiouville x) v) := by
    change 0 < wedgeProduct ((radial T a).exteriorDerivative x) ((radial T a).exteriorDerivative x)
      (ContinuousLinearMap.mul ℝ ℝ) (Fin.cons (T.outerLiouville x) v)
    simp only [← hcurv, restrictSmoothFormOfLE_apply]
    exact hA (Opens.inclusion hNV x) (Fin.cons (T.outerLiouville x) v) hv
  linarith only [he, hF]

end MarkedEnd

end SmoothPoincare.QAF
