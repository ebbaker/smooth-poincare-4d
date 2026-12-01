import DifferentialGeometry.External.CanonicalTopology.Topology.Homology.LocalLinearMaps
import DifferentialGeometry.Topology.Homology.HopfDegree
import SmoothPoincare.QAF.RelativeFrame

/-! # Degrees of the reflected quaternionic clutch

Prepared for Edward B. Baker III with OpenAI Codex assistance on 1 December 2026.
Packet QAF-F09-E02, component C, uses checkout `413b66d1` and section `sec:relative`
at manuscript blob `181c26474d7c5067f30dff7da8b2f9e226ef5cf7`.
The bounded execution slot was designated GPT-6.2 Sol/ultra. Independent serving metadata is unavailable.
-/

noncomputable section

open scoped Quaternion
open DifferentialGeometry.Topology Metric Module Set

namespace SmoothPoincare.QAF

/-- Solve the characteristic-number equations in the compact-to-ball convention. -/
theorem clutchDegrees_eq_of_characteristicNumbers {m n : ℤ}
    (hEuler : m - n = 2) (hPontryagin : 2 * (m + n) = 0) :
    (m, n) = (1, -1) := by
  exact Prod.ext (by omega) (by omega)

/-- With reversed transition and fixed base orientation, the characteristic formulas
in the new coordinates are the negatives of the two original formulas. -/
theorem clutchDegrees_eq_of_reversedCharacteristicNumbers {m n : ℤ}
    (hEuler : n - m = 2) (hPontryagin : -(2 * (m + n)) = 0) :
    (m, n) = (-1, 1) := by
  exact Prod.ext (by omega) (by omega)

private theorem norm_k : ‖clutchQuaternionK‖ = 1 := by
  simpa using (reflectedClutch_spinLift_unit (u := (1 : ℍ)) norm_one).1

private def isometryOfNorm (A : ℍ →ₗ[ℝ] ℍ) (hnorm : ∀ v, ‖A v‖ = ‖v‖) : ℍ ≃ₗᵢ[ℝ] ℍ where
  toLinearEquiv := LinearEquiv.ofInjectiveEndo A (by
    apply LinearMap.ker_eq_bot.mp
    rw [Submodule.eq_bot_iff]
    intro x hx
    exact norm_eq_zero.mp ((hnorm x).symm.trans (by rw [LinearMap.mem_ker.mp hx, norm_zero])))
  norm_map' := hnorm

/-- The first spin factor as a real-linear isometry of the ordered quaternionic fiber. -/
def reflectedClutchLeftLinear : ℍ ≃ₗᵢ[ℝ] ℍ :=
  isometryOfNorm (LinearMap.mulRight ℝ clutchQuaternionK) (by
    intro v
    change ‖v * clutchQuaternionK‖ = ‖v‖
    rw [norm_mul, norm_k, mul_one])

private def quaternionConjugation : ℍ →ₗ[ℝ] ℍ where
  toFun := star
  map_add' := star_add
  map_smul' := Quaternion.star_smul

/-- Quaternion conjugation as a real-linear isometry. -/
def clutchConjugationLinear : ℍ ≃ₗᵢ[ℝ] ℍ :=
  isometryOfNorm quaternionConjugation Quaternion.norm_star

/-- The second spin factor as a real-linear isometry. -/
def reflectedClutchRightLinear : ℍ ≃ₗᵢ[ℝ] ℍ :=
  isometryOfNorm
    ((LinearMap.mulRight ℝ clutchQuaternionK).comp (-quaternionConjugation)) (by
    intro v
    change ‖-(star v) * clutchQuaternionK‖ = ‖v‖
    rw [norm_mul, norm_k, mul_one, norm_neg, Quaternion.norm_star])

@[simp] theorem reflectedClutchLeftLinear_apply (u : ℍ) :
    reflectedClutchLeftLinear u = u * clutchQuaternionK := rfl

