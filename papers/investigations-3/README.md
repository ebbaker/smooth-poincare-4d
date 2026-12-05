# Smooth Poincaré investigations — series 3

The third master now prioritizes the direct existence problem for every closed, connected, oriented smooth homotopy four-sphere. Can the normalized metric–spinor equation, or a modification with a proved return to its recognizing endpoint, produce a smooth critical pair on the given manifold? The case branches supply marked examples and controls on which to test the construction and expose missing hypotheses. [Direct metric–spinor investigation](07_normalized_metric_spinor/README.md) · [Current master plan](../master-3/research-plan/04_PLAN.md)

The classification program supplies those cases. A *case* is a smooth homotopy four-sphere given by finite data in a stated *format*, such as a triangulation, a handle diagram, a balanced presentation or the monodromy of a fibred two-knot. A *level* of a format is the finite set of its cases up to a stated size. A *class* is a family of cases that share a structure a recognition theorem can use. The conjecture says that every case is standard. The series keeps one ledger of cases and their status, settles levels and classes with proofs and certificates, and asks what a classification needs in order to become a proof.

A classification could prove the conjecture by an exhaustive split with recognition for every class, a bound on a least counterexample followed by a check of that range, or a terminating descent to recognized inputs. All three remain open. For a direct metric–spinor argument the corresponding obligation is to produce a recognizing pair on an arbitrary carrier. The spun Poincaré homology sphere and the Higman-group homology four-sphere test where a proposed argument needs simple connectivity. [Controls, entry 2](../../AVOID.md)

The series was proposed in the [program review of 3 December 2026](../master-2/reviews/claude/PROGRAM_REVIEW_20261203.md) and its two addenda. It was set up on 4 December 2026 at the author's request, with his instruction that the classification of possible cases be its central organizing principle. Later the same day the author asked for a [third master](../master-3/README.md) that organizes the research of the series together in one sequence, and for the tools built in the other parts of the repository to be used in the series.

1. [Case atlas](01_case_atlas/README.md) owns the frame: the formats and what each is known to reach, the levels, the classes, the status of every case, and the crosswalk from the named spheres of the earlier series. It is the coordinating branch.
2. [Fibred two-knot spheres](02_fibred_two_knot_spheres/README.md) owns the classes obtained by surgery on a section of a mapping torus, beginning with the prism family and the candidate recognition of its opposite framings, and the moves that change the intermediate manifold.
3. [Census spheres](03_census_spheres/README.md) owns the exhaustive lists by number of pentachora, beginning with the cases at six pentachora that the published census leaves unresolved.
4. [Descent and bounds](04_descent_and_bounds/README.md) asks how a classification could end: complexity functions with finite levels, the least counterexample and a descent step, each tested on the controls first.
5. [Group trisections and Andrews–Curtis moves](05_group_trisections_and_andrews_curtis/README.md) owns the lift from an ordered relator move to the three surface maps and geometric markings, first on a standard sphere, then on a marked prism. [Branch activation under Master-3 B09](05_group_trisections_and_andrews_curtis/continuation-notes/01_ACTIVATE_GTA_20261204.md)

