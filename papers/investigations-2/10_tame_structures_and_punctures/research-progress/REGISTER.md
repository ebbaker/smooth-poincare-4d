# SP4-TAM · Sole progress register

1 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session, with no subagents. This register tracks task family **SP4-TAM** only. Setup baseline `71ed31c1` plus the uncommitted files of the same session in 08/02. [Overview](../research-overview/OVERVIEW.md) · [Plan and task specifications](../research-plan/PLAN.md) · [Activation prompt](../continuation-notes/CONTINUATION.md)

**Status.** Round R01 ran on 1 December 2026. The author asked the setup session for initial research and a draft manuscript, and that session acted as lead for the round. The choice of a lead for later rounds is the author's, and from then on that lead is the sole writer. Contest TAM-K1 is decided for structures integrable near the point, as a working statement awaiting an independent reading. Round R02 ran the same day on a question of the author and gave the hypercomplex form of the filling test (Section 7 of the manuscript); it is also working and unread. The entries under "Evidence brought to the opening" are working statements without replay.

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
| TAM-K1 · removal of a puncture | A closed form on the complement of \(q\) taming a structure integrable near \(q\) can be replaced by one on \(X\), unchanged away from \(q\) | The part of the form that is not of type \((1,1)\) is controlled only through closedness; a countermodel may exist among such forms | TAM-E02, TAM-B02, TAM-E03 | Proved; proved with a hypothesis; countermodel; undecided at the frozen scope. Prediction: true for circle-invariant forms and after adding an exceptional sphere; the general case uncertain. **R01: proved in general, working; see Rounds** |
| TAM-K2 · failure of a non-tame structure and a finite test | Lines through a point at infinity sweep the complement of a closed set, area diverges at the frontier, the limit current sits on the planted torus; a linear program separates the model from a tame one at modest resolution | The frontier is larger than the cycle, the limit is diffuse, or the program does not scale | TAM-E04, TAM-E05 | Both hold; lines only; neither. Prediction: both hold in the model; scaling to a real atlas unknown |
| TAM-K3 · removal of the cycle (joint with K2 and K3 of the decision program) | One generating cycle, removable by a change of \(J\) near a null-homotopy | False on a homology sphere with Higman's group; the proof must name the step with no analogue there; a second puncture on the cycle does not help (Corollary 8.13) | TAM-B03 | An exact statement failing on both controls for a named reason; an impasse note. Not expected to close in the first horizon |

One prediction of the setup session has already failed and is kept on record. Before Theorem 8.11 was proved, the session predicted that the converse of Proposition 8.10 would hold with an added hypothesis. It fails outright when a cycle through the deleted point is a holomorphic curve.

## Rounds

### R01 · 1 December 2026 · removal of a puncture

