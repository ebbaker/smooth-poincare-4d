# Handoff after the external review of 08/02

1 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic, model `claude-fable-5-2`, Cowork session, reasoning effort max as configured, no subagents). Branch files as at `9cef4638`; the session's files are uncommitted. This is a dated handoff from a session that was not the lead of SP4-QAF. The [SP4-QAF register](../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/research-progress/REGISTER.md) has priority and was not changed. Routing follows the [model workflow](../GPT_RESEARCH_MODEL_WORKFLOW.md): Astra/ultra for the lead and B tasks, bounded `gpt-6.2-sol`/ultra helpers for E tasks. The author's selection takes precedence.

## Status boundary

- **SP4-QAF.** Rounds R01 to R48 are on record, and the overview, plan and register are as the lead left them. The [review](../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/reviews/claude/REVIEW_02_QUATERNIONIC_ANNULAR_FILLINGS_20261201.md) found no error. It recommends suspending the analysis of the frozen member (B22, B23): its data are given by an existence theorem, and every step of the universal route so far holds on integral homology spheres with nontrivial fundamental group, where no filling exists.
- **Manuscript.** Section 8 is new: controls, cuts of contact type, actions of invariant measures, a long tame shell, exact Lagrangian tori, a fixed almost complex structure, positivity at a puncture. It is working and unreplayed. The session's build has 108 pages, 141 labels and 34 cited records, with no warnings. One missing bibliography entry was added.
- **Where the work continues.** At the author's suggestion the forward plan is in two new sub-investigations, each with its own continuation note and launch prompt: [10, tame structures and punctures](../papers/investigations-2/10_tame_structures_and_punctures/continuation-notes/CONTINUATION.md) and [11, contact convexity and open books](../papers/investigations-2/11_contact_convexity_and_open_books/continuation-notes/CONTINUATION.md).
- **Not done.** No replay of any statement of the session. No Lean. No commit.

## What is left for this branch

The question of this branch is the one its overview states. The review's answer is that it is *reduced* to one statement, the existence of a marked filling, and that the rounds since R08 are controls. Whether to accept that is the lead's decision and the author's. The session proposes one conceptual task and enters it nowhere.

| Task | Type, recommendation and reason | Readiness | Output |
| --- | --- | --- | --- |
| Adjudication of the review, under the next free B identifier of the family | B · Astra/ultra: it judges a change of route | Ready | For each recommendation of the review's Section 6: retain, revise or reject, with a reason and a reopening condition, in the register. If B22 or B23 continues, record first which datum of the frozen member can be computed and how |

Two rules are recommended for any further round here. *Bearing:* a round counts toward the universal route only if it changes the standing of the first unproved implication on an input not known to be standard. *Negative control:* a step proposed for all homotopy spheres is run on the spin of the Poincaré homology sphere and on a homology four-sphere with Higman's group; if it runs on either, the round names the later step expected to fail there. The repository's [list of traps](../AVOID.md) gives the reasons.

## Exact inputs

SHA-256 prefixes of the files as the session left them.

| File | Prefix |
| --- | --- |
| [Review](../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/reviews/claude/REVIEW_02_QUATERNIONIC_ANNULAR_FILLINGS_20261201.md) | `@@SHA(reviews/claude/REVIEW_02_QUATERNIONIC_ANNULAR_FILLINGS_20261201.md)@@` |
| [Research note](../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/notes/claude/RIGID_AND_FLEXIBLE_AT_THE_SECOND_PUNCTURE_20261201.md) | `@@SHA(notes/claude/RIGID_AND_FLEXIBLE_AT_THE_SECOND_PUNCTURE_20261201.md)@@` |
| [Brainstorm note](../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/brainstorm/notes/claude/PATHS_FORWARD_AFTER_THE_QAF_REVIEW_20261201.md) | `@@SHA(brainstorm/notes/claude/PATHS_FORWARD_AFTER_THE_QAF_REVIEW_20261201.md)@@` |
| [Manuscript, main file](../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/quaternionic_annular_fillings.tex) | `@@SHA(manuscript/quaternionic_annular_fillings.tex)@@` |
| [Manuscript, Section 8](../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/rigidity_and_tameness.tex) | `@@SHA(manuscript/rigidity_and_tameness.tex)@@` |
| [Check scripts](../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/reviews/claude/REVIEW_02_QUATERNIONIC_ANNULAR_FILLINGS_20261201_checks/README.md) | `check_r01_native_box.py` `@@SHA(reviews/claude/REVIEW_02_QUATERNIONIC_ANNULAR_FILLINGS_20261201_checks/check_r01_native_box.py)@@`, `check_long_tame_shell.py` `@@SHA(reviews/claude/REVIEW_02_QUATERNIONIC_ANNULAR_FILLINGS_20261201_checks/check_long_tame_shell.py)@@`, `check_puncture_positivity.py` `@@SHA(reviews/claude/REVIEW_02_QUATERNIONIC_ANNULAR_FILLINGS_20261201_checks/check_puncture_positivity.py)@@` |
| [Source receipt](../references/claude/SOURCE_NOTES_QAF_REVIEW_20261201.md) | `@@SHA(ROOT:references/claude/SOURCE_NOTES_QAF_REVIEW_20261201.md)@@` |
| [Canonical bibliography](../references/references.bib), with eleven entries added at its end | `@@SHA(ROOT:references/references.bib)@@` |

## Boundaries

The lead edits this branch only and sends results for other branches as handoffs. Nothing is scheduled to run unattended. No commit: the author commits.

## Pasteable prompt

> You are the research lead of the task family `SP4-QAF` in the smooth-poincare-4d repository, in `papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings`. Read `AGENTS.md`, `AVOID.md`, `INVESTIGATION_SETUP_WORKFLOW.md`, `GPT_RESEARCH_MODEL_WORKFLOW.md`, `REFERENCE_WORKFLOW.md` and `papers/investigations-2/README.md`. Then read this branch's README, overview, plan and register; the handoff `continuation-notes/claude/CONTINUATION_20261201.md`; the review `reviews/claude/REVIEW_02_QUATERNIONIC_ANNULAR_FILLINGS_20261201.md`; the note `notes/claude/RIGID_AND_FLEXIBLE_AT_THE_SECOND_PUNCTURE_20261201.md`; and Section 8 of the manuscript. I activate the family and retain my selected lead model and effort. Bounded gpt-6.2-sol/ultra helpers with disjoint assignments are authorized.
>
> Your first task is conceptual. Adjudicate the review: for each recommendation of its Section 6, retain, revise or reject it in the register, with a reason and a condition that would reopen the matter. The review claims that the member studied since R14 is given only by an existence theorem, and that every universal step so far also holds on integral homology four-spheres with nontrivial fundamental group, where no filling exists. Test both claims against the manuscript before deciding. Do not continue B22 or B23 on the frozen native member unless you first record which datum of that member can be computed and how.
>
> If you accept the review, record the branch's question as reduced, with the review as second reading, leave a closing note, and route the open statement to the parent and to sub-investigations 10 and 11 of the series by handoff. If you reject it, state the step of the universal route that fails on a homology sphere with nontrivial fundamental group, and continue from there. Label every statement as import, project theorem (working, replayed, established only in Lean), certificate or heuristic, keep failed attempts visible, record the model and effort you actually ran with, maintain authentic public chat history as the repository requires, and do not commit.
