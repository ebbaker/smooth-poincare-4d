import SmoothPoincare.MasterTwo.WeightedNegativeFrameMarked
import SmoothPoincare.MasterTwo.WeightedChiralCoefficients
import SmoothPoincare.MasterTwo.GeometricWedgePairing
import DifferentialGeometry.Tensor.Exterior.Descent

/-! # Actual covariant pairings in inverted Cartesian coordinates
Prepared for Edward B. Baker III, 30 November 2026, with OpenAI Codex assistance.
Actual execution model and effort unavailable. Input checkout `75adc0e`.
The finite-dimensional identities use the physical metric and specified orientation.
-/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Geometry.Metric Matrix Module Filter
open scoped Manifold ContDiff Topology BigOperators

namespace SmoothPoincare.MasterTwo

/-- Standard Cartesian tangent frame for the ordered coordinate pairs. -/
abbrev weightedCartesianTangentBasis : Basis (Fin 4) ℝ PoleModel :=
  (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis

/-- The six ordered Cartesian coordinate pairs in the marked basis. -/
def increasingPair (a : Fin 6) : Fin 2 → Fin 4 :=
  ![![0,1], ![0,2], ![0,3], ![1,2], ![1,3], ![2,3]] a

/-- The elementary Cartesian covariant two-form indexed by an increasing pair. -/
def flatCartesianWedgeForm (a : Fin 6) : PoleTwoForm :=
  covariantExteriorBridge PoleModel 2
    (exteriorPower.ιMulti ℝ 2 (weightedCartesianTangentBasis.dualBasis ∘ increasingPair a))

set_option maxHeartbeats 600000 in
/-- The six increasing elementary wedges give the Cartesian coordinate basis. -/
theorem flatCartesianWedgeForm_coordinates (a : Fin 6) :
    flatCoordinateFormEquiv (flatCartesianWedgeForm a) = Pi.single a 1 := by
  rw [flatCoordinateFormEquiv_apply]
  have hb (i j : Fin 4) : weightedCartesianTangentBasis.dualBasis j (weightedCartesianTangentBasis i) = if i = j then 1 else 0 :=
    weightedCartesianTangentBasis.dualBasis_apply_self j i
  funext b
  change covariantExteriorBridge PoleModel 2
    (exteriorPower.ιMulti ℝ 2 (weightedCartesianTangentBasis.dualBasis ∘ increasingPair a))
    (weightedCartesianTangentBasis ∘ increasingPair b) = _
  rw [covariantExteriorBridge_apply_ιMulti, Matrix.det_fin_two]
  simp only [Matrix.of_apply, Function.comp_apply, hb]
  fin_cases a <;> fin_cases b <;> norm_num [increasingPair, Pi.single_apply]

private theorem flatCartesianWedgeForm_expand (u : PoleTwoForm) :
    (∑ a, flatCoordinateFormEquiv u a • flatCartesianWedgeForm a) = u := by
  apply flatCoordinateFormEquiv.injective
  rw [map_sum]
  simp only [map_smul, flatCartesianWedgeForm_coordinates]
  funext j
  simp [Finset.sum_apply, Pi.smul_apply, Pi.single_apply, smul_eq_mul, mul_ite]

private def gramOfFlat (b : Basis (Fin 4) ℝ PoleModel) (L : PoleModel ≃ₗ[ℝ] PoleCovector) :
    PoleCartesianGram := fun i j => L (b j) (b i)

private theorem invGramOfFlat_entry (b : Basis (Fin 4) ℝ PoleModel)
    (L : PoleModel ≃ₗ[ℝ] PoleCovector) (i j : Fin 4) :
    cartesianCometric (gramOfFlat b L) i j = b.dualBasis i (L.symm (b.dualBasis j)) := by
  let G := L.toLinearMap.toMatrix b b.dualBasis
  let B := L.symm.toLinearMap.toMatrix b.dualBasis b
  have hG : Matrix.of (gramOfFlat b L) = G := by
    ext i j
    change L (b j) (b i) = L.toLinearMap.toMatrix b b.dualBasis i j
    rw [LinearMap.toMatrix_apply, Basis.dualBasis_repr]
    rfl
  have h₁ : G * B = 1 := by
    rw [← LinearMap.toMatrix_comp, L.comp_symm, LinearMap.toMatrix_id]
  have h₂ : B * G = 1 := by
    rw [← LinearMap.toMatrix_comp, L.symm_comp, LinearMap.toMatrix_id]
  let U : (Matrix (Fin 4) (Fin 4) ℝ)ˣ := ⟨G, B, h₁, h₂⟩
  have hinv : G⁻¹ = B := by
    change (↑U : Matrix (Fin 4) (Fin 4) ℝ)⁻¹ = ((U⁻¹ : (Matrix (Fin 4) (Fin 4) ℝ)ˣ) : Matrix (Fin 4) (Fin 4) ℝ)
    rw [Matrix.nonsing_inv_eq_ringInverse, Ring.inverse_unit]
  rw [cartesianCometric, hG, hinv]
  change L.symm.toLinearMap.toMatrix b.dualBasis b i j = _
  rw [LinearMap.toMatrix_apply, Basis.dualBasis_apply]
  rfl

set_option maxHeartbeats 900000 in
private theorem scale_exteriorMetric_entry (s : PoleFibreScale) (b : Basis (Fin 4) ℝ PoleModel)
    (L : PoleModel ≃ₗ[ℝ] PoleCovector) (hL : ∀ a c, s.dualMetric a c = a (L.symm c))
    (i j : Fin 6) :
    s.dualMetric.exteriorPower 2
      (exteriorPower.ιMulti ℝ 2 (b.dualBasis ∘ increasingPair i))
      (exteriorPower.ιMulti ℝ 2 (b.dualBasis ∘ increasingPair j)) =
      cartesianExteriorCometric (gramOfFlat b L) i j := by
  rw [LinearMap.BilinForm.exteriorPower, LinearMap.comp_apply, exteriorPower.map_apply_ιMulti,
    exteriorPower.pairingDual_ιMulti_ιMulti, Matrix.det_fin_two]
  simp only [Matrix.of_apply, Function.comp_apply, hL, ← invGramOfFlat_entry]
  rw [mul_comm (cartesianCometric (gramOfFlat b L) (increasingPair i 1) (increasingPair j 0))]
  fin_cases i <;> fin_cases j <;> rfl

/-- The two-form metric entries in any supplied geometric tangent frame are the
second exterior power of the inverse Gram matrix of that frame. -/
theorem formMetric_cartesian_minors (s : PoleFibreScale) (F : PoleModel ≃L[ℝ] PoleModel)
    (L : PoleModel ≃ₗ[ℝ] PoleCovector) (hL : ∀ a c, s.dualMetric a c = a (L.symm c))
    (Q : PoleCartesianGram) (hQ : ∀ i j, Q i j = L (F (weightedCartesianTangentBasis j)) (F (weightedCartesianTangentBasis i)))
    (i j : Fin 6) :
    s.formMetric ((flatCartesianWedgeForm i).compContinuousLinearMap F.symm.toContinuousLinearMap)
      ((flatCartesianWedgeForm j).compContinuousLinearMap F.symm.toContinuousLinearMap) =
      cartesianExteriorCometric Q i j := by
  let b := weightedCartesianTangentBasis.map F.toLinearEquiv
  have hb (k : Fin 4) : F.symm.toLinearEquiv.toLinearMap.dualMap (weightedCartesianTangentBasis.dualBasis k) =
      b.dualBasis k := by
    apply b.ext
    intro l
    change weightedCartesianTangentBasis.dualBasis k (F.symm (F (weightedCartesianTangentBasis l))) = b.dualBasis k (b l)
    rw [F.symm_apply_apply, Basis.dualBasis_apply_self, Basis.dualBasis_apply_self]
  have ht (a : Fin 6) : (flatCartesianWedgeForm a).compContinuousLinearMap F.symm.toContinuousLinearMap =
      covariantExteriorBridge PoleModel 2 (exteriorPower.ιMulti ℝ 2 (b.dualBasis ∘ increasingPair a)) := by
    rw [flatCartesianWedgeForm, ← covariantExteriorBridge_pullback, exteriorPower.map_apply_ιMulti]
    congr 2
    funext k
    exact hb (increasingPair a k)
  have hQ' : Q = gramOfFlat b L := funext fun i => funext fun j => hQ i j
  rw [ht, ht, PoleFibreScale.formMetric_apply, LinearEquiv.symm_apply_apply,
    LinearEquiv.symm_apply_apply, hQ']
  exact scale_exteriorMetric_entry s b L hL i j

private theorem scale_topCoefficient_sq (s : PoleFibreScale)
    (b : Basis (Fin (finrank ℝ PoleCovector)) ℝ PoleModel) (L : PoleModel ≃ₗ[ℝ] PoleCovector)
    (hL : ∀ a c, s.dualMetric a c = a (L.symm c)) :
    (covariantExteriorBridge PoleModel (finrank ℝ PoleCovector) (s.volume.symm 1) b) ^ 2 =
      (L.toLinearMap.toMatrix b b.dualBasis).det := by
  let n := finrank ℝ PoleCovector
  let G := L.toLinearMap.toMatrix b b.dualBasis
  let B := L.symm.toLinearMap.toMatrix b.dualBasis b
  let a := covariantExteriorBridge PoleModel n (s.volume.symm 1) b
  let t : ⋀[ℝ]^n PoleCovector := exteriorPower.ιMulti ℝ n b.dualBasis
  have hGB : G * B = 1 := by
    rw [← LinearMap.toMatrix_comp, L.comp_symm, LinearMap.toMatrix_id]
  have hdet := congrArg Matrix.det hGB
  rw [Matrix.det_mul, Matrix.det_one] at hdet
  have hmatrix : Matrix.of (fun i j => s.dualMetric (b.dualBasis j) (b.dualBasis i)) = Bᵀ := by
    ext i j
    change s.dualMetric (b.dualBasis j) (b.dualBasis i) =
      L.symm.toLinearMap.toMatrix b.dualBasis b j i
    rw [hL, LinearMap.toMatrix_apply, Basis.dualBasis_apply]
    rfl
  have hnorm : s.dualMetric.exteriorPower n t t = B.det := by
    change s.dualMetric.exteriorPower n (exteriorPower.ιMulti ℝ n b.dualBasis)
      (exteriorPower.ιMulti ℝ n b.dualBasis) = _
    rw [LinearMap.BilinForm.exteriorPower, LinearMap.comp_apply, exteriorPower.map_apply_ιMulti,
      exteriorPower.pairingDual_ιMulti_ιMulti]
    change (Matrix.of (fun i j => s.dualMetric (b.dualBasis j) (b.dualBasis i))).det = _
    rw [hmatrix, Matrix.det_transpose]
  have hcoord : covariantExteriorBridge PoleModel n t b = 1 := by
    change covariantExteriorBridge PoleModel n (exteriorPower.ιMulti ℝ n b.dualBasis) b = 1
    rw [covariantExteriorBridge_apply_ιMulti]
    have hId : Matrix.of (fun i j => b.dualBasis j (b i)) = 1 := by
      ext i j
      rw [Matrix.of_apply, Matrix.one_apply, Basis.dualBasis_apply_self]
    rw [hId, Matrix.det_one]
  have ht : t = s.volume t • s.volume.symm 1 := by
    apply s.volume.injective
    simp
  rw [ht, LinearMap.BilinForm.smul_left, LinearMap.BilinForm.smul_right,
    s.volume_unit, mul_one] at hnorm
  rw [ht, map_smul, ContinuousAlternatingMap.smul_apply, smul_eq_mul] at hcoord
  change s.volume t * a = 1 at hcoord
  change a ^ 2 = G.det
  calc
    a ^ 2 = a ^ 2 * (G.det * B.det) := by rw [hdet, mul_one]
    _ = G.det * (s.volume t * a) ^ 2 := by rw [← hnorm]; ring
    _ = G.det := by rw [hcoord, one_pow, mul_one]

/-- The given unit volume's signed Cartesian coefficient has square equal to
its tangent Gram determinant. A separate orientation hypothesis fixes the signed root. -/
theorem volume_cartesian_top_sq (s : PoleFibreScale) (F : PoleModel ≃L[ℝ] PoleModel)
    (L : PoleModel ≃ₗ[ℝ] PoleCovector) (hL : ∀ a c, s.dualMetric a c = a (L.symm c))
    (Q : PoleCartesianGram) (hQ : ∀ i j, Q i j = L (F (weightedCartesianTangentBasis j)) (F (weightedCartesianTangentBasis i))) :
    (covariantExteriorBridge PoleModel (finrank ℝ PoleCovector) (s.volume.symm 1)
      (fun i => F (cartesianTopBasis i))) ^ 2 = (Matrix.of Q).det := by
  let e : Fin 4 ≃ Fin (finrank ℝ PoleCovector) := finCongr (by simp [PoleCovector, PoleModel])
  let b := (weightedCartesianTangentBasis.map F.toLinearEquiv).reindex e
  have hb (i : Fin (finrank ℝ PoleCovector)) : b i = F (cartesianTopBasis i) := by
    rw [Basis.reindex_apply, Basis.map_apply, cartesianTopBasis, Basis.reindex_apply]
    rfl
  have hmat : L.toLinearMap.toMatrix b b.dualBasis = Matrix.reindex e e (Matrix.of Q) := by
    ext i j
    rw [LinearMap.toMatrix_apply, Basis.dualBasis_repr, Matrix.reindex_apply, Matrix.submatrix_apply,
      Matrix.of_apply, hQ]
    simp only [b, Basis.reindex_apply, Basis.map_apply, ContinuousLinearEquiv.coe_toLinearEquiv]
    rfl
  have h := scale_topCoefficient_sq s b L hL
  rw [hmat, Matrix.det_reindex_self] at h
  exact (congrArg (fun v => (covariantExteriorBridge PoleModel _ (s.volume.symm 1) v) ^ 2)
    (funext hb)).symm.trans h

/-- On a negatively oriented Cartesian frame, the given normalized top coefficient
is the negative square root of the tangent Gram determinant. -/
theorem volume_cartesian_top_of_neg (s : PoleFibreScale) (F : PoleModel ≃L[ℝ] PoleModel)
    (L : PoleModel ≃ₗ[ℝ] PoleCovector) (hL : ∀ a c, s.dualMetric a c = a (L.symm c))
    (Q : PoleCartesianGram) (hQ : ∀ i j, Q i j = L (F (weightedCartesianTangentBasis j)) (F (weightedCartesianTangentBasis i)))
    (hneg : covariantExteriorBridge PoleModel (finrank ℝ PoleCovector) (s.volume.symm 1)
      (fun i => F (cartesianTopBasis i)) < 0) :
    covariantExteriorBridge PoleModel (finrank ℝ PoleCovector) (s.volume.symm 1)
      (fun i => F (cartesianTopBasis i)) = -cartesianVolumeRatio Q := by
  unfold cartesianVolumeRatio
  rw [← volume_cartesian_top_sq s F L hL Q hQ, Real.sqrt_sq_eq_abs, abs_of_neg hneg, neg_neg]

private theorem flatCoordinateExteriorTensor_decode (u : PoleTwoForm) :
    covariantExteriorBridge PoleModel 2 (flatCoordinateExteriorTensor (flatCoordinateFormEquiv u)) = u := by
  rw [flatCoordinateExteriorTensor, map_sum]
  simp only [map_smul]
  exact flatCartesianWedgeForm_expand u

/-- Evaluation of the physical wedge on a frame with either orientation. -/
theorem wedge_times_signed_top (s : PoleFibreScale) (F : PoleModel ≃L[ℝ] PoleModel)
    (u v : PoleTwoForm) :
    s.formWedge (u.compContinuousLinearMap F.symm.toContinuousLinearMap)
      (v.compContinuousLinearMap F.symm.toContinuousLinearMap) *
        covariantExteriorBridge PoleModel (finrank ℝ PoleCovector) (s.volume.symm 1)
          (fun i => F (cartesianTopBasis i)) =
      flatCoordinateTopWedge (flatCoordinateFormEquiv u) (flatCoordinateFormEquiv v) := by
  let E := F.symm.toContinuousLinearMap
  let L := E.toLinearMap.dualMap
  let A := flatCoordinateExteriorTensor (flatCoordinateFormEquiv u)
  let B := flatCoordinateExteriorTensor (flatCoordinateFormEquiv v)
  have hu : covariantExteriorBridge PoleModel 2 (exteriorPower.map 2 L A) =
      u.compContinuousLinearMap E := by
    rw [covariantExteriorBridge_pullback, flatCoordinateExteriorTensor_decode]
  have hv : covariantExteriorBridge PoleModel 2 (exteriorPower.map 2 L B) =
      v.compContinuousLinearMap E := by
    rw [covariantExteriorBridge_pullback, flatCoordinateExteriorTensor_decode]
  have h := s.wedgeProduct_eq_smul_volume (u.compContinuousLinearMap E) (v.compContinuousLinearMap E)
  rw [← hu, ← hv, ← covariantExteriorBridge_wedge, ← exteriorPower_wedge_map,
    covariantExteriorBridge_pullback] at h
  have he := DFunLike.congr_fun h (fun i => F (cartesianTopBasis i))
  rw [hu, hv] at he
  let e : Fin 4 ≃ Fin (finrank ℝ PoleCovector) := finCongr (by simp [PoleCovector, PoleModel])
  change covariantExteriorBridge PoleModel 4 (exteriorPower.wedge ℝ PoleCovector 2 2 A B)
    (fun i => E (F (cartesianTopBasis (e i)))) = _ at he
  have hvectors : (fun i => E (F (cartesianTopBasis (e i)))) = weightedCartesianTangentBasis := by
    funext i
    change F.symm (F (cartesianTopBasis (e i))) = weightedCartesianTangentBasis i
    rw [F.symm_apply_apply, cartesianTopBasis, Basis.reindex_apply]
    change weightedCartesianTangentBasis (e.symm (e i)) = weightedCartesianTangentBasis i
    rw [e.symm_apply_apply]
  rw [hvectors] at he
  exact he.symm.trans (flatCoordinateTopWedge_eq_exterior _ _).symm

/-- The wedge pairing in a negative Cartesian frame is the standard signed
wedge coefficient divided by the negative normalized density. -/
theorem formWedge_cartesian_of_neg (s : PoleFibreScale) (F : PoleModel ≃L[ℝ] PoleModel)
    (L : PoleModel ≃ₗ[ℝ] PoleCovector) (hL : ∀ a c, s.dualMetric a c = a (L.symm c))
    (Q : PoleCartesianGram) (hQ : ∀ i j, Q i j = L (F (weightedCartesianTangentBasis j)) (F (weightedCartesianTangentBasis i)))
    (hneg : covariantExteriorBridge PoleModel (finrank ℝ PoleCovector) (s.volume.symm 1)
      (fun i => F (cartesianTopBasis i)) < 0) (u v : PoleTwoForm) :
    s.formWedge (u.compContinuousLinearMap F.symm.toContinuousLinearMap)
      (v.compContinuousLinearMap F.symm.toContinuousLinearMap) =
      -flatCoordinateTopWedge (flatCoordinateFormEquiv u) (flatCoordinateFormEquiv v) /
        cartesianVolumeRatio Q := by
  have hvolume := volume_cartesian_top_of_neg s F L hL Q hQ hneg
  rw [hvolume] at hneg
  have hρ : cartesianVolumeRatio Q ≠ 0 := by linarith
  apply (eq_div_iff hρ).mpr
  have hw := wedge_times_signed_top s F u v
  rw [hvolume, mul_neg] at hw
  linarith only [hw]

private theorem exteriorCometric_symmetric (s : PoleFibreScale) (b : Basis (Fin 4) ℝ PoleModel)
    (L : PoleModel ≃ₗ[ℝ] PoleCovector) (hL : ∀ a c, s.dualMetric a c = a (L.symm c))
    (i j : Fin 6) : cartesianExteriorCometric (gramOfFlat b L) i j =
      cartesianExteriorCometric (gramOfFlat b L) j i := by
  have h (a c : Fin 4) : cartesianCometric (gramOfFlat b L) a c = cartesianCometric (gramOfFlat b L) c a := by
    rw [invGramOfFlat_entry, invGramOfFlat_entry, ← hL, ← hL, s.symmetric]
  simp only [cartesianExteriorCometric, h, mul_comm]

/-- The complementary signed entry picked out by a Cartesian elementary wedge. -/
theorem cartesianWedge_single (u : Fin 6 → ℝ) (j : Fin 6) :
    flatCoordinateTopWedge u (Pi.single j 1) = flatCoordinateStar u j := by
  have h : flatCoordinateTopWedge u (Pi.single j 1) = flatCoordinateTopWedge (Pi.single j 1) u := by
    simp only [flatCoordinateTopWedge]
    ring
  rw [h, ← flatCoordinateStar_wedge, dotProduct_comm, dotProduct_single_one]

/-- In a negatively oriented Cartesian frame, the actual physical projection
has the Cartesian inverse-Gram formula on all two-form inputs. -/
theorem negativeProjection_cartesian_of_neg (s : PoleFibreScale) (F : PoleModel ≃L[ℝ] PoleModel)
    (L : PoleModel ≃ₗ[ℝ] PoleCovector) (hL : ∀ a c, s.dualMetric a c = a (L.symm c))
    (Q : PoleCartesianGram) (hQ : ∀ i j, Q i j = L (F (weightedCartesianTangentBasis j)) (F (weightedCartesianTangentBasis i)))
    (hneg : covariantExteriorBridge PoleModel (finrank ℝ PoleCovector) (s.volume.symm 1)
      (fun i => F (cartesianTopBasis i)) < 0) (u : PoleTwoForm) :
    let A : PoleTwoForm ≃L[ℝ] PoleTwoForm := F.symm.continuousAlternatingMapCongrLeft
    flatCoordinateFormEquiv ((2 : ℝ)⁻¹ • (u - A (s.formStar (A.symm u)))) =
      cartesianEndNegativePart Q (flatCoordinateFormEquiv u) := by
  let A : PoleTwoForm ≃L[ℝ] PoleTwoForm := F.symm.continuousAlternatingMapCongrLeft
  let w := A (s.formStar (A.symm u))
  let ρ := cartesianVolumeRatio Q
  let m : Fin 6 → ℝ := fun a => ∑ b, cartesianExteriorCometric Q a b * flatCoordinateFormEquiv u b
  let b := weightedCartesianTangentBasis.map F.toLinearEquiv
  have hQ' : Q = gramOfFlat b L := funext fun i => funext fun j => hQ i j
  have hmid (a : Fin 6) : s.formMetric (A.symm u) (A.symm (flatCartesianWedgeForm a)) = m a := by
    let E := (s.formMetric.toContinuousLinearMap.comp A.symm.toContinuousLinearMap).flip
      (A.symm (flatCartesianWedgeForm a))
    change E u = _
    nth_rw 1 [← flatCartesianWedgeForm_expand u]
    rw [map_sum]
    simp only [map_smul]
    apply Finset.sum_congr rfl
    intro c _
    change flatCoordinateFormEquiv u c *
      s.formMetric (A.symm (flatCartesianWedgeForm c)) (A.symm (flatCartesianWedgeForm a)) = _
    have hm := formMetric_cartesian_minors s F L hL Q hQ c a
    change s.formMetric (A.symm (flatCartesianWedgeForm c)) (A.symm (flatCartesianWedgeForm a)) = _ at hm
    rw [hm, mul_comm, hQ']
    exact congrArg (fun v : ℝ => v * flatCoordinateFormEquiv u c)
      (exteriorCometric_symmetric s b L hL c a)
  have hρ : ρ ≠ 0 := by
    rw [volume_cartesian_top_of_neg s F L hL Q hQ hneg] at hneg
    apply ne_of_gt
    linarith
  have hstar : flatCoordinateStar (flatCoordinateFormEquiv w) = (-ρ) • m := by
    funext j
    have hw := formWedge_cartesian_of_neg s F L hL Q hQ hneg w (flatCartesianWedgeForm j)
    change s.formWedge (A.symm w) (A.symm (flatCartesianWedgeForm j)) = _ at hw
    rw [flatCartesianWedgeForm_coordinates, cartesianWedge_single] at hw
    have hleft : s.formWedge (A.symm w) (A.symm (flatCartesianWedgeForm j)) = m j := by
      change s.formWedge (A.symm (A (s.formStar (A.symm u)))) _ = m j
      rw [A.symm_apply_apply, ← s.formMetric_formStar, s.formStar_formStar, hmid]
    rw [hleft] at hw
    have h := (eq_div_iff hρ).mp hw
    change flatCoordinateStar (flatCoordinateFormEquiv w) j = -ρ * m j
    linarith only [h, mul_comm ρ (m j)]
  have hs := congrArg flatCoordinateStar hstar
  rw [flatCoordinateStar_star, map_smul] at hs
  change flatCoordinateFormEquiv ((2 : ℝ)⁻¹ • (u - w)) = _
  rw [map_smul, map_sub, hs]
  funext j
  change (2 : ℝ)⁻¹ * (flatCoordinateFormEquiv u j - -ρ * flatCoordinateStar m j) = _
  unfold cartesianEndNegativePart
  change (2 : ℝ)⁻¹ * (flatCoordinateFormEquiv u j - -ρ * flatCoordinateStar m j) =
    (flatCoordinateFormEquiv u j + ρ * flatCoordinateStar m j) / 2
  ring

section Marked

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (finrank ℝ PoleCovector)} {s : PoleFibreScale}

private def coordinateFlat (g : SmoothRiemannianMetric I M) (q : M) (φ : ℝ) :
    PoleModel ≃ₗ[ℝ] PoleCovector :=
  (metricFlatMap g q).trans
    (LinearEquiv.smulOfNeZero ℝ PoleCovector (Real.exp (2 * φ)) (Real.exp_ne_zero _))

omit [T2Space M] in
private theorem coordinateFlat_apply (g : SmoothRiemannianMetric I M) (q : M) (φ : ℝ)
    (u v : PoleModel) : coordinateFlat g q φ u v = Real.exp (2 * φ) * g.inner q u v := rfl

set_option backward.isDefEq.respectTransparency false in
omit [T2Space M] in
private theorem coordinateFlat_dualMetric (d : RiemannianHodgeContract I g ν p s) (q : M)
    (φ : ℝ) (a b : PoleCovector) :
    ((d.scale q).conformal φ).dualMetric a b = a ((coordinateFlat g q φ).symm b) := by
  rw [PoleFibreScale.conformal_dualMetric, LinearMap.smul_apply, LinearMap.smul_apply,
    smul_eq_mul, d.dualMetric_eq, inner_metricSharp]
  change Real.exp (-(2 * φ)) * a ((metricFlatMap g q).symm b) =
    a ((metricFlatMap g q).symm ((Real.exp (2 * φ))⁻¹ • b))
  rw [map_smul, map_smul, Real.exp_neg, smul_eq_mul]

set_option backward.isDefEq.respectTransparency false in
private theorem eventually_invertedCoordinateFlat_eq (g : SmoothRiemannianMetric I M)
    (C : SmoothPoleChart I M p) (e : MarkedEndRadius I C) :
    ∀ᶠ q in comap (fun z : poleOpen p => (z : M)) (𝓝 p),
      let x := poleInversion (C.chart q.val)
      ∃ (hx : x ≠ 0) (hC : poleInversion x ∈ C.chart.target),
        let F : PoleModel ≃L[ℝ] PoleModel := C.invertedDifferential x hx hC
        ∀ i j, invertedCartesianGram g C x i j =
          coordinateFlat g (C.chart.symm (poleInversion x)) (e.logFactor q)
            (F (weightedCartesianTangentBasis j)) (F (weightedCartesianTangentBasis i)) := by
  filter_upwards [e.invertedMetricEntry_eq C g, Filter.Eventually.comap
    (C.chart.open_source.mem_nhds C.pole_mem) (fun z : poleOpen p => z.val)] with q hgram hq
  let y := C.chart q.val
  let x := poleInversion y
  have hxy : poleInversion x = y := poleInversion_involutive _
  have hy : y ≠ 0 := fun h => q.property (C.chart.injOn hq C.pole_mem (h.trans C.pole_eq_zero.symm))
  have hx : x ≠ 0 := by intro h; apply hy; rw [← hxy, h, poleInversion_eq]; simp
  have hC : poleInversion x ∈ C.chart.target := hxy ▸ C.chart.map_source hq
  have hpoint : C.chart.symm (poleInversion x) = q.val := hxy ▸ C.chart.left_inv hq
  let F : PoleModel ≃L[ℝ] PoleModel := C.invertedDifferential x hx hC
  let φ := e.logFactor q
  let q' := C.chart.symm (poleInversion x)
  refine ⟨hx, hC, fun a b => ?_⟩
  change invertedCartesianGram g C x a b = coordinateFlat g q' φ (F (weightedCartesianTangentBasis b)) (F (weightedCartesianTangentBasis a))
  rw [coordinateFlat_apply]
  change invertedMetricEntry g C (EuclideanSpace.single a 1) (EuclideanSpace.single b 1) x = _
  let D : PoleModel →L[ℝ] PoleModel := mfderiv 𝓘(ℝ, PoleModel) I (C.chart.symm ∘ poleInversion) x
  have hF (v : PoleModel) : F v = D v :=
    DFunLike.congr_fun (C.invertedDifferential_coe x hx hC) v
  have hbasis (k : Fin 4) : weightedCartesianTangentBasis k = EuclideanSpace.single k 1 := by simp
  rw [hF, hF, hbasis, hbasis]
  apply (hgram _ _).symm.trans
  rw [poleEndMetric, conformalMetricOfContDiff_inner]
  change Real.exp (2 * φ) * (g.inner q.val) _ _ = Real.exp (2 * φ) * (g.inner q') _ _
  change q' = q.val at hpoint
  rw [hpoint]
  congr 1
  exact g.symm q.val _ _


/-- On the marked radius germ, the exact two-form metric coefficients are
minors of the inverse Cartesian Gram of the physical metric. -/
theorem RiemannianHodgeContract.eventually_invertedFormMetric_eq_minors
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M p) (e : MarkedEndRadius I C) :
    ∀ᶠ q in comap (fun z : poleOpen p => (z : M)) (𝓝 p),
      let x := poleInversion (C.chart q.val)
      ∃ (hx : x ≠ 0) (hC : poleInversion x ∈ C.chart.target),
        ∀ i j, d.invertedFormMetric C x hx hC (e.logFactor q)
          (flatCartesianWedgeForm i) (flatCartesianWedgeForm j) =
          cartesianExteriorCometric (invertedCartesianGram g C x) i j := by
  filter_upwards [eventually_invertedCoordinateFlat_eq g C e] with q hq
  let x := poleInversion (C.chart q.val)
  obtain ⟨hx, hC, hQ⟩ := hq
  let F : PoleModel ≃L[ℝ] PoleModel := C.invertedDifferential x hx hC
  let q' := C.chart.symm (poleInversion x)
  let φ := e.logFactor q
  refine ⟨hx, hC, fun i j => ?_⟩
  change ((d.scale q').conformal φ).formMetric
    ((flatCartesianWedgeForm i).compContinuousLinearMap F.symm.toContinuousLinearMap)
    ((flatCartesianWedgeForm j).compContinuousLinearMap F.symm.toContinuousLinearMap) = _
  exact formMetric_cartesian_minors _ F (coordinateFlat g q' φ) (coordinateFlat_dualMetric d q' φ) _ hQ i j

/-- On the marked radius germ with positive compact-coordinate top coefficient,
the actual physical projection agrees exactly with the Cartesian inverse-Gram formula. -/
theorem RiemannianHodgeContract.eventually_invertedProjection_eq_cartesian
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M p) (e : MarkedEndRadius I C)
    (hpos : ∀ᶠ q in comap (fun z : poleOpen p => (z : M)) (𝓝 p),
      0 < ν (C.chart.symm (C.chart q.val)) (fun i =>
        mfderiv 𝓘(ℝ, PoleModel) I C.chart.symm (C.chart q.val) (cartesianTopBasis i))) :
    ∀ᶠ q in comap (fun z : poleOpen p => (z : M)) (𝓝 p),
      let x := poleInversion (C.chart q.val)
      ∃ (hx : x ≠ 0) (hC : poleInversion x ∈ C.chart.target),
        ∀ u : PoleTwoForm,
          flatCoordinateFormEquiv (negativeHodgeProjection (d.invertedFormStar C x hx hC) u) =
            cartesianEndNegativePart (invertedCartesianGram g C x) (flatCoordinateFormEquiv u) := by
  filter_upwards [eventually_invertedCoordinateFlat_eq g C e, hpos] with q hq hp
  let x := poleInversion (C.chart q.val)
  obtain ⟨hx, hC, hQ⟩ := hq
  let F : PoleModel ≃L[ℝ] PoleModel := C.invertedDifferential x hx hC
  let q' := C.chart.symm (poleInversion x)
  let φ := e.logFactor q
  let t := (d.scale q').conformal φ
  have hvol : covariantExteriorBridge PoleModel (finrank ℝ PoleCovector) (t.volume.symm 1) =
      Real.exp (4 * φ) • ν q' := by
    rw [show t = (d.scale q').conformal φ from rfl, PoleFibreScale.conformal_unitVolume,
      map_smul, d.unitVolume_eq]
    rfl
  have hp' : 0 < ν q' (fun i =>
      mfderiv 𝓘(ℝ, PoleModel) I C.chart.symm (poleInversion x) (cartesianTopBasis i)) := by
    dsimp only [q', x]
    rw [poleInversion_involutive]
    exact hp
  have hneg : covariantExteriorBridge PoleModel (finrank ℝ PoleCovector) (t.volume.symm 1)
      (fun i => F (cartesianTopBasis i)) < 0 := by
    rw [hvol]
    change Real.exp (4 * φ) * ν q' (fun i => F (cartesianTopBasis i)) < 0
    exact C.invertedTopCoefficient_neg x hx hC hp' φ
  refine ⟨hx, hC, fun u => ?_⟩
  have heq := negativeProjection_cartesian_of_neg t F (coordinateFlat g q' φ)
    (coordinateFlat_dualMetric d q' φ) _ hQ hneg u
  let A := C.invertedFormPullback x hx hC
  change flatCoordinateFormEquiv ((2 : ℝ)⁻¹ • (u - A (t.formStar (A.symm u)))) = _ at heq
  change flatCoordinateFormEquiv ((2 : ℝ)⁻¹ • (u - A ((d.scale q').formStar (A.symm u)))) = _
  simpa only [t, PoleFibreScale.conformal_formStar] using heq

/-- The original top form evaluated in the actual inverse chart frame. -/
def compactTopCoefficient (C : SmoothPoleChart I M p)
    (ν : DifferentialForm I M (finrank ℝ PoleCovector)) (y : PoleModel) : ℝ :=
  ν (C.chart.symm y) (fun i => mfderiv 𝓘(ℝ, PoleModel) I C.chart.symm y (cartesianTopBasis i))

set_option backward.isDefEq.respectTransparency false in
omit [T2Space M] in
/-- Smoothness of the signed top coefficient on either orientation of chart. -/
theorem compactTopCoefficient_contDiffAt (C : SmoothPoleChart I M p)
    (ν : DifferentialForm I M (finrank ℝ PoleCovector)) {x : PoleModel} (hx : x ∈ C.chart.target) :
    ContDiffAt ℝ ∞ (compactTopCoefficient C ν) x := by
  let n := finrank ℝ PoleCovector
  let J := 𝓘(ℝ, PoleModel)
  let V := PoleModel [⋀^Fin n]→L[ℝ] ℝ
  let K := Bundle.continuousAlternatingMap ℝ (Fin n) PoleModel
    (TangentSpace J : PoleModel → Type) ℝ (Bundle.Trivial PoleModel ℝ)
  let P (y : PoleModel) : K y := (ν (C.chart.symm y)).compContinuousLinearMap
    (mfderiv J I C.chart.symm y)
  have hc := C.chart.symm.contMDiffOn.contMDiffAt (C.chart.open_target.mem_nhds hx)
  have hP : ContMDiffAt J (J.prod 𝓘(ℝ, V)) ∞
      (fun y : PoleModel => (⟨y, P y⟩ : TotalSpace V K)) x :=
    hc.alternating_pullback (ν.contMDiff_toFun (C.chart.symm x))
  have hrep := (Bundle.contMDiffAt_section (IB := J) (F := V) (E := K) (s := P) x).mp hP
  have htriv (y : PoleModel) : (trivializationAt V K x ⟨y, P y⟩).2 = P y := by
    rw [FiberBundle.trivializationAt_continuousAlternatingMap_apply]
    ext w
    simp only [ContinuousAlternatingMap.inCoordinates, Trivial.fiberBundle_trivializationAt',
      Trivial.continuousLinearMapAt_trivialization, TangentBundle.symmL_model_space,
      ContinuousAlternatingMap.compContinuousLinearMap_apply, ContinuousLinearMap.compContinuousAlternatingMap_coe,
      ContinuousLinearMap.coe_id', Function.comp_apply]
    rfl
  let ev : V →L[ℝ] ℝ := ContinuousAlternatingMap.apply ℝ PoleModel ℝ cartesianTopBasis
  have hE := ev.contDiff.contDiffAt.comp x (contMDiffAt_iff_contDiffAt.mp hrep)
  convert hE using 1
  funext y
  rw [Function.comp_apply, htriv]
  rfl

/-- Positive signed volume on the marked exponential frame persists throughout a
smaller compact-coordinate germ, with the same original normalized form. -/
theorem SmoothPoleChart.eventually_compactTopCoefficient_pos_of_normal_germ
    [I.Boundaryless] [T2Space (TangentBundle I M)]
    (C : SmoothPoleChart I M p) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (hpos : 0 < poleTopFrameValue ν F) :
    ∀ᶠ q in comap (fun z : poleOpen p => (z : M)) (𝓝 p),
      0 < ν (C.chart.symm (C.chart q.val)) (fun i =>
        mfderiv 𝓘(ℝ, PoleModel) I C.chart.symm (C.chart q.val) (cartesianTopBasis i)) := by
  let P := compactTopCoefficient C ν
  have hc : C.chart.symm 0 = p := C.pole_eq_zero ▸ C.chart.left_inv C.pole_mem
  have hD := mfderiv_smoothPoleChart_symm_zero_of_normal_germ g p F C hn
  have hP : P 0 = poleTopFrameValue ν F := by
    unfold P compactTopCoefficient
    rw [hD, hc]
    rfl
  have hzero : 0 < P 0 := hP.symm ▸ hpos
  have hPcont : Tendsto P (𝓝 0) (𝓝 (P 0)) := (compactTopCoefficient_contDiffAt C ν (C.pole_eq_zero ▸ C.chart.map_source C.pole_mem)).continuousAt
  have he : ∀ᶠ y in 𝓝 (0 : PoleModel), 0 < P y :=
    hPcont.eventually ((isOpen_lt' (0 : ℝ)).mem_nhds hzero)
  have hchart : Tendsto (fun q : M => C.chart q) (𝓝 p) (𝓝 (0 : PoleModel)) := by
    rw [← C.pole_eq_zero]
    exact (C.chart.contMDiffOn.contMDiffAt (C.chart.open_source.mem_nhds C.pole_mem)).continuousAt
  exact Filter.Eventually.comap (hchart.eventually he) (fun z : poleOpen p => (z : M))

/-- On the full tail at infinity, the projected physical fibre has the Cartesian
Gram formula for the original positive normal chart. -/
theorem RiemannianHodgeContract.eventually_atInfinity_invertedProjection_eq_cartesian
    [I.Boundaryless] [T2Space (TangentBundle I M)]
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M p) (e : MarkedEndRadius I C)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (hpos : 0 < poleTopFrameValue ν F) :
    ∀ᶠ x in poleCoordinateInfinity,
      ∃ (hx : x ≠ 0) (hC : poleInversion x ∈ C.chart.target),
        ∀ u : PoleTwoForm,
          flatCoordinateFormEquiv (negativeHodgeProjection (d.invertedFormStar C x hx hC) u) =
            cartesianEndNegativePart (invertedCartesianGram g C x) (flatCoordinateFormEquiv u) := by
  have hpos' := C.eventually_compactTopCoefficient_pos_of_normal_germ F hn hpos
  have he := Filter.eventually_comap.mp (d.eventually_invertedProjection_eq_cartesian C e hpos')
  have hz : (0 : PoleModel) ∈ C.chart.target := C.pole_eq_zero ▸ C.chart.map_source C.pole_mem
  have hc : C.chart.symm 0 = p := C.pole_eq_zero ▸ C.chart.left_inv C.pole_mem
  have hcompact : Tendsto (fun y : PoleModel => C.chart.symm y) (𝓝 0) (𝓝 (C.chart.symm 0)) :=
    (C.chart.symm.contMDiffOn.contMDiffAt (C.chart.open_target.mem_nhds hz)).continuousAt
  have ht : Tendsto (fun x : PoleModel => C.chart.symm (poleInversion x)) poleCoordinateInfinity (𝓝 p) :=
    (congrArg (fun z : M => Tendsto (fun y : PoleModel => C.chart.symm y) (𝓝 0) (𝓝 z)) hc).mp hcompact |>.comp
      poleInversion_tendsto_zero_at_infinity
  have hp : ∀ᶠ x : PoleModel in poleCoordinateInfinity, (0 : ℝ) < ‖x‖ :=
    Filter.Eventually.comap (eventually_gt_atTop (0 : ℝ)) _
  filter_upwards [ht.eventually he,
    poleInversion_tendsto_zero_at_infinity.eventually (C.chart.open_target.mem_nhds hz), hp] with x hh hC hp
  have hx := norm_pos_iff.mp hp
  have hne : C.chart.symm (poleInversion x) ≠ p := by
    intro h
    have hy := (C.chart.right_inv hC).symm.trans ((congrArg C.chart h).trans C.pole_eq_zero)
    have hnorm := norm_poleInversion x
    rw [hy, norm_zero] at hnorm
    exact (inv_pos.mpr hp).ne' hnorm.symm
  let q : poleOpen p := ⟨C.chart.symm (poleInversion x), hne⟩
  have hq : q.val = C.chart.symm (poleInversion x) := rfl
  let Good (y : PoleModel) : Prop := ∃ (hy : y ≠ 0) (hCy : poleInversion y ∈ C.chart.target),
    ∀ u : PoleTwoForm,
      flatCoordinateFormEquiv (negativeHodgeProjection (d.invertedFormStar C y hy hCy) u) =
        cartesianEndNegativePart (invertedCartesianGram g C y) (flatCoordinateFormEquiv u)
  have h : Good (poleInversion (C.chart q.val)) := hh q hq
  have hq' : poleInversion (C.chart q.val) = x :=
    (congrArg poleInversion (C.chart.right_inv hC)).trans (poleInversion_involutive x)
  exact (congrArg Good hq').mp h

end Marked

end SmoothPoincare.MasterTwo
