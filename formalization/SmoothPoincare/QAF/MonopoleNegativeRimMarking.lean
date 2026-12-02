import SmoothPoincare.QAF.ContactCobordismLiouville
import SmoothPoincare.QAF.ContactCobordismRegion
import SmoothPoincare.QAF.RoundComass
import DifferentialGeometry.Topology.Manifold.Homeomorph.Transport

/-! # The round marking of the actual negative outer end

Prepared for Edward B. Baker III with OpenAI Codex assistance, 2 December 2026
(America/New_York). M2F-02-E13-RH, checkout `d0e3292c`; Lean `v4.35.0-rc3`,
mathlib `c55e6e78`, DifferentialGeometry `788efe97`. Actual serving model and
effort are unavailable.

The marked compactifying ball has the positive ambient orientation. With the
outward-normal-first convention the spherical carrier oriented out of that ball
is `−H`, since the retained side of the cobordism has larger radius and gives
`H` the inward radial normal. Echeverria, §1 and Theorem 1, assigns the outer
contact invariant to that negative end of the turned cobordism
(https://arxiv.org/pdf/1808.06564v2#page=2).
-/

noncomputable section

open DifferentialGeometry Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold RealInnerProductSpace

namespace SmoothPoincare.QAF

local notation "𝓘₁" => 𝓘(ℝ, ℝ)
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩
set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p : M}

namespace MarkedEnd

variable (T : MarkedEnd I p) (a : Fin 3 → ℝ)

local notation "r" => (T.held / 2)

omit [T2Space M] [I.Boundaryless] in
private theorem outerRadius_pos : 0 < r := half_pos T.held_pos

omit [T2Space M] [I.Boundaryless] in
private theorem outerSphere_subset_target :
    sphere (0 : PoleModel) r ⊆ T.poleChart.chart.target :=
  (sphere_subset_closedBall.trans (closedBall_subset_closedBall
    (by linarith [T.held_pos, T.margin]))).trans T.ball_in_chart

omit [I.Boundaryless] in
/-- Positive dilation followed by the original inverse compactifying chart. -/
def outerSphereHomeomorph : RoundLink ≃ₜ (contactOuterGerm T a).sphere :=
  (roundSphereParam T.outerRadius_pos).trans
    (T.poleChart.chart.toOpenPartialHomeomorph.symm.homeomorphOfImageSubsetSource
      T.outerSphere_subset_target (contactOuterGerm_sphere_eq_image T a).symm)

omit [I.Boundaryless] in
@[simp] theorem outerSphereHomeomorph_val (n : RoundLink) :
    (T.outerSphereHomeomorph a n).val = T.poleChart.chart.symm (r • n.val) := rfl

omit [I.Boundaryless] in
@[simp] theorem outerSphereHomeomorph_symm_val (x : (contactOuterGerm T a).sphere) :
    ((T.outerSphereHomeomorph a).symm x).val = r⁻¹ • T.poleChart.chart x.val := rfl

omit [I.Boundaryless] in
/-- Pointwise fields on the actual rim are represented in round coordinates by
precomposition, with the inverse represented by the inverse marking. -/
def outerSphereFieldsEquiv (E : Type*) :
    ((contactOuterGerm T a).sphere → E) ≃ (RoundLink → E) :=
  (T.outerSphereHomeomorph a).symm.toEquiv.arrowCongr (Equiv.refl E)

omit [I.Boundaryless] in
@[simp] theorem outerSphereFieldsEquiv_apply {E : Type*}
    (f : (contactOuterGerm T a).sphere → E) (n : RoundLink) :
    T.outerSphereFieldsEquiv a E f n = f (T.outerSphereHomeomorph a n) := rfl

omit [I.Boundaryless] in
/-- The smooth atlas obtained by restricting the normalized compactifying chart
to the actual rim and taking the unit sphere charts. -/
@[instance_reducible] def outerSphereChartedSpace : ChartedSpace (EuclideanSpace ℝ (Fin 3))
    (contactOuterGerm T a).sphere :=
  DifferentialGeometry.Manifold.Homeomorph.pullbackChartedSpace (T.outerSphereHomeomorph a).symm

