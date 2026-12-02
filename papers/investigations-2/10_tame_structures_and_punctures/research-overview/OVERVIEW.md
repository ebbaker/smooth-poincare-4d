# Research overview — Tame structures and punctures

1 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session, with no subagents. Setup baseline `71ed31c1` plus the uncommitted files of the same session in 08/02. Task family **SP4-TAM**. This set follows the [setup workflow](../../../../INVESTIGATION_SETUP_WORKFLOW.md) and activates nothing. [Plan](../research-plan/PLAN.md) · [Register](../research-progress/REGISTER.md) · [Activation prompt](../continuation-notes/CONTINUATION.md)

## Why this investigation

[Sub-investigation 08/02](../../08_last_circle_proof/02_quaternionic_annular_fillings/README.md) asks for a positive exact curvature with the marked end and leaves the interior free. The free interior gives existence after one more puncture and no control at it. Its [review](../../08_last_circle_proof/02_quaternionic_annular_fillings/reviews/claude/REVIEW_02_QUATERNIONIC_ANNULAR_FILLINGS_20261201.md) found that its later rounds study a solution given only by an existence theorem, and that every step of its universal route also holds on integral homology spheres with nontrivial fundamental group, where no filling exists. Here the endpoint is the same and the object changes: the interior is constrained by an explicit almost complex structure. For such a structure the taming forms are a convex set, the obstruction is a compact complex cycle, and each explicit structure has a definite answer.

## Objects, conventions and endpoint

\(M\) is a closed, connected, oriented smooth homotopy four-sphere, \(p\in M\) a point with a positive chart, \(X=M\setminus\{p\}\). The end data \(\beta_1\), \(\lambda_\infty\) and the orientation convention (\(\beta_1^2\) positive for the orientation of \(M\)) are those of Section 1 of the [08/02 manuscript](../../08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/quaternionic_annular_fillings.tex) and of the [second master](../../../master-2/research-overview/OVERVIEW.md). Everything is smooth and Riemannian in signature. No complex or neutral structure is assumed on \(M\).

- An almost complex structure \(J\) on \(X\), compatible with the orientation, is **standard at infinity** if on an end tail it is the constant complex structure \(J_1\) of the end chart with \(\beta_1(u,J_1v)=\langle u,v\rangle/\sqrt2\).
- A two-form \(\varphi\) **tames** \(J\) if \(\varphi(v,Jv)>0\) for \(v\ne0\). A **tame filling** of \(J\) is a one-form \(A\) on \(X\) with \(dA\) taming \(J\) and \(dA=\kappa\beta_1\) on an end tail, \(\kappa>0\). After a dilation at infinity it is a marked filling in the sense of 08/02, so it recognizes \(M\) as the standard sphere.
- A **complex cycle** of \(J\) is a closed two-current that is positive on every taming form. Closed \(J\)-holomorphic curves and foliation cycles of holomorphic laminations are examples.
- For a closed two-form \(\varphi\) taming the standard structure on a punctured ball of \(\mathbb C^2\), with primitive \(\theta\), the **action** of a complex line \(L\) through the puncture at radius \(r\) is \(\mathcal A_L(r)=\oint_{L\cap S_r}\theta\).

