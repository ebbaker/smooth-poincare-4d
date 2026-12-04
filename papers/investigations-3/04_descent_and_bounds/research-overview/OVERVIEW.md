# Research overview — Descent and bounds

4 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session. Setup baseline `03d016df`. The [register](../research-progress/REGISTER.md) alone owns live status. *From memory*, *Repo* and *assessment* are as in the [atlas overview](../../01_case_atlas/research-overview/OVERVIEW.md). Nothing from the literature is an import until the reading tasks return.

## Objects and conventions

A *complexity* is a function \(c\) on the descriptions of a format with finitely many descriptions at each value. A *least counterexample* for \(c\) is a homotopy four-sphere that is not standard and has a description of the least value of \(c\) among such spheres, if one exists. A *descent step* is an operation on descriptions that keeps the diffeomorphism type and either lowers \(c\) or lands in a class whose cases are settled, and that is defined for every case above a base value. A *bound* is a number \(N\) such that a least counterexample, if one exists, has \(c\le N\).

## Inherited statements

| | Statement | Level at setup |
| --- | --- | --- |
| D1 | In dimension three the standard sphere is recognized from a triangulation by an algorithm, through a descent on triangulations. In dimensions five and above the sphere is not algorithmically recognizable. In dimension four the question is open. | From memory |
| D2 | Given the attainment theorem of the first master, only finitely many nonstandard types lie below any chiral-energy level short of the entry threshold. The finiteness has no list, and it concerns only spheres that enter. | Repo, as the [assessment of 27 November](../../../master/brainstorm/notes/claude/PROGRAM_ASSESSMENT_AND_PATH_FORWARD_20261127.md) records it; the theorem behind it is `ChangQingYang2006Gap`, not opened here |
| D3 | The formal series has an investigation of [relative handle presentations and descent](../../../../formalization/investigations-2/17_relative_handle_descent/README.md), whose first target is the signed excess in every cell of a normalized relative presentation and a descent on actual returns. | Repo; its statements were not read by the setup session |
| D4 | Trivializations of balanced presentations of the trivial group can be enormous compared with the presentation. | Pointer: `Bridson2015Complexity`, as entry 16 of the [list of traps](../../../../AVOID.md) records it |
| D5 | Every homotopy four-sphere becomes standard after connected sum with copies of \(S^2\times S^2\). | From memory; entry 13 of the list of traps |

## Setup statements

- **S1 · What suffices.** If a format reaches every homotopy four-sphere and has finite levels, then a descent step from every level above a base level whose cases are standard proves the conjecture, and so does a bound together with a complete classification up to the bound. *Immediate.* Each ingredient alone is not progress, and the conjunction is not a new statement.
- **S2 · The controls.** A descent step, a bound or a finiteness statement whose proof does not use simple connectivity holds as well for integral homology four-spheres with nontrivial fundamental group, such as the spin of the Poincaré sphere and a sphere with Higman's group, where the conclusion is false. So it cannot be the step that proves recognition. *Assessment, from entry 2 of the list of traps.* For triangulations this is sharp: moves and simplification apply to every four-manifold.
- **S3 · Growth.** A descent that is monotone in a combinatorial size is not to be expected: D4 shows that excursions through much larger descriptions occur for presentations, and D5 shows that a descent after stabilization is not progress. *Assessment.*

## Unresolved decisions

1. Which complexities are studied: the number of pentachora, the handle excess of the formal series, the genus of a trisection, or the chiral-energy level of the first master.
2. Whether the properties of a least counterexample are worth deriving before a descent candidate exists.
3. When the branch closes. The plan fixes this.

## Reasons the frame may fail

- Each of the three statements may be the conjecture in other words (entry 5 of the list of traps). The contests are written so that a reformulation is recorded as one.
- A descent candidate may pass on the standard sphere and on the controls alike, and then it carries no information (entry 2).
- A statement about a least counterexample analyses an object that only a hypothesis supplies (entry 1). It is admitted only when it names a datum that can be computed on a case of the ledger.
