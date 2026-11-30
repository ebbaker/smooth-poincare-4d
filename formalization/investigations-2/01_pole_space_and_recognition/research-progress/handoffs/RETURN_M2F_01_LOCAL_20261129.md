# M2F-01 local pole packet · accepted return

29 November 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex
assistance. Lead serving model/effort unavailable; user default Astra/ultra.
Inputs and finite scope are frozen in the [request](REQUEST_M2F_01_LOCAL_20261129.md).
Baseline `11a908a`, unchanged manuscript SHA-256
`f7692ec84c7ab20b70af01e1a35b4a90d25d9891bc0e40e00129c192dd9ffb05`.

## Definitions and checks

[PoleData](../../../../SmoothPoincare/MasterTwo/PoleData.lean) defines the actual
one-point puncture; a centered smooth partial chart; covariant exterior-square
tensors in a supplied positive dual metric and normalized volume; and the
negative Hodge eigenspace. `mem_negativeResidue` checks its defining equation.
The local coordinate growth submodule is closed under zero, addition and real
scaling by construction. It is not the global space of closed self-dual forms.
`PoleRemainderBounds` quantifies over all Cartesian derivative orders on a
punctured germ; the Euclidean chart and zero remainder inhabit the local types.

The [B01 decision](../../brainstorm/notes/B01_MARKED_POLE_INTERFACE_20261129.md)
identifies the first missing bridge between this algebraic covariant star and
the pinned smooth alternating-form bundle. A1 and E01's full geometric target
remain open. The reviewer corrected the initial whole-punctured-model
smoothness premise to eventual smoothness near zero before acceptance.

## Mathematical local extension result

[PoleInversion](../../../../SmoothPoincare/MasterTwo/PoleInversion.lean) proves
`hasFDerivAt_poleInversion`, `poleReflection_det` and
`det_fderiv_poleInversion_neg`: at each nonzero point the derivative is the
positive factor `‖y‖⁻²` times hyperplane reflection and has negative determinant
in a finite-dimensional real inner-product space. The identity
`poleInversion_similarity` holds for every real scalar and every linear
isometry; at nonzero scale, `poleSimilarityExtension` is an actual smooth
diffeomorphism and `poleSimilarityExtension_agrees` identifies it with the
inversion conjugate. Its inverse is `z ↦ s • Q.symm z`.

This proves the compact-coordinate step of the manuscript's recognition
argument. It does not assert that the global punctured map exists. The
[separate smooth extension return](RETURN_M2F_01_EXTENSION_20261129.md) proves
the full-manifold pasting implication from a supplied punctured equivalence
and smooth local germ, including smoothness of the inverse at the pole.
No global A2 or universal existence theorem is defined by these results.

## Acceptance and next theorem

Both modules compiled cleanly with the pinned toolchain and the full
`lake build` passed. The [public audit](../../../numerics/PUBLIC_IMPORT_AUDIT_20261129.txt)
records the exact types and actual axiom lists from `import SmoothPoincare`.
The [non-author review](../../../reviews/MILESTONE_REVIEW_20261129.md) independently
specialized the inversion to four-space and checked the origin, inverse,
negative derivative determinant and the order-four remainder exponent.
All dependencies are standard Lean axioms; no `sorryAx` or project axiom.

Next: identify the algebraic covariant exterior square with continuous
alternating two-tensors and prove normalized metric Hodge compatibility under
oriented frame changes, including sign reversal for an orientation-reversing
isometry. Then lift to smooth sections on the same marked puncture. Positivity
and normality of the metric chart, conformal weight, weighted inverse,
exhaustion, cap construction and relative splitting remain separate tasks.