@[simp] theorem clutchConjugationLinear_apply (u : ℍ) :
    clutchConjugationLinear u = star u := rfl

@[simp] theorem reflectedClutchRightLinear_apply (u : ℍ) :
    reflectedClutchRightLinear u = -(star u) * clutchQuaternionK := rfl

private def clutchBasis : Basis (Fin 4) ℝ ℍ := QuaternionAlgebra.basisOneIJK (-1) 0 (-1)

private theorem left_toMatrix :
    LinearMap.toMatrix clutchBasis clutchBasis reflectedClutchLeftLinear.toLinearEquiv.toLinearMap =
      !![0, 0, 0, -1; 0, 0, 1, 0; 0, -1, 0, 0; 1, 0, 0, 0] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [LinearMap.toMatrix_apply, clutchBasis, QuaternionAlgebra.basisOneIJK,
      QuaternionAlgebra.equivTuple, Pi.single_apply, clutchQuaternionK,
      Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul,
      Matrix.of_apply]

private theorem right_toMatrix :
    LinearMap.toMatrix clutchBasis clutchBasis reflectedClutchRightLinear.toLinearEquiv.toLinearMap =
      !![0, 0, 0, -1; 0, 0, 1, 0; 0, -1, 0, 0; -1, 0, 0, 0] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [LinearMap.toMatrix_apply, clutchBasis, QuaternionAlgebra.basisOneIJK,
      QuaternionAlgebra.equivTuple, Pi.single_apply, clutchQuaternionK,
      Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul,
      Matrix.of_apply]

/-- Right multiplication by `k` preserves the ambient orientation. -/
theorem reflectedClutchLeftLinear_det :
    LinearMap.det reflectedClutchLeftLinear.toLinearEquiv.toLinearMap = 1 := by
  rw [← LinearMap.det_toMatrix clutchBasis, left_toMatrix, Matrix.det_succ_row_zero]
  norm_num [Fin.sum_univ_succ, Matrix.det_fin_three, Matrix.submatrix_apply, Matrix.of_apply,
    show (3 : Fin 4).succAbove (2 : Fin 3) = 2 by decide]

/-- The map `u ↦ -conj(u) k` reverses the ambient orientation. -/
theorem reflectedClutchRightLinear_det :
    LinearMap.det reflectedClutchRightLinear.toLinearEquiv.toLinearMap = -1 := by
  rw [← LinearMap.det_toMatrix clutchBasis, right_toMatrix, Matrix.det_succ_row_zero]
  norm_num [Fin.sum_univ_succ, Matrix.det_fin_three, Matrix.submatrix_apply, Matrix.of_apply,
    show (3 : Fin 4).succAbove (2 : Fin 3) = 2 by decide]

/-- Conjugation preserves the real coordinate and negates all three imaginary coordinates. -/
theorem clutchConjugationLinear_det :
    LinearMap.det clutchConjugationLinear.toLinearEquiv.toLinearMap = -1 := by
  rw [← LinearMap.det_toMatrix clutchBasis]
  have hmatrix : LinearMap.toMatrix clutchBasis clutchBasis
      clutchConjugationLinear.toLinearEquiv.toLinearMap =
        Matrix.diagonal ![1, -1, -1, -1] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [LinearMap.toMatrix_apply, clutchBasis, QuaternionAlgebra.basisOneIJK,
        QuaternionAlgebra.equivTuple, Pi.single_apply, Matrix.diagonal_apply]
  rw [hmatrix, Matrix.det_diagonal]
  norm_num [Fin.prod_univ_succ]

/-- The actual unit sphere in the ordered quaternionic fiber. -/
abbrev ClutchSphere := Metric.sphere (0 : ℍ) 1

