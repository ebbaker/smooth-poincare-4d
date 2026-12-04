# SP4-QTF · Sole progress register for tame fillings

1 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic, model `claude-fable-5-2`, Cowork session, reasoning effort max as configured, no subagents). This register tracks task family **SP4-QTF** only. The [SP4-QAF register](../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/research-progress/REGISTER.md) remains the sole register of its family. Baseline `9cef4638` plus this session's uncommitted files. [Overview](02_TAME_FILLINGS.md) · [Plan and task specifications](02_TAME_FILLINGS-1.md) · [Superseding handoff for the QTF activation prompt](../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/continuation-notes/claude/CONTINUATION_20261201.md#status-boundary)

**Status.** Set up, not activated. No round has run. The lead selected by the author is the sole writer from activation on. Until then nothing below is a result of this family: the entries under "Evidence brought to the opening" were produced in the setup session and are working statements without replay.

## Evidence brought to the opening

| Input | Scope and first missing implication |
| --- | --- |
| Manuscript §8.1, Proposition 8.1 | Working. The constructions and tests of §§2–4 hold on integral homology four-spheres; with nontrivial group no marked filling exists. Missing: a non-author replay. [Note, §2](../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/notes/claude/RIGID_AND_FLEXIBLE_AT_THE_SECOND_PUNCTURE_20261201.md) |
| Manuscript §8.2, Proposition 8.2, Theorem 8.3, Corollary 8.4 | Working, from imports already used by the parent. No weakly convex cut; a contact cut is tight and fills; actions of invariant measures. Missing: replay; primary reading of two imports (McDuff 1991, Kronheimer–Mrowka 39.1.2), which were taken from secondary statements |
| Manuscript §8.3, Proposition 8.5, Corollary 8.6 | Working, with a numerical check of the construction on three random forms. Missing: replay; the scale-covariant version |
| Manuscript §8.4, Proposition 8.7 | Working. Members with an exact Lagrangian torus do not fill at cuts that leave the torus outside. Missing: replay |
| Manuscript §8.5, Propositions 8.8 and 8.10, Corollary 8.9 | Working, from Sullivan's theorem as stated by Cattalani. Tame filling if and only if no compact cycle; convexity; cycles pass through \(q\). Missing: replay; the converse of 8.10 |
| [Review of 08/02](../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/reviews/claude/REVIEW_02_QUATERNIONIC_ANNULAR_FILLINGS_20261201.md) | Assessment of rounds R01 to R48 of SP4-QAF. Its recommendations are entered in that family's register as proposals for its lead |

## Seeded contests

Predictions are those of the setup session and are to be confirmed or replaced by the lead in QTF-B01 before any test.

| Contest | Proposer | Strongest challenge | First test | Outcomes |
| --- | --- | --- | --- | --- |
| QTF-K1 · rigid one-point reduction | If every compact cycle of \(J\) passes through \(q\), an exact taming form standard at infinity exists on \(X\setminus\{q\}\) | A properness hypothesis at \(q\) is needed; positive currents with boundary escaping to \(q\) obstruct | QTF-B02, QTF-E03 | Proved; proved with an added hypothesis; countermodel; undecided at the frozen scope. Setup prediction: true with an added hypothesis |
| QTF-K2 · failure of a non-tame structure and a finite test | Lines through a point at infinity sweep the complement of a closed set, area diverges at the frontier, the limit current sits on the planted torus; a linear program separates the model from a tame one at modest resolution | The frontier is larger than the cycle, the limit is diffuse, or the program does not scale | QTF-E04, QTF-E05 | Both hold; lines only; neither. Setup prediction: both hold in the model; scaling to a real atlas unknown |
| QTF-K3 · removal (joint with K2 and K3 of the decision program) | One generating cycle, removable by a change of \(J\) near a null-homotopy | False on \(Y_H\); the proof must name the step with no analogue there; the type of the cycle may be an obstruction | QTF-B03 | An exact statement failing on both controls for a named reason; an impasse note. Not expected to close in the first horizon |

## Queue

All readiness presupposes activation by the author. Specifications, scopes and escalation are in the [plan](02_TAME_FILLINGS-1.md#tasks).

| ID | State | Assignment |
| --- | --- | --- |
| QTF-B01 | Ready, first decision | Adopt or amend the two rules; freeze the predictions of QTF-K1 and QTF-K2; issue E01, E02, E04, E06 |
| QTF-E01 | Ready after B01 | Non-author replay of Section 8 of the manuscript, with primary reading of the imports where accessible |
| QTF-E02 | Ready after B01 | Negative-control audit of rounds R01 to R48 of SP4-QAF, 48 rows |
| QTF-B02 | Ready after B01 | Exact statement of QTF-K1 |
| QTF-E03 | Reserved for B02 | Proof or countermodel |
| QTF-E04 | Ready after B01 | Lines for one explicit non-tame \(J\) and one tame comparison |
| QTF-E05 | Reserved for E04 | Linear program at three resolutions, with one interval-validated solution |
| QTF-E06 | Ready after B01 | Scale-covariant long-shell proposition with a check |
| QTF-B03 | Reserved for E01, with the lead of 08 | QTF-K3 in both frames |
| QTF-E07 | Reserved for E01 | Formal-statement request for Theorem 8.3 |
| QTF-E08 | Ready | Handoff to 05 on the status of the native sphere |
| QTF-B04 | Reserved for E02 and the returns of QTF-K1, QTF-K2 | Contest review and routing |

## Questions for the author

1. Should SP4-QAF's lines B22 and B23 be closed as the review recommends, or kept open in parallel with this family? The SP4-QAF register records the recommendation as a proposal for its lead.
2. Is the linear-program certificate of QTF-K2 wanted as a format for 05 if it validates, given that Lean is the standard for the project's own claims?

Work continues on what does not depend on the answers.

## Recording a round

For each executed round: dated identifier; owners and the model and effort actually used; the exact claim and inputs with versions; both predictions, written before the result; evidence links; the scope that survives; the decision (retain, revise, replace, retire) and what would reverse it; the result of the two rules (bearing; both negative controls); the next task. Failed attempts stay visible. A working or replayed statement goes to the formalization owner by handoff before it can be called established.

## Milestones

Section 8 replayed; QTF-K1 decided; the certificate format validated or retired; a statement of QTF-K3 that fails on both controls for a named reason. Each is reported when it occurs and entered in [`DRAFT_HISTORY.md`](../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/DRAFT_HISTORY.md).
