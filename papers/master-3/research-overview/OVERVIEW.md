# Research overview — Third master

**Historical set 01.** The [set 03 overview](03_OVERVIEW.md) and [sole live progress register](../research-progress/03_PROGRESS.md) continue this family.

4 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session. Setup baseline `03d016df`; the session's files are uncommitted. The [set 01 register](../research-progress/REGISTER.md) records the status at this opening. Evidence words: *import* (a published theorem, at the reading level the [reference index](../references/README.md) gives), *working project theorem* (supported by a written argument, with replay status recorded separately), *certificate* (a finite statement checked by a script), *heuristic*, and *Repo* (a statement of another part of the repository, with its own status).

## 1. Frame and question

The second master and its series were organized by a method. Every change in the status of a named homotopy sphere in the repository came instead from topology, and each had one form: the sphere is the result of surgery on a circle in a four-manifold whose structure is known. The third master takes that form as its object and asks for a classification.

**Question.** Which cases are standard by a theorem, which remain, and what statement would end the classification? The conjecture itself is the statement that every case is standard. The master counts as progress only a change in the status of a case that is not already known to be standard, or a statement about how the classification ends that fails on the two controls of the [list of traps](../../../AVOID.md), entry 2.

## 2. Objects and conventions

All manifolds are smooth, oriented and connected.

- A **host** is a closed four-manifold \(V\) with \(\chi(V)=0\) whose fundamental group is the normal closure of one element. A **weight class** \(\gamma\) is the conjugacy class of such an element, up to inversion.
- A **case** is \((V,\mathfrak s,\gamma)\) with \(\mathfrak s\) one of the two spin structures of \(V\). Its sphere \(\Sigma(V,\mathfrak s,\gamma)\) is the spin surgery on a circle in \(\gamma\). Changing \(\mathfrak s\) is the Gluck twist.
- A **spherical case** is given by a finite subgroup \(G\subset SO(4)\) whose commutator subgroup acts freely on \(S^3\), and a normal generator \(g\) of \(G\); its host is \(S^3\times_GS^1\). It is of **fixed type** if \(g\), multiplied by an element of finite order on a closed one-parameter subgroup of the centralizer of \(G\), has a fixed point, and of **free type** otherwise.
- *Format*, *level*, *class* and the status of a case are as in the [README of the third series](../../investigations-3/README.md). The spherical cases form a format with size \(\lvert G\rvert\) and finite levels. Exhaustivity of its map to smooth sphere types is open.

## 3. What was inherited at setup

| Input | Use | Evidence level |
| --- | --- | --- |
| A closed simply connected smooth four-manifold with a smooth effective circle action is a connected sum of \(S^4\), \(\pm\mathbb{CP}^2\), \(S^2\times S^2\) (Fintushel, Pao, with Perelman; stated as Theorem 3.2 of Galaz-García and Searle) | The only recognition theorem the draft uses | Import; Theorem 3.2 read by an earlier session through a reader, the originals not reopened |
| Hillman's book, §14.1, §14.7, §15.4 | The correspondence between two-knots and weight classes; the list of finite commutator subgroups; the counts of weight orbits | Import; read through a reader on 4 December |
| Montesinos on twins; Baykur and Sunukjian on round handles; Iwase on torus surgery | Prior forms of the results of Section 4 of the manuscript | Attribution; read through a reader in part, Iwase as quoted by Naylor and Schwartz |
| [E39](../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/notes/E39_PRISM_FILLINGS.md), [E70](../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/notes/E70_EQUIVARIANT_SURGERY.md), [E76](../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/reviews/E76_RECOGNITION_TRANSFER.md) and the [section on the even prism closing](../../master/manuscript/claude/even_prism_closing.tex) | The two-stage surgery over the orbit orbifold; standardness of the even closing at order seventeen | Repo; working proof with model replays, diagram not rederived |
| Appendix A of the [program review of 3 December](../../master-2/reviews/claude/PROGRAM_REVIEW_20261203.md) | The candidate for the odd closings at orders seventeen and eleven | Repo; candidate, not replayed |
| Jabłonowski's preprint on order seven | Both closings standard at order seven | Import as a statement; abstract and a partial reading |
| The first master: entry into the positive Yamabe band of chiral Weyl energy below \(8\pi^2\), and recognition there | The entry question, asked on explicit cases | Repo; both halves open |
| The second master: pole forms, and recognition of \(S^4\) from a zero-free one | The pole question, asked on explicit cases | Repo; recognition replayed, existence open |

