import SmoothPoincare.Master3.NormalFrameTurn

/-!
# Radial transport of a tube framing

4 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI
Codex assistance. Serving model and reasoning effort are unavailable.
The input is the tube convention in F3-B01 and §3 of
`homotopy_four_spheres_by_cases.tex` (SHA-256 prefix `078c0232dd509cd5`),
with Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`, and DifferentialGeometry
`788efe978944`.

A tube chart supplies a continuous positive framing on the closed radial
annulus from the core to its selected boundary meridian. The monodromy
comparison uses that actual annular framing and the radial path between
its two base frames.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry.Topology
open scoped ContinuousMap

namespace SmoothPoincare.Master3

variable {V : ConnectedClosedOrientedManifold.{0} 4}

namespace CircleTube

/-- The continuous frame section on the circle of the specified radius. -/
def radialFrameSection (frame : C(Circle × unitInterval, PositiveFrame V))
    (r : unitInterval) : C(Circle, PositiveFrame V) :=
  frame.comp ((ContinuousMap.id Circle).prodMk (ContinuousMap.const Circle r))

@[simp] theorem radialFrameSection_apply (frame : C(Circle × unitInterval, PositiveFrame V))
    (r : unitInterval) (z : Circle) : radialFrameSection frame r z = frame (z, r) := rfl

/-- The positive frame loop at the specified radius of the sampled tube. -/
def radialFrameLoop (frame : C(Circle × unitInterval, PositiveFrame V))
    (r : unitInterval) : Path (frame (1, r)) (frame (1, r)) :=
  (normalTurnCirclePath.prod (Path.refl r)).map frame.continuous

theorem radialFrameLoop_apply (frame : C(Circle × unitInterval, PositiveFrame V))
    (r t : unitInterval) :
    radialFrameLoop frame r t = frame (Circle.exp (2 * Real.pi * (t : ℝ)), r) := rfl

theorem radialFrameLoop_eq_map_section (frame : C(Circle × unitInterval, PositiveFrame V))
    (r : unitInterval) :
    radialFrameLoop frame r = normalTurnCirclePath.map (radialFrameSection frame r).continuous :=
  rfl

private def radiusPath : Path (0 : unitInterval) 1 where
  toFun := id
  continuous_toFun := continuous_id
  source' := rfl
  target' := rfl

/-- The actual change of base frame at the circle parameter one. -/
def radialFramePath (frame : C(Circle × unitInterval, PositiveFrame V)) :
    Path (frame (1, 0)) (frame (1, 1)) :=
  ((Path.refl (1 : Circle)).prod radiusPath).map frame.continuous

theorem radialFramePath_apply (frame : C(Circle × unitInterval, PositiveFrame V))
    (t : unitInterval) : radialFramePath frame t = frame (1, t) := rfl

/-- The two routes around the sampled annulus induce the same path class
between base frames. -/
theorem radialFrameLoop_homotopic (frame : C(Circle × unitInterval, PositiveFrame V)) :
    ((radialFrameLoop frame 0).trans (radialFramePath frame)).Homotopic
      ((radialFramePath frame).trans (radialFrameLoop frame 1)) := by
  let c := normalTurnCirclePath
  let b := Path.refl (1 : Circle)
  have h : ((c.prod (Path.refl (0 : unitInterval))).trans (b.prod radiusPath)).Homotopic
      ((b.prod radiusPath).trans (c.prod (Path.refl (1 : unitInterval)))) := by
    rw [Path.trans_prod_eq_prod_trans, Path.trans_prod_eq_prod_trans]
    obtain ⟨hc⟩ := (Path.Homotopic.trans_refl c).trans (Path.Homotopic.refl_trans c).symm
    obtain ⟨hr⟩ :=
      (Path.Homotopic.refl_trans radiusPath).trans (Path.Homotopic.trans_refl radiusPath).symm
    exact ⟨Path.Homotopic.prodHomotopy hc hr⟩
  simpa only [c, b, radialFrameLoop, radialFramePath, Path.map_trans] using h.map frame

/-- Comparing monodromy by the lift of the radial base-frame path gives the
same spin bit at the core and at the chosen boundary meridian. -/
theorem radialFrameLoop_monodromyBit (frame : C(Circle × unitInterval, PositiveFrame V))
    (s : SpinLift V) :
    s.monodromyBit (frame (1, 0)) (FundamentalGroup.fromPath ⟦radialFrameLoop frame 0⟧) =
      s.monodromyBit (frame (1, 1)) (FundamentalGroup.fromPath ⟦radialFrameLoop frame 1⟧) := by
  let c := Path.Homotopic.Quotient.mk (radialFrameLoop frame 0)
  let m := Path.Homotopic.Quotient.mk (radialFrameLoop frame 1)
  let r := Path.Homotopic.Quotient.mk (radialFramePath frame)
  have hClasses : c.trans r = r.trans m := Quotient.sound (radialFrameLoop_homotopic frame)
  have hConj (u : s.projection ⁻¹' {frame (1, 0)}) :
      s.covering.monodromy r (s.covering.monodromy c u) =
        s.covering.monodromy m (s.covering.monodromy r u) := by
    rw [← s.covering.monodromy_trans_apply, ← s.covering.monodromy_trans_apply, hClasses]
  have hBit : s.monodromyBit (frame (1, 0)) (FundamentalGroup.fromPath c) = 1 ↔
      s.monodromyBit (frame (1, 1)) (FundamentalGroup.fromPath m) = 1 := by
    rw [s.monodromyBit_eq_one_iff, s.monodromyBit_eq_one_iff]
    constructor
    · intro hc v hv
      obtain ⟨u, rfl⟩ := (s.covering.monodromy_bijective r).surjective v
      exact hc u ((s.covering.monodromy_bijective r).injective ((hConj u).trans hv))
    · intro hm u hu
      exact hm (s.covering.monodromy r u) ((hConj u).symm.trans (congrArg _ hu))
  exact (by decide : ∀ x y : ZMod 2, (x = 1 ↔ y = 1) → x = y) _ _ hBit

end CircleTube

end SmoothPoincare.Master3
