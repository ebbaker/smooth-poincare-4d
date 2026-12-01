import SmoothPoincare.QAF.CollarMoserFilling
import SmoothPoincare.QAF.RoundSpherePrimitive

/-! # The Hopf normalization in the given positive Cartesian coordinates

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex.
QAF-F10-E04 and E05, pinned R01–R09 ball section.
-/

noncomputable section
open ContinuousAlternatingMap DifferentialGeometry Manifold Metric Set
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩
set_option backward.isDefEq.respectTransparency false

/-- The ordinary positive model is dx⁰∧dx¹ + dx²∧dx³. -/
def hopfSigma : PoleTwoForm :=
  covariantExteriorBridge PoleModel 2 (flatCoordinateExteriorTensor ![1,0,0,0,0,1])

theorem orientedSquare_hopfSigma : orientedSquare hopfSigma = 2 := by
  change wedgeProduct hopfSigma hopfSigma (ContinuousLinearMap.mul ℝ ℝ) weightedCartesianTangentBasis = 2
  unfold hopfSigma
  rw [← covariantExteriorBridge_wedge, ← flatCoordinateTopWedge_eq_exterior]
  norm_num [flatCoordinateTopWedge]

theorem hopfSigma_apply (a b : PoleModel) :
    hopfSigma ![a,b] = a 0*b 1-a 1*b 0 + (a 2*b 3-a 3*b 2) := by
  let v : Fin 2 → PoleModel := ![a,b]
  let pair : Fin 6 → Fin 2 → Fin 4 := ![![0,1],![0,2],![0,3],![1,2],![1,3],![2,3]]
  let f (j : Fin 6) (i : Fin 2) := weightedCartesianTangentBasis.dualBasis (pair j i)
  change covariantExteriorBridge PoleModel 2
    (∑ j, (![1,0,0,0,0,1] : Fin 6 → ℝ) j • exteriorPower.ιMulti ℝ 2 (f j)) v = _
  have hcoord (i : Fin 2) (j : Fin 4) : weightedCartesianTangentBasis.dualBasis j (v i) = v i j := by
    rw [Module.Basis.dualBasis_apply, OrthonormalBasis.coe_toBasis_repr_apply, EuclideanSpace.basisFun_repr]
  simp only [_root_.map_sum, _root_.map_smul, ContinuousAlternatingMap.sum_apply,
    ContinuousAlternatingMap.smul_apply, smul_eq_mul, covariantExteriorBridge_apply_ιMulti,
    Matrix.det_fin_two, Matrix.of_apply, f, hcoord]
  norm_num [Fin.sum_univ_succ, pair, v]

/-- The unit-sphere one-form α is the restriction of the radial Euler primitive. -/
def hopfAlpha : DifferentialForm 𝓘₃ RoundLink 1 :=
  (constantEulerPrimitive hopfSigma).pullback (Subtype.val : RoundLink → PoleModel) contMDiff_coe_sphere

/-- The prescribed smooth one-form hα. -/
def hopfProfile (h : RoundLink → ℝ) (hh : ContMDiff 𝓘₃ 𝓘(ℝ,ℝ) ∞ h) :
    DifferentialForm 𝓘₃ RoundLink 1 :=
  ⟨fun n => h n • hopfAlpha n, hh.smul_section hopfAlpha.contMDiff_toFun⟩

theorem hopfAlpha_curvature (n : RoundLink) :
    hopfAlpha.exteriorDerivative n = hopfSigma.compContinuousLinearMap
      (mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) n) := by
  rw [hopfAlpha, ← DifferentialForm.exteriorDerivative_pullback, DifferentialForm.pullback_apply,
    constantEulerPrimitive_curvature]

theorem eulerPrimitive_sphere_scale (F : PoleTwoForm) (s : ℝ) (n : RoundLink) :
    ((constantEulerPrimitive F (shellSphereParameter s n)).compContinuousLinearMap
      (mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n)) =
      s^2 • ((constantEulerPrimitive F n.val).compContinuousLinearMap
        (mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) n)) := by
  rw [mfderiv_shellSphereParameter]
  let J : TangentSpace 𝓘₃ n →L[ℝ] PoleModel := mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) n
  let L := (1/2 : ℝ) • F.curryLeft
  change (L (s • n.val)).compContinuousLinearMap (s • J) = s^2 • (L n.val).compContinuousLinearMap J
  rw [L.map_smul]
  apply ContinuousAlternatingMap.ext
  intro v
  simp only [compContinuousLinearMap_apply, ContinuousAlternatingMap.smul_apply, smul_eq_mul]
  have he : (s • J) ∘ v = s • (J ∘ v) := rfl
  rw [he]
  change s * (L n.val) (fun i => s • J (v i)) = _
  rw [(L n.val).map_smul_univ (fun _ => s) (fun i => J (v i))]
  simp [pow_two, mul_assoc, Function.comp_def]

end SmoothPoincare.QAF
