# M2F-01-E03-M · Midpoint geometry on the puncture and compactification

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. This bounded E packet requested GPT-6.2 Sol/ultra.
Actual serving model and effort are unavailable. The input checkout is
`bcacf7aa9e3b53827c6f4cd542049ed4cb6f4113` with the reviewed working-tree
`WeightedMidpointCutoffs` and `WeightedMarkedWeakDomain` sources
(SHA-256 prefixes `1c3c6c1eda35` and `978407c7012e`).
[Request](REQUEST_M2F_01_PARTITION_WEAK_20261130.md) ·
[Scientific A1, §2](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility) ·
[Lean module](../../../../SmoothPoincare/MasterTwo/WeightedMidpointGeometry.lean)

## Primal on the original puncture

- `midpoint_radial_oscillation` integrates the differentiable ray bound
  `‖F' s‖ ≤ A * s^(-(3/2))` on any `R ≤ r ≤ t`, with `R > 0` and
  `A ≥ 0`. The displacement is bounded by `(2*A) * r^(-(1/2))`.
  `midpoint_angular_oscillation` integrates the supplied path derivative
  bound on a unit parameter interval.
- `midpoint_primitive_common_limit` uses the radial bound on one reference
  ray and an angular bound at each sufficiently large radius relative to that
  ray. It returns one real `c` and `dist (F r θ) c ≤ (A+B) * r^(-(1/2))`
  for every `r ≥ R` and every link point `θ`.
- `midpoint_eq_const_of_boundary_comparison` converts a two-sided comparison,
  exhaustion, and a boundary bound tending to zero into pointwise constancy.
  `midpoint_potential_eq_zero_of_oscillation` applies this to a supplied smooth
  primitive on `poleOpen p` and concludes `a = 0` for the actual one-form
  `a = exteriorDerivative (ofFunction F hF)`. The last step computes the
  differential of the constant primitive.

The marked end estimates along rays and angular paths, exactness of the
closed primal potential, harmonicity, and the exhaustion comparison are
suppliers to the application. The geometric cutoff-Stokes identity that
feeds the existing primal bulk estimate is a separate supplier.

## Adjoint scalar on the original puncture

`midpoint_weak_adjoint_scalar_test` takes
`IsPoleGaugeWeakAdjointNull I d e (-(3/2)) f β` and any compactly
supported smooth real scalar test `φ`. The actual test potential is
`dφ`, whose support is contained in the support of `φ`. The chiral slot
vanishes by `d² = 0`, and the scalar slot is the negative of the
`ΔG` Laplacian for the physical end metric. The result is integrability
and vanishing of `∫ (ΔG h φ) f dV_h` against the original physical
measure. Given a smooth harmonic scalar, the separate
`midpoint_adjoint_scalar_eq_zero` applies the two-sided comparison and
vanishing boundary size on an exhausting family to obtain `∀ x, f x = 0`.

## Adjoint two-form and compactification

- `midpoint_normalized_pairing_eq_wedge` derives the coefficient
  `-√2` in the original orientation, using the normalized negative
  projection and the anti-self-duality of the test slot's dual field.
  `midpoint_weak_adjoint_wedge_test` applies it to the given zero-scalar
  weak null representative and yields
  `∫ formWedge_g (d a) β dV_g = 0` for every smooth compactly supported
  one-form `a` on the original puncture. The dimension-four volume
  factor cancels the two-form wedge factor at the same log scale.
- `midpoint_weak_adjoint_compact_mass` derives
  `Integrable (fun x => (e.radius x)⁻¹ * formMetric_g (β x) (β x)) dV_g`
  on that puncture from the same representative predicate. The physical
  weight is `r⁻⁴(r^(3/2))² = r⁻¹`; the metric and volume factors cancel.
  The weight equals the compact radius in the marked pole chart.
- `midpoint_integrable_of_compact_mass` bounds a compact test by the
  reciprocal weight inequality
  `2v ≤ ‖x‖ v² + ‖x‖⁻¹` off the negligible origin.
  `midpoint_integrable_inv_radius_of_domination` and
  `midpoint_compact_annulus_of_domination` derive inverse-radius
  integrability, finite annulus measure and an `ε⁴` volume bound whenever
  the compact chart measure is dominated by a finite multiple of Lebesgue
  measure on a ball.
- `midpoint_compact_weak_test` derives integrability and
  `∫ x, f x ∂μ = 0` for one arbitrary uncut compact-chart test integrand.
  Inputs include the finite positive radius mass, domination of the test
  by the coefficient norm, cutoffs in `[0,1]` equal to one outside
  `2ε`, and the actual cutoff identity against an annulus-supported
  error dominated by `(K/ε) v`. Dominated convergence treats the main
  term. The finite mass and annular volume estimate make the error tend
  to zero at least as fast as `√ε`.
- `midpoint_compact_exact_negative_eq_zero` works on a compact smooth
  boundaryless Riemannian manifold with the original oriented Hodge
  contract. For smooth `β = d a) satisfying `*β = -β`, the
  distributional wedge equation against every smooth compact
  one-form test can be evaluated at `a`. This yields
  `∫ -|β|_g² dV_g = 0`, then `β = 0` everywhere by positivity,
  continuity and the positive measure of open sets.
  `midpoint_compact_exact_wedge_is_derivative` derives
  `d(a∧β) = β∧β` by the smooth Leibniz rule and `d² = 0`.
  `midpoint_compact_top_coefficient_wedge` identifies the actual top
  coefficient with the signed wedge pairing in the compact unit volume.
  `midpoint_compact_exact_negative_eq_zero_of_stokes` gives the same
  conclusion if compact Stokes supplies the integral of this one exact
  top form.

The remaining adjoint suppliers are scalar elliptic regularity and
comparison, the marked compact cutoff construction and product-rule
majorant, the chart-to-global transfer of the weak equation and chirality,
the smoothness of the closed chiral extension, and its de Rham exactness.
The Stokes variant takes compact Stokes on `a∧β` as input. The
distributional-test variant takes the compact weak identity as input.
The scalar and two-form statements use the same marked puncture. Compact
energy is applied to a supplied form on the original compactification.

## Challenge

Take a coefficient norm behaving as `ρ^(-9/4)` in the four-dimensional
compact chart. Its `ρ`-weighted square is integrable, while its
unweighted square is divergent. Replay the compact cutoff application at
this integrability threshold and check that it never invokes unweighted
`L²` before compact regularity. For the primal common limit, a link
profile independent of the radius can satisfy the radial bound on every
ray while keeping distinct ray limits. The angular estimate must enter
before the boundary comparison.

## Targeted build

`lake build SmoothPoincare.MasterTwo.WeightedMidpointGeometry` passed
without diagnostics with 9,402 jobs in the pinned project.
The toolchain and package pins are Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e`, and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`.

## Public declaration audit

An isolated import checked all 20 public declaration types and printed
their axioms. Each depends on `propext`, `Classical.choice`, and
`Quot.sound`.
