# M2F-01-E01-METRIC-BUNDLE · Lead integration return

29 November 2026 (America/New_York), prepared for Edward B. Baker III with
OpenAI Codex assistance. Selected lead retained; actual serving model/effort
unavailable. Baseline `85c17134fcae03c981d31955dcdd28e75a893079` and unchanged
[intake identities](../../../numerics/NORMALIZED_INTAKE_20261129.json).
The [B01 decision](../../brainstorm/notes/B01_METRIC_BUNDLE_CONTRACT_20261129.md)
fixed this bounded implementation before execution. [Implementation](../../../../SmoothPoincare/MasterTwo/MetricHodgeBundle.lean).

## Actual objects and checked theorem

`formMetric` and `formWedge` transport the induced algebraic exterior metric
and wedge pairing through the canonical covariant bridge. They are continuous
linear equivalences from `PoleTwoForm` to its continuous dual. Their pairing
equation is proved from the existing star definition. `pullPairing` pulls
both slots by one continuous linear map and preserves invertibility when
that map is an equivalence.

For an arbitrary real smooth manifold with corners modeled on `PoleModel`,
`PoleFormBundle` is exactly the bundle underlying the pinned
`DifferentialForm I M 2`. Its total-space topology and smooth structure are
retained. Although the library implements tangent fibres as type aliases of
the model, their bundle coordinates use the actual `trivializationAt`, not a
fictional global trivialization. `localFormMetric` and `localFormWedge` use
the inverse of that trivialization in both slots. On its base set the metric
pairing is invertible and the star coordinate equals G⁻¹W.

`SmoothHodgePairings I scale` has exactly two primitive fields: smoothness
of these metric and wedge operators at each centre in its canonical chart.
The local inverse/evaluation theorem and the actual smooth-section criterion
construct `SmoothHodgePairings.star` as a real linear endomorphism of **all**
smooth differential two-forms. The normalized fibre theorem proves that
endomorphism squares to the identity. Star smoothness is a conclusion, never
a premise of this supplier structure.

`RiemannianHodgeContract I g ν p originalScale` adds the same actual smooth
Riemannian metric, specified smooth top form, original marked point and scale.
Its fields are a scale family, the cometric equality with g's sharp map,
canonical equality of the inverse unit-volume tensor with ν, equality of the
scale at p with originalScale, and the primitive pairing supplier. Its
operator at p is the original formStar exactly. The specified ν is nowhere
zero. ν encodes orientation by its sign; identification with a separate
original orientation is not supplied by this structure.

## Remaining suppliers and scope

This is a conditional bundle construction, not an existence proof of a
contract witness for arbitrary g. The next geometric work is the degree-two
metric-pairing smoothness from g in actual charts, the wedge-volume smoothness
from ν with the continuous wedge convention verified, and construction and
matching of the positive unit top form. The pinned metric-sharp/cometric
smoothness API is relevant but does not itself supply these full comparisons.
Smoothness here is in the manifold point; the primitive inverse result also
allows finite-dimensional parameter families. No infinite-dimensional
manifold of metrics is introduced.

Positive normal-chart compatibility, conformal invariance and exp(4f(p))
coefficient weight, weighted pole existence/uniqueness/exhaustion, compact-cap
recognition and Z retain their separate obligations. Nothing changes the
original inversion law or its |y|⁻⁴ factor.

## Verification

The direct module check and full `lake build` passed under the unchanged
pins (12139 jobs). All 23 explicit public declarations in this module occur
in the 50-name [sole-public-import audit](../../../numerics/PUBLIC_NORMALIZED_BUNDLE_AUDIT_20261129.lean).
Every axiom report is exactly propext, Classical.choice and Quot.sound.
Module SHA-256 `0543713b60d0e69ba8da064d751930f0b03b1318bbc927dc9d0ae6db4bcb56ee`.
The non-author independently derived the cometric direction, top-functional
uniqueness for fixed g/ν, section involution and nonvanishing of ν, inspected
the contract constructors and fields, and replayed the public audit byte for
byte. [Review](../../../reviews/NORMALIZED_BUNDLE_REVIEW_20261129.md) ·
[Verification receipt](../../../numerics/NORMALIZED_BUNDLE_VERIFICATION_20261129.md).
