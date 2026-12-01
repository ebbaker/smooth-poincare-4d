import Mathlib.Analysis.Matrix.Normed
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import SmoothPoincare.QAF.RelativeFrame
import SmoothPoincare.QAF.SphereAmbientRestriction

/-! # A positive radial collar for the reflected tangent clutch

Prepared for Edward B. Baker III with OpenAI Codex assistance on 1 December 2026.
QAF-F09-E02 component B uses checkout `15806273`, the framing in
`relative_exterior.tex` (blob `181c2647`) and the E13 frame replay.
The exact serving model and effort are unavailable. The smooth positive clutch homotopy
is an input. Place `a` above the held radius and `b` below the compact rim, with `a < b`,
to retain open collars at both ends.
-/

noncomputable section

open Manifold Matrix Metric Set SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Matrix.Norms.Elementwise Quaternion

namespace SmoothPoincare.QAF

local notation "𝓘ℝ" => 𝓘(ℝ, ℝ)
local notation "𝓘ℍ" => 𝓘(ℝ, ℍ)
local notation "S³" => Metric.sphere (0 : PoleModel) 1
local notation "Mat₄" => Matrix (Fin 4) (Fin 4) ℝ
local notation "𝓘Mat" => 𝓘(ℝ, Mat₄)
local notation "𝓘cyl" => ModelWithCorners.prod 𝓘(ℝ, ℝ) 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩
set_option backward.isDefEq.respectTransparency false

private def reflectedClutchLinear (u : ℍ) : ℍ →ₗ[ℝ] ℍ where
  toFun v := quaternionReflection u (reflectedLastCoordinate v)
  map_add' v w := by
    simp only [reflectedLastCoordinate, quaternionReflection, star_add, mul_add, add_mul]
  map_smul' r v := by
    simp only [reflectedLastCoordinate, quaternionReflection, Quaternion.star_smul,
      mul_smul_comm, smul_mul_assoc, RingHom.id_apply]

private abbrev clutchBasis : Module.Basis (Fin 4) ℝ ℍ :=
  QuaternionAlgebra.basisOneIJK (-1 : ℝ) 0 (-1)

/-- The matrix of `S_u Q` in the ordered quaternionic basis `(1,i,j,k)`. -/
def reflectedClutchMatrix (u : ℍ) : Mat₄ :=
  LinearMap.toMatrix clutchBasis clutchBasis (reflectedClutchLinear u)

theorem reflectedClutchMatrix_mulVec (u v : ℍ) :
    reflectedClutchMatrix u *ᵥ (Quaternion.linearIsometryEquivTuple v : Fin 4 → ℝ) =
      (Quaternion.linearIsometryEquivTuple
        (quaternionReflection u (reflectedLastCoordinate v)) : Fin 4 → ℝ) := by
  exact (reflectedClutchLinear u).toMatrix_mulVec_repr clutchBasis clutchBasis v

/-- The homotopy time is zero on `ρ ≤ a` and one on `b ≤ ρ`. -/
def clutchCollarTime (a b ρ : ℝ) : ℝ := Real.smoothTransition ((ρ - a) / (b - a))

theorem clutchCollarTime_contDiff (a b : ℝ) : ContDiff ℝ ∞ (clutchCollarTime a b) :=
  Real.smoothTransition.contDiff.comp ((contDiff_id.sub contDiff_const).div_const _)

theorem clutchCollarTime_mem_Icc (a b ρ : ℝ) : clutchCollarTime a b ρ ∈ Icc (0 : ℝ) 1 :=
  ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩

theorem clutchCollarTime_eq_zero {a b ρ : ℝ} (hab : a < b) (hρ : ρ ≤ a) :
    clutchCollarTime a b ρ = 0 :=
  Real.smoothTransition.zero_of_nonpos (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hρ)
    (sub_pos.mpr hab).le)

