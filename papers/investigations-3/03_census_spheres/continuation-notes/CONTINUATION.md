# Continuation — Census spheres

4 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session. Setup baseline `03d016df`. The setup session's files are uncommitted. On resumption the [SP4-CEN register](../research-progress/REGISTER.md) has priority. Routing follows the [model workflow](../../../../GPT_RESEARCH_MODEL_WORKFLOW.md): Astra/ultra for the lead and B tasks, bounded `gpt-6.2-sol`/ultra helpers for E tasks; in a Claude session Fable leads and Opus takes E packets. The author's selection takes precedence. Saving this prompt activates nothing.

**Coordination, added 4 December 2026.** The author has since asked that the research of the third series be led from the [third master](../../../master-3/README.md) in one sequence. While that holds this branch is not activated on its own: the launch prompt below is reserved, and the master's [plan](../../../master-3/research-plan/PLAN.md) says when this branch receives material. The author also asked that the tools of the other parts of the repository be used here. The [note on repository tools](../brainstorm/notes/claude/REPOSITORY_TOOLS_20261204.md) lists them task by task with a calibration for each, and its four rules bind a lead of this branch.

## Status boundary

Set up on 4 December 2026 and not activated. The state of the levels is taken from an abstract and from search excerpts, and from the reference index of 09/02. No software was run. The identifiers of the unresolved cases at six pentachora are unknown here.

## The unresolved question

Within the conjecture, organized as a classification of cases: which triangulated homotopy four-spheres with at most six pentachora are standard, and by what certificate? The first horizon asks whether the unresolved cases can be named, whether a structure settles one of them, and whether the cleared levels can be certified. Clearing a level settles that level and nothing above it.

## Components and end states

(a) The cases, CEN-K1: a *list* with representatives, or an impasse note on the data. (b) A structure, CEN-K2: one case changed to *standard* at the level of its evidence, or one case recorded as *resisting* with what was tried. (c) Certificates, CEN-K3: a checker with a pilot and a formal statement *requested*, or the format alone. The branch closes when (a) to (c) have results.

## Dated routing

| Task | Type, recommendation and reason | Readiness and dependencies | Output |
| --- | --- | --- | --- |
| CEN-B01 | B · Astra/ultra: freezes claims and authorizes computation | Ready, first | Decision in the register; requests |
| CEN-E01 | E · Sol/ultra: one primary reading with data, run once with ATL-E01 | After B01 | The unresolved cases at six pentachora |
| CEN-E02 | E · Sol/ultra: a fixed question about tools | After B01 | A note on software and where it runs |
| CEN-E03 | E · Sol/ultra: one primary reading | After B01 | Statements and a verdict on the level of the proof for \(Q\) |
| CEN-B02 | B · Astra/ultra: the choice of a case and a test | After E01 and E03 | Decision note; request for E04 |
| CEN-E04 | E · Sol/ultra: one case, one fixed test | After B02 | A recognized exterior, or the record of what was tried |
| CEN-E05 | E · Sol/ultra: a pilot on a fixed small level | After B01 | Certificate format and checked certificates |
| CEN-E06 | E · handoffs | When a contest has a result | To the atlas, 02, 09/02 and the formalization program |
| CEN-B03 | B · Astra/ultra | After CEN-K1 to CEN-K3 | Contest review; a `CLOSING` or `RESUME` note |

## Exact inputs

SHA-256 prefixes of the files as the setup session left them.

| File | Prefix |
| --- | --- |
| [Overview](../research-overview/OVERVIEW.md) | `c42d242997630d38` |
| [Plan](../research-plan/PLAN.md) | `97735025f7cd2944` |
| [Register](../research-progress/REGISTER.md) | `b2e3e178dea06f9e` |
| [Sources](../references/README.md) | `8f31447260d0b9a9` |

## Finite scope

The reading tasks stop at the statements and the list. The structural test covers one case. The certificate pilot covers the level at two pentachora. No recomputation of a census level and no level above six is part of the first horizon, and no tool is installed before the lead has recorded the authorization.

## Launch prompt

> Read AGENTS.md, AVOID.md, the workflow files, papers/investigations-3/README.md and the overview, plan and sole register of papers/investigations-3/03_census_spheres, then the reference index of papers/investigations-2/09_embedded_surface_disproof/02_standard_sphere_recognition. You lead task family SP4-CEN for Edward B. Baker III and are the only writer of its register. Begin with CEN-B01: freeze statements C1 to C5 as claims, write your predictions for CEN-K1 to CEN-K3 before any test, and record which tools may be installed and run, where, and with what limits. Issue CEN-E01 to CEN-E03 as frozen requests to bounded helpers, running CEN-E01 once together with ATL-E01 of the atlas. Integrate each return, send every change of status to the atlas by handoff, and continue through the first horizon and useful in-scope revisions. Use Astra/ultra leadership and bounded gpt-6.2-sol/ultra helpers unless I have selected otherwise. Read every source in its primary text before using it and follow the reference workflow. Give a positive reason before any search, record a failed search and a proved obstruction separately, and call a case resisting only with the record of what was tried. Apply the bearing rule at each contest review, maintain authentic public chat history, do not commit, and finish with an assessed milestone and a `CLOSING` or `RESUME` note. Before CEN-B01, read papers/master-3/README.md and this branch's brainstorm/notes/claude/REPOSITORY_TOOLS_20261204.md; in CEN-B01 record for each E task the repository tool it uses or one sentence saying why none applies, and run each tool first on its calibration.
