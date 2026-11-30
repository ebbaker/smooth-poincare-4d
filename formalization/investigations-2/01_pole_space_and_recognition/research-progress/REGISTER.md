# M2F-01 · Sole progress register

30 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Exact lead serving model and effort unavailable. Setup baseline `1abe9c8`; activated work baseline `11a908a`. A1 and A2 are accepted at the independently replayed manuscript level, not yet as full Lean theorems. [Evidence receipt](../../../../papers/master-2/research-progress/handoffs/TO_POLE_FRAME_ACCEPTANCE_20261127.md) · [Task definitions](../research-plan/PLAN.md)

| Task | Current state | Remaining input or evidence |
| --- | --- | --- |
| M2F-01-B01 | Conformal and marked chart conventions integrated | The specified top form fixes the global orientation. Its signed value on the independent positive frame tests agreement with O. The matched chart transition and the original fibre scale are explicit. |
| M2F-01-E01 | Full marked growth-space definition and conformal invariance checked | The actual submodule consists of all closed self-dual smooth two-forms of intrinsic quartic growth on the original puncture. The two metric representatives give equal submodules. |
| M2F-01-B02 | First-order action and completed map identified in the marked product norms | Construct the elliptic end comparison, identify the separated pencil and verify its coefficient hypotheses. Compact Hodge solvability for E02 is separate. [Derivation](../notes/B02_MARKED_JET_OVERLAP_20261130.md) |
| M2F-01-E02 | Planned | E01 and the two compact solvability inputs from B02 |
| M2F-01-E03 | Physical and product norms and their bounded operator conjugacy checked for every weight | Global Fredholmness, closed-interval stability for the physical kernels, weak regularity and both midpoint vanishings remain. [Review](../../reviews/MARKED_JET_OVERLAP_REVIEW_20261130.md) |
| M2F-01-E04 | Uniqueness and conformal weight of supplied principal parts checked | E03, construction and exhaustion, sharp remainder and primitive estimates remain open in Lean. |
| M2F-01-E05 | Planned | E02 and E04 with the distributional test and source normalization |
| M2F-01-B03 | Activated, ready for bounded source-to-type contract | The audited compact product-pair theorem and its relative clause |
| M2F-01-E06 | Local inversion and smooth extension subpackets accepted; full task open | E04, B03, cutoff, cap, periods and global punctured map with exact tail agreement |
| M2F-01-E07 | Planned | E06 and the round stereographic witness |

The [continuation](../continuation-notes/CONTINUATION.md) starts with B01. Record each future return here with its task ID, input version, exact statement, explicit hypotheses, build result and axiom audit. Link to proof details as they arise. The first-series chiral algebra can supply individual dependencies after their types have been compared.

## First reviewed local milestone

The [B01 decision](../brainstorm/notes/B01_MARKED_POLE_INTERFACE_20261129.md)
compares the actual chart/fibre APIs to route 03's same-coefficient residual.
[Local request and return](handoffs/RETURN_M2F_01_LOCAL_20261129.md) cover
`PoleData` and `PoleInversion`. Inversion has negative derivative determinant;
`poleInversion_similarity` is the exact conjugation identity and
`poleSimilarityExtension` is a genuine smooth linear diffeomorphism.
`existsSmoothPunctureExtension` returns a full smooth diffeomorphism from a
punctured equivalence smooth both ways away from the poles and exact agreement
with a supplied smooth local diffeomorphism germ. The
[Sol/ultra extension return](handoffs/RETURN_M2F_01_EXTENSION_20261129.md)
records the full premises. The global punctured equivalence is not constructed.

All local results passed [non-author review](../../reviews/MILESTONE_REVIEW_20261129.md)
and the [public type/axiom audit](../../numerics/PUBLIC_IMPORT_AUDIT_20261129.txt).
Only standard Lean axioms occur. The positive normal-chart relation, Hodge
chirality transport, covariant scale transformation, dimension/exhaustion,
weighted analysis and global recognition remain open in Lean. The next B01
subpacket is the covariant exterior-power/alternating-tensor Hodge bridge.

