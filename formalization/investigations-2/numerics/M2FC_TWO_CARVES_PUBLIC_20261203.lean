import SmoothPoincare

/-! Public replay for formal 03 R10 / 19 R03, 3 December 2026.
Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected
Astra/ultra lead and bounded Sol 6.2/ultra readers. Opening base 8d5b15381d80,
CRV E01's ordered positive zero-framed standard pair. -/

open SmoothPoincare.MasterTwo
open scoped ContDiff

namespace M2FCTwoCarvesReplay

/-! ## Enlarged charts and the two orders -/

#check standardCarveFirstChart_coordinates
#print axioms standardCarveFirstChart_coordinates
#check standardCarveSecondChart_coordinates
#print axioms standardCarveSecondChart_coordinates
#check standardCarveFirstChart_coverage
#print axioms standardCarveFirstChart_coverage
#check standardCarveSecondChart_coverage
#print axioms standardCarveSecondChart_coverage
#check standardCarveFirstChart_recover
#print axioms standardCarveFirstChart_recover
#check standardCarveSecondChart_recover
#print axioms standardCarveSecondChart_recover
#check standardCarveFirstChartPoint
#print axioms standardCarveFirstChartPoint
#check standardCarveSecondChartPoint
#print axioms standardCarveSecondChartPoint
#check standardCarveDirectionLevel_charts_disjoint
#print axioms standardCarveDirectionLevel_charts_disjoint
#check standardCarveFlattenOnDirectionLevel_preserves_first
#print axioms standardCarveFlattenOnDirectionLevel_preserves_first
#check standardCarveFlattenSecondOnDirectionLevel_preserves_second
#print axioms standardCarveFlattenSecondOnDirectionLevel_preserves_second
#check standardCarveFlattenOnDirectionLevel_commute
#print axioms standardCarveFlattenOnDirectionLevel_commute
#check standardCarveFlattenBothOnDirectionLevel
#print axioms standardCarveFlattenBothOnDirectionLevel
#check standardCarveFlattenBothOnDirectionLevel_first
#print axioms standardCarveFlattenBothOnDirectionLevel_first
#check standardCarveFlattenBothOnDirectionLevel_second
#print axioms standardCarveFlattenBothOnDirectionLevel_second
#check standardCarveFlattenBothOnDirectionLevel_eq_self
#print axioms standardCarveFlattenBothOnDirectionLevel_eq_self
#check norm_standardRoundedCarve_shellExpand_lt_four
#print axioms norm_standardRoundedCarve_shellExpand_lt_four
#check standardCarveFlattenOnDirectionLevel_injective
#print axioms standardCarveFlattenOnDirectionLevel_injective
#check standardCarveFlattenBothOnDirectionLevel_first_expand
#print axioms standardCarveFlattenBothOnDirectionLevel_first_expand
#check standardCarveFlattenBothOnDirectionLevel_second_expand
#print axioms standardCarveFlattenBothOnDirectionLevel_second_expand
#check standardCarveFlattenBothOnDirectionLevel_injective
#print axioms standardCarveFlattenBothOnDirectionLevel_injective
#check standardCarveFlattenBothOnDirectionLevel_exists_preimage
#print axioms standardCarveFlattenBothOnDirectionLevel_exists_preimage

/-! ## Bounded graph and the physical ball -/

#check standardTwoCarveHeight
#print axioms standardTwoCarveHeight
#check standardTwoCarveExterior
#print axioms standardTwoCarveExterior
#check standardTwoCarveExterior_iff
#print axioms standardTwoCarveExterior_iff
#check standardTwoCarve_boundary_iff
#print axioms standardTwoCarve_boundary_iff
#check standardTwoCarve_deep
#print axioms standardTwoCarve_deep
#check standardCarve_polar_eq_iff
#print axioms standardCarve_polar_eq_iff
#check standardCarve_ball_polar
#print axioms standardCarve_ball_polar
#check standardTwoCarveExterior_bijOn
#print axioms standardTwoCarveExterior_bijOn
#check standardTwoCarveExterior_ball_image
#print axioms standardTwoCarveExterior_ball_image
#check standardTwoCarveExterior_physical_eq_iff
#print axioms standardTwoCarveExterior_physical_eq_iff

/-! ## The signed collar in every direction -/

