# M2F-01-E01-HODGE-INTEGRATION · checked return r1

29 November 2026 (America/New_York), prepared for Edward B. Baker III with
OpenAI Codex assistance. Actual lead model/effort unavailable. Input and pin
versions are unchanged from the [frozen request](REQUEST_M2F_01_HODGE_INTEGRATION_20261129.md).
Root owns `ExteriorTopDet.lean` and `CovariantHodge.lean`; bounded helpers
own the separate fibre/naturality modules. Existing edits retained.

The top determinant functional law and fourteen covariant Hodge declarations
(including the fibre abbreviation) compile. The latter include the actual
DifferentialForm value bridge, fixed-scale continuous linear star, smoothness
in its form argument, negative-residue equivalence, signed covariant pullback,
reflection law, two-slot scalar identity, exact inversion factor and conditional
star anticommutation for the actual inversion derivative. The full build
passed 12130 jobs. Public #check/#print axioms cover all new modules; see the
[verbatim audit](../../../numerics/PUBLIC_HODGE_AUDIT_20261129.txt) and
[verification](../../../numerics/HODGE_VERIFICATION_20261129.md).

The primitive reflection dual-metric preservation hypothesis is still explicit;
no geometric normal-metric instance has been manufactured. Smooth varying
metric/bundle star, normalized star-square, eigenspace dimensions, conformal
comparison and all analytic/global applications remain open. The
[B01 decision](../../brainstorm/notes/B01_COVARIANT_HODGE_BRIDGE_20261129.md)
and [non-author review](../../../reviews/HODGE_MILESTONE_REVIEW_20261129.md)
state the precise remaining geometric contract. No project axiom or admission
is added. Edits are uncommitted.