/-- Restrict a linear isometry of the quaternionic fiber to its actual sphere. -/
def clutchSphereMap (A : ℍ ≃ₗᵢ[ℝ] ℍ) : C(ClutchSphere, ClutchSphere) :=
  ⟨fun u => ⟨A u, mem_sphere_zero_iff_norm.mpr
    ((A.norm_map _).trans (mem_sphere_zero_iff_norm.mp u.property))⟩,
    (A.continuous.comp continuous_subtype_val).subtype_mk _⟩

@[simp] theorem clutchSphereMap_coe (A : ℍ ≃ₗᵢ[ℝ] ℍ) (u : ClutchSphere) :
    (clutchSphereMap A u : ℍ) = A u := rfl

/-- The two sphere maps evaluate to the spin factors of the existing tangent clutch. -/
theorem reflectedClutchSphere_spinLift (u : ClutchSphere) (v : ℍ) :
    quaternionReflection (u : ℍ) (reflectedLastCoordinate v) =
      (clutchSphereMap reflectedClutchLeftLinear u : ℍ) * v *
        (clutchSphereMap reflectedClutchRightLinear u : ℍ)⁻¹ :=
  reflectedClutch_spinLift (mem_sphere_zero_iff_norm.mp u.property) v

/-- A linear isometry acts on actual integral `H₃(S³)` by the sign of its
ambient determinant. The natural connecting map and radial retraction
identify this sphere action with the local `H₄(ℍ, ℍ ∖ {0})` action. -/
theorem clutchSphereMap_homology (A : ℍ ≃ₗᵢ[ℝ] ℍ) :
    integralSingularHomologyMap 3 (clutchSphereMap A) =
      (SignType.sign (LinearMap.det A.toLinearEquiv.toLinearMap) : ℤ) • LinearMap.id := by
  let f : C(ℍ, ℍ) := ⟨A, A.continuous⟩
  have hf : Set.MapsTo f ({0}ᶜ : Set ℍ) ({0}ᶜ : Set ℍ) :=
    fun _ hx h => hx (A.injective (h.trans (map_zero A).symm))
  have hdet := integralRelativeHomologyMap_linearEquiv_eq_det_sign A.toContinuousLinearEquiv
  rw [QuaternionAlgebra.finrank_eq_four] at hdet
  let δ := integralRelativeConnectingEquivOfContractible 3 (by decide) ({0}ᶜ : Set ℍ)
  let r := puncturedSpaceSphereHomotopyEquiv ℍ
  let R := integralPuncturedSpaceSphereHomologyEquiv ℍ 3
  have hradial : r.toFun.comp (singularPairRestriction f hf) =
      (clutchSphereMap A).comp r.toFun := by
    apply ContinuousMap.ext
    intro x
    apply Subtype.ext
    change ((r.toFun (singularPairRestriction f hf x) : ClutchSphere) : ℍ) =
      A (r.toFun x : ℍ)
    simp only [r, puncturedSpaceSphereHomotopyEquiv_apply]
    change ‖A (x : ℍ)‖⁻¹ • A (x : ℍ) = A (‖(x : ℍ)‖⁻¹ • (x : ℍ))
    rw [A.norm_map, map_smul]
  have hradialH := congrArg (integralSingularHomologyMap 3) hradial
  rw [integralSingularHomologyMap_comp, integralSingularHomologyMap_comp] at hradialH
  have hδ := integralRelativeConnecting_natural 3 f hf
  change (integralSingularHomologyMap 3 (singularPairRestriction f hf)).comp δ.toLinearMap =
    δ.toLinearMap.comp (integralRelativeHomologyMap 4 f hf) at hδ
  change integralRelativeHomologyMap 4 f hf = _ at hdet
  rw [hdet] at hδ
  ext c
  obtain ⟨x, rfl⟩ := (δ.trans R).surjective c
  change integralSingularHomologyMap 3 (clutchSphereMap A) (R (δ x)) =
    (SignType.sign (LinearMap.det A.toLinearEquiv.toLinearMap) : ℤ) • R (δ x)
  calc
    _ = R (integralSingularHomologyMap 3 (singularPairRestriction f hf) (δ x)) :=
      (LinearMap.congr_fun hradialH (δ x)).symm
    _ = R (δ ((SignType.sign (LinearMap.det A.toLinearEquiv.toLinearMap) : ℤ) • x)) :=
      congrArg R (LinearMap.congr_fun hδ x)
    _ = _ := by rw [map_zsmul, map_zsmul]

