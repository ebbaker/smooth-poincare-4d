# M2F-05-E01 · Checked outward-first boundary orientation

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. The frozen request specifies `gpt-6.2-sol`, ultra.
Exact serving model and effort were unavailable. Baseline
`e6c4d628cb148247432b0b9ee0932d7398b1365f`.
[Frozen request](REQUEST_M2F_05_OUTWARD_ORIENTATION_20261129.md) · [B01 decision](../../brainstorm/notes/B01_OUTWARD_FRAME_CRITERION_20261129.md)

## The reflected marking

The input is a `BallChart 4 (𝓡 4) M` in a Hausdorff smooth four-manifold
modeled on Euclidean four-space. The intrinsic boundary is
`BoundaryManifold (𝓡∂ 4) c.Punctured` with the charts induced by the exact
`reflectedPunctureAtlas c`. At parameter zero the existing radial
diffeomorphism restricts to a smooth boundary diffeomorphism $j$ from the
standard unit three-sphere. Its value under the boundary inclusion is the
original radial map at zero, whose ambient value is $c(Ru)$ for the one
original coordinate-zero reflection $R$. The inverse uses the inverse of
the existing radial diffeomorphism and takes its first component. The
boundary-locus equation and the original chart's injectivity force the
second component to be zero.
[New module](../../../../SmoothPoincare/MasterTwo/ReflectedBoundaryOrientation.lean) · [Smooth radial return](RETURN_M2F_05_SMOOTH_RADIAL_20261129.md) · [Pinned intrinsic charts and smooth factorization](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/Manifold/Boundary/SmoothMap.lean)

## Outward-first criterion

Let $O$ be a supplied four-dimensional ambient `ManifoldOrientation`.
The chart positivity hypothesis is that $dc_z$ carries the standard
Euclidean orientation to $O_{c(z)}$ at every unit $z$. For $x=j(u)$ and
$z=Ru$, the checked vector $v$ in the complement tangent space is obtained
by applying $dc_z$ to $-z$ and then inverting the inclusion differential of
the chosen atlas. The first coordinate of $d(\operatorname{extChartAt}_x)v$
is strictly negative. In the proof the first coordinate of the chosen
ambient chart composed with $c$ is nonnegative on the exterior side near
$z$. Cauchy–Schwarz puts the strict positive side of the tangent supporting
hyperplane in that exterior. The two chart differentials are invertible,
so the derivative of the first coordinate is nonzero. The pinned
directional derivative lemma proves strict positivity along $z$, and the
opposite vector then has the required negative coordinate in the actual
half-space chart. [Pinned directional derivative lemma](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Analysis/Calculus/LocalExtrema.lean)

For every tangent basis $b$ of $S^3$ at $u$, let $T=d(\iota_\partial\circ j)_u$
for the intrinsic boundary inclusion into the complement. The inherited
orientation from `C.orientation O` has positive volume on the frame
$(v,Tb)$ exactly when $b$ represents `DifferentialGeometry.sphereOrientation 3`.
The derivative chain identifies this frame in the original chart with
$(-Ru,R,d\iota_{S^3}b)$. The determinant of $R$ is $-1$, and the minus sign
on the first vector contributes a second factor of $-1$. The orienting
volume comparison uses `C.orientation_map_inclusion` and the positive
chart hypothesis. The pinned sphere frame dictionary gives the final
equivalence at every $u$.
[Pinned inclusion orientation](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/Manifold/SmoothBoundaryAtlas/Orientation.lean) · [Pinned sphere frame dictionary](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/Manifold/SphereOutwardFrameDictionary.lean)

This is the outward-first criterion for the actual marked boundary. A
bundled induced target `ManifoldOrientation` and a corresponding
`Diffeomorph.preservesOrientation` wrapper remain separate API work. The
pinned reusable `normalFirstOrientation` contraction is specialized to
ambient dimension three. Shell transfer, standard-ball return, genus
nonemptiness and signed surface realization remain open.
[Pinned normal-first contraction](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/Manifold/BoundaryOrientationContraction.lean)

## Pinned checks

`lake build +SmoothPoincare.MasterTwo.ReflectedBoundaryOrientation` passed
with 3,165 jobs under Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. A standalone import checked the
public declaration types and `#print axioms`. Each declaration reported
exactly `[propext, Classical.choice, Quot.sound]`.

| Declaration under `SmoothPoincare.MasterTwo` | Checked content |
| --- | --- |
| `reflectedPunctureBoundaryDiffeomorph` | Intrinsic boundary diffeomorphism in the exact chosen atlas |
| `reflectedPunctureBoundaryDiffeomorph_val` | Agreement with the previous reflected radial map at zero |
| `punctureChartDifferential` | Chart differential equivalence at an arbitrary unit direction |
| `reflectedPunctureBoundary_outwardFirst` | Strict outward transversality and outward-first orientation equivalence on every frame under the positive chart hypothesis |

The smooth radial module SHA-256 remains
`9b65269e024346e7f81c06017f56e6fff3dd4baab218ffe7e7d72bbde58ab681`.
The new module SHA-256 is
`30a9b40d6fb3a00d3bf1cf9cd8f01fe49786e0c96c68cad5e910c4ffd4eef209`.
