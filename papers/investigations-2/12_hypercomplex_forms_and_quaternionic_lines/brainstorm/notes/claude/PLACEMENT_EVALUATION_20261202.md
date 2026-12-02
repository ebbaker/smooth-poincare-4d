# Does the quaternionic formulation merit a sub-investigation, and where does it belong?

2 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session, with no subagents. Repository at `ba6e4e5f` with the session's uncommitted files. This is a B decision of the setup session. It was taken, and written in the session's working notes, before any file of the folder existed, at a time when the class of a puncture had been found and the flat models had not; the later findings did not change it. [Overview](../../../research-overview/OVERVIEW.md) · [Register](../../../research-progress/REGISTER.md)

## The question

After Theorem 1.6 was added to the [master manuscript](../../../../../master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex), the author asked whether "this new way of looking at things", forms with hypercomplex values that represent the twistor fibration, merits an additional sub-investigation of the second series, and whether it belongs beside the others or as a child of one of the two opened on 1 December. He then asked whether the quaternions should be treated as a quaternionic line bundle with the sought form as a section, whether unit quaternions and a principal \(SU(2)\) bundle, or \(SU(2)\times SU(2)\), are the right setting, and pointed to Joyce, Widdows and Atiyah, Hitchin and Singer.

## What already exists

The quaternions are used in four branches, each in a flat chart and with its own notation.

- [08/02](../../../../08_last_circle_proof/02_quaternionic_annular_fillings/README.md): the right Cauchy–Fueter operator for the conjugated coefficient of a real one-form, and the existence of twice-punctured solutions.
- [08](../../../../08_last_circle_proof/README.md), family SP4-DLP: Widdows's projected differential and quaternionic potentials on a marked ball, Appendix E of its manuscript.
- [10](../../../../10_tame_structures_and_punctures/README.md), round R02: the tamed disc of the twistor line, the hypercomplex form of a one-form in a chart, sections of the twistor fibration over a punctured ball, triples.
- [First series, 03](../../../../../investigations-1/03_first_order_twistor/README.md): twistor sections and chiral Weyl curvature; twistor spinors and Dirac Green spinors on the closed manifold. [07/02](../../../../07_counterexample_tests/02_invariants/README.md) and [07/04](../../../../07_counterexample_tests/04_twistor_action/README.md) use spinor data and a twistor action for other purposes.

[01](../../../../01_chiral_transfer_and_pole_forms/README.md) owns the evaluation of the pole forms, their Gram matrix and the sphere map into the twistor sphere. A [handoff of the second master](../../../../../master-2/research-progress/handoffs/TO_POLE_FIXED_END_TRIPLES_20261129.md) of 29 November says that a new controlled estimate or a verified degeneration at a fixed end would justify considering a hypersymplectic child of 01. No such estimate exists today.

## The case against opening anything

1. It is a reformulation. Entry 5 of the [list of traps](../../../../../../AVOID.md) says not to count one as progress, and the series already has several statements equivalent to the conjecture.
2. Every statement the first round found holds on integral homology spheres with nontrivial fundamental group (entry 2). None uses a null-homotopy of a loop.
3. The follow-up tasks of round R02 are already rows of the register of 10 (TAM-B06, TAM-E11, TAM-E12), and a few more rows would cost less than a branch.
4. A branch without a rule under which it closes tends not to close (entry 18).

## The case for

1. Three branches write the same objects in three notations, each tied to a chart. An invariant description has no owner, and each branch would otherwise extend its own.
2. The first round produced statements that are not notation: the class of a puncture, which removes an imported theorem from the proof of Theorem 7.8 of the manuscript of 10 and so from Theorem 1.6 of the master; the existence of flat hyperkähler twice-punctured triples by developing immersions; and an exact account of what conformal rigidity gives at the second puncture and where it stops.
3. What remains are questions that bounded tasks can decide: whether the dictionary and the degree argument survive a reader with the primary sources, whether a flat model gives any bound, whether any statement in this language fails on a control.
4. The author's questions are about bundles of the conformal class over the whole manifold, which is the frame of the master and of 01, and not the frame of 10.

