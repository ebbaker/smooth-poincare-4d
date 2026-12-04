import SmoothPoincare.Master3.ClosingOrientation
import SmoothPoincare.Master3.MarkedClosingTransport
import SmoothPoincare.Master3.MarkedSurgery
import DifferentialGeometry.Topology.Manifold.OrientationDiffeomorphTransport

/-!
# Oriented transport between aligned circle closings

4 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI
Codex assistance. Serving model and reasoning effort are unavailable. Inputs
are §3 of the third master at `0903a26a`, the aligned quotient diffeomorphism,
and the constructed exterior-compatible orientations. Lean `v4.35.0-rc3`,
Mathlib `c55e6e786f49`, DifferentialGeometry `788efe978944`.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry DifferentialGeometry.Topology FirstOrderTwistor Manifold Set
open scoped ContinuousMap ContDiff Manifold

namespace SmoothPoincare.Master3.CircleExterior.Chart

private local instance sphereTwoDimension : Fact (Module.finrank ℝ Normal = 2 + 1) := ⟨by simp⟩
local notation "E₄" => EuclideanSpace ℝ (Fin 4)

variable {A B : SpinCase} (T : Chart A) (U : Chart B)
variable (f : A.host.Carrier ≃ₘ⟮𝓡 4, 𝓡 4⟯ B.host.Carrier) (j : Bool)
local notation "H" => Cap.attachingHomeomorph j

set_option backward.isDefEq.respectTransparency false in
private theorem preservesOrientation_on_exterior_point
    (hf : T.AlignedOnCut U f) (ho : f.preservesOrientation A.host.orientation B.host.orientation)
    (C : T.SmoothAtlas j) (D : U.SmoothAtlas j) : letI := C.charts; letI := C.manifold
    letI := D.charts; letI := D.manifold
    ∀ (G : T.Closing H ≃ₘ⟮𝓡 4, 𝓡 4⟯ U.Closing H),
      (∀ q, G (T.exteriorMap H q) = U.exteriorMap H (T.alignedExteriorOnCut U f hf q)) →
      ∀ x : T.outside, Orientation.map (Fin 4)
        (G.mfderivToContinuousLinearEquiv (by simp) (T.openExterior H x)).toLinearEquiv
        ((T.closedOrientedClosing j C).orientation.orientation (T.openExterior H x)) =
          (U.closedOrientedClosing j D).orientation.orientation (G (T.openExterior H x)) := by
  let := C.charts
  let := C.manifold
  let := D.charts
  let := D.manifold
  intro G hg x
  let g := T.alignedOutsideOnCut U f hf
  have hs : ContMDiff (𝓡 4) (𝓡 4) ∞ g := g.contMDiff
  have hMaps : (G ∘ T.openExterior H) = U.openExterior H ∘ g :=
    funext fun u => hg _
  have hPt : G (T.openExterior H x) = U.openExterior H (g x) := congrFun hMaps x
  have hDer : mfderiv (𝓡 4) (𝓡 4) g x = mfderiv (𝓡 4) (𝓡 4) f (x : A.host.Carrier) :=
    (DifferentialGeometry.mfderiv_subtypeVal_comp (I := 𝓡 4) (J := 𝓡 4) g x).symm.trans
      (DifferentialGeometry.mfderiv_restrict_open (I := 𝓡 4) (J := 𝓡 4) f T.outside x)
  let dT := (C.exterior_local.mfderivToContinuousLinearEquiv (by simp) x).toLinearEquiv
  let dU := (D.exterior_local.mfderivToContinuousLinearEquiv (by simp) (g x)).toLinearEquiv
  let dF := (f.mfderivToContinuousLinearEquiv (by simp) (x : A.host.Carrier)).toLinearEquiv
  let dG := (G.mfderivToContinuousLinearEquiv (by simp) (T.openExterior H x)).toLinearEquiv
  have hChain : dT.trans dG = dF.trans dU := by
    apply LinearEquiv.ext
    intro v
    change mfderiv (𝓡 4) (𝓡 4) G (T.openExterior H x)
        (mfderiv (𝓡 4) (𝓡 4) (T.openExterior H) x v) =
      mfderiv (𝓡 4) (𝓡 4) (U.openExterior H) (g x) (mfderiv (𝓡 4) (𝓡 4) f (x : A.host.Carrier) v)
    calc
      _ = mfderiv (𝓡 4) (𝓡 4) (G ∘ T.openExterior H) x v :=
        (mfderiv_comp_apply x (G.mdifferentiable (by simp) _) (C.exterior_local.mdifferentiable (by simp) _) v).symm
      _ = mfderiv (𝓡 4) (𝓡 4) (U.openExterior H ∘ g) x v :=
        congrArg (fun k : T.outside → U.Closing H => (mfderiv (𝓡 4) (𝓡 4) k x v : E₄)) hMaps
      _ = mfderiv (𝓡 4) (𝓡 4) (U.openExterior H) (g x) (mfderiv (𝓡 4) (𝓡 4) g x v) :=
        mfderiv_comp_apply x (D.exterior_local.mdifferentiable (by simp) _) (hs.mdifferentiable (by simp) _) v
      _ = _ := congrArg (fun w : E₄ => (mfderiv (𝓡 4) (𝓡 4) (U.openExterior H) (g x) w : E₄))
        (DFunLike.congr_fun hDer v)
  let o := (A.host.orientation.restrictOpen T.outside).orientation x
  let o' := (B.host.orientation.restrictOpen U.outside).orientation (g x)
  let oT := (T.closedOrientedClosing j C).orientation.orientation
  let oU : U.Closing H → Orientation ℝ E₄ (Fin 4) := (U.closedOrientedClosing j D).orientation.orientation
  have hT : Orientation.map (Fin 4) dT o = oT (T.openExterior H x) :=
    T.closedOrientedClosing_exterior_orientation j C x
  have hU : Orientation.map (Fin 4) dU o' = oU (U.openExterior H (g x)) :=
    U.closedOrientedClosing_exterior_orientation j D (g x)
  have hHost : Orientation.map (Fin 4) dF o = o' := ho x
  change Orientation.map (Fin 4) dG (oT (T.openExterior H x)) = oU (G (T.openExterior H x))
  calc
    _ = Orientation.map (Fin 4) (dT.trans dG) o := by rw [DifferentialGeometry.orientation_map_trans, hT]
    _ = Orientation.map (Fin 4) (dF.trans dU) o := congrArg (fun L => Orientation.map (Fin 4) L o) hChain
    _ = oU (U.openExterior H (g x)) := by
      rw [DifferentialGeometry.orientation_map_trans, hHost]
      exact hU
    _ = _ := (congrArg oU hPt).symm

