# F3-CHI · Conformal chart inflation

**F3-MS-M1 · 4 December 2026 (America/New_York).** Sole live F3-CHI register, for Edward B. Baker III. OpenAI Codex gpt-6.2-astra / ultra lead, gpt-6.2-sol / ultra bounded calculus proof. Implementation baseline `288c32d8244f`. [Source edition](../research-overview/OVERVIEW.md) · [Proof plan](../research-plan/PLAN.md) · [B01 decision and E01 issue](../notes/01_CHART_INPUTS.md) · [Parent register](../../research-progress/03_REGISTER.md)

| Task | Current state | Dependency or release condition |
| --- | --- | --- |
| F3-CHI-B01 | Decision returned at M1 | The physical metric cost, conformal sign, integrated Euler supplier, arbitrary-background spin transport and normal-ball estimates are specified in the decision. |
| F3-CHI-E01 | Conditional geometric identity checked at M1 | For normalized \(g=(Af)^2b\), \(f,A>0\), equality of their actual Euler integrals gives \(12(C(g)-C(b))=\int[(R_b-6\Delta_b f/f)^2-R_b^2]\,dV_b\). Both the log and positive-factor statements discharge the scalar, Weyl and integrability steps. The closed Euler-integral equality remains with this branch. |
| F3-CHI-E02 | Reserved | M4 supplies the physical pair and defect. E02 needs E01, normalized geometric spin transport, and the normal-frame and cutoff estimates on every background. |
| F3-CHI-E03 | Reserved | E02 identifies the family. Supply area, volume and Cheeger comparison on the original carrier. |
| F3-CHI-B02 | Queued | B01 fixes the flat-chart specialization. The decision can proceed while the general trial is being implemented. |
| F3-CHI-E04 | Reserved | B02 freezes the radial regularity and boundary hypotheses. |
| F3-CHI-E05 | Reserved | B02, E01 specialized to a flat ball, E04, and the Dirichlet rearrangement and radial Poisson suppliers. |
| F3-CHI-E06 | Reserved | E05, conformal spin transport and the elliptic kernel-free estimate at \(b\). |
| F3-CHI-E07 | Reserved | E01–E03 and an isometric Euclidean chart containing the cutoff. Independent of the Talenti route. |
| F3-CHI-E08 | Reserved | E02, E06 and the normalized chart class. E07 records the stronger equality-budget example. |

The [conformal-cost module](../../../SmoothPoincare/Master3/ConformalRicciCost.lean) uses both chiral Weyl operator blocks and the Riemannian measure at each metric. Both declarations reported exactly `[propext, Classical.choice, Quot.sound]`. The source’s scalar formula has no residual constant normalizer. [Public replay and axiom checks](../../research-progress/handoffs/07_MS_M1_PUBLIC_CHECK.lean) · [NMS paper evidence](../../../../papers/investigations-3/07_normalized_metric_spinor/reviews/01_SET04_ATTAINMENT.md)

Return general recovery to 11 when E02 provides both limits at every background. The sharp threshold with a fixed margin and the equality-budget escape remain restricted to the specified kernel-free Euclidean-ball class.

**M2 dependency comparison, 4 December 2026.** The atlas supplies the positive section fiber for each background. The checked tested Euler variation assumes a Ricci-flow solution and a regular time. For the two normalized metrics in E01, branch 12 still needs equality of the two closed Euler integrals along a general conformal change. The fixed kernel-free Euclidean-ball lower bound keeps its one-sided class and quantifier over all unit spinors. [Ricci-flow premise](../../../SmoothPoincare/Variational/TestedEulerTransgression.lean) · [Conformal identity](../../../SmoothPoincare/Master3/ConformalRicciCost.lean)
