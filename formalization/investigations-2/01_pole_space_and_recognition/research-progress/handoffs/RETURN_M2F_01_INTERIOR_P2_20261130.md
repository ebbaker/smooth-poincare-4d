# M2F-01-E03-P2 · A uniform physical annular estimate from Euclidean inputs

30 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Input `c74de3a1b7e40846bdc36cdfca3a49886a755389`, the [frozen request](REQUEST_M2F_01_INTERIOR_20261130.md), [B02 annular derivation](../../notes/B02_CHART_INTERIOR_AND_ANNULI_20261130.md), and the checked E03-P and coefficient-perturbation modules. Configured bounded helper GPT-6.2 Sol/ultra. Actual serving model and effort unavailable. [Lean module](../../../../SmoothPoincare/MasterTwo/WeightedRescaledInteriorEstimate.lean)

The manifold data are the original compact oriented smooth Riemannian manifold with one marked puncture, its physical metric $h$, the marked Cartesian parametrization $\Psi$, and the positively oriented orthonormal normal-chart germ. Set $U=\{y\mid 1/2<|y|<4\}$ and $K=\{y\mid 1\le |y|\le 2\}$.

- `MarkedCartesianAtlas.eventually_rescaledPotential_null` uses the original pointwise homogeneous equation on the larger annulus. It gives the homogeneous equation on $U$ for the Cartesian coefficient values $(u_R(y))_i=a_i(\Psi(Ry))$ in the original Cartesian coframe. The chain rule transports the derivative coefficients, and the rescaled scalar drift is the drift of $rD$ divided by $|y|$. The signed three-frame rows are the existing physical readout.
- `MarkedAnnularEuclideanInputs.interior` uses the same homogeneous column $u_R$ at every step. The coefficient table tests all ordered Cartesian derivatives of each slot through order two on the closed outer annulus. The physical family proof obtains a common threshold from `marked_annular_coefficients_uniform`. With graph constant $G$, product multiplier $P$, and coefficient tolerance $\varepsilon$, absorption uses $G(P\varepsilon)\le 1/2$. Cutoff cancellation holds as an identity of global zero-extended test functions. Three estimates at orders $0,1,2$ bound the inner $H^3$ norm by $(2G C_{\mathrm{cut}})^3$ times the uncut $L^2(U)$ norm.
- `MarkedCartesianAtlas.rescaledPotential_mass_integrable` proves the uncut Euclidean squared integral is finite. The coefficients are smooth near the closed outer annulus when $2\,\mathrm{A.R}<R$. `MarkedCartesianAtlas.eventually_rescaled_physical_mass` proves the exact change of variables

  $$
  R^{-4}\int_{\Psi(\{x\mid R/2<|x|<4R\})}|a|_h^2\,dV_h
    =\int_U \rho(Ry)\,|a(\Psi(Ry))|_h^2\,dy .
  $$

  The chart in the volume theorem agrees with the marked atlas on the annulus. Haar dilation contributes $R^4$ in dimension four, and $\rho$ is the square root of the determinant of the physical Gram matrix. The right-hand integrand is integrable by continuity on the closed annulus.
- `MarkedCartesianAtlas.uniform_midpoint_annularEstimate_of_euclidean` chooses $L>2\,\mathrm{A.R}$ and a nonnegative constant before the solution and scale. For every $R\ge L$, every smooth one-form homogeneous on the larger physical annulus, and every $x$ with $R<|x|<2R$, it bounds $|a(\Psi(x))|_h$ by that constant times the square root of the rescaled physical mass. The physical inverse Gram controls the squared covector lengths, and the determinant density controls the volume. `MarkedCartesianAtlas.midpoint_annularEstimate_of_euclidean` specializes this family to the E03-P annular predicate for a globally homogeneous form.

The remaining `MarkedAnnularEuclideanInputs g C` are three fixed smooth nested cutoffs with compact support, the flat first-order $H^j$ graph inequality, the coefficient-product estimate with its norm multiplier, the uniform order-zero cutoff commutator and lower norm bound at orders $0,1,2$, and the inner $H^3$ embedding. The perturbation and commutator estimates apply above a common positive radius floor when the explicit finite coefficient comparison holds. The commutator estimate takes columns smooth near the closed outer annulus. These Euclidean conditions use the specified signed rows and ordinary Cartesian integer-order norms. Their analytic proofs remain separate. [B02 derivation of the Euclidean inputs](../../notes/B02_CHART_INTERIOR_AND_ANNULI_20261130.md) · [Melrose, local elliptic estimate (1)](https://math.mit.edu/~rbm/18-155-F17/L22.pdf)

For the original smooth midpoint null condition, the supplier call is

```lean
A.midpoint_annularEstimate_of_euclidean d F₀ hn ho hpos data a hnull.2
```

## Verification

From `formalization/`, `lake build SmoothPoincare.MasterTwo.WeightedRescaledInteriorEstimate` passed on Lean `v4.35.0-rc3`. A separate importing file checked the Euclidean interior, uniform physical family, and final supplier types. The axiom audit of those three theorems, the homogeneous coordinate transfer, the exact mass change of variables, and the finite-mass theorem showed only `propext`, `Classical.choice`, and `Quot.sound`.
