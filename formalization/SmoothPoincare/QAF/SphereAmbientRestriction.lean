import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import Mathlib.Geometry.Manifold.Instances.Sphere
import SmoothPoincare.MasterTwo.CompactHodgeChartDescent
import SmoothPoincare.MasterTwo.TrianglePullback

/-! # Restricting ambient quaternionic forms to the angular three-sphere

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
This QAF-F10-E01 interface uses checkout `d3fa7e6` and was routed to
`gpt-6.2-sol` at ultra effort.
-/

noncomputable section

open Bundle ContinuousAlternatingMap DifferentialGeometry Filter Manifold Metric Set
  SmoothPoincare.MasterTwo TopologicalSpace
open scoped ContDiff Manifold Quaternion RealInnerProductSpace Topology

namespace SmoothPoincare.QAF

set_option backward.isDefEq.respectTransparency false

local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "𝓘q" => 𝓘(ℝ, ℍ)
local notation "S³" => Metric.sphere (0 : PoleModel) 1
local notation "AltQ" k => ℍ [⋀^Fin k]→L[ℝ] ℝ
local notation "AltP" k => PoleModel [⋀^Fin k]→L[ℝ] ℝ
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

private abbrev toModel := Quaternion.linearIsometryEquivTuple

/-- The angular sphere included in the quaternionic ambient space. -/
def quatInclusion (n : S³) : ℍ := toModel.symm n.val

theorem quatInclusion_contMDiff : ContMDiff 𝓘₃ 𝓘q ∞ quatInclusion :=
  toModel.symm.contDiff.contMDiff.comp contMDiff_coe_sphere

@[simp]
theorem quatInclusion_norm (n : S³) : ‖quatInclusion n‖ = 1 := by
  rw [quatInclusion, toModel.symm.norm_map]
  exact mem_sphere_zero_iff_norm.mp n.property

theorem quatInclusion_ne_zero (n : S³) : quatInclusion n ≠ 0 := by
  intro hn
  have h := quatInclusion_norm n
  rw [hn, norm_zero] at h
  exact zero_ne_one h

theorem quatInclusion_mfderiv (n : S³) (u : TangentSpace 𝓘₃ n) :
    mfderiv 𝓘₃ 𝓘q quatInclusion n u =
      Quaternion.linearIsometryEquivTuple.symm (mfderiv 𝓘₃ 𝓘₄ (Subtype.val : S³ → PoleModel) n u) := by
  let L := toModel.symm.toContinuousLinearEquiv.toContinuousLinearMap
  have hL : ContMDiff 𝓘₄ 𝓘q ∞ L := L.contDiff.contMDiff
  have hv : ContMDiff 𝓘₃ 𝓘₄ ∞ (Subtype.val : S³ → PoleModel) := contMDiff_coe_sphere
  change mfderiv 𝓘₃ 𝓘q (L ∘ (Subtype.val : S³ → PoleModel)) n u = _
  rw [mfderiv_comp n (hL.mdifferentiableAt (by simp)) (hv.mdifferentiableAt (by simp)),
    mfderiv_eq_fderiv, L.fderiv]
  rfl

/-- Inclusion preserves the norm of the ambient tangent representative. -/
theorem quatInclusion_mfderiv_norm (n : S³) (u : TangentSpace 𝓘₃ n) :
    ‖mfderiv 𝓘₃ 𝓘q quatInclusion n u‖ =
      ‖mfderiv 𝓘₃ 𝓘₄ (Subtype.val : S³ → PoleModel) n u‖ := by
  rw [quatInclusion_mfderiv]
  exact toModel.symm.norm_map _

/-- Radial direction in the angular sphere, with an arbitrary value at zero. -/
def quatDirection (x : ℍ) : S³ := by
  classical
  exact if hx : x = 0 then ⟨toModel 1, mem_sphere_zero_iff_norm.mpr (by
    rw [toModel.norm_map, norm_one])⟩
  else ⟨toModel (‖x‖⁻¹ • x), mem_sphere_zero_iff_norm.mpr (by
    rw [toModel.norm_map, norm_smul]
    simp [norm_ne_zero_iff.mpr hx])⟩

