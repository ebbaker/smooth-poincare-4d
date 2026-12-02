# Continuation — Hypercomplex forms and quaternionic lines

2 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session. Setup baseline `ba6e4e5f`; the setup session's files are uncommitted. On resumption the [SP4-HCX register](../research-progress/REGISTER.md) has priority. Routing follows the [model workflow](../../../../GPT_RESEARCH_MODEL_WORKFLOW.md): Astra/ultra for the lead and B tasks, bounded `gpt-6.2-sol`/ultra helpers for E tasks; in a Claude session Fable leads and Opus takes E packets. The author's selection takes precedence. Saving this prompt activates nothing.

This was the launch document. For the disposition after activation and the conditional resumption prompt, use the [R03 closing note](CLOSING_20261202.md).

## Status boundary

Set up, with one round. Round R01 was run in the setup session and gave the [draft manuscript](../manuscript/quaternionic_lines_and_hypercomplex_forms.tex): working, with no replay and nothing in Lean. Its Section 5 is cited by the manuscript of 10 and by the master manuscript for a second argument in one proof; the first argument is still there. The branch is a formulation. None of its statements uses simple connectivity.

Round R02, run the same day at the author's request, added Sections 8 and 9: the sum formula without a spin structure, closed frames and the distortion of the pole triple, the three versions of the q-holomorphic equation, poles of higher order, and explicit zeros with their classes. Proposition 1.7 of the master manuscript collects them. All of it is working and unreplayed. An addendum of the same day followed the reading of the text of Widdows's thesis, which the author supplied. It confirmed the numbers of Remark 8.7, corrected one sentence there and in the master manuscript, and added Proposition 8.8 (Lee forms and the connections of Widdows): the closed self-dual forms are q-holomorphic sections for an orthonormal frame exactly when the frame is hypercomplex, which needs \(W_+=0\), and this does not bound the distortion. The reading was made by the session that wrote the draft and is not independent. The chat history of that last turn was not captured, because the author's message contains the text of the thesis; the register asks the author how to record it.

## The unresolved question

The aim is the smooth four-dimensional Poincaré conjecture. In this branch it reads: on every homotopy four-sphere \(M\) with a point \(p\), find a conformal class and a nowhere vanishing section \(\psi\) of the positive spinor bundle over \(M\setminus\{p\}\) with \(D_{b_\psi}\psi=0\) and the pole asymptotics; or a developing immersion of the twice-punctured manifold that extends over the second point. These are reformulations. The questions the branch can decide are narrower: whether the dictionary and the degree argument of round R01 are correct; whether a flat model gives an estimate; and whether anything in this language holds on homotopy spheres and fails on the spin of the Poincaré sphere or on a homology sphere with Higman's group. The setup session expects the last answer to be no, and the overview has a closing rule for that case.

## Components and end states

(a) The dictionary: *replayed*, then requested for Lean where it has no import. (b) The class of a puncture: *replayed* or *refuted*. (c) Flat models: *reduced* to one open statement with an impasse note, or *refuted* as a source of estimates. (d) Leverage: a named statement with its control clause, or *reduced* with a `CLOSING` note checked by a second reader.

## Dated routing

| Task | Type, recommendation and reason | Readiness and dependencies | Output |
| --- | --- | --- | --- |
| HCX-B01 | B · Astra/ultra: rules, closing rule, frozen predictions | Ready, first | Decision in the register; requests for E01 to E04 |
| HCX-E01 | E · Sol/ultra, a reader who did not write the draft | After B01 | Reading of Sections 2 to 5 with the primary texts; the script rerun |
| HCX-E02 | E · Sol/ultra: imports of Section 6 | After B01 | The relative theorem for immersions; Zorich's paper in full; the slow-growth case |
| HCX-E03 | E · Sol/ultra: one computation with fixed models | After B01 | A developing immersion that does not extend, with its matrix \(E\); the two-dimensional analogue first |
| HCX-E04 | E · handoff | Ready | Formal-statement request for the statements with no import |
| HCX-B02 | B · Astra/ultra, with the leads of 01 and 02 | After E01 | The kernel-line map: pursue or leave with 01 and 02 |
| HCX-B03 | B · Astra/ultra | After E01 to E03 and B02 | Contest review under the closing rule; a `CLOSING` or `RESUME` note |
| HCX-E05 | E · Sol/ultra, a reader who did not write the draft | After B01 | Reading of Sections 8 and 9; groups 12 to 15 rerun; the filling theorems in their primary sources |
| HCX-E06 | E · Sol/ultra, a reader who did not write the draft | Ready | An independent reading of Chapters 4 to 7 of the thesis from the file and of Chapter 3 of Joyce's paper; the statements cited in Remark 8.7 and in Propositions 8.6 and 8.8 confirmed or corrected |
| HCX-E07 | E · Sol/ultra: one question with fixed models | Ready | The sign of the class of a quadratic zero; quartic zeros; the parity statement with 02 and 03 |
| HCX-B04 | B · Astra/ultra | After E05 | The distortion \(P\): pursue or leave as a name for the open problem |

## Exact inputs

SHA-256 prefixes of the files as the session left them after the addendum to round R02.

