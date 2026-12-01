import SmoothPoincare.MasterTwo.CompactHodgeChartDescent
import SmoothPoincare.MasterTwo.GeometricWedgePairing
import Mathlib.Analysis.Normed.Module.Alternating.Curry

/-! # Normalized real curvature on the inverted Euclidean end

Prepared for Edward B. Baker III with OpenAI Codex assistance on 1 December 2026.
Packet QAF-F07-B01/E01 uses checkout `d3a456c` and was routed to
`gpt-6.2-sol` at ultra effort.

The ordered Cartesian frame is indexed by `0,1,2,3`. The normalized two-form
in equation `eq:end` of `quaternionic_annular_fillings.tex` uses the pairs
`01` and `23` with opposite signs. Its pullback by inversion has positive
square in the original positive Cartesian frame away from zero.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry SmoothPoincare.MasterTwo
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF

local notation "euclideanBasis" => OrthonormalBasis.toBasis (EuclideanSpace.basisFun (Fin 4) ℝ)

private def rawCoefficients : Fin 6 → ℝ :=
  ![(Real.sqrt 2)⁻¹, 0, 0, 0, 0, -(Real.sqrt 2)⁻¹]

/-- The literal form `(dx⁰ ∧ dx¹ - dx² ∧ dx³) / √2` in raw inverted coordinates. -/
def rawBeta : PoleModel [⋀^Fin 2]→L[ℝ] ℝ :=
  covariantExteriorBridge PoleModel 2 (flatCoordinateExteriorTensor rawCoefficients)

/-- These are evaluations of the alternating form in the ordered pairs
`01,02,03,12,13,23`. -/
theorem rawBeta_coefficients :
    flatCoordinateFormCoefficients rawBeta =
      ![(Real.sqrt 2)⁻¹, 0, 0, 0, 0, -(Real.sqrt 2)⁻¹] := by
  let pair : Fin 6 → Fin 2 → Fin 4 :=
    ![![0, 1], ![0, 2], ![0, 3], ![1, 2], ![1, 3], ![2, 3]]
  let b (i : Fin 6) : CovariantPoleTensor :=
    exteriorPower.ιMulti ℝ 2 (fun t => (euclideanBasis).dualBasis (pair i t))
  have hb (i j : Fin 6) :
      flatCoordinateFormCoefficients
        (covariantExteriorBridge PoleModel 2 (b i)) j =
        if i = j then 1 else 0 := by
    change covariantExteriorBridge PoleModel 2 (b i) (fun t => euclideanBasis (pair j t)) = _
    dsimp only [b]
    rw [covariantExteriorBridge_apply_ιMulti, Matrix.det_fin_two]
    simp only [Module.Basis.dualBasis_apply_self]
    fin_cases i <;> fin_cases j <;> norm_num [pair]
  have hlin : ∀ (i : Fin 6),
      flatCoordinateFormCoefficients rawBeta i =
        ∑ j, rawCoefficients j *
          flatCoordinateFormCoefficients
            (covariantExteriorBridge PoleModel 2 (b j)) i := by
    intro i
    change covariantExteriorBridge PoleModel 2 (∑ j, rawCoefficients j • b j)
      (fun t => euclideanBasis (pair i t)) = _
    simp only [_root_.map_sum, _root_.map_smul, ContinuousAlternatingMap.sum_apply,
      ContinuousAlternatingMap.smul_apply, smul_eq_mul]
    rfl
  funext i
  rw [hlin]
  simp [hb, rawCoefficients]

private def rawLambdaLinear : PoleModel →L[ℝ] PoleModel [⋀^Fin 1]→L[ℝ] ℝ :=
  (1 / 2 : ℝ) • rawBeta.curryLeft

/-- The smooth radial primitive in raw Euclidean coordinates. -/
def rawLambda : DifferentialForm 𝓘(ℝ, PoleModel) PoleModel 1 :=
  compactHodgeEuclideanForm rawLambdaLinear rawLambdaLinear.contDiff

