# M2F-05-E01-TRANSPORT · Checked return

29 November 2026 (America/New_York), prepared for Edward B. Baker III
with OpenAI Codex assistance. The execution helper was configured as
`gpt-6.2-sol`, effort `ultra`. Checkout
`11a908aed71c3aba96fe299eae1ff10991d3ddf7`. Input versions and the bounded
scope are in the [frozen request](REQUEST_M2F_05_TRANSPORT_20261129.md).

## Marked postcomposition

`SmoothPoincare.MasterTwo.collaredSurface_postcomp` takes an actual
`IsSmoothEmbedding` $f$ of a fixed source surface, an ambient
`Diffeomorph` $D$ between targets modeled on the same space with corners,
and a `Diffeomorph` $q$ of the boundary parameter spaces. The width is a
positive real and all three collar maps have the same interval $[0,\delta)$.
The remaining premises are the proper pair equation and the two pointwise
collar identities. The result gives the actual smooth embedding $D\circ f$,
its preimage of the target manifold boundary, and the product collar
identity at $q\circ k$ with the same parameter $t$.

The proof derives `D ⁻¹' IW.boundary W' = IW.boundary W` from mathlib's
`Diffeomorph.preimage_boundary` at order $\infty$. It reuses the pinned
`isSmoothEmbedding_diffeomorph_comp` and proves the collar identity by
substitution. It preserves the source and therefore any certificate of
its topological genus already supplied in an application. The boundary
markings, geometric collars and positivity in the chosen orientations
remain inputs to that application. [Lean module](../../../../SmoothPoincare/MasterTwo/CollaredSurfaceTransport.lean)

## Reflected radial formula

`punctureReflection` is a real linear isometry of Euclidean four-space.
`punctureReflection_apply` proves it negates coordinate `0` and fixes
coordinates `1`, `2`, and `3`. `punctureReflection_det` gives determinant
$-1$. Its restriction `reflectedPunctureDirection` takes the unit sphere
to itself. `reflectedPuncture_radius` checks $\|(1+t)Ru\|=1+t$ for $t\ge0$.
For $0\le t<1$ this point lies in the chart's radius-two buffer.
Chart injectivity there gives a continuous `reflectedPunctureRadialMap`
into the actual complement `c.Punctured`. Its value in the ambient
manifold is $c((1+t)Ru)$, and at $t=0$ it equals `c.boundaryMap (Ru)`
as a point of that complement. These declarations apply to any pinned
`BallChart 4`. [Lean module](../../../../SmoothPoincare/MasterTwo/CollaredSurfaceTransport.lean)

## Kernel checks

`lake build SmoothPoincare.MasterTwo.CollaredSurfaceTransport` passed
without warnings (2552 jobs) with Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e`, and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. The module SHA-256 is
`9d683198ba7088cccf27d8c970f8b1b0f427d779964a2545b855445b1dc73c15`.

Direct module import via `lake env lean --stdin`, followed by `#check`
and `#print axioms` for each declaration below, passed. Each declaration
reported exactly `[propext, Classical.choice, Quot.sound]`.

| Declaration | Checked result |
| --- | --- |
| `collaredSurface_postcomp` | Smooth transport, boundary preimage and pointwise collar equation |
| `punctureReflection` | Linear isometry of the four-dimensional Euclidean model |
| `punctureReflection_apply` | Exact coordinate action |
| `punctureReflection_det` | Determinant $-1$ |
| `reflectedPunctureDirection` | Reflected unit direction |
| `reflectedPuncture_radius` | Exact radial norm |
| `reflectedPunctureRadialMap` | Map into the actual `BallChart.Punctured` |
| `reflectedPunctureRadialMap_val` | Formula under inclusion into the ambient manifold |
| `continuous_reflectedPunctureRadialMap` | Joint continuity in direction and depth |
| `reflectedPunctureRadialMap_zero` | Value at depth zero in the complement subtype |

## First remaining interface

Choose the half-space atlas on the actual single-ball complement by
specializing `exists_smoothBoundaryAtlas_ball_complement` to one ball
and transporting its atlas through the singleton-union identification.
The first missing smooth proof is `ContMDiff` for this particular radial
map into that chosen atlas, on $S^3\times[0,1)$ with the product manifold
structure from the sphere and the open subset of the half-line. The
ambient formula is smooth, but the pinned `SmoothBoundaryAtlas` gives
smoothness of the inclusion from the complement. The needed direction
is smoothness of the lift of that ambient formula into the complement,
which requires checking its values in the restricted ambient charts.
The same atlas must support the smooth inverse on the image neighborhood
and the outward-first orientation proof at zero depth. In the ball chart
the candidate inverse at coordinate $x$ is $(R(x/\|x\|),\|x\|-1)$.
The Euclidean determinant supplies the reflection sign. The positive
boundary mark requires combining it with the complement's inward radial
direction in the induced orientation structure. [Pinned atlas](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/Manifold/PuncturedBoundaryAtlas.lean)

Full E01 still requires shell transfer, a standard-sphere return with the
specified mark, and genus realization and nonemptiness. The two checked
steps establish the conditional transport and reflected coordinate formula.
