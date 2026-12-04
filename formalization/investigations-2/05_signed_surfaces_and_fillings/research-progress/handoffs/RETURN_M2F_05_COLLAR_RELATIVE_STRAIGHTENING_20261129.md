# M2F-05-E01 · Collar-relative straightening return

29 November 2026 (America/New_York). Prepared for Edward B. Baker III
with OpenAI Codex assistance. The subagent inherited the lead's serving
configuration. Exact serving model and effort were unavailable. Input
checkout `fa369bf` with the conformal marked review in the working tree.
This bounded E packet executes the two-step construction frozen by the
lead. [Route plan](../../research-plan/PLAN.md) · [Owning register](../REGISTER.md)

## Geometric derivation

The forward direction of the coordinate-puncture comparison puts a
standard-ball competitor for the prescribed signed knot into a shell
relative to the outer collar. Work in the actual standard smooth
`ClosedCell 4` in Euclidean four-space. The input is a smooth embedding
of a compact smooth modeled source of real dimension less than four,
with its proper boundary preimage and prescribed radial product collar
at the time of transfer. [Investigation 09, Proposition 1](../../../../../papers/investigations-2/09_embedded_surface_disproof/manuscript/embedded_surfaces_and_exotic_spheres.tex)

`dimH_range_contMDiff_euclidean` uses a finite extended-chart cover of
the compact source, including any points on its manifold boundary.
In each chart the ambient coordinate map is differentiable on the
extended chart target. The Hausdorff dimension of its image there is
at most the model's real dimension by `DifferentiableOn.dimH_image_le`.
The finite union has the same bound. Applying this to the inclusion
of `ClosedCell 4` gives `standardBall_exists_missed_point` by density of
the complement of every image of dimension strictly below four. Every
open ball about zero contains such a point.
[Pinned Hausdorff-dimension calculations](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Topology/MetricSpace/HausdorffDimension.lean) · [Pinned closed-ball model](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/Manifold/ClosedBall.lean)

For any prescribed radius $\rho>0$, take a smooth bump $b$ equal to one
for $\lVert z\rVert\le\rho/4$ and zero for $\lVert z\rVert\ge\rho/2$.
Let $C$ be a global Lipschitz bound for the compactly supported bump.
For $\lVert a\rVert<\min\{\rho/4,1/(C+1)\}$ the perturbation
$u(z)=-b(z)a$ has Lipschitz bound $\lVert a\rVert C<1$.
`exists_centeringDiffeomorph` applies the pinned `Diffeomorph.addLipschitz`
to $z\mapsto z+u(z)$. This smooth ambient diffeomorphism sends $a$ to zero,
fixes every point of radius at least $\rho$, and its displacement has
topological support contained in the open ball of radius $\rho$.
[Pinned perturbation diffeomorphism](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/Diffeomorph/Perturbation.lean)

If $\rho\le 1$, this ambient map fixes the complement of the unit closed
ball. Bijectivity makes the closed ball invariant in both directions.
`standardBallSurface_exists_radialClearance` restricts to the pinned
smooth closed-ball diffeomorphism and postcomposes the original embedding
with it. Centering a point missed by the original surface makes the
new image avoid zero by injectivity. The image is compact in Euclidean
four-space, so there is an open ball about zero disjoint from it.
A smaller positive radius $r<\rho$ gives $r<\lVert Df(x)\rVert$ for
every source point. [Pinned restriction](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/Manifold/ClosedBall/Diffeomorph.lean)

## Exact collar and mark

For a chosen positive collar width $\delta<1$, take $\rho=1-\delta$.
All points of the supplied radial collar have radius $1-t>\rho$.
The diffeomorphism therefore fixes the entire collar pointwise, and the
shell of inner radius $r$ contains that collar at the same depths.
`standardBallSurface_transport` composes with the reviewed shell transfer
and gives an actual smooth proper embedding of the same source into
`c.Punctured` in `reflectedPunctureAtlas c`. Its boundary preimage is
exactly the source boundary. At $(s,t)$ in the prescribed collar its
ambient image is $c((1+t)Rk(s))$. At $t=0$ the value is the intrinsic
reflected mark applied to $k(s)$. The earlier outward-first criterion
supplies positivity for an ambient orientation with a positive original
chart. No new knot isotopy or genus certificate is needed for this step.
For an initially supplied positive width $\delta_0$,
`standardBallSurface_transport_of_collarRestriction` gives the same
conclusion at any $0<\delta\le\delta_0$ with $\delta<1$, using the original
collar map restricted on its depth argument. When the knot is nonempty,
a width-one radial collar reaches arbitrarily small radii as $t$ tends
to one, so positive radial clearance requires a restriction of that
exact collar. [Implementation](../../../../SmoothPoincare/MasterTwo/MarkedShellStraightening.lean) · [Reviewed shell](RETURN_M2F_05_MARKED_SHELL_20261129.md) · [Outward-first criterion](RETURN_M2F_05_OUTWARD_ORIENTATION_20261129.md)

This closes the geometric forward transfer for every supplied compact
collared standard-ball competitor. The source, its orientation data when
supplied, and its genus certificate travel unchanged. Defining the
realization sets, showing ordinary-ball nonemptiness for all signed
knots, forming the minima, and producing the marked converse for a
standard closed sphere are later obligations of the full comparison.

## Pinned verification

`lake build +SmoothPoincare.MasterTwo.MarkedShellStraightening` passed
without warnings in 3289 jobs with Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e`, and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. Direct `#check` and
`#print axioms` via `lake env lean --stdin` passed for all six named
public declarations above. Each depends on exactly `[propext,
Classical.choice, Quot.sound]`.

| Working input or output | SHA-256 |
| --- | --- |
| Scientific 09 manuscript | `a8fcb7df29dc2a86f96d9715a4153f78d8e0661ea24f53d6f88f502b9b6fe6d2` |
| Reviewed `MarkedShellTransport.lean` | `e686ccfb8f14ee9de3b66b877e9f86628eb908582438c27b4d2f009c06cdc4c7` |
| Conformal marked review | `8055bf48979e53159aba33cdcd338844c276a46aadfc7088b6bbdc62bb48fe89` |
| New `MarkedShellStraightening.lean` | `db96f8f343d5c450f2028aa9268bb0f23caed0f97c87bff0be71424386510b85` |
