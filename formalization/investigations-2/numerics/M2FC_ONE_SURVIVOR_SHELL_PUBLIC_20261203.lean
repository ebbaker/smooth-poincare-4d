import SmoothPoincare

/-! Public replay of the 19-E02 one-survivor Euclidean block, 3 December 2026.
For Edward B. Baker III with OpenAI Codex assistance. Owner 19 R04 and CRV B03
are the inputs. Selected Astra/ultra lead and bounded Sol 6.2/ultra execution.
Realized execution telemetry unavailable. -/

open SmoothPoincare.MasterTwo.CarveOneSurvivorShell
open scoped ContDiff

namespace M2FCOneSurvivorShellReplay

#check Tangential
#print axioms Tangential
#check Ambient
#print axioms Ambient
#check radius
#print axioms radius
#check shell
#print axioms shell
#check attachingFace
#print axioms attachingFace
#check hemisphere
#print axioms hemisphere
#check radial
#print axioms radial
#check radialInv
#print axioms radialInv
#check radius_hemisphere
#print axioms radius_hemisphere
#check radius_smul
#print axioms radius_smul
#check radius_radial
#print axioms radius_radial
#check hemisphere_height_nonneg_iff
#print axioms hemisphere_height_nonneg_iff
#check hemisphere_height_zero_iff
#print axioms hemisphere_height_zero_iff
#check radialInv_radial
#print axioms radialInv_radial
#check radial_radialInv
#print axioms radial_radialInv
#check image_hemisphere_ball
#print axioms image_hemisphere_ball
#check outerCollar
#print axioms outerCollar
#check outerCollarInv
#print axioms outerCollarInv
#check innerCollar
#print axioms innerCollar
#check innerCollarInv
#print axioms innerCollarInv
#check radialInv_outerCollar
#print axioms radialInv_outerCollar
#check outerCollarInv_outerCollar
#print axioms outerCollarInv_outerCollar
#check outerCollar_outerCollarInv
#print axioms outerCollar_outerCollarInv
#check radius_outerCollar
#print axioms radius_outerCollar
#check radius_innerCollar
#print axioms radius_innerCollar
#check innerCollarInv_innerCollar
#print axioms innerCollarInv_innerCollar
#check innerCollar_innerCollarInv
#print axioms innerCollar_innerCollarInv
#check outerCollar_mem_shell_iff
#print axioms outerCollar_mem_shell_iff
#check innerCollar_mem_shell_iff
#print axioms innerCollar_mem_shell_iff
#check radius_innerCollar_lt_outerCollar
#print axioms radius_innerCollar_lt_outerCollar
#check outerCollar_mem_attachingFace_iff
#print axioms outerCollar_mem_attachingFace_iff
#check hemisphere_rim
#print axioms hemisphere_rim
#check hasDerivAt_outerCollar
#print axioms hasDerivAt_outerCollar
#check hasDerivAt_innerCollar
#print axioms hasDerivAt_innerCollar
#check contDiff_radial
#print axioms contDiff_radial
#check contDiffAt_radialInv
#print axioms contDiffAt_radialInv
#check contDiff_outerCollar
#print axioms contDiff_outerCollar
#check contDiffAt_outerCollarInv
#print axioms contDiffAt_outerCollarInv
#check contDiff_innerCollar
#print axioms contDiff_innerCollar
#check contDiffAt_innerCollarInv
#print axioms contDiffAt_innerCollarInv
#check UnitDirection
#print axioms UnitDirection
#check shellProductHomeomorph
#print axioms shellProductHomeomorph

-- The full rim returns to the same angular vector and depth. Both signed
-- sides extend as smooth ambient maps. On the shell they recover exactly the
-- inward half, including zero.
example (u : Tangential) (hu : ‖u‖ = 1) (s : ℝ) (hs : |s| < 1 / 8) :
    outerCollar (u, s) = ((1 - s) • u, 0) ∧ outerCollarInv (outerCollar (u, s)) = (u, s) ∧
      (outerCollar (u, s) ∈ shell ↔ 0 ≤ s) := by
  obtain ⟨_, hb⟩ := abs_lt.mp hs
  refine ⟨?_, outerCollarInv_outerCollar (by change s < 1; linarith), outerCollar_mem_shell_iff hs⟩
  simp [outerCollar, radial, hemisphere_rim hu]

-- An actual shell point outside both seams and outside the angular chart
-- still has an inverse on the product collar over the whole inner sphere.
example :
    (0, -(3 / 4 : ℝ)) ∈ shell ∧ (0, -(3 / 4 : ℝ)) ∉ attachingFace ∧
      innerCollarInv (0, -(3 / 4 : ℝ)) = ((0, (-1 : ℝ)), 1 / 4) := by
  have hs : radius ((0, (-1 : ℝ)) : Ambient) = 1 := by norm_num [radius]
  have hp : innerCollar (((0, (-1 : ℝ)), 1 / 4) : Ambient × ℝ) = (0, -(3 / 4 : ℝ)) := by
    norm_num [innerCollar]
  have hr : radius ((0, -(3 / 4 : ℝ)) : Ambient) = 3 / 4 := by
    have h := radius_innerCollar (p := (((0, -1), 1 / 4) : Ambient × ℝ)) hs (by norm_num)
    rw [hp] at h
    linarith
  refine ⟨?_, ?_, ?_⟩
  · change (1 / 2 : ℝ) ≤ radius (0, -(3 / 4 : ℝ)) ∧ radius (0, -(3 / 4 : ℝ)) ≤ 1
    rw [hr]
    norm_num
  · intro he
    have hne : (3 / 4 : ℝ) ≠ 1 := by norm_num
    exact hne (hr.symm.trans he.1)
  · rw [← hp]
    exact innerCollarInv_innerCollar (p := (((0, -1), 1 / 4) : Ambient × ℝ)) hs (by norm_num)

-- At opposite signed depths the two actual faces have opposite radial
-- velocities, with both inward directions read from the retained shell.
example (u : Tangential) :
    HasDerivAt (fun s : ℝ => outerCollar (u, s)) (-hemisphere u) (1 / 16) ∧
      HasDerivAt (fun s : ℝ => innerCollar (hemisphere u, s)) (hemisphere u) (-(1 / 16)) :=
  ⟨hasDerivAt_outerCollar u _, hasDerivAt_innerCollar (hemisphere u) _⟩

end M2FCOneSurvivorShellReplay