**Proof target.**
\[
 \forall M\ \ \exists J\ \text{standard at infinity on } X \text{ with no nonzero compact complex cycle.}
\]
By Proposition 8.8 of the 08/02 manuscript this holds for \(M\) exactly when \(M\cong S^4\). It is a reformulation, and under the [working rules](../../README.md#working-rules) nothing counts it as progress on existence. **Disproof target.** Owned by [09](../../09_embedded_surface_disproof/README.md): one specified sphere with a verified smooth distinction. In this frame a disproof would need a compact cycle for every \(J\) on one \(M\); no finite computation gives that.

## What is inherited and what is new

Statement numbers are those of the 08/02 manuscript; proofs are in its [research note](../../08_last_circle_proof/02_quaternionic_annular_fillings/notes/claude/RIGID_AND_FLEXIBLE_AT_THE_SECOND_PUNCTURE_20261201.md).

| Statement | Status |
| --- | --- |
| Recognition from a marked filling (§1; POLE A2) | Project theorem, replayed |
| The constructions and sufficient tests of 08/02 hold on integral homology spheres; with nontrivial fundamental group no filling exists (Proposition 8.1) | Project theorem, working; no replay |
| No cut is weakly convex; a cut of contact type forces the standard sphere; actions of invariant measures (Proposition 8.2, Theorem 8.3, Corollary 8.4) | Working; two imports taken from secondary statements; no replay |
| A long shell on which the curvature tames a constant structure with bounded dilatation fills the ball (Proposition 8.5, Corollary 8.6) | Working, with a numerical check of the construction; no replay |
| A tame filling exists exactly when there is no compact complex cycle; the tame fillings are a convex set (Proposition 8.8, Corollary 8.9) | Working, from Sullivan's theorem as stated by Cattalani; no replay |
| A closed taming form on the complement of a point forces every compact cycle through that point (Proposition 8.10) | Working; no replay |
| Positivity at a puncture: for a closed form taming the standard structure on a punctured ball, every complex line through the puncture has positive action and finite area (Theorem 8.11, Corollary 8.12) | Working, no import, with a check of the identity used; no replay |
| No closed taming form exists on the complement of a point through which a compact holomorphic curve passes as an embedded disk, when the structure is integrable near the point (Corollary 8.13) | Working; no replay |
| Sullivan's theorem; Cattalani's theorem; Gromov's theorems; the imports of Theorem 8.3 | Imports; reading levels in the [receipt](../../../../references/claude/SOURCE_NOTES_QAF_REVIEW_20261201.md) |

What would need a global extension. The dichotomy for one \(J\) says nothing about the existence of a good \(J\). The positivity theorem is local, for a structure that is flat near the puncture, and concerns lines; the corresponding statement for curves that are only tangent to a line, for other positive currents and for a structure that is not integrable is open. The relation between complex cycles and the chamber current of the last-circle route is a heuristic.

## The two rules every round must pass

1. **Bearing.** A round counts toward a route only if it changes the standing of the route's first unproved implication on an input not known to be standard. Otherwise it is recorded as a control.
2. **Negative control.** Every step proposed for all homotopy spheres is run on two integral homology spheres: the spin of the Poincaré sphere, and a homology sphere whose group is Higman's group. If the step runs on either, it is not the step that proves the conjecture, and the round names the later step expected to fail there. The second control has no finite cover and no flat connection with compact group, so the failing step must use null-homotopies of loops.

These are rules 1 and 3 of the [decision program's plan](../../../master-2/research-plan/claude/PLAN.md) as it was set up on 29 November 2026 (commit `03a96ea`), with the second control added. The current plan of that program words them more weakly. The reasons are collected in the repository's [list of traps](../../../../AVOID.md).

## The unresolved decisions

1. **Removal of a puncture.** If a closed two-form on \(X\setminus\{q\}\) tames a structure that is integrable near \(q\), is there one on \(X\)? Theorem 8.11 is the first estimate. A positive answer says that a twice-punctured solution can tame a structure extending over the second point only on the standard sphere, so the freedom of 08/02 lies entirely in the failure of every tamed structure to extend.
2. **How a non-tame structure fails.** How do the \(J\)-lines through a point at infinity behave when \(J\) has a compact cycle, and does a finite linear program detect the failure at practical resolution?
3. **Removal of the cycle.** What is the relation between compact complex cycles and the chamber current at the last circle, and in which frame is the removal problem better posed? This is held jointly with contests K2 and K3 of the decision program.
4. **Where simple connectivity enters.** This investigation does not answer it. It is built so that a proposed answer can be tested on explicit objects and on the two controls.

## Ownership

SP4-TAM owns the formulation with a fixed almost complex structure, the removal of a puncture, the long-shell lemma and the computations with explicit structures. The statements it inherits stay in the 08/02 manuscript until a lead and the author decide otherwise. The [parent 08](../../08_last_circle_proof/research-progress/REGISTER.md) owns the last-circle route, the decision program in the second master owns the contests K2 and K3, [05](../../05_certificates/README.md) owns the status of named spheres and the ledger of imports, and 09 owns a closed counterexample.

## After the first activated horizon · 2 December 2026

For Edward B. Baker III, with OpenAI Codex assistance, selected lead, exact variant/effort unavailable. The earlier overview records the opening questions. The [closing note](../continuation-notes/CLOSING_20261202.md) gives their dispositions and the native input required to reopen them.

For a smoothly extending fixed \(J\), [relative wall action](../notes/B05_RELATIVE_ACTION_AND_ROTATING_GERM_20261202.md) measures the obstruction: test every normalized positive current annihilating interior exact variations. For a fixed curvature, [E14](../reviews/E14_ROTATING_GERM_20261202.md) exhibits on the standard puncture an explicit obstruction to extending *any* of its tamed fields. The [curved twistor test](../notes/B06_CURVED_TWISTOR_LINE_20261202.md) needs \(W^+=0\) and a tamed integrable orthogonal section. The [line and mesh tests](../reviews/E16_LINES_AND_MESH_20261202.md) distinguish a fitted torus obstruction from a diffuse line limit. These are paper theorems and finite controls. Passing a sufficient test on a native unknown smooth type remains open.

**After R08.** For a fixed smoothly extending \(J\), either a curvature bound \(C/|x|^3\) or a primitive of size \(C/r\) after an exact gauge on every annulus \(r<|x|<2r\) suffices for relative removal with the same \(J\). The single nonintegrable test has negative density on individual planes and nonnegative shell action for every admissible current. Its limit is \(4\Theta_T\). The unknown-type existence premise remains open. [Section 11](../manuscript/removal_of_a_puncture.tex) · [Current continuation](../continuation-notes/AFTER_CRITICAL_SHELL_R08_20261202.md)

**After R09.** The primitive bound is needed only along a sequence of isolated annuli. A fixed current's shell action then has a nonnegative limit through all radii. Its sharp upper bound is twice the product of its density and the lower limit of the scaled gauge infima. Realization on an unknown smooth type remains open. [Theorem 12.1 and proof](../manuscript/removal_of_a_puncture.tex) · [Paper replay and fixed example](../notes/B05_ISOLATED_GOOD_SHELLS_20261202.md)
