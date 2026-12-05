# 03 · Master-3 metric–spinor formalization register

**F3-MS-M5 · 5 December 2026.** Formal 12 closed the integrated Euler comparison on every smooth conformal change of the given closed carrier and verified the physical subtraction at every scale of the actual normal-chart metric. The parent retains its M4 normalized metric–spinor costs. [Formal 12 register](../12_conformal_chart_inflation/research-progress/REGISTER.md) · [M5 audit](handoffs/15_MS_M5_PUBLIC_CHECK.lean) · [Resume from M5](../continuation-notes/08_AFTER_CLOSED_CONFORMAL_EULER.md)

| Parent ID | Current status | Condition for the next return |
| --- | --- | --- |
| F3-MS-B01 | Physical domain realized at M2 | On a fixed spin carrier take every normalized metric with an actual unit smooth positive half-spinor. [Domain decision](../notes/01_MS_B01_NORMALIZED_METRIC_SPINOR.md) · [Construction](../../SmoothPoincare/Master3/PhysicalMetricSpinor.lean) |
| F3-MS-E01 | Both physical costs checked at M4 | The descended Clifford trace and twistor projection give a finite nonnegative defect on every normalized pair. Branch 12 owes the geometric recovery trials for branch 11. |
| F3-MS-B02 | Queued after the domain decision | Freeze the cylindrical exterior, smooth matching and nontrivial holonomy loop for `prop:geometry`, and the placement of a trial strictly inside the surgery region. |
| F3-MS-E02a | Awaits B02 and geometric imports | Supply the actual metric and stated support for localization and the per-metric holonomy obstruction. |
| F3-MS-E02b | Awaits E02a, normal-chart trial, neck and twistor recognition | Apply the recovery and separation estimates on the same marked closing. |
| F3-MS-B03 | Queued after B01 | Freeze the Laplacian, normalized conformal test and first variations on the given spin manifold. |
| F3-MS-E03 | Awaits B03, E01 and both first variations | Identify the trace of the fixed-penalty stationary equation at a specified spinor zero. |
| F3-MS-B04 | Queued as a §7.3 supplier | Freeze the E06 join, its varying circle length and the actual frame for the curvature calculation. |
| F3-MS-E04 | Awaits B04 and a realized smooth metric family | Prove the scalar and chiral energy estimates on the specified trivial-knot calibration. |
| F3-MS-E04b | Awaits B04, the matched metric and set 01's pole-space suppliers | Verify the equivariant residue isomorphism, invariant dimension and the uniform round lower bound for every unit residue at a single parameter. |

## F3-MS-M5 · Closed Euler comparison and normal-chart inputs