@[simp]
theorem rawLambda_apply (x v : PoleModel) :
    rawLambda x ![v] = rawBeta ![x, v] / 2 := by
  change rawLambdaLinear x ![v] = _
  rw [rawLambdaLinear, _root_.smul_apply, ContinuousAlternatingMap.smul_apply,
    curryLeft_apply_apply]
  change (1 / 2 : ℝ) * rawBeta ![x, v] = _
  ring

/-- The exterior derivative of the smooth primitive recovers the actual two-form. -/
theorem rawLambda_exteriorDerivative (x : PoleModel) :
    rawLambda.exteriorDerivative x = rawBeta := by
  rw [rawLambda, compactHodgeEuclideanForm_exteriorDerivative]
  unfold extDeriv
  rw [rawLambdaLinear.fderiv, rawLambdaLinear, alternatizeUncurryFin_smul,
    alternatizeUncurryFin_curryLeft]
  ext v
  simp only [ContinuousAlternatingMap.smul_apply, nsmul_eq_mul, smul_eq_mul]
  ring

/-- Its pointwise wedge square has density `-1` in increasing raw coordinates. -/
theorem rawBeta_wedge_self :
    wedgeProduct rawBeta rawBeta (ContinuousLinearMap.mul ℝ ℝ) euclideanBasis = -1 := by
  rw [rawBeta, ← covariantExteriorBridge_wedge, ← flatCoordinateTopWedge_eq_exterior]
  have hs : Real.sqrt 2 ^ 2 = (2 : ℝ) := Real.sq_sqrt (by norm_num)
  have hn : Real.sqrt 2 ≠ 0 := Real.sqrt_ne_zero'.mpr (by norm_num)
  norm_num [flatCoordinateTopWedge, rawCoefficients]
  field_simp [hn]
  nlinarith

/-- The square of the curvature of the actual primitive has this same raw density
at every point. -/
theorem rawLambda_curvature_wedge_self (x : PoleModel) :
    (rawLambda.exteriorDerivative.wedge rawLambda.exteriorDerivative) x euclideanBasis = -1 := by
  change wedgeProduct (rawLambda.exteriorDerivative x) (rawLambda.exteriorDerivative x)
    (ContinuousLinearMap.mul ℝ ℝ) euclideanBasis = _
  rw [rawLambda_exteriorDerivative]
  exact rawBeta_wedge_self

/-- In the original positive coordinates, the actual inversion derivative multiplies
the raw square by its negative determinant. -/
theorem rawBeta_wedge_self_inversion (y : PoleModel) :
    wedgeProduct rawBeta rawBeta (ContinuousLinearMap.mul ℝ ℝ)
      (fun i => fderiv ℝ poleInversion y (euclideanBasis i)) =
      -(LinearMap.det (fderiv ℝ poleInversion y).toLinearMap) := by
  let square := wedgeProduct rawBeta rawBeta (ContinuousLinearMap.mul ℝ ℝ)
  let B := fderiv ℝ poleInversion y
  change square.toAlternatingMap (B.toLinearMap ∘ euclideanBasis) = -B.toLinearMap.det
  rw [square.toAlternatingMap.eq_smul_basis_det euclideanBasis,
    AlternatingMap.smul_apply, smul_eq_mul, Module.Basis.det_comp, Module.Basis.det_self]
  change square euclideanBasis * (B.toLinearMap.det * 1) = _
  rw [mul_one, show square euclideanBasis = -1 from rawBeta_wedge_self, neg_one_mul]

/-- The normalized curvature square evaluates positively on the image of the original
positive standard frame under the inversion derivative away from zero. -/
theorem rawBeta_wedge_self_inversion_pos {y : PoleModel} (hy : y ≠ 0) :
    0 < wedgeProduct rawBeta rawBeta (ContinuousLinearMap.mul ℝ ℝ)
      (fun i => fderiv ℝ poleInversion y (euclideanBasis i)) := by
  rw [rawBeta_wedge_self_inversion, neg_pos]
  exact det_fderiv_poleInversion_neg hy

end SmoothPoincare.QAF
