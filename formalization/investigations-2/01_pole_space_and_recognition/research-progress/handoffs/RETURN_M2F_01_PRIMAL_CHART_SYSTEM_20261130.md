# M2F-01-B02 / E03 · Represented primal chart regularity

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Input 2fe7e3148bd4. Selected lead GPT-6.2 Astra/ultra; bounded proof helpers configured GPT-6.2 Sol/ultra and independent reviewer GPT-6.2 Astra/ultra. Actual serving settings unavailable. [Derivation and chart conventions](../../notes/B02_PRIMAL_CHART_SYSTEM_20261130.md)

| Owner | Frozen proof task | Public result |
| --- | --- | --- |
| Lead, B02/E03 | Turn scalar transposition into forced weak entry, bootstrap a coupled system with shared scalar principal part, integrate the physical tests and reconstruct the same germ | [Distributional theorem](../../../../SmoothPoincare/MasterTwo/PrimalDistributionalSystem.lean) · [Physical germ and inverse](../../../../SmoothPoincare/MasterTwo/WeightedPrimalInteriorRegularity.lean) |
| Bounded E03, chart pairing and symbol contraction | Express Green pairing and outer-ball mass in the fixed Euclidean chart. Contract the real physical symbol against a symmetric Hessian | [Chart pairing](../../../../SmoothPoincare/MasterTwo/PrimalChartPairing.lean) · [Hessian contraction](../../../../SmoothPoincare/MasterTwo/PrimalHessianCancellation.lean) |
| Bounded E03, physical transpose | Prove a product rule on the actual signed target. Evaluate its density-weighted raised coefficient and the smooth frame derivative | [Euclidean transpose coefficients](../../../../SmoothPoincare/MasterTwo/PrimalTransposeCoefficients.lean) |
| Bounded E03, test frame | Extend negative symbol columns globally with cutoff agreement on a relatively compact ball | [Actual global frame columns](../../../../SmoothPoincare/MasterTwo/PrimalSquareFrame.lean) |
| Non-author B02 review | Challenge the equation, coefficient sign, measure, weight, representative and inverse hypotheses | [Hypothesis review](../../../reviews/PRIMAL_CHART_SYSTEM_REVIEW_20261130.md) · [Runnable challenges](../../../numerics/PRIMAL_CHART_CHALLENGES_20261130.lean) |

The remaining compact Hodge implication and the distinct geometric, cohomological and weighted hypotheses enter in the types recorded by the [current handoff](../../../continuation-notes/PRIMAL_CHART_SYSTEM_20261130.md). The public umbrella imports the local and global primal theorems. [Verification](../../../numerics/PRIMAL_CHART_SYSTEM_VERIFICATION_20261130.md)
