# Research overview — Contact convexity and open books

**Current scope, 2 December 2026.** The claims below are the original proposal. The [closing assessment](../continuation-notes/CLOSING_20261202.md) gives the revised hypotheses, the independently replayed statements and the decision to retire universal use. The [source index](../references/README.md) records the change from summaries to primary readings.

1 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session, with no subagents. Setup baseline `71ed31c1`. Task family **SP4-CVX**. This set follows the [setup workflow](../../../../INVESTIGATION_SETUP_WORKFLOW.md) and activates nothing. [Plan](../research-plan/PLAN.md) · [Register](../research-progress/REGISTER.md) · [Activation prompt](../continuation-notes/CONTINUATION.md)

## Why this investigation

The [review of 08/02](../../08_last_circle_proof/02_quaternionic_annular_fillings/reviews/claude/REVIEW_02_QUATERNIONIC_ANNULAR_FILLINGS_20261201.md) found that the four-dimensional frames of the series either leave the object existential or pose the problem on an object that exists equally on homology spheres with nontrivial fundamental group, where the conclusion is false. No step of them uses simple connectivity. This investigation tests a frame in which a presentation sphere comes with explicit rigid data and in which one named step uses simple connectivity. The section on that step below says why the use may be too weak to matter. It is a proposal. Its setup session read its imports at abstract level only and rates its chance of bearing on the conjecture as low. The plan is built so that a negative answer is cheap.

## Objects and conventions

Everything is smooth. Orientations and the conventions for named presentations are those of [certificates](../../05_certificates/README.md) and of the [second master](../../../master-2/research-overview/OVERVIEW.md); task CVX-E03 checks the conventions used below against them.

- \(P\) is a balanced presentation of the trivial group, \(H_P\) the five-dimensional handlebody with one zero-handle, a one-handle for each generator and a two-handle for each relator, and \(\Sigma_P=\partial H_P\), a homotopy four-sphere, called here a **presentation sphere**. The framing of each two-handle is a choice in \(\mathbb Z/2\), and the choice does not change \(H_P\) (statement S0 below). Whether every homotopy four-sphere is a presentation sphere is open as far as the setup session knows (from memory). So the certificate target below concerns presentation spheres, and the proof target concerns all homotopy spheres.
- \(W\) is a four-dimensional handlebody with the same handles, the two-handles attached along knots that represent the relators, with any framings. Then \(W\times[-1,1]\) is \(H_P\) by S0, and \(\Sigma_P\) is the double of \(W\).
- A **Stein thickening** \(W_P\) is such a \(W\) whose two-handles are attached along Legendrian knots with framing one less than the Thurston–Bennequin number. One exists for every \(P\).
- \(Q\) is a balanced presentation of a nontrivial perfect group, and \(H_Q\), \(W_Q\) and \(Y_Q=\partial H_Q\) are the same constructions. \(Y_Q\) is an integral homology four-sphere with the group of \(Q\). The two negative controls of the series can be taken of this form: the spin of the Poincaré sphere, and a homology sphere with Higman's group.
- \((S^5,\xi_{\rm std})\) is the boundary of the standard six-ball. An **open book** with page \(W\) and monodromy \(\phi\) is written \(\mathrm{OB}(W,\phi)\).
- A hypersurface in a contact manifold is **convex** if a contact vector field is transverse to it. Its **dividing set** \(\Gamma\) is where that field lies in the contact planes, and its two **halves** \(R_\pm\) are the closures of the components of the complement of \(\Gamma\). A **bypass attachment** is the elementary change of a convex hypersurface in a generic one-parameter family, in the sense of Honda and Huang.

## Statements at setup

| # | Statement | Status |
| --- | --- | --- |
| S0 | For a balanced presentation of a perfect group the handlebody \(H_P\) does not depend on the framings of its two-handles. Reason: changing the trivialization of a one-handle changes the framing of each two-handle by the parity of its exponent sum in that generator, and the matrix of exponent sums is unimodular | Project statement, working, proof sketched. No replay (CVX-E03) |
| S1 | A two-handlebody is Stein when its two-handles are attached along Legendrian knots with framing one less than the Thurston–Bennequin number; Stein fillings of the standard three-sphere are balls | Imports, from memory. To be read (CVX-E02) |
| S2 | For a contractible Stein domain \(W\), the boundary of \(W\times D^2\) is the standard contact five-sphere, with the open book \(\mathrm{OB}(W,\mathrm{id})\). Reason: \(W\times D^2\) is a contractible six-manifold with handles of index at most two, hence the six-ball; its product Stein structure is subcritical; subcritical structures in one formal class are homotopic | Project statement, working, resting on an import cited from memory. No replay (CVX-E02, CVX-E03) |
| S3 | \(\Sigma_P\) is the smoothed boundary of \(W_P\times[-\epsilon,\epsilon]\) in a neighborhood of a page. It is transverse to the contact vector field \(z\partial_z+Z\), with \(Z\) the Liouville field of \(W_P\). So it is a convex hypersurface of \((S^5,\xi_{\rm std})\) with dividing set \(\partial W_P\) and both halves equal to \(W_P\) | Project statement, working, elementary given S2. No replay (CVX-E03) |
| S4 | A closed co-oriented hypersurface in a contact manifold becomes convex after a \(C^0\)-small isotopy. A generic one-parameter family of mutually disjoint hypersurfaces is convex except at finitely many times, each a bypass attachment | Import, abstract level only (CVX-E01) |
| S5 | Every homotopy four-sphere embeds in the five-sphere and is standard exactly when a region it bounds is a ball; with S4 it is a convex hypersurface of \((S^5,\xi_{\rm std})\) after a small isotopy, with Weinstein halves | The embedding is a project statement of investigation 04, replayed there. The rest follows from S4 |
| S6 | If a convex homotopy four-sphere has dividing set diffeomorphic to the three-sphere, it is standard: the induced structure is fillable, hence tight and standard, both halves are Stein fillings of it, hence balls, and two balls glue to the standard sphere | Project statement, working, from imports already used in the series. No replay (CVX-E03) |
| S7 | \(\mathrm{OB}(W_P,\mathrm{id})\) and \(\mathrm{OB}(B^4,\mathrm{id})\) have a common positive stabilization, by the Giroux correspondence in all dimensions | Import, abstract level only (CVX-E02) |
| S8 | Every closed oriented four-manifold is a union of two Stein pieces with isotopic contact structures on the common boundary. So a decomposition into Stein halves carries no information by itself | Import, abstract level only (CVX-E02). This is the negative control |
| S9 | For a balanced presentation \(Q\) of a nontrivial perfect group, \(Y_Q\) embeds in the five-sphere: the presentation complex embeds there by general position, and its regular neighborhood is \(H_Q\) by S0. With S4 it is a convex hypersurface of \((S^5,\xi_{\rm std})\) after a small isotopy | Project statement, working, proof sketched; rests on S4. No replay (CVX-E03) |

