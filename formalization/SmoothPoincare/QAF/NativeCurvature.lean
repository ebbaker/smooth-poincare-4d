import SmoothPoincare.QAF.NativeTransport
import SmoothPoincare.QAF.RealCurvature

/-! # The normalized real curvature in the north overlap

Prepared for Edward B. Baker III with OpenAI Codex assistance on 1 December 2026.
The QAF-F08-B01/E01 bridge uses checkout `d3a456c` and was routed to
`gpt-6.2-sol` at ultra effort. The coordinates `(X,Y,ξ,η)` keep the ordered
receiving Euclidean frame of `native_transport.tex`.
-/

noncomputable section

open ContinuousAlternatingMap SmoothPoincare.MasterTwo

namespace SmoothPoincare.QAF

local notation "euclideanBasis" => OrthonormalBasis.toBasis (EuclideanSpace.basisFun (Fin 4) ℝ)

private def increasingPair : Fin 6 → Fin 2 → Fin 4 :=
  ![![0, 1], ![0, 2], ![0, 3], ![1, 2], ![1, 3], ![2, 3]]

/-- Owner 08's scalar expression evaluates owner 07's actual alternating form
on arbitrary vectors, using the same order of coordinates. -/
theorem rawBeta_toLp_eq_nativeNorthRawBeta (a b : NativeNorthCoordinates) :
    rawBeta ![WithLp.toLp 2 a, WithLp.toLp 2 b] = nativeNorthRawBeta a b := by
  let v : Fin 2 → PoleModel := ![WithLp.toLp 2 a, WithLp.toLp 2 b]
  let coeff : Fin 6 → ℝ := ![(Real.sqrt 2)⁻¹, 0, 0, 0, 0, -(Real.sqrt 2)⁻¹]
  let f (j : Fin 6) (k : Fin 2) := (euclideanBasis).dualBasis (increasingPair j k)
  change covariantExteriorBridge PoleModel 2
    (∑ j, coeff j • exteriorPower.ιMulti ℝ 2 (f j)) v = _
  have hcoord (i : Fin 2) (j : Fin 4) :
      (euclideanBasis).dualBasis j (v i) = (![a, b] : Fin 2 → NativeNorthCoordinates) i j := by
    rw [Module.Basis.dualBasis_apply, OrthonormalBasis.coe_toBasis_repr_apply,
      EuclideanSpace.basisFun_repr]
    fin_cases i <;> rfl
  simp only [_root_.map_sum, _root_.map_smul, ContinuousAlternatingMap.sum_apply,
    ContinuousAlternatingMap.smul_apply, smul_eq_mul, covariantExteriorBridge_apply_ιMulti,
    Matrix.det_fin_two, Matrix.of_apply, f, hcoord]
  simp only [Fin.sum_univ_succ]
  norm_num [coeff, increasingPair, nativeNorthRawBeta, div_eq_mul_inv]
  ring

private def coordinateEquiv : PoleModel ≃L[ℝ] NativeNorthCoordinates :=
  PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin 4 => ℝ)

/-- Pull back the normalized two-form along the supplied derivative, using the
standard Euclidean coordinate identification at both ends. -/
def nativeNorthPulledBackBeta (D : NativeNorthCoordinates →L[ℝ] NativeNorthCoordinates) :
    PoleTwoForm :=
  rawBeta.compContinuousLinearMap
    (coordinateEquiv.symm.toContinuousLinearMap.comp (D.comp coordinateEquiv.toContinuousLinearMap))

