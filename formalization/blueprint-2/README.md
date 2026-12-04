# Lean blueprint for the second master manuscript

## Edition 04 · Changing the cut

The master’s §11 gives a local change of decomposition along one framed annulus. The positive three-twist-spun trefoil calibrates the signs. On the odd order-17 prism, both feet of the annulus have winding +1. This constructs a new cut on that same filling. The general construction is a working argument and the named applications have paper replays. The seven M2F-CUT entries cover six proposed formal results, including the general cap-gluing lemma, and the open placement problem on the odd prism. [Chapter](src/cut_changing.tex) · [Formal overview](../investigations-2/research-overview/04_OVERVIEW.md) · [Plan](../investigations-2/research-plan/04_PLAN.md) · [Register](../investigations-2/research-progress/04_REGISTER.md) · [Manuscript §11](../../papers/master-2/manuscript/second_series_results.tex)

The even compressed exterior fails the virtual-cyclicity test. The standard lens-space cable passes the abstract group test and fails the marked-meridian test. Closed recognition still requires a standard placement with a smooth exterior comparison and an extending map in the actual cap coordinates. The cable test entered in the subsequent scientific B03 intake. [Framed operation and named comparisons](../../papers/master-2/notes/M2CUT_TREFOIL_AND_PRISM_20261203.md) · [Marked cable calculation](../../papers/investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/reviews/E89_CABLE_SOURCE_REPLAY.md) · [B03 placement intake](../../papers/master-2/research-progress/03_PROGRESS.md#b03-placement-intake--3-december-2026)

The other §11 comparisons retain their evidence and owners, including the entropy threshold, relative puncture repair, the Miller–Schupp certificate endpoint, the signed genus-two example and the ordinary disk question for the #75 recipient. [Second-series evidence review](../../papers/master-2/reviews/SECOND_SERIES_RESULTS_20261203.md)

## Earlier editions

The signed full-cylinder and compact-core constructions give the written analytic argument on the original marked operator. The checked local Lean results feed the conditional inverse with separate weight gains. The first-cap trial removes complementary energy and leaves zero in the corner interval. [Handoff](../investigations-2/continuation-notes/WHOLE_FORMALIZATION_AFTER_CYLINDER_CORE_CORNER_20261201.md) · [Replay](../investigations-2/reviews/CYLINDER_CORE_CORNER_REPLAY_20261201.md)

The manuscript asks whether each smooth homotopy four-sphere admits one marked pole form that is nonzero on its whole puncture. The first six chapters develop the pole space, marked recognition and tests on particular forms. Two further chapters treat annular fillings and recognition at a second puncture. Edition 03 adds the geometric handle and compact exterior criteria, the signed disk comparison and the sparse-shell and finite-volume criteria for puncture removal. The final question asks for a qualifying member on every smooth homotopy four-sphere. [Master manuscript](../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) · [Formalization investigations](../investigations-2/README.md)

| Edition 03 chapter | Proposed proof owners |
| --- | --- |
| [Relative handles, partial exteriors and fixed chambers](src/handle_recognition.tex) | [17 · Descent](../investigations-2/17_relative_handle_descent/README.md), [18 · One-birth transfer](../investigations-2/18_stabilized_handle_transfer/README.md), [19 · Partial carving](../investigations-2/19_partial_carving_and_presentations/README.md), [20 · Reflected chambers](../investigations-2/20_reflected_doubles_and_fixed_chambers/README.md) |
| [The signed disk and the second-puncture alternative](src/signed_disk_and_sparse_shells.tex) | [05 · Signed sewing and the ordinary disk](../investigations-2/05_signed_surfaces_and_fillings/research-plan/PLAN.md#signed-disk-witnesses), [14 · Sparse-shell repair](../investigations-2/14_tame_puncture_removal/research-plan/02_PLAN.md#removal-on-isolated-shells) and [finite-volume repair](../investigations-2/14_tame_puncture_removal/research-plan/02_PLAN.md#finite-volume-packet-from-master-r04) |

The [03 register](../investigations-2/research-progress/03_REGISTER.md) records the inherited Lean baseline and the status of the 3 December manuscript intakes.

| Chapter source | Principal manuscript entries | Lean proof owner |
| --- | --- | --- |
| [Pole space and marked recognition](src/pole_space.tex) | `eq:transfer`, `eq:pole-space`, `prop:pole`, `prop:recognition-pole`, `cor:equivalence` | [01](../investigations-2/01_pole_space_and_recognition/research-plan/PLAN.md) |
| [Zero circles and enclosing spheres](src/zero_circles.tex) | `thm:last`, `thm:enclosing`, `cor:ball-measures`, relative filling, disk and rim matching, and the closed birth core | [02](../investigations-2/02_zero_circles_and_enclosing_spheres/research-plan/PLAN.md) |
| [Signed estimates and profile A](src/signed_estimates.tex) | `prop:signed`, `eq:exact-error`, `eq:signed`, `prop:marked-profile` | [03](../investigations-2/03_signed_estimates_and_profile/research-plan/PLAN.md) |
| [Marked currents and incidence](src/marked_currents.tex) | `prop:twisted-collar`, `prop:pointed-cap`, `prop:boundary-pencil`, the isolated-link test, `cor:direction-repair`, `thm:shell` and the tapered exterior test | [04](../investigations-2/04_marked_currents_and_incidence/research-plan/PLAN.md) |
| [Signed surfaces and fillings](src/signed_surfaces.tex) | Signed genus/action, conditional non-Stein filling, `prop:move-distance` and its marked placement hypotheses | [05](../investigations-2/05_signed_surfaces_and_fillings/research-plan/PLAN.md) |
| [Boundary action and deformation](src/boundary_action.tex) | `eq:boundary-minimum`, `eq:boundary-action-variation`, the five boundary propositions and the prepared-tube action obstruction | [06](../investigations-2/06_boundary_action_and_deformation/research-plan/PLAN.md) |

The [quaternionic annular fillings chapter](src/quaternionic_fillings.tex) covers the second project in this series. Its five original owners (07–11) share the real curvature of a marked abelian connection. Owner 12 handles characteristic passage and absolute exit action. Owner 13 compares the fixed native exterior with an ordinary ball and tests transport of the same cut. Their manuscript targets enter the graph at setup. The parent owns the reduction and the interface to common marked recognition. [Project plan](../investigations-2/research-plan/02_PLAN.md) · [Numbered register](../investigations-2/research-progress/02_REGISTER.md)

The second-puncture chapter records Master-2 Theorems 1.5–1.6 and Proposition 1.7. Owners 14–16 cover tame removal, twistor sections and definite triples, and closed pole frames. Existing owners 01, 02 and 09 supply the marked cap, contact-cut argument and exterior construction. The chapter gives recognition from a supplied integral-homology filling its own statement. The marked-end gauge, actual compact boundary geometry, integral homology of both inclusions, canonical map from trajectory counts, reversed sphere quotient and conditional relative filling have checked statements and proofs. The negative completion and contact cycles are constructed from finite graded critical and moduli spaces. From the cooriented boundary isotopy Lean extends the positive chart through the original ball. Geometric realization of the counts, overtwisted vanishing, tight-sphere classification and supplied-filling recognition remain external to those Lean proofs. [Chapter source](src/second_puncture.tex) · [Theorem map and owners](../investigations-2/research-overview/02_OVERVIEW.md#the-second-puncture-in-master-2)

## Read and build

A local build produces `print/print.pdf`, `web/index.html` and the interactive graph at `web/dep_graph_document.html`. The source uses Patrick Massot's leanblueprint package, shared print macros and the compiled Lean source-link resolver from the first edition. The two editions write to independent output directories. [Upstream leanblueprint](https://github.com/PatrickMassot/leanblueprint) · [Original blueprint](../blueprint/README.md)

Run `make serve` inside `formalization/blueprint-2/`, or run the following from the repository root.

```sh
make -C formalization/blueprint-2 serve
```

The server uses port 8000 by default. [Open the homepage](http://127.0.0.1:8000/) · [Open the dependency graph](http://127.0.0.1:8000/dep_graph_document.html)

Press Ctrl+C in the server terminal to stop it. If port 8000 is already in use, append `PORT=8001` to the make command and open the URL printed by the server.

The `serve` target builds the web pages if the homepage or graph is missing. On a fresh checkout, first install the shared Python dependencies in `formalization/.venv`. [Local build instructions](../blueprint/README.md#local-builds) · [Pinned Python requirements](../blueprint/requirements.txt)

To build both the PDF and web pages from the repository root, run the following.

```sh
make -C formalization/blueprint-2
```

Add `pdf` or `web` to build just that output. Run the `web` target again after editing the blueprint to refresh the site. It runs `lake build` in the shared package before rendering.

## Updating a theorem

The [register](../investigations-2/research-progress/REGISTER.md) records the exact manuscript and DEC input versions. The [entry file](src/content.tex) includes the chapter sources for all four editions. Give each theorem or external dependency a stable label. Put `\uses` in the statement or proof where the prerequisite is needed. Each chapter plan maps its manuscript entries and blueprint labels to intended Lean declarations. When a declaration exists and has been checked, attach its actual qualified name with `\lean`. Mark statement and proof separately with `\leanok` at their respective verification milestones. The first reviewed milestone marks local pole data and extension, saddle positivity, the Euclidean moments and the abstract finite-net criterion. The second reviewed milestone adds the canonical fibre bridge, fixed-scale Hodge naturality, conditional inversion chirality, marked postcomposition and continuous reflected radial coordinates. The subsequent geometric and conformal milestones check the actual marked growth space, its conformal invariance, positive normal coordinates, and the conformal weight of supplied principal parts. Collar-relative straightening now gives centered clearance for compact competitors. The weighted operator chapter now checks the global physical test completions, the original end metric and volume, the signed negative projection, the first-order coordinate energy estimates, the physical dual weight and a direct exclusion of the full flat open strip. The marked chart now identifies the intrinsic first jet and both coordinate rows of the geometric operator. Equivalent core/end norms on global tests transport its unique bounded extension for every weight. The smooth negative frame identifies the frozen angular pencil and excludes its smooth frequencies in the strip. Coefficients converge on translated patches in every mixed derivative. A cutoff comparison preserves ellipticity. The conditional inverse retains Fredholmness, closed-interval stability and both midpoint tests. The weighted coefficient equivalence, global recognition and genus comparison have separate open proof obligations.

Prepared for Edward B. Baker III, 29 November 2026 (America/New_York), with OpenAI Codex assistance. Exact serving configuration unavailable.

The partition and physical-dual milestone adds the finite core and sphere cutoffs, completed radius isometry, complex partition operator and distributional representatives. Its two midpoint nodes distinguish the harmonic primitive on the puncture from the extension of a negative two-form to the closed manifold. [Derivation and unformalized inputs](../investigations-2/01_pole_space_and_recognition/notes/B02_PARTITION_AND_PHYSICAL_DUAL_20261130.md)

The atlas and Green milestone links the concrete source and target norms, weak Levi–Civita derivative and full physical transpose to the conditional inverse. The two geometric nodes treat harmonic uniqueness on the puncture and the shrinking-ball test at the compact pole. [B02 derivation](../investigations-2/01_pole_space_and_recognition/notes/B02_ATLAS_JETS_AND_GREEN_20261130.md) · [Verification](../investigations-2/numerics/ATLAS_GREEN_VERIFICATION_20261130.md)

The complex Sobolev milestone links the ordinary coordinate energies, Hermitian current of the actual radius-scaled operator, single-weight Fredholm application, closed-segment null comparison and the two midpoint Stokes arguments. [Derivation](../investigations-2/01_pole_space_and_recognition/notes/B02_COMPLEX_SOBOLEV_ADJOINT_20261130.md) · [Verification](../investigations-2/numerics/SOBOLEV_ADJOINT_VERIFICATION_20261130.md)

The scalar transposition milestone proves first weak derivatives on nested chart balls for the scalar of the original mixed adjoint pair. Its smooth representative vanishes almost everywhere under the marked energy hypotheses. The conditional inverse retains the primal, compact, annular, cohomological and two Lockhart–McOwen inputs. [Derivation](../investigations-2/01_pole_space_and_recognition/notes/B02_SCALAR_TRANSPOSITION_20261130.md) · [Verification](../investigations-2/numerics/SCALAR_TRANSPOSITION_VERIFICATION_20261130.md)

The represented primal milestone derives the Euclidean chart equation from compact mixed Green tests and proves that the same lowered one-form has a smooth germ at every real weight. Its inverse application retains compact Hodge regularity, fixed annular estimates, the two smooth de Rham objects and the separate weighted theorems. [Derivation](../investigations-2/01_pole_space_and_recognition/notes/B02_PRIMAL_CHART_SYSTEM_20261130.md) · [Verification](../investigations-2/numerics/PRIMAL_CHART_SYSTEM_VERIFICATION_20261130.md)