**Where simple connectivity enters, and where it does not.** In S2 only. For a presentation \(Q\) of a nontrivial perfect group, the construction of S3 gives \(Y_Q\) as the boundary of a neighborhood of a page in the contact manifold \(\partial(W_Q\times D^2)\). That manifold has the group of \(Q\) as fundamental group. It is not the five-sphere, and S7 gives no comparison with the ball. So the route through open books has no analogue on the controls. Three facts limit what this is worth.

1. S2 is the contact form of a smooth statement that is known and has not helped: the double of \(H_P\) is the five-sphere.
2. By S9 the controls are themselves convex hypersurfaces of the standard contact five-sphere, so convexity there does not use simple connectivity. By S8 the existence of Stein halves does not use it either.
3. What S2 adds is that both complementary regions of \(\Sigma_P\) are neighborhoods of pages. By van Kampen's theorem that property already implies simple connectivity, so it restates the hypothesis in contact terms.

No step after S2 is known to use simple connectivity. Whether the rigid data restrict anything is contest CVX-K2, and whether they help to cancel is CVX-K3. The setup session did not examine whether \(W_Q\) embeds in \((S^5,\xi_{\rm std})\) as a Weinstein hypersurface, which would give \(Y_Q\) a convex structure there with both halves \(W_Q\).

## Endpoint and quantifiers

**Proof target.** Every convex hypersurface of \((S^5,\xi_{\rm std})\) that is a homotopy four-sphere is smoothly isotopic to the round sphere. By S5 this is equivalent to the conjecture. It is a reformulation, and under the [working rules](../../README.md#working-rules) nothing counts it as progress.

**Certificate target, for a named presentation.** A finite sequence of bypass attachments, each realized in \((S^5,\xi_{\rm std})\) and described by Legendrian diagrams, from the convex structure \((W_P,\partial W_P,W_P)\) to \((B^4,S^3,B^4)\). By S4 and S6 such a sequence should exist exactly when \(\Sigma_P\) is standard. Whether it can be found and checked is the practical question.

**Disproof target.** Owned by [09](../../09_embedded_surface_disproof/README.md). This frame offers no invariant: by S2 every presentation sphere sits in the standard contact five-sphere with tight surroundings, standard or not.

**First unproved implication.** Cancellation. A stabilization or a bypass adds handles to the halves, and recognizing the sphere means cancelling them. This is the five-dimensional handle cancellation, with Lagrangian disks and symplectic mapping classes in place of surfaces and diffeomorphisms.

## Why it may fail, stated in advance

1. The rigid calculus may be the smooth isotopy problem with heavier bookkeeping. Convexity is \(C^0\)-generic, so the round sphere itself has arbitrarily complicated convex structures, and tightness may restrict nothing.
2. The imports S4 and S7 may not apply in the form used: the one-parameter theorem concerns families of mutually disjoint hypersurfaces, and an isotopy to the round sphere has to be cut into such families.
3. Certificates may be no easier to find than Andrews–Curtis trivializations.
4. The one step that uses simple connectivity may carry no more than the smooth statement it translates.

The first contests of the [plan](../research-plan/PLAN.md) test 2, then 1 and 3, before any work on cancellation. The rules of [bearing and negative control](../../10_tame_structures_and_punctures/research-overview/OVERVIEW.md#the-two-rules-every-round-must-pass) apply as in investigation 10, and the repository's [list of traps](../../../../AVOID.md) names the patterns this frame is most exposed to: structures that exist on every four-manifold, and stable statements that hold for every homotopy sphere.

## Ownership

SP4-CVX owns the frame, its setup statements and the certificates it may produce. Named presentations and the ledger of imports belong to [05](../../05_certificates/README.md), the embedding lemma to [04](../../04_entropy_of_embeddings/README.md), and the question of where simple connectivity enters, in general, to the decision program of the second master (contest K3).
