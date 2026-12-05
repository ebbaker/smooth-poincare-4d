import DifferentialGeometry.Topology.Manifold.ClosedOriented
import DifferentialGeometry.Topology.Manifold.SphereOrientation
import FirstOrderTwistor.ExteriorRecognition
import Mathlib.Analysis.Normed.Module.Connected

/-! # The outward-oriented round carrier

Prepared for Edward B. Baker III with OpenAI Codex, 4 December 2026,
using the bounded `gpt-6.2-sol` / ultra configuration at `1c7c4dc8b301`.

The round-gap derivation (SHA-256 prefix `0139f71115a8`) uses the unit
four-sphere in Euclidean five-space. The orientation is characterized by
the determinant with the outward radial vector in the first column and
the images of the tangent basis under the sphere inclusion in the next four.
-/

open DifferentialGeometry DifferentialGeometry.Topology FirstOrderTwistor Manifold Module
open scoped ContDiff Manifold

namespace SmoothPoincare.Master3.RealTime

local instance : Fact (Module.finrank ℝ (EuclideanSpace ℝ (Fin 5)) = 4 + 1) := ⟨by simp⟩

/-- The standard unit four-sphere with its outward-normal-first orientation. -/
noncomputable def outwardRoundHost : ConnectedClosedOrientedManifold.{0} 4 where
  Carrier := StandardFourSphere
  orientation := sphereOrientation 4 (by decide)
  connected := by
    have hRank : 1 < Module.rank ℝ (EuclideanSpace ℝ (Fin 5)) := by
      simp [← Module.finrank_eq_rank]
    exact isConnected_iff_connectedSpace.mp
      (isConnected_sphere hRank (0 : EuclideanSpace ℝ (Fin 5)) zero_le_one)

/-- The packaged orientation is the pinned sphere orientation. -/
theorem outwardRoundHost_orientation :
    outwardRoundHost.orientation = sphereOrientation 4 (by decide) :=
  rfl

/-- A tangent basis is positive exactly when placing the outward normal first
gives a positive ambient determinant. -/
theorem outwardRoundHost_orientation_characterization
    (x : StandardFourSphere) (b : Basis (Fin 4) ℝ (TangentSpace (𝓡 4) x)) :
    b.orientation = outwardRoundHost.orientation.orientation x ↔
      0 < sphereOutwardDeterminant 4 x b :=
  sphereOrientation_characterization 4 (by decide) x b

end SmoothPoincare.Master3.RealTime
