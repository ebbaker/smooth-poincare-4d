# M2F-B01 / M2F-01-B01 · Marked puncture, residue and extension

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. Actual lead model/effort unavailable. The author's
requested default is GPT-6.2 Astra/ultra. The bounded helpers were dispatched
as GPT-6.2 Sol/ultra; the non-author reviewer as Astra/ultra. These dispatch
settings are distinct from independently attested serving metadata.
Input checkout `11a908aed71c3aba96fe299eae1ff10991d3ddf7`; manuscript SHA-256
`f7692ec84c7ab20b70af01e1a35b4a90d25d9891bc0e40e00129c192dd9ffb05`.
At intake all four manuscript/DEC hashes equalled the [parent intake](../../../research-progress/REGISTER.md#source-versions).

## Decision and scope

Use the existing smooth manifold and differential-form bundles. The puncture
is the actual subtype `MarkedPuncture M p`, not a replacement model space.
A `SmoothPoleChart` is a genuine smooth partial diffeomorphism centered at
the original point. In an application it must additionally be a positive
normal chart for the chosen smooth Riemannian metric. Its inverted end uses
unit inversion. The chart is not itself evidence of normality, orientation,
compactness, homotopy-sphere topology or a cocompact end.

The coefficient lives in the **covariant** exterior square of the dual
four-dimensional model. `PoleFibreScale` supplies a positive symmetric
nonsingular dual metric and a normalized volume functional. Its star is the
pinned `exteriorPower.hodgeStar`. `negativeResidue` is exactly its negative
eigenspace, with a checked membership characterization. This is a typed
finite-fibre definition; dimension three and its identification with the
metric fibre at the pole have not been proved. No abstract solution map is
used to define the set of all pole forms.

`quarticGrowthSubmodule` includes **every** coordinate field satisfying the
stated Big-O bound, including zero. It is closed under addition and real
scaling. It does not assert smoothness, closedness, or self-duality and is
therefore deliberately not named `poleSpace`. `PoleRemainderBounds` asserts
smoothness on a punctured neighborhood and a separate estimate
`iteratedFDeriv j R = O(|y|^(-2-j))` for each natural derivative order. The
constants and the sufficiently small neighborhood can depend on the order.
The independent review caught an initial requirement of smoothness on the
entire punctured model. It was replaced by eventual smoothness near zero.
The arbitrary function values at zero or away from the chart are irrelevant.

These definitions and the Euclidean chart/zero-remainder checks are in
[PoleData](../../../../SmoothPoincare/MasterTwo/PoleData.lean). They settle a
local part of the representation decision. The shared geometric signature is
**not yet accepted as complete**, and full M2F-01-E01 remains open.

## Available API and the first missing implication

The pinned DifferentialGeometry library already supplies global
`DifferentialGeometry.DifferentialForm I M k`, a smooth section of continuous
alternating covariant maps, `DifferentialForm.exteriorDerivative`, its additive
and scalar rules, chart representations and pullback. The model-only
`ModelDifferentialForm` is not the global replacement. The pinned mathlib
star is on algebraic exterior powers, and its file lists star-square and
normalization theory as further work. The existing `Geometry/Hodge/Codifferential`
file implements divergence of vector fields and the scalar Laplacian; it
does not supply the two-form star needed here.

The next fixed bridge must identify the covariant exterior square with
continuous alternating covariant two-tensors, transport the metric star, and
prove its compatibility with oriented frame changes. In dimension four the
required rules are star-square, positive/negative rank three, conformal
invariance on two-forms, and sign reversal under an orientation-reversing
isometry. Smooth dependence on the metric must then make the operation a
bundle map on the same puncture. Until these are proved, a negative determinant
of inversion alone does **not** prove the form-level chirality statement.

After this bridge define `poleSpace` as the intersection, inside **all smooth
two-form sections on the puncture**, of `ker d`, the fixed space of star, and
the growth condition using the physical metric and distance to the pole.
Prove representative independence from local metric/distance comparisons.
The competing encoding as the image of a three-dimensional coefficient map
was rejected: it would assume A1's exhaustion before proving it.

## Euclidean end and original-pole extension

The accepted coordinate target is the identity
`I(s • Q (I y)) = s⁻¹ • Q y`, where `Q` is a real linear isometry and `s ≠ 0`.
`PoleInversion` proves it at every point, and constructs the actual smooth
linear diffeomorphism with inverse `z ↦ s • Q.symm z`. Unit inversion itself
is defined at zero by zero for this algebraic calculation; it is not claimed
continuous there. Its differential at a nonzero point is `|y|⁻² R_y`, and
the derivative determinant is strictly negative. The Euclidean normal chart
test uses the identity chart on real four-space.

The separate `PoleExtension` packet pastes a supplied punctured equivalence
with an actual partial diffeomorphism germ at the original pole. Smoothness
away from the pole and exact agreement on a full punctured neighborhood are
premises; smoothness at the pole and the global inverse are conclusions. This
is the closing step of A2 **after** the genuine marked global punctured map
has been constructed, not a construction of that map.

The manuscript's exact tail similarity, not just asymptotic proximity to it,
is needed to instantiate this pasting. The analytic end cutoff, compact cap,
equal areas, integral periods, Gromov's prescribed-neighborhood relative
splitting and collar pasting still remain upstream geometric obligations.
The [A2 source receipt](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/references/A2_ORIGINAL.md)
specifies Gromov §2.4, p. 337. This packet imports no new axiom for it and
does not upgrade the inherited primary-source inspection status.

## Consumer check and quantifiers

Route 03 must use the **same** class, pole and covariant input in the entire
global residual and all local signed estimates. Its smooth fields are actual
one- and two-forms with the physical middle-degree star. Only the difference
`ωu - P⁺dA` and the residual need finite L² norm: the separate fields may have
nonzero limits at infinity. The needed Stokes boundary flux is O(r⁻¹) from
`a=O(r⁻³ᐟ²)`, `da=O(r⁻⁵ᐟ²)` and sphere area O(r³). The local coefficient
growth submodule does not supply any of these facts. See the
[signed-residual derivation](../../../../../papers/master-2/notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md).

The covariant transformation `η_(exp(2f)g)=exp(4f(p)) η_g` includes both the
numerical end coefficient and the dual coframe. It remains an unproved
geometric comparison, not a mere declared scalar action. Route 02 must keep
the marked end and numerical leading coefficient fixed when it changes the
conformal class; route 04 must keep the original capped form and current.

A1 must establish existence, uniqueness **and exhaustion** for every field
in the full growth space. A2 must return an actual smooth diffeomorphism of
the original closed manifold. Z remains

`∀ smooth homotopy four-sphere M, ∃ c, ∃ p, ∃ η ≠ 0, ∀ q ≠ p, P_g(q,p)η ≠ 0`.

Neither pointwise choices of η nor any of the local results in this packet
discharge that assertion. No Lean declaration of A1, A2, or their global
equivalence is promoted by this milestone.

## Subsequent fibre milestone

The same-day [covariant Hodge follow-through](B01_COVARIANT_HODGE_BRIDGE_20261129.md)
now proves the canonical fibre comparison and fixed-scale naturality, including
conditional inversion chirality with the exact |y|⁻⁴ factor. The original
representation decisions above are retained. Smooth metric-dependent bundle
realization, star-square, rank three and conformal comparison remain open.
