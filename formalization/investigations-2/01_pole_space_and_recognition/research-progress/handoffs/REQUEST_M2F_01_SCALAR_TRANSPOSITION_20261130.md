# M2F-01-B02 / E03 · Scalar transposition on nested balls

30 November 2026, America/New_York. For Edward B. Baker III with OpenAI Codex assistance. Selected lead GPT-6.2 Astra/ultra. Configured bounded helpers GPT-6.2 Sol/ultra and non-author reviewer GPT-6.2 Astra/ultra. Actual serving settings unavailable. Input `01ac1ed919b0` and its pinned Lean package. [Reason for the choice of two radii and the estimates](../../notes/B02_SCALAR_TRANSPOSITION_20261130.md)

The lead fixed the two balls and the transposition estimate before issuing the bounded proofs. The finite acceptance condition was a public first-order solution for the original physical scalar for every eligible inner normalization, followed by the existing smooth bootstrap, marked energy argument and inverse.

| Packet | Frozen conclusion and owner |
| --- | --- |
| Dual tests | From a coordinatewise $L^2$ bound on $\psi\mapsto\int u\partial_i\psi$ produce weak derivatives of the same $u$. Helper owns ScalarTestDuality. |
| Auxiliary Dirichlet problem | For a smooth symmetric elliptic matrix on a bounded open set and $A=\rho B$ there, produce a smooth interior lift with $Pv=+\partial_i\psi$ and one $L^2$ value/gradient bound uniform in the test and coordinate. Helper owns ScalarDirichletLift. |
| Cutoff and transposition | Bound the first-order cutoff error uniformly before the test. Use it and the auxiliary lift to produce the inner-ball Sobolev theorem from outer-ball integrability and homogeneous tests. Lead owns ScalarDivergenceCutoff and ScalarInteriorTransposition. |
| Weak equation and bootstrap | Given inner-ball Sobolev membership, deduce the normalized gradient equation on all zero-boundary tests. Expose the actual outer chart square-integrability theorem and factor gluing through nested solutions. Helper owns WeightedScalarWeakEquation and the edit to WeightedLocalScalarRegularity. |
| Marked application | Match the outer chart coefficient and the compact smooth tests. Apply the weak equation for independently specified $k>0$. Use the original mixed mass for outer-ball integrability. Helper owns WeightedScalarNestedEntry. |
| Acceptance | Lead owns WeightedScalarInteriorInverse and shared status. Audit the umbrella's public declarations and axioms, independently challenge the mathematical hypotheses, and rebuild blueprint-2. The unchanged analytic and topological inputs to the marked inverse retain their original scope. |

[Public audit](../../../numerics/PUBLIC_SCALAR_TRANSPOSITION_AUDIT_20261130.lean) · [Verification](../../../numerics/SCALAR_TRANSPOSITION_VERIFICATION_20261130.md) · [Independent review](../../../reviews/SCALAR_TRANSPOSITION_REVIEW_20261130.md)
