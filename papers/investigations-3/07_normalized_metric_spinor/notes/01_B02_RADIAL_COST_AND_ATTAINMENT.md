# 01 · The price of radial conformal concentration

4 December 2026, America/New_York. Working derivation for Edward B. Baker III with OpenAI Codex. Lead turn metadata gpt-6.2-astra/ultra. Input cb36326f658c, [RTS §6](../../06_real_time_dynamics/05_dirac_twistor_evolution/manuscript/inertial_twistor_energy.tex) blob 152d23fa84b3, and the fixed families in [E01](../research-progress/handoffs/01_ISSUE_E01_LOG_PROFILE.md) and [E02a](../research-progress/handoffs/04_ISSUE_E02_COMPACTNESS_AND_SHEAR.md). The following loss threshold concerns one class of competitors. It does not assert a compactness theorem on the space of metrics.

## An exact restricted threshold

Let b be a fixed smooth volume-V metric on a closed oriented Riemannian spin four-manifold, Euclidean on a marked ball of radius D, and suppose its positive twistor operator has trivial kernel. Fix V=8π²/3 and the RTD chirality. Take all smooth nonnegative radial functions u supported in that ball (constant zero across the outer boundary), with normalized metrics g=a²b, a=A exp(u), A⁴=V/∫exp(4u). Allow every smooth positive half-spinor of unit L²(g) norm. Set C(g)=∫|Ric°|² and F=½∫|Pψ|². In this class,
\[
 \lim_{s\downarrow0}\inf_{F\le s}\{C(g)-C(b)\}=32\pi^2.                 \tag{1}
\]
More precisely, a fixed budget C(g)−C(b)≤32π²−κ, 0<κ<32π², gives a positive lower bound for F depending on b, D and κ. The statement allows all spinors, without radial symmetry. The flat ball is convenient for the exact lower bound. A background with such a ball and trivial kernel is admissible on any target, for example by prescribing nonzero self-dual Weyl tensor on a disjoint chart and interpolating smooth positive metrics outside the two inner balls. Twistor prolongation forces W⁺ to vanish everywhere if a nonzero positive twistor exists. Only one conformal class is explored after b is fixed. [RTD §7](../../06_real_time_dynamics/manuscript/spinors_and_infinity.tex)

