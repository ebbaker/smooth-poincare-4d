import SmoothPoincare

/-! Public-import type and axiom audit for Edward B. Baker III, 29 November 2026.
Run from formalization with `lake env lean investigations-2/numerics/PUBLIC_IMPORT_AUDIT_20261129.lean`.
The checked output is stored beside this file. -/

#check SmoothPoincare.MasterTwo.PoleModel
#print axioms SmoothPoincare.MasterTwo.PoleModel

#check SmoothPoincare.MasterTwo.MarkedPuncture
#print axioms SmoothPoincare.MasterTwo.MarkedPuncture

#check SmoothPoincare.MasterTwo.SmoothPoleChart
#print axioms SmoothPoincare.MasterTwo.SmoothPoleChart

#check SmoothPoincare.MasterTwo.euclideanPoleChart
#print axioms SmoothPoincare.MasterTwo.euclideanPoleChart

#check SmoothPoincare.MasterTwo.PoleCovector
#print axioms SmoothPoincare.MasterTwo.PoleCovector

#check SmoothPoincare.MasterTwo.CovariantPoleTensor
#print axioms SmoothPoincare.MasterTwo.CovariantPoleTensor

#check SmoothPoincare.MasterTwo.PoleFibreScale
#print axioms SmoothPoincare.MasterTwo.PoleFibreScale

#check SmoothPoincare.MasterTwo.PoleFibreScale.star
#print axioms SmoothPoincare.MasterTwo.PoleFibreScale.star

#check SmoothPoincare.MasterTwo.PoleFibreScale.negativeResidue
#print axioms SmoothPoincare.MasterTwo.PoleFibreScale.negativeResidue

#check SmoothPoincare.MasterTwo.PoleFibreScale.mem_negativeResidue
#print axioms SmoothPoincare.MasterTwo.PoleFibreScale.mem_negativeResidue

#check SmoothPoincare.MasterTwo.quarticGrowthSubmodule
#print axioms SmoothPoincare.MasterTwo.quarticGrowthSubmodule

#check SmoothPoincare.MasterTwo.mem_quarticGrowthSubmodule
#print axioms SmoothPoincare.MasterTwo.mem_quarticGrowthSubmodule

#check SmoothPoincare.MasterTwo.PoleRemainderBounds
#print axioms SmoothPoincare.MasterTwo.PoleRemainderBounds

#check SmoothPoincare.MasterTwo.poleRemainderBounds_zero
#print axioms SmoothPoincare.MasterTwo.poleRemainderBounds_zero

#check SmoothPoincare.MasterTwo.poleInversion
#print axioms SmoothPoincare.MasterTwo.poleInversion

#check SmoothPoincare.MasterTwo.poleInversion_eq
#print axioms SmoothPoincare.MasterTwo.poleInversion_eq

#check SmoothPoincare.MasterTwo.poleInversion_involutive
#print axioms SmoothPoincare.MasterTwo.poleInversion_involutive

#check SmoothPoincare.MasterTwo.poleInversion_orthogonal
#print axioms SmoothPoincare.MasterTwo.poleInversion_orthogonal

#check SmoothPoincare.MasterTwo.poleInversion_smul
#print axioms SmoothPoincare.MasterTwo.poleInversion_smul

#check SmoothPoincare.MasterTwo.poleInversion_similarity
#print axioms SmoothPoincare.MasterTwo.poleInversion_similarity

#check SmoothPoincare.MasterTwo.hasFDerivAt_poleInversion
#print axioms SmoothPoincare.MasterTwo.hasFDerivAt_poleInversion

#check SmoothPoincare.MasterTwo.poleReflection_det
#print axioms SmoothPoincare.MasterTwo.poleReflection_det

#check SmoothPoincare.MasterTwo.det_fderiv_poleInversion_neg
#print axioms SmoothPoincare.MasterTwo.det_fderiv_poleInversion_neg

#check SmoothPoincare.MasterTwo.poleSimilarityExtension
#print axioms SmoothPoincare.MasterTwo.poleSimilarityExtension

#check SmoothPoincare.MasterTwo.poleSimilarityExtension_apply
#print axioms SmoothPoincare.MasterTwo.poleSimilarityExtension_apply

#check SmoothPoincare.MasterTwo.poleSimilarityExtension_agrees
#print axioms SmoothPoincare.MasterTwo.poleSimilarityExtension_agrees

#check SmoothPoincare.MasterTwo.fillPuncture
#print axioms SmoothPoincare.MasterTwo.fillPuncture

#check SmoothPoincare.MasterTwo.existsSmoothPunctureExtension
#print axioms SmoothPoincare.MasterTwo.existsSmoothPunctureExtension

#check SmoothPoincare.MasterTwo.saddleNormalForm_completeSquare
#print axioms SmoothPoincare.MasterTwo.saddleNormalForm_completeSquare

#check SmoothPoincare.MasterTwo.saddleNormalForm_coefficient_ge
#print axioms SmoothPoincare.MasterTwo.saddleNormalForm_coefficient_ge

#check SmoothPoincare.MasterTwo.saddleNormalForm_pos
#print axioms SmoothPoincare.MasterTwo.saddleNormalForm_pos

#check SmoothPoincare.MasterTwo.densityNetCriterion
#print axioms SmoothPoincare.MasterTwo.densityNetCriterion

#check SmoothPoincare.MasterTwo.BallKernelSpace
#print axioms SmoothPoincare.MasterTwo.BallKernelSpace

#check SmoothPoincare.MasterTwo.quarticBallKernel
#print axioms SmoothPoincare.MasterTwo.quarticBallKernel

#check SmoothPoincare.MasterTwo.quarticBallKernel_massIntervalMoment
#print axioms SmoothPoincare.MasterTwo.quarticBallKernel_massIntervalMoment

#check SmoothPoincare.MasterTwo.quarticBallKernel_sqIntervalMoment
#print axioms SmoothPoincare.MasterTwo.quarticBallKernel_sqIntervalMoment

#check SmoothPoincare.MasterTwo.quarticBallKernel_derivIntervalMoment
#print axioms SmoothPoincare.MasterTwo.quarticBallKernel_derivIntervalMoment

#check SmoothPoincare.MasterTwo.quarticBallKernel_mass
#print axioms SmoothPoincare.MasterTwo.quarticBallKernel_mass

#check SmoothPoincare.MasterTwo.quarticBallKernel_sq
#print axioms SmoothPoincare.MasterTwo.quarticBallKernel_sq

#check SmoothPoincare.MasterTwo.quarticBallKernel_derivSq
#print axioms SmoothPoincare.MasterTwo.quarticBallKernel_derivSq

#check SmoothPoincare.MasterTwo.quarticBallKernelMoments
#print axioms SmoothPoincare.MasterTwo.quarticBallKernelMoments