## Second reviewed fibre milestone

[Canonical fibre return](handoffs/RETURN_M2F_01_FIBRE_20261129.md) proves the
actual linear equivalence in every degree, with determinant evaluation and
pullback along every continuous linear E→F between finite-dimensional real
normed spaces. [Naturality return](handoffs/RETURN_M2F_01_NATURALITY_20261129.md)
proves metric/wedge invariance and the determinant-sign Hodge formula from
primitive isometry hypotheses. [Root integration](handoffs/RETURN_M2F_01_HODGE_INTEGRATION_20261129.md)
identifies actual DifferentialForm values, gives a fixed-scale continuous
linear star, matches the negative residue, and proves the actual inversion
derivative's two-form factor |y|⁻⁴ and conditional anticommutation.

The supplied dual metric must be preserved by the covector reflection; this
has not yet been instantiated from a Riemannian normal chart. No original
pole, volume or scale is replaced. Smoothness is in the form argument with g
fixed. Smooth metric dependence, bundle transitions, normalized star-square,
rank-three eigenspaces and conformal invariance remain unproved. Thus the
full E01 space, A1 and A2 remain open. The next bounded algebraic packet is
star-square/ranks; the next geometric packet is smooth metric dependence in
the actual tangent bundle. [B01 comparison](../brainstorm/notes/B01_COVARIANT_HODGE_BRIDGE_20261129.md).

The [non-author review](../../reviews/HODGE_MILESTONE_REVIEW_20261129.md)
accepts the new fibre claims. [Public audit](../../numerics/PUBLIC_HODGE_AUDIT_20261129.txt)
records exact types/axioms for every new declaration; all use only the standard
triple. Full pinned build and blueprint checks passed in the
[receipt](../../numerics/HODGE_VERIFICATION_20261129.md). Edits uncommitted.

## Third reviewed normalized bundle milestone

On `85c1713`, the bounded [normalized return](handoffs/RETURN_M2F_01_NORMALIZED_20261129.md)
derives `star_star` and both rank-three algebraic and continuous-form fibres
from the existing positive symmetric metric and `volume_unit`; no added
square or dimension fields. The original negative residue is unchanged.
The [pairing inverse return](handoffs/RETURN_M2F_01_PAIRING_INVERSE_20261129.md)
proves local/set smoothness of G⁻¹W from primitive smooth G/W and invertibility.

The lead's [bundle integration](handoffs/RETURN_M2F_01_METRIC_BUNDLE_20261129.md)
proves the G⁻¹W coordinate law in the actual alternating bundle, then constructs
a linear involution on **all** actual smooth DifferentialForm two-forms.
`RiemannianHodgeContract` identifies the dual metric with g's sharp map,
the normalized top tensor with specified ν, and the scale at the same p with
the original supplied scale. ν is nowhere zero and encodes an orientation;
matching a separate original orientation remains an application obligation.
The primitive chart-pairing smoothness fields are explicit suppliers. Their
construction from arbitrary g and ν, continuous-wedge normalization, conformal
invariance and original positive normal-chart comparison remain open.
[B01 contract](../brainstorm/notes/B01_METRIC_BUNDLE_CONTRACT_20261129.md).

The [independent review](../../reviews/NORMALIZED_BUNDLE_REVIEW_20261129.md)
accepted 43 new route-01 declarations, including primitive inverse and bundle
integration, within the 50-declaration public audit. All use standard axioms;
the prior audits replay identically. Full build and blueprint passed.
[Receipt](../../numerics/NORMALIZED_BUNDLE_VERIFICATION_20261129.md).
No A1 exhaustion, A2 global map, Z witness or coefficient scale law is inferred.
The next ready task is supplying the actual metric/wedge primitives in the
same bundle and orientation, followed by conformal comparison.

## Fourth reviewed geometric supplier milestone

