# M2F-01 · Sole progress register

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Exact lead serving model and effort unavailable. Setup baseline `1abe9c8`; activated work baseline `11a908a`. A1 and A2 are accepted at the independently replayed manuscript level, not yet as full Lean theorems. [Evidence receipt](../../../../papers/master-2/research-progress/handoffs/TO_POLE_FRAME_ACCEPTANCE_20261127.md) · [Task definitions](../research-plan/PLAN.md)

| Task | Current state | Remaining input or evidence |
| --- | --- | --- |
| M2F-01-B01 | Actual geometric suppliers accepted | Degree-two determinant and continuous wedge conventions checked; same g and specified unit ν construct the contract with primitive original-pole compatibility. Original orientation/positive normal chart and conformal comparison next. |
| M2F-01-E01 | Geometric smooth-form operator accepted; full task open | Actual metric/wedge suppliers and original-scale contract constructed. Conformal comparison, original positive normal chart and full actual pole growth space remain. |
| M2F-01-B02 | Planned | B01's space and conventions |
| M2F-01-E02 | Planned | E01 and the two compact solvability inputs from B02 |
| M2F-01-E03 | Planned | E01 and B02's weighted analytic inputs |
| M2F-01-E04 | Planned | E03 and the sharp end and removable-singularity estimates |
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
