# Continuation — Contact convexity and open books

1 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session. Setup baseline `71ed31c1`; the setup session's files are uncommitted. On resumption the [SP4-CVX register](../research-progress/REGISTER.md) has priority. Routing follows the [model workflow](../../../../GPT_RESEARCH_MODEL_WORKFLOW.md): Astra/ultra for the lead and B tasks, bounded `gpt-6.2-sol`/ultra helpers for E tasks. The author's selection takes precedence. Saving this prompt activates nothing.

## Status boundary

Set up and not activated. The frame is a proposal. Its imports were read at abstract level only, and its own statements S0, S2, S3, S6 and S9 are sketched and unreplayed. No computation was made.

## The unresolved question

Prove that every closed, connected, oriented smooth homotopy four-sphere is diffeomorphic to \(S^4\), in this form: every convex hypersurface of the standard contact five-sphere that is a homotopy four-sphere is smoothly isotopic to the round sphere. This is a reformulation. For a named presentation \(P\) the question is finite in form: is there a sequence of bypass attachments from the convex structure of \(\Sigma_P\), whose halves are the Stein thickening \(W_P\), to the round sphere? The first horizon asks whether the foundations hold as used, and whether a convex structure remembers more than a handle decomposition.

## Components and end states

(a) Foundations: *replayed* or *refuted*. (b) Discriminating power: *retained* or *retired* in the register, with a checked sequence for the Mazur double as a *certificate*. (c) Cancellation: *reduced* to one open statement with an impasse note, or not opened. If (a) fails or (b) retires the frame, the investigation closes.

## Dated routing

| Task | Type, recommendation and reason | Readiness and dependencies | Output |
| --- | --- | --- | --- |
| CVX-B01 | B · Astra/ultra: freezes the claims and the order | Ready, first | Decision in the register; requests for E01, E02, E03 |
| CVX-E01, CVX-E02 | E · Sol/ultra: readings with fixed sources | After B01, in parallel | Exact statements with hypotheses and passages; ledger drafts for 05 |
| CVX-E03 | E · Sol/ultra, a reader who did not write the overview | After E01 and E02 | Written proofs of S0, S2, S3, S5, S6 and S9, or the first gap |
| CVX-E04 | E · Sol/ultra: four fixed inputs | After B01 | Legendrian diagrams of Stein thickenings |
| CVX-B02 | B · Astra/ultra: certificate format and test design | After E01 | Decision note; requests for E05, E06 |
| CVX-E05, CVX-E06 | E · Sol/ultra: a list, and one explicit sequence | After B02; E06 also after E04 | Neighbors of the round sphere; a sequence for the Mazur double |
| CVX-B03 | B · Astra/ultra, with the lead of the decision program | After CVX-K1 and CVX-K2, if the frame is retained | CVX-K3 in one explicit page |
| CVX-E07 | E · handoffs | After E03 | To 05, 04 and the second master |
| CVX-B04 | B · Astra/ultra | After CVX-K1 and CVX-K2 | Contest review; a `CLOSING` or `RESUME` note |

## Exact inputs

SHA-256 prefixes of the files as the setup session left them.

| File | Prefix |
| --- | --- |
| [Overview](../research-overview/OVERVIEW.md) | `7c5ae1b306043441` |
| [Plan](../research-plan/PLAN.md) | `872cb43c13250bef` |
| [Register](../research-progress/REGISTER.md) | `dd3cce1668c618d6` |
| [Sources](../references/README.md) | `23e8ad1fba351ebb` |
| [Brainstorm note of 08/02](../../08_last_circle_proof/02_quaternionic_annular_fillings/brainstorm/notes/claude/PATHS_FORWARD_AFTER_THE_QAF_REVIEW_20261201.md) | `2402b042d1ee1d5a` |
| [Source receipt](../../../../references/claude/SOURCE_NOTES_QAF_REVIEW_20261201.md) | `637a29c5da249053` |

## Boundaries and finite scope

The lead edits this branch only and sends results for 04, 05, the second master and the formalization program as handoffs named `TO_<receiver>_<subject>_<date>.md`. Every helper packet is frozen as a request in `research-progress/handoffs/` with its inputs, completion test and scope, and has disjoint outputs. Readings stop at the statements. The diagrams of CVX-E04 are limited to the four named inputs, and CVX-E06 to one. Nothing is scheduled to run unattended. No commit: the author commits.

## Launch prompt

> You are the research lead of the task family `SP4-CVX` in the smooth-poincare-4d repository, in `papers/investigations-2/11_contact_convexity_and_open_books`. Read `AGENTS.md`, `AVOID.md`, `INVESTIGATION_SETUP_WORKFLOW.md` with its section on open-ended research and self-play, `GPT_RESEARCH_MODEL_WORKFLOW.md`, `REFERENCE_WORKFLOW.md` and `papers/investigations-2/README.md` with its working rules and session conventions. Then read this branch's README, overview, plan, register, source list and continuation note, and Section 5 of the brainstorm note `brainstorm/notes/claude/PATHS_FORWARD_AFTER_THE_QAF_REVIEW_20261201.md` in `papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings`. I activate the family and retain my selected lead model and effort. Bounded gpt-6.2-sol/ultra helpers with disjoint assignments are authorized.
>
> The frame is a proposal and none of its sources has been read beyond the abstract. It says that the sphere of a balanced presentation P of the trivial group is a convex hypersurface of the standard contact five-sphere whose two halves are a Stein thickening of the presentation complex, and that it is the standard sphere exactly when a finite sequence of bypass attachments leads to the round sphere. One step uses simple connectivity, the identification of the ambient contact manifold with the standard five-sphere, and it translates a known smooth statement. The homology spheres used as negative controls are also convex hypersurfaces of the standard contact five-sphere, and a decomposition into Stein halves exists on every closed oriented four-manifold, so neither carries information by itself. Treat the whole frame as a claim to be tested, and close the investigation if it does not survive.
>
> Begin with CVX-B01. Freeze the reading packets CVX-E01 and CVX-E02 and then the replay CVX-E03, by a reader who did not write the overview. Do not use a source as an import before its primary text has been read and its hypotheses recorded under the reference workflow. Then decide contest CVX-K2 with CVX-B02, E04, E05 and E06: whether a convex structure remembers more than a handle decomposition. If it does not, retire the universal use of the frame, say whether a certificate format for named spheres is still worth offering to investigation 05, and close. Open CVX-K3 only if CVX-K2 retains the frame.
>
> Apply two rules to every proposed universal step and record the result in the round: nothing counts as progress on existence unless it changes the standing of the first unproved implication on an input not known to be standard; and a step that also runs on the spin of the Poincaré homology sphere or on a homology four-sphere with Higman's group is not the step that proves the conjecture.
>
> Label every statement as import, project theorem (working, replayed, established only in Lean), certificate or heuristic. Keep failed attempts visible, record the model and effort you actually ran with, send results for other branches as handoffs, maintain authentic public chat history as the repository requires, and do not commit. Continue through ready work until an end state named in this note, a question that blocks every remaining step, or a genuine execution limit; then leave a resumable handoff. Report each milestone when it occurs.
