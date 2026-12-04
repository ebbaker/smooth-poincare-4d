import SmoothPoincare.Master3.VerticalMonodromy
import Mathlib.LinearAlgebra.Matrix.Notation

/-!
# A full turn of a positive normal frame

4 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI
Codex assistance. Serving model and reasoning effort are unavailable.
The inputs are §3 of `homotopy_four_spheres_by_cases.tex` (SHA-256 prefix
`078c0232dd509cd5`) and the F3-B01 framing convention, with Lean
`v4.35.0-rc3`, Mathlib `c55e6e786f49`, and DifferentialGeometry
`788efe978944`.

The normal turn fixes the tangent and one normal axis. Its rotation on the
remaining normal plane is the full-turn model in Gluck, *The embedding of
two-spheres in the four-sphere*, §6, p. 312. Here the rotation is performed
on ordered positive linear tangent frames. The monodromy comparison uses
the bit of this explicit vertical loop.
-/

set_option autoImplicit false

noncomputable section

open Bundle Manifold Module
open DifferentialGeometry.Topology
open scoped BigOperators ContinuousMap Manifold Topology

namespace SmoothPoincare.Master3

local notation "E₄" => EuclideanSpace ℝ (Fin 4)
local notation "I₄" => 𝓘(ℝ, E₄)

variable {V : ConnectedClosedOrientedManifold.{0} 4}

namespace PositiveFrame

/-- The right-action matrix on the columns of a tangent-plus-normal frame. -/
private def normalRotationMatrix (z : Circle) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![1, 0, 0, 0;
     0, 1, 0, 0;
     0, 0, (z : ℂ).re, -(z : ℂ).im;
     0, 0, (z : ℂ).im, (z : ℂ).re]

private theorem det_normalRotationMatrix (z : Circle) :
    (normalRotationMatrix z).det = 1 := by
  have h := Circle.normSq_coe z
  rw [Complex.normSq_apply] at h
  simpa [normalRotationMatrix, Matrix.det_succ_row_zero, Fin.sum_univ_succ] using h

private def rotatedColumns (a : PositiveFrame V) (z : Circle) (i : Fin 4) :
    TangentSpace I₄ a.point :=
  ∑ j, normalRotationMatrix z j i • a.basis j

private theorem toMatrix_rotatedColumns (a : PositiveFrame V) (z : Circle) :
    a.basis.toMatrix (rotatedColumns a z) = normalRotationMatrix z := by
  ext i j
  simp [rotatedColumns, Basis.toMatrix_apply, Finsupp.single_apply]

private theorem det_rotatedColumns (a : PositiveFrame V) (z : Circle) :
    a.basis.det (rotatedColumns a z) = 1 := by
  rw [Basis.det_apply, toMatrix_rotatedColumns, det_normalRotationMatrix]

private def rotatedBasis (a : PositiveFrame V) (z : Circle) :
    Basis (Fin 4) ℝ (TangentSpace I₄ a.point) :=
  let hBasis := a.basis.is_basis_iff_det (v := rotatedColumns a z) |>.mpr
    (by rw [det_rotatedColumns a z]; exact isUnit_one)
  Basis.mk hBasis.1 hBasis.2.ge

private theorem coe_rotatedBasis (a : PositiveFrame V) (z : Circle) :
    ⇑(rotatedBasis a z) = rotatedColumns a z := by
  unfold rotatedBasis
  apply Basis.coe_mk

/-- Rotate the last two columns through the angle \(z\) at the original host point. -/
def normalRotate (z : Circle) (a : PositiveFrame V) : PositiveFrame V :=
  ⟨a.point, rotatedBasis a z,
    ((a.basis.orientation_eq_iff_det_pos (rotatedBasis a z)).mpr
      (by rw [coe_rotatedBasis, det_rotatedColumns]; exact zero_lt_one)).symm.trans a.positive⟩

@[simp] theorem normalRotate_point (z : Circle) (a : PositiveFrame V) :
    (normalRotate z a).point = a.point := rfl

private theorem normalRotate_basis (z : Circle) (a : PositiveFrame V) (i : Fin 4) :
    (normalRotate z a).basis i = rotatedColumns a z i :=
  congrFun (coe_rotatedBasis a z) i

