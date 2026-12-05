# 03 · Master-3 metric–spinor formalization register

**F3-MS-M0 · Setup, 4 December 2026.** The revised master has a statement-by-statement [overview](../research-overview/03_OVERVIEW.md), [proof plan](../research-plan/03_PLAN.md) and [blueprint chapter](../../blueprint-3/src/metric_spinor_selection.tex). This is the sole live register for the parent **F3-MS** tasks. Execution awaits activation. New Lean declarations accepted at setup: **0**. The manuscript's proof of a conditional recognition criterion and its open universal selection question have separate entries in the [scientific record](../../../papers/master-3/research-progress/04_PROGRESS.md).

| Parent ID | Initial status | Condition for the next return |
| --- | --- | --- |
| F3-MS-B01 | First decision on activation | Identify the general spin carrier, admissible pair, actual twistor and intrinsic Ricci densities, marked pullbacks and specialization to the existing homotopy-sphere type. Freeze E01 or route the first missing geometric construction to its owner. |
| F3-MS-E01 | Reserved after B01 and spin suppliers | Implement the shared normalized pair and functionals. Construct a unit spinor over every normalized metric. Record the exact source and type of each geometric input. |
| F3-MS-B02 | Queued after the domain decision | Freeze the cylindrical exterior, smooth matching and nontrivial holonomy loop for `prop:geometry`, and the placement of a trial strictly inside the surgery region. |
| F3-MS-E02a | Awaits B02 and geometric imports | Supply the actual metric and stated support for localization and the per-metric holonomy obstruction. |
| F3-MS-E02b | Awaits E02a, normal-chart trial, neck and twistor recognition | Apply the recovery and separation estimates on the same marked closing. |
| F3-MS-B03 | Queued after B01 | Freeze the Laplacian, normalized conformal test and first variations on the given spin manifold. |
| F3-MS-E03 | Awaits B03, E01 and both first variations | Identify the trace of the fixed-penalty stationary equation at a specified spinor zero. |
| F3-MS-B04 | Queued as a §7.3 supplier | Freeze the E06 join, its varying circle length and the actual frame for the curvature calculation. |
| F3-MS-E04 | Awaits B04 and a realized smooth metric family | Prove the scalar and chiral energy estimates on the specified trivial-knot calibration. |
| F3-MS-E04b | Awaits B04, the matched metric and set 01's pole-space suppliers | Verify the equivariant residue isomorphism, invariant dimension and the uniform round lower bound for every unit residue at a single parameter. |

## Registers and prior milestones

| Task family | Status owner |
| --- | --- |
| Abstract slope, all-background specialization, near-minimizer limits | [11 · F3-VCC](../11_variational_curvature_cost/research-progress/REGISTER.md) |
| Normal-chart recovery, separation, one-sided Euclidean-ball threshold and equality budget | [12 · F3-CHI](../12_conformal_chart_inflation/research-progress/REGISTER.md) |
| Operator convergence, unit limit spinor and oriented recognition in both directions | [13 · F3-CMS](../13_compact_metric_selection/research-progress/REGISTER.md) |
| Set 01 case/surgery work through F3-M3, including chosen-tube results | [F3 original register](REGISTER.md) |
| Set 02 real-time work through F3-RTD-M2 and the geometric spin prerequisites | [F3-RTD](02_REGISTER.md) · [09 · F3-RTS](../09_dirac_twistor_evolution/research-progress/REGISTER.md) |
| §8 marked terminal certificates, their geometric transfers and prism presentations | [01 · F3-ATL](../01_case_atlas/research-progress/REGISTER.md) · [02 · F3-FTK](../02_fibred_two_knot_spheres/research-progress/REGISTER.md) |

Previous registers keep their issued identities, evidence and open tasks. Paper set 04 supplies the new statements. Its B23 search for an unrestricted compact sequence remains with the [scientific investigation](../../../papers/investigations-3/07_normalized_metric_spinor/research-progress/REGISTER.md). A new construction on an unknown carrier would need a versioned scientific return before entering this formalization.

## Setup verification

The coverage check located all 26 labeled manuscript results in the overview, including the two in the included §7.2 source. The three child directories each contain the five workflow files. The manuscript labels, relative links and blueprint dependencies were checked against the source tree. Running `make -C formalization/blueprint-3` produced the print and web blueprints and dependency graph, including all 14 new proposed nodes, and the package build passed (13,185 jobs). The repository hygiene check passed. Proof and axiom receipts for the proposed results belong to their future execution packets.

For Edward B. Baker III with OpenAI Codex, 4 December 2026 (America/New_York). Actual serving model and reasoning effort unavailable. The [source edition](../research-overview/03_OVERVIEW.md#source-edition-and-dependencies) records the input hashes and pins. [Continue from setup](../continuation-notes/03_METRIC_SPINOR_SELECTION.md)
