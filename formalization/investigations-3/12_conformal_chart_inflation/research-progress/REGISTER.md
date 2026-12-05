# F3-CHI · Conformal chart inflation

**F3-MS-M5 · 5 December 2026 (America/New_York).** Sole live F3-CHI register for Edward B. Baker III. OpenAI Codex lead gpt-6.2-astra / ultra and bounded gpt-6.2-sol / ultra executors. Checkout `7ec81814aea7`. [Source edition](../research-overview/OVERVIEW.md) · [Chart decision](../notes/01_CHART_INPUTS.md) · [Frozen packets](../../research-progress/handoffs/14_CHI_EULER_AND_CHART_ISSUE.md) · [Geometric return](../notes/02_CLOSED_EULER_AND_NORMAL_TRIAL.md) · [Public checks](../../research-progress/handoffs/15_MS_M5_PUBLIC_CHECK.lean) · [Parent register](../../research-progress/03_REGISTER.md)

| Task | Current state | Dependency or release condition |
| --- | --- | --- |
| F3-CHI-B01 | Decision returned at M1 | The physical metric cost, conformal sign, integrated Euler supplier, arbitrary-background spin transport and normal-ball estimates are specified in the decision. |
| F3-CHI-E01 | Closed conformal comparison and physical subtraction verified at M5 | For every smooth log factor, the two physical Euler integrals agree on the closed carrier. For normalized $g=(Af)^2b$, $12(C(g)-C(b))$ is both the difference of actual scalar-square integrals and the background scalar-polynomial integral. [Closed theorem](../../../SmoothPoincare/Master3/ClosedConformalRicciCost.lean) |
| F3-CHI-E02 | Metric trial, normal density, radial Laplacian, flat model masses and cutoff projection checked at M5 | At each normalized background and center the exact smooth $f_r$ gives a metric of volume $8\pi^2/3$ satisfying E01. Supply the curved integral limits, the radial spinor and the normalized conformal twistor-derivative comparison before returning the two recovery limits to 11. [Derivation](../notes/02_CLOSED_EULER_AND_NORMAL_TRIAL.md) |
| F3-CHI-E03 | Reserved | E02 identifies the family. Supply area, volume and Cheeger comparison on the original carrier. |
| F3-CHI-B02 | Queued | B01 fixes the flat-chart specialization. The decision can proceed while the general trial is being implemented. |
| F3-CHI-E04 | Reserved | B02 freezes the radial regularity and boundary hypotheses. |
| F3-CHI-E05 | Reserved | B02, E01 specialized to a flat ball, E04, and the Dirichlet rearrangement and radial Poisson suppliers. |
| F3-CHI-E06 | Reserved | E05, conformal spin transport and the elliptic kernel-free estimate at \(b\). |
| F3-CHI-E07 | Reserved | E01–E03 and an isometric Euclidean chart containing the cutoff. Independent of the Talenti route. |
| F3-CHI-E08 | Reserved | E02, E06 and the normalized chart class. E07 records the stronger equality-budget example. |

**M5 verification.** The sole-import M5 audit covers every new public declaration in the twelve modules. It verifies the closed conformal cost formulas, the measured trial at finite scale, the physical radial coefficient, the Euclidean model moments, and the cutoff identity. The complete package, M4 replay, rebuilt blueprint and axiom inventory are recorded in the [parent verification](../../research-progress/03_REGISTER.md#m5-public-verification).

**M1 conditional return, 4 December 2026.** The [conformal-cost module](../../../SmoothPoincare/Master3/ConformalRicciCost.lean) uses both chiral Weyl operator blocks and the Riemannian measure at each metric. Both declarations reported exactly `[propext, Classical.choice, Quot.sound]`. The source’s scalar formula has no residual constant normalizer. [Public replay and axiom checks](../../research-progress/handoffs/07_MS_M1_PUBLIC_CHECK.lean) · [NMS paper evidence](../../../../papers/investigations-3/07_normalized_metric_spinor/reviews/01_SET04_ATTAINMENT.md)

Return general recovery to 11 when E02 provides both limits at every background. The sharp threshold with a fixed margin and the equality-budget escape remain restricted to the specified kernel-free Euclidean-ball class.

**M2 dependency comparison, 4 December 2026.** The atlas supplies the positive section fiber for each background. The checked tested Euler variation assumes a Ricci-flow solution and a regular time. For the two normalized metrics in E01, branch 12 still needs equality of the two closed Euler integrals along a general conformal change. The fixed kernel-free Euclidean-ball lower bound keeps its one-sided class and quantifier over all unit spinors. [Ricci-flow premise](../../../SmoothPoincare/Variational/TestedEulerTransgression.lean) · [Conformal identity](../../../SmoothPoincare/Master3/ConformalRicciCost.lean)
