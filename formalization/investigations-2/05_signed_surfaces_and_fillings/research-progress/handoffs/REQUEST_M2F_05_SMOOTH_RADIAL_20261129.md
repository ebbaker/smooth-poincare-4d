# M2F-05-E01-SMOOTH-RADIAL · Frozen request r1

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead retained; actual serving model/effort unavailable. E helper configuration requested: `gpt-6.2-sol`, ultra. Baseline `85c17134fcae03c981d31955dcdd28e75a893079`; input hashes in `../../../numerics/NORMALIZED_INTAKE_20261129.json`. Keep the existing Lean/mathlib/DifferentialGeometry pins, all prior edits and original marked objects. No commits. Only the lead edits public imports, blueprints and registers.

## Fixed mathematical packet

Lift the existing `reflectedPunctureRadialMap` to ContMDiff in the exact
`BallChart.Punctured` smooth half-space atlas constructed by the pinned
boundary-atlas API. Keep c, the removed unit ball, the radius-two buffer,
the single coordinate-zero reflection R and the formula c((1+t)Ru).
Use a genuine one-sided smooth parameter with 0≤t<1; do not replace the
complement smooth structure or prove only ambient smoothness. First prove
the lift. If ready within the same finite packet, prove an inverse/open-image
statement on that strip. Outward-first orientation remains an explicit next
obligation unless established, and no genus or knot realization is inferred.

Fixed route: inspect the actual radial boundary chart and its coordinate
expression; on overlaps use the chosen atlas transition smoothness, prove
smoothness locally and glue. The source sphere and half-line structures must
be explicit. Own only new `formalization/SmoothPoincare/MasterTwo/SmoothReflectedRadial.lean`
and `RETURN_M2F_05_SMOOTH_RADIAL_20261129.md`. No edits to prior modules,
registers, public import or blueprint. Read AGENTS, route-05 overview/plan/
register, B01 signed transport, prior Hodge review and CollaredSurfaceTransport.
Finite scope: this smooth lift, optional inverse/open-image, no shell/genus
work. Completion requires local pinned typecheck, public declaration list,
actual atlas assumptions and an honest boundary. Escalate to B01 if the pinned
chosen atlas is opaque or a different chart/collar is required; never weaken
the target silently to ambient ContMDiff or assume the desired smoothness.