omit [I.Boundaryless] in
theorem outerSphereIsManifold : letI := T.outerSphereChartedSpace a
    IsManifold 𝓘₃ ∞ (contactOuterGerm T a).sphere :=
  DifferentialGeometry.Manifold.Homeomorph.instIsManifoldPullback (T.outerSphereHomeomorph a).symm

omit [I.Boundaryless] in
/-- The marking is smooth in both directions for the restricted atlas. -/
def outerSphereDiffeomorph : letI := T.outerSphereChartedSpace a
    Diffeomorph 𝓘₃ 𝓘₃ RoundLink (contactOuterGerm T a).sphere ∞ := by
  letI := T.outerSphereChartedSpace a
  let e := T.outerSphereHomeomorph a
  exact ⟨e.toEquiv,
    DifferentialGeometry.Manifold.Homeomorph.contMDiff_symm_pullback e.symm,
    DifferentialGeometry.Manifold.Homeomorph.contMDiff_pullback e.symm⟩

omit [I.Boundaryless] in
/-- The same point on the actual outer collar, with its original smooth structure. -/
def outerSphereParam (n : RoundLink) : T.neighborhood :=
  let x := T.outerSphereHomeomorph a n
  ⟨x.val, (contactOuterGerm T a).sphere_in x.property⟩

omit [I.Boundaryless] in
@[simp] theorem outerSphereParam_val (n : RoundLink) :
    (T.outerSphereParam a n).val = T.poleChart.chart.symm (r • n.val) := rfl

omit [I.Boundaryless] in
@[simp] theorem compactCoord_outerSphereParam (n : RoundLink) :
    T.compactCoord (T.outerSphereParam a n) = r • n.val :=
  T.poleChart.chart.right_inv
    (T.outerSphere_subset_target ((roundSphereParam T.outerRadius_pos) n).property)

omit [I.Boundaryless] in
theorem outerSphereParam_smooth : ContMDiff 𝓘₃ I ∞ (T.outerSphereParam a) := by
  apply (ContMDiff.subtypeVal_comp_iff T.neighborhood (T.outerSphereParam a)).mp
  intro n
  change ContMDiffAt 𝓘₃ I ∞ (T.poleChart.chart.symm ∘ shellSphereParameter r) n
  have hn := T.outerSphere_subset_target ((roundSphereParam T.outerRadius_pos) n).property
  exact (T.poleChart.chart.symm.contMDiffOn.contMDiffAt
    (T.poleChart.chart.open_target.mem_nhds hn)).comp n (shellSphereParameter_smooth r n)

omit [I.Boundaryless] in
/-- The actual rim inclusion is smooth for the restricted atlas. -/
theorem outerSphereInclusion_smooth : letI := T.outerSphereChartedSpace a
    ContMDiff 𝓘₃ I ∞ (Subtype.val : (contactOuterGerm T a).sphere → M) := by
  let := T.outerSphereChartedSpace a
  have h := (contMDiff_subtype_val (I := I) (U := T.neighborhood)).comp
    ((T.outerSphereParam_smooth a).comp (T.outerSphereDiffeomorph a).symm.contMDiff)
  have he (x : (contactOuterGerm T a).sphere) :
      (T.outerSphereParam a ((T.outerSphereDiffeomorph a).symm x)).val = x.val :=
    congrArg Subtype.val ((T.outerSphereHomeomorph a).apply_symm_apply x)
  exact h.congr fun x => (he x).symm

/-- Pullback of a smooth collar form to the normalized round sphere. This applies
in particular to the actual primitive `(contactOuterGerm T a).alpha`. -/
def outerSpherePullback {k : ℕ} (β : DifferentialForm I T.neighborhood k) :
    DifferentialForm 𝓘₃ RoundLink k :=
  β.pullback (T.outerSphereParam a) (T.outerSphereParam_smooth a)