On `e6c4d62`, the [B01 conventions](../brainstorm/notes/B01_GEOMETRIC_PAIRING_SUPPLIERS_20261129.md) were fixed before dispatch. The bounded [metric return](handoffs/RETURN_M2F_01_METRIC_SUPPLIER_20261129.md) derives the actual G chart regularity from the same g's inverse Gram entries and degree-two determinants. The bounded [wedge return](handoffs/RETURN_M2F_01_WEDGE_SUPPLIER_20261129.md) proves bridge/wedge agreement in arbitrary finite-dimensional real degrees and derives W chart regularity by dividing its fixed bilinear numerator by the specified ν's nonzero chart coefficient. Neither supplier assumes smoothness of a scale field or star.

The [lead contract construction](handoffs/RETURN_M2F_01_GEOMETRIC_CONTRACT_20261129.md) derives the cometric and normalized scale from g and specified unit ν. Its top functional has exactly ν as inverse-at-one; its sign is retained. Metric and unit top tensor determine the whole scale, so the original-pole matching equations give exact equality with the original PoleFibreScale. `nonempty_riemannianHodgeContract_iff` states exactly unit normalization everywhere and the two pointwise equations at the original p. It requires no primitive pairing smoothness. The witness's scale field and actual smooth-form star are unique.

The [independent review](../../reviews/GEOMETRIC_SUPPLIERS_REVIEW_20261129.md) accepts all 23 new route-01 declarations. It checks the determinant metric, interleaved negative wedge sign, two-slot scaling, −ν unit for the same g but incompatible with the fixed original scale, and unique compatible original scale. Public types/axioms replay identically within the 27-name audit, all standard axioms. Full build and blueprint pass in the [receipt](../../numerics/GEOMETRIC_SUPPLIERS_VERIFICATION_20261129.md). The original scale/pins/manuscript match intake. A concurrent closing commit be008c4 captured the implementation and initial records; this agent made no commits, preserved that history, and leaves closing records uncommitted.

Next compare conformal representatives and their specified top forms, and identify the original orientation and positive normal chart. Then define the entire actual smooth closed self-dual quartic-growth space on the original puncture. A1 existence/exhaustion, A2 and Z retain their prior Lean status; the fibre dimension is not their global dimension proof.

## Conformal comparison at the original pole · 29 November 2026

The [decision](../brainstorm/notes/B01_CONFORMAL_MARKED_CHART_20261129.md) fixes ĝ=exp(2f)g, ν̂=exp(4f)ν and the new normalized scale obtained from the original s at p. A contract at an independently specified second pole scale exists exactly when that scale equals this transform. The full smooth stars agree. The [fibre](handoffs/RETURN_M2F_01_CONFORMAL_FIBRE_20261129.md) and [growth](handoffs/RETURN_M2F_01_CONFORMAL_GROWTH_20261129.md) returns supply the exterior-power law and equality of the actual punctured submodules. The distances are ambient Riemannian length distances, and growth is uniform over orthonormal frames.

The [normal chart](handoffs/RETURN_M2F_01_POSITIVE_NORMAL_CHART_20261129.md) restricts a true exponential branch to a smooth ball in both directions. The [positive frame](handoffs/RETURN_M2F_01_POSITIVE_FRAME_EXISTENCE_20261129.md) uses the given g and independent O. A coefficient of +1 at p detects global orientation agreement on a preconnected base. On matched frames the pulled-back unit volume is unchanged. For the same member, two separately supplied normal germs and two supplied principal parts imply a numerical factor exp(2f(p)) and a covariant factor exp(4f(p)). The [remainder comparison](handoffs/RETURN_M2F_01_PRINCIPAL_REMAINDER_20261129.md) gives principal-part uniqueness and the implication from the manuscript expansion.

The first missing A1 implication is a weighted solution operator on the actual inverted end followed by extraction of a principal part for every growth solution. The dimension assertion for the solution space remains open in Lean. A2's punctured global map and Z's universal witness remain open. [Non-author review](../../reviews/CONFORMAL_MARKED_REVIEW_20261129.md) · [Verification](../../numerics/CONFORMAL_MARKED_VERIFICATION_20261129.md).

