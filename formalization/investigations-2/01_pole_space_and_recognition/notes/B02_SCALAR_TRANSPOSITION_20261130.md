# First weak derivatives of the marked adjoint scalar

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead GPT-6.2 Astra/ultra, bounded proof helpers configured GPT-6.2 Sol/ultra. Actual serving settings unavailable. Input `01ac1ed919b0488496fafc68fc53fa846051aaf8` and the [reviewed chart theorem](../../numerics/CHART_INTERIOR_VERIFICATION_20261130.md). This B02 argument concerns the real scalar slot of the original mixed weak adjoint at the physical midpoint on the oriented Riemannian puncture. [Bounded proof interfaces](../research-progress/handoffs/REQUEST_M2F_01_SCALAR_TRANSPOSITION_20261130.md)

## The two balls and the measure

Write $X=M\setminus\{p\}$, $h=g_e$, $d\mu=dV_h$ and $a^{ij}=J h^{ij}$. The global test $d\phi$ has zero negative two-form row. The marked Green pairing gives integrability and $\int u\,\partial_i(a^{ij}\partial_j\psi)=0$ for each compact smooth chart test. Here $u=f\circ(\mathrm{extChartAt})^{-1}\circ\kappa^{-1}$ is the scalar read from the given pair $(f,\beta)$.

Fix $0<r<R$ with $\overline{B_R(z)}$ in the chart target. The mixed mass bounds $\int_X e.\mathrm{radius}^{-1}(f^2+|\beta|_h^2)\,d\mu$. On the compact inverse image of $\overline{B_R(z)}$ the positive marked radius is bounded above, hence $f$ is square integrable there. The chart restriction theorem transfers this same function to Lebesgue $L^2(B_R)$. Restriction gives the inner-ball norm. An inner-ball norm alone cannot be extended by measure monotonicity. The older predicate for arbitrary raw $u$ has different quantifiers. The physical theorem furnishes the outer norm from the mixed pair itself. [Compact restriction and chart transfer](../../../SmoothPoincare/MasterTwo/WeightedLocalScalarRegularity.lean) · [Marked application](../../../SmoothPoincare/MasterTwo/WeightedScalarNestedEntry.lean)

## Transposition

Extend $a$ to a smooth symmetric elliptic matrix $B$ agreeing with it on the outer closure. Choose an outer elliptic coefficient $A=\rho B$ in $B_R$, $\rho>0$ constant, and set $P=\operatorname{div}(B\nabla)$. The tests supported there see exactly $P$. For $\psi\in C_c^\infty(B_r)$ and a coordinate $i$, solve the zero-Dirichlet variational problem on $B_R$ with vector datum $-\rho\psi e_i$. With the pinned right-hand side $-\int F\cdot\nabla w$, the variational scalar source is $-\rho\partial_i\psi$. Consequently $Pv=+\partial_i\psi$. Testing against the auxiliary solution and applying Poincaré gives
\[
 \|v\|_2+\|\nabla v\|_2\le (1+C_P)\rho\lambda_A^{-1}\|\psi\|_2.
\]
The inhomogeneous bootstrap applies to this variational solution and smooth source. It gives a smooth representative on the intermediate ball $U=B_t$, $t=(r+R)/2$. The weak gradient equals its classical gradient there. This is the only field assigned zero trace. [Dirichlet lift and sign computation](../../../SmoothPoincare/MasterTwo/ScalarDirichletLift.lean)

Take $\chi=1$ on $\overline{B_r}$ with support in $\overline{B_{(r+t)/2}}\subset U$. The product $\chi v$ is a global compact smooth test, including across its zero region. Matrix symmetry gives the pointwise identity
\[
 P(\chi v)-\chi Pv=v P\chi+2\sum_{ij}B^{ij}\partial_i\chi\,\partial_j v.
\]
On $\overline U$ the right side is bounded by $C(|v|+|\nabla v|)$ with $C$ fixed before $i$ and $\psi$. Since $\chi Pv=\partial_i\psi$ on $U$, the original annihilation identity and Cauchy–Schwarz give
\[
 \left|\int_{B_r}u\partial_i\psi\right|
 \le C'\|u\|_{L^2(U)}\|\psi\|_{L^2(B_r)} .
\]
The test norms in $B_r$ and $B_R$ agree by its support. The signed functional $\psi\mapsto-\int u\partial_i\psi$ descends to the image of compact smooth tests in $L^2(B_r)$. Hahn–Banach and Riesz give a coordinate weak derivative of the original $u$. All coordinates yield $u\in W^{1,2}(B_r)$. This proof realizes the first-order case of smooth interior elliptic regularity directly with pinned variational results. [Cutoff bound](../../../SmoothPoincare/MasterTwo/ScalarDivergenceCutoff.lean) · [Test duality](../../../SmoothPoincare/MasterTwo/ScalarTestDuality.lean) · [Transposition proof](../../../SmoothPoincare/MasterTwo/ScalarInteriorTransposition.lean) · [Melrose, Lecture 18, Theorem 1, $m=2$, $s=-1$](https://math.mit.edu/~rbm/18-155-F17/L18.pdf)

## The weak equation and its use in the inverse

On $B_r$ fix **any** elliptic coefficient equal there to $k a$, $k>0$ constant. Its definition outside the ball plays no role. For a compact smooth test the flux $a\nabla\psi$ is smooth on the chart and vanishes near each point outside the test support. Integrating the known divergence equation by parts against the weak derivatives, transposing using symmetry and multiplying by $k$ give the zero bilinear form. The pinned density theorem extends this equality to every $H^1_0$ test and every Sobolev witness. The outer scaling $\rho$ was used solely in the auxiliary lift. The inner scaling $k$ is independently quantified. The higher-order theorem then gives a smooth representative on smaller balls and the existing gluing theorem identifies it almost everywhere for $d\mu$. [Weak equation and test density](../../../SmoothPoincare/MasterTwo/WeightedScalarWeakEquation.lean) · [Physical weak solution](../../../SmoothPoincare/MasterTwo/WeightedScalarNestedEntry.lean)

Under the marked normal-end hypotheses the midpoint energy identity forces this scalar to vanish. Almost-everywhere scalar replacement keeps $\beta$ in the original mixed equation. The new inverse therefore takes primal chart regularity, fixed annular estimates, compact negative-field regularity and the two specified de Rham zero objects. It still uses Fredholmness of the original complex operator at paper weight $-\delta$ and transport of the same primal and formal-adjoint distributions across the closed segment from $-\delta$ to $3/2$. These are distinct inputs under Theorem 6.2 and Lemma 7.1, respectively. [Marked scalar and real inverse](../../../SmoothPoincare/MasterTwo/WeightedScalarInteriorInverse.lean) · [Lockhart–McOwen, §§6–7, pp. 432–434](https://www.numdam.org/article/ASNSP_1985_4_12_3_409_0.pdf#page=27)
