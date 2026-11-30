# M2F-01 · Sole progress register

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Exact lead serving model and effort unavailable. Setup baseline `1abe9c8`; activated work baseline `11a908a`. A1 and A2 are accepted at the independently replayed manuscript level, not yet as full Lean theorems. [Evidence receipt](../../../../papers/master-2/research-progress/handoffs/TO_POLE_FRAME_ACCEPTANCE_20261127.md) · [Task definitions](../research-plan/PLAN.md)

| Task | Current state | Remaining input or evidence |
| --- | --- | --- |
| M2F-01-B01 | Fixed-fibre decision accepted; geometric bundle open | Covariant exterior/continuous-form equivalence and fixed-scale Hodge naturality checked; normalized square/ranks and metric dependence next. |
| M2F-01-E01 | Local and Hodge-fibre subpackets accepted; full task open | Canonical covariant fibre/pullback and conditional inversion chirality. Quartic-growth coordinate submodule only. Global smooth closed self-dual forms and conformal representative independence remain. |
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
