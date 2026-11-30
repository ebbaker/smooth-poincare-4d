# M2F-01-E03-P · Annular decay and midpoint primitive oscillation

30 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Input `c74de3a1b7e40846bdc36cdfca3a49886a755389` and the [frozen E03 request](REQUEST_M2F_01_INTERIOR_20261130.md). Configured bounded helper GPT-6.2 Sol/ultra. Actual serving model and effort unavailable. [Lean module](../../../../SmoothPoincare/MasterTwo/WeightedAnnularDecay.lean)

Write $h$ for the physical metric on the marked oriented Riemannian puncture $X$ and $E(q)=|a(q)|_h^2$ for the squared length of the smooth one-form $a$, computed using its metric dual. The midpoint label is $\delta=-3/2$. The radius $r$, parametrization $\Psi$, and volume $dV_h$ come from the existing marked data.

- `midpoint_marked_value_mass_integrable` derives $\int_X E/r\,dV_h<\infty$ from `HasFinitePoleGaugeSobolevNorm I e g (-(3/2)) a`. The cylindrical density is $r^{-4}$, and the square of the midpoint value factor is $r^3$.
- `MarkedCartesianAtlas.midpoint_annular_mass_bound` proves integrability on $S_R=\Psi(\{x\mid R/2<|x|<4R\})$ and $\int_{S_R}E\,dV_h\le 4R\int_X E/r\,dV_h$ for $2\,\mathrm{A.R}<R$. The marked radius agrees with the Cartesian norm throughout the annulus.
- `MarkedCartesianAtlas.HasMidpointAnnularEstimate A a` states that there are $L>2\,\mathrm{A.R}$ and $K\ge 0$ such that, for every $R\ge L$ and every $x$ with $R<|x|<2R$, one has

  $$
  |a(\Psi(x))|_h\le K\left(R^{-4}\int_{S_R}E\,dV_h\right)^{1/2}.
  $$

  The fixed-annulus argument uses the Cartesian coefficients at $Ru$, the signed rescaled homogeneous system, nested cutoffs, and Sobolev embedding. The density and inverse Gram compare the rescaled physical mass with the ordinary fixed-annulus coefficient integral. The uniform interior estimate is the analytic premise of E03-P. [Melrose, local elliptic system estimate (1)](https://math.mit.edu/~rbm/18-155-F17/L22.pdf) · [Lockhart–McOwen, (2.4)](https://www.numdam.org/article/ASNSP_1985_4_12_3_409_0.pdf#page=13)
- `MarkedCartesianAtlas.midpoint_pointwise_decay_of_annularEstimate` uses $R=3|x|/4$ to obtain $|a(\Psi(x))|_h\le K'|x|^{-3/2}$ uniformly on one full exterior.
- `MarkedCartesianAtlas.midpoint_primitive_oscillation_of_annularEstimate` takes the framed orthonormal normal-chart germ used in the primal Stokes theorem, the finite midpoint norm, a smooth primitive $dF=a$, and the annular estimate. It returns the primal kernel's radial and angular oscillation bounds using derivatives of $F\circ\Psi$. The base direction is the first Cartesian unit vector. The angular paths follow great circles, including at the antipode, with Cartesian speed at most $2\pi$ on $[0,1]$. The limiting Gram bounds physical speed uniformly, and integrating the derivatives gives oscillation bounds of order $r^{-1/2}$.

With `hnull : IsMarkedSmoothPrimalNull d e (-(3/2)) a` and `hF : (DifferentialForm.ofFunctionMap F).exteriorDerivative = a`, the existing kernel theorem's oscillation supplier can use

```lean
A.midpoint_primitive_oscillation_of_annularEstimate F₀ hn ho a F hnull.1 hF
  (hAnnular a hnull)
```

Here `hAnnular : ∀ a, IsMarkedSmoothPrimalNull d e (-(3/2)) a → A.HasMidpointAnnularEstimate a`. The kernel argument also requires distributional regularity and punctured de Rham exactness. The scalar test and compact negative form belong to separate E03 packets.

## Verification

From `formalization/`, `lake build SmoothPoincare.MasterTwo.WeightedAnnularDecay` passed on the pinned Lean `v4.35.0-rc3` package. A fresh importing file checked the four public theorem types and printed their axioms. Each uses only `propext`, `Classical.choice`, and `Quot.sound`.