@[simp] theorem normalRotate_basis_zero (z : Circle) (a : PositiveFrame V) :
    (normalRotate z a).basis 0 = a.basis 0 :=
  (normalRotate_basis z a 0).trans (by
    simp [rotatedColumns, normalRotationMatrix, Fin.sum_univ_succ])

@[simp] theorem normalRotate_basis_one (z : Circle) (a : PositiveFrame V) :
    (normalRotate z a).basis 1 = a.basis 1 :=
  (normalRotate_basis z a 1).trans (by
    simp [rotatedColumns, normalRotationMatrix, Fin.sum_univ_succ])

theorem normalRotate_basis_two (z : Circle) (a : PositiveFrame V) :
    (normalRotate z a).basis 2 = (z : ℂ).re • a.basis 2 + (z : ℂ).im • a.basis 3 :=
  (normalRotate_basis z a 2).trans (by
    simp [rotatedColumns, normalRotationMatrix, Fin.sum_univ_succ])

theorem normalRotate_basis_three (z : Circle) (a : PositiveFrame V) :
    (normalRotate z a).basis 3 = (-(z : ℂ).im) • a.basis 2 + (z : ℂ).re • a.basis 3 :=
  (normalRotate_basis z a 3).trans (by
    simp [rotatedColumns, normalRotationMatrix, Fin.sum_univ_succ])

@[simp] theorem normalRotate_one (a : PositiveFrame V) : normalRotate 1 a = a := by
  obtain ⟨p, b, hb⟩ := a
  suffices (normalRotate 1 ⟨p, b, hb⟩).basis = b by
    have hPoint := normalRotate_point 1 (⟨p, b, hb⟩ : PositiveFrame V)
    generalize normalRotate (V := V) 1 ⟨p, b, hb⟩ = a at *
    obtain ⟨q, c, hc⟩ := a
    change q = p at hPoint
    subst q
    change c = b at this
    subst c
    rfl
  apply DFunLike.ext
  intro i
  fin_cases i
  · exact normalRotate_basis_zero _ _
  · exact normalRotate_basis_one _ _
  · exact (normalRotate_basis_two _ _).trans (by simp; rfl)
  · exact (normalRotate_basis_three _ _).trans (by simp; rfl)

private theorem continuous_normalRotationMatrix (i j : Fin 4) :
    Continuous (fun z : Circle => normalRotationMatrix z i j) := by
  have hRe : Continuous (fun z : Circle => (z : ℂ).re) :=
    Complex.continuous_re.comp continuous_subtype_val
  have hIm : Continuous (fun z : Circle => (z : ℂ).im) :=
    Complex.continuous_im.comp continuous_subtype_val
  fin_cases i <;> fin_cases j <;>
    simp only [normalRotationMatrix, Matrix.of_apply] <;>
    first | exact hRe | exact hIm | exact hIm.neg | exact continuous_const

/-- Joint continuity of the turn in the circle parameter and the frame. -/
theorem continuous_normalRotate : Continuous (fun p : Circle × PositiveFrame V =>
    normalRotate p.1 p.2) := by
  apply continuous_induced_rng.mpr
  apply continuous_pi
  intro i
  apply continuous_iff_continuousAt.mpr
  intro p
  rw [FiberBundle.continuousAt_totalSpace E₄]
  let e := trivializationAt E₄ (TangentSpace I₄) p.2.point
  have hPoint : Continuous (fun q : Circle × PositiveFrame V => q.2.point) :=
    (projection (V := V)).continuous.comp continuous_snd
  refine ⟨hPoint.continuousAt, ?_⟩
  have hBase : ∀ᶠ q in 𝓝 p, q.2.point ∈ e.baseSet :=
    hPoint.continuousAt (e.open_baseSet.mem_nhds (mem_baseSet_trivializationAt _ _ _))
  have hCoord (j : Fin 4) : ContinuousAt
      (fun q : Circle × PositiveFrame V => (e (q.2.columns j)).2) p := by
    have hCol : Continuous (fun q : Circle × PositiveFrame V => q.2.columns j) :=
      (continuous_apply j).comp (continuous_columns.comp continuous_snd)
    exact ((FiberBundle.continuousAt_totalSpace E₄ _).mp hCol.continuousAt).2
  have hSum : ContinuousAt
      (fun q : Circle × PositiveFrame V =>
        ∑ j, normalRotationMatrix q.1 j i • (e (q.2.columns j)).2) p := by
    apply tendsto_finsetSum
    intro j _
    exact ((continuous_normalRotationMatrix j i).comp continuous_fst).continuousAt.smul
      (hCoord j)
  apply hSum.congr
  filter_upwards [hBase] with q hq
  change (∑ j, normalRotationMatrix q.1 j i • (e (q.2.columns j)).2) =
    (e ⟨q.2.point, (normalRotate q.1 q.2).basis i⟩).2
  simp only [columns, normalRotate_basis, rotatedColumns,
    ← Trivialization.continuousLinearMapAt_apply_of_mem ℝ e hq, map_sum, map_smul]

