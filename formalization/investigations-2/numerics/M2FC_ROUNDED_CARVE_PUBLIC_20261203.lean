import SmoothPoincare

/-! Independent public-import controls for formal 03 R09 / owner 19 R02.
For Edward B. Baker III, 3 December 2026. OpenAI Codex, selected Astra/ultra
lead, Sol 6.2/ultra bounded readers. Opening checkout b707ea99dfa8 with the
formal R08 working tree. The shell is CRV E01's standard first attachment.
-/

open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Topology

namespace M2FCRoundedCarveReplay

/-! ## The normalized smoothing, height and cutoff -/

#check crvMollifier
#print axioms crvMollifier
#check integral_crvMollifier
#print axioms integral_crvMollifier
#check crvRegularizedPositivePart
#print axioms crvRegularizedPositivePart
#check regularizedPositivePart_crv
#print axioms regularizedPositivePart_crv
#check roundedCarveProfile_eq_half
#print axioms roundedCarveProfile_eq_half
#check contDiff_roundedCarveProfile
#print axioms contDiff_roundedCarveProfile
#check roundedCarveProfile_nonneg
#print axioms roundedCarveProfile_nonneg
#check roundedCarveProfile_le
#print axioms roundedCarveProfile_le
#check roundedCarveProfile_eq_zero
#print axioms roundedCarveProfile_eq_zero
#check contDiff_roundedCarveCutoff
#print axioms contDiff_roundedCarveCutoff
#check monotone_roundedCarveCutoff
#print axioms monotone_roundedCarveCutoff
#check roundedCarveCutoff_eq_zero
#print axioms roundedCarveCutoff_eq_zero
#check roundedCarveCutoff_eq_one
#print axioms roundedCarveCutoff_eq_one

/-! ## The joint inverse and its two support tests -/

#check RoundedCarveProfile.fiber_deriv_ge_one
#print axioms RoundedCarveProfile.fiber_deriv_ge_one
#check RoundedCarveProfile.fiber_bijective
#print axioms RoundedCarveProfile.fiber_bijective
#check RoundedCarveProfile.forward_flatten
#print axioms RoundedCarveProfile.forward_flatten
#check RoundedCarveProfile.flatten_forward
#print axioms RoundedCarveProfile.flatten_forward
#check RoundedCarveProfile.contDiff_flatten
#print axioms RoundedCarveProfile.contDiff_flatten
#check RoundedCarveProfile.flatten_snd_le_zero_iff
#print axioms RoundedCarveProfile.flatten_snd_le_zero_iff
#check RoundedCarveProfile.flatten_snd_lt_zero_iff
#print axioms RoundedCarveProfile.flatten_snd_lt_zero_iff
#check RoundedCarveProfile.flatten_snd_eq_zero_iff
#print axioms RoundedCarveProfile.flatten_snd_eq_zero_iff
#check RoundedCarveProfile.flatten_eq_self_of_deep
#print axioms RoundedCarveProfile.flatten_eq_self_of_deep
#check RoundedCarveProfile.flatten_eq_self_of_height_eq_zero
#print axioms RoundedCarveProfile.flatten_eq_self_of_height_eq_zero

/-! ## The oriented physical chart on the concrete profile -/

#check standardRoundedCarve
#print axioms standardRoundedCarve
#check standardInverseCarveChart
#print axioms standardInverseCarveChart
#check standardInverseCarve_center_faces
#print axioms standardInverseCarve_center_faces
#check RoundedCarveProfile.shellFlatten_det_mul_shellExpand_det
#print axioms RoundedCarveProfile.shellFlatten_det_mul_shellExpand_det
#check RoundedCarveProfile.shellExpand_angle_det_pos
#print axioms RoundedCarveProfile.shellExpand_angle_det_pos
#check RoundedCarveProfile.shellFlatten_angle_det_pos
#print axioms RoundedCarveProfile.shellFlatten_angle_det_pos
#check standardRoundedCarve_shell_bounds
#print axioms standardRoundedCarve_shell_bounds
#check standardRoundedCarve_collar_bounds
#print axioms standardRoundedCarve_collar_bounds
#check standardInverseCarveBallValue_collar
#print axioms standardInverseCarveBallValue_collar

/-! ## The angular support and assembly of the spectator -/

#check roundedCarveFirstAttachment_norm_sq
#print axioms roundedCarveFirstAttachment_norm_sq
#check roundedCarveSecondAttachment_norm_sq
#print axioms roundedCarveSecondAttachment_norm_sq
#check roundedCarveSectors_disjoint
#print axioms roundedCarveSectors_disjoint
#check roundedCarveSecondAttachment_radial_mem_sector
#print axioms roundedCarveSecondAttachment_radial_mem_sector
#check roundedCarveSpectator_fixed
#print axioms roundedCarveSpectator_fixed
#check RoundedCarveProfile.shellMaps_eq_self
#print axioms RoundedCarveProfile.shellMaps_eq_self
#check RoundedCarveProfile.forward_mem_shellCarrier
#print axioms RoundedCarveProfile.forward_mem_shellCarrier
#check RoundedCarveProfile.shellHomeomorph_on_seam
#print axioms RoundedCarveProfile.shellHomeomorph_on_seam
#check RoundedCarveProfile.adjoinRoundedShell
#print axioms RoundedCarveProfile.adjoinRoundedShell
#check RoundedCarveProfile.adjoinRoundedShell_rest
#print axioms RoundedCarveProfile.adjoinRoundedShell_rest
#check standardCarveDirectionLevelFlatten_first
#print axioms standardCarveDirectionLevelFlatten_first
#check standardCarveDirectionLevelFlatten_second
#print axioms standardCarveDirectionLevelFlatten_second
#check standardCarveDirectionLevelFlatten_unit
#print axioms standardCarveDirectionLevelFlatten_unit
#check standardCarveFlattenOnDirectionLevel_seam
#print axioms standardCarveFlattenOnDirectionLevel_seam
#check standardCarveFlattenWithSpectator_handle
#print axioms standardCarveFlattenWithSpectator_handle
#check standardCarveFlattenWithSpectator_directionLevel
#print axioms standardCarveFlattenWithSpectator_directionLevel

