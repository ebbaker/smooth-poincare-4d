import SmoothPoincare

-- Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
-- Input 8b71c689. Selected lead GPT-6.2 Astra/ultra. Actual serving settings unavailable.
-- All loaded public names in the five modules, enumerated from the compiled environment.
set_option pp.maxSteps 1000000

-- SmoothPoincare.MasterTwo.AnnularNormalEndInverse
#check @SmoothPoincare.MasterTwo.MarkedCartesianAtlas.uniform_midpoint_annularEstimate_on_normal_end
#print axioms SmoothPoincare.MasterTwo.MarkedCartesianAtlas.uniform_midpoint_annularEstimate_on_normal_end
#check @SmoothPoincare.MasterTwo.MarkedFiniteAtlasNorms.inverse_of_global_inputs_on_normal_end
#print axioms SmoothPoincare.MasterTwo.MarkedFiniteAtlasNorms.inverse_of_global_inputs_on_normal_end
#check @SmoothPoincare.MasterTwo.markedNormalEndAnnularInputs
#print axioms SmoothPoincare.MasterTwo.markedNormalEndAnnularInputs

-- SmoothPoincare.MasterTwo.AnnularPointwiseEmbedding
#check @SmoothPoincare.MasterTwo.annularPointwiseConstant
#print axioms SmoothPoincare.MasterTwo.annularPointwiseConstant
#check @SmoothPoincare.MasterTwo.annularPointwiseEstimate
#print axioms SmoothPoincare.MasterTwo.annularPointwiseEstimate
#check @SmoothPoincare.MasterTwo.markedAnnularEmbeddingInput
#print axioms SmoothPoincare.MasterTwo.markedAnnularEmbeddingInput

-- SmoothPoincare.MasterTwo.AnnularPointwiseFourierBound
#check @SmoothPoincare.MasterTwo.annularPointwise_le_weightedFourier
#print axioms SmoothPoincare.MasterTwo.annularPointwise_le_weightedFourier
#check @SmoothPoincare.MasterTwo.annular_inverse_weight_integrable
#print axioms SmoothPoincare.MasterTwo.annular_inverse_weight_integrable
#check @SmoothPoincare.MasterTwo.annular_weighted_fourier_integrable
#print axioms SmoothPoincare.MasterTwo.annular_weighted_fourier_integrable

-- SmoothPoincare.MasterTwo.ProperPatchTailBudget
#check @SmoothPoincare.MasterTwo.pilotAngularTailBudget
#print axioms SmoothPoincare.MasterTwo.pilotAngularTailBudget
#check @SmoothPoincare.MasterTwo.pilotAngularTailBudget_lt
#print axioms SmoothPoincare.MasterTwo.pilotAngularTailBudget_lt
#check @SmoothPoincare.MasterTwo.pilotAngularTail_le_of_modes
#print axioms SmoothPoincare.MasterTwo.pilotAngularTail_le_of_modes
#check @SmoothPoincare.MasterTwo.pilotProduct_lowerBound_of_low_modes
#print axioms SmoothPoincare.MasterTwo.pilotProduct_lowerBound_of_low_modes

-- SmoothPoincare.MasterTwo.ProperPatchTrace
#check @SmoothPoincare.MasterTwo.pilotProperPatch
#print axioms SmoothPoincare.MasterTwo.pilotProperPatch
#check @SmoothPoincare.MasterTwo.pilotProperPatchAngularFace
#print axioms SmoothPoincare.MasterTwo.pilotProperPatchAngularFace
#check @SmoothPoincare.MasterTwo.pilotProperPatchAngularMax
#print axioms SmoothPoincare.MasterTwo.pilotProperPatchAngularMax
#check @SmoothPoincare.MasterTwo.pilotProperPatchCorner
#print axioms SmoothPoincare.MasterTwo.pilotProperPatchCorner
#check @SmoothPoincare.MasterTwo.pilotProperPatchDiskFace
#print axioms SmoothPoincare.MasterTwo.pilotProperPatchDiskFace
#check @SmoothPoincare.MasterTwo.pilotProperPatchDiskMax
#print axioms SmoothPoincare.MasterTwo.pilotProperPatchDiskMax
#check @SmoothPoincare.MasterTwo.pilotProperPatchTrial
#print axioms SmoothPoincare.MasterTwo.pilotProperPatchTrial
#check @SmoothPoincare.MasterTwo.pilotProperPatchTrialMin
#print axioms SmoothPoincare.MasterTwo.pilotProperPatchTrialMin
#check @SmoothPoincare.MasterTwo.pilotProperPatch_angular_max
#print axioms SmoothPoincare.MasterTwo.pilotProperPatch_angular_max
#check @SmoothPoincare.MasterTwo.pilotProperPatch_corner_max
#print axioms SmoothPoincare.MasterTwo.pilotProperPatch_corner_max
#check @SmoothPoincare.MasterTwo.pilotProperPatch_disk_max
#print axioms SmoothPoincare.MasterTwo.pilotProperPatch_disk_max
#check @SmoothPoincare.MasterTwo.pilotProperPatch_frontier
#print axioms SmoothPoincare.MasterTwo.pilotProperPatch_frontier
#check @SmoothPoincare.MasterTwo.pilotProperPatch_lowerBound
#print axioms SmoothPoincare.MasterTwo.pilotProperPatch_lowerBound
#check @SmoothPoincare.MasterTwo.pilotProperPatch_trial_minBound
#print axioms SmoothPoincare.MasterTwo.pilotProperPatch_trial_minBound
#check @SmoothPoincare.MasterTwo.pilotProperPatch_zeroReconstructionFails
#print axioms SmoothPoincare.MasterTwo.pilotProperPatch_zeroReconstructionFails