Use t=log(ρ/D), p=du/dt, and σ=|S³|=2π². Then p(−∞)=p(0)=0. The radial coefficient in (Hess u−du⊗du)° is u″−u′/ρ−(u′)² before multiplying by the trace-free radial unit tensor. Its squared norm carries the factor 3/4. Conformal covariance of the squared covariant two-tensor measure cancels the metric weights, including A. Hence exactly
\[
 B:=C(g)-C(b)=3σ\int_{-\infty}^0(p'-p(p+2))^2dt
 =3σ\int_{-\infty}^0(p'^2+p^2(p+2)^2)dt .
\]
The cross term is an exact derivative with equal endpoint values. If p ever reaches −z, 0≤z≤2, first entry and return to zero give
\[
 B\ge 6σ\int|p'||p(p+2)|\,dt
 \ge12σ\int_{-z}^0|v(v+2)|\,dv=12σ(z^2-z^3/3).
\]
At z=2 the right side is 32π². Under the strict budget, continuity and strict monotonicity on (0,2) supply δ(κ)>0 such that p+2≥δ everywhere. Consequently ∫p²≤B/(3σδ²) and, by integration from the outer boundary, 0≤u(t)≤K√|t| for a common K. This yields uniform bounds on ∫exp(ku) for every fixed finite k since the radial integral is bounded by σD⁴∫₀^∞exp(−4y+kK√y)dy. In particular A is bounded below and above, a is uniformly bounded below, and its L¹⁰(b) norm is bounded.

Write any tested spinor as a normalized conformal transport of v on b. On this *fixed* kernel-free background, the elliptic estimate for P*P, the positive first eigenvalue and the four-dimensional Sobolev embedding give ‖v‖₄≤S_b‖P_b v‖₂. Thus
\[
 2F=\frac{\int a^3|P_bv|^2}{\int a^5|v|^2}
 \ge \frac{(\inf a)^3}{S_b^2\|a\|_{10}^5}.
\]
This proves the lower bound for (1). If b has a twistor, the constant profile already attains F=0 and the restricted threshold becomes zero. [Original quotient](../../06_real_time_dynamics/manuscript/spinors_and_infinity.tex) · [Fixed-class elliptic estimate](../../../investigations-1/03_first_order_twistor/02_dirac_and_twistor_spinors/manuscript/dirac_twistor_and_yamabe_rigidity.tex)

For sharpness take the E02a profile f=1+θr/(r²+ρ²), using a cutoff supported inside the flat ball, and the normalized positive trial spinor cut off at radii √r and 2√r. Its logarithm u=log f is admissible. In four flat dimensions w=r/(r²+ρ²) satisfies −Δw=8w³ and ∫ℝ⁴w⁴=π²/6. In the fixed cutoff transition all w derivatives needed here are O(r). In the inner ball the increment in the scalar-square integral tends to 48²π²/6 by ρ=ry and dominated convergence using (w³/(1+w))²≤w⁴. The integral of Weyl square stays fixed, so Gauss–Bonnet gives the increment divided by 12 for C. This yields 32π². In the spinor cutoff annulus a is bounded, the numerator is O(r) and the core gives denominator at least c/r. Hence F=O(r²). This completes (1). The sharpness sequence may approach the limiting budget from either side. A pointwise inequality right at the limiting value would require separate analysis. [Gauss–Bonnet, Chang–Gursky–Yang (0.4) and Remark 2](https://www.numdam.org/item/10.1007/s10240-003-0017-z.pdf#page=3)

## What approximate minimization supplies on each smooth carrier

Return to all normalized smooth pairs on a fixed closed oriented spin four-manifold M. Define Iε=inf(F+εC), m=lim_{s↓0} inf_{F≤s} C, and c=inf_b C(b) over all smooth normalized metrics on M. E02a on each fixed smooth b gives
\[
      c\le m\le c+32\pi^2,\qquad \lim_{ε\downarrow0} I_ε/ε=m.         \tag{2}
\]
For the upper comparison in (2), any δ>0 permits choices F≤ε² and C≤m+δ by the definition of m. Conversely choose smooth pairs within o(ε) of Iε. Nonnegativity and the upper comparison imply F=O(ε), limsup C≤m; F→0 gives liminf C≥m. Then (F/ε)+C≤m+o(1) gives the stated limit and indeed F=o(ε), C→m. Near-minima exist by the definition of an infimum; stationarity at any finite ε is unnecessary. Repeating this argument on the radial class in (1) gives its slope C(b)+32π². The E02a sharpness sequence with r chosen to give F=o(ε) is consequently within o(ε) of the *restricted* infimum and escapes even modulo smooth pullback. This last conclusion is about actual near-minimality in the specified flat-chart radial class. Whether it minimizes among all metrics is open.

For a homotopy sphere, (2) constructs approximate configurations in the variational sense without an identification with the standard sphere. A sequence of such near-minimizers becomes a recognizing construction if one proves the following geometric input. After smooth marking-preserving spin pullbacks on the original M, the metrics converge uniformly and strongly in W¹,⁴ to a smooth positive metric. Fix one background spin frame comparison via symmetric frames. The first-order operators then converge H¹→L², since the principal coefficients converge uniformly and the connection coefficients converge in L⁴. The elliptic estimate on the smooth limit absorbs the difference. Rellich compactness preserves the unit spinor norm in the limit and F→0 gives a weak twistor, smooth by elliptic regularity. It has F=0 and therefore solves the original rest equation. This route to the endpoint uses the vanishing residual itself. It requires neither fourth metric derivatives nor an exchange of limits in the modified Euler equation. The orbit criterion for the original law remains the stronger late-interval statement in RTD Theorem 2.1. [RTS Proposition 6.1 and Theorem 6.2](../../06_real_time_dynamics/05_dirac_twistor_evolution/manuscript/inertial_twistor_energy.tex#L470)

The E02a separating sphere has area tending to zero while both sides retain positive volume. A uniformly positive C⁰-compact family on the compact carrier has a uniform isoperimetric bound by metric comparison, invariant under pullback. Thus bounded C and vanishing F alone fail even this necessary test. A claim about *unrestricted* near-minimizers still needs a selection or a strict comparison excluding all loss, including collapse and changes of conformal class. A strict inequality against the single cost c+32π² would only address minimizing sequences with that particular lower loss bound; a universal energy splitting or a marked compactness theorem has not been derived.
