import SmoothPoincare.Master3.SpinFourTurn
import SmoothPoincare.Master3.PositiveFrameReduction

/-! # Quaternion rotations in the coordinates of an ordered positive frame

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI
Codex. The order is real, i, j, k as in the F3-E02 normal turn.
-/

set_option autoImplicit false
noncomputable section
open scoped Quaternion ContinuousMap Topology unitInterval
open Topology
namespace SmoothPoincare.Master3.SpinFour

local notation "E" => EuclideanSpace ℝ (Fin 4)
private abbrev Q := Quaternion.linearIsometryEquivTuple

private def quatMap (g : SpinRotation) : ℍ →ₗ[ℝ] ℍ where
  toFun := g.val
  map_add' := by obtain ⟨p, hp⟩ := g.property; rw [← hp]; simp [spinAction, mul_add, add_mul]
  map_smul' := by obtain ⟨p, hp⟩ := g.property; rw [← hp]; simp [spinAction]

private theorem det_quatMap_pos (g : SpinRotation) : 0 < LinearMap.det (quatMap g) := by
  obtain ⟨p, rfl⟩ := rotationProjection_surjective g
  have heq : quatMap (rotationProjection p) = (spinIsometry p).toLinearMap :=
    LinearMap.ext fun q => (spinIsometry_apply p q).symm
  rw [heq]
  exact spinIsometry_det_pos p

/-- Real four-dimensional coordinates of the quaternion action. -/
def inCoordinates : C(SpinRotation, {A : E →L[ℝ] E // 0 < LinearMap.det A.toLinearMap}) where
  toFun g := ⟨(Q.toLinearEquiv.toLinearMap ∘ₗ quatMap g ∘ₗ Q.symm.toLinearMap).toContinuousLinearMap,
    (LinearMap.det_conj (quatMap g) Q.toLinearEquiv).symm ▸ det_quatMap_pos g⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    apply continuous_clm_apply.mpr
    intro x
    exact Q.continuous.comp ((continuous_apply (Q.symm x)).comp continuous_subtype_val)

theorem inCoordinates_apply (g : SpinRotation) (x : E) :
    (inCoordinates g).1 x = Q (g.1 (Q.symm x)) := rfl

/-- Every special orthogonal transformation in these coordinates is represented
by its quaternion action, continuously as a function of its four columns. -/
theorem exists_inCoordinates_eq (L : E ≃ₗᵢ[ℝ] E) (hL : 0 < LinearMap.det L.toLinearMap) :
    ∃ g : SpinRotation, (inCoordinates g).1 = L.toContinuousLinearEquiv.toContinuousLinearMap := by
  let K := (Q.trans L).trans Q.symm
  have hk : 0 < LinearMap.det K.toLinearMap := by
    have hd := LinearMap.det_conj L.toLinearMap Q.symm.toLinearEquiv
    exact hd.symm ▸ hL
  obtain ⟨p, hp⟩ := exists_spinAction_eq_of_det_pos K hk
  refine ⟨rotationProjection p, ContinuousLinearMap.ext fun x => ?_⟩
  change Q (spinAction p (Q.symm x)) = L x
  rw [hp]
  change Q (Q.symm (L (Q (Q.symm x)))) = L x
  rw [Q.apply_symm_apply, Q.apply_symm_apply]

theorem inCoordinates_isEmbedding : Topology.IsEmbedding inCoordinates := by
  have : CompactSpace SpinRotation :=
    Function.Surjective.compactSpace continuous_rotationProjection rotationProjection_surjective
  apply Topology.IsClosedEmbedding.isEmbedding
  apply inCoordinates.continuous.isClosedEmbedding
  intro g h eq
  apply Subtype.ext
  funext q
  have hh := congrArg (fun A : {A : E →L[ℝ] E // 0 < LinearMap.det A.toLinearMap} => A.1 (Q q)) eq
  change Q (g.1 (Q.symm (Q q))) = Q (h.1 (Q.symm (Q q))) at hh
  simpa only [LinearIsometryEquiv.symm_apply_apply, Q.injective.eq_iff] using hh

theorem inCoordinates_identity : inCoordinates (rotationProjection 1) = identityPositiveFrameMap := by
  apply Subtype.ext
  apply ContinuousLinearMap.ext
  intro x
  change Q (spinAction 1 (Q.symm x)) = x
  rw [spinAction_one, LinearIsometryEquiv.apply_symm_apply]

/-- The explicit quaternion turn acts on all four standard basis columns. -/
theorem inCoordinates_fullTurn_basis (t : I) :
    let b := EuclideanSpace.basisFun (Fin 4) ℝ
    let A := (inCoordinates (fullTurn t)).1
    let θ := 2 * Real.pi * (t : ℝ)
    A (b 0) = b 0 ∧ A (b 1) = b 1 ∧
    A (b 2) = Real.cos θ • b 2 + Real.sin θ • b 3 ∧
    A (b 3) = -Real.sin θ • b 2 + Real.cos θ • b 3 := by
  let b := EuclideanSpace.basisFun (Fin 4) ℝ
  have hb0 : Q.symm (b 0) = 1 := by ext <;> norm_num [b, Quaternion.linearIsometryEquivTuple_symm_apply, EuclideanSpace.basisFun_apply, PiLp.single_apply]
  have hb1 : Q.symm (b 1) = axisI := by ext <;> norm_num [b, axisI, Quaternion.linearIsometryEquivTuple_symm_apply, EuclideanSpace.basisFun_apply, PiLp.single_apply]
  have hb2 : Q.symm (b 2) = axisJ := by ext <;> norm_num [b, axisJ, Quaternion.linearIsometryEquivTuple_symm_apply, EuclideanSpace.basisFun_apply, PiLp.single_apply]
  have hb3 : Q.symm (b 3) = axisK := by ext <;> norm_num [b, axisK, Quaternion.linearIsometryEquivTuple_symm_apply, EuclideanSpace.basisFun_apply, PiLp.single_apply]
  obtain ⟨h0,h1,h2,h3⟩ := fullTurnLift_action t
  change Q (spinAction _ (Q.symm (b 0))) = _ ∧ Q (spinAction _ (Q.symm (b 1))) = _ ∧
    Q (spinAction _ (Q.symm (b 2))) = _ ∧ Q (spinAction _ (Q.symm (b 3))) = _
  rw [hb0, hb1, hb2, hb3, h0, h1, h2, h3, ← hb0, ← hb1, ← hb2, ← hb3]
  simp only [map_smul, map_add, LinearIsometryEquiv.apply_symm_apply]
  exact ⟨rfl, rfl, rfl, rfl⟩

end SmoothPoincare.Master3.SpinFour