6. [Real-time dynamics and geometric attractors](06_real_time_dynamics/README.md) investigates whether evolution of fields on a given smooth case can produce a recognizing metric, connection, spinor or marked puncture. Its six children compare specified equations. The [Master-3 brainstorm](../master-3/brainstorm/notes/03_REAL_TIME_ATTRACTORS_20261204.md) gives the recognition criterion and first flat test. Its [spinor child](06_real_time_dynamics/05_dirac_twistor_evolution/README.md) owns the inherited variational equation and its local evolution analysis.
7. [Normalized metric–spinor equation and SPC4](07_normalized_metric_spinor/README.md) owns the universal existence question, the design of modifications that could control concentration, and the proof needed to recover the original recognizing critical pair. [Analytical manuscript](07_normalized_metric_spinor/manuscript/README.md) · [Current continuation](../master-3/continuation-notes/11_AFTER_REVERSE_TESTS_20261204.md)
8. [Counterexample tools](08_counterexample_tools/README.md) develops reverse tests on signed examples. Its [work on examples](08_counterexample_tools/research-progress/REGISTER.md#work-on-examples) links the second series’ dossiers and records each tool’s scope. [Activation and continuation](08_counterexample_tools/continuation-notes/01_ACTIVATE_COUNTEREXAMPLE_TOOLS_20261205.md)

## Status of a case

Only the [case ledger](01_case_atlas/notes/CASE_LEDGER.md) of the atlas records the status of a case, and only the atlas lead writes in it. A branch that changes a status sends a handoff named `NN_TO_ATL_<subject>_<date>.md` for new packets.

| Status | Meaning |
| --- | --- |
| standard, established | Lean proves the diffeomorphism from Mathlib, the pinned library and the ledger of imports |
| standard, certified | a finite certificate, checked without the program that found it |
| standard, replayed | a written proof, checked by a reader who did not produce it |
| standard, imported | a published theorem read in its primary source, with its hypotheses checked on the case |
| standard, reported | a source says so; the primary text is not yet read here, or the argument is not replayed |
| conditional | standard if a named statement holds |
| unresolved | none of the above |
| resisting | unresolved after named mechanisms were tried and failed, with their records |
| distinguished | separated from the standard sphere by an invariant; no case has this status |

## Working rules

The author's rules of 27 November 2026 govern this series as they govern the second: the aim is the conjecture itself, there is no outside specialist, and Lean is the standard for the project's own claims. They are stated, with the vocabulary of *import*, *project theorem*, *certificate* and *heuristic*, in the [README of the second series](../investigations-2/README.md#working-rules). The session conventions of that README apply here unchanged. Four additions follow, three from the organizing principle and one from the author's instruction on tools.

1. *Case status.* Record the scope of every case result. Send a verified change for a named case, with its format, level and evidence, to the atlas. The originating investigation records method tests and analytic estimates in its own register.
2. *Every class and every level has a closing rule*, written in its plan before work starts.
3. *The bearing rule.* For a case or descent contest, identify the changed status, supported class, bound or descent, and apply the two group controls to a proposed universal step. For a direct existence contest, identify the missing implication on an arbitrary smooth carrier and say which inputs the new estimate covers. Record a calculation on a fixed example at that scope.
4. *The tools rule.* Each E task names the tool of the earlier programs that it uses, or says in one sentence why none applies. A tool is run first on a case whose answer is known, with its prediction written before the run, and its result returns to the tool's owner by handoff. The matrix of tools and cases is Section 5 of the third master's [overview](../master-3/research-overview/OVERVIEW.md), and Stage B of its [plan](../master-3/research-plan/PLAN.md) has the tasks. Each branch has a note for its own tasks: [atlas](01_case_atlas/brainstorm/notes/claude/REPOSITORY_TOOLS_20261204.md), [fibred two-knot spheres](02_fibred_two_knot_spheres/brainstorm/notes/claude/REPOSITORY_TOOLS_20261204.md), [census spheres](03_census_spheres/brainstorm/notes/claude/REPOSITORY_TOOLS_20261204.md), [descent and bounds](04_descent_and_bounds/brainstorm/notes/claude/REPOSITORY_TOOLS_20261204.md), and the [trisection branch's tool assignments](05_group_trisections_and_andrews_curtis/research-plan/PLAN.md).

Classification alone is not a route to the conjecture, and a cleared level is evidence about that level only. The statement that every level of an exhaustive format is standard is the conjecture, and it is treated as a reformulation.

## What this series does not own

The earlier owners keep their objects, and this series asks them by handoff. The [group-trisection branch](05_group_trisections_and_andrews_curtis/README.md) owns a new comparison on three surface maps and may consume a checked AC word move from those owners. Balanced presentations, their Andrews–Curtis moves and the Miller–Schupp endpoint stay with [certificates](../investigations-2/05_certificates/README.md), [Andrews–Curtis moves and handle presentations](../investigations-2/14_andrews_curtis_and_handle_presentations/README.md) and set 02 of the [second master](../master-2/README.md). The marked prism exterior and its even recognition stay with the tube child of [cut geometry](../investigations-1/08_cut_geometry_and_chirality/README.md) and with SP4-M2CUT. Branch 08 owns new reverse-tool comparisons. The signed source data for #75 stay with the [disproof investigation](../investigations-2/09_embedded_surface_disproof/README.md). The [third master](../master-3/README.md) was created on 4 December 2026 at the author's request. It leads the series in one sequence and holds the first draft of a manuscript, whose results are working project theorems. The current master register owns research priorities across branches. The atlas owns decisions on the status of cases.

## Numbering documents in the sub-investigations

Use the next local numeric prefix for new derivations, brainstorm notes, explanations, reviews, source notes, handoffs and continuations, including documents in child or author folders. Retain the scientific B/E task ID alongside the document number where appropriate. Existing paths and canonical entry points retain their names. The master assigns filenames for parallel readers when freezing a request. [Repository numbering convention](../../INVESTIGATION_SETUP_WORKFLOW.md#numbering-notes-and-other-research-documents)

## How sessions work

Setup activated nothing. Since 4 December 2026 the work of the series is led from the [third master](../master-3/README.md), one task at a time. Its [set 04 plan](../master-3/research-plan/04_PLAN.md) gives the order of work. The [current master continuation](../master-3/continuation-notes/11_AFTER_REVERSE_TESTS_20261204.md) identifies the outstanding whole-carrier selection estimate and the reverse test on sphere #75. The [setup workflow](../../INVESTIGATION_SETUP_WORKFLOW.md), the [model workflow](../../GPT_RESEARCH_MODEL_WORKFLOW.md), the [reference workflow](../../REFERENCE_WORKFLOW.md) and the [list of traps](../../AVOID.md) apply. Use each task family's sole live register. This index does not duplicate task status. Later investigations of this series take the next two-digit prefix.

4 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session. Setup baseline `03d016df`. The paragraphs on the third master and on tools were added later the same day by the same session. The direct metric–spinor priority and branch 07 navigation were added at the author’s subsequent request on 4 December with OpenAI Codex assistance.
