# M2F-01-B01 / E01-HODGE-INTEGRATION · packet r1

29 November 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex
assistance. Actual lead serving model/effort unavailable; retain the selected
lead (user default Astra/ultra). Checkout `11a908a`, existing first-milestone
uncommitted edits retained. Manuscript SHA-256
`f7692ec84c7ab20b70af01e1a35b4a90d25d9891bc0e40e00129c192dd9ffb05`.
Lean v4.35.0-rc3, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`,
DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a` unchanged.

**B choice.** Keep the algebraic covariant exterior square already chosen in
`PoleData`, and connect it to the actual continuous alternating-form fibre
through the canonical determinant pairing. Do not change the original pole,
metric scale or normalized volume. The determinant normalization is one,
not a factorial-normalized antisymmetrization. Prove the Hodge law from the
defining metric/wedge pairing, before trying to lift it to a varying smooth
metric bundle. Star-square and rank-three statements are separate obligations.

Two disjoint bounded Sol/ultra packets own `CovariantExteriorBridge.lean`
(equivalence, decomposable evaluation and pullback naturality) and
`HodgeNaturality.lean` (metric/wedge naturality and orientation sign). They
freeze their own exact requests before proof. Route 05 independently owns
`CollaredSurfaceTransport.lean`. Root alone owns shared integration artifacts.

**Fixed root E scope.** Own `ExteriorTopDet.lean` and `CovariantHodge.lean`.
Prove that a top exterior endomorphism acts under every volume functional by
its determinant. Use this to discharge the orientation-scalar premise of
the Hodge naturality packet. Transport the fixed-scale star through the
canonical alternating-form equivalence, prove its covariant pullback law,
and check chirality exchange for determinant minus one. Apply to the
reflection in inversion, retaining any needed primitive dual-metric isometry
premise explicitly. If fixed-scale continuity follows from finite dimension,
prove it; this does not establish smooth dependence on a varying metric.

**Acceptance.** Exact public types, no `sorryAx` or project axiom; independently
review the determinant sign, dual pullback direction, normalization and scope.
Check a negative-orientation map and one scale throughout. Build and audit
through `SmoothPoincare`, update separate blueprint statement/proof marks and
the owning registers, rebuild blueprint-2 and leave edits uncommitted.
An API obstruction is recorded at its first missing map. No assumption may
be renamed to disguise star naturality or global A1/A2/Z as proved.
