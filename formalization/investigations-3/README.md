# Homotopy four-spheres by cases in Lean

This series supports Edward B. Baker III’s [third master](../../papers/master-3/README.md) and its [paper investigations](../../papers/investigations-3/README.md). Its central question is which descriptions of a homotopy four-sphere come with an orientation-preserving diffeomorphism to the standard sphere. A finite group computation, a marked smooth surgery and an induction over cases each require different evidence.

[Research overview](research-overview/OVERVIEW.md) · [Proof plan](research-plan/PLAN.md) · [Master register](research-progress/REGISTER.md) · [Continuation](continuation-notes/CONTINUATION.md) · [Blueprint-3](../blueprint-3/README.md)

## Real-time dynamics

**Set 02** formalizes the [real-time dynamics investigation](../../papers/investigations-3/06_real_time_dynamics/README.md). The parent owns recognition on the original carrier and the linearized twistor dynamics. Its six children own the equation-specific targets.

[02 overview](research-overview/02_OVERVIEW.md) · [02 plan](research-plan/02_PLAN.md) · [02 progress](research-progress/02_REGISTER.md) · [Continue from F3-RTD-M2](continuation-notes/02_REAL_TIME_DYNAMICS.md)

- [05 · Punctured hypercomplex waves](05_punctured_hypercomplex_waves/README.md)
- [06 · Two-puncture form flows](06_two_puncture_form_flows/README.md)
- [07 · Inertial Weyl metrics](07_inertial_weyl_metrics/README.md)
- [08 · Hyperbolic Yang–Mills](08_hyperbolic_yang_mills/README.md)
- [09 · Dirac–twistor evolution](09_dirac_twistor_evolution/README.md)
- [10 · Expanding Einstein metrics](10_expanding_einstein_metrics/README.md)

## Current milestone

F3-M3 constructs the chosen circle exterior and its smooth closing with the embedded belt image. The boundary derivative selects the cap-compatible framing of the specified host spin cover. The constructed quotient is simply connected with Euler characteristic two. The chosen returns and the remaining requirements for descent to the marked quotients are recorded in the [geometric derivation](notes/F3_E02_CHOSEN_CIRCLE_CLOSING.md) and the [master register](research-progress/REGISTER.md#f3-m3--closing-a-chosen-circle-tube). [Earlier turn and cap conventions](notes/F3_E02_NORMAL_TURN_AND_CAP.md) · [Fibred branch checks](02_fibred_two_knot_spheres/research-progress/REGISTER.md)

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
