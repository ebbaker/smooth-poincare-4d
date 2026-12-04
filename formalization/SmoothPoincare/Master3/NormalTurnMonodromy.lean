import SmoothPoincare.Master3.SpinRotationCoordinates

/-!
# Spin monodromy of the full normal turn

4 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI
Codex assistance. Serving model and reasoning effort are unavailable.
The inputs are §3 of `homotopy_four_spheres_by_cases.tex` (SHA-256 prefix
`078c0232dd509cd5`) and the F3-B01 framing convention, with Lean
`v4.35.0-rc3`, Mathlib `c55e6e786f49`, and DifferentialGeometry
`788efe978944`.

Every loop in the positive frame fibre can be deformed to isometries in
reference-frame coordinates. The unit-quaternion covering classifies
those based isometric loops. The full turn on the specified columns is
the nonidentity rotation class, so the existence of a sheet-exchanging
vertical loop forces the full normal turn to exchange the sheets.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry.Topology Topology
open scoped ContinuousMap

namespace SmoothPoincare.Master3

variable {V : ConnectedClosedOrientedManifold.{0} 4}

open SpinFour

/-- Realize a quaternion rotation in the actual frame fibre of a reference frame. -/
private def spinRotationFrame (a : PositiveFrame V) : C(SpinRotation, PositiveFrame V) where
  toFun g := ((frameFiberCoordinates a).symm (inCoordinates g)).1
  continuous_toFun := continuous_subtype_val.comp
    ((frameFiberCoordinates a).symm.continuous.comp inCoordinates.continuous)

private theorem spinRotationFrame_identity (a : PositiveFrame V) :
    spinRotationFrame a (rotationProjection 1) = a := by
  change ((frameFiberCoordinates a).symm (inCoordinates (rotationProjection 1))).1 = a
  rw [inCoordinates_identity, ← frameFiberCoordinates_self a,
    (frameFiberCoordinates a).symm_apply_apply]