theorem quatDirection_val {x : ℍ} (hx : x ≠ 0) :
    (quatDirection x).val = Quaternion.linearIsometryEquivTuple (‖x‖⁻¹ • x) := by
  simp [quatDirection, hx]

@[simp]
theorem quatDirection_quatInclusion (n : S³) : quatDirection (quatInclusion n) = n := by
  apply Subtype.ext
  rw [quatDirection_val (quatInclusion_ne_zero n), quatInclusion_norm, inv_one, one_smul]
  exact toModel.apply_symm_apply n.val

/-- Radial direction is smooth throughout the punctured quaternionic model. -/
theorem quatDirection_contMDiffOn :
    ContMDiffOn 𝓘q 𝓘₃ ∞ quatDirection ({0}ᶜ : Set ℍ) := by
  let U : Opens ℍ := ⟨{0}ᶜ, isClosed_singleton.isOpen_compl⟩
  let N (x : ℍ) := toModel (‖x‖⁻¹ • x)
  have hNs : ContMDiff 𝓘q 𝓘₄ ∞ (fun x : U => N x) := by
    intro x
    apply contMDiffAt_subtype_iff.mpr
    have hx : (x : ℍ) ≠ 0 := x.property
    have hn : ContDiffAt ℝ ∞ (fun y : ℍ => ‖y‖⁻¹ • y) x :=
      ((contDiffAt_norm ℝ hx).inv (norm_ne_zero_iff.mpr hx)).smul contDiffAt_id
    exact (toModel.contDiff.contDiffAt.comp _ hn).contMDiffAt
  have hmem (x : U) : N x ∈ sphere (0 : PoleModel) 1 := by
    change toModel (‖(x : ℍ)‖⁻¹ • (x : ℍ)) ∈ _
    rw [← quatDirection_val (show (x : ℍ) ≠ 0 from x.property)]
    exact (quatDirection x).property
  have h := hNs.codRestrict_sphere (n := 3) hmem
  have heq : (fun x : U => quatDirection x) = Set.codRestrict (fun x : U => N x) _ hmem := by
    funext x
    exact Subtype.ext (quatDirection_val x.property)
  intro x hx
  apply ContMDiffAt.contMDiffWithinAt
  apply (contMDiffAt_subtype_iff (U := U) (x := ⟨x, hx⟩)).mp
  rw [heq]
  exact h.contMDiffAt

