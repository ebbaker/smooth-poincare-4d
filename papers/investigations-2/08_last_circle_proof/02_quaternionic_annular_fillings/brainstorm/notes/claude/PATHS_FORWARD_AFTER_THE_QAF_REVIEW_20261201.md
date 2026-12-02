# Paths forward after the review of 08/02

1 December 2026, America/New_York. Brainstorm note prepared for Edward B. Baker III by Claude (Anthropic, model `claude-fable-5-2`, Cowork session, reasoning effort max as configured, no subagents). It follows the [review of 08/02](../../../reviews/claude/REVIEW_02_QUATERNIONIC_ANNULAR_FILLINGS_20261201.md) and uses the statements proved in the [research note](../../../notes/claude/RIGID_AND_FLEXIBLE_AT_THE_SECOND_PUNCTURE_20261201.md), cited below as N2 to N9 by section. Repository at `9cef4638`. Labels: *import*, *working* (a project statement of this session, unreplayed), *heuristic*, *assessment*, *open*.

The question was which paths are most likely to prove the conjecture. My answer has three parts: what any path must respect (Section 1), a ranking with the first test for each (Section 2), and what I would stop or set aside (Section 3). I did not find a mechanism that uses simple connectivity. I do not think one exists in the files of this branch, and the ranking is organized around producing or refuting one.

## 1. Five constraints on every route

**C1. The line between flexible and rigid (N3, N4, N8; working and import).** For the cobordism between spheres around the two punctures, contact ends that are overtwisted on both sides always exist, and tight on both sides exists exactly on the standard sphere. Mixed ends are impossible. On the open manifold with two punctures everything exists and nothing is controlled. A route that uses only open-manifold flexibility ends where rounds R08 to R48 ended.

**C2. Two negative controls (N2; working).** Every universal step is run on the spin of the Poincaré sphere (finite fundamental group) and on a homology sphere \(Y_H\) with Higman's group (no finite quotient, no linear representation). The second excludes more than the first: finite covers, flat connections with compact group, and character varieties are all blind to \(Y_H\), while Gromov's theorem still forbids a filling there. So the step that uses simple connectivity is not representation-theoretic. What separates a homotopy sphere from \(Y_H\) is that loops bound discs. A mechanism has to turn discs into symplectic or holomorphic information.

**C3. The marking at the end.** A diffeomorphism from the puncture to \(\mathbb R^4\) with no control at infinity does not give the standard sphere. The gap is the four-dimensional Schoenflies problem. The same gap appears at \(q\): a product structure on the twice-punctured manifold, even one given by a Liouville flow, does not recognize \(M\) unless a level sphere is known to bound a ball (N4, remark on cuts). Routes that produce Stein or Liouville structures without control of one coordinate sphere stop one conjecture short. The program's recognition steps keep the end literally, and new routes should too.

**C4. No bounded procedure in terms of the presentation.** Balanced presentations of the trivial group can need enormous trivializations (Bridson, in the bibliography; Lishak and Nabutovsky draw geometric consequences, a pointer from memory that I did not open). A handle-by-handle or cell-by-cell construction with estimates uniform in the size of the input should be expected to fail, and a named certificate may need features much finer than the atlas that states the problem.

**C5. One invariant measure against all of them (N5; working).** Soft methods control the helicity, the action of the volume measure. Recognition needs positivity for every invariant measure of the cut. Any quantity a soft construction can prescribe is of the first kind.

## 2. Routes, ranked

### 2.1 The crux, stated once: where does simple connectivity enter?

This is contest K3 of the [decision program](../../../../../../master-2/research-plan/claude/PLAN.md). The review adds that the question is the same in this branch, in the parent, and in the formulation of Section 2.2 below. I would treat it as one problem with three faces and stop running the three branches as if they were independent.

| Face | Object on every input | Obstruction | What "discs" would have to do |
| --- | --- | --- | --- |
| Pole forms (parent, 08) | closed self-dual form of a metric | zero circles; the last twisted one | the circle bounds an embedded symplectic disc with model collar (K2) |
| Members (this branch) | exact form on the twice-punctured manifold | invariant measures of nonpositive action at every cut | none available: the object is existential |
| Tame structures (new, 2.2) | an explicit almost complex structure standard at infinity | compact complex cycles | the cycle is removed by a change of the structure guided by a null-homotopy |

