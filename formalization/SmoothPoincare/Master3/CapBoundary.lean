import SmoothPoincare.Master3.CapFrame
import SmoothPoincare.Master3.NormalFrameTurn
import SmoothPoincare.Master3.SpinFourTurn
import DifferentialGeometry.Topology.FundamentalGroup.CircleLoopGenerator

/-! # The bounding spin cover in the global cap frame

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex.
The spin cover in the transverse-first cap trivialization is the product
with the quaternionic spin projection. At the north pole the disk
frame rotates in j,k, with the other two columns fixed. The meridian
criterion is evaluated on the actual moving frame.
-/
set_option autoImplicit false
noncomputable section
open DifferentialGeometry.Topology Topology Set
open scoped Quaternion ContinuousMap unitInterval
namespace SmoothPoincare.Master3.Cap
open SpinFour

private abbrev idRot := rotationProjection 1
private abbrev Grot := FundamentalGroup SpinRotation idRot

/-- The full turn used in the normal tube realizes the positive generator
in the winding-number convention used for the two product controls. -/
theorem winding_normalTurn :
    fundamentalGroupCircleEquivInt (FundamentalGroup.fromPath ⟦normalTurnCirclePath⟧) =
      Multiplicative.ofAdd (1 : ℤ) := by
  let e := AddCircle.homeomorphCircle (one_ne_zero : (1 : ℝ) ≠ 0)
  have h₀ : e 0 = 1 := by simp [e, AddCircle.homeomorphCircle_apply]
  let E := fundamentalGroupMulEquivOfHomotopyEquiv e.toHomotopyEquiv 0 1 h₀
  let g := FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk circleGeneratorPath)
  have he : E g = FundamentalGroup.fromPath ⟦normalTurnCirclePath⟧ := by
    change FundamentalGroup.mapOfEq _ h₀ g = _
    exact (FundamentalGroup.mapOfEq_apply _ h₀ g).trans (show _ = _ from by
      apply congrArg Path.Homotopic.Quotient.mk
      apply Path.ext
      funext t
      change e ((t : ℝ) : AddCircle (1 : ℝ)) = Circle.exp (2 * Real.pi * (t : ℝ))
      simp [e, AddCircle.homeomorphCircle_apply, AddCircle.toCircle_apply_mk])
  change fundamentalGroupUnitAddCircleEquivInt (E.symm _) = _
  rw [← he, E.symm_apply_apply]
  apply intEquivZMultiplesOne.toMultiplicative.injective
  change intEquivZMultiplesOne.toMultiplicative (intEquivZMultiplesOne.toMultiplicative.symm _) = _
  rw [MulEquiv.apply_symm_apply]
  change (circleQuotientCovering.fundamentalGroupToMulOpposite circleFiberZero g).unop = _
  rw [show circleQuotientCovering.fundamentalGroupToMulOpposite circleFiberZero g = _ from
    fundamentalGroupToMulOpposite_circleGeneratorPath]
  apply Multiplicative.toAdd.injective
  exact Subtype.ext (Int.cast_one.symm)

def coreMeridian (p : SphereTwo) : Path ((1 : Circle), p) (1, p) :=
  normalTurnCirclePath.prod (Path.refl p)

theorem coreMeridian_class (p : SphereTwo) :
    FundamentalGroup.fromPath ⟦coreMeridian p⟧ = circleFactorClass p := by
  apply (fundamentalGroupProdEquiv _ _).injective
  rw [circleFactorClass, MulEquiv.apply_symm_apply]
  apply Prod.ext
  · change FundamentalGroup.fromPath ⟦normalTurnCirclePath⟧ = _
    exact fundamentalGroupCircleEquivInt.eq_symm_apply.mpr winding_normalTurn
  · rfl

/-- Boundary frame loop. At the north pole its rotating columns are the
outward unit radius and the positively oriented tangent. -/
def framedMeridian (p : SphereTwo) : Path (((1 : Circle), p), idRot) ((1, p), idRot) :=
  (coreMeridian p).prod fullTurn

/-- On the north meridian the actual outward radius and positive tangent,
written in the cap trivialization, are the two rotating quaternion columns. -/
theorem framedMeridian_north_columns (t : I) :
    let z := normalTurnCirclePath t
    ((framedMeridian north t).2).1 axisJ = frameCoordinates north ((meridianColumns z).1, 0) ∧
    ((framedMeridian north t).2).1 axisK = frameCoordinates north ((meridianColumns z).2, 0) := by
  obtain ⟨_, _, hj, hk⟩ := fullTurnLift_action t
  change spinAction (fullTurnLift t) axisJ = _ ∧ spinAction (fullTurnLift t) axisK = _
  rw [hj, hk, frameCoordinates_north_disk, frameCoordinates_north_disk]
  have hre : ((normalTurnCirclePath t : Circle) : ℂ).re = Real.cos (2 * Real.pi * t) :=
    Complex.exp_ofReal_mul_I_re _
  have him : ((normalTurnCirclePath t : Circle) : ℂ).im = Real.sin (2 * Real.pi * t) :=
    Complex.exp_ofReal_mul_I_im _
  constructor <;> ext <;> simp [meridianColumns, axisJ, axisK, Complex.mul_re, Complex.mul_im, hre, him]