private theorem nativeNorthPulledBackBeta_coefficients
    (D : NativeNorthCoordinates →L[ℝ] NativeNorthCoordinates) (j : Fin 6) :
    flatCoordinateFormCoefficients (nativeNorthPulledBackBeta D) j =
      nativeNorthRawBeta (D (Pi.single (increasingPair j 0) 1))
        (D (Pi.single (increasingPair j 1) 1)) := by
  let p := increasingPair j
  have hb (i : Fin 4) : coordinateEquiv (euclideanBasis i) = Pi.single i 1 := by
    rw [OrthonormalBasis.coe_toBasis, EuclideanSpace.basisFun_apply]
    rfl
  change rawBeta.compContinuousLinearMap
        (coordinateEquiv.symm.toContinuousLinearMap.comp (D.comp coordinateEquiv.toContinuousLinearMap))
          (fun k => euclideanBasis (p k)) = _
  rw [ContinuousAlternatingMap.compContinuousLinearMap_apply]
  change rawBeta (fun k => coordinateEquiv.symm (D (coordinateEquiv (euclideanBasis (p k))))) = _
  rw [show (fun k => coordinateEquiv.symm (D (coordinateEquiv (euclideanBasis (p k))))) =
      ![WithLp.toLp 2 (D (Pi.single (p 0) 1)), WithLp.toLp 2 (D (Pi.single (p 1) 1))] by
    funext k
    rw [hb]
    fin_cases k <;> rfl]
  exact rawBeta_toLp_eq_nativeNorthRawBeta _ _

private theorem nativeNorthPulledBackBeta_diagonal (s : ℝ) (d : NativeNorthCoordinates) :
    let D := s • nativeNorthDiagonal d
    flatCoordinateFormCoefficients (nativeNorthPulledBackBeta D) =
      ![nativeNorthRawBeta (D (Pi.single 0 1)) (D (Pi.single 1 1)), 0, 0, 0, 0,
        nativeNorthRawBeta (D (Pi.single 2 1)) (D (Pi.single 3 1))] := by
  dsimp only
  funext j
  rw [nativeNorthPulledBackBeta_coefficients]
  fin_cases j <;>
    norm_num [increasingPair, nativeNorthRawBeta, _root_.smul_apply,
      Pi.smul_apply, smul_eq_mul, Pi.single_apply]

/-- In the receiving Euclidean star the actual curvature has its full negative
projection along `(01 - 23)/√2` on the north axis, with strictly negative coefficient. -/
theorem nativeNorthPulledBackBeta_projection {h : ℝ} (hh : 0 < h) (h₁ : h < 1) :
    let F := nativeNorthPulledBackBeta (fderiv ℝ nativeNorthMap (nativeNorthAxis h))
    let c := flatCoordinateFormCoefficients F
    flatCoordinateFormEquiv.symm ((2 : ℝ)⁻¹ • (c - flatCoordinateStar c)) =
      nativeNorthAxisCoefficient h • rawBeta ∧
      nativeNorthAxisCoefficient h < 0 := by
  dsimp only
  have ⟨hcoef, hneg⟩ := nativeNorthStarDefect hh h₁
  refine ⟨?_, hneg⟩
  apply flatCoordinateFormEquiv.injective
  rw [ContinuousLinearEquiv.apply_symm_apply, map_smul, flatCoordinateFormEquiv_apply]
  rw [(hasFDerivAt_nativeNorthMap_axis hh h₁).fderiv] at hcoef ⊢
  rw [nativeNorthPulledBackBeta_diagonal, rawBeta_coefficients, ← hcoef]
  generalize (Real.arcsin h ^ 2)⁻¹ •
    nativeNorthDiagonal ![1, 1, -(1 / Real.sqrt (1 - h ^ 2)), Real.arcsin h / h] = D
  unfold nativeNorthProjectedCoefficient
  have hs : (Real.sqrt 2)⁻¹ * (Real.sqrt 2)⁻¹ = (2 : ℝ)⁻¹ := by
    rw [← mul_inv, ← pow_two, Real.sq_sqrt (by norm_num)]
  funext j
  fin_cases j <;>
    norm_num [flatCoordinateStar, Pi.smul_apply, Pi.sub_apply, smul_eq_mul,
      div_eq_mul_inv, mul_assoc, hs] <;> ring

end SmoothPoincare.QAF
