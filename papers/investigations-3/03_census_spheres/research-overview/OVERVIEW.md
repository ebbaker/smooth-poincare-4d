# Research overview — Census spheres

4 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session. Setup baseline `03d016df`. The [register](../research-progress/REGISTER.md) alone owns live status. *Abstract*, *from memory* and *Repo* are as in the [atlas overview](../../01_case_atlas/research-overview/OVERVIEW.md). Nothing from the literature is an import until the reading tasks return.

## Objects and conventions

A *generalized triangulation* of a closed four-manifold is a finite set of pentachora, that is four-simplices, glued in pairs along their tetrahedral facets; faces of one simplex may be identified. A closed triangulation has an even number of pentachora (abstract). Two triangulations of PL-homeomorphic manifolds are joined by a finite sequence of Pachner moves (`Pachner1991ElementaryShellings`, not opened here). A *certificate of standardness* for a triangulation is such a sequence ending at a fixed triangulation of the standard sphere, with the final isomorphism, in a form that can be checked without the program that found it. PL and smooth standardness agree in dimension four (from memory).

The *census* is the published list of all closed triangulations with at most six pentachora. A *census sphere* is a triangulation in it whose manifold is a homotopy four-sphere.

## The levels at setup

| Pentachora | Triangulations | Homotopy spheres among them | State |
| --- | --- | --- | --- |
| 2 | 8 (abstract) | not recorded here | Standard, reported |
| 4 | 784 (abstract) | 647 (search excerpt) | Standard, reported: all but one by the census, the last, \(Q\), by a preprint of October 2026 |
| 6 | 440,495 (abstract) | not recorded here | The triangulations homeomorphic to the sphere fall into at most four PL types, which the census authors expect to be standard (abstract) |

## Setup statements

- **C1 · Finite levels that reach everything.** Every homotopy four-sphere has a triangulation, each level is finite, and the levels are those of format F1 of the atlas. *From memory; read in ATL-E02.*
- **C2 · Through four pentachora.** Every triangulated homotopy four-sphere with at most four pentachora is PL standard. *Reported.* The census settles all but \(Q\). For \(Q\), `FaberMurphy2026CensusSphere` identifies the exterior of a marked two-sphere, verifies a cut-and-reglue product and identifies the resulting Cappell–Shaneson filling, as the [reference index of 09/02](../../../investigations-2/09_embedded_surface_disproof/02_standard_sphere_recognition/references/README.md) describes it from its owner's reading.
- **C3 · Six pentachora.** Cases remain whose PL type the census does not determine. *Abstract.* Their number, their identifiers and the sizes of the unresolved types are not known to the setup session.
- **C4 · Certificates.** A path of legal moves with a final isomorphism is a certificate. *Repo: the reference index of 09/02, from Pachner's abstract and Burke's paper.*
- **C5 · Size and difficulty.** A structural argument was needed at four pentachora, so the number of pentachora says little about how hard a case is. *Assessment.*

## Where simple connectivity enters

A certificate by moves proves a PL homeomorphism for any manifold and uses nothing about the fundamental group. Simple connectivity enters when a case is admitted as a homotopy sphere, and in a structural argument such as the one for \(Q\), through the mechanisms of 02.

## Unresolved decisions

1. Whether the unresolved cases can be named from the published data, or must be recomputed.
2. Which software is used, where it runs, and what computation the lead authorizes. Setup authorized none.
3. What test of contest CEN-K2 is run on the first unresolved case.

## Reasons the frame may fail

- The data may give counts and no identifiers, and a recomputation of the level at six may exceed what a session can run.
- The unresolved cases may be standard spheres far from the standard triangulation with no visible structure. The length of a path of moves is not bounded in the size of the triangulation (compare entry 16 of the [list of traps](../../../../AVOID.md)).
- A search for surfaces in a triangulation with no reason to expect a structure is the pattern of entry 35. The reason at setup is one precedent, \(Q\).
- Clearing a level changes nothing above it.