*Assessment.* The middle row has no handle for the question, which is the reason to close it. The first and third rows are rigid on every input, and both have the feature that the obstruction is a compact object in a contractible manifold.

### 2.2 Tame structures and their obstruction cycles (first choice for this branch)

*Claim (N9; working, from Sullivan's theorem).* For an almost complex structure \(J\) on the puncture, standard at infinity, a marked filling taming \(J\) exists if and only if there is no compact complex cycle, and then the sphere is standard. For fixed \(J\) the taming fillings form a convex set. On a homology sphere with nontrivial group every such \(J\) has a compact complex cycle.

*Why it is better than members.* The primal problem is convex and the dual object is geometric. Each explicit \(J\) has a definite answer, and a failure returns an obstruction \(T_J\) with a support, which says where \(J\) has to change. Nothing is existential.

*First unproved implication.* That on a homotopy sphere the cycles can be removed. This is the conjecture; the route is a reformulation, and it earns its place only through the tests below.

*Negative control.* On \(Y_H\) every removal procedure must fail. A proposed procedure has to say which of its steps uses a null-homotopy.

*First tests.*

1. **The converse of N9.3 (B, then E).** If every compact cycle of \(J\) passes through \(q\), is there a taming exact form on the complement of \(q\), standard at infinity? Proposer: yes, by Hahn–Banach on the open manifold. Challenger: positive currents whose boundary escapes to \(q\) obstruct, so a properness condition is needed. Either answer is useful. A positive one gives twice-punctured solutions whose behavior at \(q\) is carried by cycles through \(q\), a controlled replacement for Theorem 2.2. *My prediction: true with an extra hypothesis on currents with boundary at \(q\).*
2. **A control with a known cycle (E).** On standard \(\mathbb R^4\) choose \(J\) standard outside a ball with an embedded null-homologous holomorphic torus inside. Compute the family of \(J\)-lines through a point at infinity and the set they sweep; record how the area blows up at the frontier and whether the normalized limit is the torus. This calibrates the dichotomy "lines foliate, or a cycle appears" (Gromov's argument; Cattalani's theorem is the published form of one direction). *Prediction: the swept set is the complement of a closed set bounded by lines whose area diverges, and the limit current is supported on the torus.*
3. **The linear program (E, after 2).** On a mesh, taming of a fixed \(J\) by \(dA\) with a margin is a finite linear program in the unknown \(A\), and its dual certificate is a discrete positive cycle that bounds. Run it on the two models of test 2. If it separates them at modest resolution it becomes a certificate format for named inputs: an interval-validated \(A\) is checkable without trusting the solver. *Prediction: it separates them; the cost on a real atlas is the open question (C4).*
4. **Relation to the last circle (B).** For a prepared pole form, an almost complex structure compatible off the circle cannot be continued over it. Smoothing it near the circle loses taming there. *Heuristic:* the chamber current of the parent, capped near the circle, is then a compact complex cycle. If that is right, "the last circle bounds a model disc" and "the last cycle is a removable sphere" are the same statement, and K2 can be attacked in whichever frame has the better tools (Siefring, Wendl and Hutchings for punctured curves; Sullivan and Cattalani for cycles).

### 2.3 The long tame shell as the filling test (supporting)

*Claim (N6; working).* If on a shell around \(q\) the curvature tames a constant complex structure with dilatation \(\Lambda\), and the shell is longer than an explicit function of \(\Lambda\), the ball fills. *Use.* It is the right closing lemma for any construction that controls a complex structure near \(q\), and it replaces the dyadic and Hopf tests. *Next step (E).* The scale-covariant version, with bounds that vary along the shell, and its numerical check.

### 2.4 Finite certificates on named inputs (parallel, owned by 05 and 09)

The native sphere of this branch is conditionally standard ([review of 07](../../../../../07_counterexample_tests/reviews/claude/REVIEW_07_COUNTEREXAMPLE_TESTS_20261128.md), Section 3.4). The decisive task there is still to obtain or reproduce the move sequence from the classical Miller–Schupp presentation to \(\mathrm{AK}(3)\). A Stein diagram is a certificate only for decompositions without three-handles, and for a double it cannot exist: the union of handles of index at most two is simply connected with boundary a connected sum of copies of \(S^1\times S^2\), and a convex symplectic structure on it would make it a boundary sum of copies of \(S^1\times B^3\) (*working*, from Eliashberg's classification of fillings; pointer from memory). A taming certificate (2.2, test 3) has no such restriction.

### 2.5 The disproof side

Unchanged, and owned by 09. The rigid statements of this session give constraints on members but no invariant of \(M\): every constraint holds on the standard sphere for suitable members and fails for others.

## 3. Stop, and set aside

**Stop.** The analysis of the frozen member (B22, B23 and the packets E40, E41). Reopen when a member is constructed with explicit data near the cut, or when a step is found that fails on both controls.

**Set aside, with the reason.**

- *Upgrading a weakly concave cut.* For a contact form \(\alpha\) on the cut with \(\alpha\wedge b>0\), the collar form \(b+d(f\alpha)\) has square \(2f'\,dr\wedge(\alpha\wedge b+f\,\alpha\wedge d\alpha)\). Toward the outside \(f\) increases from zero and the form stays symplectic, which is the standard passage from weak to strong convexity. Toward the inside \(f\) is negative, and the form degenerates when \(|f|\) reaches \(\min\alpha\wedge b/\alpha\wedge d\alpha\), before a contact germ is reached. Weak concavity on one sphere does not give a filling by this method. Tameness on a long shell does (N6).
- *The instanton collar.* For a homotopy sphere, and for \(Y_H\), the compactified charge-one moduli space of a generic metric is a compact five-manifold with boundary the given manifold. This is the one classical place where flat connections matter, and \(Y_H\) has none. Every homology four-sphere bounds a contractible five-manifold anyway (Kervaire), so only "the moduli space is a ball" would help, and nothing forces it. *Heuristic; pointers from memory.*
- *Twistor and definite-connection lifts.* In dimension six the flexible theorem has no restriction on the positive end, so a lift to the twistor space loses the rigidity that dimension four has. A recognition there would have to come from the fibration. I did not re-read investigations 03 and 05 of the first series in this session, so this is a remark for their owners and not an assessment of them.
- *Unique ergodicity.* If the characteristic flow of a cut were uniquely ergodic with positive helicity, N5 would give a contact cut. But a contact sphere has closed orbits, so such a flow cannot have positive helicity. A curiosity, recorded so that it is not tried.

## 4. What I would do first

1. Adopt the two closing rules (bearing; negative control with both examples) in this branch, and record R08 to R48 as controls.
2. Have a second reader replay N2 to N7 and N9, and request the formal statement of N4 with its imports listed.
3. Run test 1 of Section 2.2 as a short B round, then tests 2 and 3 as bounded E packets.
4. Hold a joint contest review with the parent on Section 2.2, test 4, so that K2 and K3 are argued once.
5. Ask 05 for the status of the native sphere before any further "named" work here.

## 5. Added after the first pass

The sections above were written before the two results below. Their predictions are left as written.

**The first test of Section 2.2 has an answer for curves.** I predicted that the converse of N9.3 would hold with an extra hypothesis. For the main case it fails outright. If \(J\) is integrable near \(q\) and a compact holomorphic curve passes through \(q\) as an embedded disk, no closed two-form on the complement of \(q\) tames \(J\) (note, Theorem 10.1 and Corollary 10.3; manuscript, Theorem 8.11; *working*, no import). The reason is a positivity statement: a closed form taming the standard structure on a punctured ball has positive action on every complex line through the puncture. So a second puncture placed on an obstruction curve gives nothing, and the question that remains is the removal of the puncture: does a closed taming form on the complement of a point force one on the whole manifold? If it does, a member can tame a structure that extends over \(q\) only on the standard sphere.

**A sixth route: contact convexity in dimension five.** *Heuristic and proposal; the imports were read at abstract level only.* For a balanced presentation \(P\) of the trivial group the sphere \(\Sigma_P\) is the double of a four-dimensional thickening \(W_P\), and the framings can be chosen so that \(W_P\) is a Stein domain. Then \(W_P\times D^2\) is a contractible subcritical Stein domain, hence the standard six-ball, and its boundary is the standard contact five-sphere with an open book of page \(W_P\) and trivial monodromy. The sphere \(\Sigma_P\) is the boundary of a neighborhood of a page: a convex hypersurface in the standard contact five-sphere whose two halves are copies of the explicit Stein domain \(W_P\). More generally every homotopy four-sphere embeds in the five-sphere (investigation 04) and can be made convex by a small perturbation (Honda and Huang).

- *Negative control.* One step uses simple connectivity, the identification of the ambient manifold. For a balanced presentation of a nontrivial perfect group the same construction gives a homology four-sphere as the boundary of a neighborhood of a page in the contact manifold \(\partial(W\times D^2)\), which has that group as fundamental group and is not the five-sphere. This use is the contact form of a known smooth statement, that the double of the five-dimensional handlebody of \(P\) is the five-sphere, and that statement has not helped in the smooth category. The control spheres also embed in the five-sphere, as boundaries of regular neighborhoods of their presentation complexes, and become convex there by the same perturbation. So convexity in the standard contact five-sphere does not use simple connectivity. A decomposition into two Stein pieces carries no information either, because every closed oriented four-manifold has one (Akbulut and Matveyev; Baykur). A first draft of this paragraph said that the first step fails on the controls; only the page construction does.
- *What the frame offers.* \(\Sigma_P\) is standard exactly when this hypersurface is isotopic to the round one, and a generic isotopy of hypersurfaces is a finite sequence of bypass attachments (Honda and Huang). That is a certificate format for named spheres, in terms of Legendrian diagrams. By the Giroux correspondence in all dimensions (Breen, Honda and Huang) the open books with pages \(W_P\) and \(B^4\) have a common positive stabilization, with monodromies in a symplectic mapping class group, where rigidity theorems exist.
- *First unproved implication.* That the stabilizing handles can be cancelled, which is the five-dimensional handle cancellation in a rigid setting.
- *Deciding test.* The Akbulut–Kirby spheres are known to be standard, while the Andrews–Curtis status of their presentations is open. If a bypass or stabilization certificate for one of them can be written and uses a move that is not an Andrews–Curtis move, the frame sees more than the presentation calculus. If every contact move found is such a move, the frame is retired.

**Where the plan now lives.** At the author's suggestion the forward plan is in two new sub-investigations and not in this branch's overview, plan or register, which are as their lead left them: [10, tame structures and punctures](../../../../../10_tame_structures_and_punctures/README.md) for Sections 2.2 and 2.3 and the removal of the puncture, and [11, contact convexity and open books](../../../../../11_contact_convexity_and_open_books/README.md) for the sixth route.

## Sources

Reading levels are in the [receipt](../../../../../../../references/claude/SOURCE_NOTES_QAF_REVIEW_20261201.md). Used: `Sullivan1976Cycles`, `Cattalani2026Tameness`, `EliashbergMurphy2015Cobordisms`, `McDuff1987Convex`, `Echeverria2020Naturality`, `GeigesZehmisch2013Ball`, `Kervaire1969HomologySpheres`, `Higman1951Group`, `Hillman2002FourManifolds`, `Bridson2015Complexity`, `Gromov1985PseudoHolomorphic`. Siefring, Wendl, Hutchings, Lishak and Nabutovsky, and Eliashberg's filling paper are pointers from memory. For Section 5: `HondaHuang2019Convex`, `BreenHondaHuang2023Giroux`, `Baykur2006Kahler`, `AkbulutMatveyev1998Convex`, `Gompf1998Handlebody`, `Gompf1991Killing`, read at abstract level or cited from memory as the receipt records.
