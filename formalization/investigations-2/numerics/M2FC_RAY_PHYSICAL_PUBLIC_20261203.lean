import SmoothPoincare

/-! Public replay of the 19-E02 physical collar readback on 3 December 2026.
For Edward B. Baker III with OpenAI Codex assistance. Input: the split-rim
request at `28f3f69e6ee6` and the R05 local coordinate exchange.
Actual serving model and effort unavailable. -/

open SmoothPoincare.MasterTwo.OneSurvivor

namespace M2FCRayPhysicalReplay

#check punctureRayNormalize
#print axioms punctureRayNormalize
#check summandRayNormalize
#print axioms summandRayNormalize
#check punctureRayPhysical
#print axioms punctureRayPhysical
#check summandRayPhysical
#print axioms summandRayPhysical
#check punctureRayRead
#print axioms punctureRayRead
#check summandRayRead
#print axioms summandRayRead
#check contDiffAt_punctureRayNormalize
#print axioms contDiffAt_punctureRayNormalize
#check contDiff_summandRayNormalize
#print axioms contDiff_summandRayNormalize
#check square_punctureRayNormalize
#print axioms square_punctureRayNormalize
#check punctureRayNormalize_involutive
#print axioms punctureRayNormalize_involutive
#check summandRayNormalize_smul
#print axioms summandRayNormalize_smul
#check smul_summandRayNormalize
#print axioms smul_summandRayNormalize
#check punctureRayRead_physical
#print axioms punctureRayRead_physical
#check summandRayRead_physical
#print axioms summandRayRead_physical
#check punctureRayPhysical_read
#print axioms punctureRayPhysical_read
#check summandRayPhysical_read
#print axioms summandRayPhysical_read
#check physicalRay_disks
#print axioms physicalRay_disks
#check physicalRay_disk_readbacks
#print axioms physicalRay_disk_readbacks
#check physicalRay_rims
#print axioms physicalRay_rims
#check physicalRay_inward_sides
#print axioms physicalRay_inward_sides
#check punctureRay_identity_of_radius
#print axioms punctureRay_identity_of_radius
#check summandRay_identity_of_radius
#print axioms summandRay_identity_of_radius
#check punctureRayNormalize_exchange
#print axioms punctureRayNormalize_exchange
#check exchange_core_square
#print axioms exchange_core_square
#check punctureRay_core_outside
#print axioms punctureRay_core_outside
#check punctureRay_core_kept
#print axioms punctureRay_core_kept
#check punctureRay_identity_near_core
#print axioms punctureRay_identity_near_core
#check restoreRay_height_not_differentiable_at_rim
#print axioms restoreRay_height_not_differentiable_at_rim

-- Both physical coordinates keep the original rim label.
example (x : Horizontal) (hx : ‖x‖ = 1) :
    punctureRayPhysical (6 / 5) (x, 0) = ((4 : ℝ) • x, 0) ∧
      summandRayPhysical (6 / 5) (x, 0) = ((4 : ℝ) • x, 0) :=
  physicalRay_rims (by norm_num) hx

-- The two poles of the entire interior gluing sphere retain their original
-- physical heights 3 and 1/3 with the corresponding literal foot heights.
example :
    punctureRayRead (6 / 5) (0, 3) = (0, 4 / 3) ∧
      punctureRayPhysical (6 / 5) (0, 12) = (0, 1 / 3) := by
  let north : PunctureSphere := ⟨(0, 2), by norm_num [square]⟩
  let south : PunctureSphere := ⟨(0, -2), by norm_num [square]⟩
  have hn := punctureRay_core_kept (by norm_num : (1 : ℝ) < 6 / 5) (by norm_num) north
  have hs := punctureRay_core_kept (by norm_num : (1 : ℝ) < 6 / 5) (by norm_num) south
  change punctureRayRead (6 / 5) (exchange north.val) = foot north.val ∧
    punctureRayPhysical (6 / 5) (foot north.val) = exchange north.val at hn
  change punctureRayRead (6 / 5) (exchange south.val) = foot south.val ∧
    punctureRayPhysical (6 / 5) (foot south.val) = exchange south.val at hs
  have hNorth : exchange north.val = (0, 3) ∧ foot north.val = (0, 4 / 3) := by
    norm_num [north, exchange, foot, offset, square]
  have hSouth : exchange south.val = (0, 1 / 3) ∧ foot south.val = (0, 12) := by
    norm_num [south, exchange, foot, offset, square]
  rw [hNorth.1, hNorth.2] at hn
  rw [hSouth.1, hSouth.2] at hs
  exact ⟨hn.1, hs.2⟩

end M2FCRayPhysicalReplay
