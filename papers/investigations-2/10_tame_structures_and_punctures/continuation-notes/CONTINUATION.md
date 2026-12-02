# Continuation — Tame structures and punctures

This is the 1 December opening packet. Resume from [the 2 December closing note](CLOSING_20261202.md) after activation.

1 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session. Setup baseline `71ed31c1`; the setup session's files are uncommitted. On resumption the [SP4-TAM register](../research-progress/REGISTER.md) has priority. Routing follows the [model workflow](../../../../GPT_RESEARCH_MODEL_WORKFLOW.md): Astra/ultra for the lead and B tasks, bounded `gpt-6.2-sol`/ultra helpers for E tasks. The author's selection takes precedence. Saving this prompt activates nothing.

## Status boundary

Round R01 ran on 1 December 2026 with the setup session as lead, at the author's request. It decided contest TAM-K1 for structures integrable near the point: a closed taming form on a punctured ball can be changed near the puncture into one on the ball ([manuscript](../manuscript/removal_of_a_puncture.tex), Theorem 1.1). Round R02, the same day and on a question of the author, added the hypercomplex form of the filling test (Section 7 of the manuscript; Theorem 1.6 of the master manuscript). Everything is working, with no independent reading and nothing in Lean. The opening evidence is Section 8 of the [08/02 manuscript](../../08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/rigidity_and_tameness.tex). The family has no standing lead; the author chooses one.

## The unresolved question

Prove that every closed, connected, oriented smooth homotopy four-sphere \(M\) is diffeomorphic to \(S^4\), in this form: for every \(M\) there is an almost complex structure on \(M\setminus\{p\}\), standard at infinity, with no nonzero compact complex cycle; equivalently a closed two-form that tames it and is standard at infinity. This is a reformulation. The missing content is a step that uses simple connectivity: it must fail on the spin of the Poincaré sphere and on a homology sphere with Higman's group. After R01 a twice-punctured solution can be filled as soon as it is tame near the second point in a smooth chart, with no constant, so the missing content is the existence of such a solution. After R02 the same holds when the curvature tames any orthogonal complex structure on a punctured ball at the second point, and for triples with values in the imaginary quaternions. The definite questions now are the independent readings of R01 and R02 (TAM-E09, TAM-E11), the case of structures that are not integrable near the point (TAM-B05), and how a non-tame structure fails (TAM-K2).

## Components and end states

(a) The inherited rigid statements: *replayed*, then requested for Lean. (b) Removal of a puncture: *replayed*, *refuted*, or *reduced* to one open statement with an impasse note. (c) The computation with an explicit structure: *certificate* or *refuted* as a format. (d) Removal of the cycle: *reduced* with an impasse note, or *external* to the decision program.

## Dated routing

| Task | Type, recommendation and reason | Readiness and dependencies | Output |
| --- | --- | --- | --- |
| TAM-B01 | B · Astra/ultra: fixes rules, order and frozen predictions | Ready, first | Decision in the register; requests for E01, E02, E04, E06 |
| TAM-E01 | E · Sol/ultra, a reader who did not write Section 8 | After B01 | Replay, statement by statement, with primary reading of the imports |
| TAM-E02 | E · Sol/ultra: three fixed statements | After B01 | Proof or counterexample for each auxiliary statement of removal |
| TAM-E09 | E · Sol/ultra, a reader who did not write the manuscript of R01 | Ready, first | Independent reading of the removal theorem and its consequences, with the primary texts of the three sources named in the plan |
| TAM-B05 | B · Astra/ultra: what replaces integrability | After E09 | Removal for a structure that is only smooth near the point, or a countermodel; the obstruction to extending tamed structures over \(q\) |
| TAM-E11 | E · Sol/ultra, a reader who did not write Section 7 | Ready, with E09 | Independent reading of the hypercomplex statements of R02, with the primary texts of Shiffman, of Salamon and Viaclovsky, and of McDuff with Geiges and Zehmisch |
| TAM-B06 | B · Astra/ultra: what decides whether a disc bundle contains a holomorphic section | After E11 | The Frobenius defect of the centre section against the distance to a holomorphic section; Theorem 7.8 for metrics with vanishing self-dual Weyl tensor |
| TAM-E12 | E · handoff | Ready | Formal-statement request for Lemma 7.1 and the identities of Remark 7.2 |
| TAM-E04, TAM-E05 | E · Sol/ultra: one model, fixed resolutions | E04 after B01; E05 after E04 | Lines for a non-tame structure; the linear program; decision of TAM-K2 |
| TAM-E06 | E · Sol/ultra: derivation with a check | After B01 | Scale-covariant long-shell proposition |
| TAM-B03 | B · Astra/ultra, with the leads of 08 and of the decision program | After E01 | Contest TAM-K3 in both frames, with its negative-control clause |
| TAM-E07, TAM-E08 | E · handoffs | E07 after E01; E08 ready | Formal-statement requests; status of the native sphere from 05 |
| TAM-B04 | B · Astra/ultra | After the returns of TAM-K1 and TAM-K2 | Contest review, routing, and a `CLOSING` or `RESUME` note |

## Exact inputs

SHA-256 prefixes of the files as the setup session left them.

