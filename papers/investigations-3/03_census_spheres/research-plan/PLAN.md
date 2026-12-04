# Research plan — Census spheres

4 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session. Setup baseline `03d016df`. The [overview](../research-overview/OVERVIEW.md) states the frame and the status of each setup statement. The [register](../research-progress/REGISTER.md) alone owns live status.

**Routing.** B tasks are conceptual and go to the lead. E tasks have fixed inputs, method and completion test and go to bounded helpers, as in the [model workflow](../../../../GPT_RESEARCH_MODEL_WORKFLOW.md). A GPT lead uses Astra/ultra and Sol 6.2/ultra; in a Claude session Fable leads and Opus takes E packets. The lead selected by the author takes precedence, and the model and effort actually used are recorded in every return.

**Evidence.** The [working rules](../../README.md#working-rules) of the series apply. Every statement in a return is labelled *import*, *project theorem* (*working*, *replayed*, or *established* when Lean proves it), *certificate* or *heuristic*, and every change of the status of a case goes to the atlas. No source was read beyond an abstract or a search excerpt at setup, so the reading tasks come first.

**Self-play.** Proposer, challenger, lead and independent reader as in the [setup workflow](../../../../INVESTIGATION_SETUP_WORKFLOW.md#open-ended-research-and-self-play). Predictions are written in the register before a result is seen. Every round is closed under the bearing rule of the [series README](../../README.md#working-rules).

## The opening contests

**CEN-K1. Which cases are unresolved?** *Proposer.* The unresolved cases at six pentachora can be named exactly from the published census: their identifiers, their number, and the types the census could not join to the standard one. *Challenger.* The publication may give counts only. Recomputing needs the census software and long runs, and "at most four types" may stand for thousands of triangulations in each type. *Test.* CEN-E01 and CEN-E02. *Outcomes.* A list of named cases with one representative of each type: proceed to CEN-K2. No list at acceptable cost: record what is missing, ask the author before any recomputation, and hold CEN-K2.

**CEN-K2. Does a structure settle an unresolved case?** *Proposer.* Each unresolved type has a representative with a two-sphere whose exterior is recognized by a mechanism of [02](../../02_fibred_two_knot_spheres/README.md), as for \(Q\) at four pentachora. *Challenger.* \(Q\) may be special. The leftovers may be standard spheres at a long distance in moves, with no structure, and looking for surfaces without a reason is entry 35 of the list of traps. A leftover might also be a sphere that is not standard, and then no mechanism will succeed. *Test.* CEN-E03 on how the two-sphere of \(Q\) was found, then CEN-B02 and CEN-E04 on one case. *Outcomes.* A recognized exterior: one status change, and the test repeats on the next type. No structure on the first case: stop, record the case as resisting with what was tried, and do not extend to the other types without a new reason.

**CEN-K3. Certificates for the cleared levels.** *Proposer.* The reported standardness through four pentachora can be turned into certificates checked independently and then in Lean, level by level. *Challenger.* Several hundred paths and one structural proof are a large formal cost for cases already believed standard. The value is the checker. *Test.* CEN-E05: a format agreed with the certificate branch and a pilot at two pentachora. *Outcomes.* A checker and a pilot: request the formal statement. A cost out of proportion: keep the format and stop at the pilot.

## Tasks

| Task and routing | Readiness, input and reason for routing | Deliverable, finite scope, stopping test and escalation |
| --- | --- | --- |
| SP4-CEN-B01 · B, lead | Ready on activation. Conceptual: the frozen claims, the certificate format wanted, and what computation is authorized. | Freeze C1 to C5 as claims with both predictions for each contest. State in the register which tools may be installed and run, where, and with what limits. Issue E01 to E03. |
| SP4-CEN-E01 · E, helper | Ready after B01; run once with ATL-E01 of the atlas, one reading with two outputs. Fixed source: `BurkeBurtonSpreer2024Census` and its published data. | The unresolved cases at six pentachora: identifiers, number, types, one representative of each, and the method that failed to join them. If the data are not published, say exactly what is. Stop at the list. |
| SP4-CEN-E02 · E, helper | Ready after B01. Fixed question: tools. | Which software computes identifiers, moves, simplification and fundamental groups of triangulated four-manifolds; its licence; whether it runs in the environments available to a session. No installation without the authorization recorded by B01. |
| SP4-CEN-E03 · E, helper | Ready after B01. A reading: `FaberMurphy2026CensusSphere` in full, with the reading recorded by 09/02. | Theorem 1.1 with its hypotheses; how the marked two-sphere was found in the triangulation; the exterior; the product; the Cappell–Shaneson identification and the theorem of Gompf it uses. A verdict on the level: reported, imported, or the first step that could not be checked. |
| SP4-CEN-B02 · B, lead | After E01 and E03. Conceptual: the choice of one unresolved case and of the test of CEN-K2, with both predictions. | A decision note and the request for E04. If E01 returned no list, an impasse note and a question for the author. |
| SP4-CEN-E04 · E, helper | After B02 and the authorization of B01. One fixed case and the fixed test of B02. | The result of that test on that case: a two-sphere with a recognized exterior and the handoff to 02, or the record of what was tried. Scope: one case. |
| SP4-CEN-E05 · E, helper | After B01. Fixed inputs: the triangulations with two pentachora that are homotopy spheres. | A certificate format agreed with the certificate branch of the second series, certificates for the pilot level, and an independent check of each. |
| SP4-CEN-E06 · E, handoffs | When a contest has a result. | To the atlas: ledger rows. To 02: an exterior that needs its mechanisms. To 09/02: anything that bears on its comparison. To the formalization program: the statement of the checker. |
| SP4-CEN-B03 · B, lead | After CEN-K1 to CEN-K3. Conceptual: contest review. | Retain, revise, replace or retire each claim at the scope tested; apply the bearing rule; a `CLOSING` or `RESUME` note. |

**Order.** B01 first. E01, E02 and E03 in parallel. E05 may run alongside. Nothing of CEN-K2 runs before CEN-K1 has a list.

**Closing rules.** CEN-K1 closes when the unresolved cases are named or shown not to be obtainable at acceptable cost. CEN-K2 closes after one case. CEN-K3 closes after the pilot. The level at eight pentachora is not opened by this plan.

**Stop.** At an end state named in the [continuation note](../continuation-notes/CONTINUATION.md), or at an author decision. The rows above are the first horizon; the lead adds rows, continuing the numbering, and never reuses an identifier.
