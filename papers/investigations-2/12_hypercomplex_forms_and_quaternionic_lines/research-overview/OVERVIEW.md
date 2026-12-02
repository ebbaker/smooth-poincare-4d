# Research overview — Hypercomplex forms and quaternionic lines

2 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session, with no subagents. Setup baseline `ba6e4e5f` plus the uncommitted files of the same session. Task family **SP4-HCX**. This set follows the [setup workflow](../../../../INVESTIGATION_SETUP_WORKFLOW.md). It activates nothing beyond round R01, which the author asked for. [Plan](../research-plan/PLAN.md) · [Register](../research-progress/REGISTER.md) · [Activation prompt](../continuation-notes/CONTINUATION.md)

## Status after activation

The [B03 review](../continuation-notes/CLOSING_20261202.md) and [R03 derivation](../notes/KERNEL_FIBRES_AND_HIGHER_POLE_PENCIL_20261202.md) give the current mathematical boundary. A quadratic isolated zero can have class zero. Its principal part is available on any integral homology four-sphere flat at the marked pole and gives a uniform end estimate for a full pencil. Global nonvanishing remains open on an unknown smooth type. For the order-four reformulation, the required pole growth and normalized nonzero leading coefficient must accompany the Lee condition. The algebra in a general orthonormal frame and the role of a scalar connection are specified by Proposition 8.8 and the [independent module reading](../research-progress/handoffs/RETURN_E06_QUATERNIONIC_MODULE_20261202.md). The following sections retain the opening rationale and its closing test.

## Why this investigation

The quaternions already appear in three places of the series, each with its own notation and chart: the Cauchy–Fueter operators of [08/02](../../08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/quaternionic_annular_fillings.tex), the quaternionic potentials of Widdows in [Appendix E of the 08 manuscript](../../08_last_circle_proof/manuscript/quaternionic_boundary_potentials.tex), and the forms with hypercomplex values of [Section 7 of the manuscript of 10](../../10_tame_structures_and_punctures/manuscript/removal_of_a_puncture.tex), which is Theorem 1.6 of the [master manuscript](../../../master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex). Each uses a flat chart. The author's questions of 1 and 2 December ask what the invariant objects are. The answer needs the bundles of the whole frame and not the fixed complex structure of 10, which is why this is a sibling and not a child; the [placement evaluation](../brainstorm/notes/claude/PLACEMENT_EVALUATION_20261202.md) gives the reasons and the reasons against opening it at all.

