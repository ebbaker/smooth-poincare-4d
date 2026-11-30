# B01 follow-through · covariant fibre and Hodge naturality

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. Selected lead preserved; actual serving model/effort
unavailable. Bounded helpers dispatched as GPT-6.2 Sol/ultra; separate
non-author review dispatched as Astra/ultra. Checkout `11a908a`, unchanged
pinned Lake environment and manuscript SHA-256
`f7692ec84c7ab20b70af01e1a35b4a90d25d9891bc0e40e00129c192dd9ffb05`.
[Frozen root request](../../research-progress/handoffs/REQUEST_M2F_01_HODGE_INTEGRATION_20261129.md).

## Representation comparison

The pinned mathlib `LinearAlgebra/ExteriorPower/HodgeStar.lean` acts on
algebraic exterior powers. The pinned DifferentialGeometry
`Tensor/Exterior/Defs.lean` defines `DifferentialForm I M k` as an actual
smooth section of the continuous alternating covariant tangent bundle.
These are distinct representations. The latter already exists globally;
there is no need to replace it with a model-only field or a solution-map image.

`covariantExteriorBridge E n` now gives the canonical linear equivalence
from the exterior power of the **algebraic dual** to continuous alternating
forms, for every finite-dimensional real normed E and every natural degree.
It uses `pairingDual`, the exterior universal property, and a basis-expansion
proof of automatic continuity. The determinant is `det(f_j(v_i))`, with no
factorial. Both inverse identities belong to the actual equivalence.
Pullback by any continuous linear map E→F between finite-dimensional real
normed spaces is the exterior map on its dual, with the same contravariant
direction. No basis or orientation is chosen by this comparison.

`differentialFormCovariantValue` and its bridge identity explicitly compare
values of the actual smooth differential-form bundle on a PoleModel-modeled
four-manifold, at the very same tangent point. This valuewise equivalence is
not yet a smooth equivalence of two constructed bundles.

## Fixed-scale Hodge theorem

`volume_map_top_eq_det` proves top transport under every volume functional
by the determinant. `HodgeNaturality` proves induced metric pairing and wedge
naturality, then the Hodge law from its defining pairing. Its primitive
inputs are a nonsingular real bilinear form B, a top volume equivalence,
real dimension four, an invertible linear L and `B(Lu,Lv)=B(u,v)`.
No desired star identity is a premise. In particular det L is ±1 and
`star(map₂ L η) = det L • map₂ L(star η)`.

For the existing positive normalized `PoleFibreScale g`, conjugation by the
canonical bridge gives `g.formStar`, an actual continuous linear equivalence
on continuous two-forms, smooth **in the form argument with g fixed**. The
negative residue matches its negative eigenspace. `formStar_pullback`
uses an actual continuous linear equivalence A of the tangent model and the
explicit dual-metric condition on A*: it concludes
`star(A*α)=det(A) A*(star α)`. The determinant of the dual is the tangent
determinant. This does not assert star-square or rank three.

## The original inversion scale

For nonzero y, `poleTwoForm_pullback_inversion` proves that actual Fréchet
derivative pullback is `((‖y‖²)⁻¹)²` times reflection pullback. The factor is
|y|⁻⁴. It comes from the two slots, not from misidentifying dI as an isometry.
`formStar_inversionDerivative` then proves anticommutation under the explicit
premise that the covector reflection preserves **the supplied dual metric**.
The point y, unit inversion, residue, volume and chosen g have not changed.
The theorem has not instantiated that premise from a geometric normal chart.

## Remaining first implications

The next bounded algebraic work is star-square and the dimensions of its
positive and negative eigenspaces for a positive normalized four-dimensional
fibre. The geometric bridge additionally needs a smoothly varying metric
and oriented unit volume, smooth dependence of the star on those data,
compatibility with actual bundle transition maps and identification with the
Riemannian metric at the original pole. Fixed-g smoothness does not supply
any of these varying-data assertions. The middle-degree conformal comparison
and the covariant coefficient factor exp(4f(p)) remain unproved.

Only after these steps can the full pole space be defined inside all smooth
closed self-dual forms with the physical growth bound. A1 still requires
weighted existence, uniqueness and exhaustion of that entire space. A2
still requires the genuine global punctured map with exact similarity tail,
relative splitting/cap and period inputs. Z keeps one class, pole and nonzero
coefficient working at every point of each original puncture.

[Independent review](../../../reviews/HODGE_MILESTONE_REVIEW_20261129.md) ·
[Public types and axioms](../../../numerics/PUBLIC_HODGE_AUDIT_20261129.txt).
