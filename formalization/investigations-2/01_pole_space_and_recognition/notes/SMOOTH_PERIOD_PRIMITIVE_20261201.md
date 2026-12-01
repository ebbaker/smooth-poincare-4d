# From periods on smooth two-cycles to a smooth primitive

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance at 6945e9e and the relative-smoothing working tree. The compact carrier is a Hausdorff boundaryless finite-dimensional real smooth manifold. Orientation and metric enter in the marked application. All integrals use the original smoothly extendible singular simplices in ordered reduced barycentric coordinates. [Definition](../../../SmoothPoincare/MasterTwo/CompactDegreeTwoPeriods.lean) · [Relative smoothing](RELATIVE_BOUNDARY_20261201.md)

## From cycles to endpoints

Write $I_k$ for the integration cochain on smooth real $k$-chains. If $I_2 b$ annihilates two-cycles, then $q(\partial c)=I_2 b(c)$ is well defined on boundaries. Extend it to all smooth real one-chains using injectivity of the real additive group. The extension can also be chosen linear in each real simplex coefficient. The proof uses the equation $q\partial=I_2 b$ and values at coefficient one. These algebraic facts impose no continuity in the edge parameters. [Cochain factorization](../../../SmoothPoincare/MasterTwo/SmoothPeriodCochainPrimitive.lean)

For a closed smooth two-form in centered chart coordinates the radial primitive is
\[
 a_x(v)=\int_0^1 t\,b_{tx}(x,v)\,dt .
\]
When the derivative is alternated in $u,v$, differentiating the radial vector gives $2t\,b_{tx}(u,v)$. Closedness identifies the remaining term with $t^2(D_x b)_{tx}(u,v)$. The integrand of $da$ is thus $\partial_t[t^2 b_{tx}(u,v)]$, giving $da=b$. A cutoff equal to one near the chart center extends this germ to an ambient smooth one-form. Smaller smoothly contracting patches $U_i$ cover the compact manifold, with ambient forms $a_i$ satisfying $da_i=b$ throughout $U_i$. This implements the radial Poincaré argument directly on the pinned form representation. [Radial formula](../../../SmoothPoincare/MasterTwo/LocalTwoFormPrimitive.lean) · [Cutoff](../../../SmoothPoincare/MasterTwo/PrimitiveGermExtension.lean) · [Contracting cover](../../../SmoothPoincare/MasterTwo/ContractingChartCover.lean) · [Calegari, §2.4](../../../../references/README.md#radial-primitive-on-the-original-compact-carrier)

On $U_i$ the discrepancy $q-I_1a_i$ kills triangle boundaries by simplex Stokes. The smooth contraction prism gives zero first homology on the supported complex. Exactness and coefficient injectivity give a vertex cochain whose coboundary is the discrepancy. Evaluating at coefficient one gives a function $f_i$ satisfying
\[
 f_i(y)-f_i(x)=q(e)-\int_e a_i
\]
for every supported smooth edge $e:x\to y$. Face zero is the terminal point and face one the initial point. [Endpoint calculation](../../../SmoothPoincare/MasterTwo/ChartPeriodPotential.lean)

## Smooth overlap differences and descent

On $U_i\cap U_j$, the unknown edge value cancels. Put $F_{ij}=f_i-f_j$. Its increment along every smooth edge is the integral of the closed one-form $a_j-a_i$. Locally the pinned degree-one Poincaré lemma supplies a smooth scalar potential $g$ for this form. Use a smooth edge from each point of a smaller contracting patch to its center. The fundamental theorem of calculus gives the same increment for $g$. Hence $F_{ij}=g+\mathrm{const}$ there. This proves smoothness and $dF_{ij}=a_j-a_i$ on the entire overlap, including when it has several components. The actual functions telescope on every triple overlap. [Smooth edges and integration](../../../SmoothPoincare/MasterTwo/SmoothEdgePotential.lean) · [Transition functions](../../../SmoothPoincare/MasterTwo/PeriodOverlapRegularity.lean)

Let $\rho_k$ be a subordinate smooth partition of unity. On $U_i$ put $g_i=\sum_k\rho_k F_{ik}$, extending each weighted summand by zero off $U_k$. Subordination and local finiteness give smoothness. On each overlap $g_i-g_j=F_{ij}$, so $a_i+dg_i=a_j+dg_j$. The corrected local forms glue to a smooth one-form on $M$ whose derivative is $b$. Conversely, simplex Stokes gives zero periods for every exact form on all smooth two-cycles. [Descent](../../../SmoothPoincare/MasterTwo/SmoothPrimitiveDescent.lean) · [Global theorem](../../../SmoothPoincare/MasterTwo/CompactPeriodPrimitive.lean)

A separate pointwise test compares the values on individual triangles. At a nonzero evaluation of a two-form, the pullback to sufficiently small affine chart triangles in the prescribed tangent directions has a fixed strict sign after rescaling. Their positive area detects this evaluation. Thus equality on *all triangles* implies pointwise equality of two-forms. Only the cycle test is needed for the global primitive above. [Small-triangle detection](../../../SmoothPoincare/MasterTwo/SmallTriangleDetection.lean)

## The marked application

A topological homotopy equivalence with $S^4$ kills continuous real $H_2$. The checked relative smooth-chain comparison then kills smooth $H_2$ on the original carrier. Tetrahedron Stokes makes each closed form's period descend to this homology. The primitive theorem gives $H^2_{\mathrm{dR}}(M)=0$, supplying the smooth primitive needed in the compact midpoint energy identity. For $-3<\delta<0$ the public inverse takes single-weight Fredholmness and two distinct persistence arguments on the closed segment to $-3/2$, for primal null values and formal-adjoint null tests. Its underlying map is the original marked realization. [Homology comparison](../../../SmoothPoincare/MasterTwo/CompactRelativePeriodInverse.lean) · [Marked inverse](../../../SmoothPoincare/MasterTwo/CompactPeriodPrimitive.lean)