The [Stage A source crosswalk](../research-progress/handoffs/RETURN_E02.md) and [marked prism replay](../research-progress/handoffs/RETURN_E04.md) give the subsequent reading and replay levels.

## 4. What the first draft adds

All of this is working project theorem unless marked; attributions are in the manuscript.

1. *Section 3.* Cases correspond to two-spheres in homotopy four-spheres; the framing of the surgery is the spin structure of the host.
2. *Section 4.* Rotation: a circle surgery on a torus surgery does not depend on which of two slopes is filled first. Three fillings: the result depends on a class modulo two. Spin form: when the boundary functional is nonzero on the slope lattice, the sphere is the unique spin filling, and every spin Dehn filling along the lattice of the curve is a host. Corollary: the Gluck twist is a torus surgery.
3. *Section 5.* Equivariant surgery on an orbit for both framings; recognition; transverse circles and hosts over the Dehn fillings of the orbit orbifold; the dihedral and cyclic terminal cases; a second circle action after a twist through a singular disk, which serves the other spin structure on slopes with odd longitude coefficient.
4. *Section 6.* Classification of spherical cases: fixed type is standard; the free type consists of the families P, T, I3, I5 and I5′. Machine check at small parameters in the [numerics](../numerics/README.md); it is not an independently checked certificate.
5. *Section 7.* Spherical hosts are conformally flat with positive scalar curvature; every spherical case has a positive Yamabe class; its chiral energy is the energy of the surgery region.
6. *Section 8.* The reduction relation among spherical cases, the descent principle on \(\lvert G\rvert\), and the list of open cases.

## 5. The tools of the earlier programs, and where each acts on a case

The author's instruction of 4 December: the tools built elsewhere in the repository are to be used on the cases, because the calculus of Sections 3 to 6 is close to the literature and the tools are not. Each row names the input a tool needs and the first case on which it has a definite question. The tasks are in Stage B of the [plan](../research-plan/PLAN.md). A tool is run on a case of known answer before it is run on an open one.

