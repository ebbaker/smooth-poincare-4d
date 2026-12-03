# Smooth Poincaré investigations — series 2

The second series studies the conjecture through a different object from the first. On a homotopy four-sphere $M$ with a conformal class $c$, the map $d^-A\mapsto d^+A$ is an isometry between square-integrable anti-self-dual and self-dual two-forms. Its kernel at a point $p$ is a three-dimensional space of closed self-dual two-forms on $M\setminus p$ with a pole of order four, the *pole forms* of $(M,c,p)$. A pole form without zeros would identify $M$ with $S^4$ through a published theorem. The frame, the conventions and the manuscript are in the [second master](../master-2/README.md). The series was proposed in the note [Alternative frameworks and a proposal for investigations-2](../master/brainstorm/notes/claude/ALTERNATIVE_FRAMEWORKS_AND_INVESTIGATIONS_2_20261127.md) and set up at the author's request on 27 November 2026.

1. [Chiral transfer and pole forms](01_chiral_transfer_and_pole_forms/README.md) owns the foundations: the transform, existence and expansion of the pole forms, recognition from a zero-free form, the pointwise algebra and the first checked family.
2. [Zero circles](02_zero_circles/README.md) computes pole forms on the standard sphere and studies where they vanish. It owns the first gate of the program.
3. [Lines and broken fibrations](03_lines_and_broken_fibrations/README.md) reads the near-symplectic literature for the closed manifold $M\#\mathbb{CP}^2$: pseudoholomorphic curves that bound the zero set, the last circle, and the dictionary with broken Lefschetz fibrations and trisections.
4. [Entropy of embeddings](04_entropy_of_embeddings/README.md) is an independent extrinsic framework: recognition of the standard sphere from an embedding in $\mathbb R^5$ of low Colding–Minicozzi entropy.
5. [Certificates](05_certificates/README.md) collects statements about named homotopy spheres that a finite computation can settle and Lean can check, beginning with the prism family and one balanced presentation, and drafts the ledger of imports and the frame statements for the formal side.
6. [Invariants and candidate spheres](06_invariants_and_candidates/README.md) keeps the other possibility in view: which field-theoretic invariants a known theorem excludes, and whether one that is not excluded can be computed on a named candidate.
7. [Counterexample tests](07_counterexample_tests/README.md) coordinates five children. [Examples](07_counterexample_tests/01_examples/README.md) builds embedded surfaces and standard-ball disk movies. [Invariants](07_counterexample_tests/02_invariants/README.md) compares signed genus and marked pole or spinor data. [Field theory](07_counterexample_tests/03_field_theory/README.md) studies exterior states on a twisted cut. [Twistor action](07_counterexample_tests/04_twistor_action/README.md) studies exactly $J_g^4$ and its spin boundary data. [Weight-element surgeries](07_counterexample_tests/05_weight_element_surgeries/README.md) prepares marked diagrams for the meridian and one length-five pair in $BS(2,3)$. The parent integrates comparisons on the same smooth input.

8. [A proof through the last twisted circle](08_last_circle_proof/README.md) pursues a proof on an arbitrary smooth homotopy sphere. Its [named spheres and variants child](08_last_circle_proof/01_named_spheres_and_variants/README.md) tests smooth recognition and the transport of markings on individual cases, and supplies the disproof investigation with marked inputs. [Quaternionic annular fillings](08_last_circle_proof/02_quaternionic_annular_fillings/README.md) studies extension of the end connection through the original compact interior.
9. [A disproof through embedded surfaces](09_embedded_surface_disproof/README.md) seeks one complete smooth counterexample, beginning with the standard-ball disk for the Dunfield–Gong knot or a strict genus saving in a named coordinate puncture.
10. [Tame structures and punctures](10_tame_structures_and_punctures/README.md) fixes an explicit almost complex structure on the punctured sphere that is standard at infinity. A taming closed form exists exactly when the structure has no compact complex cycle, and the investigation asks whether deleting a second point ever helps and how a structure that is not tame fails.
11. [Contact convexity and open books](11_contact_convexity_and_open_books/README.md) tests a five-dimensional frame: the sphere of a balanced presentation as a convex hypersurface of the standard contact five-sphere, with an explicit Stein domain as each half. It is a proposal whose first tasks are readings.
12. [Hypercomplex forms and quaternionic lines](12_hypercomplex_forms_and_quaternionic_lines/README.md) writes the objects of the frame in the two quaternion algebra bundles of a conformal four-manifold: one-forms and spinors as sections of quaternionic line bundles, two-forms as functions on the bundle of planes, the class of a puncture, and flat hypercomplex models of the twice-punctured sphere. It is a formulation with a closing rule.
13. [Double cobordisms and reflections](13_double_cobordisms_and_reflections/README.md) asks whether straightening a reflection on a six-dimensional cobordism gives a product on its fixed five-dimensional cobordism or recognizes the outer fixed four-sphere. It shares the signed filling with 08/03 and owns the equivariant question. [SP4-DCR register](13_double_cobordisms_and_reflections/research-progress/REGISTER.md)

