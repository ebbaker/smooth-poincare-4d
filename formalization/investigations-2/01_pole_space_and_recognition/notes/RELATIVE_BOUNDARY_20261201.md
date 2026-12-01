# Relative smoothing from the actual boundary of a continuous three-chain

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Input 6945e9e9c890f5326ae83daf277f01591caeb7c4 and the [checked simplex Stokes handoff](../../continuation-notes/WHOLE_FORMALIZATION_AFTER_SIMPLEX_STOKES_20261201.md). Selected lead GPT-6.2 Astra/ultra. Bounded execution and separate non-author replay were routed to GPT-6.2 Sol/ultra. Exact serving settings unavailable.

## The chain equation

Let $j:S_*(M;\mathbb R)\to C_*(M;\mathbb R)$ be the actual inclusion. A smooth generator extends to an open neighborhood of the whole closed simplex. Start with $c\in C_3$ and $z\in S_2$ satisfying $\partial c=jz$. Degreewise injectivity gives $\partial z=0$. The kernel and cokernel descriptions of the cycle inclusion and homology projection give the equivalence
\[
 H_2(j)\text{ injective}\quad\Longleftrightarrow\quad
 \forall z,c,\quad \partial c=jz\ \Longrightarrow\ \exists w\in S_3,\ \partial w=z .
\]
For every nonempty compact Hausdorff, boundaryless, smooth finite-dimensional real carrier, the right side now holds for every such pair. The proof keeps the algebraic defect visible and then constructs coherent replacements through degree three. [Pinned chain comparison](../../../SmoothPoincare/MasterTwo/RelativeSmoothBoundary.lean)

Project each degree onto its smooth generators by $P_n$. Write $c=jP_3c+c_{\rm rem}$. The failure of this projection to commute with the differential is the smooth two-chain
\[
 b=P_2\partial c-\partial P_3 c=z-\partial P_3c,\qquad
 \partial c_{\rm rem}=jb .
\]
For each discarded tetrahedron only its smoothly extendible faces occur in $b$, with signs $+,-,+,-$ and the original real coefficient. A smooth filling $v$ of $b$ gives $P_3c+v$ with boundary exactly $z$. If $b$ is supported in a set with a smooth contraction along its full track, its supported smooth prism gives this correction. The result permits the original boundary and its continuous filling to cross many charts. Straight-line contraction gives the support hypothesis in convex smooth coordinates. [Defect calculation](../../../SmoothPoincare/MasterTwo/RelativeBoundaryDefect.lean) · [Supported prism](../../../SmoothPoincare/MasterTwo/SmoothContractionPrism.lean) · [Combined application](../../../SmoothPoincare/MasterTwo/RelativeBoundaryInverse.lean)

## A finite family of replacements

The coproduct of copies of the real coefficient group is identified with finitely supported functions on the actual simplices. Write $c=\sum_{\sigma\in T}a_\sigma\sigma$. Give each of these tetrahedra one smooth replacement $\tau_\sigma$. If $\delta_i\sigma=\delta_j\nu$, require $\delta_i\tau_\sigma=\delta_j\tau_\nu$, including when $\sigma=\nu$. On each face surviving in $z$ require the original parametrization. One map on triangle generators then sends $\partial c$ to $\partial\sum a_\sigma\tau_\sigma$ and $jz$ to $z$. This proof permits arbitrary real coefficients and multiple positive and negative incidences of the same face. It does not require pairwise gluing of tetrahedra with equal coefficients. [Finite replacement](../../../SmoothPoincare/MasterTwo/FiniteFaceReplacement.lean)

## Relative smoothing of one simplex

For a continuous simplex with smoothly extendible faces, assume a smooth $e:M\to F$ into a normed real vector space, an open tube $U\supset e(M)$ and a smooth $r:U\to M$ with $r e=\mathrm{id}$. Lean produces a smoothly extendible simplex in the original subcomplex and a homotopy relative to the whole closed boundary. Every face map is equal as a continuous singular generator. In dimension three this gives a simultaneous finite replacement when all the tetrahedra in the chosen presentation already have smooth two-faces. The interiors can be merely continuous. [Actual singular simplex and finite application](../../../SmoothPoincare/MasterTwo/RelativeTetrahedronSmoothing.lean)

For a boundary point $x$, choose a positive barycentric weight as the omitted coordinate. All incident faces are then coordinate faces. If $P_i$ sets the next coordinate to zero, correct a partial extension $G$ by
\[
 G_{\rm new}=G-G\circ P_i+f_i\circ P_i .
\]
The restrictions on previous faces persist by agreement on their intersections. Permuting the omitted coordinate includes the slanted face. Avoid the finitely many nonincident faces on a smaller open neighborhood. A smooth partition of unity glues the local vector-valued extensions on the closed boundary. Applied to an actual face, deleting its zero weight evaluates the original singular face extension. [All corner charts](../../../SmoothPoincare/MasterTwo/SmoothCornerExtension.lean) · [Closed boundary](../../../SmoothPoincare/MasterTwo/ClosedSimplexBoundaryExtension.lean) · [Actual face data](../../../SmoothPoincare/MasterTwo/SmoothSingularFaceData.lean)

