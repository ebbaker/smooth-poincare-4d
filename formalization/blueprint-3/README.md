# Lean blueprint for *Homotopy Four-Spheres by Cases*

This blueprint follows the third master's spin-host correspondence, its marked filling calculus, and the four supporting investigations. The dependency graph opens with two verified results from the earlier series. The third-series checks cover the two marked equivalence relations, product weight controls, the full normal rotation, the bounding cap spin and transport over marked derivatives, the chosen circle exterior, its smooth closing and belt, spin selection on its actual seam, the based fundamental-group quotient and Euler increase, comparisons of aligned tubes and chosen returns, mod-two slope arithmetic, and energy localization. The smooth surgery correspondence remains open. The paper's replays and independently checked finite certificates retain their own evidence levels. The paper atlas owns case status. [Master manuscript](../../papers/master-3/manuscript/homotopy_four_spheres_by_cases.tex) · [Formalization overview](../investigations-3/research-overview/OVERVIEW.md) · [Inherited Lean results](../investigations-3/PRIOR_RESULTS.md) · [Case ledger](../../papers/investigations-3/01_case_atlas/notes/CASE_LEDGER.md)

## Curvature cost and compact selection (set 03)

The [new chapter](src/metric_spinor_selection.tex) follows both labels in master-3 §7.2. Its upper trial works at every smooth normalized background. The sharp cost calculation restricts the background and the class of competitors. The selection corollary concerns unrestricted near-minimizers, with a smooth positive limit on the original carrier. At F3-MS-M4 the chapter verifies both physical costs on the normalized pair. The twistor defect uses the descended chiral connection, the Clifford trace on the actual associated halves, and the pair’s own metric volume. Its integrable density has the same sum of squares in every marked orthonormal frame. M1 supplies the scalar slope under quantified recovery and the conformal subtraction with equal integrated Euler densities. The geometric proposition and corollary await their named suppliers. The chapter also records the retained-exterior test and the conformal force at fixed positive penalty. [Master §7.2](../../papers/master-3/manuscript/normalized_twistor_selection.tex) · [Owners and earlier manuscript coverage](../investigations-3/research-overview/03_OVERVIEW.md) · [Parent tasks](../investigations-3/research-plan/03_PLAN.md) · [Live register](../investigations-3/research-progress/03_REGISTER.md)

| Manuscript passage | Blueprint labels | Formal owner |
| --- | --- | --- |
| §7.2 definitions and final two applications | `m3:normalized-pair-cost`, `m3:retained-exterior`, `m3:penalized-trace` | [Set 03 parent](../investigations-3/research-plan/03_PLAN.md) |
| `prop:case-slope` | `m3:variational-curvature-cost` | [11 · Variational curvature cost](../investigations-3/11_variational_curvature_cost/research-plan/PLAN.md) |
| Normal-ball upper bound and one-flat-ball sharpness | `m3:normal-chart-recovery`, `m3:chart-inflation` | [12 · Chart inflation](../investigations-3/12_conformal_chart_inflation/research-plan/PLAN.md) |
| `cor:case-compact-selection` and its positive-twistor curvature input | `m3:compact-metric-selection`, `m3:positive-twistor-weyl` | [13 · Selection](../investigations-3/13_compact_metric_selection/research-plan/PLAN.md) · [09 · Shared spin geometry](../investigations-3/09_dirac_twistor_evolution/research-plan/PLAN.md) |
| §7.1, §7.3 geometry of the exterior, join energy and the pole space | `m3:spherical-exterior`, `m3:matched-join-energy`, `m3:matched-pole-residues` | [Parent geometry tasks](../investigations-3/research-plan/03_PLAN.md) · [Set 01 invariant member](../investigations-3/research-plan/PLAN.md) |
| §8, E05 terminal groups and spin closings, E08 abstract prism presentations | `m3:terminal-presentations`, `m3:marked-terminal-closings`, `m3:prism-relator-replay` | [01 · Finite groups](../investigations-3/01_case_atlas/research-plan/PLAN.md) · [02 · Marked closings and presentations](../investigations-3/02_fibred_two_knot_spheres/research-plan/PLAN.md) |

## Real-time dynamics (set 02)

The [real-time dynamics chapter](src/real_time_dynamics.tex) specifies the marked orbit criterion, closed metric recognition, the coupled twistor rest and compact-window theorems, and the round spectral and moving-zero calculations. Its six equation owners appear in the [02 overview](../investigations-3/research-overview/02_OVERVIEW.md). The [02 plan](../investigations-3/research-plan/02_PLAN.md) and child plans map unverified nodes to manuscript passages, proposed declarations and the corresponding geometric prerequisites. [Formal progress](../investigations-3/research-progress/02_REGISTER.md) · [Scientific inputs](../../papers/investigations-3/06_real_time_dynamics/manuscript/README.md)

## Source map

