import SmoothPoincare
import Lean

/-! Kernel audit for relative fillings, the marked inverse and the coupled first-cap correction, input 6945e9e.
Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Check loaded declarations, including private ones, against the stated axiom set. -/

open Lean Elab Command

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
run_cmd do
  let targets : List String := [
    "SmoothPoincare.MasterTwo.RelativeSmoothBoundary",
    "SmoothPoincare.MasterTwo.RelativeBoundaryDefect",
    "SmoothPoincare.MasterTwo.FiniteFaceReplacement",
    "SmoothPoincare.MasterTwo.SmoothContractionPrism",
    "SmoothPoincare.MasterTwo.RelativeSimplexCylinder",
    "SmoothPoincare.MasterTwo.SmoothCornerExtension",
    "SmoothPoincare.MasterTwo.SmoothBoundaryNeighborhood",
    "SmoothPoincare.MasterTwo.ClosedSimplexBoundaryExtension",
    "SmoothPoincare.MasterTwo.RelativeBoundaryCollar",
    "SmoothPoincare.MasterTwo.SmoothRelativeApproximation",
    "SmoothPoincare.MasterTwo.RelativeFaceApproximation",
    "SmoothPoincare.MasterTwo.SmoothSingularFaceData",
    "SmoothPoincare.MasterTwo.SmoothSimplexCoordinates",
    "SmoothPoincare.MasterTwo.RelativeTetrahedronSmoothing",
    "SmoothPoincare.MasterTwo.RelativeBoundaryInverse",
    "SmoothPoincare.MasterTwo.ExteriorChordalPatch",
    "SmoothPoincare.MasterTwo.ExteriorCoupledObservation",
    "SmoothPoincare.MasterTwo.CompactSimplexRetraction",
    "SmoothPoincare.MasterTwo.SingularFaceIntersection",
    "SmoothPoincare.MasterTwo.SingularFaceHomotopyGluing",
    "SmoothPoincare.MasterTwo.RelativeSimplexTracks",
    "SmoothPoincare.MasterTwo.RelativeSimplexTrackJoin",
    "SmoothPoincare.MasterTwo.RelativeSimplexSkeleton",
    "SmoothPoincare.MasterTwo.CompactRelativePeriodInverse"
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