- **Owner and settings.** Claude (Anthropic), `claude-fable-5-2`, reasoning effort max as configured, Cowork session, no helpers. Lead for this round at the author's request.
- **Claim and inputs.** TAM-K1 as seeded, on the punctured ball of \(\mathbb C^2\) with the standard structure. Inputs: this family's setup files and Section 8 of the 08/02 manuscript, as left by the setup.
- **Predictions before the result.** Proposer (setup): true for circle-invariant forms and after adding an exceptional sphere, general case uncertain. Challenger: the \((2,0)\) part is not controlled pointwise and may give a countermodel.
- **Result.** Proved in general, with no exceptional sphere: [manuscript](../manuscript/removal_of_a_puncture.tex), Theorem 1.1. The \((1,1)\) part has finite mass; its extension by zero has \(i\partial\bar\partial\omega^0=c\,\delta_0\) with \(c=-i\oint\partial\omega\), which vanishes for a closed form; a regularization is completed by Dolbeault's lemma and corrected by Hartogs' theorem. The challenger's concern is answered: the \((2,0)\) part is determined by the \((1,1)\) part up to a holomorphic function. The proposer's prediction was too cautious.
- **Evidence.** [Manuscript](../manuscript/removal_of_a_puncture.tex) · [record of the round](../notes/claude/REMOVAL_OF_A_PUNCTURE_20261201.md) · [check script](../numerics/claude/check_removal_ingredients.py) and [output](../numerics/claude/run_removal_ingredients.txt) · [source receipt](../../../../references/claude/SOURCE_NOTES_TAM_CVX_FIRST_ROUND_20261201.md). Status: project theorem, *working*. No independent reading.
- **Surviving scope.** Structures integrable near the point, complex dimension two. Also when the dilatation satisfies \(|x|\Lambda(x)\to0\). Open otherwise.
- **Consequences recorded.** Second proof of Theorem 8.11 of the 08/02 manuscript; positivity of the helicity of spheres about the puncture; a filling test at the second puncture with no constant (Theorem 1.3); the one-point reduction (Corollary 6.1), which answers the question at the end of Section 8.6 of the 08/02 manuscript; on a nonstandard input and on both controls taming fails near \(q\) for every solution and chart (Corollary 1.4).
- **Decision.** Retain TAM-K1 in the proved form. TAM-B02 and TAM-E03 are closed by this round and replaced by the replay TAM-E09. Of the auxiliary statements of TAM-E02, integrability of the \((1,1)\) part and regularization of positive forms are proved here; equality of the limits of the actions for almost every line stays open and is no longer needed. What would reverse the decision: a gap found by TAM-E09.
- **Bearing.** The first unproved implication is the existence of a solution that is tame near \(q\) on an input not known to be standard. Its standing did not change. Recorded as a lemma.
- **Negative controls.** The statements run on the spin of the Poincaré sphere and on a homology sphere with Higman's group, where they say that no solution is tame near \(q\). The step expected to fail there is the construction of a tame solution.
- **A flag for the reading task.** The summary of Fino and Tomassini's Proposition 4.4 read in this round claims, for \(n\ge2\), an extension of pluriclosed metrics that agrees near the boundary. The Hopf form contradicts that for \(n=2\). To be checked in the primary text.
- **Next.** TAM-E09, then TAM-B05.

### R02 · 1 December 2026 · the hypercomplex form and the twistor fibration