/-- An oriented ambient comparison of aligned tubes induces an oriented
diffeomorphism between the actual closings and preserves the entire belt image. -/
theorem exists_oriented_closingDiffeomorph (hf : T.AlignedOnCut U f)
    (ho : f.preservesOrientation A.host.orientation B.host.orientation)
    (C : T.SmoothAtlas j) (D : U.SmoothAtlas j) : letI := C.charts; letI := C.manifold
    letI := D.charts; letI := D.manifold
    ∃ G : T.Closing H ≃ₘ⟮𝓡 4, 𝓡 4⟯ U.Closing H,
      G.preservesOrientation (T.closedOrientedClosing j C).orientation (U.closedOrientedClosing j D).orientation ∧
      (∀ q, G (T.capMap H q) = U.capMap H q) ∧ G '' T.belt H = U.belt H ∧
      ∀ q, G (T.exteriorMap H q) = U.exteriorMap H (T.alignedExteriorOnCut U f hf q) := by
  let := C.charts
  let := C.manifold
  let := D.charts
  let := D.manifold
  let : PathConnectedSpace T.outside := T.outside_pathConnectedSpace
  let : SimplyConnectedSpace (U.Closing H) := U.simplyConnectedSpace_closing H
  obtain ⟨G,hCap,hBelt,hExterior⟩ := T.exists_closingDiffeomorph_onCut U f j hf C D
  let x : T.outside := Classical.choice inferInstance
  have hAt := T.preservesOrientation_on_exterior_point U f j hf ho C D G hExterior x
  exact ⟨G, Diffeomorph.preservesOrientation_of_eq_at G (T.closedOrientedClosing j C).orientation
    (U.closedOrientedClosing j D).orientation (T.openExterior H x) hAt, hCap, hBelt, hExterior⟩

variable {T} in
/-- Package the actual oriented closing and its embedded, unparametrized belt.
The only supplied recognition input is a homotopy equivalence to the standard sphere. -/
def closingBeltPair (C : T.SmoothAtlas j) (hs : Nonempty (T.Closing H ≃ₕ StandardFourSphere)) : BeltPair where
  sphere := { Carrier := T.Closing H
              atlas := C.charts
              smooth := C.manifold
              connected := (T.closedOrientedClosing j C).connected
              orientation := (T.closedOrientedClosing j C).orientation
              homotopySphere := hs }
  belt := T.belt H
  embedded := ⟨T.beltMap H, T.belt_smoothEmbedding j C⟩

/-- A homotopy equivalence for the first closing transports to the second.
The diffeomorphism identifies the resulting pairs in the marked quotient's
actual equivalence relation. -/
theorem exists_closingBeltPair_equivalent (hf : T.AlignedOnCut U f)
    (ho : f.preservesOrientation A.host.orientation B.host.orientation)
    (C : T.SmoothAtlas j) (D : U.SmoothAtlas j) (hs : Nonempty (T.Closing H ≃ₕ StandardFourSphere)) :
    ∃ ht : Nonempty (U.Closing H ≃ₕ StandardFourSphere),
      (closingBeltPair j C hs).Equivalent (closingBeltPair j D ht) := by
  let := C.charts
  let := C.manifold
  let := D.charts
  let := D.manifold
  obtain ⟨G, hG, _, hBelt, _⟩ := T.exists_oriented_closingDiffeomorph U f j hf ho C D
  exact ⟨hs.map (fun e => G.toHomeomorph.symm.toHomotopyEquiv.trans e), G, hG, hBelt⟩

end SmoothPoincare.Master3.CircleExterior.Chart
