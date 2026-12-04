# M2F-05-E01-SMOOTH-RADIAL · Checked return

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. The frozen request specifies `gpt-6.2-sol`, ultra.
Exact serving model and effort were unavailable. Repository baseline
`85c17134fcae03c981d31955dcdd28e75a893079`. This bounded E packet covers the
smooth lift and its inverse on the fixed strip. [Frozen request](REQUEST_M2F_05_SMOOTH_RADIAL_20261129.md) · [Input hashes](../../../numerics/NORMALIZED_INTAKE_20261129.json)

## Chosen atlas and smooth lift

For a supplied `BallChart 4 (𝓡 4) M` in a Hausdorff smooth four-manifold
modeled on Euclidean four-space, `reflectedPunctureAtlas` specializes
`BallChart.exists_smoothBoundaryAtlas_ball_complement` to the singleton
family indexed by `Unit`. Pairwise disjointness is vacuous. The singleton
union is rewritten to the image of the original open unit ball, so the
chosen `SmoothBoundaryAtlas` is on the original `c.Punctured`. Its charts
are `C.toChartedSpace`, with smooth compatibility from `C.isManifold`.
`reflectedPuncture_isBoundaryPoint_iff` checks the boundary locus in exactly
these charts. [Pinned complement construction](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/Manifold/PuncturedBoundaryAtlas.lean) · [Pinned chart compatibility](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/Manifold/SmoothBoundaryAtlas.lean)

The source is the metric unit sphere of Euclidean four-space in mathlib's
three-dimensional sphere charts, times `[0,1)` in the pinned
`halfClosedIntervalChartedSpace`. For the existing map $c((1+t)Ru)$, the pinned
`radialBoundaryChart` evaluates to the normal-first arrangement of the sphere
chart at $Ru$ and the normal coordinate $t$. At each source point, the radial
chart centered at its reflected direction contains the image, including at
$t=0$. Continuity keeps the map in the overlap near that point. The ambient
partial-diffeomorphism transition from the radial chart to the chosen chart
is smooth there, and the restricted target chart has the same coordinate
value on the overlap. `contMDiff_reflectedPunctureRadialMap` then gives
`ContMDiff` into the chosen half-space atlas at every point of the strip.
[Lean proof](../../../../SmoothPoincare/MasterTwo/SmoothReflectedRadial.lean) · [Pinned radial chart](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/Manifold/BallBoundaryCoordinates.lean) · [Pinned interval charts](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/Manifold/HalfClosedInterval.lean)

## Inverse and open image

The image is the open subset of `c.Punctured` lying in $c(B_2(0))$. Its
inverse sends $x$ to $(R(y/\lVert y\rVert),\lVert y\rVert-1)$, with
$y=c^{-1}(x)$ and $1\le\lVert y\rVert<2$. The proof checks both inverse
identities and smoothness through the same atlas, including at its
boundary. The forward map projects to the existing
`reflectedPunctureRadialMap` pointwise, so the exact previously checked
reflected value at zero, the removed unit ball, and the radius-two buffer
all apply to the diffeomorphism. [Lean proof](../../../../SmoothPoincare/MasterTwo/SmoothReflectedRadial.lean) · [Original reflected map](../../../../SmoothPoincare/MasterTwo/CollaredSurfaceTransport.lean)

Outward-first orientation of the boundary identification remains a separate
obligation. Shell transfer, standard-ball return, genus nonemptiness and any
signed knot or surface realization remain open in this route.

## Pinned checks

`lake build +SmoothPoincare.MasterTwo.SmoothReflectedRadial` passed with
2,629 jobs under Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. A temporary standalone file
importing the new module ran `#check` and `#print axioms` on each public
declaration below using `lake env lean`. Each reported precisely
`[propext, Classical.choice, Quot.sound]`.

| Declaration under `SmoothPoincare.MasterTwo` | Checked content |
| --- | --- |
| `reflectedPunctureAtlas` | Chosen pinned atlas of the actual removed-ball complement |
| `reflectedPuncture_isBoundaryPoint_iff` | Exact boundary locus of that atlas |
| `contMDiff_reflectedPunctureRadialMap` | Smooth lift for the original map at full strip width |
| `reflectedPunctureCollarImage` | Open subset of the complement inside the radius-two chart ball |
| `range_reflectedPunctureRadialMap` | Equality of the original range with this open subset |
| `reflectedPunctureRadialDiffeomorph` | Diffeomorphism onto the open image in the chosen atlas |
| `reflectedPunctureRadialDiffeomorph_val` | Forward map agrees pointwise with the original map |

Source SHA-256 prefixes are `9d683198ba7088cc` for the original
`CollaredSurfaceTransport`, `9be24f4dcd1c29b9` for the pinned
`PuncturedBoundaryAtlas`, `4b177205c76ffbbe` for `SmoothBoundaryAtlas`,
`71741b6c19f610df` for `BallBoundaryCoordinates` and `c25a4520eaeb9ed4`
for `HalfClosedInterval`. The new module SHA-256 is
`9b65269e024346e7f81c06017f56e6fff3dd4baab218ffe7e7d72bbde58ab681`.