- **Owner and settings.** Claude (Anthropic), `claude-fable-5-2`, reasoning effort max as configured, Cowork session, no helpers. Lead for this round at the author's request.
- **Claim and inputs.** Opened by a question of the author: does the filling test of R01, as stated in Theorem 1.5 of the master manuscript, have a version with a hypercomplex-valued form that represents the twistor fibration? Inputs: the manuscript of R01; Sections 5 and 8 of the 08/02 manuscript; the appendix on quaternionic potentials of the 08 manuscript; Section 1 of the master manuscript.
- **Predictions before the result.** None were written. The round went from the question to statements. This departs from the format below and is recorded as a defect of the round.
- **Result.** Section 7 of the [manuscript](../manuscript/removal_of_a_puncture.tex). Lemma 7.1: with \(F(v,w)=\langle fv+vg,w\rangle\) for halves \(f,g\in\operatorname{Im}\mathbb H\), one has \(F(v,\mathbf iv)\mathbf i+F(v,\mathbf jv)\mathbf j+F(v,\mathbf kv)\mathbf k=|v|^2f+vg\bar v\), and the constant orthogonal complex structures tamed by \(F\) are those of the open disc of the twistor line with centre \(f/|f|\) and angular radius \(\arccos(|g|/|f|)\), nonempty exactly when \(F\wedge F>0\). Proposition 7.4 and Corollary 7.5: a closed form taming some such structure on a punctured ball has a unique closed extension as a current without mass at the centre, linear in the form and independent of the structure, whose regularizations tame every structure the form tames. Theorem 7.6: three forms are regularized at once. Theorem 7.8: if the curvature of a twice-punctured solution tames any orthogonal complex structure on a punctured ball about \(q\), the structure extends over \(q\), the puncture fills and \(M\cong S^4\). Theorem 7.10: twice-punctured triples with values in \(\operatorname{Im}\mathbb H\) exist on every integral homology sphere; one that satisfies \(\langle u,d\mathbf A(v,uv)\rangle>0\) near \(q\) fills as a triple, and the curvatures of a filling triple are a basis of zero-free pole forms whose sphere map is a global chart of the twistor fibration. Remark 7.2: for the hypercomplex form \(\mathcal A\) of a one-form with quaternionic potential \(\Psi\), \((d\mathcal A)^+=-\tfrac12(\Delta\Psi)\,\Omega\) and \(f=\tfrac12\Delta\operatorname{Im}\Psi\).
- **Evidence.** [Manuscript, Section 7](../manuscript/removal_of_a_puncture.tex) · [record of the round](../notes/claude/HYPERCOMPLEX_FORM_AND_TWISTOR_SECTIONS_20261201.md) · [check script](../numerics/claude/check_hypercomplex_form.py) and [output](../numerics/claude/run_hypercomplex_form.txt) · [source receipt](../../../../references/claude/SOURCE_NOTES_TAM_CVX_FIRST_ROUND_20261201.md). Status: project statements, *working*. No independent reading. Imports: Shiffman's theorem, taken from citations of it; the classical twistor correspondence; Proposition 8.2 of the 08/02 manuscript with its import from McDuff, in the second case of Theorem 7.8; Dolbeault, Hartogs and Newlander–Nirenberg.
- **Failed attempts, kept.** Integrability of a triple near the puncture: positivity does not control the antisymmetric part of the self-dual coefficient matrix. A local exclusion of the case in which the closure of the section contains the twistor line of \(q\): the pull-back of the flat Kähler form by quaternionic inversion is a countermodel on a punctured ball. An ambient plurisubharmonic function for that case: its Levi form on the surface need not be positive.
- **Surviving scope.** Structures orthogonal for the Euclidean metric of a smooth chart, equivalently for a conformally flat metric near \(q\). Triples that satisfy the inequality in one chart.
- **Decision.** Retain. TAM-K1 is unchanged. At the author's request the statements are Theorem 1.6 of the [master manuscript](../../../master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex). What would reverse the decision: a gap found by TAM-E11, or a failure of the import behind Proposition 8.2 of the 08/02 manuscript.
- **Bearing.** The first unproved implication is the existence, on an input not known to be standard, of a solution whose disc bundle contains a holomorphic section near \(q\), or of a triple with the inequality. Its standing did not change. Recorded as a lemma.
- **Negative controls.** The statements run on the spin of the Poincaré sphere and on a homology sphere with Higman's group. Triples exist there. What fails there, for every solution, chart and ball, is the existence of a complex section in the disc bundle and the triple inequality.
- **Next.** TAM-E11 together with TAM-E09, then TAM-B06.

### 2 December 2026 · handoff received from SP4-HCX, no round

By the same session, as setup session of [sub-investigation 12](../../12_hypercomplex_forms_and_quaternionic_lines/README.md). Section 5 of its [draft manuscript](../../12_hypercomplex_forms_and_quaternionic_lines/manuscript/quaternionic_lines_and_hypercomplex_forms.tex) gives a second argument for the second case of Theorem 7.8, by a degree count that uses no symplectic import ([handoff](../../12_hypercomplex_forms_and_quaternionic_lines/research-progress/handoffs/TO_TAM_AND_MASTER2_CLASS_OF_A_PUNCTURE_20261202.md)). One sentence was added to Remark 7.9 of the manuscript and one to its Section 9. The proof of Theorem 7.8 was not changed. TAM-E11 reads both arguments, and the lead decides afterwards whether the second replaces the first. The second argument agrees with the failed attempt recorded in R02: the exclusion is not local, because the count uses the class of the pole. The invariant formulation of Section 7 is continued in SP4-HCX; its local theorems stay here.

## Queue

