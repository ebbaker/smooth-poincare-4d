# Decision program — progress register (`SP4-DEC`)

29 November 2026, America/New_York. Prepared for Edward B. Baker III, at his request, by Claude (Anthropic), model Claude Fable 5.2 (`claude-fable-5-2`), reasoning effort `max`, in a Cowork session. Setup baseline `9f16ccf`. Sole live owner of the task family `SP4-DEC`. [Overview](../../research-overview/claude/OVERVIEW.md) · [Plan](../../research-plan/claude/PLAN.md) · [Continuation note and prompts](../../continuation-notes/claude/CONTINUATION.md). The registers of [`SP4-M2`](../REGISTER.md), [`SP4-LCP`](../../../investigations-2/08_last_circle_proof/research-progress/REGISTER.md), [`SP4-NSV`](../../../investigations-2/08_last_circle_proof/01_named_spheres_and_variants/research-progress/REGISTER.md) and [`SP4-ESD`](../../../investigations-2/09_embedded_surface_disproof/research-progress/REGISTER.md) stay live for their own families and are not copied here. Only the designated lead of this family edits this file.

## State at setup

Not activated. No task has started, no helper has been issued a request, and no round has been executed. The statements S1 to S7 of the overview are proposals of the setup: S1, S2 and S3 are written arguments that no second reader has checked, S4 is a heuristic with one supporting computation, S5 and S6 are consequences and an assessment, and S7 rests on one reading of an import. Everything below that is not marked "inherited" is a proposed state, not a result.

## Contests

| Contest | Proposal | Strongest challenge | First discriminating test | Possible outcomes | State |
| --- | --- | --- | --- | --- | --- |
| K0 · allocation | The frame can reach P4, so the proof track deserves the larger share | A bounded search or an obstruction decides more per unit of work; the proof track has no mechanism for P4 | The first returns of `E01`, `E04`, `E08` | Any allocation; revisited at every milestone | Standing; `B01` not started |
| K1 · enclosing ball | S1: every enclosing sphere of positive action is an end sphere, so Proposition 5.1 of 08 is a reformulation and its Sections 6 to 8 are controls | The selection route of 08 does not pass through such a sphere; a gap in S1 restores the enclosing-ball route | `E01`, an independent replay with the homology-sphere variant | Replayed, then handoff to 08; or a located gap, then S1 corrected and K1 reopened | Seeded; `E01` ready |
| K2 · disc death | S4 and a chamber current that is an embedded disc with a simple end: P3 and P4 | S5: the chain must break on a homology sphere with nontrivial fundamental group, and nothing in it sees the fundamental group; the end type is an obstruction | `E04` (orbit and index table), `E05` (death criterion), `E06` (negative control) | Index does or does not single out the simple end; S4 holds or fails; the two "positive" outcomes cannot both occur unless a third hypothesis fails on the homology sphere | Seeded; `E04`, `E05`, `E06` ready |
| K3 · simple connectivity | Three seeds for P4: circles as handles; a degree-one broken pencil; monodromy of the degree-one family | Each seed restates a classical open problem and adds no move | The first seed computed on the negative control in `E06`, then `B04` | A mechanism with a test under rule 1 of the plan; or an impasse note and the proof track suspended | Seeded; waits for `E06` |
| K4 · lines and shadow | Tame breaking in the control and a shadow filled uniquely by bordered curves | Closed lines chart only the standard part; the shadow inherits K2's fork; the set alone gives at best an embedding of the puncture in $\mathbb R^4$ | `E03` (invariant leaves), then `E07` (one family of lines) | A structure conjecture sent through rule 3; or the mechanism retired at the computed scope | Seeded; `E03` ready |
| K5 · a slice disk | One of the three knots bounds a disk of bounded complexity: D1 to D3 | None is slice: the census, the two resolved instances, and Nakamura's lemma with an inequality for the refined invariant | `E08` (what was searched), `E10` (the inequality), then `E09` | A verified certificate; closure at budget; or a nonsliceness theorem | Seeded; `E08`, `E10` ready; `E09` reserved |

## Predictions recorded at setup

These are the predictions of the setup author, written before any test. The lead adds both sides' predictions for each test before it is executed.