/-- The continuous evaluation of a normal turn on a positive frame. -/
def normalRotateMap : C(Circle × PositiveFrame V, PositiveFrame V) :=
  ⟨fun p => normalRotate p.1 p.2, continuous_normalRotate⟩

@[simp] theorem normalRotateMap_apply (z : Circle) (a : PositiveFrame V) :
    normalRotateMap (z, a) = normalRotate z a := rfl

end PositiveFrame

/-- One positive revolution, parametrized by the unit interval and based at one. -/
def normalTurnCirclePath : Path (1 : Circle) 1 where
  toFun t := Circle.exp (2 * Real.pi * (t : ℝ))
  continuous_toFun := Circle.exp.continuous.comp ((continuous_const : Continuous
    (fun _ : unitInterval => 2 * Real.pi)).mul continuous_subtype_val)
  source' := by simp
  target' := by simp

theorem normalTurnCirclePath_apply (t : unitInterval) :
    normalTurnCirclePath t = Circle.exp (2 * Real.pi * (t : ℝ)) := rfl

/-- Simultaneously apply a full normal turn along the given based frame loop. -/
def turnFrameLoop {a : PositiveFrame V} (γ : Path a a) : Path a a :=
  ((normalTurnCirclePath.prod γ).map PositiveFrame.normalRotateMap.continuous).cast
    (PositiveFrame.normalRotate_one a).symm (PositiveFrame.normalRotate_one a).symm

theorem turnFrameLoop_apply {a : PositiveFrame V} (γ : Path a a) (t : unitInterval) :
    turnFrameLoop γ t = PositiveFrame.normalRotate
      (Circle.exp (2 * Real.pi * (t : ℝ))) (γ t) := rfl

/-- The explicit full normal turn, performed in the fibre over the fixed host point. -/
def normalFrameTurn (a : PositiveFrame V) : Path a a :=
  turnFrameLoop (Path.refl a)

theorem normalFrameTurn_apply (a : PositiveFrame V) (t : unitInterval) :
    normalFrameTurn a t = PositiveFrame.normalRotate
      (Circle.exp (2 * Real.pi * (t : ℝ))) a := rfl

@[simp] theorem normalFrameTurn_point (a : PositiveFrame V) (t : unitInterval) :
    (normalFrameTurn a t).point = a.point := rfl

/-- The pointwise turn leaves the entire projected path unchanged. -/
@[simp] theorem turnFrameLoop_map_projection {a : PositiveFrame V} (γ : Path a a) :
    (turnFrameLoop γ).map PositiveFrame.projection.continuous =
      γ.map PositiveFrame.projection.continuous := by
  ext t
  rfl