| File | Prefix |
| --- | --- |
| [Overview](../research-overview/OVERVIEW.md) | `166b885b54a84342` |
| [Plan](../research-plan/PLAN.md) | `3afdf552cb7f657c` |
| [Register](../research-progress/REGISTER.md) | `7f40c4b7f1005001` |
| [Research note of 08/02](../../08_last_circle_proof/02_quaternionic_annular_fillings/notes/claude/RIGID_AND_FLEXIBLE_AT_THE_SECOND_PUNCTURE_20261201.md) | `dc9704fa50557455` |
| [Section 8 of the 08/02 manuscript](../../08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/rigidity_and_tameness.tex) | `55d7e97d74be37dc` |
| [Check scripts](../../08_last_circle_proof/02_quaternionic_annular_fillings/reviews/claude/REVIEW_02_QUATERNIONIC_ANNULAR_FILLINGS_20261201_checks/README.md) | `check_long_tame_shell.py` `5fffac350eecc47b`, `check_puncture_positivity.py` `86cb90c5d1fddb71` |
| [Source receipt](../../../../references/claude/SOURCE_NOTES_QAF_REVIEW_20261201.md) | `637a29c5da249053` |
| [Manuscript of R01 and R02](../manuscript/removal_of_a_puncture.tex) | `6aa556392ad1e319` |
| [Record of R01](../notes/claude/REMOVAL_OF_A_PUNCTURE_20261201.md) | `f26157ff857b7c10` |
| [Check script of R01](../numerics/claude/check_removal_ingredients.py) | `ca77c781608fe16a` |
| [Record of R02](../notes/claude/HYPERCOMPLEX_FORM_AND_TWISTOR_SECTIONS_20261201.md) | `8155b0c33e632fb4` |
| [Check script of R02](../numerics/claude/check_hypercomplex_form.py) | `6ed09bb303154480` |
| [Receipt of the first rounds](../../../../references/claude/SOURCE_NOTES_TAM_CVX_FIRST_ROUND_20261201.md) | `8387728580a90b84` |
| [Draft of sub-investigation 12, cited in Remark 7.9](../../12_hypercomplex_forms_and_quaternionic_lines/manuscript/quaternionic_lines_and_hypercomplex_forms.tex) | `ed2d36de92a929f8` |

## Boundaries and finite scope

The lead edits this branch only and sends results for 08, the second master, 05, 09, 11 and the formalization program as handoffs named `TO_<receiver>_<subject>_<date>.md`. Every helper packet is frozen as a request in `research-progress/handoffs/` with its inputs, completion test and scope, and has disjoint outputs. The computation of TAM-E04 and TAM-E05 is limited to the two models and three resolutions of the plan. Nothing is scheduled to run unattended. No commit: the author commits.

## Launch prompt

> You are the research lead of the task family `SP4-TAM` in the smooth-poincare-4d repository, in `papers/investigations-2/10_tame_structures_and_punctures`. Read `AGENTS.md`, `AVOID.md`, `INVESTIGATION_SETUP_WORKFLOW.md` with its section on open-ended research and self-play, `GPT_RESEARCH_MODEL_WORKFLOW.md`, `REFERENCE_WORKFLOW.md` and `papers/investigations-2/README.md` with its working rules and session conventions. Then read this branch's README, overview, plan, register and continuation note; Section 8 of the manuscript in `papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/rigidity_and_tameness.tex`; the research note `notes/claude/RIGID_AND_FLEXIBLE_AT_THE_SECOND_PUNCTURE_20261201.md` and the review in `reviews/claude/` of that branch. I activate the family and retain my selected lead model and effort. Bounded gpt-6.2-sol/ultra helpers with disjoint assignments are authorized.
>
> The question is the smooth four-dimensional Poincaré conjecture in the form of this branch: for every closed, connected, oriented smooth homotopy four-sphere M, find an almost complex structure on M minus a point, standard at infinity, that is tamed by a closed two-form standard at infinity; equivalently one with no nonzero compact complex cycle. This is a reformulation, and nothing counts as progress on existence unless it changes the standing of the first unproved implication on an input not known to be standard. Your assignment is that question, not the task list. You may retain, revise, replace or retire any claim of the setup, and open a new route by registering an exact claim, its strongest challenge and a discriminating test with both predictions written before the result.
>
> Round R01 has run: read its manuscript in `manuscript/removal_of_a_puncture.tex` and its record in `notes/claude/`. Its theorem, that a closed taming form on a punctured ball can be changed near the puncture into one on the ball, is a working statement with no independent reading, so issue TAM-E09 first and treat the theorem as unconfirmed until it returns. Round R02 added Section 7 of that manuscript, the hypercomplex form of the test, with its record in `notes/claude/` as well; issue TAM-E11 with TAM-E09 and treat Section 7 the same way. Then complete TAM-B01 and freeze the ready E packets as requests to bounded helpers: TAM-E01, a replay of Section 8 by a reader who did not write it, including a primary reading of McDuff 1991, Theorem 1.2, of Kronheimer–Mrowka, Proposition 39.1.2, and of Sullivan's Theorem III.2, which the setup took from secondary statements; TAM-E04 and TAM-E06. Give your own time first to TAM-B05: the removal theorem needs the structure to be integrable near the point, a twice-punctured solution tames a contractible set of structures whose homotopy class extends over the second point, and on a nonstandard input none of them extends to a structure integrable near that point; find what obstructs the extension. Continue with E05, with TAM-B03 jointly with the leads of 08 and of the decision program, and with the contest review TAM-B04.
>
> Apply two rules to every proposed universal step and record the result in the round: the bearing rule above, and the negative control, which asks whether the step also runs on the spin of the Poincaré homology sphere and on a homology four-sphere with Higman's group. A step that runs on either is not the step that proves the conjecture; say which later step is expected to fail there.
>
> Label every statement as import, project theorem (working, replayed, established only in Lean), certificate or heuristic. Read each import in its primary source before relying on it and record the reading under the reference workflow. Keep failed attempts visible, record the model and effort you actually ran with, send results for other branches as handoffs, maintain authentic public chat history as the repository requires, and do not commit. Continue through ready work until an end state named in this note, a question that blocks every remaining step, or a genuine execution limit; then leave a resumable handoff with the current contests and the next move. Report each milestone when it occurs.