| Test | Prediction | What would count against the setup's own claims |
| --- | --- | --- |
| `E01` | Propositions A, B and C are replayed. The steps most likely to need repair are the use of the original end when the filled manifold is recognised, the applicability of the existence theorem to a $J$ of contact type near the sphere, and the sign of $K$ on the linking sphere. | A gap in the Floer step when the inside is not a ball. |
| `E03` | Leaves through the circle are one arriving leaf and a family of outgoing leaves over an interval, simple at its two ends and double in between; nearby leaves break into one of each. | Further invariant leaves ending on the circle, or families that do not converge. |
| `E04` | The index does not single out the simple end: some orbit set with ends of both signs has the same index. | The simple end is singled out. Then S4 must fail, or a third hypothesis fails on the homology sphere. |
| `E05` | The death criterion holds with no continuous modulus; the delicate step is the Moser argument at the circle, where the form vanishes. | A modulus at the circle or along the collar. |
| `E06` | On the spin of the Poincaré sphere the reduced function is constant on the fixed sphere, where it is extremal, is unbounded near the pole, and has no interior extremum, so the orbit space is built from a ball by one-handles and two-handles in equal number, at least two of each. An invariant pole form therefore has at least four zero circles off the fixed sphere, all untwisted, and its gradient trajectories read off a presentation of the binary icosahedral group. No invariant form has a single circle. | An invariant form with fewer circles, or with none. |
| `E07` | Uncertain. The family of closed lines ends at a configuration with a corner on the circle; whether the remainder is filled uniquely is not predicted. | Non-unique or multiply-ended bordered curves through the base point. |
| `E09` | No disk within the budget. | A band presentation. |
| `E10` | The inequality is not available: the missing property is either the behaviour of the refined invariant under link cobordisms or a sign. | A proof, which would make $K_0$ not slice. |
| `E11` | The enumeration is reproduced at small caps; the move model differs in detail from that of 05 and needs a stated translation. | A discrepancy in the published state counts. |

## Tasks

| Task | Current state | Evidence or exact dependency |
| --- | --- | --- |
| `SP4-DEC-E01` | Ready, unactivated | Review of 08, Section 2; companion note, Sections 1 and 2 |
| `SP4-DEC-E02` | Ready, unactivated | Ten sources with bibliography records, six fixed questions |
| `SP4-DEC-E03` | Ready, unactivated | `check_01_models.py` of the review of 08; S3 |
| `SP4-DEC-E04` | Ready, unactivated | Tube model of the 08 manuscript, Section 5 |
| `SP4-DEC-E05` | Ready, unactivated | S4; uses `E02`, questions 4 and 5, when returned |
| `SP4-DEC-E06` | Ready, unactivated | S3; uses the reduced equation of `E03` when returned |
| `SP4-DEC-E07` | Dependent | After `E03` |
| `SP4-DEC-E08` | Ready, unactivated | Dunfield–Gong, Section 5 and deposit; Kegel–Spreer, Section 6 |
| `SP4-DEC-E09` | Reserved | After `B06` and the author's approval of the budget |
| `SP4-DEC-E10` | Ready, unactivated | Four sources named in the plan |
| `SP4-DEC-E11` | Ready, unactivated | Two public repositories; E17 audit; move conventions of 05 |
| `SP4-DEC-B01` | Standing, not started | First after `E01`, `E04`, `E08` |
| `SP4-DEC-B02` | Dependent | After `E01` |
| `SP4-DEC-B03` | Dependent | After `E04` and `E05`; uses `E06` |
| `SP4-DEC-B04` | Dependent | After `E06`; uses `E02`, `E03` |
| `SP4-DEC-B05` | Dependent | After `E07` |
| `SP4-DEC-B06` | Dependent | After `E08`; the author's budget |
| `SP4-DEC-B07` | Dependent | After `E09` or `E10` |
| `SP4-DEC-B08` | Dependent | After `E11` |
| `SP4-DEC-B09` | Reserved | A milestone that needs it, and the author's decision on a Lean edition |

## Round record

No round has been executed. Each executed round is entered here in this form and is never removed.

> **Identifier and date.** Contest. **Claim and inputs**, with file versions. **Predictions** of both sides, written before the result. **Evidence**, by link. **Surviving scope.** **Decision:** retain, revise, replace or retire. **Next task.** **Reopening condition.** Whether the round bears on an input not known to be standard, or is a control.

## Routes retired or suspended

None by this register. The reviews of 29 November recommend closing the auxiliary-annulus line of 08 and bounding the hand search of 09. Those are recommendations to other registers. Here they become decisions only through `B02` and `B06`, and inside 08 and 09 only by handoff or by the author's activation of this lead for those branches.

## Milestones

None reached. The list is in the overview.

## Questions for the author

1. Which lead runs this family, and is it activated alone or together with 08, 08/01 and 09?
2. What compute budget may `B06` assume for the bounded disk search?
3. May the lead apply the closing rules of the plan inside 08 and 09, or only recommend them by handoff?
4. Is a Lean edition to be opened for the finite claims (`B09`)?

A session continues past these questions with everything that does not depend on the answers.