/-- The simultaneous turn has the class of the reference loop followed by the
explicit fixed-basepoint turn. -/
theorem turnFrameLoop_class {a : PositiveFrame V} (γ : Path a a) :
    FundamentalGroup.fromPath ⟦turnFrameLoop γ⟧ =
      FundamentalGroup.fromPath ⟦γ.trans (normalFrameTurn a)⟧ := by
  let f := PositiveFrame.normalRotateMap (V := V)
  let h : f (1, a) = a := PositiveFrame.normalRotate_one a
  let f₁ := FundamentalGroup.mapOfEq f h
  let e := fundamentalGroupProdEquiv (1 : Circle) a
  let c := FundamentalGroup.fromPath ⟦normalTurnCirclePath⟧
  let l := FundamentalGroup.fromPath ⟦γ⟧
  have hMap (σ : Path (1 : Circle) 1) (δ : Path a a) :
      f₁ (e.symm (FundamentalGroup.fromPath ⟦σ⟧, FundamentalGroup.fromPath ⟦δ⟧)) =
        FundamentalGroup.fromPath ⟦((σ.prod δ).map f.continuous).cast h.symm h.symm⟧ := by
    dsimp only [f₁, e]
    rw [FundamentalGroup.mapOfEq_apply, fundamentalGroupProdEquiv_symm_apply]
    rfl
  have hSplit : e.symm (c, l) = e.symm (c, 1) * e.symm (1, l) := by
    rw [← map_mul]
    simp
  have hRef : (((Path.refl (1 : Circle)).prod γ).map f.continuous).cast h.symm h.symm = γ := by
    ext t
    exact PositiveFrame.normalRotate_one (γ t)
  calc
    FundamentalGroup.fromPath ⟦turnFrameLoop γ⟧ = f₁ (e.symm (c, l)) :=
      (hMap normalTurnCirclePath γ).symm
    _ = f₁ (e.symm (c, 1)) * f₁ (e.symm (1, l)) := by rw [hSplit, map_mul]
    _ = FundamentalGroup.fromPath ⟦γ.trans (normalFrameTurn a)⟧ := by
      change f₁ (e.symm (FundamentalGroup.fromPath ⟦normalTurnCirclePath⟧,
          FundamentalGroup.fromPath ⟦Path.refl a⟧)) *
        f₁ (e.symm (FundamentalGroup.fromPath ⟦Path.refl (1 : Circle)⟧,
          FundamentalGroup.fromPath ⟦γ⟧)) = _
      rw [hMap normalTurnCirclePath (Path.refl a), hMap (Path.refl 1) γ, hRef]
      rfl

/-- The change in monodromy along a moving frame equals the monodromy of
the specified vertical turn at the original base frame. -/
theorem SpinLift.turnFrameLoop_monodromyBit (s : SpinLift V) {a : PositiveFrame V}
    (γ : Path a a) :
    s.monodromyBit a (FundamentalGroup.fromPath ⟦turnFrameLoop γ⟧) =
      s.monodromyBit a (FundamentalGroup.fromPath ⟦γ⟧) +
        s.monodromyBit a (FundamentalGroup.fromPath ⟦normalFrameTurn a⟧) := by
  rw [turnFrameLoop_class, s.monodromyBit_trans]

namespace FramedWeightLoop

variable {S : SpinCase}

/-- Apply the pointwise normal turn while retaining the actual based core and
the original path to the auxiliary basepoint. -/
def normalTurn (L : FramedWeightLoop S) : FramedWeightLoop S where
  frame := L.frame
  loop := turnFrameLoop L.loop
  basePath := L.basePath
  represents := by
    change FundamentalGroup.fundamentalGroupMulEquivOfPath L.basePath
      (Path.Homotopic.Quotient.mk ((turnFrameLoop L.loop).map
        PositiveFrame.projection.continuous)) ∈ S.weight
    rw [turnFrameLoop_map_projection]
    exact L.represents

@[simp] theorem normalTurn_coreClass (L : FramedWeightLoop S) :
    L.normalTurn.coreClass = L.coreClass := by
  change FundamentalGroup.fundamentalGroupMulEquivOfPath L.basePath
    (Path.Homotopic.Quotient.mk ((turnFrameLoop L.loop).map
      PositiveFrame.projection.continuous)) = _
  rw [turnFrameLoop_map_projection]
  rfl

theorem normalTurn_monodromyBit (L : FramedWeightLoop S) (s : SpinLift S.host) :
    L.normalTurn.monodromyBit s = L.monodromyBit s +
      s.monodromyBit L.frame (FundamentalGroup.fromPath ⟦normalFrameTurn L.frame⟧) :=
  s.turnFrameLoop_monodromyBit L.loop

end FramedWeightLoop

end SmoothPoincare.Master3
