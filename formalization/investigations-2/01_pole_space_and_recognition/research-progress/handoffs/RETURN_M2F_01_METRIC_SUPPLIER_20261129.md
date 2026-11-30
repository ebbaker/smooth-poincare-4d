# M2F-01-E01 · Geometric metric pairing supplier

29 November 2026 (America/New_York). Prepared for Edward B. Baker III
with OpenAI Codex assistance. The bounded helper was dispatched as
`gpt-6.2-sol` at ultra effort. Independent verification of the serving model
and effort is unavailable. Baseline `e6c4d628cb148247432b0b9ee0932d7398b1365f`.
Lean is `v4.35.0-rc3`, mathlib is
`c55e6e786f49471c72fbddbec5415808896aec1e`, and DifferentialGeometry is
`788efe97894474c032de6dfb1289d515f613d15a`.
[Frozen request](REQUEST_M2F_01_METRIC_SUPPLIER_20261129.md) ·
[B01 convention](../../brainstorm/notes/B01_GEOMETRIC_PAIRING_SUPPLIERS_20261129.md) ·
[Intake hashes](../../../numerics/GEOMETRIC_SUPPLIERS_INTAKE_20261129.json)

## Proof

In the tangent chart at `x₀`, compose each coordinate covector with the
forward fibre map. On the chart base these covectors pair with the
chart tangent frame by Kronecker delta. The pinned
`DifferentialGeometry.Geometry.Operator.trivToE_metricSharp` expands
the sharp of each such covector through the inverse Gram matrix. By
`inner_metricSharp`, the cometric entry is the corresponding
coframe evaluation, hence exactly the corresponding inverse Gram entry
of the same `g`.

For the chart of the actual continuous alternating bundle, the inverse
fibre map is precomposition by that tangent chart map. This follows from
the pinned alternating pretrivialization inverse and the identity scalar
trivialization. Under the existing covariant exterior bridge, this
applies the cotangent pullback to both entries of every exterior
basis vector. In the two-form chart the pairing of two such basis
vectors is therefore a two-by-two minor of the inverse Gram matrix,
using the determinant pairing on exterior powers. No normalization
factor enters this comparison.

The pinned `chartInvGramMatrix_entry_contMDiffOn` provides smoothness
of each inverse Gram entry on the tangent chart base. Products and
differences give smoothness of the minors. A finite sum of the
basis coordinate pairings then reconstructs the entire continuous
bilinear map, with equality checked on both basis arguments. The chart
base is an open neighborhood of `x₀`, giving the required smooth germ.
[Lean module](../../../../SmoothPoincare/MasterTwo/GeometricMetricPairing.lean)

## Public declaration

The sole public declaration is
`SmoothPoincare.MasterTwo.contMDiffAt_localFormMetric`. Its elaborated
signature is

```lean
{H : Type u₁} {M : Type u₂} [TopologicalSpace H] [TopologicalSpace M]
[ChartedSpace H M] (I : ModelWithCorners ℝ PoleModel H) [IsManifold I ∞ M]
(g : DifferentialGeometry.SmoothRiemannianMetric I M) (scale : M → PoleFibreScale)
(hMetric : ∀ (x : M) (a b : PoleCovector),
  (scale x).dualMetric a b =
    g.inner x (DifferentialGeometry.Geometry.Operator.metricSharp g x a)
      (DifferentialGeometry.Geometry.Operator.metricSharp g x b))
(x₀ : M) :
  ContMDiffAt I 𝓘(ℝ, PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ) ∞
    (localFormMetric I scale x₀) x₀
```

The inputs are the smooth real Riemannian metric on the given
four-dimensional model and pointwise cometric matching for the supplied
scale field. The proof derives the metric smoothness field from those
inputs. The wedge supplier, original-pole comparison, and global pole-space
and recognition arguments remain separate obligations.

## Verification

`lake build SmoothPoincare.MasterTwo.GeometricMetricPairing` succeeded
with 3,576 jobs. A scratch Lean file importing this module ran `#check`
and `#print axioms` on the public theorem. The only axioms reported were
`propext`, `Classical.choice`, and `Quot.sound`. Module SHA-256
`f6d02ae8008b64353ca29eb528307e3969aa9c3b582183f1c500e3fde703eb20`.
