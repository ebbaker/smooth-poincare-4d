import SmoothPoincare

-- Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
-- Input 9e10244. Selected lead GPT-6.2 Astra/ultra. Actual serving settings unavailable.
-- Compiled public constants of the new and revised modules in this milestone.
set_option pp.maxSteps 1000000

-- SmoothPoincare.MasterTwo.AnnularCutoffInverse
#check @SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput
#print axioms SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput
#check @SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.casesOn
#print axioms SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.casesOn
#check @SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.ctorIdx
#print axioms SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.ctorIdx
#check @SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.embedConstant
#print axioms SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.embedConstant
#check @SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.embedNonneg
#print axioms SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.embedNonneg
#check @SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.innerEmbedding
#print axioms SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.innerEmbedding
#check @SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.mk
#print axioms SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.mk
#check @SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.mk.inj
#print axioms SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.mk.inj
#check @SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.mk.injEq
#print axioms SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.mk.injEq
#check @SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.mk.noConfusion
#print axioms SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.mk.noConfusion
#check @SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.mk.sizeOf_spec
#print axioms SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.mk.sizeOf_spec
#check @SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.noConfusion
#print axioms SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.noConfusion
#check @SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.noConfusionType
#print axioms SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.noConfusionType
#check @SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.rec
#print axioms SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.rec
#check @SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.recOn
#print axioms SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.recOn
#check @SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.toCutoffEmbeddingInputs
#print axioms SmoothPoincare.MasterTwo.MarkedAnnularEmbeddingInput.toCutoffEmbeddingInputs
#check @SmoothPoincare.MasterTwo.MarkedFiniteAtlasNorms.inverse_of_embedding_and_global_inputs
#print axioms SmoothPoincare.MasterTwo.MarkedFiniteAtlasNorms.inverse_of_embedding_and_global_inputs
#check @SmoothPoincare.MasterTwo.exists_markedAnnularCutoffEstimate
#print axioms SmoothPoincare.MasterTwo.exists_markedAnnularCutoffEstimate

-- SmoothPoincare.MasterTwo.AnnularCutoffNorm
#check @SmoothPoincare.MasterTwo.annularSobolevNorm_zero_cutoff_le
#print axioms SmoothPoincare.MasterTwo.annularSobolevNorm_zero_cutoff_le
#check @SmoothPoincare.MasterTwo.fixedAnnularCut_smooth_compact
#print axioms SmoothPoincare.MasterTwo.fixedAnnularCut_smooth_compact

-- SmoothPoincare.MasterTwo.AnnularCutoffRows
#check @SmoothPoincare.MasterTwo.annularCut_eventually_zero
#print axioms SmoothPoincare.MasterTwo.annularCut_eventually_zero
#check @SmoothPoincare.MasterTwo.annularCutoffCommutator
#print axioms SmoothPoincare.MasterTwo.annularCutoffCommutator
#check @SmoothPoincare.MasterTwo.annularCutoffCommutator_eq_fromRows
#print axioms SmoothPoincare.MasterTwo.annularCutoffCommutator_eq_fromRows
#check @SmoothPoincare.MasterTwo.annularCutoffFromRows
#print axioms SmoothPoincare.MasterTwo.annularCutoffFromRows
#check @SmoothPoincare.MasterTwo.annularCutoffFromRows.eq_1
#print axioms SmoothPoincare.MasterTwo.annularCutoffFromRows.eq_1
#check @SmoothPoincare.MasterTwo.annularCutoffFromRows_eventually_zero
#print axioms SmoothPoincare.MasterTwo.annularCutoffFromRows_eventually_zero
#check @SmoothPoincare.MasterTwo.annularCutoffJet
#print axioms SmoothPoincare.MasterTwo.annularCutoffJet
#check @SmoothPoincare.MasterTwo.annularCutoffJet.eq_1
#print axioms SmoothPoincare.MasterTwo.annularCutoffJet.eq_1

-- SmoothPoincare.MasterTwo.AnnularCutoffRowsBound
#check @SmoothPoincare.MasterTwo.AnnularCutoffRowBound
#print axioms SmoothPoincare.MasterTwo.AnnularCutoffRowBound
#check @SmoothPoincare.MasterTwo.AnnularCutoffRowBound.casesOn
#print axioms SmoothPoincare.MasterTwo.AnnularCutoffRowBound.casesOn
#check @SmoothPoincare.MasterTwo.AnnularCutoffRowBound.compact
#print axioms SmoothPoincare.MasterTwo.AnnularCutoffRowBound.compact
#check @SmoothPoincare.MasterTwo.AnnularCutoffRowBound.mk
#print axioms SmoothPoincare.MasterTwo.AnnularCutoffRowBound.mk
#check @SmoothPoincare.MasterTwo.AnnularCutoffRowBound.partial_bound
#print axioms SmoothPoincare.MasterTwo.AnnularCutoffRowBound.partial_bound
#check @SmoothPoincare.MasterTwo.AnnularCutoffRowBound.rec
#print axioms SmoothPoincare.MasterTwo.AnnularCutoffRowBound.rec
#check @SmoothPoincare.MasterTwo.AnnularCutoffRowBound.recOn
#print axioms SmoothPoincare.MasterTwo.AnnularCutoffRowBound.recOn
#check @SmoothPoincare.MasterTwo.AnnularCutoffRowBound.smooth
#print axioms SmoothPoincare.MasterTwo.AnnularCutoffRowBound.smooth
#check @SmoothPoincare.MasterTwo.AnnularCutoffRowBound.support
#print axioms SmoothPoincare.MasterTwo.AnnularCutoffRowBound.support
#check @SmoothPoincare.MasterTwo.annularCutoffSource
#print axioms SmoothPoincare.MasterTwo.annularCutoffSource
#check @SmoothPoincare.MasterTwo.annularCutoffSource.eq_1
#print axioms SmoothPoincare.MasterTwo.annularCutoffSource.eq_1
#check @SmoothPoincare.MasterTwo.exists_annularCutoffRows_bound
#print axioms SmoothPoincare.MasterTwo.exists_annularCutoffRows_bound