The branch is a formulation. By the [working rules of the series](../../README.md#working-rules) and entry 5 of the [list of traps](../../../../AVOID.md), a reformulation is not progress. It is opened because the first round produced one statement that changes an existing proof, and because it turns three vague hopes into questions that a bounded task can decide. It closes under the rule at the end of this overview.

## Objects, conventions and endpoint

\(M\) is a closed, connected, oriented smooth four-manifold with the integral homology of \(S^4\); the homotopy spheres are the case of interest and the others are the controls. \(p\ne q\) are points of \(M\), \(X=M\setminus\{p\}\), \(V=M\setminus\{p,q\}\), and \(c\) is a conformal class on \(M\). The pole space \(\mathcal H_p(c)\), the end chart at \(p\) and the orientation convention are those of the [second master](../../../master-2/research-overview/OVERVIEW.md). Everything is smooth and in Riemannian signature. No complex, hypercomplex or neutral structure is assumed on \(M\).

- **Algebra bundles.** \(\mathbb H_\pm=\mathbb R\oplus\mathfrak{so}^\pm(TM)\subset\operatorname{End}(TM)\), with \(\operatorname{Im}\mathbb H_\pm\cong\Lambda^\pm\). They commute, and each tangent space is a line over each. \(Z_\pm\) are their spheres of imaginary units: the orthogonal complex structures that induce the orientation, respectively the opposite one.
- **Chirality.** \(\Lambda^+\) is the bundle of self-dual forms for the orientation of \(M\), in which the pole forms lie. In the flat model \(\mathbb H\) with \(\langle v,w\rangle=\operatorname{Re}(v\bar w)\), \(\mathbb H_+\) is left multiplication and \(\mathbb H_-\) right multiplication; \(\omega_u(v,w)=\langle uv,w\rangle\) is self-dual and \(\bar\omega_u(v,w)=\langle vu,w\rangle\) anti-self-dual. This is the convention of Section 7 of the manuscript of 10. Atiyah, Hitchin and Singer use the opposite chirality for the twistor space; every citation of them is translated.
- **Spinors.** \(M\) is spin with one spin structure. \(S^\pm\) are right quaternionic line bundles with group \(Sp(1)=SU(2)\); a vector acts from \(S^-\) to \(S^+\); \(\mathbb H_\pm=\operatorname{End}_{\mathbb H}(S^\pm)\). \(P_\pm\) are their unit sphere bundles, principal \(SU(2)\) bundles, and \(Z_\pm=P_\pm/U(1)\). The Dirac operator on \(S^+\) is \(\bar D_L=\partial_0-\sum e_\ell\partial_\ell\) in the flat model. The first series uses Clifford conventions with \(X\cdot X=-|X|^2\); comparisons with it go through the flat model.
- **Norms.** \(\Lambda^+\) is normed so that the forms \(\omega_u\) are unit, so a self-dual form has \(F\wedge F=2|F|^2dV\). The master normalizes differently; the difference is a constant.
- **The class of a puncture.** For an almost complex structure on a punctured ball that induces the orientation, the degree on a small sphere of the unit spinor that lifts it, an element of \(\pi_3(S^2)=\mathbb Z\).
- **Developing immersion.** An immersion \(V\to\mathbb H\) that equals the end chart on an end tail.

**Proof target.** The target of the series is unchanged: for every homotopy sphere \(M\), some class \(c\) and point \(p\) with a pole form without zeros. In the language of this branch: a nowhere vanishing section \(\psi\) of \(S^+|_X\) with \(D_{b_\psi}\psi=0\) and \(\psi\,\mathbf i\,\bar\psi\in\mathcal H_p(c)\); or a section of \(Z_+|_X\) of class one at \(p\) with closed Lee form and the pole asymptotics; or a developing immersion that extends over \(q\). Each is equivalent to \(M\cong S^4\) and none is counted as progress. **Disproof target.** Owned by [09](../../09_embedded_surface_disproof/README.md). This branch has no finite computation that bears on it.

## Twistor geometry: reality and bundle conditions

The setup workflow asks that complex twistor geometry name its missing Riemannian reality or global bundle conditions before it is used.

1. \(Z_+\to M\) is the twistor space of \((M,c)\) for the chirality above. Its natural almost complex structure is integrable only when the self-dual Weyl tensor of \(c\) vanishes. For a general class on \(M\) it is not, and no holomorphic argument is made on it.
2. Holomorphic arguments are made in two places only: in the twistor space of the flat metric of a chart, an open set of \(\mathbb{CP}^3\), where the metric need not belong to \(c\) (Theorem 7.8 of the manuscript of 10 and Proposition 5.6 of the draft); and for the flat class of a developing immersion, where the twistor space is the pull-back of that of \(\mathbb H\).
3. \(Z_+\times_MZ_-\) is the bundle of oriented two-planes, equivalently of projectivized null cones of \(T_{\mathbb C}M\). It is the correspondence space of ambitwistor theory. Ambitwistor space itself is a space of complex null geodesics of a complexification; it needs a real analytic class and has no real points in Riemannian signature. Only the real bundle of planes is used, with no complex structure on it.
4. Forms with values in the fixed algebra \(\mathbb H\) need a trivialization of \(\mathbb H_+\), an oriented orthonormal frame of \(\Lambda^+\). It exists on \(X\) and not on \(M\), where \(p_1(\Lambda^+)=4\). Statements about such forms are made on \(X\), \(V\) or a chart, and say how they change with the frame.
5. The quaternionic algebra of Joyce applies to hypercomplex manifolds, which are integrable. \(M\) is not one. It applies literally only to the flat model of a developing immersion.

## What is inherited and what is new

Statement numbers of the new part are those of the [draft manuscript](../manuscript/quaternionic_lines_and_hypercomplex_forms.tex).

| Statement | Status |
| --- | --- |
| Pole space, recognition from a pole form without zeros (master, Propositions 1.2 and 1.3) | Project theorems of 01 and the master; status as recorded there |
| Existence of twice-punctured solutions and the frame extension (08/02, Section 2, Theorem 2.2, Proposition 8.1) | Project theorem, working; replay status as recorded in 08/02 |
| The tamed disc, the canonical extension, the twistor-section theorem and the triple theorem (manuscript of 10, Lemma 7.1, Proposition 7.4, Theorems 7.8 and 7.10; master, Theorem 1.6) | Working, round R02 of SP4-TAM; no replay |
| The hypercomplex form of a one-form and its potentials (08 manuscript, Appendix E, after Widdows) | Project statement of SP4-DLP, with a checked reading of Widdows recorded there |
| The dictionary: algebra bundles, quotient of vectors, two derivatives, plane function, spinor lift and the equation \(D_{b_\psi}\psi=0\) (draft, Sections 2 to 4) | Working, R01; identities verified by script; reformulations |
| The class of a puncture: sum formula, classes one and zero at the two punctures, class one when the twistor surface contains the line; the twistor-section theorem without the theorem of McDuff (draft, Section 5) | Working, R01; imports Shiffman (quoted statement), the Pontryagin number of \(\Lambda^+\) (memory) |
| Flat twice-punctured triples by a developing immersion; closed self-dual forms as q-holomorphic functions; the matrix \(E\) and the maximum principle; no minimum principle for \(\det E\) (draft, Section 6) | Working, R01; import: the relative theorem for open invariant relations, as used in 08/02; the last item is a test on examples |
| Bounded dilatation at \(q\) gives a homeomorphism that is smooth off \(q\), and the sphere is standard exactly when one image sphere bounds a smooth ball (draft, Proposition 6.6) | Working, R01; import: Zorich's theorem, read in the abstract. Stops at a Schoenflies problem |
| The kernel-line map of the pole triple (draft, Proposition 7.1) | Working, R01; handed to 01 and 02 |

What would need a global argument. Nothing above constrains the conformal class or the solution. The class of a puncture is the only homotopy invariant of the situation and it vanishes at \(q\) on every homology sphere. The flat model moves all the difficulty into one ball and gives no bound there.

## The two rules every round must pass

1. **Bearing.** A round counts toward a route only if it changes the standing of the route's first unproved implication on an input not known to be standard. Otherwise it is recorded as a control or as a reformulation.
2. **Negative control.** Every step proposed for all homotopy spheres is run on the spin of the Poincaré sphere and on a homology sphere with Higman's group. If it runs on either, it is not the step that proves the conjecture.

These are the rules of [10](../../10_tame_structures_and_punctures/research-overview/OVERVIEW.md) and [11](../../11_contact_convexity_and_open_books/README.md).

## The unresolved decisions

1. **Is the dictionary exact?** Signs, chirality and norms against the primary sources, and Proposition 4.2 for a general metric (contest HCX-K1).
2. **Is the degree argument sound?** It replaces an imported theorem in a proof that the master cites (HCX-K2).
3. **Does a flat model give an estimate?** A bound for the matrix \(E\) on the boundary of the ball for some adapted class, or a reason there is none (HCX-K3).
4. **Does the formulation give leverage at all?** A statement in this language that holds on homotopy spheres and fails on a control for a named reason, or a constraint on the pole space from the multiplication of q-holomorphic functions (HCX-K4). The setup session expects the answer no.

## Closing rule

The branch closes with a `CLOSING` note, and its manuscript stays as a reference for notation, when HCX-E01 to HCX-E03 have returned and the review HCX-B03 finds none of: a bound for \(E\) under a hypothesis that can be checked on some input; a statement that fails on a control for a named reason; a use of the algebra of q-holomorphic functions that restricts the pole space. A second reader checks the closing note for missed approaches, as the series requires for a reduced component.

## Ownership

SP4-HCX owns the formulation in the bundles above, the class of a puncture and the flat hypercomplex models. The statements it inherits stay where they were written. 01 owns the pole forms and their pointwise algebra, 02 the zero circles, 10 the removal theorems and the filling tests of its Section 7, 08 the quaternionic potentials and the last-circle route, 08/02 the twice-punctured solutions, the first series the twistor and Dirac spinors on the closed manifold, 05 the ledger of imports and 09 a closed counterexample.