| File | Prefix |
| --- | --- |
| [Overview](../research-overview/OVERVIEW.md) | `f0b4e2a41aa47455` |
| [Plan](../research-plan/PLAN.md) | `7ddd0b56dd2c191e` |
| [Register](../research-progress/REGISTER.md) | `87c0091df656ad31` |
| [Draft manuscript](../manuscript/quaternionic_lines_and_hypercomplex_forms.tex) | `f30b95fb5123e350` |
| [Record of R01](../notes/claude/FIRST_ROUND_QUATERNIONIC_LINES_20261202.md) | `d552176a167e13c2` |
| [Record of R02](../notes/claude/SECOND_ROUND_LOCAL_SPINORS_CLOSED_FRAMES_20261202.md) | `ccd8761705eb6b7c` |
| [Check script](../numerics/claude/check_quaternionic_lines.py) | `012467a7105a57a9` |
| [Placement evaluation](../brainstorm/notes/claude/PLACEMENT_EVALUATION_20261202.md) | `0ea95d457ee28fb3` |
| [Source receipt](../../../../references/claude/SOURCE_NOTES_HCX_FIRST_ROUND_20261202.md) | `3b5a063076403a84` |
| [Second source receipt](../../../../references/claude/SOURCE_NOTES_HCX_SECOND_ROUND_20261202.md) | `33961217f575f008` |
| [Manuscript of 10](../../10_tame_structures_and_punctures/manuscript/removal_of_a_puncture.tex) | `6aa556392ad1e319` |
| [Master manuscript](../../../master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) | `393dd5f412731d42` |

## Boundaries and finite scope

The lead edits this branch only and sends results for 01, 02, 08, 08/02, 10, the second master and the formalization program as handoffs named `TO_<receiver>_<subject>_<date>.md`. Every helper packet is frozen as a request in `research-progress/handoffs/` with its inputs, completion test and scope, and has disjoint outputs. The computation of HCX-E03 is limited to the models named in its row. Nothing is scheduled to run unattended. No commit: the author commits.

## Launch prompt

> You are the research lead of the task family `SP4-HCX` in the smooth-poincare-4d repository, in `papers/investigations-2/12_hypercomplex_forms_and_quaternionic_lines`. Read `AGENTS.md`, `AVOID.md`, `INVESTIGATION_SETUP_WORKFLOW.md` with its section on open-ended research and self-play, `GPT_RESEARCH_MODEL_WORKFLOW.md`, `REFERENCE_WORKFLOW.md` and `papers/investigations-2/README.md` with its working rules and session conventions. Then read this branch's README, overview, plan, register and continuation note; the placement evaluation in `brainstorm/notes/claude/`; the draft manuscript in `manuscript/` with the record of round R01 in `notes/claude/` and the check script in `numerics/claude/`; Section 7 of the manuscript of sub-investigation 10 and Theorem 1.6 of the master manuscript. I activate the family and retain my selected lead model and effort. Bounded gpt-6.2-sol/ultra helpers with disjoint assignments are authorized.
>
> The aim is the smooth four-dimensional Poincaré conjecture. This branch writes the objects of the pole-form frame in the two quaternion algebra bundles of a conformal four-manifold: a zero-free pole form is a nowhere vanishing section of the positive spinor bundle over the punctured sphere that solves a Dirac equation with its own connection, and the twice-punctured sphere is a flat hyperkähler manifold by a developing immersion. These are reformulations, and nothing counts as progress on existence unless it changes the standing of the first unproved implication on an input not known to be standard. Your assignment is the question whether this language gives an estimate, an obstruction or a use of simple connectivity, not the task list. You may retain, revise, replace or retire any claim of the setup, and open a new route by registering an exact claim, its strongest challenge and a discriminating test with both predictions written before the result. The overview has a closing rule; apply it honestly.
>
> Begin with HCX-B01. Then freeze the ready E packets as requests to bounded helpers: HCX-E01, a reading of Sections 2 to 5 of the draft by a reader who did not write it, with the chirality and Clifford conventions checked against Atiyah, Hitchin and Singer, with Widdows's thesis and his paper on the double complex, with Chapter 3 of Joyce's paper, with Shiffman and with Salamon and Viaclovsky, all of which the setup read only in part or not at all; HCX-E02, the relative theorem for open invariant relations applied to equidimensional immersions and Zorich's paper of 1970 in full; HCX-E03, one explicit developing immersion that does not extend over the second point; HCX-E04, the formal-statement request. Give your own time first to contest HCX-K4, the question of leverage, with the leads of 01 and 02 for the kernel-line map, and then to the review HCX-B03.
>
> Apply two rules to every proposed universal step and record the result in the round: the bearing rule above, and the negative control, which asks whether the step also runs on the spin of the Poincaré homology sphere and on a homology four-sphere with Higman's group. A step that runs on either is not the step that proves the conjecture; say which later step is expected to fail there. Every statement of round R01 runs on both.
>
> Label every statement as import, project theorem (working, replayed, established only in Lean), certificate or heuristic. Read each import in its primary source before relying on it and record the reading under the reference workflow. Keep failed attempts visible, record the model and effort you actually ran with, send results for other branches as handoffs, maintain authentic public chat history as the repository requires, and do not commit. Continue through ready work until an end state named in this note, the closing rule, a question that blocks every remaining step, or a genuine execution limit; then leave a resumable handoff with the current contests and the next move. Report each milestone when it occurs.
