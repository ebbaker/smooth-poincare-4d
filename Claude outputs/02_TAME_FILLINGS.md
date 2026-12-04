# Tame fillings: a fixed almost complex structure and its compact cycles

1 December 2026, America/New_York. Second overview of this sub-investigation, for task family **SP4-QTF**. Prepared for Edward B. Baker III by Claude (Anthropic, model `claude-fable-5-2`, Cowork session, reasoning effort max as configured, no subagents), at the author's request to revise the branch after the [review](../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/reviews/claude/REVIEW_02_QUATERNIONIC_ANNULAR_FILLINGS_20261201.md). Baseline `9cef4638`. The [first overview](../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/research-overview/OVERVIEW.md) and the SP4-QAF register keep their content and status. This set was written following the [setup workflow](../INVESTIGATION_SETUP_WORKFLOW.md); it activates nothing. [Plan](02_TAME_FILLINGS-1.md) · [Register](02_TAME_FILLINGS-2.md) · [Superseding handoff for the QTF activation prompt](../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/continuation-notes/claude/CONTINUATION_20261201.md#status-boundary)

## Why a second set

The first set asks for a positive exact curvature with the marked end and leaves the interior free. The free interior gives existence after one more puncture and no control at it. The review found that rounds R08 to R48 study a member given only by an existence theorem, and that every step of the universal route so far holds on integral homology spheres with nontrivial fundamental group, where no filling exists. This set keeps the endpoint and changes the object: the interior is constrained by an explicit almost complex structure, for which the problem is convex and its obstruction is a compact geometric object.

## Objects, conventions and endpoint

\(M\) is a closed, connected, oriented smooth homotopy four-sphere, \(p\in M\) with a positive chart, \(X=M\setminus\{p\}\), and \(\beta_1,\lambda_\infty\) the end data of the first overview, in the same orientation convention (\(\beta_1^2\) positive for the orientation of \(M\)). Everything is smooth and Riemannian in signature; no complex or neutral structure is assumed on \(M\).

- An almost complex structure \(J\) on \(X\), compatible with the orientation, is **standard at infinity** if on an end tail it is the constant complex structure \(J_1\) of the end chart with \(\beta_1(u,J_1v)=\langle u,v\rangle/\sqrt2\), for which \(\beta_1\) is a Kähler form.
- A two-form \(\varphi\) **tames** \(J\) if \(\varphi(v,Jv)>0\) for \(v\ne0\). A **tame filling** of \(J\) is a one-form \(A\) on \(X\) with \(dA\) taming \(J\) and \(dA=\kappa\beta_1\) on an end tail, \(\kappa>0\). After a dilation at infinity it is a marked filling in the sense of the first overview.
- A **complex cycle** of \(J\) is a closed two-current that is positive on every taming form. Closed \(J\)-holomorphic curves and foliation cycles of holomorphic laminations are examples.

**Proof target.**
\[
 \forall M\ \exists J\ \text{standard at infinity on } X \text{ with no nonzero compact complex cycle.}
\]
By Proposition 8.8 of the [manuscript](../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/quaternionic_annular_fillings.tex) (working; imports: Sullivan's theorem and the recognition of the first overview) this holds for \(M\) if and only if \(M\cong S^4\). It is a reformulation, and under the working rules it is not progress on existence. **Disproof target.** Unchanged from the first overview and owned by 09: one specified sphere with a verified distinction. In this frame a disproof would need, on one \(M\), a compact cycle for every \(J\); no finite computation gives that.

## What is inherited and what is new

| Statement | Status |
| --- | --- |
| Recognition from a marked filling (manuscript §1; POLE A2) | Repo, replayed |
| Twice-punctured existence and the filling tests (manuscript §§2–3) | Repo, working with non-author replays |
| Controls on homology spheres; no weakly convex cut; a contact cut is standard; actions of invariant measures (manuscript §8.1–8.2) | Working, this session; transplant of the parent's Proposition 5.1 and of Proposition A of the review of 08; no replay |
| Long tame shell (Proposition 8.5) | Working, this session; numerical check of the construction; no replay |
| Exact Lagrangian tori in the exterior (Proposition 8.7) | Working, this session; no replay |
| Tame filling if and only if no compact cycle; convexity (Proposition 8.8); cycles pass through \(q\) (Proposition 8.10) | Working, this session; no replay |
| Sullivan's theorem; Cattalani's theorem; Echeverria's naturality; McDuff's two theorems; Eliashberg and Murphy | Imports; reading levels in the [receipt](../references/claude/SOURCE_NOTES_QAF_REVIEW_20261201.md) |

Local or conditional inputs that would need a global extension: the long-shell proposition is local at \(q\) and needs a structure \(J\) controlled there; the dichotomy for one \(J\) says nothing about the existence of a good \(J\); the relation between complex cycles and the parent's chamber current is a heuristic.

## The two rules every round must pass

1. **Bearing.** A round counts toward a route only if it changes the standing of the route's first unproved implication on an input not known to be standard. Otherwise it is recorded as a control.
2. **Negative control.** Every step proposed for all homotopy spheres is run on two integral homology spheres: the spin of the Poincaré sphere, and a homology sphere \(Y_H\) whose group is Higman's group. If the step runs on either, it is not the step that proves the conjecture, and the round names the later step expected to fail there. On \(Y_H\) no finite cover and no flat connection with compact group is available, so the failing step must use null-homotopies of loops.

These are rules 1 and 3 of the [decision program](../papers/master-2/research-plan/claude/PLAN.md), with the second control added.

## The unresolved decisions

1. Is there a rigid one-point reduction: for which \(J\) and \(q\) does a taming exact form exist on \(X\setminus\{q\}\)? Necessary: every compact cycle passes through \(q\). Sufficiency is open.
2. How do the \(J\)-lines through a point at infinity fail when \(J\) is not tame, and does a finite linear program detect it at practical resolution?
3. What is the relation between compact complex cycles and the parent's chamber current at the last circle, and in which frame is the removal problem (contest K2 of the decision program) better posed?
4. Where does simple connectivity enter? This is K3 of the decision program. This set does not answer it. It is built so that a proposed answer can be tested on explicit objects and on the two controls.

## Ownership

SP4-QTF owns the tame-structure formulation, its tests and the long-shell lemma. SP4-QAF keeps its register and its results. The [parent](../papers/investigations-2/08_last_circle_proof/research-progress/REGISTER.md) owns the last-circle route, the decision program in `master-2` owns the contests K2 and K3, [certificates](../papers/investigations-2/05_certificates/README.md) owns the status of the native sphere, and 09 owns a closed counterexample. Results for another owner go by handoff.