/-- The derivative of the radial retraction undoes the inclusion on every angular tangent. -/
theorem quatDirection_quatInclusion_mfderiv (n : S³) (u : TangentSpace 𝓘₃ n) :
    mfderiv 𝓘q 𝓘₃ quatDirection (quatInclusion n) (mfderiv 𝓘₃ 𝓘q quatInclusion n u) = u := by
  have hopen : IsOpen ({0}ᶜ : Set ℍ) := isClosed_singleton.isOpen_compl
  have hd := quatDirection_contMDiffOn.contMDiffAt (hopen.mem_nhds (quatInclusion_ne_zero n))
  have h := mfderiv_comp (I := 𝓘₃) (I' := 𝓘q) (I'' := 𝓘₃) n
    (hd.mdifferentiableAt (by simp)) (quatInclusion_contMDiff.mdifferentiableAt (by simp))
  have hid : quatDirection ∘ quatInclusion = id := funext quatDirection_quatInclusion
  rw [hid, mfderiv_id] at h
  exact (DFunLike.congr_fun h u).symm

private theorem fderiv_quatNormalize_unit {y : ℍ} (hy : ‖y‖ = 1) (v : ℍ) :
    fderiv ℝ (fun z : ℍ => ‖z‖⁻¹ • z) y v = v - ⟪y, v⟫ • y := by
  have hsq := (hasStrictFDerivAt_norm_sq y).hasFDerivAt
  have hnorm : HasFDerivAt (fun x : ℍ => ‖x‖) (innerSL ℝ y) y := by
    convert hsq.sqrt (by simp [hy]) using 1
    · funext x
      simp
    · ext z
      simp [hy]
  have hinv := (hasDerivAt_inv (show ‖y‖ ≠ 0 by simp [hy])).comp_hasFDerivAt y hnorm
  change fderiv ℝ (((fun t : ℝ => t⁻¹) ∘ (norm : ℍ → ℝ)) • (id : ℍ → ℍ)) y v = _
  rw [(hinv.smul (hasFDerivAt_id y)).fderiv]
  simp [hy, sub_eq_add_neg]

/-- The ambient derivative of radial direction at a unit quaternion is a contraction. -/
theorem quatDirection_mfderiv_norm_le {y : ℍ} (hy : ‖y‖ = 1) (v : ℍ) :
    ‖(mfderiv 𝓘₃ 𝓘₄ (Subtype.val : S³ → PoleModel) (quatDirection y))
      (mfderiv 𝓘q 𝓘₃ quatDirection y v)‖ ≤ ‖v‖ := by
  have hne : y ≠ 0 := by rintro rfl; simp at hy
  have hopen : IsOpen ({0}ᶜ : Set ℍ) := isClosed_singleton.isOpen_compl
  have hq := quatDirection_contMDiffOn.contMDiffAt (hopen.mem_nhds hne)
  have hv : ContMDiff 𝓘₃ 𝓘₄ ∞ (Subtype.val : S³ → PoleModel) := contMDiff_coe_sphere
  have h := mfderiv_comp (I := 𝓘q) (I' := 𝓘₃) (I'' := 𝓘₄) y
    (hv.mdifferentiableAt (by simp)) (hq.mdifferentiableAt (by simp))
  have he : (Subtype.val : S³ → PoleModel) ∘ quatDirection =ᶠ[𝓝 y]
      fun z => toModel (‖z‖⁻¹ • z) := by
    filter_upwards [hopen.mem_nhds hne] with z hz
    exact quatDirection_val hz
  rw [he.mfderiv_eq, mfderiv_eq_fderiv] at h
  have hdiff : ContDiffAt ℝ ∞ (fun z : ℍ => ‖z‖⁻¹ • z) y :=
    ((contDiffAt_norm ℝ hne).inv (norm_ne_zero_iff.mpr hne)).smul contDiffAt_id
  let L : ℍ →L[ℝ] PoleModel := toModel.toContinuousLinearEquiv.toContinuousLinearMap
  have hchain := (L.hasFDerivAt.comp y (hdiff.differentiableAt (by simp)).hasFDerivAt).fderiv
  have heval : toModel (fderiv ℝ (fun z : ℍ => ‖z‖⁻¹ • z) y v) =
      (mfderiv 𝓘₃ 𝓘₄ (Subtype.val : S³ → PoleModel) (quatDirection y))
        (mfderiv 𝓘q 𝓘₃ quatDirection y v) := by
    calc
      _ = fderiv ℝ (fun z : ℍ => toModel (‖z‖⁻¹ • z)) y v :=
        (DFunLike.congr_fun hchain v).symm
      _ = _ := DFunLike.congr_fun h v
  rw [← heval, toModel.norm_map, fderiv_quatNormalize_unit hy]
  apply (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
  rw [norm_sub_sq_real, real_inner_smul_right, norm_smul, Real.norm_eq_abs, hy, mul_one,
    sq_abs, real_inner_comm v y]
  nlinarith [sq_nonneg ⟪y, v⟫]

private abbrev fromModel : PoleModel →L[ℝ] ℍ :=
  toModel.symm.toContinuousLinearEquiv.toContinuousLinearMap

private def ambientOnModel (a : ℍ → AltQ 1) (x : PoleModel) : AltP 1 :=
  (a (fromModel x)).compContinuousLinearMap fromModel

private def ambientCutoff (x : PoleModel) : ℝ :=
  Real.smoothTransition (4 * ‖x‖ ^ 2 - 1)

private theorem contDiff_ambientCutoff : ContDiff ℝ ∞ ambientCutoff := by
  apply Real.smoothTransition.contDiff.comp
  have h : ContDiff ℝ ∞ (fun x : PoleModel => ‖x‖ ^ 2) := contDiff_norm_sq ℝ
  exact (contDiff_const.mul h).sub contDiff_const

private def extendedAmbientOnModel (a : ℍ → AltQ 1) (x : PoleModel) : AltP 1 :=
  ambientCutoff x • ambientOnModel a x

private theorem eventuallyEq_ambientOnModel (a : ℍ → AltQ 1) (n : S³) :
    extendedAmbientOnModel a =ᶠ[𝓝 n.val] ambientOnModel a := by
  have hn : ‖n.val‖ = 1 := mem_sphere_zero_iff_norm.mp n.property
  have h : IsOpen {x : PoleModel | 1 < 4 * ‖x‖ ^ 2 - 1} := by
    exact isOpen_lt continuous_const (((continuous_norm.pow 2).const_mul 4).sub continuous_const)
  have hn' : n.val ∈ {x : PoleModel | 1 < 4 * ‖x‖ ^ 2 - 1} := by
    change 1 < (4 : ℝ) * ‖n.val‖ ^ 2 - 1
    norm_num [hn]
  filter_upwards [h.mem_nhds hn'] with x hx
  rw [extendedAmbientOnModel, ambientCutoff, Real.smoothTransition.one_of_one_le hx.le,
    one_smul]

private theorem contDiff_extendedAmbientOnModel (a : ℍ → AltQ 1)
    (ha : ContDiffOn ℝ ∞ a ({0}ᶜ : Set ℍ)) :
    ContDiff ℝ ∞ (extendedAmbientOnModel a) := by
  rw [contDiff_iff_contDiffAt]
  intro x
  by_cases hx : x = 0
  · subst x
    have h : IsOpen {x : PoleModel | 4 * ‖x‖ ^ 2 - 1 < 0} :=
      isOpen_lt (((continuous_norm.pow 2).const_mul 4).sub continuous_const) continuous_const
    have hzero : (0 : PoleModel) ∈ {x : PoleModel | 4 * ‖x‖ ^ 2 - 1 < 0} := by
      change (4 : ℝ) * ‖(0 : PoleModel)‖ ^ 2 - 1 < 0
      norm_num
    refine (contDiffAt_const (c := (0 : AltP 1))).congr_of_eventuallyEq ?_
    filter_upwards [h.mem_nhds hzero] with y hy
    rw [extendedAmbientOnModel, ambientCutoff, Real.smoothTransition.zero_of_nonpos hy.le,
      zero_smul]
  · have hxq : fromModel x ≠ 0 := by
      change toModel.symm x ≠ 0
      exact toModel.symm.map_ne_zero_iff.mpr hx
    have haAt := ha.contDiffAt (isClosed_singleton.isOpen_compl.mem_nhds hxq)
    let L : (AltQ 1) →L[ℝ] (AltP 1) := compContinuousLinearMapCLM fromModel
    have hModel : ContDiffAt ℝ ∞ (ambientOnModel a) x := by
      change ContDiffAt ℝ ∞ (L ∘ a ∘ fromModel) x
      exact L.contDiff.contDiffAt.comp x (haAt.comp x fromModel.contDiff.contDiffAt)
    exact contDiff_ambientCutoff.contDiffAt.smul hModel

/-- The literal smooth restriction of an ambient covector field to the angular sphere. -/
def sphereAmbientRestriction (a : ℍ → AltQ 1) (ha : ContDiffOn ℝ ∞ a ({0}ᶜ : Set ℍ)) :
    DifferentialForm 𝓘₃ S³ 1 :=
  (compactHodgeEuclideanForm (extendedAmbientOnModel a)
    (contDiff_extendedAmbientOnModel a ha)).pullback
      (Subtype.val : S³ → PoleModel) contMDiff_coe_sphere

theorem sphereAmbientRestriction_apply (a : ℍ → AltQ 1)
    (ha : ContDiffOn ℝ ∞ a ({0}ᶜ : Set ℍ)) (n : S³) (u : TangentSpace 𝓘₃ n) :
    sphereAmbientRestriction a ha n ![u] =
      a (quatInclusion n) ![mfderiv 𝓘₃ 𝓘q quatInclusion n u] := by
  have he := (eventuallyEq_ambientOnModel a n).eq_of_nhds
  unfold sphereAmbientRestriction
  rw [DifferentialForm.pullback_apply, ContinuousAlternatingMap.compContinuousLinearMap_apply,
    compactHodgeEuclideanForm_apply, he]
  change ((a (quatInclusion n)).compContinuousLinearMap fromModel)
    ((mfderiv 𝓘₃ 𝓘₄ (Subtype.val : S³ → PoleModel) n : TangentSpace 𝓘₃ n →L[ℝ] PoleModel) ∘ ![u]) = _
  rw [ContinuousAlternatingMap.compContinuousLinearMap_apply]
  apply congrArg (fun w : Fin 1 → ℍ => a (quatInclusion n) w)
  funext i
  fin_cases i
  exact (quatInclusion_mfderiv n u).symm

private theorem extDeriv_ambientOnModel (a : ℍ → AltQ 1)
    (ha : ContDiffOn ℝ ∞ a ({0}ᶜ : Set ℍ)) (n : S³) :
    extDeriv (ambientOnModel a) n.val =
      (extDeriv a (quatInclusion n)).compContinuousLinearMap fromModel := by
  have hx : fromModel n.val ≠ 0 := quatInclusion_ne_zero n
  have h := (ha.contDiffAt (isClosed_singleton.isOpen_compl.mem_nhds hx)).differentiableAt
    (by simp)
  have hp := extDeriv_pullback (f := fromModel) h (fromModel.contDiff.contDiffAt (n := ∞))
    (by simp)
  change extDeriv (fun x : PoleModel => (a (fromModel x)).compContinuousLinearMap fromModel) n.val =
    (extDeriv a (fromModel n.val)).compContinuousLinearMap fromModel
  simpa only [fromModel.fderiv] using hp

/-- Exterior differentiation of the actual restricted form agrees with ambient
exterior differentiation on embedded angular tangents. -/
theorem sphereAmbientRestriction_exteriorDerivative_apply (a : ℍ → AltQ 1)
    (ha : ContDiffOn ℝ ∞ a ({0}ᶜ : Set ℍ)) (n : S³) (v : Fin 2 → TangentSpace 𝓘₃ n) :
    (sphereAmbientRestriction a ha).exteriorDerivative n v =
      extDeriv a (quatInclusion n) (fun i => mfderiv 𝓘₃ 𝓘q quatInclusion n (v i)) := by
  unfold sphereAmbientRestriction
  rw [← DifferentialForm.exteriorDerivative_pullback, DifferentialForm.pullback_apply,
    ContinuousAlternatingMap.compContinuousLinearMap_apply,
    compactHodgeEuclideanForm_exteriorDerivative, (eventuallyEq_ambientOnModel a n).extDeriv_eq,
    extDeriv_ambientOnModel a ha n]
  change ((extDeriv a (quatInclusion n)).compContinuousLinearMap fromModel)
    ((mfderiv 𝓘₃ 𝓘₄ (Subtype.val : S³ → PoleModel) n : TangentSpace 𝓘₃ n →L[ℝ] PoleModel) ∘ v) = _
  rw [ContinuousAlternatingMap.compContinuousLinearMap_apply]
  apply congrArg (fun w : Fin 2 → ℍ => extDeriv a (quatInclusion n) w)
  funext i
  exact (quatInclusion_mfderiv n (v i)).symm

/-- A primitive for the ambient pullback at the unit quaternions restricts to a
primitive of the original smooth spherical form. -/
theorem sphereAmbientRestriction_exteriorDerivative_eq_of_unit (a : ℍ → AltQ 1)
    (ha : ContDiffOn ℝ ∞ a ({0}ᶜ : Set ℍ)) (b : DifferentialForm 𝓘₃ S³ 2)
    (h : ∀ x : ℍ, ‖x‖ = 1 → extDeriv a x = coordinatePullback b quatDirection x) :
    (sphereAmbientRestriction a ha).exteriorDerivative = b := by
  apply ContMDiffSection.ext
  intro n
  apply ContinuousAlternatingMap.ext
  intro v
  rw [sphereAmbientRestriction_exteriorDerivative_apply, h _ (quatInclusion_norm n)]
  change b (quatDirection (quatInclusion n))
    (fun i => mfderiv 𝓘q 𝓘₃ quatDirection (quatInclusion n)
      (mfderiv 𝓘₃ 𝓘q quatInclusion n (v i))) = b n v
  have hv : (fun i => mfderiv 𝓘q 𝓘₃ quatDirection (quatInclusion n)
      (mfderiv 𝓘₃ 𝓘q quatInclusion n (v i))) = v :=
    funext fun i => quatDirection_quatInclusion_mfderiv n (v i)
  rw [hv, quatDirection_quatInclusion]

end SmoothPoincare.QAF
