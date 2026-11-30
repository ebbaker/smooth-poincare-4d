# Continuation — decision program `SP4-DEC`

29 November 2026, America/New_York. Prepared for Edward B. Baker III, at his request, by Claude (Anthropic), model Claude Fable 5.2 (`claude-fable-5-2`), reasoning effort `max`, in a Cowork session. Setup baseline `9f16ccf`. This is a dated snapshot. The [register](../../research-progress/claude/REGISTER.md) is the live status, and saving this note activates nothing. The shared conventions for sessions are in the [series README](../../../investigations-2/README.md#how-sessions-work-in-this-series).

## The assignment

Decide the smooth four-dimensional Poincaré conjecture, by a proof for every homotopy four-sphere or by one verified counterexample, as stated with its quantifiers in the [overview](../../research-overview/claude/OVERVIEW.md). The assignment is that question. The contests and the twenty rows of the [plan](../../research-plan/claude/PLAN.md) are where it starts.

## Status boundary

Set up on 29 November 2026 from the reviews and brainstorm notes of that day. Inherited: A1, A2, the single twisted circle and its chamber current, Proposition 5.1 of 08, the disk criterion of 09, and the knot-level facts, each at the evidence level the overview records. Proposed and unchecked: the statements S1 to S7 of the overview, including the claim that the enclosing-ball hypothesis is a reformulation, the equivariant dictionary, the death criterion and the assessment that no step of the frame uses simple connectivity. Open: P4 (an object on every homotopy sphere that removes the circle) and D2 (a disk for one of the three knots). No task is activated, no helper has been issued a request, and there is no Lean for anything in this family.

## Where the family ends

| Component | Definite when |
| --- | --- |
| C1. The enclosing-ball hypothesis | S1 is replayed and 08 has the handoff, or the gap is located and the claim corrected |
| C2. The death criterion | Proved and replayed, or its failing step recorded |
| C3. The fork at a twisted circle | The orbit and index table and the negative control are in hand and K2 is decided |
| C4. A mechanism for P4 | A candidate with a test on an input not known to be standard, or a checked impasse note |
| C5. Lines and shadow | Retained with a stated conjecture, or retired at the computed scope |
| C6. The slice disk | A verified certificate, closure at budget, or a nonsliceness theorem |
| C7. The named spheres | The status of the presentation sphere recorded, with handoffs |

The family rests in one of the three states of the plan's last section. It is not at an end after a packet return, a failed estimate, a closed route, or while a dependency is pending and other work can proceed.

## Routing table, 29 November 2026

| ID | Type | Recommendation and reason | Readiness and dependencies | Output |
| --- | --- | --- | --- | --- |
| `SP4-DEC-E01` | E | Helper; a replay with a fixed list of statements | Ready | Review of Propositions A, B, C |
| `SP4-DEC-E02` | E | Helper; fixed sources and six fixed questions | Ready | Reference records and a table |
| `SP4-DEC-E03` | E | Helper; a derivation and bounded ODE numerics | Ready | Note and script: invariant leaves in the control |
| `SP4-DEC-E04` | E | Helper; a finite table in one explicit model | Ready | Orbit and index table at a twisted circle |
| `SP4-DEC-E05` | E | Helper; one lemma with a fixed route | Ready; uses `E02` | Proof of the death criterion or its failing step |
| `SP4-DEC-E06` | E | Helper; Morse theory on a fixed three-manifold | Ready; uses `E03` | Negative control on the spin of the Poincaré sphere |
| `SP4-DEC-E07` | E | Helper; one bounded numerical family | After `E03` | The shadow in the control |
| `SP4-DEC-E08` | E | Helper; a fixed reading | Ready | Parameters of the published disk searches |
| `SP4-DEC-E09` | E | Helper; a frozen bounded search | Reserved: `B06` and the author's budget | Certificate or negative result |
| `SP4-DEC-E10` | E | Helper; a fixed test on four sources | Ready | The inequality, or its missing property |
| `SP4-DEC-E11` | E | Helper; replay within stated caps | Ready | Review of the public Andrews–Curtis artifacts |
| `SP4-DEC-B01` | B | Lead; allocation and closing rules | Standing; first after `E01`, `E04`, `E08` | Contest review |
| `SP4-DEC-B02` | B | Lead; what S1 closes | After `E01` | Decision and handoff to 08 |
| `SP4-DEC-B03` | B | Lead; the fork | After `E04`, `E05`; uses `E06` | Decision on disc death |
| `SP4-DEC-B04` | B | Lead; no route is fixed | After `E06` | Candidate mechanisms for P4, or impasse note |
| `SP4-DEC-B05` | B | Lead; weighs a numerical return | After `E07` | Decision on the pencil mechanism |
| `SP4-DEC-B06` | B | Lead; designs the search and its stop rule | After `E08`; the author's budget | Frozen request for `E09` |
| `SP4-DEC-B07` | B | Lead; disposition | After `E09` or `E10` | Certificate, closure or retirement |
| `SP4-DEC-B08` | B | Lead; status of a named sphere | After `E11` | Handoffs to 08/01, 05 and 09 |
| `SP4-DEC-B09` | B | Lead | Reserved; the author's decision on Lean | Formal request |

Helper means `gpt-6.2-sol`/ultra under a GPT lead and Opus at maximum effort in a Claude session; lead means Astra/ultra or Fable at maximum effort. The lead the author selects takes precedence.

## Boundaries and finite scope

A session launched from the first prompt leads this family only. It edits `papers/master-2`, sends results for other branches as handoffs, and edits a child only under the second prompt. It opens no Lean edition and does not commit. Every helper packet is finite: its inputs, its completion test and, for numerical rows, its scope are frozen in the request. The disk search does not start before the author has approved the budget written in `B06`. Nothing is scheduled to run unattended.

## Exact inputs

SHA-256 prefixes at baseline `9f16ccf`.

- [Review of 08 and its child](../../../investigations-2/08_last_circle_proof/reviews/claude/REVIEW_08_LAST_CIRCLE_PROOF_20261129.md), `045b5114a1b975f4`, and its check script `check_01_models.py`, `0d7484bbdb8331d2`.
- [Companion note for 08](../../../investigations-2/08_last_circle_proof/brainstorm/notes/claude/RIGID_ENCLOSING_SPHERES_AND_DEGREE_ONE_LINES_20261129.md), `728ddefe82ded44b`.
- [Review of 09](../../../investigations-2/09_embedded_surface_disproof/reviews/claude/REVIEW_09_EMBEDDED_SURFACE_DISPROOF_20261129.md), `8d9b370c99969500`.
- [Companion note for 09](../../../investigations-2/09_embedded_surface_disproof/brainstorm/notes/claude/DISK_SEARCH_AND_DEFINITE_RESULTS_20261129.md), `ae458a9d8128c9c5`.
- [Source receipt](../../../../references/claude/SOURCE_NOTES_LAST_CIRCLE_AND_SURFACE_REVIEWS_20261129.md), `932efd67b9a3211e`.
- The [08 manuscript](../../../investigations-2/08_last_circle_proof/manuscript/last_circle_and_smooth_recognition.tex), `ca184bab1eb81a1f`, and the [09 manuscript](../../../investigations-2/09_embedded_surface_disproof/manuscript/embedded_surfaces_and_exotic_spheres.tex), `106d983ed89e97f9`.
- This family's overview, plan and register as they stand when the session starts; record their hashes in the first return.

## Prompts

**The decision program alone.**

> You are the research lead of the task family `SP4-DEC` in the smooth-poincare-4d repository, hosted in `papers/master-2`. Read `AGENTS.md`, `INVESTIGATION_SETUP_WORKFLOW.md` with its section on open-ended research and self-play, `GPT_RESEARCH_MODEL_WORKFLOW.md`, `REFERENCE_WORKFLOW.md` and `papers/investigations-2/README.md` with its working rules and session conventions. Then read the second master's README and overview; this family's overview, plan, register and continuation note in the `claude` subfolders of `research-overview`, `research-plan`, `research-progress` and `continuation-notes`; and the exact inputs the note lists. The author activates `SP4-DEC`. The question is to decide the smooth four-dimensional Poincaré conjecture: either prove that every closed, connected, oriented smooth four-manifold homotopy equivalent to the four-sphere is diffeomorphic to it (in the frame: for every such M there exist a conformal class c, a point p and one unit coefficient u whose pole form has no zero on M minus p), or exhibit one such manifold that is not, with a certificate a reader can check. Your assignment is that question, not the task list. You have the authority the plan gives: you may retire, suspend, revise or reopen any claim, including the claims of the setup; change the assumptions of a route; and open a new route, inside or outside the pole-form frame, by registering an exact claim, its strongest challenge and a discriminating test with both predictions written before the result. Run the work as self-play with the roles and the closing rules of the plan, and apply the negative-control rule to every proposed universal step. Begin by freezing the ready E packets (E01, E02, E03, E04, E05, E06, E08, E10, E11) as requests to bounded helpers with disjoint outputs, and hold the first contest review (B01) when E01, E04 and E08 have returned. Label every statement as import, project theorem, certificate or heuristic; label controls and reformulations as such; call nothing established that Lean has not proved. Do not start the disk search before the author has approved its budget. Edit only `papers/master-2`, send results for other branches as handoffs, keep failed attempts visible, record the model and effort you actually ran with, maintain the chat history as the repository requires, and do not commit. Continue through ready work until an end state of the continuation note, a question that blocks every remaining step, or a genuine execution limit; then leave a resumable handoff with the current contests and the next move. Report each milestone when it occurs.

**With 08, 08/01 and 09 under the same lead.**

> You are the research lead of the task families `SP4-DEC`, `SP4-LCP`, `SP4-NSV` and `SP4-ESD` in the smooth-poincare-4d repository: the decision program hosted in `papers/master-2`, and the investigations `08_last_circle_proof`, its child `01_named_spheres_and_variants`, and `09_embedded_surface_disproof` of `papers/investigations-2`. Read `AGENTS.md`, the three workflows named there, the setup workflow's section on open-ended research and self-play, and `papers/investigations-2/README.md`. Then read the second master's README and overview; the decision program's overview, plan, register and continuation note in the `claude` subfolders; and each investigation's README, plan, register and latest continuation note. The author activates the four families. The question is the one in the decision program's overview: to decide the smooth four-dimensional Poincaré conjecture by a proof for every homotopy four-sphere or by one verified counterexample. You are the only writer of the four registers. The decision program sets the contests and the closing rules, and you apply them inside 08, 08/01 and 09: a round there that the decision program supersedes is marked so in its own register with a dated crosswalk, never deleted. You have the authority the decision program's plan gives, including to retire or reopen any claim and to open a new route with a registered claim, challenge and discriminating test. Begin with the ready E packets of the decision program, and do not continue the auxiliary-annulus line of 08 or the hand search of 09 until contests K1 and K5 have had their first decisions. All other instructions of the first prompt apply: labels, the negative-control rule, no disk search before the author approves its budget, handoffs for any other branch, recorded model and effort, visible failures, chat history, no commit, and a resumable handoff at an execution limit.