/-- The outward-oriented sphere degree signs for the actual reflected factors,
expressed as the action on original integral singular homology. -/
theorem reflectedClutchSphere_homology :
    integralSingularHomologyMap 3 (clutchSphereMap reflectedClutchLeftLinear) = LinearMap.id ∧
      integralSingularHomologyMap 3 (clutchSphereMap reflectedClutchRightLinear) = -LinearMap.id := by
  rw [clutchSphereMap_homology, clutchSphereMap_homology, reflectedClutchLeftLinear_det,
    reflectedClutchRightLinear_det]
  simp

private def clutchSphereTopHomology : integralSingularHomology 3 ClutchSphere ≃ₗ[ℤ] ℤ :=
  integralSphereTopHomologyEquiv 2 ℍ (QuaternionAlgebra.finrank_eq_four ..)

/-- Degree is the scalar by which the actual sphere map acts on integral `H₃`.
The same generator is used in source and target, so a simultaneous sign change
of the generator leaves this scalar unchanged. -/
def clutchSphereDegree (f : C(ClutchSphere, ClutchSphere)) : ℤ :=
  clutchSphereTopHomology
    (integralSingularHomologyMap 3 f (clutchSphereTopHomology.symm 1))

theorem clutchSphereDegree_eq_iff (f : C(ClutchSphere, ClutchSphere)) (d : ℤ) :
    clutchSphereDegree f = d ↔ integralSingularHomologyMap 3 f = d • LinearMap.id := by
  constructor
  · intro h
    have hgen : integralSingularHomologyMap 3 f (clutchSphereTopHomology.symm 1) =
        d • clutchSphereTopHomology.symm 1 := by
      apply clutchSphereTopHomology.injective
      simpa [clutchSphereDegree] using h
    ext x
    obtain ⟨c, rfl⟩ := clutchSphereTopHomology.symm.surjective x
    have hc : clutchSphereTopHomology.symm c = c • clutchSphereTopHomology.symm 1 := by
      rw [← map_zsmul]
      simp
    change integralSingularHomologyMap 3 f (clutchSphereTopHomology.symm c) =
      d • clutchSphereTopHomology.symm c
    rw [hc, map_zsmul, hgen, smul_comm c d]
  · intro h
    simp [clutchSphereDegree, h]

/-- The ordered degrees of the actual two spin factors of the reflected tangent clutch. -/
theorem reflectedClutchSphere_degrees :
    (clutchSphereDegree (clutchSphereMap reflectedClutchLeftLinear),
      clutchSphereDegree (clutchSphereMap reflectedClutchRightLinear)) = (1, -1) := by
  apply Prod.ext
  · apply (clutchSphereDegree_eq_iff _ 1).mpr
    simpa using reflectedClutchSphere_homology.1
  · apply (clutchSphereDegree_eq_iff _ (-1)).mpr
    simpa using reflectedClutchSphere_homology.2

theorem clutchSphereDegree_comp (f g : C(ClutchSphere, ClutchSphere)) :
    clutchSphereDegree (g.comp f) = clutchSphereDegree g * clutchSphereDegree f := by
  have hf := (clutchSphereDegree_eq_iff f _).mp rfl
  have hg := (clutchSphereDegree_eq_iff g _).mp rfl
  apply (clutchSphereDegree_eq_iff _ _).mpr
  rw [integralSingularHomologyMap_comp, hf, hg]
  ext x
  change clutchSphereDegree g • (clutchSphereDegree f • x) =
    (clutchSphereDegree g * clutchSphereDegree f) • x
  exact (mul_smul _ _ _).symm