The [reason for opening 08 and 09](../master-2/brainstorm/notes/01_MOST_PROMISING_ROUTES_TO_SPC4_20261129.md) distinguishes universal recognition, a single exotic example and classification of an individual sphere. Investigations 01–07 supply the constructions, calculations and source readings. The new leads own the arguments connecting those inputs to their respective conclusions.

Investigations 10 and 11 were opened on 1 December 2026, at the author's suggestion, after the [review of 08/02](08_last_circle_proof/02_quaternionic_annular_fillings/reviews/claude/REVIEW_02_QUATERNIONIC_ANNULAR_FILLINGS_20261201.md). They carry the forward plan that review led to, and the overview, plan and register of 08/02 were left unchanged. Neither depends on the pole-form frame for its own question. The repository's [list of traps](../../AVOID.md) records what the review observed.

Investigation 12 was opened on 2 December 2026, after the author asked whether the hypercomplex form of the filling theorem of 10 merits a sub-investigation and where it belongs. Its [placement evaluation](12_hypercomplex_forms_and_quaternionic_lines/brainstorm/notes/claude/PLACEMENT_EVALUATION_20261202.md) chose a sibling over a child of 10 or 11. It works inside the pole-form frame, and its first round ran in the setup session at the author's request.

Investigation 01 comes first. Investigations 02 and 03 depend on its statements and not on its proofs. Investigations 04, 05 and 06 do not depend on the pole-form frame for their own questions. Investigation 05 also collects, for the ledger, the import statements that the other branches read in their sources, and 06 uses handle diagrams produced in 05.

## Three sub-investigations opened 2 December 2026

The [comparative assessment](reviews/GEOMETRIC_TOOLS_FOR_CANCELLATION_AND_SLICING_20261202.md) and [early twistor and descent audit](reviews/EARLY_TOOL_TRANSFER_20261202.md) identify the geometric data each route can use. Each child owns its own plan, register and activation prompt.

| Sub-investigation | First geometric question | Live register |
| --- | --- | --- |
| [08/03 · Smooth handle cancellation](08_last_circle_proof/03_smooth_handle_cancellation/README.md) | Can a framed move remove an actual excess intersection pair in a four-dimensional middle level? | [SP4-SHC](08_last_circle_proof/03_smooth_handle_cancellation/research-progress/REGISTER.md) |
| [09/03 · Marked disk witnesses](09_embedded_surface_disproof/03_marked_disk_witnesses/README.md) | Do a puncture disk and an ordinary-ball obstruction apply to the identical signed boundary knot and gluing? | [Witness register](09_embedded_surface_disproof/03_marked_disk_witnesses/research-progress/REGISTER.md) |
| [12/01 · Integrability on the puncture](12_hypercomplex_forms_and_quaternionic_lines/01_punctured_hypercomplex_integrability/README.md) | Can an actual attachment carry matching integrable triples with a smoothly compactifying conformal class? | [SP4-PHI](12_hypercomplex_forms_and_quaternionic_lines/01_punctured_hypercomplex_integrability/research-progress/REGISTER.md) |

## Working rules

The author stated these on 27 November 2026, and they govern every branch of this series.

