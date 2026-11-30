# B01 · Geometric degree-two pairing suppliers

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead retained; actual lead serving model/effort unavailable. Baseline `e6c4d628cb148247432b0b9ee0932d7398b1365f`. Existing edits and pinned environment preserved.

This lead B decision fixes the conventions before bounded E work. It extends the [metric contract](B01_METRIC_BUNDLE_CONTRACT_20261129.md); no existing definition or pole is replaced.

## Fixed equations

Use the original real positive-definite smooth tangent metric g. Its covector metric is B(a,b)=g(sharp a,sharp b)=a(sharp b). On exterior covectors use the determinant metric: B₂(a₀∧a₁,b₀∧b₁)=B(a₀,b₀)B(a₁,b₁)−B(a₀,b₁)B(a₁,b₀). There is no factorial in this equation or the canonical determinant bridge. In an orthonormal coframe the six increasing pairs have norm one.

Use the specified smooth unit top form ν. Its algebraic representative is bridge⁻¹(ν), and the top functional is the unique linear equivalence taking that representative to 1. Do not replace ν by an absolute value or choose a sign later. Its unit condition is measured in the top exterior metric induced by this same g. At the original p the metric and top representative must match the original PoleFibreScale. These primitive compatibility premises are necessary for arbitrary supplied data; they cannot be discharged by replacing g, p or originalScale.

The pinned continuous wedge is `ContinuousAlternatingMap.wedgeProduct`. `Tensor/Alternating/Wedge.lean` defines it by shuffle uncurrying, proves that 2!2! times the degree-(2,2) wedge is the full alternatization, and proves `elementaryCovector_wedge`: elementary determinant forms wedge to their concatenated elementary determinant form. Thus the intended comparison is exactly bridge(η∧ζ)=bridge(η)∧bridge(ζ), with no additional coefficient. The bounded W packet must prove the exact identification it uses; a bare name similarity is insufficient. Positive orientation uses ν itself. Reversing ν negates W and star; it does not affect G.

In the actual alternating-bundle chart at x₀, pull both arguments through that chart's inverse fibre map A. G=B₂(A·,A·); W=volume(A·∧A·). W can be computed as the scalar quotient of a top-form numerator by ν's coefficient in any fixed nonzero local top frame. Its denominator is nonzero because ν is unit. G is obtained from the inverse chart Gram matrix by degree-two determinants. Smoothness is at each chart center, not a claim on an infinite-dimensional space of metrics.

## Ownership and acceptance

Lead owns `GeometricHodgeContract.lean`, imports, public audit, blueprint and registers. A fixed Sol/ultra helper owns only `GeometricMetricPairing.lean` and its return; another owns only `GeometricWedgePairing.lean` and its return. They may use scratch files under /tmp and targeted builds. No helper changes pins or prior modules. The final supplier must derive both SmoothHodgePairings fields from g and ν plus pointwise matching, not accept smoothness or a contract as an input. Lead constructs a scale and contract from metric positivity, the specified unit top form and original-pole compatibility. Non-author review must challenge wedge normalization, both pullback slots, volume sign and original data retention.

A1, A2, Z, conformal comparison, weighted growth/exhaustion and separate original-orientation identification remain outside this finite packet. Route 05 orientation can proceed independently under its own exact atlas contract; no shell/genus result follows automatically.
