# 03 · Master-3 metric–spinor formalization register

**F3-MS-M2 · 4 December 2026.** Sole live parent register for set 03. The smooth marked principal atlas, its two associated half-spin bundles and the normalized metric–positive-spinor pair are checked. The first missing geometric supplier for the twistor defect is the Levi–Civita spin connection with its differentiated overlap law. [Set overview](../research-overview/03_OVERVIEW.md) · [Proof plan](../research-plan/03_PLAN.md) · [09 construction](../09_dirac_twistor_evolution/notes/03_MARKED_METRIC_SPIN_ATLAS.md) · [Resume from M2](../continuation-notes/05_AFTER_MARKED_SPIN_ATLAS.md)

| Parent ID | Current status | Condition for the next return |
| --- | --- | --- |
| F3-MS-B01 | Physical domain realized at M2 | On a fixed spin carrier take every normalized metric with an actual unit smooth positive half-spinor. [Domain decision](../notes/01_MS_B01_NORMALIZED_METRIC_SPINOR.md) · [Construction](../../SmoothPoincare/Master3/PhysicalMetricSpinor.lean) |
| F3-MS-E01 | Physical pair, metric projection and Ricci cost checked at M2 | Formal 09 supplies the lifted Levi–Civita derivative next. Use it to construct the physical twistor residual and its nonnegative finite energy in the metric’s own volume. |
| F3-MS-B02 | Queued after the domain decision | Freeze the cylindrical exterior, smooth matching and nontrivial holonomy loop for `prop:geometry`, and the placement of a trial strictly inside the surgery region. |
| F3-MS-E02a | Awaits B02 and geometric imports | Supply the actual metric and stated support for localization and the per-metric holonomy obstruction. |
| F3-MS-E02b | Awaits E02a, normal-chart trial, neck and twistor recognition | Apply the recovery and separation estimates on the same marked closing. |
| F3-MS-B03 | Queued after B01 | Freeze the Laplacian, normalized conformal test and first variations on the given spin manifold. |
| F3-MS-E03 | Awaits B03, E01 and both first variations | Identify the trace of the fixed-penalty stationary equation at a specified spinor zero. |
| F3-MS-B04 | Queued as a §7.3 supplier | Freeze the E06 join, its varying circle length and the actual frame for the curvature calculation. |
| F3-MS-E04 | Awaits B04 and a realized smooth metric family | Prove the scalar and chiral energy estimates on the specified trivial-knot calibration. |
| F3-MS-E04b | Awaits B04, the matched metric and set 01's pole-space suppliers | Verify the equivariant residue isomorphism, invariant dimension and the uniform round lower bound for every unit residue at a single parameter. |

## F3-MS-M2 · Marked spin atlas and physical pair

