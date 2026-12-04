import DifferentialGeometry.Topology.FundamentalGroup.Sphere
import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.Normed.Operator.Mul
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Topology.Homotopy.Lifting
import SmoothPoincare.QAF.RelativeFrame

/-!
# The full normal turn in the quaternionic spin model

4 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI
Codex assistance. Serving model and reasoning effort are unavailable.
The source is §3 of `homotopy_four_spheres_by_cases.tex` (SHA-256 prefix
`078c0232dd509cd5`), with Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`, and
DifferentialGeometry `788efe978944`.

In the positive Euclidean frame `(1, i, j, k)`, the diagonal quaternion path
over the full normal turn fixes the first two vectors and rotates the last
two through a positive angle. The lift crosses from the positive diagonal
unit to the negative diagonal unit.
-/

set_option autoImplicit false

noncomputable section

open Quaternion Metric Set Submodule Topology
open scoped Quaternion RealInnerProductSpace unitInterval

namespace SmoothPoincare.Master3.SpinFour

/-- The unit sphere in the Euclidean quaternion algebra. -/
abbrev UnitQuaternion := sphere (0 : ℍ) 1

/-- The source of the quaternionic double covering. -/
abbrev SpinPair := UnitQuaternion × UnitQuaternion

/-- The first imaginary basis vector. -/
def axisI : ℍ := ⟨0, 1, 0, 0⟩

/-- The second imaginary basis vector. -/
def axisJ : ℍ := ⟨0, 0, 1, 0⟩

/-- The third imaginary basis vector. -/
def axisK : ℍ := ⟨0, 0, 0, 1⟩

/-- The lift of the axial rotation of angle `2θ` in one quaternion factor. -/
def axialUnit (θ : ℝ) : UnitQuaternion :=
  ⟨⟨Real.cos θ, Real.sin θ, 0, 0⟩, by
    rw [mem_sphere_zero_iff_norm, norm_eq_sqrt_real_inner, Quaternion.inner_self,
      Quaternion.normSq_def']
    simp [add_comm]⟩

theorem continuous_axialUnit : Continuous axialUnit := by
  apply Continuous.subtype_mk
  change Continuous (fun θ : ℝ => (axialUnit θ : ℍ))
  have heq : (fun θ : ℝ => (axialUnit θ : ℍ)) =
      fun θ => (Real.cos θ : ℍ) + Real.sin θ • axisI := by
    funext θ
    ext <;> simp [axialUnit, axisI, smul_eq_mul]
  rw [heq]
  exact (Quaternion.continuous_coe.comp Real.continuous_cos).add
    (Real.continuous_sin.smul continuous_const)

theorem axialUnit_zero : axialUnit 0 = 1 := by
  apply Subtype.ext
  ext <;> simp [axialUnit]

theorem axialUnit_pi : axialUnit Real.pi = -(1 : UnitQuaternion) := by
  apply Subtype.ext
  ext <;> simp [axialUnit]

/-- The diagonal path in the spin model for a single full turn. -/
def fullTurnLift : Path (1 : SpinPair) (-(1 : UnitQuaternion), -(1 : UnitQuaternion)) where
  toFun t := (axialUnit (Real.pi * t), axialUnit (Real.pi * t))
  continuous_toFun := by
    have h := continuous_axialUnit.comp (continuous_const.mul continuous_subtype_val :
      Continuous (fun t : I => Real.pi * (t : ℝ)))
    exact h.prodMk h
  source' := by simp [axialUnit_zero]
  target' := by simp [axialUnit_pi]

/-- The standard left-right action on quaternions, with the right factor inverted. -/
def spinAction (p : SpinPair) (q : ℍ) : ℍ := (p.1 : ℍ) * q * (p.2 : ℍ)⁻¹

theorem inv_coe_eq_star (u : UnitQuaternion) : (u : ℍ)⁻¹ = star (u : ℍ) := by
  have hn := mem_sphere_zero_iff_norm.mp u.property
  rw [Quaternion.inv_def, Quaternion.normSq_eq_norm_mul_self, hn, mul_one, inv_one, one_smul]

theorem spinAction_norm (p : SpinPair) (q : ℍ) : ‖spinAction p q‖ = ‖q‖ := by
  simp [spinAction, norm_mul, norm_inv, mem_sphere_zero_iff_norm.mp p.1.property,
    mem_sphere_zero_iff_norm.mp p.2.property]

@[simp] theorem spinAction_one (q : ℍ) : spinAction 1 q = q := by
  simp [spinAction]

@[simp] theorem spinAction_neg_pair (p : SpinPair) (q : ℍ) :
    spinAction (-p.1, -p.2) q = spinAction p q := by
  simp [spinAction, inv_coe_eq_star]

theorem continuous_spinAction : Continuous (fun pq : SpinPair × ℍ => spinAction pq.1 pq.2) := by
  simp only [spinAction, inv_coe_eq_star]
  fun_prop

theorem axialAction_one (θ : ℝ) : spinAction (axialUnit θ, axialUnit θ) 1 = 1 := by
  simp [spinAction, inv_coe_eq_star, Quaternion.self_mul_star, Quaternion.normSq_eq_norm_mul_self,
    mem_sphere_zero_iff_norm.mp (axialUnit θ).property]

theorem axialAction_axisI (θ : ℝ) : spinAction (axialUnit θ, axialUnit θ) axisI = axisI := by
  have h := Real.sin_sq_add_cos_sq θ
  rw [spinAction, inv_coe_eq_star]
  ext <;> simp [axialUnit, axisI] <;> nlinarith

theorem axialAction_axisJ (θ : ℝ) :
    spinAction (axialUnit θ, axialUnit θ) axisJ =
      Real.cos (2 * θ) • axisJ + Real.sin (2 * θ) • axisK := by
  have h := Real.sin_sq_add_cos_sq θ
  rw [spinAction, inv_coe_eq_star]
  ext <;> simp [axialUnit, axisJ, axisK, Real.cos_two_mul, Real.sin_two_mul, smul_eq_mul] <;>
    nlinarith

theorem axialAction_axisK (θ : ℝ) :
    spinAction (axialUnit θ, axialUnit θ) axisK =
      -Real.sin (2 * θ) • axisJ + Real.cos (2 * θ) • axisK := by
  have h := Real.sin_sq_add_cos_sq θ
  rw [spinAction, inv_coe_eq_star]
  ext <;> simp [axialUnit, axisJ, axisK, Real.cos_two_mul, Real.sin_two_mul, smul_eq_mul] <;>
    nlinarith

/-- The induced rotation fixes the first two frame vectors and passes from
`j` toward `k` at angular rate `2π`. -/
theorem fullTurnLift_action (t : I) :
    spinAction (fullTurnLift t) 1 = 1 ∧
    spinAction (fullTurnLift t) axisI = axisI ∧
    spinAction (fullTurnLift t) axisJ =
      Real.cos (2 * Real.pi * t) • axisJ + Real.sin (2 * Real.pi * t) • axisK ∧
    spinAction (fullTurnLift t) axisK =
      -Real.sin (2 * Real.pi * t) • axisJ + Real.cos (2 * Real.pi * t) • axisK := by
  rw [mul_assoc]
  exact ⟨axialAction_one _, axialAction_axisI _, axialAction_axisJ _, axialAction_axisK _⟩

/-- The two endpoints are distinct lifts of the same action. -/
theorem fullTurnLift_opposite_endpoints :
    fullTurnLift 0 ≠ fullTurnLift 1 ∧
    ∀ q, spinAction (fullTurnLift 0) q = spinAction (fullTurnLift 1) q := by
  rw [Path.source, Path.target]
  constructor
  · intro h
    have h' := congrArg (fun p : SpinPair => (p.1 : ℍ).re) h
    have h'' : (1 : ℝ) = -1 := h'
    linarith
  · intro q
    exact (spinAction_neg_pair 1 q).symm

theorem spinAction_mul (p r : SpinPair) (q : ℍ) :
    spinAction (p * r) q = spinAction p (spinAction r q) := by
  simp [spinAction, mul_inv_rev, mul_assoc]

private theorem unit_ne_zero (u : UnitQuaternion) : (u : ℍ) ≠ 0 := by
  intro hu
  simpa [hu] using mem_sphere_zero_iff_norm.mp u.property

/-- The action as a homomorphism into permutations of the underlying quaternions. -/
def spinPerm : SpinPair →* Equiv.Perm ℍ where
  toFun p := {
    toFun := spinAction p
    invFun := spinAction p⁻¹
    left_inv q := by rw [← spinAction_mul, inv_mul_cancel, spinAction_one]
    right_inv q := by rw [← spinAction_mul, mul_inv_cancel, spinAction_one] }
  map_one' := Equiv.ext spinAction_one
  map_mul' p r := Equiv.ext (spinAction_mul p r)

private theorem diagonal_of_spinAction_eq_id {p : SpinPair} (h : ∀ q, spinAction p q = q) :
    p.1 = p.2 := by
  have h1 := congrArg (fun q : ℍ => q * (p.2 : ℍ)) (h 1)
  simp only [spinAction, mul_one, mul_assoc, inv_mul_cancel₀ (unit_ne_zero p.2), one_mul] at h1
  exact Subtype.ext h1

private theorem real_of_diagonal_action_eq_id {u : UnitQuaternion}
    (h : ∀ q, spinAction (u, u) q = q) : (u : ℍ) = ((u : ℍ).re : ℍ) := by
  have hComm q : (u : ℍ) * q = q * (u : ℍ) := by
    have hq := congrArg (fun x : ℍ => x * (u : ℍ)) (h q)
    simpa only [spinAction, mul_assoc, inv_mul_cancel₀ (unit_ne_zero u), mul_one] using hq
  have hiJ := congrArg (fun q : ℍ => q.imK) (hComm axisI)
  have hiK := congrArg (fun q : ℍ => q.imJ) (hComm axisI)
  have hjI := congrArg (fun q : ℍ => q.imK) (hComm axisJ)
  simp [axisI, axisJ] at hiJ hiK hjI
  ext
  · simp
  · change (u : ℍ).imI = 0
    linarith
  · change (u : ℍ).imJ = 0
    linarith
  · change (u : ℍ).imK = 0
    linarith

/-- Simultaneous sign is the whole kernel of the quaternion action. -/
theorem spinPerm_ker_eq :
    (spinPerm.ker : Set SpinPair) = {1, (-(1 : UnitQuaternion), -(1 : UnitQuaternion))} := by
  ext p
  constructor
  · intro hp
    have h q : spinAction p q = q := Equiv.congr_fun hp q
    obtain ⟨u, v⟩ := p
    have huv : u = v := diagonal_of_spinAction_eq_id h
    subst v
    have hu := real_of_diagonal_action_eq_id h
    have hnorm := mem_sphere_zero_iff_norm.mp u.property
    nth_rw 1 [hu] at hnorm
    rw [Quaternion.norm_coe, Real.norm_eq_abs] at hnorm
    rcases abs_eq (show (0 : ℝ) ≤ 1 by norm_num) |>.mp hnorm with hpos | hneg
    · have heq : u = 1 := Subtype.ext (by rw [hu, hpos, Quaternion.coe_one]; rfl)
      simp [heq]
    · have heq : u = -(1 : UnitQuaternion) := Subtype.ext
        (by rw [hu, hneg, Quaternion.coe_neg, Quaternion.coe_one]; rfl)
      simp [heq]
  · intro h
    rcases mem_insert_iff.mp h with rfl | h
    · exact map_one spinPerm
    · have heq : p = (-(1 : UnitQuaternion), -(1 : UnitQuaternion)) := mem_singleton_iff.mp h
      subst p
      exact Equiv.ext fun q => (spinAction_neg_pair 1 q).trans (spinAction_one q)

/-- The space of actions realized by unit quaternion pairs, with its action
topology inherited from pointwise evaluation on `ℍ`. -/
abbrev SpinRotation := Set.range spinAction

/-- The quaternionic rotation projection. -/
def rotationProjection (p : SpinPair) : SpinRotation := ⟨spinAction p, ⟨p, rfl⟩⟩

private theorem continuous_spinAction_curried : Continuous (spinAction : SpinPair → ℍ → ℍ) := by
  have h (q : ℍ) : Continuous (fun p : SpinPair => spinAction p q) := by
    simp only [spinAction, inv_coe_eq_star]
    have h₁ : Continuous (fun p : SpinPair => (p.1 : ℍ)) :=
      continuous_subtype_val.comp continuous_fst
    have h₂ : Continuous (fun p : SpinPair => star (p.2 : ℍ)) :=
      (continuous_subtype_val.comp (continuous_snd : Continuous (Prod.snd : SpinPair → UnitQuaternion))).star
    exact (h₁.mul_const q).mul h₂
  exact @continuous_pi SpinPair ℍ (fun _ => ℍ) inferInstance (fun _ => inferInstance) spinAction h

theorem continuous_rotationProjection : Continuous rotationProjection :=
  continuous_spinAction_curried.rangeFactorization

theorem rotationProjection_surjective : Function.Surjective rotationProjection := by
  rintro ⟨f, p, rfl⟩
  exact ⟨p, rfl⟩

theorem isQuotientCoveringMap_rotationProjection :
    IsQuotientCoveringMap rotationProjection spinPerm.ker := by
  have hQ := IsQuotientMap.of_surjective_continuous rotationProjection_surjective
    continuous_rotationProjection
  apply hQ.isQuotientCoveringMap_of_subgroup spinPerm.ker
  · rw [spinPerm_ker_eq]
    exact (Set.finite_singleton _).insert _ |>.isDiscrete
  · intro p r
    have hpr : rotationProjection p = rotationProjection r ↔ spinPerm p = spinPerm r := by
      constructor
      · intro h
        exact Equiv.ext (congrFun (congrArg Subtype.val h))
      · intro h
        exact Subtype.ext (funext (Equiv.congr_fun h))
    rw [hpr, eq_comm, ← mul_inv_eq_one, ← map_inv, ← map_mul]
    rfl

theorem isCoveringMap_rotationProjection : IsCoveringMap rotationProjection :=
  isQuotientCoveringMap_rotationProjection.isCoveringMap

theorem twoSheets_rotationProjection (g : SpinRotation) :
    Nat.card (rotationProjection ⁻¹' {g}) = 2 := by
  obtain ⟨p, rfl⟩ := rotationProjection_surjective g
  have h := Nat.card_congr
    (isQuotientCoveringMap_rotationProjection.fiberEquivGroup (x := rotationProjection p) ⟨p, rfl⟩)
  rw [h]
  exact Nat.card_eq_two_iff.mpr ⟨⟨1, spinPerm.ker.one_mem⟩,
    ⟨(-(1 : UnitQuaternion), -(1 : UnitQuaternion)), by rw [← SetLike.mem_coe, spinPerm_ker_eq]; simp⟩,
    by
      intro he
      have hh := congrArg (fun p : spinPerm.ker => ((p.1.1 : UnitQuaternion) : ℍ).re) he
      have : (1 : ℝ) = -1 := hh
      linarith,
    by
      ext u
      have hu : u.val ∈ ({1, (-(1 : UnitQuaternion), -(1 : UnitQuaternion))} : Set SpinPair) :=
        spinPerm_ker_eq ▸ u.property
      simp only [Set.mem_univ, iff_true, Set.mem_insert_iff, Set.mem_singleton_iff]
      rcases mem_insert_iff.mp hu with hpos | hneg
      · exact Or.inl (Subtype.ext (show u.val = (1 : SpinPair) from hpos))
      · exact Or.inr (Subtype.ext (show u.val = _ from mem_singleton_iff.mp hneg))⟩

/-- The model loop induced by the full turn and based at the identity rotation. -/
def fullTurn : Path (rotationProjection 1) (rotationProjection 1) :=
  (fullTurnLift.map continuous_rotationProjection).cast rfl
    (Subtype.ext (funext fun q => (spinAction_neg_pair 1 q).symm))

/-- The actual lifted monodromy takes the positive diagonal unit to the
negative diagonal unit in the quaternionic cover. -/
theorem fullTurn_monodromy :
    isCoveringMap_rotationProjection.monodromy (Path.Homotopic.Quotient.mk fullTurn)
      ⟨1, mem_singleton_iff.mpr rfl⟩ =
    ⟨(-(1 : UnitQuaternion), -(1 : UnitQuaternion)),
      mem_singleton_iff.mpr (Subtype.ext (funext (spinAction_neg_pair 1)))⟩ := by
  apply isCoveringMap_rotationProjection.monodromy_eq_of_map_eq
    (Path.Homotopic.Quotient.mk fullTurnLift)
  rw [← Path.Homotopic.Quotient.mk_map]
  change Path.Homotopic.Quotient.mk _ = Path.Homotopic.Quotient.mk (fullTurn.cast _ _)
  apply congrArg Path.Homotopic.Quotient.mk
  apply Path.ext
  change (fun t : I => rotationProjection (fullTurnLift t)) =
    (fun t : I => rotationProjection (fullTurnLift t))
  rfl

/-- The projected full turn is a nontrivial based homotopy class. -/
theorem fullTurn_class_ne_one :
    FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk fullTurn) ≠ 1 := by
  intro h
  change Path.Homotopic.Quotient.mk fullTurn = Path.Homotopic.Quotient.refl _ at h
  have hm := fullTurn_monodromy
  rw [h, isCoveringMap_rotationProjection.monodromy_refl] at hm
  have heq := congrArg Subtype.val hm
  exact fullTurnLift_opposite_endpoints.1 (by simpa only [Path.source, Path.target, id_eq] using heq)

/-- The source sphere is the Euclidean three-sphere in quaternion coordinates. -/
def unitQuaternionHomeomorphSphereThree : UnitQuaternion ≃ₜ DifferentialGeometry.Topology.SphereThree :=
  Quaternion.linearIsometryEquivTuple.toHomeomorph.subtype (fun x => by
    simp only [mem_sphere_zero_iff_norm]
    exact (Quaternion.linearIsometryEquivTuple.norm_map x).symm ▸ Iff.rfl)

theorem spinPair_simplyConnected : SimplyConnectedSpace SpinPair := by
  let : SimplyConnectedSpace UnitQuaternion :=
    unitQuaternionHomeomorphSphereThree.toHomotopyEquiv.simplyConnectedSpace
  refine simply_connected_iff_loops_nullhomotopic.mpr ⟨inferInstance, ?_⟩
  rintro ⟨x, y⟩ γ
  exact (Path.Homotopic.Quotient.eq).mp
    ((DifferentialGeometry.Topology.fundamentalGroupProdEquiv x y).injective
      (Subsingleton.elim
        (DifferentialGeometry.Topology.fundamentalGroupProdEquiv x y
          (FundamentalGroup.fromPath ⟦γ⟧))
        (DifferentialGeometry.Topology.fundamentalGroupProdEquiv x y
          (FundamentalGroup.fromPath ⟦Path.refl (x, y)⟧))))

theorem natCard_fundamentalGroup_spinRotation (g : SpinRotation) :
    Nat.card (FundamentalGroup SpinRotation g) = 2 := by
  let := spinPair_simplyConnected
  obtain ⟨p, rfl⟩ := rotationProjection_surjective g
  let e : rotationProjection ⁻¹' {rotationProjection p} := ⟨p, rfl⟩
  let h := isQuotientCoveringMap_rotationProjection
  let eqv := (h.fundamentalGroupEquiv e).toEquiv.trans
    (MulOpposite.opEquiv.symm.trans (h.fiberEquivGroup e).symm)
  exact (Nat.card_congr eqv).trans (twoSheets_rotationProjection _)

/-- The full turn is the unique nonidentity class of the rotation group. -/
theorem fundamentalGroup_eq_one_or_fullTurn
    (g : FundamentalGroup SpinRotation (rotationProjection 1)) :
    g = 1 ∨ g = FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk fullTurn) := by
  obtain ⟨x, y, _, huniv⟩ := Nat.card_eq_two_iff.mp (natCard_fundamentalGroup_spinRotation _)
  have dichotomy (h : FundamentalGroup SpinRotation (rotationProjection 1)) : h = x ∨ h = y := by
    have hm : h ∈ ({x, y} : Set (FundamentalGroup SpinRotation (rotationProjection 1))) :=
      huniv ▸ mem_univ h
    simpa only [mem_insert_iff, mem_singleton_iff] using hm
  have hneq := fullTurn_class_ne_one
  rcases dichotomy 1 with hone | hone <;>
    rcases dichotomy (FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk fullTurn)) with ht | ht
  · exact (hneq (ht.trans hone.symm)).elim
  · exact (dichotomy g).imp (·.trans hone.symm) (·.trans ht.symm)
  · exact (dichotomy g).symm.imp (·.trans hone.symm) (·.trans ht.symm)
  · exact (hneq (ht.trans hone.symm)).elim

private def hyperplaneReflection (u : ℍ) : ℍ ≃ₗᵢ[ℝ] ℍ :=
  (ℝ ∙ u)ᗮ.reflection

private theorem hyperplaneReflection_unit_eq {u : ℍ} (hu : ‖u‖ = 1) (q : ℍ) :
    hyperplaneReflection u q = SmoothPoincare.QAF.quaternionReflection u q := by
  rw [hyperplaneReflection, reflection_orthogonal_apply, reflection_singleton_apply,
    SmoothPoincare.QAF.quaternionReflection_eq_householder hu]
  simp only [hu, RCLike.ofReal_real_eq_id, id_eq, one_pow, div_one, two_smul ℕ,
    two_mul, add_smul]
  abel

private theorem hyperplaneReflection_det (u : ℍ) (hu : u ≠ 0) :
    LinearMap.det (hyperplaneReflection u).toLinearMap = -1 := by
  rw [hyperplaneReflection, det_reflection, orthogonal_orthogonal, finrank_span_singleton hu, pow_one]

private theorem hyperplaneReflection_zero : hyperplaneReflection 0 = 1 := by
  apply LinearIsometryEquiv.ext
  intro q
  change (ℝ ∙ (0 : ℍ))ᗮ.reflection q = q
  apply reflection_mem_subspace_eq_self
  simp [span_singleton_eq_bot.mpr (rfl : (0 : ℍ) = 0)]

private def unitNormal (u : ℍ) (hu : u ≠ 0) : UnitQuaternion :=
  ⟨‖u‖⁻¹ • u, mem_sphere_zero_iff_norm.mpr (by
    rw [norm_smul, Real.norm_of_nonneg (by positivity), inv_mul_cancel₀ (norm_ne_zero_iff.mpr hu)])⟩

private theorem hyperplaneReflection_eq_unitNormal {u : ℍ} (hu : u ≠ 0) :
    hyperplaneReflection u = hyperplaneReflection (unitNormal u hu : ℍ) := by
  unfold hyperplaneReflection
  change (ℝ ∙ u)ᗮ.reflection = (ℝ ∙ (‖u‖⁻¹ • u))ᗮ.reflection
  have hspan : ℝ ∙ (‖u‖⁻¹ • u) = ℝ ∙ u :=
    span_singleton_smul_eq (isUnit_iff_ne_zero.mpr (inv_ne_zero (norm_ne_zero_iff.mpr hu))) u
  exact congrArg (fun S : Submodule ℝ ℍ => Sᗮ.reflection) hspan.symm

private theorem reflectionPair_exists_spinAction (u v : ℍ) (hu : u ≠ 0) (hv : v ≠ 0) :
    ∃ p : SpinPair, ∀ q, spinAction p q = hyperplaneReflection u (hyperplaneReflection v q) := by
  let a := unitNormal u hu
  let b := unitNormal v hv
  have na := mem_sphere_zero_iff_norm.mp a.property
  have nb := mem_sphere_zero_iff_norm.mp b.property
  let p : SpinPair :=
    (⟨(a : ℍ) * star (b : ℍ), mem_sphere_zero_iff_norm.mpr (by simp [norm_mul, na, nb])⟩,
     ⟨star (a : ℍ) * (b : ℍ), mem_sphere_zero_iff_norm.mpr (by simp [norm_mul, na, nb])⟩)
  refine ⟨p, fun q => ?_⟩
  rw [hyperplaneReflection_eq_unitNormal hu, hyperplaneReflection_eq_unitNormal hv,
    hyperplaneReflection_unit_eq nb, hyperplaneReflection_unit_eq na, spinAction, inv_coe_eq_star]
  simp only [p, a, b, SmoothPoincare.QAF.quaternionReflection, star_mul, star_neg, star_star,
    mul_neg, neg_mul, neg_neg, mul_assoc]

attribute [local instance] Classical.propDecidable in
private theorem reflectionProduct_remove_zero (l : List ℍ) :
    ((l.filter (fun u => decide (u ≠ 0))).map hyperplaneReflection).prod =
      (l.map hyperplaneReflection).prod := by
  classical
  induction l with
  | nil => rfl
  | cons u l ih =>
    by_cases hu : u = 0
    · have hb : ¬(decide (u ≠ 0) = true) := by simp [hu]
      rw [List.filter_cons_of_neg (p := fun w : ℍ => decide (w ≠ 0)) hb]
      simp only [List.map_cons, List.prod_cons, hu, hyperplaneReflection_zero, one_mul, ih]
    · have hb : decide (u ≠ 0) = true := by simp [hu]
      rw [List.filter_cons_of_pos (p := fun w : ℍ => decide (w ≠ 0)) hb]
      simp only [List.map_cons, List.prod_cons, ih]

private theorem det_mul_isometry (f g : ℍ ≃ₗᵢ[ℝ] ℍ) :
    LinearMap.det (f * g).toLinearMap = LinearMap.det f.toLinearMap * LinearMap.det g.toLinearMap :=
  map_mul LinearMap.det f.toLinearMap g.toLinearMap

private theorem reflectionProduct_exists_spinAction (l : List ℍ)
    (hne : ∀ u ∈ l, u ≠ 0)
    (hpos : 0 < LinearMap.det ((l.map hyperplaneReflection).prod).toLinearMap) :
    ∃ p : SpinPair, ∀ q, spinAction p q = (l.map hyperplaneReflection).prod q := by
  induction l using List.twoStepInduction with
  | nil => exact ⟨1, spinAction_one⟩
  | singleton u =>
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one,
      hyperplaneReflection_det u (hne u (by simp))] at hpos
    norm_num at hpos
  | cons_cons u v l ih _ =>
    have hu : u ≠ 0 := hne u (by simp)
    have hv : v ≠ 0 := hne v (by simp)
    have hl : ∀ w ∈ l, w ≠ 0 := fun w hw => hne w (by simp [hw])
    simp only [List.map_cons, List.prod_cons, det_mul_isometry, hyperplaneReflection_det u hu,
      hyperplaneReflection_det v hv, neg_mul, one_mul, neg_neg] at hpos
    obtain ⟨p, hp⟩ := reflectionPair_exists_spinAction u v hu hv
    obtain ⟨r, hr⟩ := ih hl hpos
    refine ⟨p * r, fun q => ?_⟩
    rw [spinAction_mul, hp, hr]
    rfl

/-- Every orientation-preserving Euclidean linear isometry of quaternions is
given by a unit left and right factor. Cartan–Dieudonné reduces the construction
to pairs of hyperplane reflections. -/
theorem exists_spinAction_eq_of_det_pos (L : ℍ ≃ₗᵢ[ℝ] ℍ)
    (hpos : 0 < LinearMap.det L.toLinearMap) :
    ∃ p : SpinPair, ∀ q, spinAction p q = L q := by
  classical
  obtain ⟨l, _, hl⟩ := L.reflections_generate_dim
  have hprod : ((l.filter (fun u => decide (u ≠ 0))).map hyperplaneReflection).prod = L :=
    (reflectionProduct_remove_zero l).trans hl.symm
  obtain ⟨p, hp⟩ := reflectionProduct_exists_spinAction (l.filter (fun u => decide (u ≠ 0)))
    (fun u hu => of_decide_eq_true (List.mem_filter.mp hu).2) (hprod ▸ hpos)
  exact ⟨p, fun q => (hp q).trans (congrArg (fun L : ℍ ≃ₗᵢ[ℝ] ℍ => L q) hprod)⟩

/-- The action as a continuous real linear map. -/
def spinLinearMap (p : SpinPair) : ℍ →L[ℝ] ℍ :=
  ContinuousLinearMap.mulLeftRight ℝ ℍ (p.1 : ℍ) (star (p.2 : ℍ))

theorem spinLinearMap_apply (p : SpinPair) (q : ℍ) : spinLinearMap p q = spinAction p q := by
  simp [spinLinearMap, spinAction, inv_coe_eq_star]

theorem continuous_spinLinearMap : Continuous spinLinearMap := by
  have h₁ : Continuous (fun p : SpinPair => (p.1 : ℍ)) := continuous_subtype_val.comp continuous_fst
  have h₂ : Continuous (fun p : SpinPair => (p.2 : ℍ)) := continuous_subtype_val.comp continuous_snd
  exact ((ContinuousLinearMap.mulLeftRight ℝ ℍ).continuous.comp h₁).clm_apply h₂.star

/-- The action of each pair is a Euclidean linear isometry. -/
def spinIsometry (p : SpinPair) : ℍ ≃ₗᵢ[ℝ] ℍ where
  toLinearEquiv := LinearEquiv.ofBijective (spinLinearMap p).toLinearMap (by
    have h : (spinLinearMap p : ℍ → ℍ) = spinPerm p := funext (spinLinearMap_apply p)
    exact h ▸ (spinPerm p).bijective)
  norm_map' q := by
    change ‖spinLinearMap p q‖ = ‖q‖
    rw [spinLinearMap_apply, spinAction_norm]

theorem spinIsometry_apply (p : SpinPair) (q : ℍ) : spinIsometry p q = spinAction p q :=
  spinLinearMap_apply p q

/-- Every quaternionic pair acts by an orientation-preserving isometry. -/
theorem spinIsometry_det_pos (p : SpinPair) : 0 < LinearMap.det (spinIsometry p).toLinearMap := by
  let : SimplyConnectedSpace SpinPair := spinPair_simplyConnected
  let d := fun p : SpinPair => (spinLinearMap p).det
  have hcont : Continuous d := ContinuousLinearMap.continuous_det.comp continuous_spinLinearMap
  have hne (p : SpinPair) : d p ≠ 0 := by
    intro hz
    exact (LinearMap.det_eq_zero_iff_ker_ne_bot.mp hz)
      (LinearMap.ker_eq_bot.mpr (spinIsometry p).injective)
  have hOne : spinLinearMap 1 = ContinuousLinearMap.id ℝ ℍ :=
    ContinuousLinearMap.ext (fun q => (spinLinearMap_apply 1 q).trans (spinAction_one q))
  have h1 : d 1 = 1 := by
    change (spinLinearMap 1).det = _
    rw [hOne]
    exact LinearMap.det_id
  by_contra! hp
  change d p ≤ 0 at hp
  have hpc : IsPreconnected (d '' (univ : Set SpinPair)) :=
    isPreconnected_univ.image d hcont.continuousOn
  have hm : 0 ∈ d '' (univ : Set SpinPair) := hpc.Icc_subset
    (mem_image_of_mem d (mem_univ p)) (h1 ▸ mem_image_of_mem d (mem_univ (1 : SpinPair)))
    ⟨hp, zero_le_one⟩
  obtain ⟨q, _, hq⟩ := hm
  exact hne q hq

end SmoothPoincare.Master3.SpinFour