theorem clutchSphereConjugation_degree :
    clutchSphereDegree (clutchSphereMap clutchConjugationLinear) = -1 := by
  apply (clutchSphereDegree_eq_iff _ _).mpr
  rw [clutchSphereMap_homology, clutchConjugationLinear_det]
  simp

private theorem clutchSphereConjugation_eq_inv (u : ClutchSphere) :
    star (u : ℍ) = (u : ℍ)⁻¹ := by
  symm
  apply inv_eq_of_mul_eq_one_right
  rw [Quaternion.self_mul_star, Quaternion.normSq_eq_norm_mul_self,
    mem_sphere_zero_iff_norm.mp u.property, mul_one]
  norm_num

/-- Reversing the transition inverts both unit spin factors. -/
theorem reversedReflectedClutchSphere_spinLift (u : ClutchSphere) (v : ℍ) :
    reflectedLastCoordinate (quaternionReflection (u : ℍ) v) =
      ((clutchSphereMap clutchConjugationLinear).comp
        (clutchSphereMap reflectedClutchLeftLinear) u : ℍ) * v *
      ((clutchSphereMap clutchConjugationLinear).comp
        (clutchSphereMap reflectedClutchRightLinear) u : ℍ)⁻¹ := by
  let a := clutchSphereMap reflectedClutchLeftLinear u
  let b := clutchSphereMap reflectedClutchRightLinear u
  let w := reflectedLastCoordinate (quaternionReflection (u : ℍ) v)
  have hab : (a : ℍ) * w * (b : ℍ)⁻¹ = v := by
    rw [← reflectedClutchSphere_spinLift]
    simpa [w] using (reflectedTangent_coframe_inverses (ρ := (1 : ℝ)) (by norm_num)
      (mem_sphere_zero_iff_norm.mp u.property) v).2
  have ha : (a : ℍ) ≠ 0 := norm_ne_zero_iff.mp (by simp [mem_sphere_zero_iff_norm.mp a.property])
  have hb : (b : ℍ) ≠ 0 := norm_ne_zero_iff.mp (by simp [mem_sphere_zero_iff_norm.mp b.property])
  change w = (star (a : ℍ)) * v * (star (b : ℍ))⁻¹
  rw [clutchSphereConjugation_eq_inv a, clutchSphereConjugation_eq_inv b, inv_inv, ← hab]
  simp only [mul_assoc, inv_mul_cancel_left₀ ha, inv_mul_cancel₀ hb, mul_one]

/-- Inverting each factor gives the ball-to-compact degree pair with the
outward orientation of the same parameter sphere. -/
theorem reversedReflectedClutchSphere_degrees :
    (clutchSphereDegree ((clutchSphereMap clutchConjugationLinear).comp
      (clutchSphereMap reflectedClutchLeftLinear)),
      clutchSphereDegree ((clutchSphereMap clutchConjugationLinear).comp
        (clutchSphereMap reflectedClutchRightLinear))) = (-1, 1) := by
  obtain ⟨hleft, hright⟩ := Prod.mk.inj reflectedClutchSphere_degrees
  norm_num [clutchSphereDegree_comp, clutchSphereConjugation_degree, hleft, hright]

/-- Precomposition with quaternion conjugation represents reversal of the
parameter-sphere orientation while retaining the transition direction. -/
theorem reflectedClutchSphere_degrees_reversedParameter :
    (clutchSphereDegree ((clutchSphereMap reflectedClutchLeftLinear).comp
      (clutchSphereMap clutchConjugationLinear)),
      clutchSphereDegree ((clutchSphereMap reflectedClutchRightLinear).comp
        (clutchSphereMap clutchConjugationLinear))) = (-1, 1) := by
  obtain ⟨hleft, hright⟩ := Prod.mk.inj reflectedClutchSphere_degrees
  norm_num [clutchSphereDegree_comp, clutchSphereConjugation_degree, hleft, hright]

