# Continuation — Fibred two-knot spheres

4 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session. Setup baseline `03d016df`. The setup session's files are uncommitted. On resumption the [SP4-FTK register](../research-progress/REGISTER.md) has priority. Routing follows the [model workflow](../../../../GPT_RESEARCH_MODEL_WORKFLOW.md): Astra/ultra for the lead and B tasks, bounded `gpt-6.2-sol`/ultra helpers for E tasks; in a Claude session Fable leads and Opus takes E packets. The author's selection takes precedence. Saving this prompt activates nothing.

**Coordination, added 4 December 2026.** The author has since asked that the research of the third series be led from the [third master](../../../master-3/README.md) in one sequence. While that holds this branch is not activated on its own: the launch prompt below is reserved, and the master's [plan](../../../master-3/research-plan/PLAN.md) says when this branch receives material. The author also asked that the tools of the other parts of the repository be used here. The [note on repository tools](../brainstorm/notes/claude/REPOSITORY_TOOLS_20261204.md) lists them task by task with a calibration for each, and its four rules bind a lead of this branch.

## Status boundary

Set up on 4 December 2026 and not activated. The candidate recognition of the opposite prism framings at orders 17 and 11 is a working argument of the review session with machine proofs of its finite statements. It has not been replayed, its literature was read through a summarizing reader, and nothing in it is formalized. The review returned it to the owner of SP4-M2CUT.

## The unresolved question

Within the conjecture, organized as a classification of cases: which homotopy four-spheres obtained by surgery on a section of a mapping torus are standard, class by class, and by which change of the intermediate manifold? The first horizon asks whether the candidate survives a replay, whether it extends to the prism family, and whether the method reaches a class outside it. A result here settles classes. It gives nothing on an arbitrary homotopy sphere.

## Components and end states

(a) The candidate, FTK-K1: *replayed* with two status changes and formal statements requested, or *refuted* at a named identity. (b) The family, FTK-K2: a class *replayed* on a derived diagram with a proved bound, or *restricted* to the checked orders. (c) Beyond the prisms, FTK-K3: a new class opened with its closing rule, or the extension *retired*. The branch closes when (a) to (c) have results.

## Dated routing

| Task | Type, recommendation and reason | Readiness and dependencies | Output |
| --- | --- | --- | --- |
| FTK-B01 | B · Astra/ultra: freezes claims and records the assignment of the replay | Ready, first | Decision in the register; requests |
| FTK-E01 | E · Sol/ultra, a reader who has not seen the scripts: a fixed argument in three parts | After B01 and the author's assignment | First failed identity, or three confirmations |
| FTK-E02 | E · Sol/ultra: one order by a fixed method | After B01 | Marked diagram at order 23 |
| FTK-E03 | E · Sol/ultra: one fixed group statement | After B01 | Proof of the bound, or the first obstruction |
| FTK-E04 | E · Sol/ultra: readings with fixed sources | After B01 | Exact statements with passages; ledger drafts |
| FTK-E05 | E · Sol/ultra: a table over a published list | After E04 | Orbit orbifolds and isotropy of spherical fibres |
| FTK-B02 | B · Astra/ultra: contest review | After the replay, E02 and E03 | Status changes; decision on the family; test of K3 |
| FTK-E06 | E · Sol/ultra: one pair of matrices | After B02 and E04 | One calibration |
| FTK-E07 | E · handoffs | After B02 | To the atlas, the formalization program, SP4-M2CUT and the certificate branch |
| FTK-B03 | B · Astra/ultra | After K3 | Contest review; a `CLOSING` or `RESUME` note |

## Exact inputs

SHA-256 prefixes of the files as the setup session left them.

| File | Prefix |
| --- | --- |
| [Overview](../research-overview/OVERVIEW.md) | `66aa2a747f0d2504` |
| [Plan](../research-plan/PLAN.md) | `aeab7add6c0e860e` |
| [Register](../research-progress/REGISTER.md) | `7bfe72df81e53997` |
| [Sources](../references/README.md) | `ddcbbc6b74d46f82` |
| [Program review](../../../master-2/reviews/claude/PROGRAM_REVIEW_20261203.md) | `d532f9b537522c0e` |

## Finite scope

The replay covers the three parts of Appendix A at orders 17 and 11. The family task covers order 23. The calibration covers one pair of matrices. No search over rings, slopes or matrices is part of the first horizon.

## Launch prompt

> Read AGENTS.md, AVOID.md, the workflow files, papers/investigations-3/README.md and the overview, plan and sole register of papers/investigations-3/02_fibred_two_knot_spheres, then Appendix A and the first addendum of papers/master-2/reviews/claude/PROGRAM_REVIEW_20261203.md. You lead task family SP4-FTK for Edward B. Baker III and are the only writer of its register. Begin with FTK-B01: freeze statements F1 to F7 as claims, write your predictions for FTK-K1 to FTK-K3 before any test, and record my decision on whether the replay of the candidate runs here as FTK-E01 or as SP4-M2CUT-E03; do not run it twice. Issue FTK-E04 at once, and FTK-E01 to FTK-E03 as frozen requests to bounded helpers who have not seen the review's scripts. Integrate each return, send every change of status to the atlas by handoff, and continue through the first horizon and useful in-scope revisions. Use Astra/ultra leadership and bounded gpt-6.2-sol/ultra helpers unless I have selected otherwise. Read every source in its primary text before using it and follow the reference workflow. Put the source, target and an oriented orbit vector on every gluing arrow. Apply the bearing rule at each contest review, keep failed attempts visible, maintain authentic public chat history, do not commit, and finish with an assessed milestone and a `CLOSING` or `RESUME` note. Before FTK-B01, read papers/master-3/README.md and this branch's brainstorm/notes/claude/REPOSITORY_TOOLS_20261204.md; in FTK-B01 record for each E task the repository tool it uses or one sentence saying why none applies, and run each tool first on its calibration.