A continuous retraction onto the reduced simplex sends $x_i$ to $x_i^+/\max(1,\sum_j x_j^+)$. It extends the original lifted map continuously to the whole parameter space. Interpolate with the smooth boundary extension by a cutoff equal to one near the boundary. Choose the interpolation tolerance and then the smooth approximation tolerance inside open neighborhoods of the respective compact images. Each retracted straight-line homotopy fixes the prescribed boundary. Pulling the final extension back along the affine tail of the full weights supplies the neighborhood required by the actual smooth generator. [Coordinates](../../../SmoothPoincare/MasterTwo/SmoothSimplexCoordinates.lean) · [Relative cutoff](../../../SmoothPoincare/MasterTwo/RelativeBoundaryCollar.lean) · [Smooth approximation](../../../SmoothPoincare/MasterTwo/RelativeFaceApproximation.lean)

For a presentation containing nonsmooth common faces one must first change the lower-dimensional maps coherently. The continuous extension step is checked independently. On the full cylinder with $m=n+1$ barycentric weights and $0\le t\le1$ put
\[
 a=\min\{t/(2m),\min_i x_i\},\qquad
 (x',t')=\left(\frac{x_i-a}{1-ma},\frac{t-2ma}{1-ma}\right).
\]
The denominator is at least $1/2$. A minimum gives $t'=0$ or a zero weight. The formula fixes the whole bottom and every lateral face. Finite closed pasting lets one extend facewise continuous homotopies sharing all their intersection values. This is the continuous step in Lee’s induction on singular simplices. [Checked cylinder](../../../SmoothPoincare/MasterTwo/RelativeSimplexCylinder.lean) · [Lee, §18, source receipt](../../../../references/README.md#relative-smoothing-of-singular-simplices)

## Coherent smoothing through the two-skeleton

On an intersecting pair of lateral faces, deleting the two zero barycentric weights in either order gives one lower face with the same parametrization. This is the simplicial double-face identity on the original generator. The tracks already assigned to those faces therefore give one continuous side prescription, compatible with the original bottom. At time one the extended cylinder has smoothly extendible faces. Smooth its top relative to their union by the preceding retraction argument. When concatenating the two homotopies, the trace of the joined track on every side is the predecessor track at time $\min(2t,1)$. The same clock works on both faces of every intersection. If the original generator was smooth, choose its constant track. This is compatible with all its faces because a face of a smooth generator is smooth. [Intersections](../../../SmoothPoincare/MasterTwo/SingularFaceIntersection.lean) · [Glued homotopies](../../../SmoothPoincare/MasterTwo/SingularFaceHomotopyGluing.lean) · [Time and stationarity](../../../SmoothPoincare/MasterTwo/RelativeSimplexTrackJoin.lean)

Starting at the original points and iterating to degree three gives a common smooth endpoint for every occurrence of each triangle, including nonsmooth internal triangles. Every surviving smooth boundary triangle is fixed. Their finite real chains thus satisfy $\partial w=z$ with exactly the prescribed multiplicities. For a compact nonempty Hausdorff boundaryless finite-dimensional carrier, the pinned compact Whitney embedding and the pinned smooth neighborhood retraction supply $e,U,r$ internally. Compactness enters this implementation through these geometric theorems. No diffeomorphic identification with a standard sphere is needed. [Induction](../../../SmoothPoincare/MasterTwo/RelativeSimplexSkeleton.lean) · [Pinned retraction supplier](../../../SmoothPoincare/MasterTwo/CompactSimplexRetraction.lean) · [Original homology injection](../../../SmoothPoincare/MasterTwo/CompactRelativePeriodInverse.lean)

## Consequence for the marked inverse

The new entry point proves the relative-boundary property internally for the original compact marked manifold. Smooth primitive detection for closed two-forms with zero smooth periods remains a separate premise. The weighted arguments are Fredholmness at $\delta\in(-3,0)$ and the pair of inclusions of represented primal values and formal-adjoint tests along the closed comparison with $-3/2$. The conclusion is the continuous linear equivalence on the original spaces, with underlying map equal to the given realization. No unconditional marked inverse is claimed. [Original inverse](../../../SmoothPoincare/MasterTwo/CompactRelativePeriodInverse.lean) · [Independent applications](../../reviews/RELATIVE_BOUNDARY_REPLAY_20261201.md)