private def clutchSphereCoordinates : ClutchSphere ≃ₜ
    sphere (0 : EuclideanSpace ℝ (Fin 4)) 1 :=
  Quaternion.linearIsometryEquivTuple.toHomeomorph.subtype (by
    intro x
    simp only [mem_sphere_zero_iff_norm, LinearIsometryEquiv.coe_toHomeomorph,
      LinearIsometryEquiv.norm_map])

/-- The pinned Hopf classification transfers to the actual unit quaternion sphere. -/
theorem clutchSphere_homotopic_iff_degree_eq {f g : C(ClutchSphere, ClutchSphere)} :
    f.Homotopic g ↔ clutchSphereDegree f = clutchSphereDegree g := by
  constructor
  · intro h
    simp only [clutchSphereDegree, integralSingularHomologyMap_homotopic 3 h]
  · intro h
    let e : ClutchSphere ≃ₜ sphere (0 : EuclideanSpace ℝ (Fin 4)) 1 := clutchSphereCoordinates
    let inMap : C(sphere (0 : EuclideanSpace ℝ (Fin 4)) 1, ClutchSphere) :=
      ⟨e.symm, e.symm.continuous⟩
    let outMap : C(ClutchSphere, liftedHomotopySphere.{0} 2) :=
      ⟨e.trans Homeomorph.ulift.symm, (e.trans Homeomorph.ulift.symm).continuous⟩
    let transport (F : C(ClutchSphere, ClutchSphere)) := outMap.comp (F.comp inMap)
    have hmaps := (clutchSphereDegree_eq_iff f _).mp h |>.trans
      ((clutchSphereDegree_eq_iff g _).mp rfl).symm
    have hhopf : (transport f).Homotopic (transport g) := by
      apply homotopic_iff_freeSphereDegree_three_eq.mpr
      simp only [freeSphereDegree_apply, freeSphereHomologyImage_mk, transport,
        integralSingularHomologyMap_comp, hmaps]
    let backIn : C(ClutchSphere, sphere (0 : EuclideanSpace ℝ (Fin 4)) 1) := ⟨e, e.continuous⟩
    let backOut : C(liftedHomotopySphere.{0} 2, ClutchSphere) :=
      ⟨Homeomorph.ulift.trans e.symm, (Homeomorph.ulift.trans e.symm).continuous⟩
    have hback (F : C(ClutchSphere, ClutchSphere)) :
        backOut.comp ((transport F).comp backIn) = F := by
      apply ContinuousMap.ext
      intro u
      change e.symm (e (F (e.symm (e u)))) = F u
      rw [e.symm_apply_apply, e.symm_apply_apply]
    rw [← hback f, ← hback g]
    exact (ContinuousMap.Homotopic.refl backOut).comp
      (hhopf.comp (ContinuousMap.Homotopic.refl backIn))

/-- If a given pair of unit quaternion maps has the tangent clutch's
characteristic-number equations, each factor is homotopic to the prescribed
reflected factor. The formulas evaluating the characteristic numbers are inputs. -/
theorem clutchSphere_factors_homotopic_to_reflected
    (a b : C(ClutchSphere, ClutchSphere))
    (hEuler : clutchSphereDegree a - clutchSphereDegree b = 2)
    (hPontryagin : 2 * (clutchSphereDegree a + clutchSphereDegree b) = 0) :
    a.Homotopic (clutchSphereMap reflectedClutchLeftLinear) ∧
      b.Homotopic (clutchSphereMap reflectedClutchRightLinear) := by
  have hpair := (clutchDegrees_eq_of_characteristicNumbers hEuler hPontryagin).trans
    reflectedClutchSphere_degrees.symm
  exact ⟨clutchSphere_homotopic_iff_degree_eq.mpr (congrArg Prod.fst hpair),
    clutchSphere_homotopic_iff_degree_eq.mpr (congrArg Prod.snd hpair)⟩

end SmoothPoincare.QAF