For Edward B. Baker III with OpenAI Codex, 4 December 2026 (America/New_York). Lead gpt-6.2-astra / ultra. Sol 6.2 / ultra helpers worked on dated, disjoint E packets. Checkout `4181028aab6d` with the M1 worktree and the pinned [source edition](../research-overview/03_OVERVIEW.md#source-edition-and-dependencies). [Frozen issues](handoffs/08_MS_B02_MARKED_OVERLAP_ISSUE.md)

Formal 09 verified a smooth principal atlas for the specified lift of the actual orthonormal tangent bases on each fixed closed oriented smooth spin carrier in universe zero. The quaternion pair taking one marked section to another is uniquely determined, smooth across the whole overlap, and satisfies the signed cocycle. Inverting the right coordinate supplies the native left principal bundle. The two associated halves have the prescribed chiralities and smooth invariant metrics. [09 register](../09_dirac_twistor_evolution/research-progress/REGISTER.md) · [Charts and cocycle](../../SmoothPoincare/Master3/RealTime/MetricSpinAtlas.lean)

Parent E01 supplies `NormalizedMetricSpinorPair s`, a dependent sum over all metrics of the specified volume. Its fiber is the smooth positive associated section of unit norm in the actual Riemannian measure. Evaluation at every marked frame agrees with the descended norm. Any neighborhood supports a unit section. The metric projection is onto, so the unrestricted trace-free Ricci cost infima over physical pairs and normalized metrics agree. The differential overlap comparison for the Levi–Civita spin connection remains with 09 before E01 can construct the physical F. [Physical pair](../../SmoothPoincare/Master3/PhysicalMetricSpinor.lean) · [Next geometric dependency](../09_dirac_twistor_evolution/notes/03_MARKED_METRIC_SPIN_ATLAS.md#next-connection-construction)

The geometric upper trial still quantifies over every normalized background. The lower bound fixes a kernel-free background Euclidean on the specified ball, with one-sided conformal inflations there and all normalized spinors. Selection uses unrestricted near-minimizers on the marked smooth type. [11 comparison](../11_variational_curvature_cost/research-progress/REGISTER.md) · [12 equality premise](../12_conformal_chart_inflation/research-progress/REGISTER.md) · [13 selection scope](../13_compact_metric_selection/research-progress/REGISTER.md)

### M2 public verification

The pinned `lake build` completed successfully (13,217 jobs). The [M2 audit](handoffs/09_MS_M2_PUBLIC_CHECK.lean) ran from `formalization/` with `lake env lean investigations-3/research-progress/handoffs/09_MS_M2_PUBLIC_CHECK.lean` and the sole import `SmoothPoincare`. It checked 119 public component declarations, including the two existing frame-change lemmas made public, plus five inherited comparisons. All **124** axiom reports listed exactly `[propext, Classical.choice, Quot.sound]`. Additional typed examples check the native principal instance, smooth spin Lie group, negative associated target, positive mass one in the actual metric volume, and projection surjectivity on the given homotopy sphere. The [M1 public replay](handoffs/07_MS_M1_PUBLIC_CHECK.lean) also passed all 53 previous axiom checks.

| M2 group | Declarations |
| --- | ---: |
| Smooth ordinary frames, metric orbit and rotation coefficients | 5 |
| Based rotation, actual sheet exchange and continuous signed division | 18 |
| Marked local sections and charts, quaternion reconstruction, group model and smooth cocycle | 26 |
| Native left torsor, principal atlas and actual total-space identification | 21 |
| Chiral representations, complex Hermitian models and native associated bundles | 33 |
| Positive fiber metric, physical normalized pairs and the curvature-infimum comparison | 16 |

Both print and web editions of blueprint-3 and its dependency graph rebuilt with `make -C formalization/blueprint-3`. Six new nodes carry separately checked statements and proofs; the full physical defect node awaits the connection. The repository hygiene and relative-link checks passed. [Blueprint source](../../blueprint-3/src/metric_spinor_selection.tex) · [Frozen E issues](handoffs/08_MS_B02_MARKED_OVERLAP_ISSUE.md)

## F3-MS-M1 · Metric and spinor domain

OpenAI Codex for Edward B. Baker III, 4 December 2026 (America/New_York). Lead gpt-6.2-astra / ultra. Bounded Sol 6.2 / ultra proofs covered metric cost and existence, scalar E01 followed by E02, conformal subtraction, and the quaternionic fiber check. The lead owned the supplied-bundle chart normalization, metric projection and recovery comparisons, conceptual decisions and public integration. Implementation baseline `288c32d8244f`. The [edition and pins](../research-overview/03_OVERVIEW.md#source-edition-and-dependencies) were checked on disk.

The metric part is unconditional on every connected closed oriented smooth four-manifold. Positive constant rescaling realizes the prescribed volume. The intrinsic curvature cost is integrable, nonnegative and equals the orthonormal-frame integral. For a supplied smooth bundle modeled on the underlying real space of complex dimension two, with continuous fiber norm, a bump in any chosen neighborhood has a unit normalization. Consequently the metric projection is onto once this family has been realized. [Metric issue and rescaling follow-up](handoffs/06_MS_B01_METRIC_COST_ISSUE.md) · [Metric component](../../SmoothPoincare/Master3/NormalizedMetricSpinor.lean) · [Chart-supported sections](../../SmoothPoincare/Master3/MetricUnitSection.lean)

09 checks the two half-spin actions against the actual graded Clifford action in a frame. The next geometry is the smooth equivariant principal atlas on `metricSpinFrames s g` for general `s,g`, followed by the associated bundles and their spin connection. Branch 11 checks the abstract slope under explicit every-background recovery. Branch 12 checks the curvature subtraction assuming equality of the integrated Euler densities. Branch 13 specifies operator convergence and extraction on the original spin bundle. Each branch owns its remaining hypotheses. [09 return](../09_dirac_twistor_evolution/research-progress/REGISTER.md) · [11 return](../11_variational_curvature_cost/research-progress/REGISTER.md) · [12 return](../12_conformal_chart_inflation/research-progress/REGISTER.md) · [13 return](../13_compact_metric_selection/research-progress/REGISTER.md)

The scientific controls separate the conclusions. The arbitrary-background trial applies on both homology-sphere controls. On a kernel-free background flat on the specified ball, the sharp lower bound concerns one-sided inflations on that ball and all unit spinors. Unrestricted almost minimization gives the vanishing residual once geometric recovery is supplied. Selecting a sequence which retains a smooth positive metric on the original homotopy sphere remains open. [Master proposition and corollary](../../../papers/master-3/manuscript/normalized_twistor_selection.tex)

### Verification

The pinned `lake build` in `formalization/` passed with 13,192 jobs. The [public audit](handoffs/07_MS_M1_PUBLIC_CHECK.lean) ran with `lake env lean investigations-3/research-progress/handoffs/07_MS_M1_PUBLIC_CHECK.lean` and its sole `import SmoothPoincare`. It ran individual type and axiom checks on all **49 new declarations** (9 metric, 3 supplied-bundle section, 13 quaternion fiber, 22 variational and 2 conformal) and four inherited spin comparisons. All 53 reported exactly `[propext, Classical.choice, Quot.sound]`. The audit also checks preservation of the original sphere carrier and orientation by definitional equality, actual total mass, metric nonemptiness, and the sequence conclusion at the manuscript's recovery budget. No placeholder or project axiom appeared. `make -C formalization/blueprint-3` rebuilt the print and web blueprints and dependency graph. The eight new component nodes carry their own verification marks. Full geometric recovery, the sharp class theorem and compact selection have open nodes. [Blueprint source](../../blueprint-3/src/metric_spinor_selection.tex)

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