#check standardRoundedCarve_collar_fringe
#print axioms standardRoundedCarve_collar_fringe
#check standardRoundedCarve_collar_bounds_enlarged
#print axioms standardRoundedCarve_collar_bounds_enlarged
#check standardRoundedCarve_collar_graph
#print axioms standardRoundedCarve_collar_graph
#check standardCarveSphereCollarDomain
#print axioms standardCarveSphereCollarDomain
#check standardCarveSphereCollarLift
#print axioms standardCarveSphereCollarLift
#check standardCarveSphereCollarLift_first
#print axioms standardCarveSphereCollarLift_first
#check standardCarveSphereCollarLift_second
#print axioms standardCarveSphereCollarLift_second
#check standardCarveSphereCollarLift_eq_self_off_charts
#print axioms standardCarveSphereCollarLift_eq_self_off_charts
#check standardCarveSphereCollarLift_flatten
#print axioms standardCarveSphereCollarLift_flatten
#check standardCarveSphereCollarLift_flatten_reverse
#print axioms standardCarveSphereCollarLift_flatten_reverse
#check standardCarveSphereCollarLift_physical
#print axioms standardCarveSphereCollarLift_physical
#check standardCarveSphereCollarLift_boundary
#print axioms standardCarveSphereCollarLift_boundary
#check standardCarveSphereCollarLift_injective
#print axioms standardCarveSphereCollarLift_injective
#check standardCarveSphereCollarValue_local_smooth
#print axioms standardCarveSphereCollarValue_local_smooth
#check contDiffOn_standardCarveSphereCollarValue
#print axioms contDiffOn_standardCarveSphereCollarValue
#check standardTwoCarveExterior_collar_iff
#print axioms standardTwoCarveExterior_collar_iff
#check standardTwoCarve_boundary_lift_iff
#print axioms standardTwoCarve_boundary_lift_iff

#print standardTwoCarveHeight
#print standardCarveFlattenBothOnDirectionLevel
#print standardCarveSphereCollarValue

-- Lifting both Hopf centers at the boundary gives the rounded level one half.
private theorem expand_center :
    standardRoundedCarve.shellExpand (0, 0) = (0, 1 / 2) := by
  simpa using standardRoundedCarve.shellExpand_collar 0 (s := 0) (by norm_num)

example :
    (standardCarveSphereCollarLift (standardCarveFirstChartPoint 1 0 (by simp) (by simp) 0)
      (by change |(0 : ℝ)| < 1 / 64; norm_num)).2 = 1 / 2 := by
  have h := congrArg Prod.snd (standardCarveSphereCollarLift_first
    (θ := 1) (w := 0) (s := 0) (by simp) (by simp) (by norm_num))
  exact h.trans (by change (standardRoundedCarve.shellExpand (0, -(0 : ℝ))).2 = _; rw [neg_zero, expand_center])

example :
    (standardCarveSphereCollarLift (standardCarveSecondChartPoint 1 0 (by simp) (by simp) 0)
      (by change |(0 : ℝ)| < 1 / 64; norm_num)).2 = 1 / 2 := by
  have h := congrArg Prod.snd (standardCarveSphereCollarLift_second
    (θ := 1) (w := 0) (s := 0) (by simp) (by simp) (by norm_num))
  exact h.trans (by change (standardRoundedCarve.shellExpand (0, -(0 : ℝ))).2 = _; rw [neg_zero, expand_center])

-- A concrete unit vector with equal moduli lies strictly outside both enlarged charts.
private noncomputable def diagonal : {x : ℂ × ℂ // ‖x.1‖ ^ 2 + ‖x.2‖ ^ 2 = 1} :=
  ⟨((Real.sqrt (1 / 2) : ℝ), (Real.sqrt (1 / 2) : ℝ)), by
    simp only [Complex.norm_real, Real.norm_of_nonneg (Real.sqrt_nonneg _),
      Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 1 / 2)]
    norm_num⟩

private theorem diagonal_margin :
    1 / 2 ≤ ‖diagonal.val.1‖ ∧ 1 / 2 ≤ ‖diagonal.val.2‖ := by
  have half : 1 / 2 ≤ Real.sqrt (1 / 2 : ℝ) := by
    nlinarith [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 1 / 2), Real.sqrt_nonneg (1 / 2 : ℝ)]
  simpa only [diagonal, Complex.norm_real, Real.norm_of_nonneg (Real.sqrt_nonneg _)] using And.intro half half

example {s : ℝ} (hs : |s| < 1 / 64) :
    standardCarveSphereCollarLift (diagonal, s) hs = (diagonal, -s) :=
  standardCarveSphereCollarLift_eq_self_off_charts _ hs diagonal_margin.1 diagonal_margin.2

-- Positive and negative parameters distinguish the interior and the auxiliary extension.
example (x : {x : ℂ × ℂ // ‖x.1‖ ^ 2 + ‖x.2‖ ^ 2 = 1}) :
    standardCarveSphereCollarLift (x, 1 / 128) (by norm_num) ∈ standardTwoCarveExterior ∧
      standardCarveSphereCollarLift (x, -(1 / 128)) (by norm_num) ∉ standardTwoCarveExterior := by
  rw [standardTwoCarveExterior_collar_iff, standardTwoCarveExterior_collar_iff]
  norm_num

-- The polar bottom is one physical point for every original direction.
example (x : {x : ℂ × ℂ // ‖x.1‖ ^ 2 + ‖x.2‖ ^ 2 = 1}) :
    standardCarveDirectionLevelPhysical (standardCarveFlattenBothOnDirectionLevel (x, -1)) = 0 := by
  rw [standardTwoCarve_deep (by norm_num)]
  simp [standardCarveDirectionLevelPhysical]

end M2FCTwoCarvesReplay
