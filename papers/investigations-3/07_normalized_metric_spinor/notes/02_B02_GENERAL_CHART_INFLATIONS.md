# 02 · Concentration inside a flat chart without radial symmetry

4 December 2026, America/New_York. For Edward B. Baker III with OpenAI Codex, lead turn gpt-6.2-astra/ultra. Working deduction under B02 at cb36326f658c, using [the radial cost calculation](01_B02_RADIAL_COST_AND_ATTAINMENT.md), [E02a's normalized family](../research-progress/handoffs/05_RETURN_E02_BUBBLE.md) and [the E02d issue](../research-progress/handoffs/10_ISSUE_E02_CHART_AND_EQUALITY.md). All curvature integrals use the full manifold and tested Riemannian metric. All spinors are untwisted, positive and normalized as in RTD.

Fix the same kernel-free background b, Euclidean on the marked ball B_D. Allow **every** smooth f≥1 equal to one off B_D, with g=(Af)²b of volume V. The infimum of C(g)−C(b) among pairs with F≤s tends to 32π² as s↓0. In particular, for each fixed κ>0 a budget of 32π²−κ gives a uniform positive lower bound on F for *all* these inflations and all spinors. At budget 32π² there are sequences with F→0 and no positive uniform limit modulo diffeomorphisms. The curvature cost below is always excess over the fixed b. A metric obtained by general shearing, deflation or variation of the exterior is outside the theorem.

**Majorization in the ball.** Four-dimensional Gauss–Bonnet and conformal invariance of the Weyl integral give B=C(g)−C(b)=3∫_{B_D}|Δf/f|²dx, because b is flat there and f is constant elsewhere. Set q=|Δf|/f. Write \(z^*\) for the decreasing spherical rearrangement of the nonnegative function \(z\) on \(B_D\). Let h be the zero-Dirichlet solution of −Δh=qf on B_D. Then \(h\ge f-1\) by the maximum principle. Talenti's Theorem 1 bounds \(h^*\) above by the zero-Dirichlet radial solution with source \((qf)^*\) on \(B_D\). Its hypotheses apply with ordinary Euclidean Laplacian and bounded nonnegative source in L^{4/3} on a bounded ball. [Talenti, §2, Theorem 1(iv), pp. 702–703](https://www.numdam.org/item/ASNSP_1976_4_3_4_697_0.pdf#page=7)

For each concentric B_s⊂B_D,
\[
 \int_{B_s}(qf)^*\le\int_{B_s}q^* f^* .
\]
Indeed the left side is the supremum of ∫_E qf over sets of the prescribed volume. In a two-variable layer-cake integral the measure of E intersected with both superlevel sets is bounded by the minimum of their three measures, which is realized for the concentric rearranged sets. Radial integration of the zero-boundary Poisson equation gives a positive integral of these cumulative source masses, with radial kernel 1/(|S³|ρ³). Thus on B_D,
\[
 f^*=1+(f-1)^*\le 1+h^*\le U,\qquad
 U=1+(-\Delta_{\mathbb R^4})^{-1}\big({\bf1}_{B_D}q^*f^*\big)
\]
with the Newtonian potential decaying at infinity. The whole-space potential has a nonnegative boundary value and the same radial flux as the corresponding Dirichlet solution. This argument uses an inequality on cumulative products. There is no pointwise product identity for rearrangements.

**The cost of the majorant.** For each individual input the radial source is bounded and compactly supported. The radial flux formula gives U≥1, local absolute continuity of its first radial derivative away from 0, and U′=O(ρ) at the origin. Outside B_D, U=1+k/ρ² for some k≥0. Consequently \(-\Delta U/U=q^* f^*/U\le q^*\) inside and is zero outside, with no surface source. Set t=log(ρ/D), p=(log U)_t. Its limits at both infinities are zero. The end behavior gives p,p′=O(e^{2t}) as t→−∞ and O(e^{-2t}) as t→+∞, with the derivative estimates almost everywhere. Direct radial integration gives
\[
 3σ\int_{\mathbb R}(p'+p(p+2))^2dt=3\int_{\mathbb R^4}|\Delta U/U|^2 dx\le B .
\]
Here σ=2π² and the integrated cross term vanishes at the two ends. Thus the same excursion estimate as in the radial proof forces p+2≥δ(κ)>0 and gives a uniform L²(dt) bound on p. The boundary value of U is free in this argument. The harmonic exterior fixes it through p(0)+2=2/U(D), whence U(D)≤2/δ. For t≤0, U(De^t)≤(2/δ) exp(K√|t|). Equimeasurability and \(f^*\le U\) give a uniform L¹⁰ bound for f inside; f=1 on the complement. Now A is bounded below away from zero, Af≥A, and the kernel-free spinor estimate in [B02](01_B02_RADIAL_COST_AND_ATTAINMENT.md) gives the strict defect gap. E02a inside this flat ball proves sharpness. Its shrinking neck also proves lack of positive uniform compactness for sufficiently high budgets.

**Which side of the budget?** For this sharper test place the entire smooth E02a cutoff in the Euclidean ball, with fixed d and 2d<D. On its transition the integral of (Δf/f)² is O(r²). In B_d the main cost is 192∫ w⁴(1+1/w)⁻² dx. The omitted w⁴ tail outside B_d is O(r⁴). With x=ry, the difference from the full bubble integral divided by r tends, before multiplying by 192, to
\[
 2\int_{\mathbb R^4}(1+|y|^2)^{-3}dy=\pi^2 .
\]
Dominated convergence follows from 0≤1−(1+s)⁻²≤2s for s≥0 with s=r(1+|y|²). Hence
\[
 C(g_r)-C(b)=32\pi^2-192\pi^2r+o(r).
\]
For small r this family is admissible at the numerical budget 32π² itself. For each fixed positive gap below that number its tail exceeds the allowed budget. The curvature of a general nonflat normal ball can enter the signed correction, so the limiting calculation of E02a there retains its own scope. Combined with F=βr²+O(r³), β>0 from E02a, setting r=tε with a fixed 0<t<192π²/β gives trial energy strictly below ε(C(b)+32π²) by order ε². The improvement shrinks as ε decreases. The same escaping family is within o(ε) of the infimum in the enlarged chart class by its sharp slope. Existence, regularity or compactness for actual unrestricted minimizers does not follow from this comparison.