- The aim is the smooth four-dimensional Poincaré conjecture itself. A partial result is recorded for what it contributes to that aim and is not shaped for publication.
- There will be no further guidance from specialists in four-manifold topology. Verification does not wait for an outside reader.
- Formal proofs in Lean are the standard for the project's own claims.

Three consequences are used throughout. A published theorem is an *import*: it is read in its primary source before use, stated with its exact hypotheses, and listed once in the ledger of imports that [certificates](05_certificates/README.md) drafts for the formal side. A statement proved in this repository is a *project theorem*: it is *working* when its proof is written, *replayed* when a reader who did not produce it has checked it, and *established* only when Lean proves it from Mathlib, the pinned differential-geometry library and the ledger. A finite computation is a *certificate* when its data can be checked independently of the program that found them. Everything else is a *heuristic* and is labelled as one.

The statement that every homotopy four-sphere carries a zero-free pole form is equivalent to the conjecture. As [AGENTS.md](../../AGENTS.md) requires, it is treated as a reformulation, and nothing in this series counts it as progress on existence.

## How sessions work in this series

Setup activated nothing. A branch is activated by the author with the prompt in its continuation note. The [setup workflow](../../INVESTIGATION_SETUP_WORKFLOW.md), the [model workflow](../../GPT_RESEARCH_MODEL_WORKFLOW.md) and the [reference workflow](../../REFERENCE_WORKFLOW.md) apply, with the following shared conventions.

1. *The assignment is the question.* The author asked on 27 November 2026, for the children of [cut geometry](../investigations-1/08_cut_geometry_and_chirality/README.md), that a session continue to a natural stopping point of the whole sub-investigation and not stop at a breakpoint inside it. That instruction is applied here unless the author says otherwise. Each continuation note divides its question into components and names its end states.
2. *Definite results.* A component has a definite result when the register records one of the following for it: **established** (proved in Lean); **replayed** (a written proof checked by a reader who did not produce it, with its formal statement requested by handoff); **refuted**; **reduced** (to one open statement, with an impasse note that a second reader has checked for missed approaches); or **external** (a named input of another branch, requested by handoff).
3. *The cycle.* Freeze each E packet as a request in `research-progress/handoffs/`, run independent packets in parallel on disjoint files, and integrate each return into the register. At each integration add one dated line to `DRAFT_HISTORY.md` and take the next step in the same session.
4. *Past the first horizon.* The rows of a plan are its first horizon. The lead adds rows to the plan and the register, continuing the numbering of the task family, and never reuses an identifier.
5. *Failures and dependencies.* A failed estimate is recorded for the class actually examined and is followed by the alternative its row names. A dependency on another branch is requested by a handoff named `TO_<receiver>_<subject>_<date>.md`, and work continues on what does not depend on it.
6. *Formal requests.* This series opens no Lean edition by itself. A formal statement is requested from the formalization program by handoff, following the [formalization setup workflow](../../formalization/FORMALIZATION_SETUP_WORKFLOW.md).
7. *Questions for the author* are recorded in the register, and the session continues unless every remaining step depends on the answer.
8. *Interruptions and ends.* A session that is cut off leaves `continuation-notes/RESUME_<date>.md`; at an end state it leaves `continuation-notes/CLOSING_<date>.md`.
9. *Ownership.* A session edits only its own branch. It does not commit; the author commits.

## Relation to the earlier collections

The [first series](../investigations-1/README.md) and the [first master](../master/README.md) study entry into the band of chiral Weyl energy below $8\pi^2$ and recognition there. They are unchanged by this setup. The [initial investigations](../initial-investigations/README.md) defined generalized isothermal coordinates on the correspondence space of a complex four-manifold and found that a chart which is conformal on complete direction fibres forces $W=0$. The pole forms give a chart in Riemannian signature that is linear on the fibres and conformal there only for the round class; [investigation 01](01_chiral_transfer_and_pole_forms/README.md) records the comparison.

Use each task family's sole live register. This index does not duplicate task status. Later investigations of this series follow [the setup workflow](../../INVESTIGATION_SETUP_WORKFLOW.md) and take the next two-digit prefix.

27 November 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session. Setup baseline `b607bd1`.