5 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex. Lead gpt-6.2-astra / ultra, bounded gpt-6.2-sol / ultra executors after the [issue freeze](handoffs/14_CHI_EULER_AND_CHART_ISSUE.md), checkout `7ec81814aea7` with the [set 03 pins](../research-overview/03_OVERVIEW.md#source-edition-and-dependencies).

Formal 12 proves conformal invariance of the integrated intrinsic Euler density by expanding the changed curvature and applying contracted Bianchi, Bochner and closed integration by parts. The physical scalar-square subtraction and the positive-factor formula have no residual Euler premise. The latter applies to the actual normalized chart metric at every positive scale. [Proof and source comparison](../12_conformal_chart_inflation/notes/02_CLOSED_EULER_AND_NORMAL_TRIAL.md) · [Physical cost](../../SmoothPoincare/Master3/ClosedConformalRicciCost.lean)

The metric trial uses the actual background distance and smooth cutoff on any normalized background. The return includes uniform near-center density bounds and the physical estimate $|\Delta_b\rho-3/\rho|\le K\rho$, the flat fourth and fifth model masses, and the projected cutoff square in the actual positive half-spin fiber. [Owning progress](../12_conformal_chart_inflation/research-progress/REGISTER.md) · [Public type and axiom checks](handoffs/15_MS_M5_PUBLIC_CHECK.lean)

Formal 11 still needs both trial limits at **every** normalized background. The sharp lower bound stays on **one fixed** kernel-free background, with one-sided inflations on its specified Euclidean ball and all unit spinors. Formal 13 asks for **some** unrestricted near-minimizing sequence with a smooth positive limiting metric after pullback on the same marked carrier. [11](../11_variational_curvature_cost/research-progress/REGISTER.md) · [12](../12_conformal_chart_inflation/research-progress/REGISTER.md) · [13](../13_compact_metric_selection/research-progress/REGISTER.md)

### M5 public verification

The pinned full package built successfully with **13,260 jobs**. From the sole import `SmoothPoincare`, the M5 audit checked all **61 public declarations in 12 new modules** and six typed examples. Each declaration lists exactly `propext`, `Classical.choice` and `Quot.sound`. The examples test the Euler integrals without volume or flow hypotheses, the positive-factor subtraction without an Euler premise, the prescribed volume and central value of the chart trial, the actual unit-spinor cutoff square, and both physical-scale model moments. The M4 audit passed all 72 prior axiom reports before construction and after public integration. Both final Lean audits exited successfully without warnings.

The print and web editions of blueprint-3 and the dependency graph rebuilt. The five new nodes have separate checked statement and proof marks; the full normal-chart recovery node remains open. The repository hygiene check passed across 26 branches with zero errors. Public chat 0009 is registered once in the parent set's chat registry. [M5 audit](handoffs/15_MS_M5_PUBLIC_CHECK.lean) · [Blueprint chapter](../../blueprint-3/src/metric_spinor_selection.tex)

## F3-MS-M4 · Physical Dirac trace and twistor defect

5 December 2026 (America/New_York), for Edward B. Baker III. OpenAI Codex lead gpt-6.2-astra / ultra. Bounded gpt-6.2-sol / ultra E packets followed the [issue freeze](handoffs/12_MS_E01_CLIFFORD_TRACE_ISSUE.md). Starting checkout `2e38be1099cb`, working-tree M3 and the [set 03 pins](../research-overview/03_OVERVIEW.md#source-edition-and-dependencies).

On either actual associated half the Clifford symbol in every marked chart is complex-linear for the right complex structure. The successive symbols square to minus the metric length squared. In the specified oriented basis the volume element has signs − on the positive half and + on the negative half. The positive Dirac contraction of the given spinor is a smooth negative section. Adding one quarter of its negative Clifford action to the M3 derivative cancels the trace in four dimensions and yields a smooth positive spinor-valued one-form. [Signs and descent](../notes/02_MS_E01_PHYSICAL_TWISTOR_DEFECT.md) · [Projection](../../SmoothPoincare/Master3/PhysicalTwistorProjection.lean)

The squared Hilbert–Schmidt norm of this one-form is continuous and integrable in the pair’s own Riemannian measure. Half its integral is finite and nonnegative. The four-column integral identity holds for every pointwise choice of marked orthonormal frame. The [public audit](handoffs/13_MS_M4_PUBLIC_CHECK.lean) also specializes formal 11’s slope to these actual costs with the every-background recovery hypothesis explicit. [Integral](../../SmoothPoincare/Master3/PhysicalTwistorDefect.lean) · [Blueprint](../../blueprint-3/src/metric_spinor_selection.tex)

Formal 12 owns recovery at every normalized metric and the separate sharp lower bound on one fixed kernel-free background Euclidean on the chosen ball, over one-sided inflations there and all unit spinors. Formal 13 owns the cross-metric estimates and selection of some unrestricted near-minimizing sequence retaining a smooth positive metric on the original marked smooth type. [11 register](../11_variational_curvature_cost/research-progress/REGISTER.md) · [12 register](../12_conformal_chart_inflation/research-progress/REGISTER.md) · [13 register](../13_compact_metric_selection/research-progress/REGISTER.md)

### M4 public verification

The pinned full package build completed **13,240 jobs**. The [sole-import M4 audit](handoffs/13_MS_M4_PUBLIC_CHECK.lean) checked 68 new named declarations and four inherited physical inputs, with eight typed examples. Of the 72 individual axiom reports, the opposite-chirality selector uses none. The remaining 71 list exactly `propext`, `Classical.choice` and `Quot.sound`. Examples check both literal quaternion symbols, both physical output fibers on a specified homotopy sphere, vanishing projected trace, integrability and unit mass in the same measure, the arbitrary-frame integral and the conditional physical specialization of the slope. The [M3 audit](handoffs/11_MS_M3_PUBLIC_CHECK.lean) passed all 68 prior axiom reports both before the construction and against the final public import. Both final audits exited without warnings.

The public verification ran from checkout `fcf83d50164b` with the M3–M4 formalization changes in the working tree. The intervening commit introduced the separate scientific counterexample investigation. The Lean and manuscript pins for this packet are those of its issue. Both print and web [blueprints](../../blueprint-3/README.md) and the dependency graph rebuilt. The Clifford/Dirac node, projection node and full normalized-pair cost node each have checked statements and proofs. Repository hygiene passed across 26 branches and 69,476 relative links with zero errors.

## F3-MS-M3 · Descended Levi–Civita spin derivative

4–5 December 2026 (America/New_York), for Edward B. Baker III. OpenAI Codex lead gpt-6.2-astra / ultra, with bounded disjoint gpt-6.2-sol / ultra E packets following the [freeze](handoffs/10_MS_B02_CONNECTION_ISSUE.md). Checkout `efd244b627af` and the [set 03 source edition](../research-overview/03_OVERVIEW.md#source-edition-and-dependencies).

On each marked frame of any smooth positive metric on the fixed spin carrier, the ordinary Levi–Civita one-form of its projected columns lifts to a unique imaginary quaternion pair. The inhomogeneous law holds for every signed M2 transition in both the right-frame and native left conventions. Lean constructs a smooth covariant derivative on each associated half and identifies its value in every marked chart at every differentiable germ. The positive specialization differentiates the actual normalized spinor in its own metric. [Derivation and native signs](../09_dirac_twistor_evolution/notes/04_DESCENDED_SPIN_CONNECTION.md) · [Physical specialization](../../SmoothPoincare/Master3/RealTime/MetricHalfSpinConnection.lean)

The geometry needed for recovery still quantifies over every normalized background. The sharp lower bound fixes a kernel-free background Euclidean on its chosen ball, the one-sided inflation class there and all unit spinors. Compact selection asks for some unrestricted near-minimizing sequence retaining a smooth positive metric on the same marked smooth type. [11](../11_variational_curvature_cost/research-progress/REGISTER.md) · [12](../12_conformal_chart_inflation/research-progress/REGISTER.md) · [13](../13_compact_metric_selection/research-progress/REGISTER.md)

### M3 public verification

The pinned package build completed with 13,229 jobs. The [M3 audit](handoffs/11_MS_M3_PUBLIC_CHECK.lean) ran with the sole import `SmoothPoincare`, checked 64 new declarations and replayed four M2 inputs. Of the 68 axiom reports, the chirality datatype uses none and the other 67 list exactly `propext`, `Classical.choice` and `Quot.sound`. Six literal examples check the positive derivative type, smoothness of the negative connection, its second-factor evaluation, the original homotopy-sphere carrier, first-factor evaluation for the normalized pair and unit mass in that metric's volume. The separate [M2 replay](handoffs/09_MS_M2_PUBLIC_CHECK.lean) passed all 124 earlier axiom reports against the rebuilt package.

| New public declarations | Count |
| --- | ---: |
| Actual tangent columns, Levi–Civita matrix, smooth one-form and ordinary overlap | 15 |
| Quaternion inverse, derivative, matrix comparison and native negative-potential law | 24 |
| Associated spinor coordinates, product rules and covariant-derivative constructor | 10 |
| General smoothness suppliers, chiral derivatives, physical specialization and regularity | 15 |

The three new [blueprint nodes](../../blueprint-3/src/metric_spinor_selection.tex) have separate checked statement and proof marks. Both print and web editions and the dependency graph rebuilt. The full physical twistor-cost node still depends on the Clifford descent and the integral comparison. [Next packet](../continuation-notes/06_AFTER_DESCENDED_SPIN_CONNECTION.md)

The relative targets in the changed formalization Markdown were checked directly (187 links). Repository hygiene passed during the packet. A subsequent whole-worktree run reported seven missing links in the concurrently created paper branch `papers/investigations-3/08_counterexample_tools/`, all targeting that branch’s register, continuation, references index or draft history. The M3 Lean and blueprint replays passed against that same working tree.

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