#print crvRegularizedPositivePart
#print standardInverseCarveChart

-- Both radial endpoints and both time endpoints belong to the stated plateaus.
example {u : ℂ} (hu : ‖u‖ = Real.exp (-(17 / 32 : ℝ))) :
    standardRoundedCarve.height u = 1 / 2 :=
  roundedCarveProfile_eq_half (regularizedPositivePart_crv (by norm_num)) hu.le

example {u : ℂ} (hu : ‖u‖ = Real.exp (1 / 32 : ℝ)) :
    standardRoundedCarve.height u = 0 := standardRoundedCarve_outer u hu.ge

example : standardRoundedCarve.cutoff (-(1 / 16)) = 0 :=
  standardRoundedCarve.cutoff_deep _ le_rfl

example : standardRoundedCarve.cutoff (-(1 / 32)) = 1 :=
  standardRoundedCarve.cutoff_upper _ le_rfl

-- The old face is strictly between the fixed deep plateau and the ball boundary.
example : -(1 / 16 : ℝ) < (standardRoundedCarve.shellFlatten (0, 0)).2 ∧
    (standardRoundedCarve.shellFlatten (0, 0)).2 < 0 := by
  refine ⟨?_, standardRoundedCarve.shellFlatten_old_face 0 (by simp)⟩
  change -(1 / 16 : ℝ) < (standardRoundedCarve.flatten (RoundedCarveProfile.shellShear (0, 0))).2
  apply (standardRoundedCarve.fiber_strictMono _).lt_iff_lt.mp
  rw [standardRoundedCarve.fiber_flatten_snd,
    standardRoundedCarve.fiber_eq_self_of_deep _ le_rfl]
  norm_num [RoundedCarveProfile.shellShear]

-- Positive orientation at the actual four-dimensional flattening, and the inverse.
example (p : ℝ × (ℂ × ℝ)) : 0 < (fderiv ℝ standardInverseCarveChart p).det :=
  standardRoundedCarve.shellFlatten_angle_det_pos p

example (p : ℝ × (ℂ × ℝ)) : 0 < (fderiv ℝ standardInverseCarveChart.symm p).det :=
  standardRoundedCarve.shellExpand_angle_det_pos p

-- The exact old radial marking is attained from either side of the new graph.
example (z w : ℂ) :
    let s : ℝ := -(1 / 128)
    let u := Real.exp s • w
    let t := -s + standardRoundedCarve.height u
    standardInverseCarveBallValue z (Real.exp t • u, t) =
      (1 - s) • roundedCarveFirstAttachment z w :=
  standardInverseCarveBallValue_collar z w (by norm_num)

example (z w : ℂ) :
    let s : ℝ := 1 / 128
    let u := Real.exp s • w
    let t := -s + standardRoundedCarve.height u
    standardInverseCarveBallValue z (Real.exp t • u, t) =
      (1 - s) • roundedCarveFirstAttachment z w :=
  standardInverseCarveBallValue_collar z w (by norm_num)

-- Use the overlap and the carried seam in a quotient with an arbitrary rest.
example {X : Type*} [TopologicalSpace X]
    (seam : Circle × RoundedCarveProfile.ShellOverlap → X) (x : X) :
    let g := standardRoundedCarve.adjoinRoundedShell standardRoundedCarve_outer seam
    g.symm (DifferentialGeometry.Topology.adjunctionLower seam x) =
      DifferentialGeometry.Topology.adjunctionLower seam x :=
  (standardRoundedCarve.adjoinRoundedShell_rest standardRoundedCarve_outer seam x).2

-- The stationary neighborhood includes the spectator annulus and both sides
-- of its attaching face. This instance lies outside its closed unit disk.
example (t : ℝ) : standardCarveDirectionLevelFlatten =ᶠ[
    𝓝 (roundedCarveSecondAttachment 1 (3 : ℂ), t)] id :=
  (standardCarveDirectionLevelFlatten_second (θ := 1) (w := 3)
    (by simp) (by norm_num) t).2

-- A point on the proper spectator cocore's belt edge survives literally.
example (w : ℂ) (hw : ‖w‖ = 1) :
    let p : StandardCarveSpectatorBidisk := (⟨0, by simp⟩, ⟨w, hw.le⟩)
    let x := DifferentialGeometry.Topology.adjunctionCell standardCarveSpectatorFaceInclusion
      standardCarveSpectatorSeam p
    standardCarveFlattenWithSpectator x = x :=
  standardCarveFlattenWithSpectator_handle _

end M2FCRoundedCarveReplay
