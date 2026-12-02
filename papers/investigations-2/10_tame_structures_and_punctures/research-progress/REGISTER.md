# SP4-TAM · Sole progress register

1 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session, with no subagents. This register tracks task family **SP4-TAM** only. Setup baseline `71ed31c1` plus the uncommitted files of the same session in 08/02. [Overview](../research-overview/OVERVIEW.md) · [Plan and task specifications](../research-plan/PLAN.md) · [Activation prompt](../continuation-notes/CONTINUATION.md)

**Status.** Set up, not activated. No round has run. From activation on, the lead selected by the author is the sole writer. Until then nothing below is a result of this family: the entries under "Evidence brought to the opening" were produced in the setup session and are working statements without replay.

## Evidence brought to the opening

Statement numbers are those of the [08/02 manuscript](../../08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/rigidity_and_tameness.tex); proofs are in its [research note](../../08_last_circle_proof/02_quaternionic_annular_fillings/notes/claude/RIGID_AND_FLEXIBLE_AT_THE_SECOND_PUNCTURE_20261201.md).

| Input | Scope and first missing implication |
| --- | --- |
| Proposition 8.1 | Working. The constructions and tests of 08/02 hold on integral homology four-spheres; with nontrivial group no marked filling exists. Missing: a replay |
| Proposition 8.2, Theorem 8.3, Corollary 8.4 | Working. No weakly convex cut; a contact cut is tight and fills; actions of invariant measures. Missing: replay; primary reading of McDuff 1991 and of Kronheimer–Mrowka 39.1.2, which were taken from secondary statements |
| Proposition 8.5, Corollary 8.6 | Working, with a numerical check of the construction on three random forms. Missing: replay; the scale-covariant version |
| Propositions 8.8 and 8.10, Corollary 8.9 | Working, from Sullivan's theorem as stated by Cattalani. Tame filling exactly when there is no compact cycle; convexity; cycles pass through a deleted point. Missing: replay |
| Theorem 8.11, Corollaries 8.12 and 8.13 | Working, with no import and a check of the pointwise identity. Positive action of every complex line through a puncture; finite radial areas; no closed taming form on the complement of a smooth point of a compact holomorphic curve. Missing: replay; the cases of curves tangent to a line in a structure that is not flat, of other currents, and removal itself |
| [Review of 08/02](../../08_last_circle_proof/02_quaternionic_annular_fillings/reviews/claude/REVIEW_02_QUATERNIONIC_ANNULAR_FILLINGS_20261201.md) | Assessment of rounds R01 to R48 of SP4-QAF, and the reason this family was opened |

## Seeded contests

The predictions are those of the setup session. The lead confirms or replaces them in TAM-B01 before any test.

| Contest | Proposer | Strongest challenge | First test | Outcomes and setup prediction |
| --- | --- | --- | --- | --- |
| TAM-K1 · removal of a puncture | A closed form on the complement of \(q\) taming a structure integrable near \(q\) can be replaced by one on \(X\), unchanged away from \(q\) | The part of the form that is not of type \((1,1)\) is controlled only through closedness; a countermodel may exist among such forms | TAM-E02, TAM-B02, TAM-E03 | Proved; proved with a hypothesis; countermodel; undecided at the frozen scope. Prediction: true for circle-invariant forms and after adding an exceptional sphere; the general case uncertain |
| TAM-K2 · failure of a non-tame structure and a finite test | Lines through a point at infinity sweep the complement of a closed set, area diverges at the frontier, the limit current sits on the planted torus; a linear program separates the model from a tame one at modest resolution | The frontier is larger than the cycle, the limit is diffuse, or the program does not scale | TAM-E04, TAM-E05 | Both hold; lines only; neither. Prediction: both hold in the model; scaling to a real atlas unknown |
| TAM-K3 · removal of the cycle (joint with K2 and K3 of the decision program) | One generating cycle, removable by a change of \(J\) near a null-homotopy | False on a homology sphere with Higman's group; the proof must name the step with no analogue there; a second puncture on the cycle does not help (Corollary 8.13) | TAM-B03 | An exact statement failing on both controls for a named reason; an impasse note. Not expected to close in the first horizon |

One prediction of the setup session has already failed and is kept on record. Before Theorem 8.11 was proved, the session predicted that the converse of Proposition 8.10 would hold with an added hypothesis. It fails outright when a cycle through the deleted point is a holomorphic curve.

## Queue

All readiness presupposes activation by the author. Specifications, scopes and escalation are in the [plan](../research-plan/PLAN.md#tasks).

| ID | State | Assignment |
| --- | --- | --- |
| TAM-B01 | Ready, first decision | Adopt or amend the two rules; freeze the predictions of TAM-K1 and TAM-K2; issue E01, E02, E04, E06 |
| TAM-E01 | Ready after B01 | Replay of Section 8 by a reader who did not write it, with primary reading of the imports |
| TAM-E02 | Ready after B01 | Three auxiliary statements for removal: equal limits, integrability of the \((1,1)\) part, regularization of positive forms |
| TAM-B02 | Reserved for E02 | Exact statement of removal |
| TAM-E03 | Reserved for B02 | Proof or countermodel |
| TAM-E04 | Ready after B01 | Lines for one explicit non-tame \(J\) and one tame comparison |
| TAM-E05 | Reserved for E04 | Linear program at three resolutions, with one interval-validated solution |
| TAM-E06 | Ready after B01 | Scale-covariant long-shell proposition with a check |
| TAM-B03 | Reserved for E01, with the leads of 08 and of the decision program | TAM-K3 in both frames |
| TAM-E07 | Reserved for E01 | Formal-statement requests for Theorems 8.11 and 8.3 |
| TAM-E08 | Ready | Handoff to 05 on the status of the native sphere |
| TAM-B04 | Reserved for the returns of TAM-K1 and TAM-K2 | Contest review and routing |

## Questions for the author

1. Should the statements this family inherits stay in the 08/02 manuscript, or move to a manuscript of this investigation once they are replayed?
2. Is the linear-program certificate of TAM-K2 wanted as a format for 05 if it validates, given that Lean is the standard for the project's own claims?

Work continues on what does not depend on the answers.

## Recording a round

For each executed round: dated identifier; owners and the model and effort actually used; the exact claim and inputs with versions; both predictions, written before the result; evidence links; the scope that survives; the decision (retain, revise, replace, retire) and what would reverse it; the result of the two rules (bearing; both negative controls); the next task. Failed attempts stay visible. A working or replayed statement goes to the formalization owner by handoff before it can be called established.

## Milestones

Section 8 replayed; TAM-K1 decided; the certificate format validated or retired; a statement of TAM-K3 that fails on both controls for a named reason. Each is reported when it occurs and entered in [`DRAFT_HISTORY.md`](../DRAFT_HISTORY.md).
