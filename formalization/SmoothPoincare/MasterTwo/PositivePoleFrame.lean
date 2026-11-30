import SmoothPoincare.MasterTwo.PositiveNormalPoleChart
import DifferentialGeometry.Geometry.Exponential.NormalCoordinates.Frame

/-! # The positive orthonormal frame at the original pole

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
The oriented basis comes from the given metric and the independent orientation.
-/

noncomputable section

open Bundle Manifold Module
open DifferentialGeometry
open DifferentialGeometry.Geometry.Riemannian.NormalCoordinates
open scoped Manifold ContDiff

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]

private def unorientedPoleBasis (g : SmoothRiemannianMetric I M)
    (O : ManifoldOrientation I M 4) (p : M) : Basis (Fin 4) ℝ (TangentSpace I p) :=
  (normalBasis g p).reindex (finCongr O.dimension_eq)

private def positivePoleBasis (g : SmoothRiemannianMetric I M)
    (O : ManifoldOrientation I M 4) (p : M) : Basis (Fin 4) ℝ (TangentSpace I p) :=
  (unorientedPoleBasis g O p).adjustToOrientation (O.orientation p)

private theorem positivePoleBasis_inner (g : SmoothRiemannianMetric I M)
    (O : ManifoldOrientation I M 4) (p : M) (i j : Fin 4) :
    g.inner p (positivePoleBasis g O p i) (positivePoleBasis g O p j) =
      if i = j then 1 else 0 := by
  let b := unorientedPoleBasis g O p
  have hraw (i j : Fin 4) : g.inner p (b i) (b j) = if i = j then 1 else 0 := by
    simp only [b, unorientedPoleBasis, Basis.reindex_apply, normalBasis_inner,
      (finCongr O.dimension_eq).symm.injective.eq_iff]
  have hsign (i : Fin 4) :
      positivePoleBasis g O p i = b i ∨ positivePoleBasis g O p i = -b i :=
    b.adjustToOrientation_apply_eq_or_eq_neg (O.orientation p) i
  by_cases hij : i = j
  · subst j
    rcases hsign i with hi | hi <;> simp [hi, hraw]
  · rcases hsign i with hi | hi <;> rcases hsign j with hj | hj <;>
      simp [hi, hj, hraw, hij]

/-- Map standard coordinate vectors to a positively oriented g-orthonormal basis
of the actual tangent space at p. -/
def positivePoleFrame (g : SmoothRiemannianMetric I M)
    (O : ManifoldOrientation I M 4) (p : M) : PoleModel ≃L[ℝ] TangentSpace I p := by
  let _ : T2Space (TangentSpace I p) := by
    change T2Space PoleModel
    infer_instance
  exact ((EuclideanSpace.basisFun (Fin 4) ℝ).toBasis.equiv
    (positivePoleBasis g O p) (Equiv.refl _)).toContinuousLinearEquiv

private theorem poleFrameBasis_positivePoleFrame (g : SmoothRiemannianMetric I M)
    (O : ManifoldOrientation I M 4) (p : M) :
    poleFrameBasis (positivePoleFrame g O p) = positivePoleBasis g O p := by
  apply DFunLike.ext
  intro i
  change positivePoleFrame g O p (EuclideanSpace.basisFun (Fin 4) ℝ i) =
    positivePoleBasis g O p i
  simp only [positivePoleFrame, LinearEquiv.coe_toContinuousLinearEquiv']
  exact Basis.equiv_apply _ _ _ _

/-- Positivity uses the independently given orientation at exactly p. -/
theorem positivePoleFrame_orientation (g : SmoothRiemannianMetric I M)
    (O : ManifoldOrientation I M 4) (p : M) :
    (poleFrameBasis (positivePoleFrame g O p)).orientation = O.orientation p := by
  rw [poleFrameBasis_positivePoleFrame]
  exact (unorientedPoleBasis g O p).orientation_adjustToOrientation (O.orientation p)

/-- The frame pulls back the actual metric in the tangent fibre to the model inner product. -/
theorem positivePoleFrame_inner (g : SmoothRiemannianMetric I M)
    (O : ManifoldOrientation I M 4) (p : M) (v w : PoleModel) :
    g.inner p (positivePoleFrame g O p v) (positivePoleFrame g O p w) = inner ℝ v w := by
  let L := (positivePoleFrame g O p).toContinuousLinearMap
  let G : PoleModel →L[ℝ] PoleModel →L[ℝ] ℝ :=
    (ContinuousLinearMap.precomp ℝ L).comp ((g.inner p).comp L)
  let b := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
  have hG : G = (innerSL ℝ : PoleModel →L[ℝ] PoleModel →L[ℝ] ℝ) := by
    apply LinearMap.ofClass_injective
    apply b.ext
    intro i
    apply LinearMap.ofClass_injective
    apply b.ext
    intro j
    change g.inner p (positivePoleFrame g O p (b i)) (positivePoleFrame g O p (b j)) =
      inner ℝ (b i) (b j)
    have hb (i : Fin 4) : positivePoleFrame g O p (b i) = positivePoleBasis g O p i :=
      congrArg (fun e : Basis (Fin 4) ℝ (TangentSpace I p) => e i)
        (poleFrameBasis_positivePoleFrame g O p)
    rw [hb i, hb j, positivePoleBasis_inner]
    exact ((EuclideanSpace.basisFun (Fin 4) ℝ).inner_eq_ite i j).symm
  exact congrArg (fun B : PoleModel →L[ℝ] PoleModel →L[ℝ] ℝ => B v w) hG

theorem exists_positivePoleFrame (g : SmoothRiemannianMetric I M)
    (O : ManifoldOrientation I M 4) (p : M) :
    ∃ F : PoleModel ≃L[ℝ] TangentSpace I p,
      (∀ u v, g.inner p (F u) (F v) = inner ℝ u v) ∧
      (poleFrameBasis F).orientation = O.orientation p :=
  ⟨positivePoleFrame g O p, positivePoleFrame_inner g O p, positivePoleFrame_orientation g O p⟩

/-- The chosen positive orthonormal frame leaves the orientation of the specified
top form to be detected by its signed normal-coordinate value. -/
theorem RiemannianHodgeContract.poleTopFrameValue_positivePoleFrame_eq_one_iff
    {g : SmoothRiemannianMetric I M}
    {ν : DifferentialForm I M (finrank ℝ PoleCovector)}
    {p : M} {s : PoleFibreScale} (d : RiemannianHodgeContract I g ν p s)
    (O : ManifoldOrientation I M 4) :
    poleTopFrameValue ν (positivePoleFrame g O p) = 1 ↔ d.poleTopOrientation = O.orientation p :=
  d.poleTopFrameValue_eq_one_iff O (positivePoleFrame g O p)
    (positivePoleFrame_inner g O p) (positivePoleFrame_orientation g O p)

end SmoothPoincare.MasterTwo