-- SmoothPoincare.MasterTwo.AnnularProductNorm
#check @SmoothPoincare.MasterTwo.annularJetEnergy
#print axioms SmoothPoincare.MasterTwo.annularJetEnergy
#check @SmoothPoincare.MasterTwo.annularJetEnergy.eq_1
#print axioms SmoothPoincare.MasterTwo.annularJetEnergy.eq_1
#check @SmoothPoincare.MasterTwo.annularJetEnergy_zero
#print axioms SmoothPoincare.MasterTwo.annularJetEnergy_zero
#check @SmoothPoincare.MasterTwo.annularPartial
#print axioms SmoothPoincare.MasterTwo.annularPartial
#check @SmoothPoincare.MasterTwo.annularPartial.eq_1
#print axioms SmoothPoincare.MasterTwo.annularPartial.eq_1
#check @SmoothPoincare.MasterTwo.annularPartial_sq_le_jetEnergy
#print axioms SmoothPoincare.MasterTwo.annularPartial_sq_le_jetEnergy
#check @SmoothPoincare.MasterTwo.annularSobolevNorm_add_le
#print axioms SmoothPoincare.MasterTwo.annularSobolevNorm_add_le
#check @SmoothPoincare.MasterTwo.annularSobolevNorm_le_add_defect
#print axioms SmoothPoincare.MasterTwo.annularSobolevNorm_le_add_defect
#check @SmoothPoincare.MasterTwo.annularSobolevNorm_le_of_partial_bound
#print axioms SmoothPoincare.MasterTwo.annularSobolevNorm_le_of_partial_bound
#check @SmoothPoincare.MasterTwo.annularSobolevNorm_le_of_partial_bound_order
#print axioms SmoothPoincare.MasterTwo.annularSobolevNorm_le_of_partial_bound_order
#check @SmoothPoincare.MasterTwo.coefficientDerivatives.eq_1
#print axioms SmoothPoincare.MasterTwo.coefficientDerivatives.eq_1
#check @SmoothPoincare.MasterTwo.coefficientDerivatives.eq_2
#print axioms SmoothPoincare.MasterTwo.coefficientDerivatives.eq_2
#check @SmoothPoincare.MasterTwo.coefficientDerivatives.eq_def
#print axioms SmoothPoincare.MasterTwo.coefficientDerivatives.eq_def

-- SmoothPoincare.MasterTwo.SignedProductPatch
#check @SmoothPoincare.MasterTwo.PilotPlane
#print axioms SmoothPoincare.MasterTwo.PilotPlane
#check @SmoothPoincare.MasterTwo.PilotProductChart
#print axioms SmoothPoincare.MasterTwo.PilotProductChart
#check @SmoothPoincare.MasterTwo.pilotProductLaplacian
#print axioms SmoothPoincare.MasterTwo.pilotProductLaplacian
#check @SmoothPoincare.MasterTwo.pilotProductLaplacian_sub
#print axioms SmoothPoincare.MasterTwo.pilotProductLaplacian_sub
#check @SmoothPoincare.MasterTwo.pilotProduct_net_lowerBound
#print axioms SmoothPoincare.MasterTwo.pilotProduct_net_lowerBound
#check @SmoothPoincare.MasterTwo.pilotProduct_patch_lowerBound
#print axioms SmoothPoincare.MasterTwo.pilotProduct_patch_lowerBound
#check @SmoothPoincare.MasterTwo.pilotProduct_trial_lowerBound
#print axioms SmoothPoincare.MasterTwo.pilotProduct_trial_lowerBound

-- SmoothPoincare.MasterTwo.SignedProductPilot
#check @SmoothPoincare.MasterTwo.signedProductProjection_exists_zero_of_zeroPeriod
#print axioms SmoothPoincare.MasterTwo.signedProductProjection_exists_zero_of_zeroPeriod
#check @SmoothPoincare.MasterTwo.signedProductProjection_signs_of_zeroPeriod
#print axioms SmoothPoincare.MasterTwo.signedProductProjection_signs_of_zeroPeriod