@[simp] theorem outerSpherePullback_exteriorDerivative {k : ℕ}
    (β : DifferentialForm I T.neighborhood k) :
    (T.outerSpherePullback a β).exteriorDerivative =
      T.outerSpherePullback a β.exteriorDerivative :=
  (DifferentialForm.exteriorDerivative_pullback _ _ _).symm

omit [I.Boundaryless] in
/-- The angular differential in the original compactifying chart is radius times
that of the unit sphere inclusion. -/
theorem mfderiv_compactCoord_outerSphereParam (n : RoundLink) :
    mfderiv 𝓘₃ 𝓘₄ (T.compactCoord ∘ T.outerSphereParam a) n =
      r • mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) n := by
  have he : T.compactCoord ∘ T.outerSphereParam a = shellSphereParameter r :=
    funext (T.compactCoord_outerSphereParam a)
  rw [he, mfderiv_shellSphereParameter]

omit [I.Boundaryless] in
/-- The coordinate Euclidean metric on the marked rim pulls back to the unit
round metric multiplied by the square of the compactifying radius. -/
theorem inner_mfderiv_compactCoord_outerSphereParam (n : RoundLink)
    (u v : TangentSpace 𝓘₃ n) :
    let D : TangentSpace 𝓘₃ n →L[ℝ] PoleModel :=
      mfderiv 𝓘₃ 𝓘₄ (T.compactCoord ∘ T.outerSphereParam a) n
    let J : TangentSpace 𝓘₃ n →L[ℝ] PoleModel :=
      mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) n
    ⟪D u, D v⟫ = r ^ 2 * ⟪J u, J v⟫ := by
  dsimp only
  rw [T.mfderiv_compactCoord_outerSphereParam a n]
  let J : TangentSpace 𝓘₃ n →L[ℝ] PoleModel :=
    mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) n
  change ⟪r • J u, r • J v⟫ = r ^ 2 * ⟪J u, J v⟫
  rw [real_inner_smul_left, real_inner_smul_right]
  ring

omit [I.Boundaryless] in
theorem mfderiv_outerSphereParam (n : RoundLink) :
    mfderiv 𝓘₃ I (T.outerSphereParam a) n =
      (mfderiv 𝓘₄ I T.poleChart.chart.symm (r • n.val)).comp
        (r • mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) n) := by
  rw [← DifferentialGeometry.mfderiv_subtypeVal_comp (T.outerSphereParam a) n]
  change mfderiv 𝓘₃ I (T.poleChart.chart.symm ∘ shellSphereParameter r) n = _
  have hn := T.outerSphere_subset_target ((roundSphereParam T.outerRadius_pos) n).property
  have h := (T.poleChart.chart.symm.contMDiffOn.contMDiffAt
    (T.poleChart.chart.open_target.mem_nhds hn)).mdifferentiableAt (by simp)
  rw [mfderiv_comp n h ((shellSphereParameter_smooth r n).mdifferentiableAt (by simp)),
    mfderiv_shellSphereParameter, shellSphereParameter]

omit [I.Boundaryless] in
/-- In the compactifying chart the outgoing Liouville field at this rim has
strictly negative radial coefficient. -/
theorem outerSphere_liouville_radial (n : RoundLink) :
    mfderiv I 𝓘₄ T.compactCoord (T.outerSphereParam a n)
      (T.outerLiouville (T.outerSphereParam a n)) = (-(r / 2)) • n.val := by
  rw [T.mfderiv_compactCoord_outerLiouville]
  change (-(1 / 2 : ℝ)) • T.compactCoord (T.outerSphereParam a n) = _
  rw [T.compactCoord_outerSphereParam, smul_smul]
  congr 1
  ring

omit [I.Boundaryless] in
/-- The defining function of the retained side increases strictly in the
Liouville direction at each marked point. -/
theorem outerSphere_liouville_level (n : RoundLink) :
    (show ℝ from mfderiv I 𝓘₁ T.outerLevel (T.outerSphereParam a n)
      (T.outerLiouville (T.outerSphereParam a n))) = r ^ 2 := by
  rw [T.mfderiv_outerLevel_outerLiouville]
  exact congrArg (fun v : ℝ => v ^ 2) (T.outerSphereHomeomorph a n).property.2