| Paper statement or packet | Blueprint labels | Formal owner |
| --- | --- | --- |
| §3, `lem:spin-framing`, `thm:correspondence` | `m3:spin-host`, `m3:normal-turn`, `m3:cap-spin`, `m3:host-cap`, `m3:chosen-spin`, `m3:chosen-closing`, `m3:closing-invariants`, `m3:chosen-return`, `m3:tube-extension`, `m3:correspondence` | [Master integration](../investigations-3/research-plan/PLAN.md) |
| §2, `sec:formats`, and [E03, signed actions](../../papers/master-3/research-progress/handoffs/RETURN_E03.md) | `m3:format`, `m3:finite-actions` | [Case atlas](../investigations-3/01_case_atlas/research-plan/PLAN.md) |
| §§4–5, `thm:rotation`, `thm:three`, `thm:spin-filling`, `thm:recognition`, `thm:fillings`, `lem:dihedral` | `m3:spin-parity`, `m3:change-of-host`, `m3:orbit-recognition`, `m3:odd-dihedral` | [Fibred two-knot spheres](../investigations-3/02_fibred_two_knot_spheres/research-plan/PLAN.md) |
| §6, `thm:fixed`, `thm:classification`, `prop:prism`, `prop:twin`, and [B02, chosen section](../../papers/master-3/notes/B02_PRISM_MODEL_SECTION.md) | `m3:fixed-type`, `m3:spherical-models`, `m3:prism-section` | [Fibred two-knot spheres](../investigations-3/02_fibred_two_knot_spheres/research-plan/PLAN.md) |
| [Census C4](../../papers/investigations-3/03_census_spheres/research-overview/OVERVIEW.md), finite paths with terminal isomorphism | `m3:census-replay` | [Census spheres](../investigations-3/03_census_spheres/research-plan/PLAN.md) |
| §§2 and 8, `prop:endings`, `prop:descent` | `m3:endings`, `m3:spherical-descent` | [Descent and bounds](../investigations-3/04_descent_and_bounds/research-plan/PLAN.md) |
| §7, `prop:geometry` (iii), and [E06, trivial-knot calibration](../../papers/master-3/research-progress/handoffs/RETURN_E06.md) | `m3:surgery-energy` | [Master integration](../investigations-3/research-plan/PLAN.md) |
| [E07, invariant pole on the matched trivial-knot closing](../../papers/master-3/research-progress/handoffs/RETURN_E07.md) | `m3:invariant-pole` | [Parent B03/E04](../investigations-3/research-plan/PLAN.md), planned `SmoothPoincare.Master3.matchedInvariantPole_zeroSet` |
| Four-index and chiral normalization, returned-state induction | `m3:frame-energy`, `m3:handle-induction` | [First-series source](../FirstOrderTwistor/FrameEnergy.lean) · [Second-series source](../SmoothPoincare/MasterTwo/HandleDescent.lean) |

E03's exact tables concern 17 signed actions with 4,539 rows. The master distinguishes these finite checks, the family calculations on the specified embeddings, and the outstanding problem of identifying every marked embedding up to conjugacy. In the filling calculus the zero boundary functional admits no spin label. At a dihedral terminal of order two the fixed-circle model requires a specified action. The E04 replay at eleven and seventeen uses the inherited marked sections. The B02 construction chooses its own section and establishes terminal orders without identifying every native geodesic longitude. [Formal handoff](../../papers/master-3/research-progress/handoffs/TO_ATL_CERT_FORMAL_E02_E03_20261204.md) · [E04 replay](../../papers/master-3/research-progress/handoffs/RETURN_E04.md) · [B02 handoff](../../papers/master-3/research-progress/handoffs/TO_ATL_FTK_E76_B02_PRISM_20261204.md)

## Build and read locally

From the repository root, build the PDF, HTML and dependency graph together. The prerequisites are the pinned Lean package, TeX, Graphviz and the Python environment shared with the earlier blueprints. [Local installation](../blueprint/README.md#local-builds) · [Pinned Python requirements](../blueprint/requirements.txt) · [Patrick Massot's Lean Blueprint](https://github.com/PatrickMassot/leanblueprint)

```sh
make -C formalization/blueprint-3
```

The print copy is `formalization/blueprint-3/print/print.pdf`. The web target runs `lake build` in the shared package and uses the leanblueprint plasTeX plugin to write `web/index.html` and `web/dep_graph_document.html` within this blueprint. The local source resolver checks linked project declarations against the compiled Lean indices. To serve the pages, run the command below and open the homepage or graph. Add `PORT=8001` to choose another port. [Homepage](http://127.0.0.1:8000/) · [Dependency graph](http://127.0.0.1:8000/dep_graph_document.html)

```sh
make -C formalization/blueprint-3 serve
```

To build a single output, append `pdf` or `web` to the build command. Generated files are local build products. The tracked TeX lives in [src](src/content.tex).

## Updating a node

Keep the manuscript label and intended Lean declaration together in the owner's plan. After comparing the elaborated type against the paper and inspecting its axioms, add the actual qualified name with `\lean`. Mark the statement and proof separately with `\leanok`. A verified local link opens the source line recorded by Lean. A third-series file can import `SmoothPoincare.Master3.PriorResults` in the shared Lake package. [Setup and acceptance workflow](../FORMALIZATION_SETUP_WORKFLOW.md) · [Parent register](../investigations-3/research-progress/REGISTER.md)

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Exact serving model and effort unavailable. Setup used checkout `2eb438a31d7d`, corrected working-tree manuscript SHA-256 prefix `1ced1ad8d20a`, the dated E01–E04 and E06–E07 returns, and the B02 note at `4c484c9b872e`. A subsequent reading at `bd7ea8d343a4` locates the matched calibration in §7 and the chosen prism model section in §8. Free type describes failure of the specified centralizer construction. The status of other smooth actions is a separate question. [Master register](../../papers/master-3/research-progress/REGISTER.md) · [Primary-source crosswalk](../../papers/master-3/research-progress/handoffs/RETURN_E02.md)