| Tool, and where it lives | What it needs | What it returns | First use on cases |
| --- | --- | --- | --- |
| **Two-stage equivariant surgery and orbit presentations.** [E39](../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/notes/E39_PRISM_FILLINGS.md), [E70](../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/notes/E70_EQUIVARIANT_SURGERY.md), [E76](../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/reviews/E76_RECOGNITION_TRANSFER.md) | A diagram of the orbit orbifold with the knot under the section | Orbifold groups of the fillings; a reduction when one is finite with an orbit class | The prism family at every odd order (M3-B02); the first cases of the families T and I (M3-E05). No published treatment of T or I was found |
| **Wirtinger engine from coordinates and the group scripts.** [Numerics of the program review](../../master-2/numerics/claude/program_review_20261203/README.md) | Coordinates of the singular set and of the knot | A presentation with both longitudes, checked against a printed crossing table | Diagrams for \(S^3/G\) built from the quaternion description of Section 6, so that the diagram is derived and not assumed (M3-E05) |
| **Certificate practice and the formal edition.** [Certificates](../../investigations-2/05_certificates/README.md), [E03](../../investigations-2/05_certificates/notes/E03_MARKED_SWEEP.md), [formal edition](../../../formalization/investigations-2/README.md) | A finite statement with its data | An independently checked certificate, then a Lean statement | The table of Theorem 6.4 for each family at small parameters; the terminal lemmas (M3-E03) |
| **Chiral Weyl energy: entry and recognition.** [First master](../../master/README.md), [entry](../../investigations-1/07_positive_subcritical_entry/README.md), [attainment](../../investigations-1/06_bour_flow_and_fixed_type_attainment/README.md) | A positive Yamabe class on the sphere | Its chiral energy against the threshold \(8\pi^2\) | The surgery metrics of Section 7: energy of the surgery region on a fixed-type case as calibration, then on the prism at order seventeen (M3-E06). The earlier entry trials had no explicit conformally flat exterior |
| **Pole forms and zero circles.** [Second master](../../master-2/README.md), [pole forms](../../investigations-2/01_chiral_transfer_and_pole_forms/README.md), [zero circles](../../investigations-2/02_zero_circles/README.md) | A conformal class and a point | The pole space; the zero circles of its members | The conformal classes of Section 7 with the circle symmetry of a fixed-type case; whether the zero set can be kept in the surgery region (M3-E07) |
| **Slide enumeration, Andrews–Curtis moves, handle presentations.** [Collar deformation and surgery](../../investigations-1/05_collar_deformation_and_surgery/README.md), [Andrews–Curtis](../../investigations-2/14_andrews_curtis_and_handle_presentations/README.md), [geometric handle moves](../../investigations-2/15_geometric_handle_moves/README.md), [formal handle descent](../../../formalization/investigations-2/17_relative_handle_descent/README.md) | A handle decomposition or a balanced presentation | Trivializations, or their absence within a bound | The presentation \(\langle K,t\mid t\,\text{acts as}\,g,\ t\rangle\) read from a spherical case, as a family of balanced presentations of the trivial group with a geometric origin (M3-E08) |
| **Annulus exchange, compressed-cut and PHI obstructions.** [Local transfer review](../../master-2/reviews/M2CUT_LOCAL_TRANSFER_20261203.md) | A fixed torus or cut in a host | What a change of cut on that torus cannot do | Comparison with the three fillings of Section 4, which say exactly what a fixed torus can do (M3-E01) |
| **Invariants filter and surface witnesses.** [Invariants](../../investigations-2/06_invariants_and_candidates/README.md), [counterexample tests](../../investigations-2/07_counterexample_tests/README.md), [embedded surfaces](../../investigations-2/09_embedded_surface_disproof/README.md) | A case that resists | Whether any invariant not excluded by a theorem can be computed on it | Only on a case recorded as resisting after M3-E05. The knot invariant of Jabłonowski's preprint separates knots, not spheres |
| **Controls and the list of traps.** [AVOID.md](../../../AVOID.md) | Any universal step | Whether it also holds where the conclusion is false | Every recognition statement: the control is \(P\times S^1\) with the circle factor, whose surgery is the spun Poincaré sphere |

## 6. Reasons the frame may fail

- The circle format is exhaustive only trivially: the host of the trivial knot is \(\Sigma\#(S^1\times S^3)\). A class of hosts with structure reaches the spheres that contain a two-knot of that kind and no others.
- Sections 3 to 5 may contain nothing that is not in Montesinos, Iwase, Baykur and Sunukjian, Hillman, Plotnick and Suciu, and Jabłonowski. The subsequent primary reading of Plotnick and Suciu identifies their meridional automorphism types. Going from those to marked embedded linear representatives requires its own argument.
- The reductions found so far are exceptional fillings of knot exteriors in orbifolds. They may be sporadic, and the families T and I may have none.
- The energy and pole questions of Section 5 may be no easier on explicit cases than in general. Both tools have so far recognized no input, and their local models hold on the controls.
- A classification of spherical cases settles a small part of the conjecture.

## 7. Relation to the other programs

The first and second masters keep their frames and registers. The third master asks their questions on its cases and returns what it finds by handoff. The prism replay is owned as the author decides ([register](../research-progress/REGISTER.md)). The branches of the third series keep their folders: the atlas holds the ledger of cases, and the other three receive material when a task of this plan produces it.
