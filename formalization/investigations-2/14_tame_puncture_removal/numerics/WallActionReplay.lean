import SmoothPoincare

/-! # Public replay of the finite-volume wall control

Prepared for Edward B. Baker III on 3 December 2026 with OpenAI Codex assistance.
The atom is on the actual fixed wall and the relative repair predicate is the
one exported by the pinned public aggregate.
-/

open ContinuousAlternatingMap DifferentialGeometry Filter MeasureTheory Metric Set
  SmoothPoincare.MasterTwo
open scoped ContDiff Topology

namespace SmoothPoincare.QAF.Owner14WallActionReplay

/-- The control has finite unhalved square mass and is strictly tame in the open ball. -/
theorem degenerateWallFiniteSquareAndInteriorTaming (j : TameOrthogonalComplex) :
    cartesianCurvatureSquareMeasure j.wallDegeneratePrimitive (closedBall 0 1) < ⊤ ∧
    cartesianCurvatureSquareMeasure j.wallDegeneratePrimitive (roundShell 0 1) < ⊤ ∧
    ∀ x ∈ ball (0 : PoleModel) 1, ∀ v ≠ 0,
      0 < extDeriv j.wallDegeneratePrimitive x ![v, j.I v] :=
  ⟨j.wallDegeneratePrimitive_closedBall_squareMass_lt_top,
    j.wallDegeneratePrimitive_squareMass_lt_top, fun _ hx _ hv =>
      j.wallDegeneratePrimitive_tames_inside (mem_ball_zero_iff.mp hx) hv⟩

/-- The radial complex line at any unit wall point gives a Dirac spatial marginal
and zero action for the original primitive. -/
theorem degenerateWallAtomOnUnitSphere (j : TameOrthogonalComplex) {x : PoleModel}
    (hx : ‖x‖ = 1) :
    ∃ (p : TameWallLine j.wallDegenerateGeometry)
      (hp : p.point ∈ sphere 0 j.wallDegenerateGeometry.radius),
      (TameWallTest.wallPointMass p hp).spatialMarginal = Measure.dirac x ∧
      (TameWallTest.wallPointMass p hp).wallAction j.wallDegeneratePrimitive = 0 := by
  let q : TameWallPlane j.wallDegenerateGeometry.radius :=
    (⟨x, mem_closedBall_zero_iff.mpr hx.le⟩, ⟨x, mem_sphere_zero_iff_norm.mpr hx⟩)
  let p := j.wallDegenerateGeometry.markPlane q
  have hp : p.point ∈ sphere 0 j.wallDegenerateGeometry.radius :=
    mem_sphere_zero_iff_norm.mpr hx
  refine ⟨p, hp, TameWallTest.spatialMarginal_wallPointMass p hp, ?_⟩
  rw [TameWallTest.wallAction, TameWallTest.evaluate_wallPointMass,
    TameWallGeometry.normalizedEvaluation_markPlane]
  change extDeriv j.wallDegeneratePrimitive x ![x, j.I x] / _ = 0
  rw [j.wallDegeneratePrimitive_zero_radial hx, zero_div]

/-- Literal agreement on an open wall neighborhood preserves the zero radial
evaluation, contradicting the taming demanded by the relative repair. -/
theorem degenerateWallNoLiteralRepair (j : TameOrthogonalComplex) :
    ¬ HasTameWallRelativeRepair j.wallDegenerateGeometry j.wallDegeneratePrimitive 1 := by
  rintro ⟨P, N, O, hN, hNdom, hP, hO, hOdom, hmatch, hstrict⟩
  let x : PoleModel := EuclideanSpace.single (0 : Fin 4) (1 : ℝ)
  have hx : ‖x‖ = 1 := by simp [x]
  have hx0 : x ≠ 0 := norm_pos_iff.mp (by rw [hx]; exact zero_lt_one)
  have hxCB : x ∈ closedBall (0 : PoleModel) 1 := mem_closedBall_zero_iff.mpr hx.le
  have hxO : x ∈ O := hOdom (fun h => (mem_ball_zero_iff.mp h).ne hx)
  have he := (hmatch.eventuallyEq_of_mem (hO.mem_nhds hxO)).extDeriv_eq
  have h := hstrict x hxCB x hx0
  change 0 < extDeriv P x ![x, j.I x] at h
  rw [he, j.wallDegeneratePrimitive_zero_radial hx] at h
  exact (lt_irrefl 0) h

#print axioms degenerateWallFiniteSquareAndInteriorTaming
#print axioms degenerateWallAtomOnUnitSphere
#print axioms degenerateWallNoLiteralRepair

end SmoothPoincare.QAF.Owner14WallActionReplay
