# M2F-01-E03-I · Physical scalar tests and interior regularity

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Input `c74de3a1b7e40846bdc36cdfca3a49886a755389`. Configured bounded helper GPT-6.2 Sol/ultra. Actual serving settings unavailable. [Frozen request](REQUEST_M2F_01_INTERIOR_20261130.md) · [B02 derivation](../../notes/B02_COMPLEX_SOBOLEV_ADJOINT_20261130.md)

The packet uses the real scalar of the actual midpoint adjoint on the open puncture `X = poleOpen p`, with its original smooth manifold structure, end factor, physical metric `h` and measure `μ = poleGaugeVolume I e g`. The compactly supported smooth potential used to obtain the scalar equation is the exterior derivative of the chart test extended by zero to `X`. Its chiral slot vanishes by \(d^2=0\). The source and coefficient normalizations stay those of the existing physical weak-null predicate at \(-3/2\).

For a chart centered at \(q\in X\) let \(c=\operatorname{extChartAt}(I,q)\), and use the fixed linear map `toEuclidean` from the model to the four-dimensional coordinate space. For \(f\) in the scalar slot, \(u=f\circ c^{-1}\circ\kappa^{-1}\) is in \(L^2\) on every relatively compact measurable chart patch. On the chart target \(V\), every smooth \(\psi\) compactly supported inside \(V\) satisfies
\[
 \int_V u\sum_i\partial_i\Bigl(\sum_j J h^{ij}\partial_j\psi\Bigr)\,dy=0.
\]
The integrand is integrable. The proof uses the actual chart density \(J\), the zero extension of the test, the compact support of the differentiated test, and the pinned Voss–Weyl formula for the physical metric. It transfers the integral for measurable \(f\) from physical volume to ordinary Euclidean volume. No gradient of \(f\) enters the test localization. [Lean module](../../../../SmoothPoincare/MasterTwo/WeightedLocalScalarRegularity.lean)

## Entry to the pinned bootstrap

`MarkedScalarChartWeakEntry (g := g) e` quantifies over the original chart centers, real coordinate functions, and balls with closure inside the chart target. It consumes finite unweighted chart \(L^2\) on the ball and the homogeneous distributional tests above on the chart. For every specified elliptic coefficient on that ball equal to a positive constant multiple of \(J h^{-1}\), it returns `DeGiorgi.IsSolution` for the same scalar. This is the first-derivative \(W^{1,2}\) weak equation against homogeneous boundary tests. The classical local elliptic theorem supplies this implication mathematically. The pinned library provides the higher-order bootstrap from this weak-solution interface. Its distributional supersolution bridge takes continuity and \(W^{1,2}\) as additional inputs. The packet therefore retains just the distributional-to-first-derivative step as an explicit Lean premise. [Melrose, Lecture 22, equation (1)](https://math.mit.edu/~rbm/18-155-F17/L22.pdf)

`midpoint_adjoint_scalar_regular_of_chart_weak_entry d e` proves

```lean
(entry : MarkedScalarChartWeakEntry (g := g) e)
(f : poleOpen p → ℝ) (β : poleOpen p → PoleTwoForm)
(hnull : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) f β) :
  ∃ F : C^∞⟮I, poleOpen p; ℝ⟯, f =ᵐ[poleGaugeVolume I e g] F
```

The proof supplies the local elliptic coefficient, its exact positive normalization, and a smooth globally defined extension agreeing on the needed compact chart set. It applies `DeGiorgi.IsSolution.memWkp` and the pinned iterated Sobolev embedding on a smaller ball. Almost-everywhere chart equality pulls back to equality for the original physical volume. The overlap argument uses positivity of physical volume on every nonempty open set. The countable subcover gives a single physical almost-everywhere equality on the puncture. The separate public declarations are `midpoint_weak_adjoint_scalar_chart_test` and `exists_smooth_midpoint_scalar_of_local`.

## Verification

`lake build +SmoothPoincare.MasterTwo.WeightedLocalScalarRegularity` passed through the pinned package. The standalone import and `#check` pass confirmed the four public signatures. `#print axioms` reports only `propext`, `Classical.choice` and `Quot.sound` for each. The weak-entry hypothesis is an explicit premise. Its discharge, the other midpoint suppliers and the weighted inverse lie beyond this scalar packet.
