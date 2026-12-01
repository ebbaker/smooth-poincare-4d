import SmoothPoincare
import Lean

/-! Public and kernel audit prepared for Edward B. Baker III with OpenAI Codex
assistance, 1 December 2026 (America/New_York). Baseline 7c644bae with the
single-weight working tree. Actual serving model and effort unavailable. -/

#check @SmoothPoincare.MasterTwo.MarkedFiniteAtlasNorms.complexOperator_fredholm_of_localParametrices
#check @SmoothPoincare.MasterTwo.bijective_comparison_add_of_small
#check @SmoothPoincare.MasterTwo.MarkedCartesianAtlas.radius_bounded_below
#check @SmoothPoincare.MasterTwo.RepresentsMarkedCovariantJet.changeWeight
#check @SmoothPoincare.MasterTwo.MarkedCartesianAtlas.primalNullValues_mono
#check @SmoothPoincare.MasterTwo.MarkedFiniteAtlasNorms.formalAdjointNullTests_antitone
#check @SmoothPoincare.MasterTwo.MarkedFiniteAtlasNorms.inverse_of_directional_persistence_on_normal_end
#check @SmoothPoincare.MasterTwo.MarkedFiniteAtlasNorms.midpoint_inverse_of_localParametrices
#check @SmoothPoincare.MasterTwo.frozenCylinderSchur_upperTail
#check @SmoothPoincare.MasterTwo.frozenCylinderSchur_lowerTail
#check @SmoothPoincare.MasterTwo.MarkedCartesianAtlas.exists_physicalRows_tail_small
#check @SmoothPoincare.MasterTwo.MarkedCartesianAtlas.exists_weightedPhysicalRows_tail_small
#check @SmoothPoincare.MasterTwo.MarkedFiniteAtlasNorms.exists_complexSobolevTest_tail_small
#check @SmoothPoincare.MasterTwo.cornerGramProjection_signed_center
#check @SmoothPoincare.MasterTwo.firstCapCornerCrossing

open Lean Elab Command

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
run_cmd do
  let modules := [
    "SmoothPoincare.MasterTwo.MarkedSingleWeight",
    "SmoothPoincare.MasterTwo.MarkedWeightInclusions",
    "SmoothPoincare.MasterTwo.MarkedWeightInverse",
    "SmoothPoincare.MasterTwo.FrozenCylinderSchur",
    "SmoothPoincare.MasterTwo.MarkedTailSmallness",
    "SmoothPoincare.MasterTwo.MarkedComplexTail",
    "SmoothPoincare.MasterTwo.WeightedWeakCovariantJet",
    "SmoothPoincare.MasterTwo.FirstCapCornerGram"
  ]
  let standardAxioms := [`propext, `Classical.choice, `Quot.sound]
  let env ← getEnv
  let moduleNames := env.allImportedModuleNames
  let mut counts : Std.HashMap String Nat := {}
  let mut implementationOnly : Nat := 0
  for (name, idx) in env.const2ModIdx.toArray do
    let moduleName := moduleNames[idx.toNat]!.toString
    unless modules.contains moduleName do continue
    let some declaration := (env.setExporting false).find? name
      | if isPrivateName name || name.isInternalDetail then
          implementationOnly := implementationOnly + 1
          continue
        else throwError "unavailable public constant {name}"
    if let .axiomInfo _ := declaration then throwError "axiom declaration {name}"
    for axiomName in (← collectAxioms name) do
      unless standardAxioms.contains axiomName do
        throwError "{name} depends on {axiomName}"
    counts := counts.insert moduleName (counts.getD moduleName 0 + 1)
  for moduleName in modules do
    let some count := counts.get? moduleName | throwError "missing module {moduleName}"
    logInfo m!"{moduleName}: {count} checked constants"
  logInfo m!"Compiler-only private implementation names without a loaded kernel declaration: {implementationOnly}"
