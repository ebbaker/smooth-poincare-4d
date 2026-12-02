# Continuation — Tame structures and punctures

1 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session. Setup baseline `71ed31c1`; the setup session's files are uncommitted. On resumption the [SP4-TAM register](../research-progress/REGISTER.md) has priority. Routing follows the [model workflow](../../../../GPT_RESEARCH_MODEL_WORKFLOW.md): Astra/ultra for the lead and B tasks, bounded `gpt-6.2-sol`/ultra helpers for E tasks. The author's selection takes precedence. Saving this prompt activates nothing.

## Status boundary

Set up and not activated. The opening evidence is Section 8 of the [08/02 manuscript](../../08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/rigidity_and_tameness.tex), written in the setup session: working, with no replay and nothing in Lean. One of its statements, the positivity theorem at a puncture, uses no import.

## The unresolved question

Prove that every closed, connected, oriented smooth homotopy four-sphere \(M\) is diffeomorphic to \(S^4\), in this form: for every \(M\) there is an almost complex structure on \(M\setminus\{p\}\), standard at infinity, with no nonzero compact complex cycle; equivalently a closed two-form that tames it and is standard at infinity. This is a reformulation. The missing content is a step that uses simple connectivity: it must fail on the spin of the Poincaré sphere and on a homology sphere with Higman's group. The definite questions of the first horizon are whether a puncture can be removed for closed taming forms (TAM-K1), and how a non-tame structure fails (TAM-K2).

## Components and end states

(a) The inherited rigid statements: *replayed*, then requested for Lean. (b) Removal of a puncture: *replayed*, *refuted*, or *reduced* to one open statement with an impasse note. (c) The computation with an explicit structure: *certificate* or *refuted* as a format. (d) Removal of the cycle: *reduced* with an impasse note, or *external* to the decision program.

## Dated routing

| Task | Type, recommendation and reason | Readiness and dependencies | Output |
| --- | --- | --- | --- |
| TAM-B01 | B · Astra/ultra: fixes rules, order and frozen predictions | Ready, first | Decision in the register; requests for E01, E02, E04, E06 |
| TAM-E01 | E · Sol/ultra, a reader who did not write Section 8 | After B01 | Replay, statement by statement, with primary reading of the imports |
| TAM-E02 | E · Sol/ultra: three fixed statements | After B01 | Proof or counterexample for each auxiliary statement of removal |
| TAM-B02, TAM-E03 | B then E: the statement of removal, then proof or countermodel | B02 after E02; E03 after B02 | Decision of contest TAM-K1 |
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
| [Plan](../research-plan/PLAN.md) | `423db6c61d20f699` |
| [Register](../research-progress/REGISTER.md) | `ac8edb0c92be736c` |
| [Research note of 08/02](../../08_last_circle_proof/02_quaternionic_annular_fillings/notes/claude/RIGID_AND_FLEXIBLE_AT_THE_SECOND_PUNCTURE_20261201.md) | `dc9704fa50557455` |
| [Section 8 of the 08/02 manuscript](../../08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/rigidity_and_tameness.tex) | `55d7e97d74be37dc` |
| [Check scripts](../../08_last_circle_proof/02_quaternionic_annular_fillings/reviews/claude/REVIEW_02_QUATERNIONIC_ANNULAR_FILLINGS_20261201_checks/README.md) | `check_long_tame_shell.py` `5fffac350eecc47b`, `check_puncture_positivity.py` `86cb90c5d1fddb71` |
| [Source receipt](../../../../references/claude/SOURCE_NOTES_QAF_REVIEW_20261201.md) | `637a29c5da249053` |

## Boundaries and finite scope

The lead edits this branch only and sends results for 08, the second master, 05, 09, 11 and the formalization program as handoffs named `TO_<receiver>_<subject>_<date>.md`. Every helper packet is frozen as a request in `research-progress/handoffs/` with its inputs, completion test and scope, and has disjoint outputs. The computation of TAM-E04 and TAM-E05 is limited to the two models and three resolutions of the plan. Nothing is scheduled to run unattended. No commit: the author commits.

## Launch prompt

> You are the research lead of the task family `SP4-TAM` in the smooth-poincare-4d repository, in `papers/investigations-2/10_tame_structures_and_punctures`. Read `AGENTS.md`, `AVOID.md`, `INVESTIGATION_SETUP_WORKFLOW.md` with its section on open-ended research and self-play, `GPT_RESEARCH_MODEL_WORKFLOW.md`, `REFERENCE_WORKFLOW.md` and `papers/investigations-2/README.md` with its working rules and session conventions. Then read this branch's README, overview, plan, register and continuation note; Section 8 of the manuscript in `papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/rigidity_and_tameness.tex`; the research note `notes/claude/RIGID_AND_FLEXIBLE_AT_THE_SECOND_PUNCTURE_20261201.md` and the review in `reviews/claude/` of that branch. I activate the family and retain my selected lead model and effort. Bounded gpt-6.2-sol/ultra helpers with disjoint assignments are authorized.
>
> The question is the smooth four-dimensional Poincaré conjecture in the form of this branch: for every closed, connected, oriented smooth homotopy four-sphere M, find an almost complex structure on M minus a point, standard at infinity, that is tamed by a closed two-form standard at infinity; equivalently one with no nonzero compact complex cycle. This is a reformulation, and nothing counts as progress on existence unless it changes the standing of the first unproved implication on an input not known to be standard. Your assignment is that question, not the task list. You may retain, revise, replace or retire any claim of the setup, and open a new route by registering an exact claim, its strongest challenge and a discriminating test with both predictions written before the result.
>
> Begin with TAM-B01. Then freeze the ready E packets as requests to bounded helpers: TAM-E01, a replay of Section 8 by a reader who did not write it, including a primary reading of McDuff 1991, Theorem 1.2, of Kronheimer–Mrowka, Proposition 39.1.2, and of Sullivan's Theorem III.2, which the setup took from secondary statements; TAM-E02, the three auxiliary statements for the removal of a puncture; TAM-E04 and TAM-E06. Give your own time first to contest TAM-K1: Theorem 8.11 shows that a closed form taming the standard structure on a punctured ball has positive action on every complex line through the puncture, and the question is whether the puncture can then be removed. Continue with TAM-B02 and E03, with E05, with TAM-B03 jointly with the leads of 08 and of the decision program, and with the contest review TAM-B04.
>
> Apply two rules to every proposed universal step and record the result in the round: the bearing rule above, and the negative control, which asks whether the step also runs on the spin of the Poincaré homology sphere and on a homology four-sphere with Higman's group. A step that runs on either is not the step that proves the conjecture; say which later step is expected to fail there.
>
> Label every statement as import, project theorem (working, replayed, established only in Lean), certificate or heuristic. Read each import in its primary source before relying on it and record the reading under the reference workflow. Keep failed attempts visible, record the model and effort you actually ran with, send results for other branches as handoffs, maintain authentic public chat history as the repository requires, and do not commit. Continue through ready work until an end state named in this note, a question that blocks every remaining step, or a genuine execution limit; then leave a resumable handoff with the current contests and the next move. Report each milestone when it occurs.
