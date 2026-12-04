import SmoothPoincare.Master3.CircleClosingInvariants
import SmoothPoincare.Master3.SmoothCircleClosing
import DifferentialGeometry.Topology.Manifold.LocalDiffeomorph.Orientation

/-!
# The orientation on the smooth circle closing

4 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI
Codex assistance. Serving model and reasoning effort are unavailable.
The inputs are §3 of the third master at `0903a26a`, the F3-E02 closing atlas
and simply connectedness of its underlying quotient, with Lean `v4.35.0-rc3`,
Mathlib `c55e6e786f49` and DifferentialGeometry `788efe978944`.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry DifferentialGeometry.Topology Manifold
open scoped Manifold ContDiff

namespace SmoothPoincare.Master3.CircleExterior.Chart

variable {A : SpinCase} (T : Chart A) (j : Bool) (C : T.SmoothAtlas j)

local notation "H" => Cap.attachingHomeomorph j

/-- The closing has a manifold orientation for which the actual open exterior
map carries the original host orientation at every point of its source. -/
theorem exists_closingOrientation : letI := C.charts; letI := C.manifold
    ∃ o : ManifoldOrientation (𝓡 4) (T.Closing H) 4,
      ∀ x : T.outside, Orientation.map (Fin 4)
        (C.exterior_local.mfderivToContinuousLinearEquiv (by simp) x).toLinearEquiv
        ((A.host.orientation.restrictOpen T.outside).orientation x) =
          o.orientation (T.openExterior H x) := by
  let := C.charts
  let := C.manifold
  let : SimplyConnectedSpace (T.Closing H) := T.simplyConnectedSpace_closing H
  let : PathConnectedSpace T.outside := T.outside_pathConnectedSpace
  obtain ⟨o⟩ := DifferentialGeometry.Topology.Manifold.exists_manifoldOrientation_of_simply_connected
    (M := T.Closing H) (E := EuclideanSpace ℝ (Fin 4)) (n := 4) (by simp)
  rcases DifferentialGeometry.Topology.Manifold.localDiffeomorph_orientation_dichotomy
      (T.openExterior H) C.exterior_local (T.openExterior_openEmbedding H).injective
      (A.host.orientation.restrictOpen T.outside) o with hp | hn
  · exact ⟨o, hp⟩
  · exact ⟨o.opposite, hn⟩

/-- The chosen closing with its declared smooth atlas and its exterior-compatible
orientation. -/
def closedOrientedClosing : ConnectedClosedOrientedManifold.{0} 4 where
  Carrier := T.Closing H
  charts := C.charts
  smooth := C.manifold
  orientation := (T.exists_closingOrientation j C).choose
  connected := by
    let : SimplyConnectedSpace (T.Closing H) := T.simplyConnectedSpace_closing H
    infer_instance

/-- The orientation used by the packaged closing agrees with that of the host
under the derivative of the designated exterior map. -/
theorem closedOrientedClosing_exterior_orientation : letI := C.charts; letI := C.manifold
    ∀ x : T.outside, Orientation.map (Fin 4)
      (C.exterior_local.mfderivToContinuousLinearEquiv (by simp) x).toLinearEquiv
      ((A.host.orientation.restrictOpen T.outside).orientation x) =
        (T.closedOrientedClosing j C).orientation.orientation (T.openExterior H x) :=
  (T.exists_closingOrientation j C).choose_spec

end SmoothPoincare.Master3.CircleExterior.Chart
