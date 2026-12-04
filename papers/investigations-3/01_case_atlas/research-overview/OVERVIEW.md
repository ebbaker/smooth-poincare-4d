# Research overview — Case atlas

4 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session. Setup baseline `03d016df`. The [register](../research-progress/REGISTER.md) alone owns live status. *From memory* marks a statement the setup session did not look up. *Abstract* marks one read as an abstract or a search excerpt. Nothing here is an import until the reading tasks of the [plan](../research-plan/PLAN.md) return.

## Objects and conventions

Everything is smooth. A *homotopy four-sphere* is a closed, connected, oriented smooth four-manifold homotopy equivalent to \(S^4\). It is *standard* when it is diffeomorphic to \(S^4\). The piecewise-linear and smooth categories agree in dimension four (from memory), so a statement of PL standardness is a statement of smooth standardness.

- A **format** consists of a set of finite descriptions, each determining a closed smooth four-manifold up to diffeomorphism; a size with finitely many descriptions of each size; and a *reach* statement saying which homotopy four-spheres have a description: all of them, a named family, or unknown.
- The **level** \(n\) of a format is the set of its cases of size at most \(n\). It is finite.
- A **case** is a description together with a certificate that the manifold is simply connected and has the homology of the sphere. Without that certificate a description is a candidate and is not entered.
- A **class** is a family of cases defined by a structure, together with the mechanism that uses the structure to recognize them.
- Two descriptions are the **same case** only when a diffeomorphism between their manifolds is on record. A shared name is not an identification (entry 14 of the [list of traps](../../../../AVOID.md)).

## Formats at setup

| Format | Size | Reach | What is known at setup | Owner |
| --- | --- | --- | --- | --- |
| F1 · triangulations | number of pentachora | every homotopy four-sphere (from memory) | enumerated through six pentachora; unresolved cases at six (abstract) | [03](../../03_census_spheres/README.md) |
| F2 · handle decompositions | number of handles and crossings of a diagram | every homotopy four-sphere (from memory) | no enumeration by size; without one-handles the reach is unknown, and one two-handle is settled by Property R (from memory) | second series: [14](../../../investigations-2/14_andrews_curtis_and_handle_presentations/README.md), [15](../../../investigations-2/15_geometric_handle_moves/README.md) |
| F3 · trisections | genus | every homotopy four-sphere (from memory) | genus at most two is standard (from memory); a genus is not known to hold finitely many cases | none |
| F4 · balanced presentations | rank and total length | unknown | short lengths enumerated in the literature (from memory); the minus Miller–Schupp case is conditional | second series: [05](../../../investigations-2/05_certificates/README.md), [14](../../../investigations-2/14_andrews_curtis_and_handle_presentations/README.md) |
| F5 · fibred two-knot data | fibre, monodromy and framing | unknown | infinite families, partly settled | [02](../../02_fibred_two_knot_spheres/README.md) |
| F6 · Gluck twists | a description of the two-knot | unknown | settled for several families of knots (from memory) | reserved |
| F7 · cork twists of \(S^4\) | a contractible piece and an involution of its boundary | every homotopy four-sphere (from memory) | no enumeration | reserved |

## Setup statements

- **A1 · Reach.** F1, F2, F3 and F7 reach every homotopy four-sphere, and F1 has finite levels. *From memory; to be read in ATL-E02.*
- **A2 · Reformulation.** For a format that reaches every homotopy four-sphere and has finite levels, the conjecture is the statement that every level is standard. *Immediate. It is recorded so that a cleared level is never counted as more than that level.*
- **A3 · Structure against reach.** At setup, every format known to reach everything carries no structure that a recognition theorem uses, and every format with such a structure has unknown reach. *Assessment.* Entry 12 of the list of traps describes the first half. The first contest asks whether the resolved cases of an exhaustive format nevertheless fall into finitely many structured classes.
- **A4 · The ledger at setup.** The [case ledger](../notes/CASE_LEDGER.md) records what the setup session knew, each row at the level of its source. *Inherited; no row was checked by the setup session beyond its source.*
- **A5 · Controls.** Each format has descriptions of integral homology four-spheres with nontrivial fundamental group, such as the spin of the Poincaré sphere and a sphere with Higman's group. A statement about a format that does not use simple connectivity holds for them as well. *Assessment; the controls are those of entry 2 of the list of traps.*

## What a classification needs

A classification by cases ends only with one of three statements: a split of all homotopy four-spheres into finitely many classes, each with a recognition theorem; a bound on the size of a least counterexample in some format; or a descent from each level to lower levels or to settled classes. [Descent and bounds](../../04_descent_and_bounds/README.md) owns the second and third. The first is contest ATL-K1 here.

## Unresolved decisions

1. Which formats the ledger carries. F2 has no canonical size, and F6 and F7 have no owner.
2. How identity between formats is recorded, and whether the named spheres of the earlier series can be placed in F1 or F2 at a recorded size.
3. What certificate of simple connectivity a case must carry. Triviality of a finitely presented group is not decidable in general (from memory), so a level may contain candidates that cannot be entered or excluded.

## Reasons the frame may fail

- The ledger changes no status. If no branch changes one, the atlas is bookkeeping (entries 5 and 6 of the list of traps).
- Levels grow fast: 8, 784 and 440,495 triangulations at two, four and six pentachora (abstract).
- A named sphere may have no description of moderate size in an exhaustive format, and then the crosswalk is nominal.