All readiness presupposes activation by the author. Specifications, scopes and escalation are in the [plan](../research-plan/PLAN.md#tasks).

| ID | State | Assignment |
| --- | --- | --- |
| TAM-B01 | Partly done in R01: the two rules were applied as set up, and TAM-K1 was run. Remaining for the next lead | Confirm or amend the two rules; freeze the predictions of TAM-K2; issue E01, E04, E06, E09 |
| TAM-E01 | Ready after B01 | Replay of Section 8 by a reader who did not write it, with primary reading of the imports |
| TAM-E02 | Two of three settled in R01; the third is optional | Equal limits of the actions for almost every line: open, no longer needed for removal |
| TAM-B02 | Closed by R01 | The statement is Theorem 1.1 of the manuscript |
| TAM-E03 | Closed by R01, pending TAM-E09 | Proof given in the manuscript |
| TAM-E04 | Ready after B01 | Lines for one explicit non-tame \(J\) and one tame comparison |
| TAM-E05 | Reserved for E04 | Linear program at three resolutions, with one interval-validated solution |
| TAM-E06 | Ready after B01 | Scale-covariant long-shell proposition with a check |
| TAM-B03 | Reserved for E01, with the leads of 08 and of the decision program | TAM-K3 in both frames |
| TAM-E07 | Reserved for E01 | Formal-statement requests for Theorems 8.11 and 8.3 |
| TAM-E08 | Ready | Handoff to 05 on the status of the native sphere |
| TAM-B04 | Reserved for the returns of TAM-K1 and TAM-K2 | Contest review and routing |
| TAM-E09 | Ready | Independent reading of the manuscript of R01 by a reader who did not write it, with the primary texts of Fino and Tomassini, Angella and Otiman, and Miyaoka |
| TAM-B05 | Ready after E09 | The case of structures that are not integrable near the point, and what obstructs the extension over \(q\) of the structures tamed by a given solution |
| TAM-E10 | Reserved for E09 | Formal-statement request for Theorem 1.1 of the manuscript, whose only imports are Dolbeault's lemma and Hartogs' theorem |
| TAM-E11 | Ready, with E09 | Independent reading of Section 7 of the manuscript by a reader who did not write it: the estimate of Lemma 7.3, uniqueness and linearity of the canonical extension, both cases of Theorem 7.8, with the second argument for its second case in Section 5 of the draft of sub-investigation 12, and Theorem 7.10(1). Primary texts: Shiffman; Salamon and Viaclovsky, Section 2.6 and Theorem 1.3; McDuff 1991 with Geiges and Zehmisch for Proposition 8.2 of the 08/02 manuscript |
| TAM-B06 | Ready after E11 | The centre section \(f/|f|\) of a solution: whether a bound on its Frobenius defect, in the sense of the first series' investigation of twistor sections, gives a holomorphic section in the disc bundle; and Theorem 7.8 for a metric near \(q\) with vanishing self-dual Weyl tensor |
| TAM-E12 | Ready | Formal-statement request for Lemma 7.1 and the identities of Remark 7.2, which are finite-dimensional algebra and first-order calculus with no import |

## Questions for the author

1. Should the statements this family inherits stay in the 08/02 manuscript, or move to a manuscript of this investigation once they are replayed?
2. Is the linear-program certificate of TAM-K2 wanted as a format for 05 if it validates, given that Lean is the standard for the project's own claims?

Work continues on what does not depend on the answers.

## Recording a round

For each executed round: dated identifier; owners and the model and effort actually used; the exact claim and inputs with versions; both predictions, written before the result; evidence links; the scope that survives; the decision (retain, revise, replace, retire) and what would reverse it; the result of the two rules (bearing; both negative controls); the next task. Failed attempts stay visible. A working or replayed statement goes to the formalization owner by handoff before it can be called established.

## Milestones

Section 8 replayed; TAM-K1 decided (reached in R01 as a working statement; the milestone is complete when TAM-E09 confirms it); the hypercomplex statements of R02 read independently (TAM-E11); the certificate format validated or retired; a statement of TAM-K3 that fails on both controls for a named reason. Each is reported when it occurs and entered in [`DRAFT_HISTORY.md`](../DRAFT_HISTORY.md).
