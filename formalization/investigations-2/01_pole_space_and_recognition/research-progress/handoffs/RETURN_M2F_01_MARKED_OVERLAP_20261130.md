# M2F-01-E03-H · Global test completions across the marked overlap

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. The requested packet model was Sol 6.2/ultra.
Actual serving model and effort are unavailable. Input checkout
`4e46d2c58e5fdded6d50076cd8091a3a7510e998`.
[Original request](REQUEST_M2F_01_MARKED_JET_20261130.md) ·
[B02 derivation](../../notes/B02_PHYSICAL_REALIZATION_20261130.md) ·
[Reviewed baseline](../../../reviews/WEIGHTED_REALIZATION_REVIEW_20261130.md)

## H1 and H2

[WeightedOverlapCompletion.lean](../../../../SmoothPoincare/MasterTwo/WeightedOverlapCompletion.lean)
constructs a second Hilbert test completion by blending the physical
pairing with a symmetric, bilinear coordinate pairing weighted by a cutoff
in $[0,1]$. The coordinate pairing need only be uniformly comparable on
the nonzero cutoff support. Comparability gives definiteness, and
polarization bounds the support of the weighted cross terms by the supports
of three physical quadratic terms. The square of the integrated norm
is the sum of the core and end integrals against the same physical measure.
The cutoff acts on the full energy of each global test, so the domain
includes every compact smooth test that crosses the overlap.

The two identity extensions give a continuous linear equivalence.
Its inverse is determined on the same dense global tests. The completed
map in the patched norms is the conjugate of the physical completed map,
the diagram commutes on the completed spaces, and the prescribed test
action determines the bounded map uniquely. For the original marked gauge
operator the specialized theorem
`existsUnique_poleGaugeOverlapRealization` uses the existing definite
physical one-form source and scalar/negative two-form target for every
real weight. It applies once their comparable coordinate pairings are supplied.

[WeightedMarkedOverlap.lean](../../../../SmoothPoincare/MasterTwo/WeightedMarkedOverlap.lean)
supplies `MarkedCartesianAtlas.overlapOfEnd`. The chart transport uses
the inverse of the actual marked parametrization wherever the cutoff
is nonzero. The same global radius is bounded on the compact complement
of the specified exterior. A smooth step above this bound produces a
cutoff supported inside the exterior and equal to one sufficiently far
out. Its core complement has compact support. The coordinate pairing
evaluates exactly to the supplied Cartesian pairing throughout the
specified exterior.

## H3 frozen scope

The lead assigned the cylinder measure step after acceptance of the H1
and H2 interfaces. On the supplied `MarkedCartesianAtlas`, use the
existing physical change of variables on a common exterior and prove the
restriction to every sufficiently large chosen cut, with `A.param` in
the physical domain and in the cylindrical integrand. Cancel the inverse
physical density against the product measure for measurable nonnegative
energies. The target radius multiplication uses the corresponding
weight shift. The same pole, metric, radius, atlas and physical measure
enter both sides. This packet concerns measure and weights. The
coordinate jet and negative-frame energy suppliers belong to the lead.

## H3 result

[WeightedMarkedCylinderIntegral.lean](../../../../SmoothPoincare/MasterTwo/WeightedMarkedCylinderIntegral.lean)
restricts the reviewed physical integration identity using the measurable
indicator of the selected exterior. The reviewed inverse chart and the
selected atlas agree sufficiently far out because each takes the same
marked inverse inversion. The radius identity then determines membership
in every larger cut. The returned theorem
`MarkedCartesianAtlas.physicalCylinderIntegral` gives the weighted
physical-to-cylinder integral with its Cartesian determinant factor at
each such cut.

`MarkedCartesianAtlas.physicalCylinderIntegral_invDensity` integrates
the end energy with reciprocal determinant density on the physical
side. The density is finite and strictly positive on the tail, where
pointwise multiplication cancels it. The cylinder side uses the
unweighted product measure with only the indicated exponential weight.
Both identities quantify over real exponents and all nonnegative
measurable profiles on the puncture. The cutoff factor can be included
in the profile. `markedCylinderTargetWeight_shift` identifies the
product-cylinder weight at `δ - 1` with the weight at `δ` after
including the squared radius in the energy.

The follow-up `MarkedCartesianAtlas.integratedTestNormSq_cylinder`
splits the squared norm of a global test inclusion at any sufficiently
large cut. It retains its physical diagonal energy on the compact
complement and uses the weighted Cartesian diagonal on the cylinder.
Its end input is an exact diagonal identity with the reciprocal density
and a nonnegative Cartesian energy. The proof constructs the measurable
profile for change of variables from the continuous physical diagonal
and radius.

## Checks

The package pins are Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. The named Lake builds of
`WeightedOverlapCompletion`, `WeightedMarkedOverlap` and
`WeightedMarkedCylinderIntegral` passed with 4,218, 4,332 and 4,351
jobs respectively. An isolated import checked the types of all 19
explicit public declarations. Each depends on `propext`,
`Classical.choice` and `Quot.sound`.

The analytic inputs for the limiting pencil, Fredholm stability and
the two midpoint vanishing arguments remain separate. The overlap
theorems concern the original smooth real four-dimensional marked
puncture, its Riemannian measure and its signed gauge operator.
