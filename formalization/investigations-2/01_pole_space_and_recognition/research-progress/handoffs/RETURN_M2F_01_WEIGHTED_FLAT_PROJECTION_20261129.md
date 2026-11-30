# M2F-01-B02 · Exterior projection in the flat weighted symbol

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. This bounded E packet fixes the coordinate order,
Euclidean pairing and chirality convention of the flat symbol. The request
specifies Sol 6.2 at ultra effort. Actual serving model and effort are
unavailable. Baseline `fa369bf7490a7ba00ac8cf7dbd36f5c47cc7d561` with
concurrent work. Pinned Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e`, and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`.
[Flat symbol input](RETURN_M2F_01_WEIGHTED_FLAT_SYMBOL_20261129.md) ·
[Weighted A1 derivation](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility) ·
[Lean module](../../../../SmoothPoincare/MasterTwo/WeightedFlatProjection.lean)

## Exterior and metric conventions

The six coordinates are the coefficients on the increasing pairs
`01, 02, 03, 12, 13, 23`. The tangent basis is the ordered standard
Euclidean orthonormal basis of `PoleModel`. `flatCoordinateExteriorTensor`
forms the exterior sum of the dual wedges with these coefficients. Its
top wedge against a second such sum, evaluated on the same ordered
tangent basis, is the signed complementary-pair sum. The Lean proof
concatenates the two dual wedges, evaluates the canonical covariant
exterior bridge by the determinant of its Kronecker entries, and uses
bilinearity to recover the sum for arbitrary coefficients. Separately,
the actual decomposable covector wedge of `flatCoordinateCovector ξ`
and `flatCoordinateCovector a` has increasing coefficients
`ξ i * a j - ξ j * a i`. This follows from the two-by-two determinant
for each increasing evaluation. [Determinant bridge](../../../../SmoothPoincare/MasterTwo/CovariantExteriorBridge.lean)

The Euclidean exterior pairing in that coframe is the dot product of the
six increasing coefficients. The checked identity
`flatCoordinateStar_wedge` equates this dot product against the coordinate
star to the signed top-wedge scalar. Together with
`flatCoordinateTopWedge_eq_exterior` this is the defining wedge pairing
in the positive coordinate orientation. The resulting star exchanges
`01` and `23`, takes `02` to `−13` and `13` to `−02`, and exchanges
`03` and `12`. It squares to the identity. The orientation inherited
from the positive compact normal chart is reversed by the actual
inversion derivative, so this coordinate-positive space represents
the geometric negative target in the end limit. [Inversion orientation](../../../../SmoothPoincare/MasterTwo/PoleInversion.lean) ·
[Exterior norm review](../../../reviews/CONFORMAL_MARKED_REVIEW_20261129.md#metric-volume-and-the-entire-punctured-space)

## Normalized projection and symbol slots

The projection is `(Id + star)/2`. It maps to the coordinate-positive
eigenspace, fixes it, and annihilates the negative eigenspace. The
three positive vectors `(01+23, 02−13, 03+12)/√2` are orthonormal in the
Euclidean coefficient space and span the positive eigenspace. Taking
their inner products with `√2` times the projected wedge gives exactly
the signed sums `w01 + w23`, `w02 − w13`, and `w03 + w12`. The three
nonscalar slots of the already checked symbol have these entries, and
all vanish for a coordinate-negative wedge input. The scalar slot
retains its negative divergence convention from the symbol input.

The result identifies the exterior projection of the constant flat
model by its Euclidean pairing. The comparison with the varying metric
and frames on a marked end and the weighted analytic step have separate
obligations.

## Public declarations

All names are in `SmoothPoincare.MasterTwo`.

| Scope | Declarations |
| --- | --- |
| Signed coordinate star and top wedge | `flatCoordinateTopWedge`, `flatCoordinateStar`, `flatCoordinateStar_wedge`, `flatCoordinateStar_star` |
| Projection and eigenspaces | `flatCoordinatePositiveProjection`, `flatCoordinatePositiveProjection_positive`, `flatCoordinatePositiveProjection_of_positive`, `flatCoordinatePositiveProjection_of_negative` |
| Orthonormal positive basis and coordinates | `flatCoordinatePositiveBasis`, `flatCoordinatePositiveBasis_positive`, `flatCoordinatePositiveBasis_orthonormal`, `flatCoordinatePositiveBasis_spans`, `flatCoordinatePositiveComponents`, `flatCoordinatePositiveComponents_project` |
| Canonical exterior tensors and evaluations | `flatCoordinateWedgeCoefficients`, `flatCoordinateCovector`, `flatCoordinateExteriorTensor`, `flatCoordinateTopWedge_eq_exterior`, `flatCoordinateFormCoefficients`, `flatCoordinateFormCoefficients_wedge` |
| Actual symbol outputs | `flatWeightedSymbol_chiralSlots`, `flatWeightedSymbol_chiralSlots_of_negative` |

## Verification

`lake build SmoothPoincare.MasterTwo.WeightedFlatProjection` completed
cleanly with 2,567 jobs. A scratch import ran `#check` and `#print axioms`
on all 22 explicit public declarations. Each reported `propext`,
`Classical.choice`, and `Quot.sound`. Module SHA-256
`2482d282c0c836e1f2276b6976ebb58b7aa0498a74116334872b68061f72cc40`.
