import SmoothPoincare

/-! 3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
R13 / 19-E02 at 28f3f69e6ee6. Realized variant and effort unavailable.
Public types, axiom dependencies and controls on the original unrounded model. -/

open SmoothPoincare.MasterTwo.OneSurvivor
open SmoothPoincare.MasterTwo.CarveOneSurvivorShell (hemisphere)
open scoped ContDiff

#check rayExterior
#print axioms rayExterior
#check no_rawRim_height_derivative
#print axioms no_rawRim_height_derivative
#check flattenRay
#print axioms flattenRay
#check restoreRay
#print axioms restoreRay
#check flattenRay_mem
#print axioms flattenRay_mem
#check restoreRay_mem
#print axioms restoreRay_mem
#check flattenRay_restoreRay
#print axioms flattenRay_restoreRay
#check restoreRay_flattenRay
#print axioms restoreRay_flattenRay
#check continuousAt_flattenRay
#print axioms continuousAt_flattenRay
#check continuousAt_restoreRay
#print axioms continuousAt_restoreRay
#check flatDiskRayHomeomorph
#print axioms flatDiskRayHomeomorph
#check ray_identity_of_outside_base
#print axioms ray_identity_of_outside_base
#check ray_identity_of_radius
#print axioms ray_identity_of_radius
#check ray_smooth_inside_base
#print axioms ray_smooth_inside_base
#check ray_identity_near_positive_rim
#print axioms ray_identity_near_positive_rim
#check ray_smooth_off_rim
#print axioms ray_smooth_off_rim
#check flattenRay_hemisphere
#print axioms flattenRay_hemisphere
#check restoreRay_disk
#print axioms restoreRay_disk
#check flattenRay_height_not_differentiable_at_rim
#print axioms flattenRay_height_not_differentiable_at_rim

example (p : Point) (hp : p ∈ rayExterior) :
    restoreRay (5/4) (flattenRay (5/4) p) = p :=
  restoreRay_flattenRay (by norm_num) hp

example (p : Point) (hp : 0 ≤ p.2) (hs : (5/4 : ℝ)^2 ≤ square p) :
    flattenRay (5/4) p = p ∧ restoreRay (5/4) p = p :=
  ray_identity_of_radius (by norm_num) hp hs

example (x : Horizontal) (hx : ‖x‖ = 1) :
    restoreRay (5/4) (x,0) = hemisphere x ∧
    ¬ DifferentiableWithinAt ℝ (fun p : Point => (flattenRay (5/4) p).2) rayExterior (x,0) :=
  ⟨restoreRay_disk (by norm_num) hx.le, flattenRay_height_not_differentiable_at_rim (by norm_num) x hx⟩
