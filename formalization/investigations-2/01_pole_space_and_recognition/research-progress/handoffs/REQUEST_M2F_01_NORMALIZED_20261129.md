# M2F-01-E01-NORMALIZED · Frozen request r1

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead retained; actual serving model/effort unavailable. E helper configuration requested: `gpt-6.2-sol`, ultra. Baseline `85c17134fcae03c981d31955dcdd28e75a893079`; input hashes in `../../../numerics/NORMALIZED_INTAKE_20261129.json`. Keep the existing Lean/mathlib/DifferentialGeometry pins, all prior edits and original marked objects. No commits. Only the lead edits public imports, blueprints and registers.

## Fixed mathematical packet

For the existing positive real four-dimensional `PoleFibreScale g`, prove
`g.star (g.star η) = η` from `dualMetric`, symmetry/positivity and
`volume_unit`, then finrank three for the positive and negative eigenspaces.
Do not add star-square, a dimension assertion or an orthonormal-frame hypothesis
as fields or theorem premises. Define the positive eigenspace as ker(star-id)
and retain the existing negative residue unchanged. Transport involution and
rank statements to the existing continuous two-form fibre if practical.

Fixed route: choose an orthogonal/orthonormal basis for the supplied positive
metric, compute the six complementary wedge-basis pairs, use volume-unit to
fix the square of the volume factor, and exhibit three independent ±
eigenvectors (or derive dimensions by the complementary pairs). This is local
real positive-definite covariant linear algebra, not A1 or a global pole space.

Own only new `formalization/SmoothPoincare/MasterTwo/NormalizedHodge.lean`,
optional supporting new module `NormalizedHodgeBasis.lean`, and the matching
`RETURN_M2F_01_NORMALIZED_20261129.md`. Use /tmp for scratch. Read AGENTS,
01 overview/plan/register, B01 covariant decision, Hodge review and source
modules before proving. Finite scope: this packet and necessary local algebra
only. Completion: modules typecheck with no sorry/custom axioms; list every
public declaration, exact hypotheses and remaining implications. Return a
precise blocker to B01 if a changed scale/pole, new geometric premise or
altered star definition seems necessary. Routine proof/API choices are allowed.