omit [T2Space M] [I.Boundaryless] in
/-- The inverse compactifying chart carries positive Cartesian frames to
positive ambient frames at the marked point. The sign comparison applies to
the frame with the radial outward normal in its first slot. -/
theorem outerSphere_frame_volume_pos_iff (n : RoundLink) (v : Fin 4 → PoleModel) :
    let y := r • n.val
    let D := mfderiv 𝓘₄ I T.poleChart.chart.symm y
    0 < T.volume (T.poleChart.chart.symm y) (D ∘ v) ↔
      0 < (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis.det v := by
  let y := r • n.val
  let D := mfderiv 𝓘₄ I T.poleChart.chart.symm y
  let b := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
  let F := ((T.volume (T.poleChart.chart.symm y)).compContinuousLinearMap D).toAlternatingMap
  have hpos : 0 < F b :=
    T.chart_positive y (T.outerSphere_subset_target ((roundSphereParam T.outerRadius_pos) n).property)
  change 0 < F v ↔ 0 < b.det v
  rw [show F v = F b * b.det v from DFunLike.congr_fun (F.eq_smul_basis_det b) v]
  exact mul_pos_iff_of_pos_left hpos

omit [I.Boundaryless] in
/-- Normal-first volume on the actual rim agrees in sign with the standard
outward-first round volume for the pole-ball normal. Reversing the normal to
the one pointing out of the retained region reverses the volume. -/
theorem outerSphere_normalFirst_volume_sign (n : RoundLink)
    (v : Fin 3 → TangentSpace 𝓘₃ n) :
    let y := r • n.val
    let D := mfderiv 𝓘₄ I T.poleChart.chart.symm y
    let J := mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) n
    let τ := mfderiv 𝓘₃ I (T.outerSphereParam a) n ∘ v
    let ν := T.volume (T.outerSphereParam a n).val
    (0 < ν (Fin.cons (D y) τ) ↔
      0 < (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis.det (Fin.cons n.val (J ∘ v))) ∧
      ν (Fin.cons (D (-y)) τ) = -ν (Fin.cons (D y) τ) := by
  let y := r • n.val
  let D := mfderiv 𝓘₄ I T.poleChart.chart.symm y
  let J := mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) n
  let τ := mfderiv 𝓘₃ I (T.outerSphereParam a) n ∘ v
  let ν := T.volume (T.outerSphereParam a n).val
  let b := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
  let w : Fin 4 → PoleModel := Fin.cons n.val (J ∘ v)
  change (0 < ν (Fin.cons (D y) τ) ↔ 0 < b.det w) ∧
    ν (Fin.cons (D (-y)) τ) = -ν (Fin.cons (D y) τ)
  constructor
  · have hframe : Fin.cons (D y) τ = D ∘ fun i => r • w i := by
      funext i
      refine Fin.cases rfl (fun j => ?_) i
      change mfderiv 𝓘₃ I (T.outerSphereParam a) n (v j) = D (r • J (v j))
      rw [T.mfderiv_outerSphereParam a n]
      rfl
    have hdet : b.det (fun i => r • w i) = r ^ 4 * b.det w := by
      simpa only [Finset.prod_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul] using
        b.det.map_smul_univ (fun _ => r) w
    rw [hframe]
    refine (T.outerSphere_frame_volume_pos_iff n (fun i => r • w i)).trans ?_
    change (0 < b.det (fun i => r • w i)) ↔ 0 < b.det w
    rw [hdet]
    exact mul_pos_iff_of_pos_left (pow_pos T.outerRadius_pos _)
  · simpa only [Fin.update_cons_zero, map_neg, ContinuousAlternatingMap.coe_toAlternatingMap] using
      ν.toAlternatingMap.map_update_neg (Fin.cons (D y) τ) 0 (D y)

end MarkedEnd
end SmoothPoincare.QAF
