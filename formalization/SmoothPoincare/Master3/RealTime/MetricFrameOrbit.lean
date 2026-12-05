import SmoothPoincare.Master3.AttachingSpinFrames
import SmoothPoincare.Master3.RealTime.MetricSpinFrames

/-! # The ordinary metric frame orbit

Prepared for Edward B. Baker III with OpenAI Codex, 4 December 2026
(America/New_York). F3-RTS-B02's bounded ordinary-frame packet uses the
marked rotation convention at checkout `4181028aab6d`. The calculation is
on each oriented tangent space, with the bilinear form of the given metric.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry DifferentialGeometry.Topology InnerProductSpace
open scoped Manifold

namespace SmoothPoincare.Master3.RealTime

open SpinFour

local notation "E₄" => EuclideanSpace ℝ (Fin 4)
local notation "stdFrame" => EuclideanSpace.basisFun (Fin 4) ℝ

variable {V : ConnectedClosedOrientedManifold.{0} 4}
variable {g : SmoothRiemannianMetric (𝓡 4) V.Carrier} {a b : PositiveFrame V}

private theorem metric_frameReference_inner (ha : a ∈ orthonormalPositiveFrames g)
    (x y : E₄) :
    g.inner a.point (frameReference a x) (frameReference a y) = inner ℝ x y := by
  let f := (frameReference a).toLinearMap
  have h : (g.inner a.point).toBilinForm.comp f f = innerₗ E₄ := by
    apply LinearMap.BilinForm.ext_basis (stdFrame).toBasis
    intro i j
    change g.inner a.point (frameReference a (stdFrame i)) (frameReference a (stdFrame j)) =
      inner ℝ (stdFrame i) (stdFrame j)
    rw [frameReference_basis, frameReference_basis, ha i j, (stdFrame).inner_eq_ite]
  exact LinearMap.BilinForm.congr_fun h x y

/-- A quaternionic frame rotation preserves orthonormality for the given metric. -/
theorem changeFrame_spin_mem (ha : a ∈ orthonormalPositiveFrames g) (p : SpinPair) :
    Cap.changeFrame a (inCoordinates (rotationProjection p)) ∈ orthonormalPositiveFrames g := by
  intro i j
  let A := inCoordinates (rotationProjection p)
  let metric (x : V.Carrier) (u v : E₄) := g.inner x u v
  have hColumn (k : Fin 4) : ((Cap.changeFrame a A).basis k : E₄) =
      frameReference a (A.1 (stdFrame k)) := Cap.changeFrame_basis a A k
  calc
    _ = metric (Cap.changeFrame a A).point (frameReference a (A.1 (stdFrame i)))
        (frameReference a (A.1 (stdFrame j))) :=
      congrArg₂ (metric (Cap.changeFrame a A).point) (hColumn i) (hColumn j)
    _ = metric a.point (frameReference a (A.1 (stdFrame i)))
        (frameReference a (A.1 (stdFrame j))) :=
      congrArg (fun x => metric x _ _) (Cap.changeFrame_point a A)
    _ = inner ℝ (A.1 (stdFrame i)) (A.1 (stdFrame j)) := metric_frameReference_inner ha _ _
    _ = _ := by
      let Q := Quaternion.linearIsometryEquivTuple
      change inner ℝ (Q (spinAction p (Q.symm (stdFrame i))))
        (Q (spinAction p (Q.symm (stdFrame j)))) = _
      rw [Q.inner_map_map, ← spinIsometry_apply, ← spinIsometry_apply,
        (spinIsometry p).inner_map_map, Q.symm.inner_map_map, (stdFrame).inner_eq_ite]

/-- Any two positive orthonormal frames over one point are related by a
quaternionic frame rotation. -/
theorem exists_changeFrame_spin_eq (ha : a ∈ orthonormalPositiveFrames g)
    (hb : b ∈ orthonormalPositiveFrames g) (hpoint : b.point = a.point) :
    ∃ p : SpinPair, Cap.changeFrame a (inCoordinates (rotationProjection p)) = b := by
  let B : FrameFiber a := ⟨b, hpoint⟩
  let A := frameFiberCoordinates a B
  have hColumn (i : Fin 4) : frameReference a (A.1 (stdFrame i)) = b.basis i := by
    erw [frameFiberCoordinates_apply_basis, LinearEquiv.apply_symm_apply]
  have hInner : LinearMap.BilinForm.comp (innerₗ E₄) A.1.toLinearMap A.1.toLinearMap =
      innerₗ E₄ := by
    apply LinearMap.BilinForm.ext_basis (stdFrame).toBasis
    intro i j
    change inner ℝ (A.1 (stdFrame i)) (A.1 (stdFrame j)) = inner ℝ (stdFrame i) (stdFrame j)
    erw [← metric_frameReference_inner ha, hColumn, hColumn, ← hpoint, hb i j,
      (stdFrame).inner_eq_ite]
  let e := A.1.toContinuousLinearEquivOfDetNeZero (ne_of_gt A.2)
  let L := e.toLinearEquiv.isometryOfInner fun x y => LinearMap.BilinForm.congr_fun hInner x y
  obtain ⟨R, hR⟩ := exists_inCoordinates_eq L A.2
  obtain ⟨p, rfl⟩ := rotationProjection_surjective R
  have hCoordinates : inCoordinates (rotationProjection p) = A := Subtype.ext hR
  refine ⟨p, ?_⟩
  rw [hCoordinates]
  exact congrArg Subtype.val ((frameFiberCoordinates a).symm_apply_apply B)

end SmoothPoincare.Master3.RealTime