/-- The product spin cover in the global cap frame, including the belt. -/
def projection : Body × SpinPair → Body × SpinRotation := Prod.map id rotationProjection

theorem projection_covering : IsCoveringMap projection :=
  productCover isCoveringMap_rotationProjection

private theorem product_twoSheets {X : Type*} (x : X × SpinRotation) :
    Nat.card ((Prod.map (id : X → X) rotationProjection) ⁻¹' {x}) = 2 := by
  let e : ((Prod.map (id : X → X) rotationProjection) ⁻¹' {x}) ≃ (rotationProjection ⁻¹' {x.2}) := {
    toFun u := ⟨u.1.2, congrArg Prod.snd u.2⟩
    invFun u := ⟨(x.1, u.1), Prod.ext rfl u.2⟩
    left_inv u := Subtype.ext (Prod.ext (congrArg Prod.fst u.2).symm rfl)
    right_inv _ := rfl }
  exact (Nat.card_congr e).trans (twoSheets_rotationProjection _)

theorem projection_twoSheets (x : Body × SpinRotation) :
    Nat.card (projection ⁻¹' {x}) = 2 := product_twoSheets x

/-- Smooth boundary inclusion in product frame coordinates. -/
def frameInclusion : C(Boundary × SpinRotation, Body × SpinRotation) :=
  inclusion.prodMap (.id SpinRotation)

/-- The cap spin exchanges the two lifts of the explicitly framed meridian. -/
theorem framedMeridian_transport (p : SphereTwo) :
    (projection_covering.monodromy (Path.Homotopic.Quotient.mk
      ((framedMeridian p).map frameInclusion.continuous)) ⟨(inclusion (1, p), 1), rfl⟩).1.2 =
      (-(1 : UnitQuaternion), -(1 : UnitQuaternion)) := by
  let b := inclusion (1, p)
  let u : projection ⁻¹' {(b, idRot)} := ⟨(b, (1 : SpinPair)), rfl⟩
  let v : projection ⁻¹' {(b, idRot)} := ⟨(b, (-(1 : UnitQuaternion), -(1 : UnitQuaternion))), by
    change (b, rotationProjection _) = (b, idRot)
    exact Prod.ext rfl (Subtype.ext (funext (spinAction_neg_pair 1)))⟩
  suffices h : projection_covering.monodromy
      (Path.Homotopic.Quotient.mk ((framedMeridian p).map frameInclusion.continuous)) u = v from
    congrArg (fun w => w.1.2) h
  let L := ((coreMeridian p).map inclusion.continuous).prod fullTurnLift
  apply projection_covering.monodromy_eq_of_map_eq (Path.Homotopic.Quotient.mk L)
  rfl

/-- The restriction of the product spin projection to the full cap boundary. -/
def boundaryProjection : Boundary × SpinPair → Boundary × SpinRotation := Prod.map id rotationProjection

theorem boundaryProjection_covering : IsCoveringMap boundaryProjection :=
  productCover isCoveringMap_rotationProjection

theorem boundaryProjection_twoSheets (x : Boundary × SpinRotation) :
    Nat.card (boundaryProjection ⁻¹' {x}) = 2 := product_twoSheets x

/-- Over the boundary the product projection is exactly the pullback of the cap cover. -/
def boundaryPullback :
    Boundary × SpinPair ≃ₜ {w : (Boundary × SpinRotation) × (Body × SpinPair) //
      frameInclusion w.1 = projection w.2} where
  toFun w := ⟨(boundaryProjection w, inclusion w.1, w.2), rfl⟩
  invFun w := (w.1.1.1, w.1.2.2)
  left_inv _ := rfl
  right_inv w := by
    obtain ⟨⟨⟨x,r⟩,⟨y,u⟩⟩,h⟩ := w
    change (inclusion x, r) = (y, rotationProjection u) at h
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj h
    rfl
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact boundaryProjection_covering.continuous.prodMk
      ((inclusion.continuous.comp continuous_fst).prodMk continuous_snd)
  continuous_invFun := ((continuous_fst.comp continuous_fst).comp continuous_subtype_val).prodMk
    ((continuous_snd.comp continuous_snd).comp continuous_subtype_val)

def verticalClass (p : SphereTwo) : FundamentalGroup (Boundary × SpinRotation) ((1, p), idRot) :=
  FundamentalGroup.fromPath ⟦(Path.refl ((1 : Circle), p)).prod fullTurn⟧

private theorem boundaryProjection_moves (p : SphereTwo) (c : Path ((1 : Circle), p) (1, p)) :
    boundaryProjection_covering.monodromy ⟦c.prod fullTurn⟧
      (⟨((1, p), 1), rfl⟩ : boundaryProjection ⁻¹' {((1, p), idRot)}) ≠ ⟨((1, p), 1), rfl⟩ := by
  let b : Boundary := (1, p)
  let u : boundaryProjection ⁻¹' {(b, idRot)} := ⟨(b, (1 : SpinPair)), rfl⟩
  let v : boundaryProjection ⁻¹' {(b, idRot)} := ⟨(b, (-(1 : UnitQuaternion), -(1 : UnitQuaternion))), by
    change (b, rotationProjection _) = (b, idRot)
    exact Prod.ext rfl (Subtype.ext (funext (spinAction_neg_pair 1)))⟩
  have hm : boundaryProjection_covering.monodromy ⟦c.prod fullTurn⟧ u = v := by
    apply boundaryProjection_covering.monodromy_eq_of_map_eq (Path.Homotopic.Quotient.mk (c.prod fullTurnLift))
    rfl
  intro h
  have he := congrArg (fun w : boundaryProjection ⁻¹' {(b, idRot)} => w.1.2) (h.symm.trans hm)
  exact fullTurnLift_opposite_endpoints.1 ((fullTurnLift.source.trans he).trans fullTurnLift.target.symm)

theorem boundaryProjection_vertical_moves (p : SphereTwo) :
    boundaryProjection_covering.monodromy (verticalClass p)
      (⟨((1, p), 1), rfl⟩ : boundaryProjection ⁻¹' {((1, p), idRot)}) ≠ ⟨((1, p), 1), rfl⟩ :=
  boundaryProjection_moves p (Path.refl _)

theorem boundaryProjection_meridian_moves (p : SphereTwo) :
    boundaryProjection_covering.monodromy ⟦framedMeridian p⟧
      (⟨((1, p), 1), rfl⟩ : boundaryProjection ⁻¹' {((1, p), idRot)}) ≠ ⟨((1, p), 1), rfl⟩ :=
  boundaryProjection_moves p (coreMeridian p)

/-- Two boundary frame characters agree if they agree on the fibre turn
and on the same turn taken along the positive meridian. -/
theorem boundaryCharacter_ext (p : SphereTwo)
    (χ ψ : SpinCharacter (Boundary × SpinRotation) ((1, p), idRot))
    (hv : χ (verticalClass p) = ψ (verticalClass p))
    (hm : χ (FundamentalGroup.fromPath ⟦framedMeridian p⟧) =
      ψ (FundamentalGroup.fromPath ⟦framedMeridian p⟧)) : χ = ψ := by
  let e := fundamentalGroupProdEquiv ((1 : Circle), p) idRot
  let r : Grot := FundamentalGroup.fromPath ⟦fullTurn⟧
  let c := circleFactorClass p
  let i := e.symm.toMonoidHom.comp (MonoidHom.inl (FundamentalGroup Boundary (1, p)) Grot)
  let j := e.symm.toMonoidHom.comp (MonoidHom.inr (FundamentalGroup Boundary (1, p)) Grot)
  have hsplit (a b) : e.symm (a,b) = i a * j b := by
    change e.symm (a,b) = e.symm (a,1) * e.symm (1,b)
    rw [← map_mul]
    simp
  have hj : χ (j r) = ψ (j r) := by
    change χ (e.symm (1,r)) = ψ (e.symm (1,r))
    rw [fundamentalGroupProdEquiv_symm_apply]
    exact hv
  have hcr : χ (e.symm (c,r)) = ψ (e.symm (c,r)) := by
    dsimp only [e, c]
    rw [← coreMeridian_class, fundamentalGroupProdEquiv_symm_apply]
    exact hm
  rw [hsplit, map_mul, map_mul, hj, mul_right_cancel_iff] at hcr
  let d := (χ.comp i) / (ψ.comp i)
  have hc : c ∈ d.ker := by
    change χ (i c) / ψ (i c) = 1
    exact div_eq_one.mpr hcr
  have htop : Subgroup.normalClosure {c} ≤ d.ker :=
    Subgroup.normalClosure_le_normal (singleton_subset_iff.mpr hc)
  rw [show Subgroup.normalClosure {c} = ⊤ from (circleFactor_normallyGenerates_iff p).mpr inferInstance] at htop
  apply MonoidHom.ext
  intro g
  obtain ⟨⟨a,b⟩,rfl⟩ := e.symm.surjective g
  rw [hsplit, map_mul, map_mul]
  have hi : χ (i a) = ψ (i a) := div_eq_one.mp (htop (Subgroup.mem_top a))
  rw [hi]
  rcases fundamentalGroup_eq_one_or_fullTurn b with hb | hb
  · rw [hb, j.map_one, χ.map_one, ψ.map_one]
  · rw [show b = r from hb, hj]

end SmoothPoincare.Master3.Cap
