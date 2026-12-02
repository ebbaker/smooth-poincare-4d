import SmoothPoincare.QAF.SecondPunctureRecognition

/-! Public end-basis replay for Edward B. Baker III, 2 December 2026, with OpenAI Codex
assistance. Actual serving metadata are unavailable. The inputs are the public
QAF-F-B04/E05 module in the working tree based on 273b3271 and the pinned toolchain.

From the formalization directory:
    lake build SmoothPoincare.QAF.SecondPunctureRecognition
    lake env lean investigations-2/reviews/02_QAF_END_BASIS_REPLAY_20261202.lean
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry Manifold
open scoped ContDiff Manifold
open SmoothPoincare.MasterTwo SmoothPoincare.QAF SmoothPoincare.QAF.SecondPuncture

namespace SmoothPoincare.QAF.EndBasisReplay

private abbrev cartesian := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis

private theorem thirdRow_twoTerms :
    reflectedEndForm ![0, 0, 1] =
      covariantExteriorBridge PoleModel 2
        ((-(Real.sqrt 2)⁻¹) • exteriorPower.ιMulti ℝ 2 (fun i => cartesian.dualBasis (![0, 3] i)) +
          (Real.sqrt 2)⁻¹ • exteriorPower.ιMulti ℝ 2 (fun i => cartesian.dualBasis (![1, 2] i))) := by
  rw [reflectedEndForm]
  apply congrArg (covariantExteriorBridge PoleModel 2)
  let pairs : Fin 6 → Fin 2 → Fin 4 :=
    ![![0, 1], ![0, 2], ![0, 3], ![1, 2], ![1, 3], ![2, 3]]
  let a : Fin 3 → ℝ := ![0, 0, 1]
  let k := (Real.sqrt 2)⁻¹
  change (∑ i : Fin 6, ![a 0 * k, a 1 * k, -(a 2 * k), a 2 * k, a 1 * k, -(a 0 * k)] i •
    exteriorPower.ιMulti ℝ 2 (fun j => cartesian.dualBasis (pairs i j))) = _
  norm_num [Fin.sum_univ_succ, a, pairs, k]

/-- Both signs are measured on vectors in the raw increasing coordinate basis. -/
theorem thirdRow_on_raw_pairs :
    reflectedEndForm ![0, 0, 1] ![cartesian 0, cartesian 3] = -(Real.sqrt 2)⁻¹ ∧
    reflectedEndForm ![0, 0, 1] ![cartesian 1, cartesian 2] = (Real.sqrt 2)⁻¹ := by
  rw [thirdRow_twoTerms]
  constructor <;> norm_num [covariantExteriorBridge_apply_ιMulti, Matrix.det_fin_two,
    Module.Basis.dualBasis_apply_self]

/-- Calibrate an existing marked end by equality of actual primitives and curvatures. -/
theorem scalar_on_marked_end
    {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
    [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
    [I.Boundaryless] {p : M} (T : MarkedEnd I p) (x : T.neighborhood) :
    radial T ![1, 0, 0] = T.endPrimitive ∧
      (radial T ![1, 0, 0]).exteriorDerivative x =
        rawBeta.compContinuousLinearMap (mfderiv I 𝓘(ℝ, PoleModel) T.invertedCoord x) := by
  exact ⟨firstRadial_eq_endPrimitive T, by rw [radial_curvature, firstRow_eq_rawBeta]⟩

/-- A combination with all three directions detects the Euclidean unit scale. -/
theorem mixedRow_square :
    wedgeProduct (reflectedEndForm ![2, -3, 4]) (reflectedEndForm ![2, -3, 4])
      (ContinuousLinearMap.mul ℝ ℝ) cartesian = -29 := by
  rw [reflectedEndForm_wedge]
  norm_num

end SmoothPoincare.QAF.EndBasisReplay

#check radial_curvature
#check firstRow_eq_rawBeta
#check firstRadial_eq_endPrimitive
#check reflectedEndForm_apply
#check reflectedEndForm_wedge
#check reflectedEndForm_wedge_inversion
#check reflectedEndForm_square_inversion_pos
#check normalizeEndGauge_restoreExterior

#print axioms reflectedEndForm_apply
#print axioms reflectedEndForm_wedge_inversion
#print axioms reflectedEndForm_square_inversion_pos
#print axioms normalizeEndGauge_restoreExterior
#print axioms SmoothPoincare.QAF.EndBasisReplay.thirdRow_on_raw_pairs
#print axioms SmoothPoincare.QAF.EndBasisReplay.scalar_on_marked_end
#print axioms SmoothPoincare.QAF.EndBasisReplay.mixedRow_square
