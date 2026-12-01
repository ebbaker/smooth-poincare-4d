# Compact smooth Stokes on the marked carrier

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Input checkout 6945e9e9c890f5326ae83daf277f01591caeb7c4. Selected lead GPT-6.2 Astra/ultra, bounded components GPT-6.2 Sol/ultra. Actual serving settings unavailable. [Frozen assignments](../../research-progress/handoffs/SIMPLEX_LOCALIZED_REQUEST_20261201.md) · [Current scientific A1, §2](../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility)

Let \(M\) be a smooth real boundaryless manifold and \(\sigma\) a singular simplex that extends smoothly to a neighborhood of its closed domain. The chain complex used in the compact comparison has exactly these generators. For
\[
 D_k=\{x\in\mathbb R^k:x_i\geq0,\ \textstyle\sum_i x_i\leq1\},\qquad
 w(x)=(1-\textstyle\sum_i x_i,x_0,\ldots,x_{k-1}),
\]
the period integrates the form at \(\sigma(w(x))\) on the ordered images of the coordinate vectors. Its derivative is taken within \(D_k\). The convex domain has nonempty interior, so this derivative agrees on all of \(D_k\) with the derivative of any smooth extension. Omitting vertex \(i\) inserts a zero in position \(i\) of the full weights. This identifies the reduced affine maps pointwise with the singular face operators even when a simplex is degenerate. The orientation convention and the coordinate proof are those of Calegari, §3.3, Theorem 3.3.1. [Source record](../../../../references/README.md#ordered-simplex-stokes-for-compact-smooth-periods) · [Face maps and derivatives](../../../SmoothPoincare/MasterTwo/CompactSimplexFaces.lean) · [Local pullback and exterior derivative](../../../SmoothPoincare/MasterTwo/TrianglePullback.lean)

For a coordinate component \(F\in C^1(D_{k+1})\), deleting coordinate \(i\) gives \(y\in D_k\) and leaves \(0\leq x_i\leq1-\sum y_j\). Write \(\iota_i(t,y)\) for reinserting \(t\). The coordinate permutation preserves the ordinary product Lebesgue volume. Fubini on the indicated closed set, followed by the one-dimensional fundamental theorem of calculus, gives
\[
 \int_{D_{k+1}}\partial_i F=
 \int_{D_k}\!\left[F\!\left(\iota_i(1-\textstyle\sum_j y_j,y)\right)-
                         F\!\left(\iota_i(0,y)\right)\right]dy.
\]
This holds in every dimension. The steps below identify its flux with the alternating simplicial boundary in the two degrees needed here. [Coordinate slicing](../../../SmoothPoincare/MasterTwo/SimplexCoordinateFlux.lean)

For a one-form with pullback \(P\,dx+Q\,dy\), integrate \(\partial_xQ-\partial_yP\) on \(D_2\). The sloping face is \((1-t,t)\) with velocity \((-1,1)\). The vertical and horizontal faces are \((0,t)\) and \((t,0)\). The resulting integrals have signs \(+,-,+\) and densities \(Q-P,Q,P\). Evaluation at the unique reduced coordinate identifies the \(D_1\) measure with \(dt\) on \([0,1]\). [Triangle Stokes on simplices and chains](../../../SmoothPoincare/MasterTwo/CompactSimplexStokes.lean)

For a two-form on a singular tetrahedron let \(B_{ij}=(\sigma^*\beta)(e_i,e_j)\). Its exterior derivative has density \(\partial_0B_{12}-\partial_1B_{02}+\partial_2B_{01}\). The three choices of dependent coordinate parametrize the upper face differently. Reflecting one interval inside each triangular slice twice identifies their integration measures with that of \(H(s,t)=(1-s-t,s,t)\). Its ordered tangents give
\[
 \sigma^*\beta(-e_0+e_1,-e_0+e_2)=B_{12}-B_{02}+B_{01}.
\]
The lower faces at \(x_0,x_1,x_2=0\) contribute \(-B_{12},+B_{02},-B_{01}\) at their respective points. Thus \(\int_\sigma d\beta=\sum_{i=0}^3(-1)^i\int_{\delta_i\sigma}\beta\) for the original period. Extending by the real coefficients gives the chain equality. Neither proof assumes a global extension of the simplex into \(M\). [Common upper face](../../../SmoothPoincare/MasterTwo/TetrahedronFlux.lean) · [Face integrals](../../../SmoothPoincare/MasterTwo/TetrahedronFaceIntegrals.lean) · [Tetrahedron Stokes](../../../SmoothPoincare/MasterTwo/TetrahedronStokes.lean)

## Consequence for the original inverse

Stokes now supplies both integration fields of the period comparison. Two geometric implications remain. First, a smooth two-cycle which bounds in continuous real chains must bound in the smooth subcomplex. Second, a smooth closed two-form with zero periods on all smooth two-cycles must have a global smooth one-form primitive. With these hypotheses, compact \(H_2(M;\mathbb R)=0\) for the given homotopy equivalence \(M\simeq S^4\) supplies the smooth compact primitive. The punctured degree-one primitive is already available for this same marked point. [Period construction](../../../SmoothPoincare/MasterTwo/CompactDegreeTwoPeriods.lean) · [Reduced inverse](../../../SmoothPoincare/MasterTwo/SimplexPeriodInverse.lean)

For each \(-3<\delta<0\) the operator acts between the original real completions, with target weight \(\delta-1\). The analytic proof requires Fredholmness of the complex realization at the chosen weight and, separately, the two inclusions comparing the represented primal kernel and formal-adjoint tests to their values at \(-3/2\) across the closed comparison segment. The complementary adjoint weight is \(-3-\delta\). The conclusion identifies the equivalence's continuous linear map with the original realization. Its existence without the two comparison and two weighted hypotheses remains open in Lean.
