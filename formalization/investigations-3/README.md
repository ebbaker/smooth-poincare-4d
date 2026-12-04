# Homotopy four-spheres by cases in Lean

This series supports Edward B. Baker III’s [third master](../../papers/master-3/README.md) and its [four paper investigations](../../papers/investigations-3/README.md). Its central question is which descriptions of a homotopy four-sphere come with an orientation-preserving diffeomorphism to the standard sphere. A finite group computation, a marked smooth surgery and an induction over cases each require different evidence.

[Research overview](research-overview/OVERVIEW.md) · [Proof plan](research-plan/PLAN.md) · [Master register](research-progress/REGISTER.md) · [Continuation](continuation-notes/CONTINUATION.md) · [Blueprint-3](../blueprint-3/README.md)

## First assessed milestone

F3-M1 checks the marked spin-host and belt-pair types, the standard and Poincaré product controls, and a sheet-exchanging loop in each positive-frame fibre. Its first open smooth step identifies the explicit normal rotation and the spin structure on the surgery cap. The [master register](research-progress/REGISTER.md) records the Lean statements and axioms. The [type-and-premise table](notes/F3_B01_SPIN_CASES.md) gives the framing convention, and the [fibred branch](02_fibred_two_knot_spheres/research-progress/REGISTER.md) records the four slope-functional tests.

## Use the previous investigations

All three series use the same [Lake package](../README.md). A third-series proof can start with

```lean
import SmoothPoincare.Master3.PriorResults

#check SmoothPoincare.OrientedHomotopyFourSphere
#check SmoothPoincare.orientedSmoothPoincare_iff_entry_and_recognition
#check SmoothPoincare.MasterTwo.MarkedMeridianWitness.markedWord_ne_one
```

The [summary of earlier results](PRIOR_RESULTS.md) gives their mathematical content, hypotheses, defining modules and remaining obligations. The [import module](../SmoothPoincare/Master3/PriorResults.lean) collects common prerequisites. A proof can import any other defining module directly. Place new Lean sources under `formalization/SmoothPoincare/Master3/` and expose accepted modules in [SmoothPoincare.lean](../SmoothPoincare.lean). Run `lake build` from `formalization/`.

## Proof ownership

| Owner | Work |
| --- | --- |
| [Master-3 formalization](research-plan/PLAN.md) | The spin host and case correspondence in §3, Riemannian surgery energy and pole-form applications in §7, and integration across the four branches. |
| [01 · Case atlas](01_case_atlas/README.md) | Formats, realization, finite levels, marked case identifiers and the finite signed-action evidence for the displayed spherical models. |
| [02 · Fibred two-knot spheres](02_fibred_two_knot_spheres/README.md) | Framed slope parity, change of host, actions and the chosen prism section. A terminal group calculation must be related to the particular smooth closing. |
| [03 · Census spheres](03_census_spheres/README.md) | Legality of moves on a labelled triangulation, endpoint identification and soundness of a PL certificate. |
| [04 · Descent and bounds](04_descent_and_bounds/README.md) | Finite split, bound, or descent preserving the realized sphere type. Spherical descent uses group order and applies within that format. |

The master leads a single sequence. Each branch maintains one register for its own proof tasks. The [paper atlas](../../papers/investigations-3/01_case_atlas/notes/CASE_LEDGER.md) owns case status. A verified formal result goes to that owner with its precise marking, hypotheses and declaration.

Prepared for Edward B. Baker III on 4 December 2026 (America/New_York) with OpenAI Codex assistance. The [overview](research-overview/OVERVIEW.md) identifies the source versions. [Setup milestone](DRAFT_HISTORY.md)