theorem clutchCollarTime_eq_one {a b ρ : ℝ} (hab : a < b) (hρ : b ≤ ρ) :
    clutchCollarTime a b ρ = 1 :=
  Real.smoothTransition.one_of_one_le ((le_div_iff₀ (sub_pos.mpr hab)).mpr (by linarith))

/-- The multiplier retains the actual radial scale on the inner plateau. -/
def clutchCollarScale (a b ρ : ℝ) : ℝ :=
  (1 - clutchCollarTime a b ρ) * ρ ^ 2 + clutchCollarTime a b ρ

theorem clutchCollarScale_contDiff (a b : ℝ) : ContDiff ℝ ∞ (clutchCollarScale a b) := by
  unfold clutchCollarScale
  exact ((contDiff_const.sub (clutchCollarTime_contDiff a b)).mul
    (contDiff_id.pow 2)).add (clutchCollarTime_contDiff a b)

theorem clutchCollarScale_pos (a b : ℝ) {ρ : ℝ} (hρ : 0 < ρ) :
    0 < clutchCollarScale a b ρ := by
  have ht := clutchCollarTime_mem_Icc a b ρ
  unfold clutchCollarScale
  rcases ht.1.eq_or_lt with hz | hp
  · rw [← hz, sub_zero, one_mul, add_zero]
    positivity
  · exact add_pos_of_nonneg_of_pos (mul_nonneg (sub_nonneg.mpr ht.2) (sq_nonneg _)) hp

/-- The homotopy runs from the reflected end to the compact clutch. -/
def clutchCollarMatrix (a b : ℝ) (H : ℝ × S³ → Mat₄) (p : ℝ × S³) : Mat₄ :=
  clutchCollarScale a b p.1 • H (clutchCollarTime a b p.1, p.2)

theorem clutchCollarMatrix_contMDiff (a b : ℝ) {H : ℝ × S³ → Mat₄}
    (hH : ContMDiffOn 𝓘cyl 𝓘Mat ∞ H (Icc (0 : ℝ) 1 ×ˢ univ)) :
    ContMDiff 𝓘cyl 𝓘Mat ∞ (clutchCollarMatrix a b H) := by
  have htime : ContMDiff 𝓘cyl 𝓘ℝ ∞
      (fun p : ℝ × S³ => clutchCollarTime a b p.1) :=
    (clutchCollarTime_contDiff a b).comp_contMDiff contMDiff_fst
  have hscale : ContMDiff 𝓘cyl 𝓘ℝ ∞
      (fun p : ℝ × S³ => clutchCollarScale a b p.1) :=
    (clutchCollarScale_contDiff a b).comp_contMDiff contMDiff_fst
  exact hscale.smul (hH.comp_contMDiff (htime.prodMk contMDiff_snd)
    fun p => ⟨clutchCollarTime_mem_Icc a b p.1, mem_univ p.2⟩)

theorem clutchCollarMatrix_det (a b : ℝ) (H : ℝ × S³ → Mat₄) (ρ : ℝ) (u : S³) :
    (clutchCollarMatrix a b H (ρ, u)).det =
      clutchCollarScale a b ρ ^ 4 * (H (clutchCollarTime a b ρ, u)).det := by
  rw [clutchCollarMatrix, Matrix.det_smul, Fintype.card_fin]

theorem clutchCollarMatrix_det_pos (a b : ℝ) {H : ℝ × S³ → Mat₄}
    (hH : ∀ t ∈ Icc (0 : ℝ) 1, ∀ u, 0 < (H (t, u)).det)
    {ρ : ℝ} (hρ : 0 < ρ) (u : S³) : 0 < (clutchCollarMatrix a b H (ρ, u)).det := by
  rw [clutchCollarMatrix_det]
  exact mul_pos (pow_pos (clutchCollarScale_pos a b hρ) 4)
    (hH _ (clutchCollarTime_mem_Icc a b ρ) u)