## Where

| Option | For | Against |
| --- | --- | --- |
| Child of 10 | The idea arose in its round R02; its Section 7 is the first text | 10 fixes one almost complex structure and asks which closed forms tame it. This formulation lets the structure range over the twistor sphere and concerns spinors, planes, the pole triple and immersions. The register of 10 would own statements that are not about tame structures, and 01, 02 and 08 would have to look for them two levels down. The setup workflow asks to avoid nesting that the question does not need |
| Child of 11 | None | 11 is a five-dimensional contact frame and does not use the pole forms |
| Child of 01 | 01 owns the pole triple and was named for a hypersymplectic child | The condition named for that child is not met. Half of the material concerns twice-punctured solutions and tame forms, which 01 does not own |
| Child of 08 or 08/02 | The potentials and the Fueter operators live there | Those are two uses among several, and 08/02 is under review |
| Sibling, number 12 | The subject is the frame's bundles; four branches receive handoffs from it; one register, one notation | One more entry at the top level of a series that already has eleven |

**Decision.** A sibling, `12_hypercomplex_forms_and_quaternionic_lines`, task family SP4-HCX. It is small, it is a formulation and says so, and its overview has a closing rule: it closes as a reference for notation unless one of three named kinds of leverage appears. The local theorems of round R02 stay in Section 7 of the manuscript of 10 and in its register, as Section 8 of the 08/02 manuscript stayed where it was when 10 opened. 12 cites them and sends its results back by handoff.

**What would change the decision.** If the author prefers fewer entries at the top level, the folder can become a child of 10 or of 01 by a move, with its relative links adjusted; nothing in its content depends on the position. If the first reading finds the degree argument wrong, the case for the branch weakens to items 1 and 3.

## The bundle questions, in one paragraph each

*A quaternionic line bundle.* A conformal four-manifold has two bundles of quaternion algebras, \(\mathbb H_+=\mathbb R\oplus\Lambda^+\) and \(\mathbb H_-=\mathbb R\oplus\Lambda^-\), acting on the tangent bundle from the two sides, and the tangent bundle is a line over each. A real one-form is a section of the dual line and its hypercomplex form is a quotient of two vectors. But what the series asks of a one-form is not that it be nonzero; it is the inequality \(|d^-A|<|d^+A|\) between its two quaternionic derivatives. The object that must not vanish is a self-dual form, and that is the square \(\psi\mathbf i\bar\psi\) of a section of the spinor bundle \(S^+\), a quaternionic line bundle in the usual sense. The form is closed exactly when \(\psi\) solves a Dirac equation whose connection is computed from \(\psi\). So the formulation is natural and exact. It does not make existence easier, because \(S^+\) is trivial on the punctured manifold and nonvanishing sections exist freely.

*Unit quaternions.* The unit sphere bundle of \(S^+\) is the principal \(SU(2)\) bundle, a unit section is a frame of \(\Lambda^+\), and modulo the circle it is an almost complex structure. The pair for the two chiralities has group \(SU(2)\times SU(2)\), and modulo the two circles it is the bundle of oriented planes, the correspondence space of ambitwistor theory, on which a two-form is a function of a simple kind and taming is positivity on a fibre. The unit part carries the one homotopy invariant, the class of a puncture.

*Joyce, Widdows, and Atiyah, Hitchin and Singer.* On a hyperkähler four-manifold the closed self-dual forms are exactly the functions with imaginary quaternionic values that are q-holomorphic in Joyce's sense, and the twice-punctured manifold is a flat hyperkähler manifold by a developing immersion, so this algebra applies to it literally. In dimension four the two Dolbeault operators of Widdows on one-forms are \(d^+\) and \(d^-\). The twistor space of Atiyah, Hitchin and Singer is integrable only for a class with vanishing self-dual Weyl tensor, so holomorphic arguments stay in flat charts and in the flat model.

The statements and their proofs are in the [draft manuscript](../../../manuscript/quaternionic_lines_and_hypercomplex_forms.tex).
