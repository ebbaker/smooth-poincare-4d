# M2F-05-E01 · Marked shell transport return

29 November 2026 (America/New_York). Prepared for Edward B. Baker III
with OpenAI Codex assistance. The frozen E packet specifies
`gpt-6.2-sol`, ultra. Exact serving settings were unavailable.
Baseline `be008c4eaaf8a5f3951d28c637f783f69ef3fef0` with concurrent
manuscript edits. This is an execution return for independent review.
[Frozen packet](../../../01_pole_space_and_recognition/brainstorm/notes/B01_CONFORMAL_MARKED_CHART_20261129.md) ·
[Route 05 decision](../../brainstorm/notes/B01_SIGNED_TRANSPORT_20261129.md) ·
[Investigation 09, Proposition 1](../../../../../papers/investigations-2/09_embedded_surface_disproof/manuscript/embedded_surfaces_and_exotic_spheres.tex)

## Product shell and the actual complement

Take a supplied smooth Euclidean four-manifold with its original coordinate
ball chart $c$ and the chosen half-space atlas on its complement $W$.
For a supplied smooth embedding $f$ into $S^3\times[0,1)$,
`markedShellSurface_transport` proves that composition with
$(u,t)\mapsto c((1+t)Ru)$ is a smooth embedding into the whole $W$.
The map is the reviewed radial diffeomorphism followed by inclusion of its
open image. The proof transfers actual immersion charts through the open
local diffeomorphism. The normal-first linear equivalence identifies the
product of the three-dimensional Euclidean model and the one-dimensional
half-space model with the four-dimensional half-space model.
[Implementation](../../../../SmoothPoincare/MasterTwo/MarkedShellTransport.lean) ·
[Reviewed radial diffeomorphism](../../../../SmoothPoincare/MasterTwo/SmoothReflectedRadial.lean) ·
[Pinned embedding composition](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/Manifold/SmoothEmbeddingLocalDiffeomorph.lean)

The complement boundary pulls back to the product slice $t=0$ in the
selected atlas. The transported map has exact source boundary preimage and
sends the supplied source collar at $(s,t)$ to $c((1+t)Rk(s))$ at the
same positive collar width. At $t=0$ its value is the intrinsic marking
$j_W(k(s))$. For a chart positive with respect to an independently given
ambient orientation, the reviewed outward-first frame criterion makes
$j_W$ positive. The source surface, its collar function and knot parameter
are fixed throughout the construction. The theorem takes the knot and source
collar as supplied functions with the displayed product equation. Their
geometric and orientation certificates can be kept with these same inputs.
[Boundary frame criterion and review](../../../reviews/GEOMETRIC_SUPPLIERS_REVIEW_20261129.md) ·
[Intrinsic marking and orientation](../../../../SmoothPoincare/MasterTwo/ReflectedBoundaryOrientation.lean)

## Actual closed-ball input

In the pinned smooth `ClosedCell 4`, for any $r\ge0$, the relatively
open shell $r<\lVert y\rVert\le1$ is diffeomorphic to the part
$t<1-r$ of $S^3\times[0,1)$. The forward formula is
$(u,t)\mapsto(1-t)u$, and the inverse is
$(y/\lVert y\rVert,1-\lVert y\rVert)$. Smoothness holds through the
outer boundary. The two shell types use the charts inherited from the
actual closed ball and the product, respectively.
[Polar diffeomorphism](../../../../SmoothPoincare/MasterTwo/MarkedShellTransport.lean#L200) ·
[Pinned closed-ball charts and boundary](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/Manifold/ClosedBall.lean)

Given an embedded $f$ in the standard closed ball, strict radial clearance
$r<\lVert f(x)\rVert$ for every source point puts it in that shell.
Given the exact closed-ball boundary preimage and the ordinary radial
product equation $f(C_\Sigma(s,t))=(1-t)k(s)$ for $0\le t<\delta\le1$,
`standardBallSurface_transport_of_radialClearance` returns a smooth embedding
$F$ of the same source into the original $W$. Its physical value is
$c((2-\lVert f(x)\rVert)R(f(x)/\lVert f(x)\rVert))$, with one reflection.
It supplies the exact boundary preimage, the collar at each original
$(s,t)$, and the marked boundary value through $j_W\circ k$.
For a compact source it also supplies topological properness.
[Standard-ball transport theorem](../../../../SmoothPoincare/MasterTwo/MarkedShellTransport.lean#L271)

The input may have already undergone a relative ambient straightening. The
next mathematical prerequisite for the unrestricted forward comparison is
to produce centered radial clearance for an arbitrary supplied standard-ball
surface while retaining its given radial collar. The marked standard-ball
return, nonemptiness of all signed-knot realization sets, and the genus
comparison remain open in Lean at this packet boundary.
[Signed transport decision](../../brainstorm/notes/B01_SIGNED_TRANSPORT_20261129.md) ·
[Route 05 register](../REGISTER.md)

## Pinned verification

`lake build +SmoothPoincare.MasterTwo.MarkedShellTransport` passed with
3,174 jobs and no warnings under Lean `v4.35.0-rc3`, DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a` and mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e`. An external temporary file
imported the module and ran `#check` and `#print axioms` for the nine
public declarations. Each reported only
`[propext, Classical.choice, Quot.sound]`.

| Public declarations under `SmoothPoincare.MasterTwo` | Evidence |
| --- | --- |
| `markedShellSurface_transport`, `markedShellSurface_boundary_value` | Product-shell embedding into the actual complement, exact boundary preimage, collar and intrinsic marking |
| `standardBallRadialShell`, `standardBallShellParameters` | Relatively open subtypes of the actual standard closed ball and parameter strip |
| `standardBallShellPolarDiffeomorph`, `standardBallShellPolarDiffeomorph_val`, `standardBallShellPolarDiffeomorph_symm_parameter`, `standardBallShellPolarDiffeomorph_symm_direction` | Actual two-sided smooth coordinate identification and the exact projections in both directions |
| `standardBallSurface_transport_of_radialClearance` | Standard-ball input with centered clearance, same-source transport, marked collar, topological properness under compactness, and the physical one-reflection formula |

| Input or output | SHA-256 |
| --- | --- |
| Frozen packet | `1995cbfdfd4d502c6bd691450a333267fea917e83138b8c2aabfce12b44b13ce` |
| Scientific 09 working manuscript | `a8fcb7df29dc2a86f96d9715a4153f78d8e0661ea24f53d6f88f502b9b6fe6d2` |
| Reviewed `SmoothReflectedRadial.lean` | `9b65269e024346e7f81c06017f56e6fff3dd4baab218ffe7e7d72bbde58ab681` |
| Reviewed `ReflectedBoundaryOrientation.lean` | `30a9b40d6fb3a00d3bf1cf9cd8f01fe49786e0c96c68cad5e910c4ffd4eef209` |
| New `MarkedShellTransport.lean` | `e686ccfb8f14ee9de3b66b877e9f86628eb908582438c27b4d2f009c06cdc4c7` |