## Weighted operator at the original marked end

The physical differential expression uses the Levi-Civita divergence of the raised one-form and the normalized negative projection of its exterior derivative. A smooth global radius agrees with the actual inverse chart radius. In Cartesian coordinates the two flat operator compositions equal the positive Laplacian. An explicit $C^2$ complex homogeneous null field in the strip vanishes given scalar spherical resolution at its exponent. The [written scalar derivation](../notes/B02_SPHERICAL_RESOLUTION_20261129.md) supplies that fact mathematically. The exact dual weight is $-3-\delta$ for the physical volume pairing, and $-3/2$ is the common midpoint. The global weak test and smooth finite-energy predicates, fixed-coefficient Hilbert dual, and conditional Fredholm criterion each have separate types. [Verification](../../numerics/WEIGHTED_OPERATOR_VERIFICATION_20261129.md) · [Next weighted dependencies](../../continuation-notes/WEIGHTED_OPERATOR_MILESTONE_20261129.md)

## Physical weighted spaces on the actual puncture · 30 November 2026

M2F-01-B02 and E03 use the same $g,p$, marked radius, signed top form and orthonormal normal germ as the [decision](../brainstorm/notes/B02_WEIGHTED_GAUGE_OPERATOR_20261129.md). On a full exterior the physical volume has density $\sqrt{\det H}$, the metric error has order $r^{-2}$ and its first derivative order $r^{-3}$. Positivity at the marked point fixes the inverted-coordinate sign of the physical negative projection. Its three principal rows approach the signed flat rows. The rescaled scalar drift and covector connection correction are $O(r^{-2})$. A first-order radial energy estimate proves the full strip for arbitrary angular profiles. The original geometric differential expression has a unique bounded extension to the physical test completions for every real weight. Its pointwise chiral squared bound is four, and adding the divergence gives eight. The remaining map identification includes the intrinsic connection and divergence in this chart, equivalence with the completed product norm, and the pencil and regularity inputs to the Fredholm theorem. [Derivation](../notes/B02_PHYSICAL_REALIZATION_20261130.md) · [Review](../../reviews/WEIGHTED_REALIZATION_REVIEW_20261130.md) · [Verification](../../numerics/WEIGHTED_REALIZATION_VERIFICATION_20261130.md)

For all real exponents the full weighted physical integral is now identified with its logarithmic-cylinder integral on one exterior. The physical norm of the actual chiral output is uniformly equivalent to the norm of its three frame coefficients.

## First jet and overlap on the original marked puncture · 30 November 2026

In the inverse marked chart the commuting Cartesian frame and the physical Gram determine the Levi-Civita connection on every smooth one-form. Alternation and the determinant-flux identity give the signed chiral and scalar rows on the same exterior. The squared source comparison factor is 132 and the target factor is 4. The target uses the weighted scalar and all six coordinates of the original negative two-form. A smooth cutoff of the marked radius glues each pairing on global tests. Bounded identity extensions on the two completions give exact conjugacy there, and the norm formula on each farther end uses the logarithmic product measure. [Derivation](../notes/B02_MARKED_JET_OVERLAP_20261130.md) · [Bounded requests](handoffs/REQUEST_M2F_01_MARKED_JET_20261130.md) · [Norm packets](handoffs/REQUEST_M2F_01_MARKED_NORMS_20261130.md)

The first-jet and overlap identifications discharge the corresponding obligations of the preceding physical realization. The new inverse criterion retains separate exceptional-mode, Fredholm, interval-stability, primal-midpoint and adjoint-midpoint premises. The next lead dependency is the smooth comparison and its pencil on the rank-three target. [Verification](../../numerics/MARKED_JET_OVERLAP_VERIFICATION_20261130.md) · [Review](../../reviews/MARKED_JET_OVERLAP_REVIEW_20261130.md) · [Handoff](../../continuation-notes/MARKED_JET_OVERLAP_MILESTONE_20261130.md)
