import SmoothPoincare
import Lean

/-! Kernel audit for the compact Hodge and signed harmonic milestone.
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Check loaded declarations, including private ones, against the stated axiom set. -/

open Lean Elab Command

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
run_cmd do
  let targets : List String := [
    "SmoothPoincare.MasterTwo.CompactHodgeAmplitudeCalculus",
    "SmoothPoincare.MasterTwo.CompactHodgeAnnularCutoffs",
    "SmoothPoincare.MasterTwo.CompactHodgeChartDescent",
    "SmoothPoincare.MasterTwo.CompactHodgeChartGram",
    "SmoothPoincare.MasterTwo.CompactHodgeChartOrientation",
    "SmoothPoincare.MasterTwo.CompactHodgeCoframe",
    "SmoothPoincare.MasterTwo.CompactHodgeDirectionCutoff",
    "SmoothPoincare.MasterTwo.CompactHodgeFieldFromRows",
    "SmoothPoincare.MasterTwo.CompactHodgeFourierEntry",
    "SmoothPoincare.MasterTwo.CompactHodgeFourierRepresentative",
    "SmoothPoincare.MasterTwo.CompactHodgeFrequencyGain",
    "SmoothPoincare.MasterTwo.CompactHodgeFrequencyRecurrence",
    "SmoothPoincare.MasterTwo.CompactHodgeInteriorGain",
    "SmoothPoincare.MasterTwo.CompactHodgeLocalizedFlux",
    "SmoothPoincare.MasterTwo.CompactHodgeNegativeMultiplier",
    "SmoothPoincare.MasterTwo.CompactHodgeNestedEstimate",
    "SmoothPoincare.MasterTwo.CompactHodgeOscillatory",
    "SmoothPoincare.MasterTwo.CompactHodgePhysicalAmplitude",
    "SmoothPoincare.MasterTwo.CompactHodgeRapidDecay",
    "SmoothPoincare.MasterTwo.CompactHodgeRegularity",
    "SmoothPoincare.MasterTwo.CompactHodgeRowInverse",
    "SmoothPoincare.MasterTwo.CompactHodgeSignedChartRows",
    "SmoothPoincare.MasterTwo.CompactHodgeSmoothDivergence",
    "SmoothPoincare.MasterTwo.CompactHodgeSmoothRows",
    "SmoothPoincare.MasterTwo.CompactHodgeSymbolAmplitude",
    "SmoothPoincare.MasterTwo.CompactHodgeTemperedFlux",
    "SmoothPoincare.MasterTwo.SignedHarmonicBoundary",
    "SmoothPoincare.MasterTwo.SignedKernelHarmonicMean",
    "SmoothPoincare.MasterTwo.SignedKernelShell",
    "SmoothPoincare.MasterTwo.WeightedNegativeFrameGram"
  ]
  let env ← getEnv
  let moduleNames := env.allImportedModuleNames
  let mut counts : Std.HashMap String Nat := {}
  let mut implementationOnly : Nat := 0
  for (name, idx) in env.const2ModIdx.toArray do
    let mod := moduleNames[idx.toNat]!.toString
    unless targets.contains mod do continue
    let some info := (env.setExporting false).find? name
      | if isPrivateName name || name.isInternalDetail then
          implementationOnly := implementationOnly + 1
          continue
        else throwError "unavailable public constant {name}"
    if let .axiomInfo _ := info then throwError "axiom declaration {name}"
    for ax in (← collectAxioms name) do
      unless ([`propext, `Classical.choice, `Quot.sound] : List Name).contains ax do
        throwError "{name} depends on {ax}"
    counts := counts.insert mod (counts.getD mod 0 + 1)
  for mod in targets do
    let some n := counts.get? mod | throwError "missing module {mod}"
    logInfo m!"{mod}: {n} checked constants"
  logInfo m!"Compiler-only private implementation names without a loaded kernel declaration: {implementationOnly}"
