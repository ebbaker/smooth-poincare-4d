# M2F-01-E03-C · Compact pole wedge test

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Input checkout `2369602547e459b0f671792466ac364995da1868`. The frozen request designates GPT-6.2 Sol/ultra for this bounded packet. Actual serving model and effort are unavailable. [Request](REQUEST_M2F_01_SOBOLEV_ADJOINT_20261130.md) · [Implementation](../../../../SmoothPoincare/MasterTwo/WeightedCompactWedgeTest.lean) · [B02 conventions](../../notes/B02_ATLAS_JETS_AND_GREEN_20261130.md)

## Checked statements

Fix the given smooth compact metric $g$, signed normalized top form $ν$, marked point and original chart $C$. Work over the reals in dimension four. For a smooth one-form test $a$, a two-form coefficient field $β$, and $q=C^{-1}(x)$, the signed bulk is $(da∧β)/ν$ at $q$. The cutoff coefficient is a continuous real-linear function of a chart covector $ξ$, with value
$$
T_x(ξ)=\frac{((ξ∘dC_q)∧a_q)∧β_q}{ν_q}.
$$

`compactPoleTestCoefficient_apply` identifies this formula on the closed chart ball using the library's normalized exterior product. The coefficient vanishes outside the closed ball by definition. `compactPoleTestCutoff_apply` proves the plus sign in $d(χ_ε a)=χ_ε da+dχ_ε∧a$ at each point of the ball. It uses the smooth radial cutoff composed with a smooth continuation of $C$. `exists_compactPoleChartContinuation` produces that continuation near the full closed ball.

`compactPoleTestCoefficients_bound` supplies nonnegative $A,L$ before quantifying over $β$, with $‖T_x‖≤A|β_q|_g$ everywhere and bulk bound $L|β_q|_g$ on the ball. The four coordinate covectors give the smooth test columns $dC^j∧a$ near the ball. Their physical norms and the norm of $da$ are bounded there by continuity and compactness. The signed wedge pairing obeys Cauchy–Schwarz because the real middle-degree Hodge star is a metric isometry. The operator bound follows by expanding $ξ$ in the orthonormal coordinate covector basis. Both bounds apply to arbitrary two-form fields.

`compactPoleBallVolume_wedge_test_of_cutoff` uses the integral of the actual $d(χ_ε a)∧β$ test with the same compact physical volume on the ball. Its proof splits the signed cutoff integral, using that the cutoff derivative vanishes off the closed annulus $ε≤|x|≤2ε$, and applies `compactPoleBallVolume_wedge_test`, the specialization of the existing compact-chart weak limit. The conclusion is integrability and zero integral of the uncut signed bulk on this ball. The argument uses the midpoint-weighted compact mass. [Scientific cutoff argument, §2](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md)

## Premises still needed for the adjoint application

- The public limit theorem takes a Hausdorff, sigma-compact smooth boundaryless manifold, the original `RiemannianHodgeContract`, a closed ball contained in $C$'s target, and a bound on the physical chart Jacobian there. The existing `compactPoleJacobian_ball` supplies such a positive-radius ball and density bound.
- The chart input is $∫|x||β_{C^{-1}(x)}|_g^2\,dμ<∞$ in Bochner integrability form. It also requires almost-everywhere strong measurability of the uncut bulk against $μ$ and of the derivative error against $μ$ restricted to each positive cutoff annulus. The chart mass needs to be identified with the existing midpoint compact mass on the original puncture.
- The eventual zero integral of the cutoff test on the chart is the input from the punctured distribution. Its application needs the scalar already eliminated and the same punctured representative in the chart, with local test support and measure transfer.
- Compact elliptic regularity across the pole and the global closed-manifold continuation to the final vanishing are separate. The calculation proves the local passage across the pole once the chart premises are supplied.

## Verification

`lake env lean SmoothPoincare/MasterTwo/WeightedCompactWedgeTest.lean` and `lake build SmoothPoincare.MasterTwo.WeightedCompactWedgeTest` passed under the pinned toolchain. All nine public declarations were checked and their axiom sets contain only `propext`, `Classical.choice` and `Quot.sound`. The root import, shared register and integrated review are assigned to the lead.