private theorem spinRotationFrame_fullTurn (a : PositiveFrame V) :
    (fullTurn.map (spinRotationFrame a).continuous).cast
      (spinRotationFrame_identity a).symm (spinRotationFrame_identity a).symm =
      normalFrameTurn a := by
  apply Path.ext
  funext t
  change ((frameFiberCoordinates a).symm (inCoordinates (fullTurn t))).1 = normalFrameTurn a t
  let b : FrameFiber a :=
    ⟨normalFrameTurn a t, normalFrameTurn_point a t⟩
  change ((frameFiberCoordinates a).symm (inCoordinates (fullTurn t))).1 = b.1
  suffices (frameFiberCoordinates a).symm (inCoordinates (fullTurn t)) = b from
    congrArg Subtype.val this
  apply frameFiber_eq_of_basis
  intro i
  rw [frameFiberCoordinates_symm_basis]
  obtain ⟨h0, h1, h2, h3⟩ := inCoordinates_fullTurn_basis t
  let θ := 2 * Real.pi * (t : ℝ)
  have hRe : ((Circle.exp θ : Circle) : ℂ).re = Real.cos θ := by
    rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_re]
  have hIm : ((Circle.exp θ : Circle) : ℂ).im = Real.sin θ := by
    rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_im]
  let e := EuclideanSpace.basisFun (Fin 4) ℝ
  let col (b : PositiveFrame V) (i : Fin 4) : EuclideanSpace ℝ (Fin 4) := b.basis i
  let A := (inCoordinates (fullTurn t)).1
  let rotated := PositiveFrame.normalRotate (Circle.exp θ) a
  have hReference (i : Fin 4) : frameReference a (e i) = col a i :=
    frameReference_basis a i
  have h2' : col rotated 2 = Real.cos θ • col a 2 + Real.sin θ • col a 3 := by
    have h := PositiveFrame.normalRotate_basis_two (Circle.exp θ) a
    rw [hRe, hIm] at h
    exact h
  have h3' : col rotated 3 = -Real.sin θ • col a 2 + Real.cos θ • col a 3 := by
    have h := PositiveFrame.normalRotate_basis_three (Circle.exp θ) a
    rw [hRe, hIm] at h
    exact h
  change frameReference a (A (e i)) = col rotated i
  fin_cases i
  · change frameReference a (A (e 0)) = col rotated 0
    rw [show A (e 0) = e 0 from h0, hReference]
    exact (PositiveFrame.normalRotate_basis_zero _ _).symm
  · change frameReference a (A (e 1)) = col rotated 1
    rw [show A (e 1) = e 1 from h1, hReference]
    exact (PositiveFrame.normalRotate_basis_one _ _).symm
  · change frameReference a (A (e 2)) = col rotated 2
    rw [show A (e 2) = Real.cos θ • e 2 + Real.sin θ • e 3 from h2,
      map_add, map_smul, map_smul, hReference, hReference, h2']
  · change frameReference a (A (e 3)) = col rotated 3
    rw [show A (e 3) = -Real.sin θ • e 2 + Real.cos θ • e 3 from h3,
      map_add, map_smul, map_smul, hReference, hReference, h3']

/-- The specified turn as a loop in the frame fibre itself. -/
def normalFiberTurn (a : PositiveFrame V) : Path (⟨a,rfl⟩ : FrameFiber a) ⟨a,rfl⟩ where
  toFun t := ⟨normalFrameTurn a t, normalFrameTurn_point a t⟩
  continuous_toFun := (normalFrameTurn a).continuous.subtype_mk _
  source' := Subtype.ext (normalFrameTurn a).source
  target' := Subtype.ext (normalFrameTurn a).target

/-- The classification takes place before including the frame fibre in the total bundle. -/
theorem frameFiberLoop_class_eq_one_or_fullTurn (a : PositiveFrame V)
    (γ : Path (⟨a,rfl⟩ : FrameFiber a) ⟨a,rfl⟩) :
    FundamentalGroup.fromPath ⟦γ⟧ = 1 ∨
      FundamentalGroup.fromPath ⟦γ⟧ = FundamentalGroup.fromPath ⟦normalFiberTurn a⟧ := by
  let b : FrameFiber a := ⟨a,rfl⟩
  obtain ⟨δ, hδ, hIsometric⟩ := frameFiber_exists_homotopic_isometric a γ
  have hExists (t : unitInterval) : ∃ g : SpinRotation,
      inCoordinates g = frameFiberCoordinates a (δ t) := by
    obtain ⟨L, hL, h⟩ := hIsometric t
    obtain ⟨g, hg⟩ := exists_inCoordinates_eq L hL
    exact ⟨g, h.symm ▸ Subtype.ext hg⟩
  choose k hk using hExists
  have hkContinuous : Continuous k := inCoordinates_isEmbedding.isInducing.continuous_iff.mpr
    (((frameFiberCoordinates a).continuous.comp δ.continuous).congr fun t => (hk t).symm)
  have hEndpoint (t : unitInterval) (ht : δ t = b) : k t = rotationProjection 1 := by
    apply inCoordinates_isEmbedding.injective
    rw [hk t, ht, inCoordinates_identity, frameFiberCoordinates_self]
  let η : Path (rotationProjection 1) (rotationProjection 1) :=
    { toFun := k
      continuous_toFun := hkContinuous
      source' := hEndpoint 0 δ.source
      target' := hEndpoint 1 δ.target }
  let F : C(SpinRotation, FrameFiber a) := ((frameFiberCoordinates a).symm : C(PositiveFrameMap, FrameFiber a)).comp inCoordinates
  have hF : F (rotationProjection 1) = b := Subtype.ext (spinRotationFrame_identity a)
  let Fπ := FundamentalGroup.mapOfEq F hF
  have hMapped (ζ : Path (rotationProjection 1) (rotationProjection 1)) :
      Fπ (FundamentalGroup.fromPath ⟦ζ⟧) =
        FundamentalGroup.fromPath ⟦(ζ.map F.continuous).cast hF.symm hF.symm⟧ :=
    FundamentalGroup.mapOfEq_apply F hF _
  have hδMapped : (η.map F.continuous).cast hF.symm hF.symm = δ := by
    apply Path.ext
    funext t
    change (frameFiberCoordinates a).symm (inCoordinates (k t)) = δ t
    rw [hk, (frameFiberCoordinates a).symm_apply_apply]
  have hClass : Fπ (FundamentalGroup.fromPath ⟦η⟧) = FundamentalGroup.fromPath ⟦γ⟧ := by
    rw [hMapped, hδMapped]
    exact (Quotient.sound hδ).symm
  rcases fundamentalGroup_eq_one_or_fullTurn (FundamentalGroup.fromPath ⟦η⟧) with hTrivial | hTurn
  · left
    rw [← hClass, hTrivial, map_one]
  · right
    rw [← hClass, hTurn]
    exact (hMapped fullTurn).trans
      (congrArg Path.Homotopic.Quotient.mk (Path.ext (funext fun t =>
        Subtype.ext (DFunLike.congr_fun (spinRotationFrame_fullTurn a) t))))

namespace SpinLift

/-- Every specified spin cover exchanges sheets on the actual full normal-frame turn. -/
theorem normalFrameTurn_monodromyBit_eq_one (s : SpinLift V) (a : PositiveFrame V) :
    s.monodromyBit a (FundamentalGroup.fromPath ⟦normalFrameTurn a⟧) = 1 := by
  obtain ⟨γ, hγ, hBit⟩ := s.exists_verticalLoop_monodromyBit_eq_one a
  let b : FrameFiber a := ⟨a,rfl⟩
  let γF : Path b b := {
    toFun t := ⟨γ t, hγ t⟩
    continuous_toFun := γ.continuous.subtype_mk _
    source' := Subtype.ext γ.source
    target' := Subtype.ext γ.target }
  let incl : C(FrameFiber a, PositiveFrame V) := ⟨Subtype.val, continuous_subtype_val⟩
  let f := FundamentalGroup.map incl b
  rcases frameFiberLoop_class_eq_one_or_fullTurn a γF with h₁ | h₂
  · have hTrivial : FundamentalGroup.fromPath ⟦γ⟧ = 1 := (congrArg f h₁).trans f.map_one
    have hZero : s.monodromyBit a 1 = 0 := by
      unfold monodromyBit
      rw [map_one]
      rfl
    rw [hTrivial, hZero] at hBit
    exact (zero_ne_one hBit).elim
  · exact (congrArg (fun g => s.monodromyBit a (f g)) h₂).symm.trans hBit

/-- An exchanging loop at a fixed host point represents the specified full
turn in the intrinsic fundamental group of the positive-frame fibre. -/
theorem frameFiberLoop_exchanges_iff (s : SpinLift V) (a : PositiveFrame V)
    (γ : Path (⟨a,rfl⟩ : FrameFiber a) ⟨a,rfl⟩) :
    s.monodromyBit a (FundamentalGroup.fromPath ⟦γ.map continuous_subtype_val⟧) = 1 ↔
      FundamentalGroup.fromPath ⟦γ⟧ = FundamentalGroup.fromPath ⟦normalFiberTurn a⟧ := by
  let f := FundamentalGroup.map (⟨Subtype.val, continuous_subtype_val⟩ :
    C(FrameFiber a, PositiveFrame V)) (⟨a,rfl⟩ : FrameFiber a)
  change s.monodromyBit a (f (FundamentalGroup.fromPath ⟦γ⟧)) = 1 ↔ _
  constructor
  · intro h
    rcases frameFiberLoop_class_eq_one_or_fullTurn a γ with ht | ht
    · rw [ht, f.map_one, monodromyBit, map_one] at h
      exact (zero_ne_one h).elim
    · exact ht
  · intro h
    rw [h]
    exact s.normalFrameTurn_monodromyBit_eq_one a

end SpinLift

namespace FramedWeightLoop

variable {S : SpinCase}

/-- The full normal turn changes the reference spin monodromy by one. -/
theorem normalTurn_monodromyBit_eq_add_one (L : FramedWeightLoop S) (s : SpinLift S.host) :
    L.normalTurn.monodromyBit s = L.monodromyBit s + 1 := by
  rw [normalTurn_monodromyBit, s.normalFrameTurn_monodromyBit_eq_one]

/-- For the retained core class, a full normal turn changes the selected
framing label by one. -/
theorem normalTurn_spinFramingLabel_eq_add_one (L : FramedWeightLoop S) (s : SpinLift S.host) :
    spinFramingLabel (L.normalTurn.monodromyBit s) =
      spinFramingLabel (L.monodromyBit s) + 1 := by
  rw [normalTurn_monodromyBit_eq_add_one]
  generalize L.monodromyBit s = m
  exact (by decide : ∀ m : ZMod 2, spinFramingLabel (m + 1) = spinFramingLabel m + 1) m

end FramedWeightLoop

end SmoothPoincare.Master3
