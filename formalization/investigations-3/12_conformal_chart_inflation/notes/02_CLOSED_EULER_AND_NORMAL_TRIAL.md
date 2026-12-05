# F3-CHI-E01 and E02 · Closed Euler comparison and the normal-chart trial

5 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI Codex. Lead gpt-6.2-astra / ultra, bounded gpt-6.2-sol / ultra executors. Baseline `7ec81814aea7`. The [M4 audit](../../research-progress/handoffs/13_MS_M4_PUBLIC_CHECK.lean), [frozen packets](../../research-progress/handoffs/14_CHI_EULER_AND_CHART_ISSUE.md) and [edition and pins](../../research-overview/03_OVERVIEW.md#source-edition-and-dependencies) identify the inputs. The master §7.2 and NMS concentration sources retain SHA-256 prefixes `73a417a0d260` and `d6ce7a8f3989`.

## Closed conformal comparison

Let \(b\) be any smooth positive Riemannian metric on a closed connected oriented smooth four-manifold, \(u\) any smooth real function, and \(g=e^{2u}b\). The curvature comparison uses no spin structure. In the four-index convention write
\[
 \mathcal E_b=\tfrac14|W_b|_{\mathrm{tens}}^2-\tfrac12|\mathrm{Ric}_b^\circ|^2+\tfrac1{24}R_b^2.
\]
The earlier subtraction retained equality of the two Euler integrals as a hypothesis. The projected Weyl operator squares in Lean sum to the first term. Their conformal weights cancel against the changed volume. The classical closed Chern–Gauss–Bonnet identity assigns both integrals the value \(8\pi^2\chi(M)\); the checked proof below establishes their equality directly for every conformal change. [M1 proof](../../../SmoothPoincare/Master3/ConformalRicciCost.lean) · [Chang–Gursky–Yang, (0.4) and Remark 2, p. 107](https://www.numdam.org/item/10.1007/s10240-003-0017-z.pdf#page=3)

Use \(v=\nabla_b u\), \(q=|v|^2\), \(H=\nabla_b^2u\), and \(l=\Delta_bu=\operatorname{div}_b v\). Lower both Ricci slots throughout. Evaluating the conformal Ricci and scalar laws in a \(b\)-orthonormal frame and contracting back with \(b\) gives the identity
\[
 e^{4u}\mathcal E_g-\mathcal E_b=
 (2\langle\mathrm{Ric}_b,H\rangle-R_b l)
 +2(l^2-|H|^2-\mathrm{Ric}_b(v,v))
 +2(q l+2H(v,v)).
\]
The finite frame expansion checks both the factor of four in the pullback weight and the cancellation of the fourth-degree term. Each term on the right is integrable in \(dV_b\). [Frame calculation](../../../SmoothPoincare/Master3/ConformalEulerPolynomial.lean) · [Intrinsic contractions](../../../SmoothPoincare/Master3/ConformalEulerContractions.lean)

* The contracted Bianchi identity gives \(\operatorname{div}\mathrm{Ric}_b=\tfrac12 dR_b\). Integrating the Ricci–Hessian pairing by parts and applying scalar Green to \(R_b\Delta_bu\) makes the first integral zero. [Einstein coefficient](../../../SmoothPoincare/Master3/ConformalEulerEinstein.lean)
* Bochner gives \(\tfrac12\Delta_bq=|H|^2+\mathrm{Ric}_b(v,v)+\langle v,\nabla l\rangle\). The integral of \(\Delta_bq\) vanishes, and Green gives \(\int\langle v,\nabla l\rangle=-\int l^2\). The second integral is zero. The last group is \(2\operatorname{div}_b(qv)\) and integrates to zero as well. [Bochner and divergence](../../../SmoothPoincare/Master3/ConformalEulerBochner.lean)

For \(b,g\) of the prescribed volume and \(g=(Af)^2 b\) with smooth \(f>0\) and constant \(A>0\), the return is
\[
 12(C(g)-C(b)) =
 \int_M R_g^2\,dV_g-\int_M R_b^2\,dV_b =
 \int_M\big[(R_b-6\Delta_bf/f)^2-R_b^2\big]dV_b .
\]
Here \(C\) is the integral of the squared trace-free Ricci tensor in its own metric. The proof needs neither a path satisfying Ricci flow nor a normalization of any intermediate metric. The checked theorem concerns conformally related metrics; the full topological evaluation on arbitrary metrics is a separate theorem. [Closed comparison, both subtraction forms and trial specialization](../../../SmoothPoincare/Master3/ClosedConformalRicciCost.lean) · [NMS, eq:profile-cgb](../../../../papers/investigations-3/07_normalized_metric_spinor/manuscript/concentration.tex)

The supplier audit located three different earlier interfaces. The closed cap takes its closed formula as input. The tested flow derivative uses a regular time of a Ricci-flow solution. The pinned conformal Gauss–Bonnet disk theorem is two-dimensional and has a boundary term. The [local-divergence interface](../../../SmoothPoincare/Master3/ConformalEulerComparison.lean) also proves the comparison from any smooth background field whose divergence is the displayed weighted difference. The three coefficient integrals above discharge E01 independently of a supplied field. [Cap](../../../SmoothPoincare/Variational/BourClosedCapEuler.lean) · [Flow](../../../SmoothPoincare/Variational/TestedEulerTransgression.lean)

## Normal-chart recovery at every background

For **each** normalized \(b\), **each** center \(p\), and **every** \(r>0\), the metric factor in Lean is the actual NMS function
\[
 f_r=1+\big[1-H((\rho-d)/d)\big]\frac{r}{r^2+\rho^2},
 \qquad \rho=d_b(p,\cdot).
\]
The positive radius \(d\) is one quarter of the library's coercive exponential radius. The \(3d\) ball fits in the chart. In the framed exponential coordinates the metric radius equals the Euclidean parameter norm. On the core \(\rho\le d\) the cutoff is one, and for \(\rho\ge2d\) the factor is one. Near the center the local expression uses the smooth squared norm. The actual distance outside the chart causes no differentiability issue because the function is locally constant there. [Factor and radius](../../../SmoothPoincare/Master3/NormalChartTrialFactor.lean)

The normalized metric has \(A_r^4\int f_r^4\,dV_b=8\pi^2/3\) and volume measure \((A_rf_r)^4dV_b\). Its curvature cost at each positive scale satisfies the physical subtraction above. The exterior metric is \(A_r^2b\). For the density relative to Euclidean volume use the quotient \(J(z)\) of the framed parametric density by its central value. In one sufficiently small ball \(J\ge1/2\), \(|J-1|\le C|z|^2\) and \(\|DJ\|\le C|z|\). On every unit direction the logarithmic derivative of \(\rho^3J(\rho\omega)\) differs from \(3/\rho\) by at most \(K\rho\). The same constants work for all directions at the fixed \(b,p\). [Normalization](../../../SmoothPoincare/Master3/NormalizedConformalTrial.lean) · [Density and logarithmic derivative](../../../SmoothPoincare/Master3/NormalChartTrialDensity.lean)

At $x=\exp_p z$ the physical distance also satisfies $\Delta_b(\rho^2/2)(x)=4+\left.\partial_t\log J(tz)\right|_{t=1}$ inside the coercive radius, including $z=0$. The proof matches the inverse branch's radial energy to the actual distance on a neighborhood, so it can compare their Laplacians. Away from the center, the unit-gradient identity then gives $\Delta_b\rho(\exp_p(r\omega))=\partial_r\log(r^3J(r\omega))$. Lean checks a common $\delta,K$ such that $|\Delta_b\rho-3/r|\le Kr$ for every unit $\omega$ and $0<r<\delta$. [Physical radial Laplacian](../../../SmoothPoincare/Master3/NormalChartRadialLaplacian.lean)

For the uncut Euclidean model on $\mathbb R^4$, polar integration and dilation give $\int w_r^4\,dy=\pi^2/6$ and $\int w_r^5\,dy=\pi^2/(12r)$ for every $r>0$. The first supplies the leading fourth-moment mass. In a curved cutoff ball one must also control $J(z)-1$, the omitted tail, the lower powers in $f_r^4$ and the transition annulus. Those estimates are needed to pass from the pointwise volume normalization to $A_r^4\to16/17$. [Checked model moments](../../../SmoothPoincare/Master3/NormalChartBubbleMass.lean)

The remaining curvature estimate has a concrete target. Put $B_r=-6\Delta_b f_r/f_r$. The physical subtraction makes the excess exactly $(\int B_r^2+2\int R_b B_r)/12$ in $dV_b$. NMS estimates $B_r-48w_r^2\mathbf 1_{B_d}$ in $L^2(b)$ and the scalar cross term in $L^1(b)$. With the transported fourth moment $\pi^2/6$, the leading coefficient gives $48^2\pi^2/(6\cdot12)=32\pi^2$. The curved error estimates and this limiting excess remain E02 obligations. [NMS proof of prop:wide](../../../../papers/investigations-3/07_normalized_metric_spinor/manuscript/concentration.tex)

For an actual positive spinor value \(\xi\) and real covector \(\alpha\), M4's physical projection satisfies \(|\Pi(\alpha\otimes\xi)|_b^2=\tfrac34|\alpha|_b^2|\xi|_b^2\). It holds in every marked orthonormal frame with the original Clifford signs. Applying it to the derivative of a cutoff controls the principal cutoff term. The full spinor estimate still requires the section in the normal ball and normalized conformal transport of its twistor derivative. [Physical projection](../../../SmoothPoincare/Master3/PhysicalCutoffProjection.lean) · [NMS, eq:profile-projection and prop:wide](../../../../papers/investigations-3/07_normalized_metric_spinor/manuscript/concentration.tex)

Formal 11 needs both limits on **every** normalized background, permitting the scale to depend on that background and the two tolerances. Formal 12's lower estimate fixes **one** kernel-free background and one ball Euclidean throughout the cutoff support, and quantifies over every smooth one-sided inflation there and every unit positive spinor. Formal 13 asks, on each given oriented smooth homotopy sphere, for **some** unrestricted near-minimizing sequence retaining a smooth positive metric on the original marked smooth type. [11 register](../../11_variational_curvature_cost/research-progress/REGISTER.md) · [12 register](../research-progress/REGISTER.md) · [13 register](../../13_compact_metric_selection/research-progress/REGISTER.md)