theorem clutchCollarMatrix_isUnit (a b : ℝ) {H : ℝ × S³ → Mat₄}
    (hH : ∀ t ∈ Icc (0 : ℝ) 1, ∀ u, 0 < (H (t, u)).det)
    {ρ : ℝ} (hρ : 0 < ρ) (u : S³) : IsUnit (clutchCollarMatrix a b H (ρ, u)) :=
  (Matrix.isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr
    (clutchCollarMatrix_det_pos a b hH hρ u).ne')

theorem clutchCollarMatrix_eq_inner {a b ρ : ℝ} (hab : a < b) (hρ : ρ ≤ a)
    {H : ℝ × S³ → Mat₄} {U : S³ → Mat₄} (hH : ∀ u, H (0, u) = U u) (u : S³) :
    clutchCollarMatrix a b H (ρ, u) = ρ ^ 2 • U u := by
  simp [clutchCollarMatrix, clutchCollarScale, clutchCollarTime_eq_zero hab hρ, hH]

theorem clutchCollarMatrix_eq_outer {a b ρ : ℝ} (hab : a < b) (hρ : b ≤ ρ)
    {H : ℝ × S³ → Mat₄} {g : S³ → Mat₄} (hH : ∀ u, H (1, u) = g u) (u : S³) :
    clutchCollarMatrix a b H (ρ, u) = g u := by
  simp [clutchCollarMatrix, clutchCollarScale, clutchCollarTime_eq_one hab hρ, hH]

/-- The same matrix field in the compact chart, expressed in quaternionic coordinates. -/
def clutchCollarCartesian (a b : ℝ) (H : ℝ × S³ → Mat₄) (y : ℍ) : Mat₄ :=
  clutchCollarMatrix a b H (‖y‖, quatDirection y)

theorem clutchCollarCartesian_contDiffOn (a b : ℝ) {H : ℝ × S³ → Mat₄}
    (hH : ContMDiffOn 𝓘cyl 𝓘Mat ∞ H (Icc (0 : ℝ) 1 ×ˢ univ)) :
    ContDiffOn ℝ ∞ (clutchCollarCartesian a b H) ({0}ᶜ : Set ℍ) := by
  have hn : ContMDiffOn 𝓘ℍ 𝓘ℝ ∞ (norm : ℍ → ℝ) ({0}ᶜ : Set ℍ) := by
    intro y hy
    exact ((contDiffAt_norm ℝ (show y ≠ 0 from hy)).contMDiffAt).contMDiffWithinAt
  exact ((clutchCollarMatrix_contMDiff a b hH).comp_contMDiffOn
    (hn.prodMk quatDirection_contMDiffOn)).contDiffOn

theorem clutchCollarCartesian_eq_outer {a b : ℝ} (hab : a < b) {y : ℍ} (hy : b ≤ ‖y‖)
    {H : ℝ × S³ → Mat₄} {g : S³ → Mat₄} (hH : ∀ u, H (1, u) = g u) :
    clutchCollarCartesian a b H y = g (quatDirection y) :=
  clutchCollarMatrix_eq_outer hab hy hH _

/-- At the inner plateau the scaled matrix acts by the actual inversion derivative,
with the last raw tangent coordinate reflected. -/
theorem clutchCollarCartesian_mulVec_eq_reflectedTangent {a b : ℝ} (hab : a < b)
    {y : ℍ} (hy : y ≠ 0) (hyRadius : ‖y‖ ≤ a) {H : ℝ × S³ → Mat₄}
    (hH : ∀ u, H (0, u) = reflectedClutchMatrix (quatInclusion u)) (v : ℍ) :
    clutchCollarCartesian a b H y *ᵥ (Quaternion.linearIsometryEquivTuple v : Fin 4 → ℝ) =
      (Quaternion.linearIsometryEquivTuple
        (fderiv ℝ poleInversion (poleInversion y) (reflectedLastCoordinate v)) : Fin 4 → ℝ) := by
  let u := quatInclusion (quatDirection y)
  have hy_pos : 0 < ‖y‖ := norm_pos_iff.mpr hy
  have hu : ‖u‖ = 1 := quatInclusion_norm _
  have hy_eq : ‖y‖ • u = y := by
    simp only [u, quatInclusion, quatDirection_val hy,
      LinearIsometryEquiv.symm_apply_apply, smul_smul, mul_inv_cancel₀ hy_pos.ne', one_smul]
  have hT := reflectedTangent_eq_fderiv_poleInversion hy_pos hu v
  rw [hy_eq] at hT
  rw [clutchCollarCartesian, clutchCollarMatrix_eq_inner hab hyRadius hH,
    Matrix.smul_mulVec, reflectedClutchMatrix_mulVec, hT, map_smul]
  rfl

/-- The Euclidean columns of the matrix field in the original compact-chart model. -/
def clutchCollarCartesianColumn (a b : ℝ) (H : ℝ × S³ → Mat₄) (y : PoleModel)
    (i : Fin 4) : PoleModel :=
  WithLp.toLp 2 ((clutchCollarCartesian a b H (Quaternion.linearIsometryEquivTuple.symm y)).col i)

theorem clutchCollarCartesianColumn_contDiffOn (a b : ℝ) {H : ℝ × S³ → Mat₄}
    (hH : ContMDiffOn 𝓘cyl 𝓘Mat ∞ H (Icc (0 : ℝ) 1 ×ˢ univ)) (i : Fin 4) :
    ContDiffOn ℝ ∞ (fun y => clutchCollarCartesianColumn a b H y i) ({0}ᶜ : Set PoleModel) := by
  let L := Quaternion.linearIsometryEquivTuple.symm
  have hM := (clutchCollarCartesian_contDiffOn a b hH).comp L.contDiff.contDiffOn
    (show MapsTo L ({0}ᶜ : Set PoleModel) ({0}ᶜ : Set ℍ) from
      fun y hy => fun hz => hy (L.map_eq_zero_iff.mp hz))
  apply contDiffOn_piLp' 2
  intro j
  change ContDiffOn ℝ ∞ (fun y : PoleModel => clutchCollarCartesian a b H (L y) j i) _
  exact (contDiff_apply ℝ ℝ i).comp_contDiffOn
    ((contDiff_apply ℝ (Fin 4 → ℝ) j).comp_contDiffOn hM)

theorem clutchCollarCartesianColumn_det_pos (a b : ℝ) {H : ℝ × S³ → Mat₄}
    (hH : ∀ t ∈ Icc (0 : ℝ) 1, ∀ u, 0 < (H (t, u)).det) {y : PoleModel} (hy : y ≠ 0) :
    0 < (Matrix.of (fun j i => clutchCollarCartesianColumn a b H y i j)).det := by
  let z := Quaternion.linearIsometryEquivTuple.symm y
  have hz : z ≠ 0 := fun h => hy (Quaternion.linearIsometryEquivTuple.symm.map_eq_zero_iff.mp h)
  exact clutchCollarMatrix_det_pos a b hH (norm_pos_iff.mpr hz) _

theorem clutchCollarCartesianColumn_eq_outer {a b : ℝ} (hab : a < b)
    {y : PoleModel} (hy : b ≤ ‖y‖) {H : ℝ × S³ → Mat₄} {g : S³ → Mat₄}
    (hH : ∀ u, H (1, u) = g u) (i : Fin 4) :
    clutchCollarCartesianColumn a b H y i = WithLp.toLp 2
      ((g (quatDirection (Quaternion.linearIsometryEquivTuple.symm y))).col i) := by
  rw [clutchCollarCartesianColumn, clutchCollarCartesian_eq_outer hab
    (by simpa only [LinearIsometryEquiv.norm_map] using hy) hH]

private theorem inversion_derivative_tuple (x v : ℍ) (hx : x ≠ 0) :
    fderiv ℝ poleInversion (Quaternion.linearIsometryEquivTuple x)
      (Quaternion.linearIsometryEquivTuple v) =
    Quaternion.linearIsometryEquivTuple (fderiv ℝ poleInversion x v) := by
  let L := Quaternion.linearIsometryEquivTuple
  have h : (poleInversion : PoleModel → PoleModel) ∘ L = L ∘ poleInversion := by
    funext z
    simp [Function.comp_apply, poleInversion_eq]
  have hx' : L x ≠ 0 := fun hz => hx (L.map_eq_zero_iff.mp hz)
  have hd := congrArg (fun f : ℍ → PoleModel => fderiv ℝ f x) h
  rw [fderiv_comp x (hasFDerivAt_poleInversion hx').differentiableAt L.differentiableAt,
    L.comp_fderiv, L.fderiv] at hd
  exact DFunLike.congr_fun hd v

private theorem reflectedLastCoordinate_basisFun (i : Fin 4) :
    Quaternion.linearIsometryEquivTuple
      (reflectedLastCoordinate (Quaternion.linearIsometryEquivTuple.symm
        (EuclideanSpace.basisFun (Fin 4) ℝ i))) =
    if i = 3 then -(EuclideanSpace.basisFun (Fin 4) ℝ i) else EuclideanSpace.basisFun (Fin 4) ℝ i := by
  apply Quaternion.linearIsometryEquivTuple.symm.injective
  rw [LinearIsometryEquiv.symm_apply_apply]
  fin_cases i <;> ext <;>
    norm_num [reflectedLastCoordinate_apply, Quaternion.linearIsometryEquivTuple_symm_apply,
      EuclideanSpace.basisFun_apply, PiLp.single_apply]

/-- The inner columns are those of the actual inverse transition, with its last column negated. -/
theorem clutchCollarCartesianColumn_eq_reflectedTangent {a b : ℝ} (hab : a < b)
    {y : PoleModel} (hy : y ≠ 0) (hyRadius : ‖y‖ ≤ a) {H : ℝ × S³ → Mat₄}
    (hH : ∀ u, H (0, u) = reflectedClutchMatrix (quatInclusion u)) (i : Fin 4) :
    clutchCollarCartesianColumn a b H y i = fderiv ℝ poleInversion (poleInversion y)
      (if i = 3 then -(EuclideanSpace.basisFun (Fin 4) ℝ i) else EuclideanSpace.basisFun (Fin 4) ℝ i) := by
  let L := Quaternion.linearIsometryEquivTuple
  let z := L.symm y
  let v := L.symm (EuclideanSpace.basisFun (Fin 4) ℝ i)
  have hz : z ≠ 0 := fun h => hy (L.symm.map_eq_zero_iff.mp h)
  have hzInv : poleInversion z ≠ 0 := by
    intro h
    apply hz
    have heq := congrArg (poleInversion : ℍ → ℍ) h
    simpa [poleInversion_eq (0 : ℍ)] using heq
  have hinv : L (poleInversion z) = poleInversion y := by
    simp [poleInversion_eq, z]
  have h := clutchCollarCartesian_mulVec_eq_reflectedTangent hab hz
    (by simpa only [z, LinearIsometryEquiv.norm_map] using hyRadius) hH v
  have hv : (L v : Fin 4 → ℝ) = Pi.single i 1 := by
    simp only [v, LinearIsometryEquiv.apply_symm_apply, EuclideanSpace.basisFun_apply]
    rfl
  rw [hv, Matrix.mulVec_single_one] at h
  have hcoord := congrArg (WithLp.toLp 2) h
  rw [WithLp.toLp_ofLp] at hcoord
  change clutchCollarCartesianColumn a b H y i = _ at hcoord
  rw [hcoord, ← inversion_derivative_tuple _ _ hzInv, hinv, reflectedLastCoordinate_basisFun]

end SmoothPoincare.QAF
