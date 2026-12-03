import SmoothPoincare

/-! Exact public declarations for Edward B. Baker III, 3 December 2026.
The scalar, form, measure, repair and pointwise identities use the pinned umbrella alone. -/

open SmoothPoincare.QAF

/- RoundCoordinateSplit -/
#check roundCoordInsert
#print roundCoordInsert
#check roundCoordInsert_norm_sq
#print axioms roundCoordInsert_norm_sq
#check roundCoordInsert_eq_smul_add
#print axioms roundCoordInsert_eq_smul_add
#check hasDerivAt_roundCoordInsert
#print axioms hasDerivAt_roundCoordInsert
#check roundCoordSplit
#print roundCoordSplit
#check roundCoordInsert_measurePreserving
#print axioms roundCoordInsert_measurePreserving

/- RoundBallSlicing -/
#check integral_ball_fderiv_coord
#print axioms integral_ball_fderiv_coord

/- CartesianFluxDensity -/
#check cartesianFluxCoefficient
#print cartesianFluxCoefficient
#check extDeriv_apply_eq_sum_fderiv_cartesianFluxCoefficient
#print axioms extDeriv_apply_eq_sum_fderiv_cartesianFluxCoefficient
#check cartesianHelicityForm
#print cartesianHelicityForm
#check cartesianHelicityForm_contDiffOn
#print axioms cartesianHelicityForm_contDiffOn
#check extDeriv_cartesianHelicityForm
#print axioms extDeriv_cartesianHelicityForm
#check curvatureSquare_apply_eq_sum_fderiv_cartesianHelicityFlux
#print axioms curvatureSquare_apply_eq_sum_fderiv_cartesianHelicityFlux

/- RoundShellStokes -/
#check outwardRoundFlux
#print outwardRoundFlux
#check outwardRoundFlux_congr
#print axioms outwardRoundFlux_congr
#check integral_ball_extDeriv_eq_outwardRoundFlux
#print axioms integral_ball_extDeriv_eq_outwardRoundFlux
#check integral_roundShell_extDeriv_eq_outwardFlux_sub
#print axioms integral_roundShell_extDeriv_eq_outwardFlux_sub
#check cartesianGaugeDifferential
#print cartesianGaugeDifferential
#check outwardRoundFlux_cartesianHelicityForm_sub_gauge
#print axioms outwardRoundFlux_cartesianHelicityForm_sub_gauge

/- RoundHelicityVolume -/
#check cartesianCurvatureSquareDensity
#print cartesianCurvatureSquareDensity
#check cartesianCurvatureSquareMeasure
#print cartesianCurvatureSquareMeasure
#check integrableOn_roundShell_curvatureSquareDensity
#print axioms integrableOn_roundShell_curvatureSquareDensity
#check integral_roundShell_curvatureSquare_eq_outwardFlux_sub
#print axioms integral_roundShell_curvatureSquare_eq_outwardFlux_sub
#check roundShell_curvatureSquareMeasure_eq_outwardFlux_sub
#print axioms roundShell_curvatureSquareMeasure_eq_outwardFlux_sub
#check finiteCurvatureSquareVolume_iff_outwardFlux_lowerBound
#print axioms finiteCurvatureSquareVolume_iff_outwardFlux_lowerBound
#check outwardRoundFlux_cartesianHelicityForm_mono
#print axioms outwardRoundFlux_cartesianHelicityForm_mono
#check finiteCurvatureSquareVolume_iff_sparseOutwardFlux_lowerBound
#print axioms finiteCurvatureSquareVolume_iff_sparseOutwardFlux_lowerBound

/- RoundRelativeRepair -/
#check outwardRoundFlux_cartesianHelicityForm_pos_of_relativeRepair
#print axioms outwardRoundFlux_cartesianHelicityForm_pos_of_relativeRepair
#check roundShell_finiteVolume_of_relativeRepairs
#print axioms roundShell_finiteVolume_of_relativeRepairs

/- TameHermitianSquare -/
#check tameHermitian_wedge_square
#print axioms tameHermitian_wedge_square
#check tameHermitian_wedge_square_pos_and_antiInvariant_bound
#print axioms tameHermitian_wedge_square_pos_and_antiInvariant_bound
#check tameHermitian_wedge_square_change_basis
#print axioms tameHermitian_wedge_square_change_basis

namespace HermitianSquareReplay

open ContinuousAlternatingMap Module SmoothPoincare.MasterTwo

local notation "b" => weightedCartesianTangentBasis

private noncomputable def fromCoefficients (u : Fin 6 → ℝ) : PoleTwoForm :=
  flatCoordinateFormEquiv.symm u

example : let F := fromCoefficients ![1, 0, 0, 0, 0, 1]
    (F ∧[ℝ] F) b = 2 := by
  change orientedSquare (fromCoefficients ![1, 0, 0, 0, 0, 1]) = 2
  rw [orientedSquare_eq_coordinates]
  simp only [fromCoefficients, ContinuousLinearEquiv.apply_symm_apply]
  norm_num [flatCoordinateTopWedge]

example (p q : ℝ) : let B := fromCoefficients ![0, p, q, q, -p, 0]
    (B ∧[ℝ] B) b = 2 * (p ^ 2 + q ^ 2) := by
  change orientedSquare (fromCoefficients ![0, p, q, q, -p, 0]) = _
  rw [orientedSquare_eq_coordinates]
  simp only [fromCoefficients, ContinuousLinearEquiv.apply_symm_apply]
  simp [flatCoordinateTopWedge]
  ring

end HermitianSquareReplay
