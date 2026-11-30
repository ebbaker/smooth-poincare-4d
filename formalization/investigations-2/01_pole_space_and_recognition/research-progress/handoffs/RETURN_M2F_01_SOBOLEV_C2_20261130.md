# M2F-01-E03-C2 · Punctured adjoint test on a compact pole ball

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Input checkout `2369602547e459b0f671792466ac364995da1868` with the E03-C chart wedge result and the frozen follow-up request. The request designates GPT-6.2 Sol/ultra for the bounded packet. Runtime serving model and effort are unavailable. [Request](REQUEST_M2F_01_SOBOLEV_ADJOINT_20261130.md) · [E03-C return](RETURN_M2F_01_SOBOLEV_C_20261130.md) · [Lean module](../../../../SmoothPoincare/MasterTwo/WeightedCompactWedgeTransfer.lean)

## Result

For the original marked point, compact Riemannian metric, signed Hodge contract and marked radius $r$, start with a scalar-free midpoint `IsPoleGaugeWeakAdjointNull` representative $β$ on the puncture. Extend its coefficient field by zero at the single pole. `compactPoleBallVolume_weak_adjoint_wedge` proves integrability and zero integral of the signed coefficient of $da∧β$ against the original compact metric measure on the chart ball. The test $a$ is an actual smooth one-form on $M$ with compact support contained in the inverse image of the open chart ball. The same $β$ is used on both manifolds. [B02 midpoint argument](../../notes/B02_ATLAS_JETS_AND_GREEN_20261130.md)

- **Physical volume.** `compactPoleBallVolume_map` pushes the specified chart density to the restriction of the compact metric volume. The chart density retains its Haar normalization. The proof compares the chart library's Borel presentation and the Euclidean chart measure through the same orthonormal-basis Haar measure. The coordinate origin is null. Restricting to the image of the punctured open subtype therefore gives the same pushforward on the ball, with the restricted metric volume from the original puncture.
- **Weighted mass.** `compactPoleBallVolume_midpoint_mass` transfers the existing $r^{-1}|β|_g^2$ integrability to $|x||β(C^{-1}(x))|_g^2$, using the actual radius law on that ball. `MarkedEndRadius.exists_compactPoleTestBall` supplies one positive radius with the chart containment, density bound, and radius law together.
- **Measurable test coefficients.** `compactPoleBallVolume_wedge_aestronglyMeasurable` applies the smooth Hodge star to a smooth two-form test and uses the measurable pairings carried by the weak representative. Positive conformal density transfers the almost-everywhere statement to the compact metric. Applying this to the uncut and cut tests and subtracting the cutoff times the uncut coefficient gives almost-everywhere strong measurability of the actual derivative error on each annulus.
- **Cutoff test.** The radial cutoff of the smooth chart continuation vanishes near the original pole. Multiplying $a$ by it and restricting to the open puncture yields a smooth compactly supported test. Exterior differentiation commutes with that restriction, and the differentiated test vanishes outside the ball because $a$ has compact support inside it. The punctured weak wedge equation therefore transfers to the cutoff integral on the ball for every positive cutoff radius. The E03-C limit applies with all three inputs supplied.

## Remaining scope

The public limit theorem uses a Hausdorff, sigma-compact smooth boundaryless manifold and sigma-compact puncture. It takes the scalar-free midpoint weak hypothesis, a ball with the radius law and Jacobian bound, and the stated localized smooth test. This proves the distributional chart test across a single pole on that ball. Scalar elimination on the puncture, elliptic regularity across the pole, and the compact exactness hypothesis for final vanishing remain independent.

## Verification

`lake build SmoothPoincare.MasterTwo.WeightedCompactWedgeTransfer` passed without warnings under the pinned toolchain. All seven public declarations elaborated and use only `propext`, `Classical.choice` and `Quot.sound`.
