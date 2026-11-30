# Interior regularity of the represented primal one-form

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Input checkout 2fe7e3148bd46312a950c37dcfe3251ecc30df1c. Selected lead GPT-6.2 Astra/ultra. Bounded proof helpers were configured GPT-6.2 Sol/ultra and the independent reviewer GPT-6.2 Astra/ultra. Actual serving settings unavailable. The source is the weighted argument in the [A1 derivation](../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md), with the metric, signed projection, chart and volume conventions of the [preceding formal milestone](B02_SCALAR_TRANSPOSITION_20261130.md).

## Recovering the represented value

On the oriented Riemannian puncture $X=M\setminus\{p\}$ use the marked metric $h=g_e$, its positive chart density $J$ and the given end radius. For a represented covariant jet at any real weight let $u_j=h(V,\partial_j)$ in an interior chart, transported by the fixed Euclidean isometry. The chart Green equation supplies integrability and zero integral of $\sum_j u_j J(h^{-1}D^*v)_j$ for each original compact scalar/negative two-form target test supported in the chart. The coordinate frame and its dual, metric lowering, inverse Gram matrix and density all occur in the comparison. The weighted distance to a smooth test jet bounds the local $L^2$ norm of the difference. On the compact inverse image of the outer ball closure, the positive weight is bounded away from zero and the coordinate frames are bounded. Chart transfer therefore gives $u_j\in L^2(B_R,dy)$ for each $j$, before restriction to a smaller ball. [Pairing, integrability and reconstruction](../../../SmoothPoincare/MasterTwo/PrimalChartPairing.lean)

## Differentiated target tests

Write $D=(d^*,\sqrt{2}P^-d)$. For each $i,k$ take the principal column $w_{ik}=\sigma_D(dy^k)(\partial_i^\flat)$. Its scalar is $-\delta_{ik}$. Its negative two-form component admits a global smooth negative extension agreeing on the chosen ball. For $\psi\in C_c^\infty(B_R)$, $(\partial_k\psi)w_{ik}$ is an original global compact mixed test supported in the chart. The product rule for the full transpose differentiates the scalar multiplier with principal symbol $-\sigma_D^*$; the undifferentiated multiplier gives the actual transpose of the column. The density-weighted readout of this latter term is $Y_{ijk}$. Polarization of the normalized negative wedge and contraction against the symmetric Hessian give
\[
 \sum_{k,l}(\partial_l\partial_k\psi) C_{jikl}
 =-\delta_{ij}\sum_{k,l}Jh^{lk}\partial_l\partial_k\psi.
\]
This identity uses the signed fibre star and the factor $\sqrt2$ from the original operator. Only its symmetric contraction is needed. [Transpose product](../../../SmoothPoincare/MasterTwo/PrimalTransposeColumns.lean) · [Physical frame](../../../SmoothPoincare/MasterTwo/PrimalSquareFrame.lean) · [Hessian contraction](../../../SmoothPoincare/MasterTwo/PrimalHessianCancellation.lean)

Choose a smooth elliptic extension $B$ equal to $Jh^{-1}$ on the outer closure. Put $P_B=\mathrm{div}(B\nabla)$ and, on the ball, $b_{ijk}=Y_{ijk}+\delta_{ij}\sum_l\partial_l B^{lk}$. Extend $Y$ using a cutoff identically one there. Summing the four global Green tests gives, for each $i$ and every compact smooth $\psi$,
\[
 -\rho\int_{B_R} u_i P_B\psi
 =-\int_{B_R}\sum_k\Big(\sum_j\rho b_{ijk}u_j\Big)\partial_k\psi .
\]
Here $\rho>0$ is constant and the normalized coefficient agrees with $\rho B$ on the ball. The physical tests have zero zeroth-order coefficient. The equation differentiates only the tests. [Square tests](../../../SmoothPoincare/MasterTwo/PrimalSquareTests.lean) · [Green equation for the same value](../../../SmoothPoincare/MasterTwo/PrimalChartSystem.lean)

## Weak entry and smoothness

For each component the right side is an energy functional on the outer ball, since the smooth drift is bounded on compact sets and the four components are square integrable there. Solve its zero-Dirichlet variational problem. Subtracting that solution leaves a homogeneous distribution to which scalar transposition applies. Adding back gives first weak derivatives of $u_i$ on an intermediate ball. Integrating by parts in the coefficients makes the system source a smooth linear combination of the components and their first derivatives. Simultaneous interior Sobolev induction gives every finite order on smaller balls. A smooth vector representative agrees with the four original components almost everywhere on the inner ball. Chart Haar reconstruction and overlap uniqueness recover the physical one-form. This argument uses the shared scalar elliptic principal matrix for this system. [Energy forcing](../../../SmoothPoincare/MasterTwo/PrimalSystemWeakEntry.lean) · [Bootstrap](../../../SmoothPoincare/MasterTwo/PrimalSystemRegularity.lean) · [Distributional theorem](../../../SmoothPoincare/MasterTwo/PrimalDistributionalSystem.lean)

## Scope of the inverse

The local theorem takes the represented jet, a chart center and its physical Green equation at arbitrary real weight. Global Green nullity gives a smooth one-form on the puncture whose sharp equals the original $V$ almost everywhere. Substituting the midpoint specialization in the inverse leaves compact $L^1$ negative Hodge regularity, the fixed Euclidean annular inequalities, and vanishing of the smooth degree-one de Rham object on $X$ and degree-two object on $M$. Theorem 6.2 supplies Fredholmness for the actual complex radius-scaled operator at the single paper weight $-\delta$. Lemma 7.1 supplies the primal and formal-adjoint null inclusions for the same distributions on the closed segment joining $-\delta$ and $3/2$. The two uses and their exceptional-set hypotheses remain distinct. The weighted inverse is conditional. Full A1 and A2 have independently replayed manuscript proofs and remain open in Lean. Universal zero-free existence remains open. [Physical theorems](../../../SmoothPoincare/MasterTwo/WeightedPrimalInteriorRegularity.lean) · [Lockhart–McOwen source comparison](B02_COMPLEX_SOBOLEV_ADJOINT_20261130.md)
